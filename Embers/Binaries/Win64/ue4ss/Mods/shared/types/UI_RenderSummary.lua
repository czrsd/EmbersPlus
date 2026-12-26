---@meta

---@class UUI_RenderSummary_C : UUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field AnimateIn UWidgetAnimation
---@field Image UImage
---@field Image_2 UImage
---@field Image_81 UImage
---@field Image_211 UImage
---@field Image_298 UImage
---@field Text_AvgFPS UTextBlock
---@field Text_Efficiency UTextBlock
---@field Text_Framerate UTextBlock
---@field Text_OutPath UTextBlock
---@field Text_Rendertime UTextBlock
---@field Text_Resolution UTextBlock
---@field W_EmberButton_82 UW_EmberButton_C
local UUI_RenderSummary_C = {}

---@param MIDI_GM ABP_MidiGM_C
function UUI_RenderSummary_C:MidiGameMode(MIDI_GM) end
function UUI_RenderSummary_C:Construct() end
UUI_RenderSummary_C['BndEvt__W_EmberButton_82_K2Node_ComponentBoundEvent_0_On Clicked__DelegateSignature'] = function(self) end
---@param EntryPoint int32
function UUI_RenderSummary_C:ExecuteUbergraph_UI_RenderSummary(EntryPoint) end


