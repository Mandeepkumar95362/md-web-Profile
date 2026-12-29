# Frontend Developer Portfolio
<a href="file:///F:/Job%20practice/index.html#skill"> visit Now"</a

file:///F:/Job%20practice/index.html#skill

## Localhost par chalayein (Windows)

1. `start-local.bat` par double-click karein. Error aaye to uski window band karne se pehle message padh lein; zaroorat ho to file ko PowerShell se run karein.
2. Browser `http://localhost:8080/` par khul jayega. Server band karne ke liye khuli hui terminal window mein `Ctrl+C` dabayein.
3. VS Code se chalane ke liye folder open karein aur **F5** dabayein. Chrome launch configuration server ko pehle start karti hai.

Is static site ko chalane ke liye Python, Node.js ya npm install karne ki zaroorat nahi.

## Apply karne se pehle apni details zaroor update karein

- `index.html` mein `Your City`, `hello@example.com` aur LinkedIn/GitHub profile URLs ko apni details se badlein. Apni photo `mandeep.png` file se dikh rahi hai.
- Skills section mein sirf wahi technologies rakhein jin par aap sach mein kaam kar sakte hain.
- Teen sample concept projects aur unke SVG visuals ko apne actual projects, live links aur screenshots se replace karein. Sample concepts ko apna client ya job experience na batayein.
- Page ka title aur description bhi `index.html` ke `<head>` mein aapke naam ke mutabik update karein.

## GitHub Pages par publish karein

1. GitHub par naya **public repository** banayein, jaise `my-portfolio`.
2. Agar Git installed nahi hai to [Git for Windows](https://git-scm.com/download/win) install karein. Phir is folder mein terminal kholkar apna GitHub username aur repo name laga kar chalayein:

   ```powershell
   git init -b main
   git add .
   git commit -m "Create frontend portfolio"
   git remote add origin https://github.com/YOUR-USERNAME/YOUR-REPO.git
   git push -u origin main
   ```

3. GitHub repo mein **Settings → Pages → Build and deployment → Source** ke andar **GitHub Actions** select karein.
4. **Actions** tab mein “Deploy portfolio to GitHub Pages” run complete hone dein. Aapki live site `https://YOUR-USERNAME.github.io/YOUR-REPO/` par hogi.
5. Aage changes publish karne ke liye `git add .`, `git commit -m "Update portfolio"` aur `git push` karein.

GitHub Pages workflow `.github/workflows/pages.yml` mein pehle se set up hai.

## Files

- `index.html` — portfolio content
- `styles.css` — layout, colors aur responsive styling
- `script.js` — mobile menu aur current year
- `mandeep.png` — homepage profile photo
- `assets/` — sample project illustrations (SVG)
