@ generated from wide.c by mkasm.py: don't edit
	.globl	ws_scroll                       @ -- Begin function ws_scroll
	.p2align	1
	.code	16                              @ @ws_scroll
	.thumb_func
ws_scroll:
	.fnstart
@ %bb.0:
	.save	{r7, lr}
	push	{r7, lr}
	.setfp	r7, sp
	add	r7, sp, #0
	movs	r3, #0
	bl	scroll
	pop	{r7}
	pop	{r0}
	bx	r0
.Lfunc_end0:
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function scroll
	.code	16                              @ @scroll
	.thumb_func
scroll:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, lr}
	push	{r4, r5, r6, r7, lr}
	.setfp	r7, sp, #12
	add	r7, sp, #12
	.pad	#116
	sub	sp, #116
	movs	r5, r3
	movs	r3, r1
	movs	r4, #28
	muls	r4, r0, r4
	ldr	r1, .LCPI1_10
	ldr	r6, [r4, r1]
	adds	r1, r4, r1
	str	r1, [sp, #44]                   @ 4-byte Spill
	movs	r1, #2
	mvns	r4, r1
	str	r0, [sp, #48]                   @ 4-byte Spill
	subs	r1, r0, #4
	cmp	r1, r4
	blo	.LBB1_7
@ %bb.1:
	ldr	r0, .LCPI1_11
	ldrb	r0, [r0]
	cmp	r0, #4
	bne	.LBB1_7
@ %bb.2:
	ldr	r0, [sp, #48]                   @ 4-byte Reload
	lsls	r0, r0, #1
	ldr	r1, .LCPI1_12
	adds	r0, r1, r0
	subs	r0, #8
	ldrh	r0, [r0]
	ldr	r1, .LCPI1_13
	movs	r4, r6
	ldrh	r6, [r1]
	movs	r1, #7
	ands	r1, r6
	movs	r6, r4
	cmp	r1, #1
	bhi	.LBB1_7
@ %bb.3:
	str	r5, [sp, #40]                   @ 4-byte Spill
	ldr	r5, [sp, #48]                   @ 4-byte Reload
	cmp	r5, #2
	ldr	r5, [sp, #40]                   @ 4-byte Reload
	blo	.LBB1_5
@ %bb.4:
	cmp	r1, #1
	beq	.LBB1_7
.LBB1_5:
	ldr	r1, .LCPI1_14
	ands	r0, r1
	ldr	r1, [sp, #48]                   @ 4-byte Reload
	lsls	r1, r1, #8
	ldr	r6, .LCPI1_15
	orrs	r6, r1
	cmp	r6, r0
	push	{r4}
	pop	{r6}
	bne	.LBB1_7
@ %bb.6:
	ldr	r0, [sp, #48]                   @ 4-byte Reload
	lsls	r0, r0, #2
	ldr	r1, .LCPI1_16
	ldr	r6, [r0, r1]
	cmp	r4, r6
	push	{r4}
	pop	{r6}
	beq	.LBB1_32
.LBB1_7:
	ldrb	r0, [r6]
	cmp	r0, #2
	blo	.LBB1_11
@ %bb.8:
	cmp	r3, #1
	blt	.LBB1_21
@ %bb.9:
	ldr	r0, [sp, #48]                   @ 4-byte Reload
	str	r5, [sp, #40]                   @ 4-byte Spill
	ldr	r5, [sp, #44]                   @ 4-byte Reload
	movs	r1, r5
	movs	r4, r6
	movs	r6, r2
	movs	r2, r3
	bl	ScrollRight
.LBB1_10:
	movs	r1, r5
	ldr	r5, [sp, #40]                   @ 4-byte Reload
	movs	r2, r6
	movs	r6, r4
	b	.LBB1_13
.LBB1_11:
	movs	r0, #0
	ldr	r1, [sp, #44]                   @ 4-byte Reload
	str	r0, [r1, #4]
.LBB1_12:
	str	r0, [r1, #12]
.LBB1_13:
	ldrb	r0, [r6, #1]
	cmp	r0, #2
	blo	.LBB1_17
@ %bb.14:
	cmp	r2, #1
	ldr	r4, [sp, #48]                   @ 4-byte Reload
	blt	.LBB1_23
@ %bb.15:
	movs	r0, r4
	cmp	r5, #0
	beq	.LBB1_25
@ %bb.16:
	bl	ScrollDown0
	b	.LBB1_30
.LBB1_17:
	movs	r0, #0
	cmp	r5, #0
	ldr	r4, [sp, #48]                   @ 4-byte Reload
	beq	.LBB1_19
@ %bb.18:
	movs	r2, r0
	b	.LBB1_20
.LBB1_19:
	movs	r2, #3
	lsls	r2, r2, #20
.LBB1_20:
	str	r2, [r1, #8]
	str	r0, [r1, #16]
	b	.LBB1_31
.LBB1_21:
	cmp	r3, #0
	bmi	.LBB1_26
@ %bb.22:
	movs	r0, #0
	ldr	r1, [sp, #44]                   @ 4-byte Reload
	b	.LBB1_12
.LBB1_23:
	cmp	r2, #0
	bmi	.LBB1_27
@ %bb.24:
	movs	r0, #0
	str	r0, [r1, #16]
	b	.LBB1_31
.LBB1_25:
	bl	ScrollDown
	b	.LBB1_30
.LBB1_26:
	ldr	r0, [sp, #48]                   @ 4-byte Reload
	str	r5, [sp, #40]                   @ 4-byte Spill
	ldr	r5, [sp, #44]                   @ 4-byte Reload
	movs	r1, r5
	movs	r4, r6
	movs	r6, r2
	movs	r2, r3
	bl	ScrollLeft
	b	.LBB1_10
.LBB1_27:
	movs	r0, r4
	cmp	r5, #0
	beq	.LBB1_29
@ %bb.28:
	bl	ScrollUp0
	b	.LBB1_30
.LBB1_29:
	bl	ScrollUp
.LBB1_30:
	ldr	r1, [sp, #44]                   @ 4-byte Reload
.LBB1_31:
	ldrh	r0, [r1, #6]
	lsls	r3, r4, #2
	ldr	r2, .LCPI1_1
	strh	r0, [r2, r3]
	adds	r0, r2, r3
	ldrh	r1, [r1, #10]
	strh	r1, [r0, #2]
	add	sp, #116
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.LBB1_32:
	adds	r0, r0, r1
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.LBB1_7
@ %bb.33:
	ldr	r0, .LCPI1_7
	lsls	r1, r0, #16
	movs	r0, #0
	ldr	r4, [sp, #48]                   @ 4-byte Reload
	cmp	r4, #1
	str	r1, [sp, #24]                   @ 4-byte Spill
	str	r1, [sp, #28]                   @ 4-byte Spill
	beq	.LBB1_35
@ %bb.34:
	str	r0, [sp, #28]                   @ 4-byte Spill
.LBB1_35:
	str	r0, [sp, #36]                   @ 4-byte Spill
	ldrb	r0, [r6]
	str	r0, [sp, #32]                   @ 4-byte Spill
	lsls	r0, r0, #8
	subs	r0, #240
	lsls	r1, r0, #16
	cmp	r4, #1
	beq	.LBB1_37
@ %bb.36:
	str	r1, [sp, #24]                   @ 4-byte Spill
	b	.LBB1_38
.LBB1_37:
	movs	r4, r1
	ldr	r1, [sp, #24]                   @ 4-byte Reload
	subs	r4, r4, r1
	str	r4, [sp, #24]                   @ 4-byte Spill
.LBB1_38:
	lsls	r1, r0, #15
	ldr	r0, [sp, #28]                   @ 4-byte Reload
	ldr	r4, [sp, #24]                   @ 4-byte Reload
	cmp	r4, r0
	str	r1, [sp, #16]                   @ 4-byte Spill
	blt	.LBB1_40
@ %bb.39:
	ldr	r1, [sp, #28]                   @ 4-byte Reload
.LBB1_40:
	ldr	r0, [sp, #32]                   @ 4-byte Reload
	cmp	r0, #2
	ldr	r0, [sp, #36]                   @ 4-byte Reload
	blo	.LBB1_42
@ %bb.41:
	movs	r0, r1
.LBB1_42:
	str	r0, [sp, #20]                   @ 4-byte Spill
	ldr	r0, [sp, #28]                   @ 4-byte Reload
	ldr	r1, [sp, #24]                   @ 4-byte Reload
	cmp	r1, r0
	ldr	r4, [sp, #48]                   @ 4-byte Reload
	blt	.LBB1_44
@ %bb.43:
	str	r1, [sp, #16]                   @ 4-byte Spill
.LBB1_44:
	ldr	r0, [sp, #32]                   @ 4-byte Reload
	cmp	r0, #2
	ldr	r0, [sp, #36]                   @ 4-byte Reload
	blo	.LBB1_46
@ %bb.45:
	ldr	r0, [sp, #16]                   @ 4-byte Reload
.LBB1_46:
	str	r0, [sp, #36]                   @ 4-byte Spill
	ldr	r0, [sp, #44]                   @ 4-byte Reload
	ldr	r1, [r0, #4]
	ldrb	r0, [r6, #1]
	str	r0, [sp, #8]                    @ 4-byte Spill
	movs	r0, #1
	str	r0, [sp, #24]                   @ 4-byte Spill
	cmp	r3, #0
	str	r1, [sp, #28]                   @ 4-byte Spill
	beq	.LBB1_65
.LBB1_47:
	adds	r3, r1, r3
	ldr	r0, [sp, #20]                   @ 4-byte Reload
	cmp	r3, r0
	bgt	.LBB1_49
@ %bb.48:
	movs	r3, r0
.LBB1_49:
	ldr	r0, [sp, #36]                   @ 4-byte Reload
	cmp	r3, r0
	blt	.LBB1_51
@ %bb.50:
	movs	r3, r0
.LBB1_51:
	subs	r1, r3, r1
	movs	r0, #1
	lsls	r0, r0, #19
	cmp	r1, r0
	str	r1, [sp, #36]                   @ 4-byte Spill
	blt	.LBB1_53
@ %bb.52:
	movs	r1, r0
.LBB1_53:
	ldr	r0, .LCPI1_8
	cmp	r1, r0
	bgt	.LBB1_55
@ %bb.54:
	movs	r1, r0
.LBB1_55:
	ldr	r0, [sp, #32]                   @ 4-byte Reload
	cmp	r0, #2
	blo	.LBB1_57
@ %bb.56:
	movs	r0, r1
	b	.LBB1_58
.LBB1_57:
	movs	r0, #0
.LBB1_58:
	ldr	r5, [sp, #44]                   @ 4-byte Reload
	str	r0, [r5, #12]
	ldr	r0, [sp, #28]                   @ 4-byte Reload
	cmp	r3, r0
	ldr	r5, [sp, #40]                   @ 4-byte Reload
	bne	.LBB1_59
	b	.LBB1_81
.LBB1_59:
	movs	r3, r0
	ldr	r0, [sp, #44]                   @ 4-byte Reload
	adds	r0, r0, #4
	adds	r1, r1, r3
	str	r1, [r0]
	asrs	r0, r1, #16
	str	r0, [sp, #20]                   @ 4-byte Spill
	asrs	r0, r3, #16
	str	r0, [sp, #32]                   @ 4-byte Spill
	ldr	r0, [sp, #36]                   @ 4-byte Reload
	ldr	r1, .LCPI1_7
	cmp	r0, #1
	blt	.LBB1_77
@ %bb.60:
	adds	r1, #248
	ldr	r0, [sp, #20]                   @ 4-byte Reload
	adds	r0, r0, r1
	asrs	r3, r0, #3
	ldr	r0, [sp, #32]                   @ 4-byte Reload
	adds	r0, r0, r1
	asrs	r0, r0, #3
	str	r3, [sp, #20]                   @ 4-byte Spill
	cmp	r0, r3
	bne	.LBB1_61
	b	.LBB1_81
.LBB1_61:
	str	r2, [sp, #4]                    @ 4-byte Spill
	movs	r0, #10
	ldr	r3, [sp, #44]                   @ 4-byte Reload
	ldrsh	r0, [r3, r0]
	ldr	r1, .LCPI1_9
	adds	r2, r1, r0
	adds	r2, #168
	asrs	r2, r2, #3
	subs	r0, r0, r1
	subs	r0, #8
	asrs	r0, r0, #3
	str	r0, [sp, #16]                   @ 4-byte Spill
	str	r2, [sp, #12]                   @ 4-byte Spill
	cmp	r0, r2
	bgt	.LBB1_79
@ %bb.62:
	movs	r0, #0
	str	r0, [sp, #36]                   @ 4-byte Spill
	add	r2, sp, #52
.LBB1_63:                               @ =>This Inner Loop Header: Depth=1
	str	r2, [sp, #32]                   @ 4-byte Spill
	ldr	r0, [sp, #16]                   @ 4-byte Reload
	ldr	r1, [sp, #36]                   @ 4-byte Reload
	adds	r2, r0, r1
	str	r2, [sp, #28]                   @ 4-byte Spill
	ldr	r0, [r3]
	ldr	r1, [sp, #20]                   @ 4-byte Reload
	bl	tile
	ldr	r2, [sp, #32]                   @ 4-byte Reload
	strh	r0, [r2]
	ldr	r0, [sp, #36]                   @ 4-byte Reload
	adds	r0, r0, #1
	ldr	r1, [sp, #12]                   @ 4-byte Reload
	ldr	r3, [sp, #28]                   @ 4-byte Reload
	cmp	r3, r1
	ldr	r3, [sp, #44]                   @ 4-byte Reload
	bge	.LBB1_80
@ %bb.64:                               @   in Loop: Header=BB1_63 Depth=1
	adds	r2, r2, #2
	ldr	r1, [sp, #36]                   @ 4-byte Reload
	cmp	r1, #31
	str	r0, [sp, #36]                   @ 4-byte Spill
	blo	.LBB1_63
	b	.LBB1_80
.LBB1_65:
	cmp	r4, #1
	bne	.LBB1_75
@ %bb.66:
	movs	r0, #1
	str	r0, [sp, #16]                   @ 4-byte Spill
	movs	r0, #0
	str	r0, [sp, #12]                   @ 4-byte Spill
	ldr	r0, [sp, #28]                   @ 4-byte Reload
	ldr	r1, [sp, #36]                   @ 4-byte Reload
	cmp	r0, r1
	ldr	r0, [sp, #16]                   @ 4-byte Reload
	bgt	.LBB1_68
@ %bb.67:
	ldr	r0, [sp, #12]                   @ 4-byte Reload
.LBB1_68:
	str	r0, [sp, #4]                    @ 4-byte Spill
	ldr	r1, [sp, #28]                   @ 4-byte Reload
	ldr	r0, [sp, #20]                   @ 4-byte Reload
	cmp	r1, r0
	ldr	r1, [sp, #24]                   @ 4-byte Reload
	blt	.LBB1_70
@ %bb.69:
	ldr	r1, [sp, #4]                    @ 4-byte Reload
.LBB1_70:
	ldr	r0, [sp, #32]                   @ 4-byte Reload
	cmp	r0, #2
	blo	.LBB1_72
@ %bb.71:
	ldr	r0, [sp, #12]                   @ 4-byte Reload
	str	r0, [sp, #16]                   @ 4-byte Spill
.LBB1_72:
	cmp	r1, #0
	ldr	r0, [sp, #24]                   @ 4-byte Reload
	bne	.LBB1_74
@ %bb.73:
	ldr	r0, [sp, #16]                   @ 4-byte Reload
.LBB1_74:
	cmp	r0, #0
	ldr	r1, [sp, #28]                   @ 4-byte Reload
	beq	.LBB1_76
	b	.LBB1_47
.LBB1_75:
	ldr	r0, [sp, #32]                   @ 4-byte Reload
	cmp	r0, #2
	ldr	r1, [sp, #28]                   @ 4-byte Reload
	bhs	.LBB1_76
	b	.LBB1_47
.LBB1_76:
	movs	r0, #0
	ldr	r1, [sp, #44]                   @ 4-byte Reload
	str	r0, [r1, #12]
	b	.LBB1_81
.LBB1_77:
	adds	r1, #8
	ldr	r0, [sp, #20]                   @ 4-byte Reload
	subs	r0, r0, r1
	asrs	r3, r0, #3
	ldr	r0, [sp, #32]                   @ 4-byte Reload
	subs	r0, r0, r1
	asrs	r0, r0, #3
	str	r3, [sp, #20]                   @ 4-byte Spill
	cmp	r0, r3
	beq	.LBB1_81
@ %bb.78:
	str	r2, [sp, #4]                    @ 4-byte Spill
	movs	r0, #10
	ldr	r3, [sp, #44]                   @ 4-byte Reload
	ldrsh	r0, [r3, r0]
	ldr	r1, .LCPI1_9
	adds	r2, r1, r0
	adds	r2, #168
	asrs	r2, r2, #3
	subs	r0, r0, r1
	subs	r0, #8
	asrs	r0, r0, #3
	str	r0, [sp, #16]                   @ 4-byte Spill
	str	r2, [sp, #12]                   @ 4-byte Spill
	cmp	r0, r2
	bgt	.LBB1_79
	b	.LBB1_134
.LBB1_79:
	movs	r0, #0
.LBB1_80:
	movs	r1, #255
	ands	r1, r0
	ldr	r3, [sp, #20]                   @ 4-byte Reload
	lsls	r0, r3, #6
	movs	r2, #31
	lsls	r2, r2, #6
	adds	r2, #64
	ands	r2, r0
	lsls	r0, r4, #12
	adds	r0, r0, r2
	lsls	r2, r3, #27
	lsrs	r2, r2, #26
	adds	r0, r0, r2
	ldr	r2, [sp, #16]                   @ 4-byte Reload
	lsls	r2, r2, #27
	lsrs	r2, r2, #21
	adds	r0, r0, r2
	movs	r2, #3
	lsls	r3, r2, #25
	orrs	r3, r0
	movs	r0, #128
	add	r2, sp, #52
	bl	BgCmdBuffer_WriteData
	ldr	r2, [sp, #4]                    @ 4-byte Reload
.LBB1_81:
	movs	r1, #0
	cmp	r5, #0
	str	r1, [sp, #36]                   @ 4-byte Spill
	bne	.LBB1_83
@ %bb.82:
	movs	r1, #48
.LBB1_83:
	ldr	r0, [sp, #8]                    @ 4-byte Reload
	lsls	r3, r0, #8
	lsls	r0, r1, #16
	ldr	r5, .LCPI1_9
	lsls	r5, r5, #16
	cmp	r4, #1
	str	r5, [sp, #28]                   @ 4-byte Spill
	str	r0, [sp, #32]                   @ 4-byte Spill
	bne	.LBB1_85
@ %bb.84:
	adds	r0, r0, r5
.LBB1_85:
	str	r0, [sp, #40]                   @ 4-byte Spill
	subs	r3, #160
	subs	r1, r3, r1
	lsls	r1, r1, #16
	cmp	r4, #1
	bne	.LBB1_87
@ %bb.86:
	ldr	r0, [sp, #28]                   @ 4-byte Reload
	subs	r1, r1, r0
.LBB1_87:
	ldr	r0, [sp, #32]                   @ 4-byte Reload
	ldr	r5, [sp, #40]                   @ 4-byte Reload
	cmp	r1, r5
	bge	.LBB1_89
@ %bb.88:
	movs	r5, #1
	str	r5, [sp, #36]                   @ 4-byte Spill
.LBB1_89:
	ldrb	r5, [r6, #1]
	cmp	r5, #2
	ldr	r6, [sp, #24]                   @ 4-byte Reload
	blo	.LBB1_91
@ %bb.90:
	ldr	r6, [sp, #36]                   @ 4-byte Reload
.LBB1_91:
	cmp	r5, #2
	blo	.LBB1_93
@ %bb.92:
	lsls	r0, r3, #15
.LBB1_93:
	cmp	r6, #0
	push	{r0}
	pop	{r3}
	bne	.LBB1_95
@ %bb.94:
	ldr	r3, [sp, #40]                   @ 4-byte Reload
.LBB1_95:
	cmp	r6, #0
	bne	.LBB1_97
@ %bb.96:
	movs	r0, r1
.LBB1_97:
	movs	r1, r0
	ldr	r0, [sp, #44]                   @ 4-byte Reload
	ldr	r6, [r0, #8]
	movs	r0, r1
	cmp	r2, #0
	beq	.LBB1_119
.LBB1_98:
	movs	r1, r5
	adds	r5, r6, r2
	cmp	r5, r3
	bgt	.LBB1_100
@ %bb.99:
	movs	r5, r3
.LBB1_100:
	cmp	r5, r0
	blt	.LBB1_102
@ %bb.101:
	movs	r5, r0
.LBB1_102:
	subs	r0, r5, r6
	movs	r2, #1
	lsls	r3, r2, #19
	cmp	r0, r3
	push	{r0}
	pop	{r2}
	blt	.LBB1_104
@ %bb.103:
	movs	r2, r3
.LBB1_104:
	ldr	r3, .LCPI1_8
	cmp	r2, r3
	bgt	.LBB1_106
@ %bb.105:
	movs	r2, r3
.LBB1_106:
	cmp	r1, #2
	blo	.LBB1_108
@ %bb.107:
	movs	r3, r2
	b	.LBB1_109
.LBB1_108:
	movs	r3, #0
.LBB1_109:
	ldr	r1, [sp, #44]                   @ 4-byte Reload
	str	r3, [r1, #16]
	cmp	r5, r6
	bne	.LBB1_110
	b	.LBB1_31
.LBB1_110:
	movs	r3, r1
	adds	r3, #8
	adds	r2, r2, r6
	str	r2, [r3]
	asrs	r2, r2, #16
	asrs	r3, r6, #16
	ldr	r5, .LCPI1_9
	cmp	r0, #1
	blt	.LBB1_131
@ %bb.111:
	adds	r5, #168
	adds	r0, r2, r5
	asrs	r2, r0, #3
	adds	r0, r3, r5
	b	.LBB1_132
	.p2align	2
@ %bb.112:
.LCPI1_10:
	.long	33595512                        @ 0x200a078
	.p2align	2
@ %bb.113:
.LCPI1_11:
	.long	33554448                        @ 0x2000010
	.p2align	2
@ %bb.114:
.LCPI1_12:
	.long	50343016                        @ 0x3002c68
	.p2align	2
@ %bb.115:
.LCPI1_13:
	.long	50343088                        @ 0x3002cb0
	.p2align	2
@ %bb.116:
.LCPI1_14:
	.long	57100                           @ 0xdf0c
	.p2align	2
@ %bb.117:
.LCPI1_15:
	.long	7176                            @ 0x1c08
	.p2align	2
@ %bb.118:
.LCPI1_16:
	.long	33816080                        @ 0x203fe10
	.p2align	1
.LBB1_119:
	cmp	r4, #1
	bne	.LBB1_129
@ %bb.120:
	str	r3, [sp, #28]                   @ 4-byte Spill
	str	r5, [sp, #40]                   @ 4-byte Spill
	movs	r5, #1
	movs	r3, #0
	str	r3, [sp, #32]                   @ 4-byte Spill
	cmp	r6, r0
	str	r5, [sp, #36]                   @ 4-byte Spill
	bgt	.LBB1_122
@ %bb.121:
	ldr	r5, [sp, #32]                   @ 4-byte Reload
.LBB1_122:
	ldr	r3, [sp, #28]                   @ 4-byte Reload
	cmp	r6, r3
	ldr	r0, [sp, #24]                   @ 4-byte Reload
	blt	.LBB1_124
@ %bb.123:
	movs	r0, r5
.LBB1_124:
	ldr	r5, [sp, #40]                   @ 4-byte Reload
	cmp	r5, #2
	blo	.LBB1_126
@ %bb.125:
	str	r0, [sp, #20]                   @ 4-byte Spill
	ldr	r0, [sp, #32]                   @ 4-byte Reload
	str	r0, [sp, #36]                   @ 4-byte Spill
	ldr	r0, [sp, #20]                   @ 4-byte Reload
.LBB1_126:
	cmp	r0, #0
	bne	.LBB1_128
@ %bb.127:
	ldr	r0, [sp, #36]                   @ 4-byte Reload
	str	r0, [sp, #24]                   @ 4-byte Spill
.LBB1_128:
	ldr	r0, [sp, #24]                   @ 4-byte Reload
	cmp	r0, #0
	push	{r1}
	pop	{r0}
	bne	.LBB1_98
	b	.LBB1_130
.LBB1_129:
	cmp	r5, #2
	blo	.LBB1_98
.LBB1_130:
	movs	r0, #0
	ldr	r1, [sp, #44]                   @ 4-byte Reload
	str	r0, [r1, #16]
	b	.LBB1_31
.LBB1_131:
	adds	r5, #8
	subs	r0, r2, r5
	asrs	r2, r0, #3
	subs	r0, r3, r5
.LBB1_132:
	asrs	r0, r0, #3
	cmp	r0, r2
	bne	.LBB1_133
	b	.LBB1_31
.LBB1_133:
	movs	r0, r4
	bl	put_row
	b	.LBB1_30
.LBB1_134:
	movs	r0, #0
	str	r0, [sp, #36]                   @ 4-byte Spill
	add	r2, sp, #52
.LBB1_135:                              @ =>This Inner Loop Header: Depth=1
	str	r2, [sp, #32]                   @ 4-byte Spill
	ldr	r0, [sp, #16]                   @ 4-byte Reload
	ldr	r1, [sp, #36]                   @ 4-byte Reload
	adds	r2, r0, r1
	str	r2, [sp, #28]                   @ 4-byte Spill
	ldr	r0, [r3]
	ldr	r1, [sp, #20]                   @ 4-byte Reload
	bl	tile
	ldr	r2, [sp, #32]                   @ 4-byte Reload
	strh	r0, [r2]
	ldr	r0, [sp, #36]                   @ 4-byte Reload
	adds	r0, r0, #1
	ldr	r1, [sp, #12]                   @ 4-byte Reload
	ldr	r3, [sp, #28]                   @ 4-byte Reload
	cmp	r3, r1
	ldr	r3, [sp, #44]                   @ 4-byte Reload
	blt	.LBB1_136
	b	.LBB1_80
.LBB1_136:                              @   in Loop: Header=BB1_135 Depth=1
	adds	r2, r2, #2
	ldr	r1, [sp, #36]                   @ 4-byte Reload
	cmp	r1, #31
	str	r0, [sp, #36]                   @ 4-byte Spill
	blo	.LBB1_135
	b	.LBB1_80
	.p2align	2
@ %bb.137:
.LCPI1_1:
	.long	50343016                        @ 0x3002c68
.LCPI1_7:
	.long	WS_MX
.LCPI1_8:
	.long	4294443008                      @ 0xfff80000
.LCPI1_9:
	.long	WS_MY
.Lfunc_end1:
	.cantunwind
	.fnend
                                        @ -- End function
	.globl	ws_scroll0                      @ -- Begin function ws_scroll0
	.p2align	1
	.code	16                              @ @ws_scroll0
	.thumb_func
ws_scroll0:
	.fnstart
@ %bb.0:
	.save	{r7, lr}
	push	{r7, lr}
	.setfp	r7, sp
	add	r7, sp, #0
	movs	r3, #1
	bl	scroll
	pop	{r7}
	pop	{r0}
	bx	r0
.Lfunc_end2:
	.cantunwind
	.fnend
                                        @ -- End function
	.globl	ws_draw                         @ -- Begin function ws_draw
	.p2align	2
	.code	16                              @ @ws_draw
	.thumb_func
ws_draw:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, lr}
	push	{r4, r5, r6, r7, lr}
	.setfp	r7, sp, #12
	add	r7, sp, #12
	.pad	#44
	sub	sp, #44
	movs	r1, #28
	muls	r1, r0, r1
	ldr	r2, .LCPI3_0
	ldr	r3, [r1, r2]
	str	r3, [sp, #32]                   @ 4-byte Spill
	adds	r5, r1, r2
	ldr	r6, [r5, #4]
	ldr	r1, [r5, #8]
	str	r1, [sp, #36]                   @ 4-byte Spill
	lsrs	r1, r1, #16
	str	r1, [sp, #40]                   @ 4-byte Spill
	lsrs	r2, r6, #16
	movs	r3, #2
	mvns	r4, r3
	subs	r1, r0, #4
	cmp	r1, r4
	blo	.LBB3_7
@ %bb.1:
	ldr	r1, .LCPI3_2
	ldrb	r1, [r1]
	cmp	r1, #4
	bne	.LBB3_3
@ %bb.2:
	lsls	r1, r0, #1
	ldr	r4, .LCPI3_1
	adds	r1, r4, r1
	subs	r1, #8
	ldrh	r1, [r1]
	str	r1, [sp, #28]                   @ 4-byte Spill
	ldr	r1, .LCPI3_3
	ldrh	r1, [r1]
	movs	r4, #7
	ands	r4, r1
	cmp	r4, #1
	bls	.LBB3_5
.LBB3_3:
	cmp	r0, #1
	bne	.LBB3_7
@ %bb.4:
	ldr	r1, .LCPI3_6
	movs	r3, #0
	strb	r3, [r1, #1]
	strb	r3, [r1]
	ldr	r1, .LCPI3_1
	strh	r2, [r1, #4]
	adds	r3, r1, #6
	b	.LBB3_8
.LBB3_5:
	cmp	r0, #2
	blo	.LBB3_13
@ %bb.6:
	cmp	r4, #1
	bne	.LBB3_13
.LBB3_7:
	lsls	r1, r0, #2
	ldr	r3, .LCPI3_1
	strh	r2, [r3, r1]
	adds	r1, r3, r1
	adds	r3, r1, #2
.LBB3_8:
	ldr	r1, [sp, #40]                   @ 4-byte Reload
	strh	r1, [r3]
	lsls	r0, r0, #11
	ldr	r1, .LCPI3_9
	adds	r1, r0, r1
	ldr	r0, [sp, #36]                   @ 4-byte Reload
	lsrs	r0, r0, #19
	str	r0, [sp, #40]                   @ 4-byte Spill
	lsrs	r0, r6, #19
	str	r0, [sp, #20]                   @ 4-byte Spill
	movs	r0, #0
	movs	r2, #32
	str	r2, [sp, #16]                   @ 4-byte Spill
	ldr	r5, .LCPI3_10
	str	r1, [sp, #28]                   @ 4-byte Spill
.LBB3_9:                                @ =>This Loop Header: Depth=1
                                        @     Child Loop BB3_10 Depth 2
	str	r0, [sp, #24]                   @ 4-byte Spill
	ldr	r0, [sp, #40]                   @ 4-byte Reload
	lsls	r0, r0, #27
	lsrs	r0, r0, #22
	str	r0, [sp, #36]                   @ 4-byte Spill
	ldr	r4, [sp, #16]                   @ 4-byte Reload
	ldr	r6, [sp, #20]                   @ 4-byte Reload
.LBB3_10:                               @   Parent Loop BB3_9 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	movs	r1, r6
	ands	r1, r5
	ldr	r2, [sp, #40]                   @ 4-byte Reload
	ands	r2, r5
	ldr	r0, [sp, #32]                   @ 4-byte Reload
	bl	TileAt
	movs	r1, #31
	ands	r1, r6
	ldr	r2, [sp, #36]                   @ 4-byte Reload
	orrs	r1, r2
	lsls	r1, r1, #1
	ldr	r2, [sp, #28]                   @ 4-byte Reload
	strh	r0, [r2, r1]
	subs	r4, r4, #1
	adds	r6, r6, #1
	cmp	r4, #0
	bne	.LBB3_10
@ %bb.11:                               @   in Loop: Header=BB3_9 Depth=1
	ldr	r0, [sp, #40]                   @ 4-byte Reload
	adds	r0, r0, #1
	str	r0, [sp, #40]                   @ 4-byte Spill
	ldr	r0, [sp, #24]                   @ 4-byte Reload
	adds	r0, r0, #1
	cmp	r0, #32
	bne	.LBB3_9
.LBB3_12:
	add	sp, #44
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.LBB3_13:
	ldr	r1, .LCPI3_4
	ldr	r4, [sp, #28]                   @ 4-byte Reload
	ands	r4, r1
	str	r4, [sp, #28]                   @ 4-byte Spill
	lsls	r1, r0, #8
	ldr	r4, .LCPI3_5
	orrs	r4, r1
	ldr	r1, [sp, #28]                   @ 4-byte Reload
	cmp	r4, r1
	bne	.LBB3_3
@ %bb.14:
	lsls	r4, r0, #2
	ldr	r1, .LCPI3_6
	str	r4, [sp, #28]                   @ 4-byte Spill
	adds	r1, r4, r1
	ldr	r4, [sp, #32]                   @ 4-byte Reload
	str	r4, [r1, r3]
	cmp	r0, #1
	bne	.LBB3_18
@ %bb.15:
	movs	r1, r5
	adds	r1, #8
	adds	r6, r5, #4
	movs	r3, #0
	ldr	r4, .LCPI3_6
	strb	r3, [r4, #1]
	strb	r3, [r4]
	ldr	r4, .LCPI3_1
	strh	r2, [r4, #4]
	movs	r2, r4
	ldr	r4, [sp, #40]                   @ 4-byte Reload
	strh	r4, [r2, #6]
	movs	r4, #1
	lsls	r4, r4, #9
	ldr	r2, [r1]
	ldr	r6, [r6]
	ldr	r1, [r5]
	ldr	r5, .LCPI3_7
.LBB3_16:                               @ =>This Inner Loop Header: Depth=1
	stm	r5!, {r3}
	subs	r4, r4, #1
	bne	.LBB3_16
@ %bb.17:
	str	r1, [sp, #24]                   @ 4-byte Spill
	b	.LBB3_19
.LBB3_18:
	ldr	r1, .LCPI3_1
	ldr	r3, [sp, #28]                   @ 4-byte Reload
	strh	r2, [r1, r3]
	adds	r1, r1, r3
	ldr	r3, [sp, #40]                   @ 4-byte Reload
	strh	r3, [r1, #2]
	ldr	r1, [r5]
	str	r1, [sp, #24]                   @ 4-byte Spill
	ldr	r2, [sp, #36]                   @ 4-byte Reload
.LBB3_19:
	movs	r1, #3
	lsls	r1, r1, #25
	str	r0, [sp]                        @ 4-byte Spill
	lsls	r0, r0, #12
	orrs	r0, r1
	str	r0, [sp, #20]                   @ 4-byte Spill
	lsrs	r3, r6, #19
	lsls	r0, r3, #6
	ldr	r1, .LCPI3_8
	adds	r0, r0, r1
	str	r0, [sp, #12]                   @ 4-byte Spill
	movs	r0, #31
	lsls	r1, r0, #6
	lsrs	r0, r2, #19
	subs	r4, r0, #4
	str	r4, [sp, #32]                   @ 4-byte Spill
	adds	r0, #27
	str	r0, [sp, #8]                    @ 4-byte Spill
	movs	r2, r3
	lsls	r0, r3, #1
	subs	r0, #32
	str	r0, [sp, #4]                    @ 4-byte Spill
	str	r3, [sp, #16]                   @ 4-byte Spill
	str	r1, [sp, #40]                   @ 4-byte Spill
.LBB3_20:                               @ =>This Loop Header: Depth=1
                                        @     Child Loop BB3_21 Depth 2
	ldr	r0, [sp, #32]                   @ 4-byte Reload
	lsls	r0, r0, #6
	ands	r0, r1
	str	r0, [sp, #28]                   @ 4-byte Spill
	movs	r0, #15
	mvns	r6, r0
	ldr	r3, [sp, #12]                   @ 4-byte Reload
	ldr	r4, [sp, #4]                    @ 4-byte Reload
.LBB3_21:                               @   Parent Loop BB3_20 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	str	r4, [sp, #36]                   @ 4-byte Spill
	movs	r0, #62
	ands	r0, r4
	ldr	r5, [sp, #40]                   @ 4-byte Reload
	adds	r5, #64
	movs	r4, r3
	ands	r5, r3
	ldr	r1, [sp, #20]                   @ 4-byte Reload
	orrs	r5, r1
	orrs	r5, r0
	ldr	r0, [sp, #28]                   @ 4-byte Reload
	orrs	r5, r0
	adds	r1, r2, r6
	ldr	r0, [sp, #24]                   @ 4-byte Reload
	ldr	r2, [sp, #32]                   @ 4-byte Reload
	bl	tile
	ldr	r2, [sp, #16]                   @ 4-byte Reload
	strh	r0, [r5]
	ldr	r1, [sp, #40]                   @ 4-byte Reload
	adds	r4, #64
	movs	r3, r4
	ldr	r4, [sp, #36]                   @ 4-byte Reload
	adds	r4, r4, #2
	adds	r6, r6, #1
	cmp	r6, #48
	bne	.LBB3_21
@ %bb.22:                               @   in Loop: Header=BB3_20 Depth=1
	ldr	r5, [sp, #32]                   @ 4-byte Reload
	adds	r0, r5, #1
	ldr	r4, [sp, #8]                    @ 4-byte Reload
	cmp	r5, r4
	str	r0, [sp, #32]                   @ 4-byte Spill
	bne	.LBB3_20
@ %bb.23:
	ldr	r0, [sp]                        @ 4-byte Reload
	ldr	r1, .LCPI3_6
	adds	r0, r1, r0
	subs	r0, r0, #2
	movs	r1, #1
	strb	r1, [r0]
	b	.LBB3_12
	.p2align	2
@ %bb.24:
.LCPI3_0:
	.long	33595512                        @ 0x200a078
.LCPI3_1:
	.long	50343016                        @ 0x3002c68
.LCPI3_2:
	.long	33554448                        @ 0x2000010
.LCPI3_3:
	.long	50343088                        @ 0x3002cb0
.LCPI3_4:
	.long	57100                           @ 0xdf0c
.LCPI3_5:
	.long	7176                            @ 0x1c08
.LCPI3_6:
	.long	33816078                        @ 0x203fe0e
.LCPI3_7:
	.long	100722688                       @ 0x600e800
.LCPI3_8:
	.long	4294966272                      @ 0xfffffc00
.LCPI3_9:
	.long	100720640                       @ 0x600e000
.LCPI3_10:
	.long	65535                           @ 0xffff
.Lfunc_end3:
	.cantunwind
	.fnend
                                        @ -- End function
	.globl	ws_bgcnt                        @ -- Begin function ws_bgcnt
	.p2align	2
	.code	16                              @ @ws_bgcnt
	.thumb_func
ws_bgcnt:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, lr}
	push	{r4, r5, r6, r7, lr}
	.setfp	r7, sp, #12
	add	r7, sp, #12
	.pad	#52
	sub	sp, #52
	ldr	r4, .LCPI4_0
	ldrb	r0, [r4]
	cmp	r0, #7
	bne	.LBB4_10
@ %bb.1:
	movs	r0, #1
	lsls	r2, r0, #14
	movs	r0, #31
	lsls	r1, r0, #11
	movs	r0, #3
	lsls	r0, r0, #25
	ldr	r3, .LCPI4_1
	ldrh	r3, [r3, #2]
	lsrs	r4, r3, #14
	bne	.LBB4_4
@ %bb.2:
	lsls	r3, r3, #3
	ands	r3, r1
	orrs	r3, r0
	movs	r4, #32
.LBB4_3:                                @ =>This Inner Loop Header: Depth=1
	ldrh	r5, [r3]
	strh	r5, [r3, #60]
	ldrh	r5, [r3, #2]
	strh	r5, [r3, #62]
	adds	r3, #64
	subs	r4, r4, #1
	bne	.LBB4_3
.LBB4_4:
	ldr	r3, .LCPI4_1
	ldrh	r3, [r3, #4]
	cmp	r3, r2
	bhs	.LBB4_7
@ %bb.5:
	lsls	r3, r3, #3
	ands	r3, r1
	orrs	r3, r0
	movs	r4, #32
.LBB4_6:                                @ =>This Inner Loop Header: Depth=1
	ldrh	r5, [r3]
	strh	r5, [r3, #60]
	ldrh	r5, [r3, #2]
	strh	r5, [r3, #62]
	adds	r3, #64
	subs	r4, r4, #1
	bne	.LBB4_6
.LBB4_7:
	ldr	r3, .LCPI4_1
	ldrh	r3, [r3, #6]
	cmp	r3, r2
	ldr	r4, .LCPI4_0
	bhs	.LBB4_10
@ %bb.8:
	lsls	r2, r3, #3
	ands	r2, r1
	orrs	r2, r0
	movs	r0, #32
.LBB4_9:                                @ =>This Inner Loop Header: Depth=1
	ldrh	r1, [r2]
	strh	r1, [r2, #60]
	ldrh	r1, [r2, #2]
	strh	r1, [r2, #62]
	adds	r2, #64
	subs	r0, r0, #1
	bne	.LBB4_9
.LBB4_10:
	movs	r5, #1
	ldr	r3, .LCPI4_5
	movs	r6, #7
	str	r6, [sp, #4]                    @ 4-byte Spill
.LBB4_11:                               @ =>This Loop Header: Depth=1
                                        @     Child Loop BB4_23 Depth 2
                                        @     Child Loop BB4_25 Depth 2
                                        @       Child Loop BB4_26 Depth 3
	ldrb	r0, [r4]
	cmp	r0, #4
	bne	.LBB4_17
@ %bb.12:                               @   in Loop: Header=BB4_11 Depth=1
	lsls	r2, r5, #1
	ldr	r0, .LCPI4_1
	ldrh	r0, [r0, r2]
	ldrh	r1, [r3]
	ands	r1, r6
	cmp	r1, #1
	bhi	.LBB4_17
@ %bb.13:                               @   in Loop: Header=BB4_11 Depth=1
	cmp	r5, #2
	blo	.LBB4_15
@ %bb.14:                               @   in Loop: Header=BB4_11 Depth=1
	cmp	r1, #1
	beq	.LBB4_17
.LBB4_15:                               @   in Loop: Header=BB4_11 Depth=1
	ldr	r1, .LCPI4_2
	ands	r0, r1
	lsls	r1, r5, #8
	str	r2, [sp, #8]                    @ 4-byte Spill
	movs	r2, r6
	ldr	r6, .LCPI4_6
	adds	r1, r1, r6
	movs	r6, r2
	cmp	r1, r0
	bne	.LBB4_17
@ %bb.16:                               @   in Loop: Header=BB4_11 Depth=1
	movs	r0, #28
	muls	r0, r5, r0
	ldr	r1, .LCPI4_3
	ldr	r6, [r1, r0]
	lsls	r1, r5, #2
	ldr	r3, .LCPI4_4
	adds	r1, r3, r1
	ldr	r3, .LCPI4_5
	ldr	r2, [r1, #4]
	cmp	r6, r2
	push	{r6}
	pop	{r2}
	ldr	r6, [sp, #4]                    @ 4-byte Reload
	beq	.LBB4_19
.LBB4_17:                               @   in Loop: Header=BB4_11 Depth=1
	movs	r0, #0
	ldr	r1, .LCPI4_4
	strb	r0, [r1, r5]
.LBB4_18:                               @   in Loop: Header=BB4_11 Depth=1
	adds	r5, r5, #1
	cmp	r5, #4
	bne	.LBB4_11
	b	.LBB4_29
.LBB4_19:                               @   in Loop: Header=BB4_11 Depth=1
	adds	r1, r1, #4
	ldr	r1, [r1]
	cmp	r1, #0
	beq	.LBB4_17
@ %bb.20:                               @   in Loop: Header=BB4_11 Depth=1
	ldr	r1, .LCPI4_4
	str	r5, [sp]                        @ 4-byte Spill
	ldrb	r1, [r1, r5]
	cmp	r1, #0
	bne	.LBB4_28
@ %bb.21:                               @   in Loop: Header=BB4_11 Depth=1
	str	r2, [sp, #32]                   @ 4-byte Spill
	ldr	r1, .LCPI4_3
	adds	r1, r1, r0
	ldr	r0, [r1, #4]
	ldr	r1, [r1, #8]
	ldr	r2, [sp]                        @ 4-byte Reload
	cmp	r2, #1
	bne	.LBB4_24
@ %bb.22:                               @   in Loop: Header=BB4_11 Depth=1
	movs	r2, #1
	lsls	r2, r2, #9
	ldr	r3, .LCPI4_7
.LBB4_23:                               @   Parent Loop BB4_11 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	movs	r4, #0
	stm	r3!, {r4}
	subs	r2, r2, #1
	bne	.LBB4_23
.LBB4_24:                               @   in Loop: Header=BB4_11 Depth=1
	lsrs	r2, r1, #19
	lsrs	r3, r0, #19
	lsls	r0, r3, #6
	ldr	r1, .LCPI4_8
	adds	r0, r0, r1
	str	r0, [sp, #16]                   @ 4-byte Spill
	movs	r0, #3
	lsls	r0, r0, #25
	ldr	r1, [sp]                        @ 4-byte Reload
	lsls	r1, r1, #12
	adds	r0, r1, r0
	str	r0, [sp, #24]                   @ 4-byte Spill
	subs	r0, r2, #4
	str	r0, [sp, #40]                   @ 4-byte Spill
	adds	r2, #27
	str	r2, [sp, #20]                   @ 4-byte Spill
	movs	r0, #31
	lsls	r5, r0, #6
	lsls	r0, r3, #1
	subs	r0, #32
	str	r0, [sp, #12]                   @ 4-byte Spill
	ldr	r2, [sp, #32]                   @ 4-byte Reload
	str	r3, [sp, #28]                   @ 4-byte Spill
	str	r5, [sp, #48]                   @ 4-byte Spill
.LBB4_25:                               @   Parent Loop BB4_11 Depth=1
                                        @ =>  This Loop Header: Depth=2
                                        @       Child Loop BB4_26 Depth 3
	ldr	r0, [sp, #40]                   @ 4-byte Reload
	lsls	r0, r0, #6
	ands	r0, r5
	str	r0, [sp, #36]                   @ 4-byte Spill
	movs	r0, #15
	mvns	r4, r0
	ldr	r1, [sp, #16]                   @ 4-byte Reload
	ldr	r6, [sp, #12]                   @ 4-byte Reload
.LBB4_26:                               @   Parent Loop BB4_11 Depth=1
                                        @     Parent Loop BB4_25 Depth=2
                                        @ =>    This Inner Loop Header: Depth=3
	str	r1, [sp, #44]                   @ 4-byte Spill
	movs	r0, #62
	ands	r0, r6
	ldr	r5, [sp, #48]                   @ 4-byte Reload
	adds	r5, #64
	ands	r5, r1
	ldr	r1, [sp, #24]                   @ 4-byte Reload
	orrs	r5, r1
	orrs	r5, r0
	ldr	r0, [sp, #36]                   @ 4-byte Reload
	orrs	r5, r0
	adds	r1, r3, r4
	movs	r0, r2
	ldr	r2, [sp, #40]                   @ 4-byte Reload
	bl	tile
	ldr	r1, [sp, #44]                   @ 4-byte Reload
	ldr	r3, [sp, #28]                   @ 4-byte Reload
	ldr	r2, [sp, #32]                   @ 4-byte Reload
	strh	r0, [r5]
	ldr	r5, [sp, #48]                   @ 4-byte Reload
	adds	r1, #64
	adds	r6, r6, #2
	adds	r4, r4, #1
	cmp	r4, #48
	bne	.LBB4_26
@ %bb.27:                               @   in Loop: Header=BB4_25 Depth=2
	ldr	r4, [sp, #40]                   @ 4-byte Reload
	adds	r0, r4, #1
	ldr	r1, [sp, #20]                   @ 4-byte Reload
	cmp	r4, r1
	str	r0, [sp, #40]                   @ 4-byte Spill
	bne	.LBB4_25
.LBB4_28:                               @   in Loop: Header=BB4_11 Depth=1
	ldr	r6, .LCPI4_1
	ldr	r5, [sp, #8]                    @ 4-byte Reload
	adds	r0, r6, r5
	movs	r1, #1
	ldr	r2, .LCPI4_4
	ldr	r4, [sp]                        @ 4-byte Reload
	strb	r1, [r2, r4]
	ldrh	r0, [r0]
	ldr	r2, .LCPI4_9
	ands	r0, r2
	lsls	r2, r4, #9
	adds	r0, r0, r2
	lsls	r1, r1, #14
	adds	r0, r0, r1
	ldr	r3, .LCPI4_10
	strh	r0, [r5, r3]
	movs	r5, r4
	ldr	r4, .LCPI4_0
	ldr	r6, [sp, #4]                    @ 4-byte Reload
	ldr	r3, .LCPI4_5
	b	.LBB4_18
.LBB4_29:
	ldrb	r0, [r4]
	cmp	r0, #4
	bne	.LBB4_33
@ %bb.30:
	ldr	r0, .LCPI4_1
	ldrh	r0, [r0, #2]
	ldrh	r1, [r3]
	lsls	r1, r1, #29
	lsrs	r1, r1, #30
	bne	.LBB4_33
@ %bb.31:
	ldr	r1, .LCPI4_2
	ands	r0, r1
	ldr	r1, .LCPI4_11
	cmp	r0, r1
	bne	.LBB4_33
@ %bb.32:
	ldr	r0, .LCPI4_3
	ldr	r0, [r0, #28]
	ldr	r1, .LCPI4_4
	ldr	r1, [r1, #8]
	cmp	r0, r1
	beq	.LBB4_34
.LBB4_33:
	add	sp, #52
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.LBB4_34:
	ldr	r0, .LCPI4_4
	ldr	r0, [r0, #8]
	cmp	r0, #0
	beq	.LBB4_33
@ %bb.35:
	ldr	r0, .LCPI4_1
	ldrh	r0, [r0]
	ldr	r1, .LCPI4_2
	ands	r0, r1
	lsls	r1, r6, #10
	cmp	r0, r1
	bne	.LBB4_33
@ %bb.36:
	movs	r0, #1
	lsls	r0, r0, #14
	ldr	r2, .LCPI4_1
	ldrh	r1, [r2]
	orrs	r1, r0
	ldr	r0, .LCPI4_10
	strh	r1, [r0]
	ldrh	r0, [r2, #8]
	lsls	r0, r0, #23
	bne	.LBB4_33
@ %bb.37:
	movs	r0, #32
	ldr	r1, .LCPI4_12
	movs	r2, #0
.LBB4_38:                               @ =>This Inner Loop Header: Depth=1
	strh	r2, [r1, #2]
	strh	r2, [r1]
	adds	r1, #64
	subs	r0, r0, #1
	bne	.LBB4_38
	b	.LBB4_33
	.p2align	2
@ %bb.39:
.LCPI4_0:
	.long	33554448                        @ 0x2000010
.LCPI4_1:
	.long	50343008                        @ 0x3002c60
.LCPI4_2:
	.long	57100                           @ 0xdf0c
.LCPI4_3:
	.long	33595512                        @ 0x200a078
.LCPI4_4:
	.long	33816076                        @ 0x203fe0c
.LCPI4_5:
	.long	50343088                        @ 0x3002cb0
.LCPI4_6:
	.long	7176                            @ 0x1c08
.LCPI4_7:
	.long	100722688                       @ 0x600e800
.LCPI4_8:
	.long	4294966272                      @ 0xfffffc00
.LCPI4_9:
	.long	8447                            @ 0x20ff
.LCPI4_10:
	.long	67108872                        @ 0x4000008
.LCPI4_11:
	.long	7432                            @ 0x1d08
.LCPI4_12:
	.long	100720700                       @ 0x600e03c
.Lfunc_end4:
	.cantunwind
	.fnend
                                        @ -- End function
	.globl	ws_dispcnt                      @ -- Begin function ws_dispcnt
	.p2align	2
	.code	16                              @ @ws_dispcnt
	.thumb_func
ws_dispcnt:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, lr}
	push	{r4, r5, r6, r7, lr}
	.setfp	r7, sp, #12
	add	r7, sp, #12
	ldr	r0, .LCPI5_0
	ldrh	r2, [r0]
	lsls	r1, r2, #16
	asrs	r1, r1, #16
	lsls	r3, r2, #29
	bne	.LBB5_26
@ %bb.1:
	movs	r3, #15
	lsls	r3, r3, #8
	ands	r3, r2
	beq	.LBB5_26
@ %bb.2:
	ldr	r3, .LCPI5_1
	ldrb	r4, [r3]
	cmp	r4, #2
	beq	.LBB5_19
@ %bb.3:
	cmp	r4, #4
	bne	.LBB5_26
@ %bb.4:
	lsls	r4, r2, #22
	bpl	.LBB5_9
@ %bb.5:
	ldrb	r4, [r3]
	cmp	r4, #4
	bne	.LBB5_9
@ %bb.6:
	ldr	r4, .LCPI5_2
	ldrh	r4, [r4]
	ldrh	r5, [r0]
	lsls	r5, r5, #29
	lsrs	r5, r5, #30
	bne	.LBB5_9
@ %bb.7:
	ldr	r5, .LCPI5_3
	ands	r4, r5
	ldr	r5, .LCPI5_4
	cmp	r4, r5
	bne	.LBB5_9
@ %bb.8:
	ldr	r4, .LCPI5_5
	ldr	r5, [r4]
	ldr	r4, .LCPI5_6
	ldr	r6, [r4]
	cmp	r5, r6
	beq	.LBB5_27
.LBB5_9:
	lsls	r4, r2, #21
	bpl	.LBB5_14
@ %bb.10:
	ldrb	r4, [r3]
	cmp	r4, #4
	bne	.LBB5_14
@ %bb.11:
	ldr	r4, .LCPI5_2
	ldrh	r4, [r4, #2]
	ldrh	r5, [r0]
	lsls	r5, r5, #29
	bne	.LBB5_14
@ %bb.12:
	ldr	r5, .LCPI5_3
	ands	r4, r5
	ldr	r5, .LCPI5_7
	cmp	r4, r5
	bne	.LBB5_14
@ %bb.13:
	ldr	r4, .LCPI5_5
	ldr	r5, [r4, #28]
	ldr	r4, .LCPI5_6
	ldr	r6, [r4, #4]
	cmp	r5, r6
	beq	.LBB5_28
.LBB5_14:
	lsls	r4, r2, #20
	bpl	.LBB5_19
@ %bb.15:
	ldrb	r3, [r3]
	cmp	r3, #4
	bne	.LBB5_19
@ %bb.16:
	ldr	r3, .LCPI5_2
	ldrh	r3, [r3, #4]
	ldrh	r4, [r0]
	lsls	r4, r4, #29
	bne	.LBB5_19
@ %bb.17:
	ldr	r4, .LCPI5_3
	ands	r3, r4
	ldr	r4, .LCPI5_8
	cmp	r3, r4
	bne	.LBB5_19
@ %bb.18:
	ldr	r3, .LCPI5_5
	ldr	r4, [r3, #56]
	ldr	r3, .LCPI5_6
	ldr	r5, [r3, #8]
	cmp	r4, r5
	beq	.LBB5_29
.LBB5_19:
	lsls	r3, r2, #18
	ldr	r3, .LCPI5_2
	bpl	.LBB5_21
@ %bb.20:
	ldrh	r4, [r3, #54]
	cmp	r4, #0
	bne	.LBB5_26
.LBB5_21:
	lsls	r2, r2, #17
	bmi	.LBB5_23
@ %bb.22:
	cmp	r1, #0
	bpl	.LBB5_25
	b	.LBB5_26
.LBB5_23:
	ldrh	r2, [r3, #56]
	cmp	r1, #0
	bmi	.LBB5_26
@ %bb.24:
	cmp	r2, #0
	bne	.LBB5_26
.LBB5_25:
	movs	r4, #255
	adds	r4, #240
	ldr	r2, .LCPI5_9
	strh	r4, [r2]
	movs	r4, #160
	strh	r4, [r2, #4]
	ldrh	r3, [r3, #62]
	movs	r4, #63
	orrs	r4, r3
	movs	r3, #192
	bics	r4, r3
	strh	r4, [r2, #8]
	subs	r0, #14
	ldrh	r0, [r0]
	movs	r3, #32
	orrs	r3, r0
	movs	r0, #223
	bics	r3, r0
	strh	r3, [r2, #10]
	ldr	r0, .LCPI5_8
	adds	r0, #248
	orrs	r1, r0
.LBB5_26:
	ldr	r0, .LCPI5_10
	ands	r0, r1
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
.LBB5_27:
	ldr	r4, [r4]
	cmp	r4, #0
	bne	.LBB5_26
	b	.LBB5_9
.LBB5_28:
	ldr	r4, [r4, #4]
	cmp	r4, #0
	bne	.LBB5_26
	b	.LBB5_14
.LBB5_29:
	ldr	r3, [r3, #8]
	cmp	r3, #0
	bne	.LBB5_26
	b	.LBB5_19
	.p2align	2
@ %bb.30:
.LCPI5_0:
	.long	50343088                        @ 0x3002cb0
.LCPI5_1:
	.long	33554448                        @ 0x2000010
.LCPI5_2:
	.long	50343010                        @ 0x3002c62
.LCPI5_3:
	.long	57100                           @ 0xdf0c
.LCPI5_4:
	.long	7432                            @ 0x1d08
.LCPI5_5:
	.long	33595540                        @ 0x200a094
.LCPI5_6:
	.long	33816084                        @ 0x203fe14
.LCPI5_7:
	.long	7688                            @ 0x1e08
.LCPI5_8:
	.long	7944                            @ 0x1f08
.LCPI5_9:
	.long	67108928                        @ 0x4000040
.LCPI5_10:
	.long	65535                           @ 0xffff
.Lfunc_end5:
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function put_row
	.code	16                              @ @put_row
	.thumb_func
put_row:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, lr}
	push	{r4, r5, r6, r7, lr}
	.setfp	r7, sp, #12
	add	r7, sp, #12
	.pad	#108
	sub	sp, #108
	str	r2, [sp, #40]                   @ 4-byte Spill
	movs	r2, #6
	str	r1, [sp, #36]                   @ 4-byte Spill
	ldrsh	r1, [r1, r2]
	ldr	r2, .LCPI6_0
	adds	r3, r2, r1
	adds	r3, #248
	asrs	r3, r3, #3
	subs	r1, r1, r2
	subs	r1, #8
	asrs	r4, r1, #3
	str	r3, [sp, #24]                   @ 4-byte Spill
	cmp	r4, r3
	ble	.LBB6_2
.LBB6_1:
	add	sp, #108
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.LBB6_2:
	movs	r1, #3
	lsls	r1, r1, #25
	lsls	r0, r0, #12
	adds	r0, r0, r1
	str	r0, [sp, #20]                   @ 4-byte Spill
	ldr	r0, [sp, #24]                   @ 4-byte Reload
	adds	r0, r0, #1
	str	r0, [sp, #16]                   @ 4-byte Spill
	movs	r0, #31
	str	r0, [sp, #12]                   @ 4-byte Spill
	lsls	r1, r0, #6
	ldr	r0, [sp, #40]                   @ 4-byte Reload
	lsls	r0, r0, #27
	lsrs	r0, r0, #21
	str	r0, [sp, #4]                    @ 4-byte Spill
	adds	r1, #64
	str	r1, [sp, #8]                    @ 4-byte Spill
	b	.LBB6_4
.LBB6_3:                                @   in Loop: Header=BB6_4 Depth=1
	movs	r1, #255
	ldr	r5, [sp, #32]                   @ 4-byte Reload
	ands	r1, r5
	ldr	r4, [sp, #28]                   @ 4-byte Reload
	lsls	r0, r4, #6
	ldr	r2, [sp, #8]                    @ 4-byte Reload
	ands	r0, r2
	ldr	r2, [sp, #20]                   @ 4-byte Reload
	orrs	r0, r2
	lsls	r2, r4, #27
	lsrs	r3, r2, #26
	orrs	r3, r0
	ldr	r0, [sp, #4]                    @ 4-byte Reload
	orrs	r3, r0
	movs	r0, #0
	add	r2, sp, #44
	bl	BgCmdBuffer_WriteData
	adds	r4, r5, r4
	ldr	r0, [sp, #24]                   @ 4-byte Reload
	cmp	r4, r0
	bgt	.LBB6_1
.LBB6_4:                                @ =>This Loop Header: Depth=1
                                        @     Child Loop BB6_10 Depth 2
	ldr	r0, [sp, #16]                   @ 4-byte Reload
	subs	r0, r0, r4
	str	r4, [sp, #28]                   @ 4-byte Spill
	movs	r1, r4
	ldr	r2, [sp, #12]                   @ 4-byte Reload
	ands	r1, r2
	movs	r2, #32
	subs	r1, r2, r1
	str	r1, [sp, #32]                   @ 4-byte Spill
	cmp	r1, r0
	blt	.LBB6_6
@ %bb.5:                                @   in Loop: Header=BB6_4 Depth=1
	str	r0, [sp, #32]                   @ 4-byte Spill
.LBB6_6:                                @   in Loop: Header=BB6_4 Depth=1
	cmp	r0, #1
	blt	.LBB6_3
@ %bb.7:                                @   in Loop: Header=BB6_4 Depth=1
	ldr	r4, [sp, #32]                   @ 4-byte Reload
	cmp	r4, #1
	bgt	.LBB6_9
@ %bb.8:                                @   in Loop: Header=BB6_4 Depth=1
	movs	r4, #1
.LBB6_9:                                @   in Loop: Header=BB6_4 Depth=1
	add	r5, sp, #44
	ldr	r6, [sp, #28]                   @ 4-byte Reload
.LBB6_10:                               @   Parent Loop BB6_4 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	ldr	r0, [sp, #36]                   @ 4-byte Reload
	ldr	r0, [r0]
	movs	r1, r6
	ldr	r2, [sp, #40]                   @ 4-byte Reload
	bl	tile
	strh	r0, [r5]
	adds	r6, r6, #1
	adds	r5, r5, #2
	subs	r4, r4, #1
	bne	.LBB6_10
	b	.LBB6_3
	.p2align	2
@ %bb.11:
.LCPI6_0:
	.long	WS_MX
.Lfunc_end6:
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function tile
	.code	16                              @ @tile
	.thumb_func
tile:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, lr}
	push	{r4, r5, r6, r7, lr}
	.setfp	r7, sp, #12
	add	r7, sp, #12
	.pad	#4
	sub	sp, #4
	movs	r4, r1
	ldrb	r5, [r0]
	movs	r1, #0
	cmp	r5, #0
	beq	.LBB7_14
@ %bb.1:
	ldrb	r3, [r0, #1]
	cmp	r3, #0
	beq	.LBB7_14
@ %bb.2:
	lsls	r1, r5, #5
	cmp	r4, #0
	bpl	.LBB7_4
.LBB7_3:                                @ =>This Inner Loop Header: Depth=1
	adds	r4, r4, r1
	@APP
	@NO_APP
	cmp	r4, #0
	bmi	.LBB7_3
.LBB7_4:
	cmp	r4, r1
	blo	.LBB7_6
.LBB7_5:                                @ =>This Inner Loop Header: Depth=1
	subs	r4, r4, r1
	@APP
	@NO_APP
	cmp	r4, r1
	bge	.LBB7_5
.LBB7_6:
	lsls	r1, r3, #5
	cmp	r2, #0
	bpl	.LBB7_8
.LBB7_7:                                @ =>This Inner Loop Header: Depth=1
	adds	r2, r2, r1
	@APP
	@NO_APP
	cmp	r2, #0
	bmi	.LBB7_7
.LBB7_8:
	cmp	r2, r1
	blo	.LBB7_10
.LBB7_9:                                @ =>This Inner Loop Header: Depth=1
	subs	r2, r2, r1
	@APP
	@NO_APP
	cmp	r2, r1
	bge	.LBB7_9
.LBB7_10:
	ldr	r6, .LCPI7_0
	movs	r1, r4
	ands	r1, r6
	ands	r2, r6
	movs	r5, r0
	str	r2, [sp]                        @ 4-byte Spill
	bl	TileAt
	movs	r1, r0
	cmp	r4, #30
	blt	.LBB7_14
@ %bb.11:
	ldrb	r2, [r5]
	cmp	r2, #1
	bne	.LBB7_14
@ %bb.12:
	ldr	r2, .LCPI7_1
	movs	r3, r1
	ands	r3, r2
	bne	.LBB7_14
@ %bb.13:
	subs	r1, r4, #2
	ands	r1, r6
	movs	r0, r5
	ldr	r2, [sp]                        @ 4-byte Reload
	bl	TileAt
	movs	r1, r0
.LBB7_14:
	ldr	r0, .LCPI7_0
	ands	r0, r1
	add	sp, #4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.p2align	2
@ %bb.15:
.LCPI7_0:
	.long	65535                           @ 0xffff
.LCPI7_1:
	.long	1023                            @ 0x3ff
.Lfunc_end7:
	.cantunwind
	.fnend
                                        @ -- End function
