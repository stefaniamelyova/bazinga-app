# Bazinga

A local sarcasm detector. Paste any text, tap ANALYSE, and it tells you how sarcastic it is — backed by a local Ollama LLM running gemma3:4b, with a Sheldon Cooper personality and GIFs to match.

Runs entirely on-device. No internet, no API keys.

---

## What it does

You type or paste text into the chat. Hit ANALYSE. The app sends it to a local Ollama instance, which returns a sarcasm percentage and a witty Sheldon Cooper remark. If it's ≥50% sarcastic, you get a Bazinga GIF. Below that, a "not bazinga" one.

---

## Prerequisites

- [Docker Desktop](https://www.docker.com/products/docker-desktop/) — runs the Ollama model server
- Flutter (stable channel) with iOS Simulator support

---

## Running locally

**1. Start Ollama**

```bash
docker compose up -d
```

First run downloads gemma3:4b (~3GB) and caches it in a Docker volume. Subsequent starts are instant.

**2. Run the app**

```bash
flutter run -d <ios-simulator-id>
```

Get the simulator ID with `flutter devices`.

**3. Stop**

```bash
docker compose down
```

---

## Architecture

```
lib/
  core/
    models/
      sarcasm_result.dart     # { percentage, message } returned by the LLM
    services/
      sarcasm_service.dart    # HTTP call to Ollama, prompt, JSON parsing
      gif_picker.dart         # picks a random GIF from yes/ or no/ by threshold
    theme/
      app_colors.dart
      app_text_styles.dart
    widgets/
      gradient_pill_button.dart
  features/
    home/
      models/
        chat_message.dart     # user message or AI reply (with loading state)
      widgets/
        chat_bubble.dart      # right-aligned user bubble
        reply_bubble.dart     # left-aligned AI bubble (loading → result)
        app_drawer.dart
      home_screen.dart
    onboarding/
    splash/
    info/
```

**Flow:** `HomeScreen._send()` → `SarcasmService.analyse()` → Ollama at `localhost:11434` → parse JSON → `GifPicker.pick()` → update `ReplyBubble`.

**Ollama** runs in Docker with a named volume so the model survives restarts. The entrypoint script (`ollama/entrypoint.sh`) starts the server then pulls gemma3:4b on first boot.

**The prompt** uses calibration examples and explicit sarcasm/sincerity indicators to anchor the model's scoring. Each analysis also receives the last 5 previous results as context, so Sheldon's remarks can reference patterns across the conversation. Two fallback messages handle parse failures and connection errors separately.

---

## GIFs

Drop files into:
- `assets/gif/yes/` — shown when sarcasm ≥ 50%
- `assets/gif/no/` — shown when sarcasm < 50%

Any number of files works. The picker chooses randomly but never repeats the same GIF back-to-back.
