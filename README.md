# Inqira Capstone Presentation

Professional reveal.js presentation for the BYU Capstone project, matching the Inqira brand UI.

## Quick Start

### 1. Install Dependencies
```bash
npm install
```

### 2. Run the Presentation
```bash
npm start
```

This will automatically open the presentation in your browser at `http://localhost:8080`

## 🐳 Docker Setup

**Run with Docker Compose (easiest):**
```bash
docker-compose up -d
```

**Or build and run manually:**
```bash
docker build -t inqira-presentation .
docker run -d -p 8080:8080 inqira-presentation
```

**Deploy to the cloud:**
See [DOCKER.md](DOCKER.md) for deployment guides (Fly.io, Railway, Render, AWS, GCP, DigitalOcean)

## Alternative: Manual Setup

If npm doesn't work, you can also:
```bash
python3 -m http.server 8080
```
Then visit: `http://localhost:8080`

## Presentation Structure (6-7 minutes)

### Timing Guide:
- **Slide 1-2: Problem** (1 min) - Hook with 46% statistic
- **Slide 3-4: Impact & Current Solutions** (1 min) - Scale and why alternatives fail
- **Slide 5: Team** (15 sec) - Quick intro
- **Slide 6-8: Solution & Architecture** (1.5 min) - What we built, how it works
- **Slide 9: Demo** (2.5 min) - Live walkthrough
- **Slide 10-11: Results & Lessons** (1 min) - Validation, limitations
- **Slide 12-13: Future & Impact** (45 sec) - Path forward
- **Slide 14: Closing** (15 sec) - Thank you

**Total: ~6.5 minutes**

## Navigation

- **Arrow Keys** or **Space**: Next slide
- **Arrow Left**: Previous slide
- **Esc**: Overview mode (see all slides)
- **F**: Fullscreen
- **S**: Speaker notes (if added)
- **?**: Help menu

## Customization

### Update Team Photos
Replace the placeholder circles in Slide 5:
```html
<!-- Replace: -->
<div class="team-avatar"></div>

<!-- With: -->
<img src="images/coleman.jpg" class="team-avatar" style="object-fit: cover;">
```

### Add Demo Screenshots
Create a `screenshots/` folder and add images, then in Slide 9:
```html
<img src="screenshots/dashboard.png" style="max-width: 100%; border-radius: 12px; box-shadow: 0 4px 20px rgba(0,0,0,0.1);">
```

### Update Validation Results
In Slide 10, replace placeholder text with actual metrics from your research if you have specific numbers.

## Tips for Presenting

1. **Slide 2-4**: Really emphasize the problem—this is what makes the solution compelling
2. **Slide 6-7**: Don't get too technical; focus on *what* the metrics measure, not *how*
3. **Slide 9**: This is your showcase—have the dashboard open in another tab and switch to it
4. **Slide 11**: Be honest about limitations; shows maturity and understanding

## For Demo Section (Slide 9)

Prepare these views in advance:
1. Qualtrics survey with tracking script embedded (show the code briefly)
2. Inqira dashboard with survey list
3. Drill into a specific response marked "low_quality"
4. Show the behavioral metrics for that response
5. Contrast with an "acceptable" response

## Exporting

To export as PDF:
1. Open in Chrome
2. Append `?print-pdf` to URL: `http://localhost:8080?print-pdf`
3. Print → Save as PDF
4. Use landscape orientation

## Troubleshooting

**Logo not showing?**
- Make sure `website/public/logo.svg` exists
- Or update the path in slides 1 and 14:
  ```html
  <img src="path/to/your/logo.svg" alt="Inqira Logo">
  ```

**Port already in use?**
- Change port in package.json: `"start": "http-server -p 8081 -o"`
- Or kill the process: `lsof -i :8080` then `kill -9 [PID]`

**Spacing looks off?**
- Make sure you ran `npm install` to get reveal.js locally
- Check that `styles.css` is loading properly
- Try a hard refresh: `Cmd+Shift+R` (Mac) or `Ctrl+Shift+R` (Windows)

## File Structure

```
presentation/
├── index.html          # Main presentation file
├── styles.css          # Custom Inqira branding styles
├── package.json        # npm configuration
├── node_modules/       # Dependencies (created by npm install)
│   └── reveal.js/      # Reveal.js framework
├── README.md           # This file
├── SPEAKER_SCRIPT.md   # Detailed speaking notes
└── QUICK_REFERENCE.md  # One-page cheat sheet
```

## Design Details

**Brand Colors:**
- Purple Primary: `#8c52ff`
- Purple Dark: `#260349`
- Blue Accent: `#3b82f6`
- Matching website gradients

**Typography:**
- Inter font family (Google Fonts)
- Weights: 400, 500, 600, 700, 800, 900

**Resolution:**
- Optimized for 1920x1080 (Full HD)
- Responsive down to smaller screens
- 16:9 aspect ratio

## What's Improved

✅ **Fixed spacing** - Proper margins and padding throughout
✅ **Better sizing** - Elements scale properly on all screens
✅ **Consistent layout** - All slides use the same grid system
✅ **Local dependencies** - No reliance on CDN (works offline)
✅ **Custom CSS file** - Easier to maintain and customize
✅ **Proper npm setup** - Professional development workflow

---

Built with ❤️ by the Inqira team | BYU Capstone 2026
