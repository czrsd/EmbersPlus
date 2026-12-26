---@meta

---@class UW_Errr_C : UUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field InAnim UWidgetAnimation
---@field ClickBlocker UButton
---@field DiscordButton UButton
---@field ErrorBody UTextBlock
---@field ErrorTitle UTextBlock
---@field Image_80 UImage
---@field Image_152 UImage
---@field RestartButton UButton
---@field Shade UImage
local UW_Errr_C = {}

---@param Error_Title FText
---@param Error_Body FText
UW_Errr_C['Set Error'] = function(self, Error_Title, Error_Body) end
function UW_Errr_C:BndEvt__RestartButton_K2Node_ComponentBoundEvent_1_OnButtonClickedEvent__DelegateSignature() end
function UW_Errr_C:BndEvt__DiscordButton_K2Node_ComponentBoundEvent_0_OnButtonClickedEvent__DelegateSignature() end
function UW_Errr_C:Construct() end
---@param EntryPoint int32
function UW_Errr_C:ExecuteUbergraph_W_Errr(EntryPoint) end


