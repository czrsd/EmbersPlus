---@meta

---@class ULyricFilePick_C : UUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Close UWidgetAnimation
---@field FadeIn UWidgetAnimation
---@field ClickOutButton UButton
---@field Image UImage
---@field Image_77 UImage
---@field LyricFileExplorer_78 ULyricFileExplorer
---@field ScaleBox_40 UScaleBox
---@field Extension FString
---@field Target ELyricFileExplorerTarget
---@field OnFileSelected FLyricFilePick_COnFileSelected
---@field OnBeginExit FLyricFilePick_COnBeginExit
---@field Path FString
local ULyricFilePick_C = {}

---@param MyGeometry FGeometry
---@param InKeyEvent FKeyEvent
function ULyricFilePick_C:OnKeyDown(MyGeometry, InKeyEvent) end
---@param IsDesignTime boolean
function ULyricFilePick_C:PreConstruct(IsDesignTime) end
function ULyricFilePick_C:Construct() end
---@param MyGeometry FGeometry
---@param InDeltaTime float
function ULyricFilePick_C:Tick(MyGeometry, InDeltaTime) end
---@param Path FString
function ULyricFilePick_C:BndEvt__LyricFileExplorer_78_K2Node_ComponentBoundEvent_0_OnConfirm__DelegateSignature(Path) end
function ULyricFilePick_C:OnCloseEvent() end
function ULyricFilePick_C:BndEvt__ClickOutButton_K2Node_ComponentBoundEvent_1_OnButtonClickedEvent__DelegateSignature() end
function ULyricFilePick_C:CustomEvent_0() end
---@param EntryPoint int32
function ULyricFilePick_C:ExecuteUbergraph_LyricFilePick(EntryPoint) end
function ULyricFilePick_C:OnBeginExit__DelegateSignature() end
---@param Path FString
function ULyricFilePick_C:OnFileSelected__DelegateSignature(Path) end


