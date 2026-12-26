---@meta

---@class AMagicLeapSharedWorldGameMode : AGameMode
---@field SharedWorldData FMagicLeapSharedWorldSharedData
---@field OnNewLocalDataFromClients FMagicLeapSharedWorldGameModeOnNewLocalDataFromClients
---@field PinSelectionConfidenceThreshold float
---@field ChosenOne AMagicLeapSharedWorldPlayerController
local AMagicLeapSharedWorldGameMode = {}

function AMagicLeapSharedWorldGameMode:SendSharedWorldDataToClients() end
function AMagicLeapSharedWorldGameMode:SelectChosenOne() end
function AMagicLeapSharedWorldGameMode:MagicLeapOnNewLocalDataFromClients__DelegateSignature() end
---@param NewSharedWorldData FMagicLeapSharedWorldSharedData
function AMagicLeapSharedWorldGameMode:DetermineSharedWorldData(NewSharedWorldData) end


---@class AMagicLeapSharedWorldGameState : AGameState
---@field SharedWorldData FMagicLeapSharedWorldSharedData
---@field AlignmentTransforms FMagicLeapSharedWorldAlignmentTransforms
---@field OnSharedWorldDataUpdated FMagicLeapSharedWorldGameStateOnSharedWorldDataUpdated
---@field OnAlignmentTransformsUpdated FMagicLeapSharedWorldGameStateOnAlignmentTransformsUpdated
local AMagicLeapSharedWorldGameState = {}

function AMagicLeapSharedWorldGameState:OnReplicate_SharedWorldData() end
function AMagicLeapSharedWorldGameState:OnReplicate_AlignmentTransforms() end
function AMagicLeapSharedWorldGameState:MagicLeapSharedWorldEvent__DelegateSignature() end
function AMagicLeapSharedWorldGameState:CalculateXRCameraRootTransform() end


---@class AMagicLeapSharedWorldPlayerController : APlayerController
local AMagicLeapSharedWorldPlayerController = {}

---@param LocalWorldReplicationData FMagicLeapSharedWorldLocalData
function AMagicLeapSharedWorldPlayerController:ServerSetLocalWorldData(LocalWorldReplicationData) end
---@param InAlignmentTransforms FMagicLeapSharedWorldAlignmentTransforms
function AMagicLeapSharedWorldPlayerController:ServerSetAlignmentTransforms(InAlignmentTransforms) end
function AMagicLeapSharedWorldPlayerController:IsChosenOne() end
---@param bChosenOne boolean
function AMagicLeapSharedWorldPlayerController:ClientSetChosenOne(bChosenOne) end
function AMagicLeapSharedWorldPlayerController:ClientMarkReadyForSendingLocalData() end
function AMagicLeapSharedWorldPlayerController:CanSendLocalDataToServer() end


---@class FMagicLeapSharedWorldAlignmentTransforms
---@field AlignmentTransforms TArray<FTransform>
local FMagicLeapSharedWorldAlignmentTransforms = {}



---@class FMagicLeapSharedWorldLocalData
---@field LocalPins TArray<FMagicLeapSharedWorldPinData>
local FMagicLeapSharedWorldLocalData = {}



---@class FMagicLeapSharedWorldPinData
---@field PinID FGuid
---@field PinState FMagicLeapARPinState
local FMagicLeapSharedWorldPinData = {}



---@class FMagicLeapSharedWorldSharedData
---@field PinIDs TArray<FGuid>
local FMagicLeapSharedWorldSharedData = {}



