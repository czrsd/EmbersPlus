---@meta

---@class UW_ToggleButton_C : UUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field ToggleUniDirection UWidgetAnimation
---@field Hover UWidgetAnimation
---@field Peek UWidgetAnimation
---@field Toggle UWidgetAnimation
---@field Button_163 UButton
---@field HorizontalBox_Circle UHorizontalBox
---@field Image_Border_Active UImage
---@field Image_Border_Inactive UImage
---@field Image_BorderDim UImage
---@field Image_BorderGlow UImage
---@field Image_BorderOutline UImage
---@field Image_BorderOutlineShine UImage
---@field Image_BorderShadow UImage
---@field Image_InnerCircleShadow UImage
---@field Image_MainCircle UImage
---@field Image_ShadowCircle UImage
---@field Image_ShadowCircle_1 UImage
---@field SizeBox_Main USizeBox
---@field UIParticleEmitter_Left UUIParticleEmitter
---@field UIParticleEmitter_Right UUIParticleEmitter
---@field Active boolean
---@field OnValueChangedByClick FW_ToggleButton_COnValueChangedByClick
---@field bIsDesignTime boolean
local UW_ToggleButton_C = {}

function UW_ToggleButton_C:OnButtonUnpressed() end
function UW_ToggleButton_C:OnButtonPressed() end
function UW_ToggleButton_C:OnButtonUnhover() end
function UW_ToggleButton_C:OnButtonHover() end
function UW_ToggleButton_C:OnButtonClicked() end
---@param Button UButton
function UW_ToggleButton_C:BindButton(Button) end
---@param bEnabled boolean
---@param bInstantAnimation boolean
function UW_ToggleButton_C:SetEnabled(bEnabled, bInstantAnimation) end
---@param IsDesignTime boolean
function UW_ToggleButton_C:PreConstruct(IsDesignTime) end
---@param bIsChecked boolean
function UW_ToggleButton_C:BndEvt__CheckBox_Underlying_K2Node_ComponentBoundEvent_0_OnCheckBoxComponentStateChanged__DelegateSignature(bIsChecked) end
function UW_ToggleButton_C:BndEvt__Button_163_K2Node_ComponentBoundEvent_1_OnButtonPressedEvent__DelegateSignature() end
function UW_ToggleButton_C:BndEvt__Button_163_K2Node_ComponentBoundEvent_2_OnButtonReleasedEvent__DelegateSignature() end
function UW_ToggleButton_C:BndEvt__Button_163_K2Node_ComponentBoundEvent_3_OnButtonHoverEvent__DelegateSignature() end
function UW_ToggleButton_C:BndEvt__Button_163_K2Node_ComponentBoundEvent_4_OnButtonHoverEvent__DelegateSignature() end
function UW_ToggleButton_C:BndEvt__Button_163_K2Node_ComponentBoundEvent_5_OnButtonClickedEvent__DelegateSignature() end
---@param EntryPoint int32
function UW_ToggleButton_C:ExecuteUbergraph_W_ToggleButton(EntryPoint) end
---@param bEnabled boolean
function UW_ToggleButton_C:OnValueChangedByClick__DelegateSignature(bEnabled) end


