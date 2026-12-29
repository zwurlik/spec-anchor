$ErrorActionPreference = 'Stop'
$htmlPath = Join-Path $PSScriptRoot '..\skills\spec-anchor-help\resources\state-flow.html'
$html = Get-Content -Raw -Encoding UTF8 $htmlPath
$errors = New-Object System.Collections.Generic.List[string]

# 1. Script syntax check
if ($html -notmatch '(?s)<script>(.*?)</script>') {
  Write-Error "Missing <script> block in $htmlPath"
  exit 1
}
$js = $matches[1]
if (Get-Command node -ErrorAction SilentlyContinue) {
  $tmp = [System.IO.Path]::GetTempFileName() + '.js'
  try {
    Set-Content -Path $tmp -Value $js -Encoding UTF8
    node --check $tmp
    if ($LASTEXITCODE -ne 0) { $errors.Add("node --check failed (exit $LASTEXITCODE)") }
  } finally {
    Remove-Item $tmp -ErrorAction SilentlyContinue
  }
}
$jsNoComments = ($js -split "`r?`n" | ForEach-Object { $_ -replace '(^|\s)//.*$', '' }) -join "`n"
$chars = $jsNoComments.ToCharArray()
if (($chars -eq '{').Count -ne ($chars -eq '}').Count) { $errors.Add('Unbalanced {} in <script>') }
if (($chars -eq '(').Count -ne ($chars -eq ')').Count) { $errors.Add('Unbalanced () in <script>') }
if ((($chars -eq [char]39).Count % 2) -ne 0) { $errors.Add('Odd number of single quotes in <script>') }

# 2. STATES entries and required fields
$requiredIds = @('0','IDLE','1','2','3','4','5','6','7','8','9','PATCH')
$requiredFields = @('badge','title','cmd','deliv','gate','session')
foreach ($id in $requiredIds) {
  $m = [regex]::Match($js, "(?s)'$id':\s*\{(.*?)\n\s*\}")
  if (-not $m.Success) { $errors.Add("STATES missing key '$id'"); continue }
  foreach ($f in $requiredFields) {
    if ($m.Groups[1].Value -notmatch "(?m)^\s*${f}:\s*'") { $errors.Add("STATES['$id'] missing field '$f'") }
  }
}

# 3. Detail-panel IDs present in HTML and assigned in JS
foreach ($f in $requiredFields) {
  if ($html -notmatch "id=""d-$f""") { $errors.Add("HTML missing id=""d-$f""") }
  $varMatch = [regex]::Match($js, "const\s+(\w+)\s*=\s*document\.getElementById\('d-$f'\)")
  if (-not $varMatch.Success -or $js -notmatch "$($varMatch.Groups[1].Value)\.textContent\s*=\s*") {
    $errors.Add("JS missing textContent assignment for d-$f")
  }
}

# 4. NEXT badge formula and enclosing SVG session-box bounds
if ($js -notmatch 'const\s+bx\s*=\s*rx\s*\+\s*rw\s*-\s*48' -or $js -notmatch "stateId\s*===\s*'5'\s*\|\|\s*stateId\s*===\s*'PATCH'") {
  $errors.Add('positionNextBadge formula differs from expected check constants')
}
$boxes = @{}
foreach ($gm in [regex]::Matches($html, '(?s)<g class="flow-group"[^>]*>(.*?)</g>')) {
  $g = $gm.Groups[1].Value
  if ($g -match '<rect[^>]*x="(\d+)"[^>]*y="(\d+)"[^>]*width="(\d+)"[^>]*height="(\d+)"') {
    $b = @([int]$matches[1], [int]$matches[2], ([int]$matches[1]+[int]$matches[3]), ([int]$matches[2]+[int]$matches[4]))
    if ($g -match 'Design &amp; Spec') { '1','2','3' | ForEach-Object { $boxes[$_] = $b } }
    elseif ($g -match 'Loop \(7') { '7','8' | ForEach-Object { $boxes[$_] = $b } }
    elseif ($g -match 'Close \(9\)') { $boxes['9'] = $b }
    elseif ($g -match 'Patch') { $boxes['PATCH'] = $b }
  } elseif ($g -match 'Roadmap &amp; Init' -and $g -match '<path[^>]*d="([^"]+)"') {
    $qs = [regex]::Matches($matches[1], 'Q\s+(\d+)\s+(\d+)')
    $xs = $qs | ForEach-Object { [int]$_.Groups[1].Value } | Sort-Object -Unique
    $ys = $qs | ForEach-Object { [int]$_.Groups[2].Value } | Sort-Object -Unique
    if ($xs.Count -eq 3 -and $ys.Count -eq 3) {
      $boxes['4'] = @($xs[1], $ys[0], $xs[2], $ys[1])
      $boxes['5'] = @($xs[0], $ys[1], $xs[2], $ys[2])
      $boxes['6'] = @($xs[0], $ys[1], $xs[2], $ys[2])
    } else { $errors.Add('Could not parse Roadmap & Init L-path bounds') }
  }
}
$nodeMatches = [regex]::Matches($html, '(?s)data-id="([^"]+)".*?<rect class="node-bg[^"]*" x="(\d+)" y="(\d+)" width="(\d+)" height="(\d+)"')
if ($boxes.Count -ne 10) { $errors.Add("Expected 10 boxed states, parsed $($boxes.Count)") }
if ($nodeMatches.Count -ne $requiredIds.Count) { $errors.Add("Expected $($requiredIds.Count) SVG nodes, found $($nodeMatches.Count)") }
foreach ($nm in $nodeMatches) {
  $id = $nm.Groups[1].Value
  $rx = [int]$nm.Groups[2].Value; $ry = [int]$nm.Groups[3].Value
  $rw = [int]$nm.Groups[4].Value; $rh = [int]$nm.Groups[5].Value
  $bx = $rx + $rw - 48
  $by = if ($id -eq '5' -or $id -eq 'PATCH') { $ry + $rh - 9 } else { $ry - 9 }
  if ($boxes.ContainsKey($id)) {
    $b = $boxes[$id]
    if ($bx -le $b[0] -or $by -le $b[1] -or ($bx + 46) -ge $b[2] -or ($by + 18) -ge $b[3]) {
      $errors.Add("NEXT badge for '$id' [$bx..$($bx+46), $by..$($by+18)] crosses box [$($b -join ',')]")
    }
  }
}

if ($errors.Count -gt 0) {
  $errors | ForEach-Object { Write-Output "FAIL: $_" }
  exit 1
}
$nodeNote = if (Get-Command node -ErrorAction SilentlyContinue) { 'node --check + ' } else { '' }
Write-Output "OK: ${nodeNote}12 STATES (6 fields), 6 detail-panel bindings, $($boxes.Count)/$($boxes.Count) boxed NEXT badges clear."
