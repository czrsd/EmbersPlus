---@meta

---@class URenameStyleDialog_C : UUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field DoneAnim UWidgetAnimation
---@field PingWarning UWidgetAnimation
---@field FadeIn UWidgetAnimation
---@field Button_Cancel UButton
---@field Button_ClickOut UButton
---@field Button_Confirm UButton
---@field EditableTextBox_RenameBox UEditableTextBox
---@field Horiz_WarningBoxEmpty UHorizontalBox
---@field Image_96 UImage
---@field Image_308 UImage
---@field Image_375 UImage
---@field Image_BG UImage
---@field Image_Done UImage
---@field Image_DoneBG UImage
---@field StyleName UTextBlock
---@field StyleSetName UTextBlock
---@field Text_FlavorText UTextBlock
---@field Text_NoTextWarning UTextBlock
---@field TextBlock_Title UTextBlock
---@field Style FString
---@field Set FString
---@field Flavors FString
---@field ['42069'] FString
---@field Confirmed FRenameStyleDialog_CConfirmed
local URenameStyleDialog_C = {}

---@param String FString
---@param Rep boolean
function URenameStyleDialog_C:IsRepetitive(String, Rep) end
function URenameStyleDialog_C:Construct() end
---@param MyGeometry FGeometry
---@param InDeltaTime float
function URenameStyleDialog_C:Tick(MyGeometry, InDeltaTime) end
---@param text FText
function URenameStyleDialog_C:BndEvt__EditableTextBox_RenameBox_K2Node_ComponentBoundEvent_0_OnEditableTextBoxChangedEvent__DelegateSignature(text) end
---@param text FText
---@param CommitMethod ETextCommit::Type
function URenameStyleDialog_C:BndEvt__EditableTextBox_RenameBox_K2Node_ComponentBoundEvent_1_OnEditableTextBoxCommittedEvent__DelegateSignature(text, CommitMethod) end
function URenameStyleDialog_C:BndEvt__Button_1_K2Node_ComponentBoundEvent_2_OnButtonClickedEvent__DelegateSignature() end
function URenameStyleDialog_C:BndEvt__Button_Cancel_K2Node_ComponentBoundEvent_3_OnButtonClickedEvent__DelegateSignature() end
function URenameStyleDialog_C:BndEvt__Button_Clickout_K2Node_ComponentBoundEvent_4_OnButtonClickedEvent__DelegateSignature() end
---@param EntryPoint int32
function URenameStyleDialog_C:ExecuteUbergraph_RenameStyleDialog(EntryPoint) end
---@param New_name FString
function URenameStyleDialog_C:Confirmed__DelegateSignature(New_name) end


