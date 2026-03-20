# Publish to Your GitHub

## Quick Steps

### 1. Create the repository on GitHub

Go to: **https://github.com/new?name=selenium-websocket-bidi**

- Name: `selenium-websocket-bidi`
- Description: `Selenium fork with WebSocket/BiDi enabled by default`
- **Do NOT** add README, .gitignore, or license
- Click **Create repository**

### 2. Push from your computer

Open PowerShell in this folder and run:

```powershell
cd "C:\Users\ADITYA B\selenium-websocket-bidi"
.\publish.ps1 -Username "YOUR_GITHUB_USERNAME"
```

Replace `YOUR_GITHUB_USERNAME` with your actual GitHub username.

### 3. If prompted for password

Use a [Personal Access Token](https://github.com/settings/tokens) instead of your GitHub password.

---

## Manual alternative

```powershell
cd "C:\Users\ADITYA B\selenium-websocket-bidi"
git remote add origin https://github.com/YOUR_USERNAME/selenium-websocket-bidi.git
git push -u origin main
```
