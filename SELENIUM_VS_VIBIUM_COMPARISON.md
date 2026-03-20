# Selenium (WebSocket/BiDi Modified) vs Vibium — Comparison

A side-by-side comparison of your modified Selenium project and the Vibium browser automation tool.

---

## At a Glance

| | **Your Selenium Project** | **Vibium** |
|---|---------------------------|------------|
| **What it is** | Selenium with WebSocket/BiDi enabled by default | Standalone browser automation tool for AI agents |
| **Base** | SeleniumHQ/selenium (modified) | Built from scratch |
| **Protocol** | WebDriver BiDi (WebSockets) — now default | WebDriver BiDi (WebSockets) — only option |
| **License** | Apache 2.0 | Apache 2.0 |

---

## Architecture

### Your Selenium Project

```
┌─────────────────────────────────────────────────────────────────┐
│                    Selenium Ecosystem                            │
├─────────────────────────────────────────────────────────────────┤
│  Python │ Java │ JavaScript │ Ruby │ C# │ Kotlin                  │
└───────────────────────────┬─────────────────────────────────────┘
                             │
                             ▼
└─────────────────────────────────────────────────────────────────┐
│  HTTP (W3C) or WebSocket (BiDi)  ←  You made BiDi the default    │
└───────────────────────────┬─────────────────────────────────────┘
                             │
        ┌────────────────────┼────────────────────┐
        ▼                    ▼                    ▼
   ChromeDriver         GeckoDriver          EdgeDriver
        │                    │                    │
        └────────────────────┼────────────────────┘
                             │
                             ▼
                    Chrome / Firefox / Edge
```

- **Multi-driver**: Chrome, Firefox, Edge, Safari, IE
- **Selenium Grid**: Distributed testing
- **Driver binaries**: chromedriver, geckodriver, etc. (managed separately)

### Vibium

```
┌─────────────────────────────────────────────────────────────────┐
│  CLI (Bash)  │  MCP Server  │  JS/Python/Java Libraries          │
└───────────────────────────┬─────────────────────────────────────┘
                             │
                             ▼
┌─────────────────────────────────────────────────────────────────┐
│              Vibium Binary (~10MB, single executable)             │
│                                                                   │
│  ┌──────────────┐  ┌────────────┐  ┌──────────────────────────┐  │
│  │ CLI Commands │  │ MCP Server │  │ BiDi Proxy (WebSocket)   │  │
│  └──────────────┘  └────────────┘  └────────────┬─────────────┘  │
└──────────────────────────────────────────────────┼───────────────┘
                                                    │ BiDi
                                                    ▼
                                            Chrome (auto-downloaded)
```

- **Single binary**: One executable, no separate drivers
- **Chrome only** (for now)
- **Zero config**: Chrome downloads on first use

---

## Feature Comparison

| Feature | Your Selenium | Vibium |
|--------|---------------|--------|
| **Default protocol** | WebSocket/BiDi (your change) | WebSocket/BiDi only |
| **Browsers** | Chrome, Firefox, Edge, Safari, IE | Chrome only |
| **Element location** | CSS, XPath, ID, etc. | Semantic: text, label, placeholder, ARIA role |
| **CLI** | No built-in CLI | Full CLI (`vibium go`, `vibium click`, etc.) |
| **MCP server** | No | Yes (for AI agents) |
| **AI agent skills** | No | Yes (install as skill) |
| **Grid / distributed** | Yes (Selenium Grid) | No |
| **Setup** | Install driver + browser | Install package → Chrome auto-downloaded |
| **Binary size** | Multiple drivers (varies) | ~10MB single binary |
| **Sync & async** | Mostly sync (async in some bindings) | Sync and async APIs |
| **Recording** | Via plugins | Built-in (`vibium record`) |
| **PDF export** | Via print/options | Built-in (`vibium pdf`) |

---

## API Style Comparison

### Your Selenium (Java)

```java
ChromeOptions options = new ChromeOptions();
options.enableBiDi();  // Now default — you can omit this

ChromeDriver driver = new ChromeDriver(options);
driver.get("https://example.com");

WebElement link = driver.findElement(By.cssSelector("a"));  // or By.xpath, By.id...
link.click();

// BiDi features: LogInspector, Network, etc.
BiDi bidi = driver.getBiDi();
```

### Vibium (Java)

```java
var bro = Vibium.start();
var vibe = bro.page();
vibe.go("https://example.com");

var link = vibe.find("a");  // Semantic: by tag, text, label, role...
link.click();

bro.stop();
```

---

## Key Differences

| Aspect | Your Selenium | Vibium |
|--------|---------------|--------|
| **Purpose** | General-purpose browser automation & testing | AI-agent-first, CLI-first automation |
| **Scope** | Full ecosystem (Grid, many drivers, many languages) | Focused tool (Chrome, CLI, MCP, 3 languages) |
| **Your change** | BiDi default instead of HTTP | N/A — BiDi always |
| **Element finding** | CSS/XPath/ID (explicit selectors) | Semantic (text, label, placeholder, role) |
| **Config** | Manual driver setup | Zero config |
| **Deployment** | Server + Grid, or local | Single binary, local or MCP |
| **Maturity** | Long-established, large ecosystem | Newer, focused |

---

## When to Use Which

| Use case | Better fit |
|----------|------------|
| Cross-browser testing (Chrome, Firefox, Edge, Safari) | **Your Selenium** |
| Enterprise / Selenium Grid | **Your Selenium** |
| Existing Selenium test suites | **Your Selenium** |
| AI agents / CLI tools | **Vibium** |
| Minimal setup, quick automation | **Vibium** |
| Semantic element finding | **Vibium** |
| MCP integration | **Vibium** |
| BiDi + HTTP flexibility | **Your Selenium** |
| Chrome-only, simple flows | **Vibium** |

---

## Summary

| | Your Selenium | Vibium |
|---|---------------|--------|
| **Philosophy** | Extend Selenium to prefer BiDi by default | New tool built for BiDi and AI agents |
| **Your contribution** | BiDi as default across Python, Java, JS, Ruby | — |
| **Strengths** | Multi-browser, Grid, ecosystem, maturity | Simplicity, CLI, MCP, semantic locators |
| **Target** | Test teams, automation engineers | AI agents, developers, CLI users |

---

*Generated for comparison of your modified Selenium project vs Vibium.*
