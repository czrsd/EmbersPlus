---@meta

---@class UW_PlayOptions_C : UUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Button_HaloColor UButton
---@field Button_SelectBG UButton
---@field ExpandableArea UExpandableArea
---@field ExpandableArea_54 UExpandableArea
---@field ExpandablesContainer UVerticalBox
---@field Image_80 UImage
---@field Image_HaloColor UImage
---@field OptionBackground UW_BoolListy_C
---@field OptionBarLines UW_BoolListy_C
---@field OptionCamera UW_BoolListy_C
---@field OptionCounter UW_BoolListy_C
---@field OptionEmbers UW_BoolListy_C
---@field OptionExtras UW_BoolListy_C
---@field OptionFlame UW_BoolListy_C
---@field OptionFlamePlasma UW_BoolListy_C
---@field OptionFlameRays UW_BoolListy_C
---@field OptionHalo UW_BoolListy_C
---@field OptionKeys UW_BoolListy_C
---@field OptionKeysAnimated UW_BoolListy_C
---@field OptionNotes UW_BoolListy_C
---@field OptionWatermark UW_BoolListy_C
---@field SpinBox_3DNotes UStyleExpandedMenuItem_C
---@field SpinBox_BGDim UStyleExpandedMenuItem_C
---@field SpinBox_BGGradient UStyleExpandedMenuItem_C
---@field SpinBox_BGGuide UStyleExpandedMenuItem_C
---@field SpinBox_BGPostBlur UStyleExpandedMenuItem_C
---@field SpinBox_BGPostDim UStyleExpandedMenuItem_C
---@field SpinBox_BloomIntensity UStyleExpandedMenuItem_C
---@field SpinBox_BloomSize UStyleExpandedMenuItem_C
---@field SpinBox_Contrast UStyleExpandedMenuItem_C
---@field SpinBox_KeysOverhang UStyleExpandedMenuItem_C
---@field SpinBox_Lighting UStyleExpandedMenuItem_C
---@field SpinBox_Parallax UStyleExpandedMenuItem_C
---@field SpinBox_Saturation UStyleExpandedMenuItem_C
---@field SpinBox_ZoomLeft UStyleExpandedMenuItem_C
---@field SpinBox_ZoomRight UStyleExpandedMenuItem_C
---@field W_Marker_1 UW_Marker_C
---@field W_Marker_2 UW_Marker_C
---@field W_Marker_3 UW_Marker_C
---@field W_Marker_4 UW_Marker_C
---@field W_Marker_5 UW_Marker_C
---@field W_Marker_6 UW_Marker_C
---@field W_Marker_7 UW_Marker_C
---@field W_Marker_8 UW_Marker_C
---@field Changed FW_PlayOptions_CChanged
---@field ['No Dialog Box'] boolean
---@field ['active expandable'] UExpandableArea
local UW_PlayOptions_C = {}

function UW_PlayOptions_C:OnChanged() end
function UW_PlayOptions_C:BndEvt__Button_SelectBG_K2Node_ComponentBoundEvent_11_OnButtonClickedEvent__DelegateSignature() end
---@param Path FString
function UW_PlayOptions_C:OnFileSelectedEvent(Path) end
---@param Value float
---@param Commit_Method ETextCommit::Type
function UW_PlayOptions_C:BndEvt__SpinBox_3DNotes_K2Node_ComponentBoundEvent_2_OnCommit__DelegateSignature(Value, Commit_Method) end
---@param Value float
---@param Commit_Method ETextCommit::Type
function UW_PlayOptions_C:BndEvt__SpinBox_BGDim_K2Node_ComponentBoundEvent_0_OnCommit__DelegateSignature(Value, Commit_Method) end
---@param Value float
---@param Commit_Method ETextCommit::Type
function UW_PlayOptions_C:BndEvt__SpinBox_BGGuide_K2Node_ComponentBoundEvent_1_OnCommit__DelegateSignature(Value, Commit_Method) end
---@param Value float
---@param Commit_Method ETextCommit::Type
function UW_PlayOptions_C:BndEvt__SpinBox_BGGuide_1_K2Node_ComponentBoundEvent_3_OnCommit__DelegateSignature(Value, Commit_Method) end
---@param Value float
---@param Commit_Method ETextCommit::Type
function UW_PlayOptions_C:BndEvt__SpinBox_Lighting_K2Node_ComponentBoundEvent_4_OnCommit__DelegateSignature(Value, Commit_Method) end
---@param Value float
function UW_PlayOptions_C:BndEvt__SpinBox_Lighting_K2Node_ComponentBoundEvent_0_OnEdit__DelegateSignature(Value) end
---@param Value float
function UW_PlayOptions_C:BndEvt__SpinBox_3DNotes_K2Node_ComponentBoundEvent_1_OnEdit__DelegateSignature(Value) end
---@param Checked boolean
function UW_PlayOptions_C:BndEvt__OptionCounter_K2Node_ComponentBoundEvent_0_Clicked__DelegateSignature(Checked) end
---@param Checked boolean
function UW_PlayOptions_C:BndEvt__OptionEmbers_K2Node_ComponentBoundEvent_1_Clicked__DelegateSignature(Checked) end
---@param Checked boolean
function UW_PlayOptions_C:BndEvt__OptionFlame_K2Node_ComponentBoundEvent_2_Clicked__DelegateSignature(Checked) end
---@param Checked boolean
function UW_PlayOptions_C:BndEvt__OptionHalo_K2Node_ComponentBoundEvent_3_Clicked__DelegateSignature(Checked) end
---@param Checked boolean
function UW_PlayOptions_C:BndEvt__OptionKeys_K2Node_ComponentBoundEvent_4_Clicked__DelegateSignature(Checked) end
---@param Checked boolean
function UW_PlayOptions_C:BndEvt__OptionKeysAnimated_K2Node_ComponentBoundEvent_5_Clicked__DelegateSignature(Checked) end
---@param Checked boolean
function UW_PlayOptions_C:BndEvt__OptionNotes_K2Node_ComponentBoundEvent_6_Clicked__DelegateSignature(Checked) end
---@param Checked boolean
function UW_PlayOptions_C:BndEvt__OptionNotes3D_K2Node_ComponentBoundEvent_7_Clicked__DelegateSignature(Checked) end
---@param Checked boolean
function UW_PlayOptions_C:BndEvt__OptionWatermark_K2Node_ComponentBoundEvent_8_Clicked__DelegateSignature(Checked) end
---@param Checked boolean
function UW_PlayOptions_C:BndEvt__OptionBarLines_K2Node_ComponentBoundEvent_2_Clicked__DelegateSignature(Checked) end
---@param Checked boolean
function UW_PlayOptions_C:BndEvt__OptionBackground_K2Node_ComponentBoundEvent_1_Clicked__DelegateSignature(Checked) end
---@param Checked boolean
function UW_PlayOptions_C:BndEvt__OptionFlameRays_K2Node_ComponentBoundEvent_11_Clicked__DelegateSignature(Checked) end
---@param Checked boolean
function UW_PlayOptions_C:BndEvt__OptionFlamePlasma_K2Node_ComponentBoundEvent_1_Clicked__DelegateSignature(Checked) end
function UW_PlayOptions_C:Construct() end
---@param MyGeometry FGeometry
---@param InDeltaTime float
function UW_PlayOptions_C:Tick(MyGeometry, InDeltaTime) end
---@param Checked boolean
UW_PlayOptions_C['Option Changed'] = function(self, Checked) end
function UW_PlayOptions_C:BndEvt__Button_HaloColor_K2Node_ComponentBoundEvent_9_OnButtonClickedEvent__DelegateSignature() end
---@param SRGB FLinearColor
---@param Linear FLinearColor
UW_PlayOptions_C['Halo Color Changed'] = function(self, SRGB, Linear) end
---@param Value float
UW_PlayOptions_C['Lighting Edit'] = function(self, Value) end
---@param Value float
UW_PlayOptions_C['3D Notes Edit'] = function(self, Value) end
---@param Value float
function UW_PlayOptions_C:CustomEvent_0(Value) end
---@param Value float
function UW_PlayOptions_C:CustomEvent(Value) end
---@param Value float
function UW_PlayOptions_C:CustomEvent_1(Value) end
---@param Value float
function UW_PlayOptions_C:CustomEvent_2(Value) end
---@param Value float
function UW_PlayOptions_C:CustomEvent_3(Value) end
---@param Value float
function UW_PlayOptions_C:CustomEvent_4(Value) end
---@param Area UExpandableArea
---@param bIsExpanded boolean
function UW_PlayOptions_C:CustomEvent_5(Area, bIsExpanded) end
---@param Value float
function UW_PlayOptions_C:OnEdit_Event_0(Value) end
---@param Value float
function UW_PlayOptions_C:OnEdit_Event_1(Value) end
---@param Value float
function UW_PlayOptions_C:CustomEvent_6(Value) end
---@param Value float
function UW_PlayOptions_C:CustomEvent_7(Value) end
---@param Value float
function UW_PlayOptions_C:CustomEvent_8(Value) end
---@param Value float
function UW_PlayOptions_C:CustomEvent_9(Value) end
---@param Value float
function UW_PlayOptions_C:CustomEvent_10(Value) end
---@param EntryPoint int32
function UW_PlayOptions_C:ExecuteUbergraph_W_PlayOptions(EntryPoint) end
function UW_PlayOptions_C:Changed__DelegateSignature() end


