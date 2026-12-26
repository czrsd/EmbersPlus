---@meta

---@class USoftButton_C : UUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Button_40 UButton
---@field HorizontalBox_IconShadow UHorizontalBox
---@field HorizontalBox_ShadowMaster UHorizontalBox
---@field HorizontalBoxImage UHorizontalBox
---@field HorizontalBoxText UHorizontalBox
---@field HorizontalBoxTextShadow UHorizontalBox
---@field HorizSpacerContent USpacer
---@field HorizSpacerContentShadow USpacer
---@field Image_87 UImage
---@field Image_Icon UImage
---@field Image_Icon_Shadow UImage
---@field RootSizeBox USizeBox
---@field TextBlock_Horiz UTextBlock
---@field TextBlock_Horiz_Shadow UTextBlock
---@field TextBlock_Main UTextBlock
---@field TextShadow UTextBlock
---@field VerticalBox_Content UVerticalBox
---@field VerticalBox_ContentShadow UVerticalBox
---@field Position float
---@field Space float
---@field Offset float
---@field TopColor FLinearColor
---@field BottomColor FLinearColor
---@field Hovered boolean
---@field Pressed boolean
---@field Active boolean
---@field Material UMaterialInstanceDynamic
---@field Click FSoftButton_CClick
---@field text FString
---@field TextSize int32
---@field IconAsset UTexture2D
---@field IconSize FVector2D
---@field LerpAlpha float
---@field Horizontal boolean
---@field HoverSound USoundBase
---@field UnhoverSound USoundBase
---@field PressSound USoundBase
---@field ClickSound USoundBase
---@field Hover FSoftButton_CHover
---@field Unhover FSoftButton_CUnhover
---@field Press FSoftButton_CPress
---@field Release FSoftButton_CRelease
local USoftButton_C = {}

function USoftButton_C:BndEvt__Button_40_K2Node_ComponentBoundEvent_0_OnButtonHoverEvent__DelegateSignature() end
function USoftButton_C:BndEvt__Button_40_K2Node_ComponentBoundEvent_1_OnButtonHoverEvent__DelegateSignature() end
function USoftButton_C:BndEvt__Button_40_K2Node_ComponentBoundEvent_2_OnButtonClickedEvent__DelegateSignature() end
function USoftButton_C:BndEvt__Button_40_K2Node_ComponentBoundEvent_0_OnButtonPressedEvent__DelegateSignature() end
function USoftButton_C:BndEvt__Button_40_K2Node_ComponentBoundEvent_4_OnButtonReleasedEvent__DelegateSignature() end
---@param MyGeometry FGeometry
---@param InDeltaTime float
function USoftButton_C:Tick(MyGeometry, InDeltaTime) end
function USoftButton_C:Construct() end
---@param IsDesignTime boolean
function USoftButton_C:PreConstruct(IsDesignTime) end
---@param EntryPoint int32
function USoftButton_C:ExecuteUbergraph_SoftButton(EntryPoint) end
function USoftButton_C:Release__DelegateSignature() end
function USoftButton_C:Unhover__DelegateSignature() end
function USoftButton_C:Press__DelegateSignature() end
function USoftButton_C:Hover__DelegateSignature() end
function USoftButton_C:Click__DelegateSignature() end


