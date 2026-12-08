# MeshCore Open - Feature Documentation

MeshCore Open is an open-source Flutter client for MeshCore LoRa mesh networking devices. These guides describe current user-facing features and their requirements. Reviewed against app `9.5.0+18` on October 11, 2026. Hardware behavior still depends on platform, radio, and firmware.

## Start here

1. Use Keymind Cascade 1.18 or later companion firmware (see [MediaMesh](media-mesh.md)) and [connect a radio](scanner-and-connection.md).
2. Wait for synchronization, then open a [channel](channels.md) or [contact chat](chat-and-messaging.md).
3. For scoped floods, configure [regions](regions.md). For image packets, install the [image model](image-messages.md).
4. If a device or feature is unavailable, use [troubleshooting](troubleshooting.md).

## Table of Contents

1. [Scanner & Connection](scanner-and-connection.md) - BLE scanning, USB serial, and TCP connection with automatic reconnect
2. [Navigation](navigation.md) - App flow, device screen, and quick-switch navigation
3. [Contacts](contacts.md) - Contact management, groups, discovery, nearby-node scan, discovered-contact import/export, and sharing
4. [Chat & Messaging](chat-and-messaging.md) - Direct messages, location sharing, message status, reactions, and retries
5. [Channels](channels.md) - Broadcast channels, communities, channel chat, and auto-resend
6. [Map & Location](map-and-location.md) - Node map, shared pins, path tracing, line-of-sight, and offline caching
7. [Settings](settings.md) - Device settings, app settings, radio configuration, backup/restore, and exports
8. [Map & Location](map-and-location.md) - The map (nodes, team, watched reports), shared pins, path tracing, line-of-sight, and offline caching
9. [Settings](settings.md) - Device settings, app settings, radio configuration, and exports
8. [Notifications](notifications.md) - System notifications, replies from watches and Android Auto, unread badges, and notification preferences
9. [Repeater Management](repeater-management.md) - Repeater hub, status, CLI, telemetry, and neighbors
10. [Additional Features](additional-features.md) - GIF picker, localization, debug logs, SMAZ and Cyr2Lat compression, and more
11. [Routing Paths](routing-paths.md) - Path encoding, validation, device capability detection, and storage
12. [BLE Protocol & Data Layer](ble-protocol.md) - Technical reference for the communication protocol and data architecture
13. [Regions](regions.md) - App and radio default regions, unscoped sends, message labels, and reply regions
14. [Image Messages](image-messages.md) - Model setup, mesh image sending, recovery, and reconstruction
15. [Companion Radio Statistics](radio-statistics.md) - Noise, signal metrics, and airtime
16. [Troubleshooting](troubleshooting.md) - BLE, USB, browser, and firmware issues
18. [Network Map](network-map.md) - Online repeater map, adding and managing repeaters from it, opt-in uploads, and hiding a repeater
19. [Themes](themes.md) - Color themes, custom icons and map markers, chat backgrounds, automatic holiday themes, and holiday message animations
20. [Message Filter](message-filter.md) - Hide spam and repeated channel messages with your own rules, automatic checks, and learning from Spam taps, all on the device
21. [UI Design Reference](design.md) - Contributor reference: theme, typography, spacing, shared widgets, sheets vs dialogs vs pages, states, and localization rules for UI changes
22. [Offline Mode](offline-mode.md) - Read-only view of the last radio's contacts, channels and messages while no radio is connected, and the Connect sheet
23. [Performance Profiling](performance-profiling.md) - Contributor reference: frame and memory baselines, HTTP capture retention, and resetting diagnostic recordings
24. [Chess](games.md) - Play and watch chess games on a channel: invites, challenges, time per move, and how moves are sent and checked
25. [ATAK Plugin](atak-plugin.md) - Sharing the radio with the MeshCore ATAK plugin, and items shared from ATAK
26. [MediaMesh](media-mesh.md) - Photos and voice on a second frequency (`radio2`) of the same radio
27. [Walkie-talkie](walkie-talkie.md) - Push-to-talk on a channel over MediaMesh, heard as it's spoken and kept as a voice message
28. [Update a repeater over LoRa](lora-ota-repeater-tutorial.md) - LoRa OTA from the phone (Repeater Management > LoRa OTA), plus ESP32 Wi-Fi and nRF52 Bluetooth updates for nearby repeaters
29. [Update a Companion](companion-update-tutorial.md) - Settings > Update Companion: nRF52 Bluetooth DFU or ESP32 Wi-Fi OTA
30. [Drone detector](drone-detector.md) - Remote ID drones heard by the phone's Bluetooth, on the map and posted to a channel
31. [MeshCore TEAM](meshcore-team.md) - Seeing MeshCore TEAM users on the team channel, and being seen by them
32. [Sharing a team in one scan](team-setup.md) - One QR code (or Sound link) with the team channel, watched channels and MediaMesh profile
33. [Quick replies](quick-replies.md) - One-tap answers to teammates' alerts, reports and pins, and to watched reports
34. [Who got it](message-reach.md) - Tap a sent channel message to see the repeaters that re-sent it and the teammates who heard it, on a map
35. [Photos on the map](photo-mosaic.md) - Photos received over MediaMesh as thumbnails where they were taken, with a timeline (a toggle)
36. [AR view](ar-view.md) - Hold the phone up to see teammates, pins and watched reports as labels with their distance
37. [Transit cards](transit-watch.md) - A watched transit bot channel (BusBot's #transit) as full cards: ticking arrivals, alerts, trip plans, stops on the map
38. [Team presence](team-presence.md) - How teammates stay on the list: beacons, live/stale/lost, and what the Team tab says when nobody shows up
39. [Alert words](alert-words.md) - Words or phrases that make a channel message count like an @mention: a dark-blue badge, a framed message and a notification even in Mentions only
40. [Live traffic](live-traffic.md) - Packets the companion hears running across the map along their path, in the analyzer's colours (a toggle on the map and in App Settings)

## App Overview

MeshCore Open connects to MeshCore LoRa mesh radios over BLE, USB, or TCP. Once connected, users can:

- **Chat** with other mesh nodes via encrypted direct messages
- **Broadcast** on shared channels (public, hashtag, private, or community-scoped)
- **View nodes on a map** with GPS locations, predicted positions, and path traces
- **Manage repeaters** with CLI access, telemetry, neighbor info, and settings
- **Share contacts** via `meshcore://` URIs and QR codes
- **Share locations** as map pins from chat or the map
- **Scan for nearby nodes** and import/export discovered contacts
- **Configure radio settings** including frequency, power, bandwidth, and spreading factor
- **Cache offline maps** for use without internet connectivity
- **Analyze line-of-sight** between nodes with terrain elevation profiles
- **Play chess** on a channel, or watch other people's games
- **Filter spam** in channels with your own rules and automatic on-device checks
- **Use Android Auto** to hear new messages and reply by voice while driving (Android)

## What needs internet?

| Feature | Internet requirement |
|---|---|
| Radio messaging, region-scoped sends | No internet needed for the mesh transport |
| Mesh image encoding/reconstruction | Local after model installation |
| On-device translation | Local after model installation |
| Model downloads | Internet required |
| GIF search/display, URL image previews, and IPFS image/file uploads | Internet required to upload or retrieve content |
| Map display | Cached tiles work offline; uncached tiles need internet |
| Online network map and opt-in uploads | Internet required |
| Terrain LOS analysis | Elevation lookup needs internet unless the required data is already cached |

## Keeping documentation current

When changing a feature, update its access steps, defaults, platform/firmware requirements, failure states, and screenshots. Keep binary framing details in the protocol reference and implementation links. See [contribution guidelines](../CONTRIBUTING.md).
