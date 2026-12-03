# Spotify for Wink

The bundled Spotify player for [Wink](https://github.com/myneid/wink), published as a portable web-plugin example. Requires Wink 0.8.0 or later on macOS 13+. Older Wink hosts do not provide the streaming-token bridge.

## Use it

Install [Wink](https://github.com/myneid/wink/releases/latest), then choose **Apps → Spotify → Connect with Spotify**. Spotify opens in your browser for consent. Choose **Play in Wink** to use Spotify’s Web Playback SDK without a separate Spotify app. Premium is required. Existing users must disconnect and reconnect once to grant streaming permission. This is experimental: SDK/iframe initialization passes, but audible account playback remains unverified.

On Wink 0.9.7 or later, choose **Apps → Manage Apps… → Check for updates**, then **Update** beside Spotify. Reopen Spotify after the update. Wink verifies the official publisher signature and keeps its bundled fallback. Earlier hosts require a Wink update first. Do not use the generic GitHub installer for Spotify.

To publish: bump manifest.json, run `swift sign-release.swift` on the publisher Mac, and attach the resulting `spotify.cms` to the latest stable GitHub release. The updater reads only the signed payload, never unsigned files from the repository.

## Features

Keyboard-driven player, album artwork, artist/album/track search, artist discographies with release-type filters, album track lists and full-album playback, liked songs, playlist browsing, queue viewing/addition, device selection, play/pause, skip, seek, volume, shuffle and repeat. Space toggles playback, N/P skip, and / focuses search.

## OAuth and access

The public Wink client ID is bundled; no client secret or developer registration is needed by users. Uses PKCE via Wink's native bridge, with callback `http://127.0.0.1:43821/callback`. Refresh tokens stay in macOS Keychain. The bundled SDK receives a short-lived access token through the native bridge; no credentials are stored in this repository.

**The Spotify app is currently in development mode.** Only accounts authorized under Spotify's current development rules can use it. A public download is not unrestricted Spotify access. Public availability requires Spotify approval; playback controls require an eligible Premium account. Live account login and playback have not yet been end-to-end verified.

## Development

`manifest.json`, `index.html`, `app.js`, and `style.css` match Wink's bundled `Resources/Plugins/org.blink.spotify` package. No dependencies or build scripts. See the [plugin API](https://github.com/myneid/wink/blob/main/docs/plugins.md). The HTML/CSS/JS contract is designed to be portable; Blink/iOS is not implemented or tested. This is a terminal-style web UI, not a PTY/Kitty-graphics TUI.

To try changes, copy these four files into a Wink source checkout's bundled package directory and build Wink. Host native changes belong in the Wink repository. Keep the two copies synchronized when releasing.

Playlist editing, library mutation and podcasts are not implemented. Unofficial project; not affiliated with Spotify.

## License

GPL-3.0; see [LICENSE](LICENSE).

The built-in Wink playback device connects and is selected automatically when Spotify opens. Audio may require clicking **Play in Wink** to satisfy browser activation. You can still explicitly choose another device.

### Album-first listening

Search defaults to **Artists**. Search an artist, choose **Albums →**, then **Tracks →** to open an album. **Play album** plays the full album; playing a track inside an album starts there and continues in album order (subject to your shuffle/repeat settings). Use **← Back** to return. Albums, singles/EPs, compilations and guest appearances have separate filters; **Load more** continues paginated results. Requires a Wink host with the artist-albums and album-tracks bridge endpoints (not present in 0.8.1).

Open **Liked songs** or a playlist and choose **Shuffle all** to shuffle the full collection on your selected device. Bundled in Wink 0.9.6.
