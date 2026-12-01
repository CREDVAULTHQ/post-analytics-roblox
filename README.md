# Post Analytics SDK for Roblox

CredVault Post Analytics is a hosted analytics service for developers and businesses. The Luau module sends events from server-side game logic.

## Install in Roblox Studio

Import `PostAnalytics.rbxmx`, then place its `PostAnalytics` ModuleScript in `ServerScriptService` or another server-only container. Enable **Allow HTTP Requests** in the experience's security settings.

## Capture an event

```lua
local PostAnalytics = require(game.ServerScriptService.PostAnalytics)
local post = PostAnalytics.new(projectKeyFromServerConfig, "https://post.credvault.net")
post:capture("round_completed", tostring(player.UserId), { score = score })
```

Keep the project key in server-only configuration; never put it in a LocalScript. This module uses Roblox `HttpService` and sends to `/i/v0/e/` and `/flags/?v=2`. See the included `LICENSE` for package terms.
