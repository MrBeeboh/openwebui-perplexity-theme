# How to publish this theme (GitHub + Hugging Face)

## 1. Put your name in the license (optional)

Edit `LICENSE` and change the first line to:

```
Copyright (c) 2025 Your Name
```

(or your GitHub username, or leave as-is).

---

## 2. Publish on GitHub

### If you don’t use Git yet

1. **Install Git**  
   https://git-scm.com/download/win

2. **Open PowerShell** in the theme folder:
   ```powershell
   cd C:\CURSOR\openwebui-perplexity-theme
   ```

3. **Turn this folder into a Git repo and make the first commit:**
   ```powershell
   git init
   git add .
   git commit -m "Initial commit: Perplexity-style theme for Open WebUI"
   ```

### Create the repo on GitHub

4. Go to **https://github.com/new**
5. **Repository name:** `openwebui-perplexity-theme` (or any name you like)
6. **Description:** e.g. `Perplexity-style light theme for Open WebUI (Docker)`
7. Choose **Public**
8. **Do not** check “Add a README” (you already have one)
9. Click **Create repository**

### Push your code

10. On the new repo page, GitHub shows “push an existing repository from the command line.” In your theme folder, run (replace `YOUR_USERNAME` with your GitHub username):

    ```powershell
    git remote add origin https://github.com/YOUR_USERNAME/openwebui-perplexity-theme.git
    git branch -M main
    git push -u origin main
    ```

11. When asked, sign in to GitHub (browser or token). After that, your theme is live at:
    `https://github.com/YOUR_USERNAME/openwebui-perplexity-theme`

### Make it easier to find

12. On the repo page, click **⚙️ Settings** (or “Add topics”) and add **topics**, e.g.:
    - `open-webui`
    - `openwebui`
    - `theme`
    - `perplexity`
    - `docker`

---

## 3. Share on Hugging Face (optional)

You don’t have to host the code on Hugging Face; most people will use the GitHub repo. If you want it on HF too:

1. Go to **https://huggingface.co/new-repo**
2. Create a **Model** or **Dataset** repo, e.g. `openwebui-perplexity-theme`
3. In the repo description, add a link to your GitHub repo and a one-line summary, e.g.  
   **“Perplexity-style theme for Open WebUI. Clone and build: https://github.com/YOUR_USERNAME/openwebui-perplexity-theme”**
4. Optionally upload the same files (Dockerfile, custom.css, README.md) so the repo is self-contained, or keep it minimal and just point to GitHub.

Then you can share either link:

- **GitHub:** `https://github.com/YOUR_USERNAME/openwebui-perplexity-theme`
- **Hugging Face:** `https://huggingface.co/YOUR_USERNAME/openwebui-perplexity-theme`

---

## 4. Add a screenshot (optional)

1. Take a screenshot of Open WebUI with the theme (e.g. the main chat screen).
2. Save it in the repo as `screenshot.png` (or `assets/screenshot.png`).
3. In `README.md`, near the top, add:
   ```markdown
   ![Screenshot](screenshot.png)
   ```
4. Commit and push:
   ```powershell
   git add screenshot.png README.md
   git commit -m "Add screenshot"
   git push
   ```

That’s it. Once the repo is public and you’ve added topics, people can find it by searching “open webui theme” or “openwebui perplexity” on GitHub.
