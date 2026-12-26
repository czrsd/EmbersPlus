---@meta

---@class FDiscordActivityInfo
---@field Details FString
---@field State FString
---@field LargeImageKey FString
---@field LargeImageTooltip FString
---@field SmallImageKey FString
---@field SmallImageTooltip FString
---@field StartTime FDateTime
---@field EndTime FDateTime
---@field PartySize int32
---@field PartyMaxSize int32
---@field PartyID FString
---@field JoinSecret FString
---@field SpectateSecret FString
local FDiscordActivityInfo = {}



---@class FDiscordUser
---@field ID FString
---@field Username FString
---@field Discriminator FString
---@field bIsBot boolean
local FDiscordUser = {}



---@class UDiscordInterface : UBlueprintFunctionLibrary
local UDiscordInterface = {}

function UDiscordInterface:TickDiscord() end
function UDiscordInterface:ShutdownDiscord() end
---@param Activity FDiscordActivityInfo
function UDiscordInterface:SetActivity(Activity) end
function UDiscordInterface:RegisterApplicationSteam() end
---@param Command FString
function UDiscordInterface:RegisterApplication(Command) end
---@param ClientId FString
function UDiscordInterface:InitializeDiscord(ClientId) end
---@param User FDiscordUser
function UDiscordInterface:GetDiscordUser(User) end
function UDiscordInterface:GetDiscordToken() end
function UDiscordInterface:ClearActivity() end
---@param OnDiscordUserSpectate FBindOnUserSpectateOnDiscordUserSpectate
function UDiscordInterface:BindOnUserSpectate(OnDiscordUserSpectate) end
---@param OnDiscordUserJoinRequest FBindOnUserJoinRequestOnDiscordUserJoinRequest
function UDiscordInterface:BindOnUserJoinRequest(OnDiscordUserJoinRequest) end
---@param OnDiscordUserJoin FBindOnUserJoinOnDiscordUserJoin
function UDiscordInterface:BindOnUserJoin(OnDiscordUserJoin) end
---@param OnDiscordInvite FBindOnUserInviteOnDiscordInvite
function UDiscordInterface:BindOnUserInvite(OnDiscordInvite) end
---@param OnDiscordUserUpdate FBindOnDiscordUserUpdateOnDiscordUserUpdate
function UDiscordInterface:BindOnDiscordUserUpdate(OnDiscordUserUpdate) end
---@param OnDiscordTokenGet FBindOnDiscordTokenGetOnDiscordTokenGet
function UDiscordInterface:BindOnDiscordTokenGet(OnDiscordTokenGet) end
---@param OnDiscordUserJoin FBindEventsOnDiscordUserJoin
---@param OnDiscordUserSpectate FBindEventsOnDiscordUserSpectate
---@param OnDiscordUserJoinRequest FBindEventsOnDiscordUserJoinRequest
---@param OnDiscordInvite FBindEventsOnDiscordInvite
function UDiscordInterface:BindEvents(OnDiscordUserJoin, OnDiscordUserSpectate, OnDiscordUserJoinRequest, OnDiscordInvite) end


