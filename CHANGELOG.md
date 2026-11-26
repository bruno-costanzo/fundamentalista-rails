# Changelog

## 0.3.0

- `FundamentalistaRails.parent_controller` names the controller the engine's controllers inherit from, so the host's authentication guards the pages.

## 0.2.0

- Valuation history on the company page when the provider serves prices, one row per fiscal year at its closing price.
- A snapshot history page per holding.
- WACC and the intrinsic value at it on the valuation, when the provider reports a beta; `FundamentalistaRails.risk_free_rate` and `equity_premium` set the inputs.

## 0.1.0

- Mountable engine with company pages, peer comparison with the magic formula, and watchlists.
- Holdings keep a price and take snapshots of ratios, valuation and scores, so a valuation history accumulates.
- The fundamentalista gem uses the application's cache store by default, one day per provider response.
