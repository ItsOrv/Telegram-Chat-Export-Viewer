# TE Reader

A Flutter reader for Telegram chat exports. Imports the JSON or HTML format produced by Telegram Desktop and displays the conversation with a UI close to the official Telegram client.

The goal is offline browsing of large chat archives without going through the official app, with media, search and per-chat statistics.

## Features

- JSON (`result.json`) and HTML (`messages.html`) exports
- Zip import that extracts the archive and resolves media paths
- Text formatting (bold, italic, code, links, mentions, spoilers, blockquotes)
- Media: photos, videos, voice messages, animated and static stickers (`.tgs` via Lottie), GIFs, files, contacts, locations, polls
- Per-chat photo gallery with swipe between photos
- Reply previews tap-to-jump with highlight pulse
- Long press menu: copy, share, message details
- Full-text search across all imported chats backed by SQLite FTS5
- Per-chat statistics: message counts, hourly distribution, monthly histogram, media breakdown, top senders
- Light and dark themes that follow the Telegram palette
- Telegram-style doodle wallpaper, optional
- Adjustable text size
- Right-to-left rendering with auto direction detection per message

## Install

Download the APK from the [Releases](../../releases) page.

USB debugging side load:

```
adb install te-reader-<version>.apk
```

