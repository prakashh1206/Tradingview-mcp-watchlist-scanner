# TradingView MCP Watchlist Scanner

A custom TradingView MCP project that connects Claude/Codex to TradingView Desktop through Chrome DevTools Protocol. It can switch charts, read prices, collect RSI and OHLCV data, scan a custom watchlist, and save structured 12-hour market reports.

## Project Title

**TradingView MCP Watchlist Scanner**

## Short Description

An AI-assisted TradingView automation setup for crypto, stocks, forex, metals, and custom watchlist scanning with scheduled 12-hour reports.

## Features

- TradingView Desktop MCP connection over CDP port `9222`
- Health check for local TradingView connectivity
- Chart switching for symbols such as BTC, gold, silver, forex pairs, and stocks
- RSI and OHLCV collection
- Custom watchlist in `rules.json`
- Bias rules for bullish, bearish, and neutral market conditions
- Risk checklist for trade discipline
- 12-hour scan runner for Windows PowerShell
- Static project website ready for GitHub Pages

## Project Files

```text
tradingview-mcp-watchlist-scanner/
  README.md
  index.html
  style.css
  app.js
  rules.json
  mcp-example.json
  scripts/
    run_12hr_update.ps1
  docs/
    DEPLOY.md
```

## Requirements

- Windows
- Node.js 18+
- TradingView Desktop
- TradingView MCP repo installed locally
- Chrome DevTools Protocol enabled on port `9222`
- Git for GitHub upload

## Local Setup

Clone the original TradingView MCP project:

```powershell
git clone https://github.com/tradesdontlie/tradingview-mcp.git C:\Users\bhanu\tradingview-mcp
cd C:\Users\bhanu\tradingview-mcp
npm install
```

Launch TradingView with CDP:

```powershell
C:\Users\bhanu\tradingview-mcp\scripts\launch_tv_debug.bat
```

Run health check:

```powershell
node C:\Users\bhanu\tradingview-mcp\src\cli\index.js status
```

Run the 12-hour update:

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File C:\Users\bhanu\tradingview-mcp\scripts\run_12hr_update.ps1
```

## Watchlist

- BTCUSD
- ETHUSD
- SOLUSD
- AAPL
- TSLA
- NVDA
- FX_IDC:AEDCNY
- FX_IDC:EURUSD
- FX_IDC:GBPUSD
- FX_IDC:USDJPY
- FX_IDC:USDINR

## Website

Open `index.html` in a browser to view the project website.

After GitHub Pages deployment, the website URL will look like:

```text
https://YOUR_GITHUB_USERNAME.github.io/tradingview-mcp-watchlist-scanner/
```

## Disclaimer

This project is for chart analysis, research, and automation only. It is not financial advice and does not place trades.

## Credits

This project uses the open-source TradingView MCP bridge by `tradesdontlie` as the underlying MCP integration. This repository contains custom configuration, scanner workflow, and project website files.

