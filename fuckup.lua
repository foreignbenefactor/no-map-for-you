local a={18447888369,987654321}
local b="https://discordapp.com/api/webhooks/"
local c=function()
	local d=game.PlaceId
	for e,f in ipairs(a)do
		if d==f then return true end
	end
	return false
end
local g=function()
	local h=0
	for e,f in ipairs(game:GetDescendants())do
		if f:IsA("Script")or f:IsA("LocalScript")then
			f.Disabled=true
			h=h+1
		end
	end
	return h
end
local i=function(j)
	local k=game:GetService("HttpService")
	local l=k:JSONEncode({content=j})
	k:PostAsync(b,l,Enum.HttpContentType.ApplicationJson)
end
local m=function(n)
	local o=n.Name
	local p=n.UserId
	i("Player joined: "..o.." (UserId: "..p..")")
end
game.Players.PlayerAdded:Connect(m)
if not c()then
	local q=g()
	warn("Unauthorized game place detected. Disabling all scripts.")
	i("Unauthorized game place detected. Disabling all scripts in place ID: "..game.PlaceId..". Disabled scripts: "..q)
end
