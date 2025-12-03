; controller
!mario_byetudlr_hold = $0015
!mario_byetudlr_frame = $0016
!mario_axlr_hold = $0017
!mario_axlr_frame = $0018
!util_byetudlr_hold = $0DA2
!util_byetudlr_frame = $0DA6
!util_axlr_hold = $0DA4
!util_axlr_frame = $0DA8

org $1FFFFF
    db $EA

; disable intro level
org $009C43
    db $00

org $00A133
CopyFromSaveBuffer:

org $00FF30
CopyFromSaveBufferHook:
    jsr CopyFromSaveBuffer
    rtl

org $00A165
    jsl code

org $108000
code:
    jsl $048241

    lda !util_byetudlr_hold
    and #%00110000
    cmp #%00110000
    bne .end

    jsl CopyFromSaveBufferHook
    lda #$0B
    sta $0100


.end:
    rtl
