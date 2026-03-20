# Selenium WebSocket/BiDi Default Fork

This is a fork of [Selenium](https://github.com/SeleniumHQ/selenium) that **enables WebDriver BiDi (WebSocket-based communication) by default** instead of the traditional W3C HTTP protocol.

## What Changed

All browser options (Chrome, Firefox, Edge) now default to `webSocketUrl: true`, meaning new sessions use WebSocket/BiDi for bidirectional communication instead of HTTP request/response.

### Modified Files

| Language | Files |
|----------|-------|
| **Python** | `py/selenium/webdriver/chromium/options.py`, `firefox/options.py` |
| **Java** | `java/src/org/openqa/selenium/chromium/ChromiumOptions.java`, `firefox/FirefoxOptions.java` |
| **JavaScript** | `javascript/selenium-webdriver/chromium.js`, `firefox.js` |
| **Ruby** | `rb/lib/selenium/webdriver/chromium/options.rb`, `firefox/options.rb` |

## Why WebSocket/BiDi?

- **Bidirectional communication** — Browser can push events (console logs, network) to your code in real-time
- **Better debugging** — Capture console logs, intercept network requests without CDP
- **Modern protocol** — Aligns with the [WebDriver BiDi W3C specification](https://w3c.github.io/webdriver-bidi/)
- **Backward compatible** — Set `webSocketUrl: false` or `enable_bidi = False` to use HTTP

## Usage

Sessions now use BiDi by default. No code changes needed for existing scripts — they'll automatically get WebSocket benefits.

To **disable** BiDi and use plain HTTP:
- **Python:** `options.enable_bidi = False`
- **Java:** Don't call `enableBiDi()` and set `webSocketUrl` to `false`
- **JavaScript:** Set `webSocketUrl` to `false` in options
- **Ruby:** `options.web_socket_url = false`

## Building

Same as upstream Selenium. See [README.md](README.md) for build instructions.

## Comparison with Vibium

See [SELENIUM_VS_VIBIUM_COMPARISON.md](SELENIUM_VS_VIBIUM_COMPARISON.md) for a detailed comparison with the Vibium browser automation tool.

## License

Apache 2.0 — Same as upstream Selenium.
