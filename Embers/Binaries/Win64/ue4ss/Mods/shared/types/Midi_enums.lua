---@enum EMidiClockTypeEnum
local EMidiClockTypeEnum = {
    MCTE_UNKNOWN = 0,
    MCTE_QUARTER_FRAME = 1,
    MCTE_SONG_POSITION = 2,
    MCTE_SONG_SELECT = 3,
    MCTE_TUNE_REQUEST = 8,
    MCTE_CLOCK = 10,
    MCTE_START = 11,
    MCTE_CONTINUE = 12,
    MCTE_STOP = 13,
    MCTE_ACTIVE = 14,
    MCTE_RESET = 15,
    MCTE_MAX = 16,
}

---@enum EMidiMetaTypeEnum
local EMidiMetaTypeEnum = {
    MMTE_SEQUENCE_NUMBER = 0,
    MMTE_CHANNEL_PREFIX = 32,
    END_OF_TRACK = 47,
    TEMPO = 81,
    SMPTE_OFFSET = 84,
    TIME_SIGNATURE = 88,
    KEY_SIGNATURE = 89,
    EMidiMetaTypeEnum_MAX = 90,
}

---@enum EMidiTextTypeEnum
local EMidiTextTypeEnum = {
    MMTE_UNKNOWN = 0,
    MMTE_TEXT_EVENT = 1,
    MMTE_COPYRIGHT_NOTICE = 2,
    MMTE_TRACK_NAME = 3,
    MMTE_INSTRUMENT_NAME = 4,
    MMTE_LYRICS = 5,
    MMTE_MARKER = 6,
    MMTE_CUE_POINT = 7,
    MMTE_MAX = 8,
}

---@enum EMidiTypeEnum
local EMidiTypeEnum = {
    MTE_UNKNOWN = 0,
    MTE_NOTE_OFF = 8,
    MTE_NOTE = 9,
    MTE_NOTE_AFTERTOUCH = 10,
    MTE_CONTROLLER = 11,
    MTE_PROGRAM_CHANGE = 12,
    MTE_CHANNEL_AFTERTOUCH = 13,
    MTE_PITCH_BEND = 14,
    MTE_MAX = 15,
}

---@enum ENoteEnum
local ENoteEnum = {
    NE_C = 0,
    NE_CS = 1,
    NE_D = 2,
    NE_DS = 3,
    NE_E = 4,
    NE_F = 5,
    NE_FS = 6,
    NE_G = 7,
    NE_GS = 8,
    NE_A = 9,
    NE_AS = 10,
    NE_B = 11,
    NE_MAX = 12,
}

