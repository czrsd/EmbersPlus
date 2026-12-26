---@meta

---@class UW_ToastInfo_C : UUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field NewAnimation UWidgetAnimation
---@field Image UImage
---@field Image_LeftBar_1 UImage
---@field Image_LeftGrad UImage
---@field Image_Progress UImage
---@field TextBlock_191 UTextBlock
---@field Body FString
---@field Duration float
---@field Timer FTimerHandle
---@field Instant boolean
---@field Alpha float
local UW_ToastInfo_C = {}

function UW_ToastInfo_C:Finished_B578BDEF430A4FFFD3C17884A7434692() end
function UW_ToastInfo_C:Finished_A934DEFA4E937D2646FC9289F9F98D27() end
function UW_ToastInfo_C:Construct() end
UW_ToastInfo_C['Time\'s Up!'] = function(self) end
---@param MyGeometry FGeometry
---@param InDeltaTime float
function UW_ToastInfo_C:Tick(MyGeometry, InDeltaTime) end
---@param EntryPoint int32
function UW_ToastInfo_C:ExecuteUbergraph_W_ToastInfo(EntryPoint) end


