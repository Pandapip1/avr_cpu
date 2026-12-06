;-------------------------------------------------
; test for memory mapped rf: pointer, LDD/STD forms
;-------------------------------------------------
    ldi  r16,0x5a
    ldi  r26,0x10       ; X = 0x0010 (r16)
    ldi  r27,0x00
    ld   r17,x          ; (ld)  r17 = r16
    ldi  r18,0xa5
    st   x+,r18         ; (st)  r16 = r18, X = 0x0011
    ld   r19,-x         ; (ld)  X = 0x0010, r19 = r16
    ldi  r28,0x05       ; Y = 0x0005
    ldi  r29,0x00
    std  y+3,r17        ; (std) r8 = r17
    ldd  r20,y+3        ; (ldd) r20 = r8
    lds  r21,0x0008     ; (lds) r21 = r8
    ldi  r22,0x3c
    sts  0x0009,r22     ; (sts) r9 = r22
    ldi  r30,0x1a       ; Z = 0x001a (r26)
    ldi  r31,0x00
    ld   r23,z          ; (ld)  r23 = r26
    ld   r24,z+         ; (ld)  r24 = r26, Z = 0x001b
    ld   r25,z          ; (ld)  r25 = r27
;-------------------
    ldi  r30,0x00
    ldi  r31,0x01
    st   z+,r16         ; a5
    st   z+,r17         ; 5a
    st   z+,r19         ; a5
    st   z+,r8          ; 5a
    st   z+,r20         ; 5a
    st   z+,r21         ; 5a
    st   z+,r9          ; 3c
    st   z+,r23         ; 10
    st   z+,r24         ; 10
    st   z+,r25         ; 00
;-------------------
    ldi  r16,0xff
    sts  0xffff,r16
halt:
    rjmp halt
