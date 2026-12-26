---@meta

---@class ABP_AutoCamera_C : ACameraActor
---@field UberGraphFrame FPointerToUberGraphFrame
---@field SceneCaptureComponent2D USceneCaptureComponent2D
---@field SingleKeyWidth float
---@field KeyboardHeightOffset float
---@field DefaultRange FIntPoint
---@field LocalRange FIntPoint
---@field TargetLocation FVector
---@field FOV float
---@field Height float
local ABP_AutoCamera_C = {}

ABP_AutoCamera_C['Jump to Destination'] = function(self) end
---@param FOV float
function ABP_AutoCamera_C:SetFOV(FOV) end
function ABP_AutoCamera_C:Update() end
---@param Range FIntPoint
function ABP_AutoCamera_C:SetRange(Range) end
---@param AR float
---@param FOVx float
---@param Range__Wh_ FVector2D
function ABP_AutoCamera_C:FitGetPosition(AR, FOVx, Range__Wh_) end
---@param Range__White_ FIntPoint
function ABP_AutoCamera_C:UpdatePosition(Range__White_) end
function ABP_AutoCamera_C:ReceiveBeginPlay() end
---@param DeltaSeconds float
function ABP_AutoCamera_C:ReceiveTick(DeltaSeconds) end
---@param EntryPoint int32
function ABP_AutoCamera_C:ExecuteUbergraph_BP_AutoCamera(EntryPoint) end


