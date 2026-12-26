---@meta

---@class FMultiTaskWorkerRef
local FMultiTaskWorkerRef = {}


---@class UMultiTaskAsyncTask : UBlueprintAsyncActionBase
---@field Body FMultiTaskAsyncTaskBody
---@field Completed FMultiTaskAsyncTaskCompleted
---@field Canceled FMultiTaskAsyncTaskCanceled
local UMultiTaskAsyncTask = {}

---@param WorldContextObject UObject
---@param WorkerReference FMultiTaskWorkerRef
function UMultiTaskAsyncTask:DoAsyncTask(WorldContextObject, WorkerReference) end


---@class UWorkerLibrary : UBlueprintFunctionLibrary
local UWorkerLibrary = {}

---@param WorkerReference FMultiTaskWorkerRef
function UWorkerLibrary:WaitToFinish(WorkerReference) end
---@param WorkerReference FMultiTaskWorkerRef
function UWorkerLibrary:IsValid(WorkerReference) end
---@param WorkerReference FMultiTaskWorkerRef
function UWorkerLibrary:isRunning(WorkerReference) end
---@param WorkerReference FMultiTaskWorkerRef
function UWorkerLibrary:IsCanceled(WorkerReference) end
---@param WorkerReference FMultiTaskWorkerRef
---@param bIsSuccess boolean
function UWorkerLibrary:Cancel(WorkerReference, bIsSuccess) end


