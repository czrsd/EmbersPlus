---@meta

---@class UW_DialogConfirmBox_C : UUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Closeanim UWidgetAnimation
---@field AnimIn UWidgetAnimation
---@field Button_ClickOuter UButton
---@field Button_Close UButton
---@field ButtonNo UW_EmberButton_C
---@field ButtonYes UW_EmberButton_C
---@field Image_61 UImage
---@field Image_242 UImage
---@field TextBlock_Body UTextBlock
---@field TextBlock_Title UTextBlock
---@field W_DropShadow UW_DropShadow_C
---@field Title FText
---@field Body FText
---@field Affirmative FText
---@field Negative FText
---@field ClickedYes FW_DialogConfirmBox_CClickedYes
---@field ClickedNo FW_DialogConfirmBox_CClickedNo
---@field ClickedClose FW_DialogConfirmBox_CClickedClose
local UW_DialogConfirmBox_C = {}

function UW_DialogConfirmBox_C:Finished_D48D345F411A366FB53E5494688820AD() end
function UW_DialogConfirmBox_C:Finished_D48D345F411A366FB53E54945E8A1137() end
function UW_DialogConfirmBox_C:Finished_D48D345F411A366FB53E5494F3CA801F() end
---@param IsDesignTime boolean
function UW_DialogConfirmBox_C:PreConstruct(IsDesignTime) end
function UW_DialogConfirmBox_C:Construct() end
function UW_DialogConfirmBox_C:BndEvt__Button_ClickOuter_K2Node_ComponentBoundEvent_0_OnButtonClickedEvent__DelegateSignature() end
function UW_DialogConfirmBox_C:BndEvt__Button_Close_K2Node_ComponentBoundEvent_3_OnButtonClickedEvent__DelegateSignature() end
UW_DialogConfirmBox_C['BndEvt__ButtonYes_K2Node_ComponentBoundEvent_4_On Clicked__DelegateSignature'] = function(self) end
UW_DialogConfirmBox_C['BndEvt__ButtonNo_K2Node_ComponentBoundEvent_5_On Clicked__DelegateSignature'] = function(self) end
---@param EntryPoint int32
function UW_DialogConfirmBox_C:ExecuteUbergraph_W_DialogConfirmBox(EntryPoint) end
function UW_DialogConfirmBox_C:ClickedClose__DelegateSignature() end
function UW_DialogConfirmBox_C:ClickedNo__DelegateSignature() end
function UW_DialogConfirmBox_C:ClickedYes__DelegateSignature() end


