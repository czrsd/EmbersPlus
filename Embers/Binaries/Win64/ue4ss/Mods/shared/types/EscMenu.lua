---@meta

---@class UEscMenu_C : UUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Peek UWidgetAnimation
---@field FadeOut UWidgetAnimation
---@field ExitAnim UWidgetAnimation
---@field OpenAnim UWidgetAnimation
---@field Button_BackToMenu UW_EmberButton_C
---@field Button_ClickOut UButton
---@field Button_Close UButton
---@field Button_Render UW_EmberButton_C
---@field Image_211 UImage
---@field Image_300 UImage
---@field W_DropShadow UW_DropShadow_C
---@field W_PlayOptions UW_PlayOptions_C
---@field Changed FEscMenu_CChanged
---@field CloseEv FEscMenu_CCloseEv
local UEscMenu_C = {}

function UEscMenu_C:Finished_A22760F8403AE6F77A31629E84221767() end
function UEscMenu_C:Finished_A22760F8403AE6F77A31629E684B2713() end
function UEscMenu_C:Finished_A22760F8403AE6F77A31629E901A3B55() end
function UEscMenu_C:Construct() end
---@param MyGeometry FGeometry
---@param InDeltaTime float
function UEscMenu_C:Tick(MyGeometry, InDeltaTime) end
UEscMenu_C['Options Changed'] = function(self) end
---@param Value float
function UEscMenu_C:BndEvt__StyleExpandedMenuItem_K2Node_ComponentBoundEvent_1_OnEdit__DelegateSignature(Value) end
function UEscMenu_C:BndEvt__Button_Close_K2Node_ComponentBoundEvent_2_OnButtonClickedEvent__DelegateSignature() end
function UEscMenu_C:BndEvt__Button_ClickOut_K2Node_ComponentBoundEvent_3_OnButtonClickedEvent__DelegateSignature() end
function UEscMenu_C:BndEvt__Button_ClickOut_K2Node_ComponentBoundEvent_4_OnButtonPressedEvent__DelegateSignature() end
function UEscMenu_C:BndEvt__Button_ClickOut_K2Node_ComponentBoundEvent_5_OnButtonReleasedEvent__DelegateSignature() end
function UEscMenu_C:CloseEv_Event() end
UEscMenu_C['BndEvt__Button_BackToMenu_K2Node_ComponentBoundEvent_6_On Clicked__DelegateSignature'] = function(self) end
UEscMenu_C['BndEvt__Button_Render_K2Node_ComponentBoundEvent_8_On Clicked__DelegateSignature'] = function(self) end
---@param EntryPoint int32
function UEscMenu_C:ExecuteUbergraph_EscMenu(EntryPoint) end
function UEscMenu_C:CloseEv__DelegateSignature() end
function UEscMenu_C:Changed__DelegateSignature() end


