---@meta

---@class UFadeIn_C : UUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field FadeOut UWidgetAnimation
---@field Image_16 UImage
---@field DipToBlack boolean
---@field finished FFadeIn_CFinished
---@field Time float
local UFadeIn_C = {}

function UFadeIn_C:Finished_13A0B7F544C804EF9A7073A5C2BAB8D8() end
function UFadeIn_C:Construct() end
---@param EntryPoint int32
function UFadeIn_C:ExecuteUbergraph_FadeIn(EntryPoint) end
function UFadeIn_C:Finished__DelegateSignature() end


