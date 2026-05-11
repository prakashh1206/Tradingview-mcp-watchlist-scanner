const watchlist = [
  "BTCUSD",
  "ETHUSD",
  "SOLUSD",
  "AAPL",
  "TSLA",
  "NVDA",
  "FX_IDC:AEDCNY",
  "FX_IDC:EURUSD",
  "FX_IDC:GBPUSD",
  "FX_IDC:USDJPY",
  "FX_IDC:USDINR"
];

const list = document.querySelector("#watchlistItems");

watchlist.forEach((symbol) => {
  const item = document.createElement("li");
  item.textContent = symbol;
  list.appendChild(item);
});

document.querySelectorAll("[data-copy]").forEach((button) => {
  button.addEventListener("click", async () => {
    const id = button.getAttribute("data-copy");
    const block = document.getElementById(id);
    await navigator.clipboard.writeText(block.textContent.trim());
    const original = button.textContent;
    button.textContent = "Copied";
    window.setTimeout(() => {
      button.textContent = original;
    }, 1200);
  });
});

