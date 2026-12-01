# Post Analytics Roblox SDK

Use this Luau module from a server Script, not a LocalScript. Enable HTTP requests in the experience and provide the
project key and host using your server-side secret/configuration mechanism. Call `capture` from server game logic:

```lua
local post = PostAnalytics.new(projectKeyFromServerConfig, analyticsHost)
post:capture("round_completed", tostring(player.UserId), { score = score })
```

The module sends through Roblox `HttpService` to `/i/v0/e/` and `/flags/?v=2`. Never put a private server credential in
client-visible game code.
