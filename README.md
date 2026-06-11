# Propagate Pl@ntNet Camera App

This version adds the missing workflow:

**Main screen + button → take plant photo → send to backend → identify through Pl@ntNet → save to inventory.**

## 1. Put your Pl@ntNet key in `.env`

In the root folder, create or update:

```txt
.env
```

Add:

```txt
PLANTNET_API_KEY=your_real_key_here
```

You said you already put your key in, so keep your existing `.env` if it already has `PLANTNET_API_KEY`.

## 2. Start backend

From the root folder:

```bat
docker compose up -d --build
docker compose ps
```

Then test:

```txt
http://localhost:8000/health
http://localhost:8000/docs
```

## 3. Start mobile app

Open a second Command Prompt:

```bat
cd mobile
npm install
npx expo start --lan --clear
```

## 4. Phone connection note

If using Expo Go on your phone, the phone must reach your computer's backend using your computer Wi-Fi IP.

Example:

```txt
http://192.168.2.45:8000
```

In the app, tap **Backend** on the main screen and enter your backend URL.

## Main endpoints

- `GET /health`
- `GET /plants`
- `POST /plants`
- `POST /identify`
- `POST /identify-and-save`
