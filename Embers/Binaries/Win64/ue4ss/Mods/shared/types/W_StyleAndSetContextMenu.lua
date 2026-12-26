---@meta

---@class UW_StyleAndSetContextMenu_C : UUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field AnimFailFlash UWidgetAnimation
---@field AnimAutoConfirm UWidgetAnimation
---@field AnimCloseEarly UWidgetAnimation
---@field AnimClose UWidgetAnimation
---@field AnimOpen UWidgetAnimation
---@field Button_ClickOut UButton
---@field Button_Delete UButton
---@field Button_Duplicate UButton
---@field Button_Export UButton
---@field Button_Rename UButton
---@field CanvasPanel_ContextMenuBody UCanvasPanel
---@field CanvasPanel_Root UCanvasPanel
---@field HorizontalBox_Title UHorizontalBox
---@field Image UImage
---@field Image_85 UImage
---@field Image_113 UImage
---@field TextBlock_SetTitle UTextBlock
---@field TextBlock_StyleTitle UTextBlock
---@field VerticalBox_Contents UVerticalBox
---@field Style FString
---@field Set FString
---@field StateChanged FW_StyleAndSetContextMenu_CStateChanged
local UW_StyleAndSetContextMenu_C = {}

function UW_StyleAndSetContextMenu_C:Finished_E4EED0D24E8FACF634D6E38B71C25F42() end
function UW_StyleAndSetContextMenu_C:Finished_E4EED0D24E8FACF634D6E38BCD6ABE2B() end
function UW_StyleAndSetContextMenu_C:Finished_E4EED0D24E8FACF634D6E38B13EA646C() end
function UW_StyleAndSetContextMenu_C:Finished_E4EED0D24E8FACF634D6E38B61A08CBE() end
---@param IsDesignTime boolean
function UW_StyleAndSetContextMenu_C:PreConstruct(IsDesignTime) end
function UW_StyleAndSetContextMenu_C:Construct() end
---@param MyGeometry FGeometry
---@param InDeltaTime float
function UW_StyleAndSetContextMenu_C:Tick(MyGeometry, InDeltaTime) end
function UW_StyleAndSetContextMenu_C:BndEvt__Button_ClickOut_K2Node_ComponentBoundEvent_0_OnButtonPressedEvent__DelegateSignature() end
function UW_StyleAndSetContextMenu_C:BndEvt__Button_Rename_K2Node_ComponentBoundEvent_1_OnButtonClickedEvent__DelegateSignature() end
function UW_StyleAndSetContextMenu_C:BndEvt__Button_Copy_K2Node_ComponentBoundEvent_2_OnButtonClickedEvent__DelegateSignature() end
function UW_StyleAndSetContextMenu_C:BndEvt__Button_Delete_K2Node_ComponentBoundEvent_3_OnButtonClickedEvent__DelegateSignature() end
function UW_StyleAndSetContextMenu_C:BndEvt__Button_Export_K2Node_ComponentBoundEvent_4_OnButtonClickedEvent__DelegateSignature() end
---@param New_name FString
UW_StyleAndSetContextMenu_C['Rename Confirmed'] = function(self, New_name) end
---@param EntryPoint int32
function UW_StyleAndSetContextMenu_C:ExecuteUbergraph_W_StyleAndSetContextMenu(EntryPoint) end
function UW_StyleAndSetContextMenu_C:StateChanged__DelegateSignature() end


