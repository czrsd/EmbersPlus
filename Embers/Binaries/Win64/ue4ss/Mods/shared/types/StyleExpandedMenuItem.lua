---@meta

---@class UStyleExpandedMenuItem_C : UUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field ColorLinkReturn UWidgetAnimation
---@field ColorLinkGo UWidgetAnimation
---@field Button_Color1 UButton
---@field Button_Color2 UButton
---@field Button_ColorLink UButton
---@field Button_Reset UButton
---@field Button_Reset_COLOR UButton
---@field Horiz_Container_Color UHorizontalBox
---@field Horiz_Container_Value UHorizontalBox
---@field Image_Color1 UImage
---@field Image_Color2 UImage
---@field Image_ColorLink UImage
---@field Image_Icon UImage
---@field SizeBox_Root USizeBox
---@field Spacer_Title USpacer
---@field SpinBox_Entry USpinBox
---@field Text_Name UTextBlock
---@field Text_Percent UTextBlock
---@field Text_ValMax UTextBlock
---@field Text_ValMin UTextBlock
---@field UnderLine UImage
---@field Name FString
---@field PropertyName FName
---@field ['Image Size'] FVector2D
---@field Image UObject
---@field FontSize int32
---@field FontBold boolean
---@field Size FVector2D
---@field OnCommit FStyleExpandedMenuItem_COnCommit
---@field OnEdit FStyleExpandedMenuItem_COnEdit
---@field ['Always Show Boundary Labels'] boolean
---@field ['Value Min'] float
---@field ['Value Min Typed'] float
---@field ['Value Max'] float
---@field ['Value Max Typed'] float
---@field ['Value Decimal Places'] int32
---@field ['Value Default'] float
---@field ['Value Initial'] float
---@field Percent boolean
---@field Color boolean
---@field ['Color Default'] FLinearColor
---@field colors TArray<FLinearColor>
---@field OnEditColors FStyleExpandedMenuItem_COnEditColors
---@field OnCommitColors FStyleExpandedMenuItem_COnCommitColors
---@field NewVar_0 TFieldPath<FProperty>
---@field ['Ignore Changes'] boolean
local UStyleExpandedMenuItem_C = {}

function UStyleExpandedMenuItem_C:GetToolTipWidget_0() end
---@param colors TArray<FLinearColor>
function UStyleExpandedMenuItem_C:SetColors(colors) end
---@param Ref float
function UStyleExpandedMenuItem_C:BindValueToReference(Ref) end
UStyleExpandedMenuItem_C['Align Size with siblings'] = function(self) end
---@param Value float
UStyleExpandedMenuItem_C['StyleItem Set Value'] = function(self, Value) end
---@param Value float
UStyleExpandedMenuItem_C['Set Value Ignored'] = function(self, Value) end
function UStyleExpandedMenuItem_C:Finished_BBD80A6E43781836839E2DBEED211B37() end
function UStyleExpandedMenuItem_C:Finished_6BA31BD54EA83300550A63B42827021A() end
function UStyleExpandedMenuItem_C:BndEvt__Button_Reset_K2Node_ComponentBoundEvent_2_OnButtonClickedEvent__DelegateSignature() end
---@param InValue float
---@param CommitMethod ETextCommit::Type
function UStyleExpandedMenuItem_C:BndEvt__SpinBox_Entry_K2Node_ComponentBoundEvent_1_OnSpinBoxValueCommittedEvent__DelegateSignature(InValue, CommitMethod) end
---@param InValue float
function UStyleExpandedMenuItem_C:BndEvt__SpinBox_Entry_K2Node_ComponentBoundEvent_0_OnSpinBoxValueChangedEvent__DelegateSignature(InValue) end
function UStyleExpandedMenuItem_C:BndEvt__Button_Color1_K2Node_ComponentBoundEvent_2_OnButtonClickedEvent__DelegateSignature() end
function UStyleExpandedMenuItem_C:BndEvt__Button_Color2_K2Node_ComponentBoundEvent_3_OnButtonClickedEvent__DelegateSignature() end
---@param SRGB FLinearColor
---@param Linear FLinearColor
UStyleExpandedMenuItem_C['Color Update'] = function(self, SRGB, Linear) end
---@param SRGB FLinearColor
---@param Linear FLinearColor
function UStyleExpandedMenuItem_C:Color2Update(SRGB, Linear) end
function UStyleExpandedMenuItem_C:BndEvt__Button_ColorLink_K2Node_ComponentBoundEvent_5_OnButtonClickedEvent__DelegateSignature() end
---@param MyGeometry FGeometry
---@param InDeltaTime float
function UStyleExpandedMenuItem_C:Tick(MyGeometry, InDeltaTime) end
function UStyleExpandedMenuItem_C:Construct() end
---@param IsDesignTime boolean
function UStyleExpandedMenuItem_C:PreConstruct(IsDesignTime) end
---@param Value float
UStyleExpandedMenuItem_C['On Edit Internal'] = function(self, Value) end
---@param colors TArray<FLinearColor>
function UStyleExpandedMenuItem_C:OnEditColors_Event(colors) end
---@param EntryPoint int32
function UStyleExpandedMenuItem_C:ExecuteUbergraph_StyleExpandedMenuItem(EntryPoint) end
---@param colors TArray<FLinearColor>
function UStyleExpandedMenuItem_C:OnCommitColors__DelegateSignature(colors) end
---@param colors TArray<FLinearColor>
function UStyleExpandedMenuItem_C:OnEditColors__DelegateSignature(colors) end
---@param Value float
function UStyleExpandedMenuItem_C:OnEdit__DelegateSignature(Value) end
---@param Value float
---@param Commit_Method ETextCommit::Type
function UStyleExpandedMenuItem_C:OnCommit__DelegateSignature(Value, Commit_Method) end


