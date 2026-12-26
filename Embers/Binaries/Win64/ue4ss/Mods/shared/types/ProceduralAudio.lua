---@meta

---@class USoundNodeProceduralTest : USoundNode
---@field Volume float
---@field Frequency float
local USoundNodeProceduralTest = {}



---@class USoundUtils : UBlueprintFunctionLibrary
local USoundUtils = {}

---@param Amplitude float
---@param Frequency float
function USoundUtils:ConstantNote(Amplitude, Frequency) end
---@param Amplitude float
---@param Frequency float
---@param Seconds float
function USoundUtils:AudioNote(Amplitude, Frequency, Seconds) end


---@class USoundWaveProceduralTest : USoundWave
local USoundWaveProceduralTest = {}


