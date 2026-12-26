---@meta

---@class FLyricFileExplorerArgs
---@field Path FString
local FLyricFileExplorerArgs = {}



---@class FLyricFileExplorerHistory
local FLyricFileExplorerHistory = {}


---@class ULyricFileExplorer : UWidget
---@field StartPath FString
---@field Target ELyricFileExplorerTarget
---@field ArgPath FString
---@field Prefix FString
---@field Extension FString
---@field Scale float
---@field Padding float
---@field OnConfirmEvent FLyricFileExplorerOnConfirmEvent
---@field OnConfirm FLyricFileExplorerOnConfirm
---@field OnClose FLyricFileExplorerOnClose
local ULyricFileExplorer = {}

function ULyricFileExplorer:Refresh() end
---@param PickTarget ELyricFileExplorerTarget
function ULyricFileExplorer:OpenNativeFileDialog(PickTarget) end
---@param OnFileConfirmed FOpenFileExplorerOnFileConfirmed
---@param Path FString
---@param Ext FString
---@param PickTarget ELyricFileExplorerTarget
---@param WidgetPadding float
---@param WidgetScale float
---@param ZOrder int32
function ULyricFileExplorer:OpenFileExplorer(OnFileConfirmed, Path, Ext, PickTarget, WidgetPadding, WidgetScale, ZOrder) end


