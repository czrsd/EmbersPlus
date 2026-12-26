---@meta

---@class ABP_Background_C : AStaticMeshActor
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Guide UStaticMeshComponent
---@field Lerping boolean
---@field IntroBlur FBP_Background_CIntroBlur
local ABP_Background_C = {}

---@param Parameter FName
---@param Float float
---@param Alpha float
function ABP_Background_C:LerpMaterialParameter(Parameter, Float, Alpha) end
function ABP_Background_C:ReceiveBeginPlay() end
---@param DeltaSeconds float
function ABP_Background_C:ReceiveTick(DeltaSeconds) end
function ABP_Background_C:Event_Event() end
---@param EntryPoint int32
function ABP_Background_C:ExecuteUbergraph_BP_Background(EntryPoint) end
function ABP_Background_C:IntroBlur__DelegateSignature() end


