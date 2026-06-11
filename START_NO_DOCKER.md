# Start Without Docker

This project has two parts:

- `backend`: the local API that safely holds your Pl@ntNet key and saves inventory
- `mobile`: the Expo app that opens on your phone or in a browser

Docker is not required, but the laptop still needs a way to run Python for the backend and Node.js for Expo.

## Option A: This Laptop Already Has Python And Node

From this folder:

```bat
start-backend-no-docker.bat
```

Then open a second Command Prompt:

```bat
start-mobile.bat
```

When Expo opens, scan the QR code with Expo Go on your phone.

## Backend URL

If the app runs on your phone, `localhost` means the phone itself, not the laptop.

In the app, tap **Backend** and use your laptop Wi-Fi IP:

```txt
http://YOUR-LAPTOP-WIFI-IP:8000
```

Find it on Windows with:

```bat
ipconfig
```

Look for the `IPv4 Address` under Wi-Fi.

## Option B: Locked-Down Work Laptop

If your work laptop cannot install Docker, Python, Node.js, or Expo dependencies, it cannot run the full local stack by itself.

The practical choices are:

1. Run the backend on a machine where Python is allowed, then point the app to that machine's URL.
2. Ask IT for Python and Node.js only. You do not need Docker.
3. Host the backend somewhere approved by work IT, then use that hosted backend URL in the app.

The app needs the backend because the Pl@ntNet API key should not be embedded directly in the mobile app.

## Environment File

Create `.env` beside `docker-compose.yml`:

```txt
PLANTNET_API_KEY=your_real_key_here
DATABASE_URL=sqlite:///./data/plants.db
```

