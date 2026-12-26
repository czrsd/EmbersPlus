---@meta

---@class ABP_KeyLight_C : AActor
---@field UberGraphFrame FPointerToUberGraphFrame
---@field ImageOverlay UStaticMeshComponent
---@field SpotLight USpotLightComponent
---@field Blight5 UStaticMeshComponent
---@field Noiser UStaticMeshComponent
---@field Scene USceneComponent
---@field Alpha float
---@field Color FLinearColor
---@field TargetSphereScale FVector
---@field ConstSphereScale FVector
---@field SphereAlpha float
---@field SphereMat UMaterialInstanceDynamic
---@field bActive boolean
---@field TargetLightIntensity float
---@field RealLight boolean
local ABP_KeyLight_C = {}

function ABP_KeyLight_C:KeyLightOff() end
---@param Color FLinearColor
function ABP_KeyLight_C:KeyLightOn(Color) end
---@param DeltaSeconds float
function ABP_KeyLight_C:ReceiveTick(DeltaSeconds) end
function ABP_KeyLight_C:ReceiveBeginPlay() end
---@param EntryPoint int32
function ABP_KeyLight_C:ExecuteUbergraph_BP_KeyLight(EntryPoint) end


