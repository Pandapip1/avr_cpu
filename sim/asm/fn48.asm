;------------------------------------------------
; test for one instruction after RETI
;------------------------------------------------
    ; IRQ input is held high from the first store on. See testbench stimuli.
    jmp  reset
    jmp  hand1
;-------------------
reset:
    ldi  r20,0x00
    ldi  r21,0x00
    sts  0x0100,r20     ; start the interrupt request
    sei
    inc  r21            ; one instruction after SEI, then each RETI
    inc  r21
    inc  r21
    inc  r21
    inc  r21
    inc  r21
    inc  r21
    inc  r21
done:
    sts  0x0100,r20     ; (handler runs) 0x05
    sts  0x0101,r21     ; (inc after sei/reti) 0x05
    ldi  r16,0xff
    sts  0xffff,r16
halt:
    rjmp halt
;-------------------
    .org 0x0110
hand1:
    inc  r20
    cpi  r20,0x05
    brne hret
    jmp  done
hret:
    reti
