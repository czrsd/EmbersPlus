---@meta

---@class URenderProgress_C : UUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field ETA UTextBlock
---@field ExitButton UW_EmberButton_C
---@field FileText UTextBlock
---@field FunText UTextBlock
---@field P_Bar UImage
---@field ProgPercent UTextBlock
---@field StatusText UTextBlock
---@field Text_EfficiencyL UTextBlock
---@field Text_EfficiencyR UTextBlock
---@field Text_FramesL UTextBlock
---@field Text_FramesR UTextBlock
---@field W_DropShadow UW_DropShadow_C
---@field Ticks int32
---@field SecPassed float
---@field SecLastETA float
---@field FlavorText FString
---@field ['Last fun text time'] float
---@field ['Average Time Per Frame'] float
---@field ['Remaining Time Wavy'] float
---@field ['Remaining Time Stable'] float
---@field Efficiency float
local URenderProgress_C = {}

---@param NewParam FText
URenderProgress_C['Estimate Remaining Time Text'] = function(self, NewParam) end
---@param text FTimespan
URenderProgress_C['Estimate Remaining Time'] = function(self, text) end
---@param Duration float
function URenderProgress_C:GetFinalTime(Duration) end
---@param Seconds float
function URenderProgress_C:GetProgressTime(Seconds) end
---@param Percent FText
function URenderProgress_C:GetProgressPercentText(Percent) end
---@param _0__1 float
function URenderProgress_C:GetProgressPercent(_0__1) end
function URenderProgress_C:Construct() end
---@param MyGeometry FGeometry
---@param InDeltaTime float
function URenderProgress_C:Tick(MyGeometry, InDeltaTime) end
URenderProgress_C['BndEvt__ExitButton_K2Node_ComponentBoundEvent_0_On Clicked__DelegateSignature'] = function(self) end
URenderProgress_C['Cancel render confirmed'] = function(self) end
---@param EntryPoint int32
function URenderProgress_C:ExecuteUbergraph_RenderProgress(EntryPoint) end


