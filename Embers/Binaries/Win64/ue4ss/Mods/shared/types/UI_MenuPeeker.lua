---@meta

---@class UUI_MenuPeeker_C : UUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Peek UWidgetAnimation
---@field Button_50 UButton
---@field Image_53 UImage
---@field Image_136 UImage
---@field LastPos FVector2D
---@field Shown boolean
---@field EscMenu UUserWidget
---@field Clicked FUI_MenuPeeker_CClicked
local UUI_MenuPeeker_C = {}

function UUI_MenuPeeker_C:BndEvt__Button_50_K2Node_ComponentBoundEvent_0_OnButtonClickedEvent__DelegateSignature() end
---@param MyGeometry FGeometry
---@param InDeltaTime float
function UUI_MenuPeeker_C:Tick(MyGeometry, InDeltaTime) end
function UUI_MenuPeeker_C:Construct() end
---@param IsDesignTime boolean
function UUI_MenuPeeker_C:PreConstruct(IsDesignTime) end
---@param EntryPoint int32
function UUI_MenuPeeker_C:ExecuteUbergraph_UI_MenuPeeker(EntryPoint) end
function UUI_MenuPeeker_C:Clicked__DelegateSignature() end


