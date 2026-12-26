---@meta

---@class ABP_DiscordMan_C : AActor
---@field UberGraphFrame FPointerToUberGraphFrame
---@field DefaultSceneRoot USceneComponent
---@field TierUpdate FBP_DiscordMan_CTierUpdate
---@field Details FString
---@field State FString
---@field StartTime FString
---@field Tries int32
---@field ID FString
---@field UserRetrieved FBP_DiscordMan_CUserRetrieved
---@field bVerbose boolean
local ABP_DiscordMan_C = {}

---@param SaveGame USaveGame
---@param bSuccess boolean
function ABP_DiscordMan_C:Completed_849551424E72CC11AC5FC4BFE658BE9F(SaveGame, bSuccess) end
---@param SaveGame USaveGame
---@param bSuccess boolean
function ABP_DiscordMan_C:Completed_624BCD8F487E7C5EFA5B47B10E8EAD8F(SaveGame, bSuccess) end
---@param SaveGame USaveGame
---@param bSuccess boolean
function ABP_DiscordMan_C:Completed_624BCD8F487E7C5EFA5B47B1177AE5FE(SaveGame, bSuccess) end
function ABP_DiscordMan_C:ReceiveBeginPlay() end
---@param DeltaSeconds float
function ABP_DiscordMan_C:ReceiveTick(DeltaSeconds) end
---@param EndPlayReason EEndPlayReason::Type
function ABP_DiscordMan_C:ReceiveEndPlay(EndPlayReason) end
function ABP_DiscordMan_C:ReceiveDestroyed() end
---@param User FDiscordUser
ABP_DiscordMan_C['User Update Event'] = function(self, User) end
function ABP_DiscordMan_C:UserRetrieved_Event() end
---@param Token FString
ABP_DiscordMan_C['Discord Token Get'] = function(self, Token) end
---@param EntryPoint int32
function ABP_DiscordMan_C:ExecuteUbergraph_BP_DiscordMan(EntryPoint) end
function ABP_DiscordMan_C:UserRetrieved__DelegateSignature() end
---@param Tier EBuildTier::Type
function ABP_DiscordMan_C:TierUpdate__DelegateSignature(Tier) end


