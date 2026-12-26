---@meta

---@class UW_DropShadow_C : UUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Image_27 UImage
---@field Radius float
local UW_DropShadow_C = {}

---@param IsDesignTime boolean
function UW_DropShadow_C:PreConstruct(IsDesignTime) end
---@param EntryPoint int32
function UW_DropShadow_C:ExecuteUbergraph_W_DropShadow(EntryPoint) end


