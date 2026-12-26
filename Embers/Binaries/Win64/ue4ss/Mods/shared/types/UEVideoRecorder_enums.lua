---@enum Codec
local Codec = {
    H264 = 0,
    HEVC = 1,
    Codec_MAX = 2,
}

---@enum FPS
local FPS = {
    zero = 0,
    twenty_five = 25,
    thirty = 30,
    sixty = 60,
    FPS_MAX = 61,
}

---@enum Preset
local Preset = {
    placebo = 0,
    veryslow = 1,
    slower = 2,
    slow = 3,
    medium = 4,
    fast = 5,
    faster = 6,
    veryfast = 7,
    superfast = 8,
    ultrafast = 9,
    Default = 255,
    Preset_MAX = 256,
}

---@enum PresetNV
local PresetNV = {
    slow = 0,
    medium = 1,
    fast = 2,
    hp = 3,
    hq = 4,
    bd = 5,
    ll = 6,
    llhq = 7,
    llhp = 8,
    lossless = 9,
    losslesshp = 10,
    Default = 255,
    PresetNV_MAX = 256,
}

---@enum VideoFormat
local VideoFormat = {
    AUTO = 0,
    _8 = 1,
    _10 = 2,
    VideoFormat_MAX = 3,
}

