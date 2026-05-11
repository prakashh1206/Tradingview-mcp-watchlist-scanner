# Deploy To GitHub Pages

## 1. Create A GitHub Repository

Create a new public repository on GitHub:

```text
tradingview-mcp-watchlist-scanner
```

## 2. Upload From PowerShell

Open PowerShell in this folder:

```powershell
cd C:\Users\bhanu\Documents\Codex\2026-04-24\set-up-tradingview-mcp-for-me-2\tradingview-mcp-watchlist-scanner
```

Initialize Git:

```powershell
& "C:\Program Files\Git\cmd\git.exe" init
& "C:\Program Files\Git\cmd\git.exe" add .
& "C:\Program Files\Git\cmd\git.exe" commit -m "Initial TradingView MCP scanner project"
```

Connect your GitHub repository:

```powershell
& "C:\Program Files\Git\cmd\git.exe" branch -M main
& "C:\Program Files\Git\cmd\git.exe" remote add origin https://github.com/YOUR_GITHUB_USERNAME/tradingview-mcp-watchlist-scanner.git
& "C:\Program Files\Git\cmd\git.exe" push -u origin main
```

## 3. Enable GitHub Pages

1. Open your GitHub repository.
2. Go to **Settings**.
3. Go to **Pages**.
4. Under **Build and deployment**, choose:
   - Source: `Deploy from a branch`
   - Branch: `main`
   - Folder: `/root`
5. Click **Save**.

## 4. Website Link

After GitHub Pages finishes deploying, your website will be:

```text
https://YOUR_GITHUB_USERNAME.github.io/tradingview-mcp-watchlist-scanner/
```

## 5. Repository Description

Use this GitHub description:

```text
AI-assisted TradingView MCP watchlist scanner with RSI, OHLCV, forex, stock, crypto, and scheduled 12-hour reports.
```

