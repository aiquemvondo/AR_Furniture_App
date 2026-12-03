# AR_Furniture_App
AR furniture app with Flutter. 
# AR Furniture App

A Flutter **web** app that shows home decor furniture in 3D and lets you place it in your room with **augmented reality (AR)** on an iPhone.

- Built with Flutter, using the `model_viewer_plus` package for 3D and AR
- Developed in WSL (Ubuntu) on Windows, with no Mac required
- AR runs through Apple's **Quick Look** in **Safari** on iPhone

**Live demo (open on an iPhone, in Safari):** https://ar-furniture-app.netlify.app/

## How it works

```
Computer (build + serve)                          iPhone
┌────────────────────────┐                  ┌──────────────────┐
│ Flutter web build      │   HTTPS link     │ Safari           │
│ Python web server      │ ───────────────▶ │ 3D viewer       │
│ cloudflared tunnel     │  (public tunnel) │ AR button        │
└────────────────────────┘                  │ Quick Look (AR)  │
                                            └──────────────────┘
```

## What you need

| Item | Details |
|---|---|
| Computer | Linux, WSL (Ubuntu), or macOS with a terminal |
| Flutter SDK | Stable channel, `flutter doctor` should run |
| Python 3 | Used as a simple web server |
| `cloudflared` | Creates a public HTTPS link to the local server |
| iPhone | Using **Safari** (not Chrome), with internet access |

## Run it (step by step)

### 1. Get the code
```bash
git clone https://github.com/aiquemvondo/AR_Furniture_App.git
cd AR_Furniture_App
flutter pub get
```

### 2. Install `cloudflared` (once, Ubuntu/WSL)
```bash
curl -L --output cloudflared.deb https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-linux-amd64.deb
sudo dpkg -i cloudflared.deb
```
For other systems, see Cloudflare's `cloudflared` install docs.

### 3. Build the web app
```bash
flutter build web --release
```

### 4. Terminal 1: serve the app
```bash
python3 -m http.server 8080 --directory build/web
```
Check it responds (optional):
```bash
curl -I http://localhost:8080
```
Expected: `HTTP/1.0 200 OK`.

### 5. Terminal 2: create the public link
```bash
cloudflared tunnel --url http://localhost:8080
```
After a few seconds it prints a link like `https://something-random.trycloudflare.com`. Copy it.

### 6. Open it on the iPhone
1. Send the link to the iPhone (Messages, Notes or AirDrop).
2. Open it in **Safari**.
3. Tap a furniture card and wait for the 3D model (the sofa is about 14 MB, so allow 20 to 30 seconds on first load).
4. Tap the **AR cube button** (bottom right of the viewer) and allow camera access.
5. Move the phone slowly over the floor, then place the furniture.

Keep both terminals open while testing. Press `Ctrl+C` in each to stop.

## Troubleshooting

| Symptom | Fix |
|---|---|
| Link won't load | Make sure both terminals are still running |
| Gray box instead of the 3D model | Wait 30 seconds, or check `curl -I http://localhost:8080/models/sofa.glb` returns `200` |
| No AR button | Use Safari on iPhone, not Chrome or a desktop browser |
| Link stopped working after a restart | Free tunnels get a new link each run, so copy the new one |
| Changes to code not showing | Re-run `flutter build web --release` and restart the Python server |

## Project structure

| Path | Purpose |
|---|---|
| `lib/main.dart` | Starts the app, sets the theme and first screen |
| `lib/furniture.dart` | Furniture data (name, price, model file) |
| `lib/catalog_screen.dart` | Grid of all furniture |
| `lib/detail_screen.dart` | 3D viewer and AR button for one item |
| `web/models/` | `.glb` 3D models, served as plain web files |
| `web/index.html` | Loads the `<model-viewer>` script |

## Notes

- AR needs a real iPhone camera, so it does not work on desktop browsers or simulators.
- AR here uses Apple's Quick Look. It is a web app with AR, not a native iOS app.
- Android devices were not tested.
