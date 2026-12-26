---@meta

---@class UW_TransitionShortcut_C : UUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Outy UWidgetAnimation
---@field Image_217 UImage
---@field Image_ProgressBar UImage
---@field TextBlock_82 UTextBlock
---@field Title FString
---@field Key FKey
---@field Tripped boolean
---@field Duration float
---@field Alpha float
---@field Triggered FW_TransitionShortcut_CTriggered
---@field TimeDown float
local UW_TransitionShortcut_C = {}

function UW_TransitionShortcut_C:Finished_DCF67326426811D81794F996A189C58A() end
---@param MyGeometry FGeometry
---@param InDeltaTime float
function UW_TransitionShortcut_C:Tick(MyGeometry, InDeltaTime) end
function UW_TransitionShortcut_C:Construct() end
---@param IsDesignTime boolean
function UW_TransitionShortcut_C:PreConstruct(IsDesignTime) end
---@param Image_ProgressBar UImage
function UW_TransitionShortcut_C:Image_ProgressBar_Event_0(Image_ProgressBar) end
---@param EntryPoint int32
function UW_TransitionShortcut_C:ExecuteUbergraph_W_TransitionShortcut(EntryPoint) end
function UW_TransitionShortcut_C:Triggered__DelegateSignature() end


