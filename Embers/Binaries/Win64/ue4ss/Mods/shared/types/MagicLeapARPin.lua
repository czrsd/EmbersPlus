---@meta

---@class FMagicLeapARPinState
---@field Confidence float
---@field ValidRadius float
---@field RotationError float
---@field TranslationError float
local FMagicLeapARPinState = {}



---@class UMagicLeapARPinComponent : USceneComponent
---@field ObjectUID FString
---@field UserIndex int32
---@field AutoPinType EMagicLeapAutoPinType
---@field bShouldPinActor boolean
---@field PinDataClass TSubclassOf<UMagicLeapARPinSaveGame>
---@field OnPersistentEntityPinned FMagicLeapARPinComponentOnPersistentEntityPinned
---@field OnPersistentEntityPinLost FMagicLeapARPinComponentOnPersistentEntityPinLost
---@field PinnedCFUID FGuid
---@field PinnedSceneComponent USceneComponent
---@field PinData UMagicLeapARPinSaveGame
local UMagicLeapARPinComponent = {}

function UMagicLeapARPinComponent:UnPin() end
---@param ComponentToPin USceneComponent
function UMagicLeapARPinComponent:PinSceneComponent(ComponentToPin) end
function UMagicLeapARPinComponent:PinRestoredOrSynced() end
---@param ActorToPin AActor
function UMagicLeapARPinComponent:PinActor(ActorToPin) end
---@param bRestoredOrSynced boolean
function UMagicLeapARPinComponent:PersistentEntityPinned__DelegateSignature(bRestoredOrSynced) end
function UMagicLeapARPinComponent:PersistentEntityPinLost__DelegateSignature() end
function UMagicLeapARPinComponent:IsPinned() end
---@param State FMagicLeapARPinState
function UMagicLeapARPinComponent:GetPinState(State) end
---@param PinID FGuid
function UMagicLeapARPinComponent:GetPinnedPinID(PinID) end
---@param PinDataClass TSubclassOf<UMagicLeapARPinSaveGame>
function UMagicLeapARPinComponent:GetPinData(PinDataClass) end


---@class UMagicLeapARPinFunctionLibrary : UBlueprintFunctionLibrary
local UMagicLeapARPinFunctionLibrary = {}

---@param Delegate FUnBindToOnMagicLeapARPinUpdatedDelegateDelegate
function UMagicLeapARPinFunctionLibrary:UnBindToOnMagicLeapARPinUpdatedDelegate(Delegate) end
function UMagicLeapARPinFunctionLibrary:IsTrackerValid() end
---@param Count int32
function UMagicLeapARPinFunctionLibrary:GetNumAvailableARPins(Count) end
---@param SearchPoint FVector
---@param PinID FGuid
function UMagicLeapARPinFunctionLibrary:GetClosestARPin(SearchPoint, PinID) end
---@param NumRequested int32
---@param Pins TArray<FGuid>
function UMagicLeapARPinFunctionLibrary:GetAvailableARPins(NumRequested, Pins) end
---@param State FMagicLeapARPinState
function UMagicLeapARPinFunctionLibrary:GetARPinStateToString(State) end
---@param PinID FGuid
---@param State FMagicLeapARPinState
function UMagicLeapARPinFunctionLibrary:GetARPinState(PinID, State) end
---@param PinID FGuid
---@param Position FVector
---@param Orientation FRotator
---@param PinFoundInEnvironment boolean
function UMagicLeapARPinFunctionLibrary:GetARPinPositionAndOrientation_TrackingSpace(PinID, Position, Orientation, PinFoundInEnvironment) end
---@param PinID FGuid
---@param Position FVector
---@param Orientation FRotator
---@param PinFoundInEnvironment boolean
function UMagicLeapARPinFunctionLibrary:GetARPinPositionAndOrientation(PinID, Position, Orientation, PinFoundInEnvironment) end
function UMagicLeapARPinFunctionLibrary:DestroyTracker() end
function UMagicLeapARPinFunctionLibrary:CreateTracker() end
---@param Delegate FBindToOnMagicLeapARPinUpdatedDelegateDelegate
function UMagicLeapARPinFunctionLibrary:BindToOnMagicLeapARPinUpdatedDelegate(Delegate) end


---@class UMagicLeapARPinSaveGame : USaveGame
---@field PinnedID FGuid
---@field ComponentWorldTransform FTransform
---@field PinTransform FTransform
local UMagicLeapARPinSaveGame = {}



---@class UMagicLeapARPinSettings : UObject
---@field UpdateCheckFrequency float
---@field OnUpdatedEventTriggerDelta FMagicLeapARPinState
local UMagicLeapARPinSettings = {}



