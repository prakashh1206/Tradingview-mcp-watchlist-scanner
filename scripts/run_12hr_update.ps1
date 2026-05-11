param(
  [string]$RepoDir = "C:\Users\bhanu\tradingview-mcp",
  [string]$NodePath = "C:\Program Files\nodejs\node.exe"
)

$ErrorActionPreference = "Stop"
$rulesPath = Join-Path $RepoDir "rules.json"
$cliPath = Join-Path $RepoDir "src\cli\index.js"
$rules = Get-Content -LiteralPath $rulesPath -Raw | ConvertFrom-Json
$historyDir = "C:\Users\bhanu\.tradingview-mcp\sessions"
New-Item -ItemType Directory -Force -Path $historyDir | Out-Null

function Invoke-TvJson {
  param([string[]]$Arguments)

  $output = & $NodePath $cliPath @Arguments 2>&1
  $exit = $LASTEXITCODE
  $text = ($output | Out-String).Trim()
  if ($text.Length -eq 0) {
    return [pscustomobject]@{ success = $false; error = "No output"; exitCode = $exit }
  }
  try {
    $parsed = $text | ConvertFrom-Json
    if ($exit -ne 0) {
      return [pscustomobject]@{ success = $false; error = $parsed.error; exitCode = $exit; raw = $parsed }
    }
    return $parsed
  } catch {
    return [pscustomobject]@{ success = $false; error = $text; exitCode = $exit }
  }
}

function Get-Bias {
  param($StudyValues, $Ohlcv)

  $blob = (($StudyValues | ConvertTo-Json -Depth 20 -Compress) + " " + ($Ohlcv | ConvertTo-Json -Depth 20 -Compress)).ToLowerInvariant()
  $bull = 0
  $bear = 0
  if ($blob -match 'rsi[^0-9]*([5-9][0-9]|100)') { $bull++ }
  if ($blob -match 'rsi[^0-9]*([0-4][0-9])') { $bear++ }
  if ($blob -match 'macd[^-]{0,60}(positive|bull|above)') { $bull++ }
  if ($blob -match 'macd[^-]{0,60}(negative|bear|below)') { $bear++ }
  if ($blob -match '(ema|exponential)[^\n]{0,80}(above|bull|golden)') { $bull++ }
  if ($blob -match '(ema|exponential)[^\n]{0,80}(below|bear|death)') { $bear++ }

  if ($bull -gt $bear -and $bull -ge 2) { return "Bullish" }
  if ($bear -gt $bull -and $bear -ge 2) { return "Bearish" }
  return "Neutral"
}

$report = [ordered]@{
  generatedAt = (Get-Date).ToString("o")
  watchlist = $rules.watchlist
  timeframes = $rules.timeframes
  assets = @()
  summary = [ordered]@{ Bullish = @(); Bearish = @(); Neutral = @() }
  riskChecklist = $rules.riskRules.preSessionChecklist
}

foreach ($symbol in $rules.watchlist) {
  $symbolResult = Invoke-TvJson @("symbol", $symbol)
  $asset = [ordered]@{
    symbol = $symbol
    bias = "Neutral"
    price = $null
    keyLevel = $null
    timeframes = @()
    errors = @()
  }
  if ($symbolResult.success -eq $false) { $asset.errors += "symbol: $($symbolResult.error)" }

  $biasVotes = @()
  foreach ($tf in $rules.timeframes) {
    $tfResult = Invoke-TvJson @("timeframe", $tf)
    $quote = Invoke-TvJson @("quote")
    $values = Invoke-TvJson @("values")
    $ohlcv = Invoke-TvJson @("ohlcv", "--summary")
    $lines = Invoke-TvJson @("data", "lines")
    $bias = Get-Bias -StudyValues $values -Ohlcv $ohlcv
    $biasVotes += $bias

    if ($null -eq $asset.price -and $quote.success -ne $false) { $asset.price = $quote }
    if ($null -eq $asset.keyLevel -and $lines.success -ne $false) { $asset.keyLevel = $lines }

    $asset.timeframes += [ordered]@{
      timeframe = $tf
      bias = $bias
      setTimeframe = $tfResult
      quote = $quote
      indicatorValues = $values
      ohlcvSummary = $ohlcv
      pineLines = $lines
    }
  }

  $bullCount = @($biasVotes | Where-Object { $_ -eq "Bullish" }).Count
  $bearCount = @($biasVotes | Where-Object { $_ -eq "Bearish" }).Count
  if ($bullCount -gt $bearCount) { $asset.bias = "Bullish" }
  elseif ($bearCount -gt $bullCount) { $asset.bias = "Bearish" }
  else { $asset.bias = "Neutral" }

  $report.assets += $asset
  $report.summary[$asset.bias] += $symbol
}

$outPath = Join-Path $historyDir ((Get-Date).ToString("yyyy-MM-dd_HH-mm") + ".json")
$report | ConvertTo-Json -Depth 40 | Set-Content -LiteralPath $outPath -Encoding utf8
Write-Output "Saved TradingView 12 hr update: $outPath"
Write-Output ($report | ConvertTo-Json -Depth 8)

