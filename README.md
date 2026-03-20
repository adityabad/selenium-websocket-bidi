# Selenium WebSocket/BiDi Default

**Selenium fork with WebDriver BiDi (WebSocket) enabled by default** instead of the traditional W3C HTTP protocol.

## Overview

This project modifies [Selenium](https://github.com/SeleniumHQ/selenium) to use WebSocket-based bidirectional communication (WebDriver BiDi) by default for all browser sessions. No more one-way HTTP request/response — get real-time events, console logs, and network interception out of the box.

## What Changed

| Language | Files Modified |
|----------|----------------|
| **Python** | `chromium/options.py`, `firefox/options.py` |
| **Java** | `ChromiumOptions.java`, `FirefoxOptions.java` |
| **JavaScript** | `chromium.js`, `firefox.js` |
| **Ruby** | `chromium/options.rb`, `firefox/options.rb` |

All browser options now set `webSocketUrl: true` by default.

## Why WebSocket/BiDi?

- **Bidirectional** — Browser pushes events (logs, network) to your code in real time
- **Better debugging** — Capture console logs, intercept requests without CDP
- **Standards-based** — [WebDriver BiDi W3C spec](https://w3c.github.io/webdriver-bidi/)
- **Backward compatible** — Disable with `enable_bidi = False` to use HTTP

## How to Use This Fork

1. Clone the full Selenium repo: `git clone https://github.com/SeleniumHQ/selenium.git`
2. Apply the patches in `modified-files/` or copy the modified files over the originals
3. Build Selenium as per upstream instructions

Or use this repo as a reference for the exact changes needed.

## Documentation

- [WEBSOCKET_BIDI_FORK.md](WEBSOCKET_BIDI_FORK.md) — Detailed fork documentation
- [SELENIUM_VS_VIBIUM_COMPARISON.md](SELENIUM_VS_VIBIUM_COMPARISON.md) — Comparison with Vibium

## License

Apache 2.0
