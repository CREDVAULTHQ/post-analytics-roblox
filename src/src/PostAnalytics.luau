-- Server-side Luau module. Requires HttpService HTTP requests enabled for the experience.
local HttpService = game:GetService("HttpService")

local PostAnalytics = {}
PostAnalytics.__index = PostAnalytics

function PostAnalytics.new(apiKey: string, host: string)
	assert(type(apiKey) == "string" and apiKey ~= "", "Project API key is required")
	assert(type(host) == "string" and (string.sub(host, 1, 8) == "https://" or string.sub(host, 1, 7) == "http://"), "Host must be an absolute HTTP(S) URL")
	return setmetatable({ apiKey = apiKey, host = string.gsub(host, "/+$", ""), optedOut = false }, PostAnalytics)
end

function PostAnalytics:capture(eventName: string, distinctId: string, properties: {[string]: any}?)
	if self.optedOut then return end
	assert(eventName ~= "" and distinctId ~= "", "Event and distinct ID are required")
	local eventProperties = properties or {}
	eventProperties["$lib"] = "post-analytics-roblox"
	eventProperties["$lib_version"] = "0.1.0"
	return HttpService:RequestAsync({
		Url = self.host .. "/i/v0/e/",
		Method = "POST",
		Headers = { ["Content-Type"] = "application/json" },
		Body = HttpService:JSONEncode({ api_key = self.apiKey, event = eventName, distinct_id = distinctId, properties = eventProperties }),
	})
end

function PostAnalytics:loadFeatureFlags(distinctId: string)
	return HttpService:RequestAsync({
		Url = self.host .. "/flags/?v=2",
		Method = "POST",
		Headers = { ["Content-Type"] = "application/json" },
		Body = HttpService:JSONEncode({ api_key = self.apiKey, distinct_id = distinctId }),
	})
end

function PostAnalytics:optOut() self.optedOut = true end
function PostAnalytics:optIn() self.optedOut = false end

return PostAnalytics
