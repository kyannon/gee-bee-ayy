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
	.pad	#44
	sub	sp, #44
	str	r3, [sp, #36]                   @ 4-byte Spill
	movs	r3, r1
	movs	r4, r0
	movs	r0, #28
	muls	r0, r4, r0
	ldr	r1, .LCPI1_0
	ldr	r6, [r0, r1]
	adds	r5, r0, r1
	movs	r0, #2
	mvns	r0, r0
	subs	r1, r4, #4
	cmp	r1, r0
	str	r6, [sp, #40]                   @ 4-byte Spill
	blo	.LBB1_6
@ %bb.1:
	lsls	r0, r4, #1
	ldr	r1, .LCPI1_1
	adds	r0, r1, r0
	subs	r0, #8
	ldrh	r0, [r0]
	ldr	r1, .LCPI1_2
	ldrh	r6, [r1]
	movs	r1, #7
	ands	r1, r6
	ldr	r6, [sp, #40]                   @ 4-byte Reload
	cmp	r1, #1
	bhi	.LBB1_6
@ %bb.2:
	cmp	r4, #2
	blo	.LBB1_4
@ %bb.3:
	cmp	r1, #1
	beq	.LBB1_6
.LBB1_4:
	ldr	r1, .LCPI1_3
	ands	r0, r1
	lsls	r1, r4, #8
	ldr	r6, .LCPI1_4
	orrs	r6, r1
	cmp	r6, r0
	ldr	r6, [sp, #40]                   @ 4-byte Reload
	bne	.LBB1_6
@ %bb.5:
	lsls	r0, r4, #2
	ldr	r1, .LCPI1_5
	ldr	r6, [r0, r1]
	ldr	r1, [sp, #40]                   @ 4-byte Reload
	cmp	r1, r6
	ldr	r6, [sp, #40]                   @ 4-byte Reload
	beq	.LBB1_31
.LBB1_6:
	ldrb	r0, [r6]
	cmp	r0, #2
	blo	.LBB1_10
@ %bb.7:
	cmp	r3, #1
	blt	.LBB1_22
@ %bb.8:
	movs	r0, r4
	movs	r1, r5
	movs	r6, r2
	movs	r2, r3
	bl	ScrollRight
.LBB1_9:
	movs	r2, r6
	ldr	r6, [sp, #40]                   @ 4-byte Reload
	b	.LBB1_12
.LBB1_10:
	movs	r0, #0
	str	r0, [r5, #4]
.LBB1_11:
	str	r0, [r5, #12]
.LBB1_12:
	ldrb	r0, [r6, #1]
	cmp	r0, #2
	blo	.LBB1_16
@ %bb.13:
	cmp	r2, #1
	blt	.LBB1_24
@ %bb.14:
	ldr	r0, [sp, #36]                   @ 4-byte Reload
	cmp	r0, #0
	beq	.LBB1_26
@ %bb.15:
	movs	r0, r4
	movs	r1, r5
	bl	ScrollDown0
	b	.LBB1_21
.LBB1_16:
	movs	r0, #0
	ldr	r1, [sp, #36]                   @ 4-byte Reload
	cmp	r1, #0
	beq	.LBB1_18
@ %bb.17:
	movs	r1, r0
	b	.LBB1_19
.LBB1_18:
	movs	r1, #3
	lsls	r1, r1, #20
.LBB1_19:
	str	r1, [r5, #8]
.LBB1_20:
	str	r0, [r5, #16]
.LBB1_21:
	ldrh	r0, [r5, #6]
	lsls	r1, r4, #2
	ldr	r2, .LCPI1_1
	strh	r0, [r2, r1]
	adds	r0, r2, r1
	ldrh	r1, [r5, #10]
	strh	r1, [r0, #2]
	add	sp, #44
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.LBB1_22:
	cmp	r3, #0
	bmi	.LBB1_27
@ %bb.23:
	movs	r0, #0
	b	.LBB1_11
.LBB1_24:
	cmp	r2, #0
	bmi	.LBB1_28
.LBB1_25:
	movs	r0, #0
	b	.LBB1_20
.LBB1_26:
	movs	r0, r4
	movs	r1, r5
	bl	ScrollDown
	b	.LBB1_21
.LBB1_27:
	movs	r0, r4
	movs	r1, r5
	movs	r6, r2
	movs	r2, r3
	bl	ScrollLeft
	b	.LBB1_9
.LBB1_28:
	ldr	r0, [sp, #36]                   @ 4-byte Reload
	cmp	r0, #0
	beq	.LBB1_30
@ %bb.29:
	movs	r0, r4
	movs	r1, r5
	bl	ScrollUp0
	b	.LBB1_21
.LBB1_30:
	movs	r0, r4
	movs	r1, r5
	bl	ScrollUp
	b	.LBB1_21
.LBB1_31:
	ldr	r1, .LCPI1_5
	adds	r0, r0, r1
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.LBB1_6
@ %bb.32:
	ldr	r0, .LCPI1_6
	lsls	r1, r0, #16
	movs	r0, #0
	str	r0, [sp, #16]                   @ 4-byte Spill
	cmp	r4, #1
	str	r1, [sp, #24]                   @ 4-byte Spill
	beq	.LBB1_34
@ %bb.33:
	ldr	r0, [sp, #16]                   @ 4-byte Reload
	str	r0, [sp, #24]                   @ 4-byte Spill
.LBB1_34:
	ldrb	r0, [r6]
	str	r0, [sp, #28]                   @ 4-byte Spill
	lsls	r0, r0, #8
	subs	r0, #240
	str	r0, [sp, #8]                    @ 4-byte Spill
	lsls	r0, r0, #16
	cmp	r4, #1
	bne	.LBB1_36
@ %bb.35:
	subs	r0, r0, r1
.LBB1_36:
	str	r0, [sp, #20]                   @ 4-byte Spill
	movs	r0, #1
	str	r0, [sp, #32]                   @ 4-byte Spill
	ldr	r0, [sp, #24]                   @ 4-byte Reload
	ldr	r1, [sp, #20]                   @ 4-byte Reload
	cmp	r1, r0
	ldr	r1, [sp, #32]                   @ 4-byte Reload
	blt	.LBB1_38
@ %bb.37:
	ldr	r1, [sp, #16]                   @ 4-byte Reload
.LBB1_38:
	str	r1, [sp, #12]                   @ 4-byte Spill
	ldr	r1, [sp, #28]                   @ 4-byte Reload
	cmp	r1, #2
	ldr	r1, [sp, #32]                   @ 4-byte Reload
	blo	.LBB1_40
@ %bb.39:
	ldr	r1, [sp, #16]                   @ 4-byte Reload
.LBB1_40:
	ldr	r0, [sp, #12]                   @ 4-byte Reload
	orrs	r1, r0
	ldr	r0, [sp, #28]                   @ 4-byte Reload
	cmp	r0, #2
	blo	.LBB1_42
@ %bb.41:
	ldr	r0, [sp, #8]                    @ 4-byte Reload
	lsls	r0, r0, #15
	b	.LBB1_43
.LBB1_42:
	ldr	r0, [sp, #32]                   @ 4-byte Reload
	lsls	r0, r0, #19
.LBB1_43:
	cmp	r1, #0
	str	r0, [sp, #16]                   @ 4-byte Spill
	str	r0, [sp, #12]                   @ 4-byte Spill
	bne	.LBB1_45
@ %bb.44:
	ldr	r0, [sp, #24]                   @ 4-byte Reload
	str	r0, [sp, #12]                   @ 4-byte Spill
.LBB1_45:
	cmp	r1, #0
	ldr	r0, [sp, #20]                   @ 4-byte Reload
	bne	.LBB1_47
@ %bb.46:
	str	r0, [sp, #16]                   @ 4-byte Spill
.LBB1_47:
	ldr	r1, [r5, #4]
	ldrb	r0, [r6, #1]
	str	r0, [sp, #20]                   @ 4-byte Spill
	cmp	r3, #0
	str	r1, [sp, #24]                   @ 4-byte Spill
	beq	.LBB1_62
.LBB1_48:
	adds	r1, r1, r3
	ldr	r3, [sp, #12]                   @ 4-byte Reload
	cmp	r1, r3
	ldr	r0, [sp, #16]                   @ 4-byte Reload
	bgt	.LBB1_50
@ %bb.49:
	movs	r1, r3
.LBB1_50:
	cmp	r1, r0
	blt	.LBB1_52
@ %bb.51:
	movs	r1, r0
.LBB1_52:
	ldr	r0, [sp, #24]                   @ 4-byte Reload
	subs	r3, r1, r0
	movs	r0, #1
	lsls	r0, r0, #19
	cmp	r3, r0
	str	r3, [sp, #16]                   @ 4-byte Spill
	blt	.LBB1_54
@ %bb.53:
	movs	r3, r0
.LBB1_54:
	ldr	r0, .LCPI1_7
	cmp	r3, r0
	bgt	.LBB1_56
@ %bb.55:
	movs	r3, r0
.LBB1_56:
	ldr	r0, [sp, #28]                   @ 4-byte Reload
	cmp	r0, #2
	blo	.LBB1_58
@ %bb.57:
	movs	r0, r3
	b	.LBB1_59
.LBB1_58:
	movs	r0, #0
.LBB1_59:
	str	r0, [r5, #12]
	ldr	r0, [sp, #24]                   @ 4-byte Reload
	cmp	r1, r0
	beq	.LBB1_77
@ %bb.60:
	movs	r1, r0
	adds	r0, r5, #4
	str	r0, [sp, #28]                   @ 4-byte Spill
	movs	r0, r1
	adds	r1, r3, r1
	ldr	r3, [sp, #28]                   @ 4-byte Reload
	str	r1, [r3]
	asrs	r3, r1, #16
	asrs	r0, r0, #16
	str	r0, [sp, #28]                   @ 4-byte Spill
	ldr	r0, [sp, #16]                   @ 4-byte Reload
	ldr	r1, .LCPI1_6
	cmp	r0, #1
	blt	.LBB1_74
@ %bb.61:
	adds	r1, #248
	adds	r0, r3, r1
	asrs	r3, r0, #3
	ldr	r0, [sp, #28]                   @ 4-byte Reload
	adds	r0, r0, r1
	b	.LBB1_75
.LBB1_62:
	cmp	r4, #1
	bne	.LBB1_72
@ %bb.63:
	movs	r0, #1
	str	r0, [sp, #8]                    @ 4-byte Spill
	movs	r0, #0
	str	r0, [sp, #4]                    @ 4-byte Spill
	ldr	r0, [sp, #16]                   @ 4-byte Reload
	cmp	r1, r0
	ldr	r0, [sp, #8]                    @ 4-byte Reload
	bgt	.LBB1_65
@ %bb.64:
	ldr	r0, [sp, #4]                    @ 4-byte Reload
.LBB1_65:
	str	r0, [sp]                        @ 4-byte Spill
	ldr	r0, [sp, #12]                   @ 4-byte Reload
	cmp	r1, r0
	ldr	r1, [sp, #32]                   @ 4-byte Reload
	blt	.LBB1_67
@ %bb.66:
	ldr	r1, [sp]                        @ 4-byte Reload
.LBB1_67:
	ldr	r0, [sp, #28]                   @ 4-byte Reload
	cmp	r0, #2
	blo	.LBB1_69
@ %bb.68:
	ldr	r0, [sp, #4]                    @ 4-byte Reload
	str	r0, [sp, #8]                    @ 4-byte Spill
.LBB1_69:
	cmp	r1, #0
	ldr	r0, [sp, #32]                   @ 4-byte Reload
	bne	.LBB1_71
@ %bb.70:
	ldr	r0, [sp, #8]                    @ 4-byte Reload
.LBB1_71:
	cmp	r0, #0
	ldr	r1, [sp, #24]                   @ 4-byte Reload
	bne	.LBB1_48
	b	.LBB1_73
.LBB1_72:
	ldr	r0, [sp, #28]                   @ 4-byte Reload
	cmp	r0, #2
	blo	.LBB1_48
.LBB1_73:
	movs	r0, #0
	str	r0, [r5, #12]
	b	.LBB1_77
.LBB1_74:
	adds	r1, #8
	subs	r0, r3, r1
	asrs	r3, r0, #3
	ldr	r0, [sp, #28]                   @ 4-byte Reload
	subs	r0, r0, r1
.LBB1_75:
	asrs	r0, r0, #3
	cmp	r0, r3
	beq	.LBB1_77
@ %bb.76:
	movs	r0, r4
	movs	r1, r5
	movs	r6, r2
	movs	r2, r3
	bl	put_col
	movs	r2, r6
	ldr	r6, [sp, #40]                   @ 4-byte Reload
.LBB1_77:
	movs	r1, #0
	ldr	r0, [sp, #36]                   @ 4-byte Reload
	cmp	r0, #0
	str	r1, [sp, #24]                   @ 4-byte Spill
	bne	.LBB1_79
@ %bb.78:
	movs	r1, #48
.LBB1_79:
	ldr	r0, [sp, #20]                   @ 4-byte Reload
	lsls	r0, r0, #8
	str	r0, [sp, #40]                   @ 4-byte Spill
	lsls	r0, r1, #16
	ldr	r3, .LCPI1_8
	lsls	r3, r3, #16
	cmp	r4, #1
	str	r0, [sp, #28]                   @ 4-byte Spill
	str	r3, [sp, #20]                   @ 4-byte Spill
	bne	.LBB1_81
@ %bb.80:
	adds	r0, r0, r3
.LBB1_81:
	str	r0, [sp, #36]                   @ 4-byte Spill
	ldr	r3, [sp, #40]                   @ 4-byte Reload
	subs	r3, #160
	subs	r1, r3, r1
	lsls	r0, r1, #16
	cmp	r4, #1
	bne	.LBB1_83
@ %bb.82:
	ldr	r1, [sp, #20]                   @ 4-byte Reload
	subs	r0, r0, r1
.LBB1_83:
	ldr	r1, [sp, #36]                   @ 4-byte Reload
	str	r0, [sp, #20]                   @ 4-byte Spill
	cmp	r0, r1
	bge	.LBB1_85
@ %bb.84:
	movs	r1, #1
	str	r1, [sp, #24]                   @ 4-byte Spill
.LBB1_85:
	ldr	r0, [sp, #28]                   @ 4-byte Reload
	ldrb	r1, [r6, #1]
	str	r1, [sp, #40]                   @ 4-byte Spill
	cmp	r1, #2
	ldr	r6, [sp, #32]                   @ 4-byte Reload
	blo	.LBB1_87
@ %bb.86:
	ldr	r6, [sp, #24]                   @ 4-byte Reload
.LBB1_87:
	ldr	r1, [sp, #40]                   @ 4-byte Reload
	cmp	r1, #2
	blo	.LBB1_89
@ %bb.88:
	lsls	r0, r3, #15
.LBB1_89:
	cmp	r6, #0
	push	{r0}
	pop	{r3}
	bne	.LBB1_91
@ %bb.90:
	ldr	r3, [sp, #36]                   @ 4-byte Reload
.LBB1_91:
	cmp	r6, #0
	bne	.LBB1_93
@ %bb.92:
	ldr	r0, [sp, #20]                   @ 4-byte Reload
.LBB1_93:
	ldr	r6, [r5, #8]
	cmp	r2, #0
	beq	.LBB1_108
.LBB1_94:
	adds	r1, r6, r2
	cmp	r1, r3
	bgt	.LBB1_96
@ %bb.95:
	movs	r1, r3
.LBB1_96:
	cmp	r1, r0
	blt	.LBB1_98
@ %bb.97:
	movs	r1, r0
.LBB1_98:
	subs	r0, r1, r6
	movs	r2, #1
	lsls	r3, r2, #19
	cmp	r0, r3
	push	{r0}
	pop	{r2}
	blt	.LBB1_100
@ %bb.99:
	movs	r2, r3
.LBB1_100:
	ldr	r3, .LCPI1_7
	cmp	r2, r3
	bgt	.LBB1_102
@ %bb.101:
	movs	r2, r3
.LBB1_102:
	ldr	r3, [sp, #40]                   @ 4-byte Reload
	cmp	r3, #2
	blo	.LBB1_104
@ %bb.103:
	movs	r3, r2
	b	.LBB1_105
.LBB1_104:
	movs	r3, #0
.LBB1_105:
	str	r3, [r5, #16]
	cmp	r1, r6
	bne	.LBB1_106
	b	.LBB1_21
.LBB1_106:
	movs	r1, r5
	adds	r1, #8
	adds	r2, r2, r6
	str	r2, [r1]
	asrs	r2, r2, #16
	asrs	r1, r6, #16
	ldr	r3, .LCPI1_8
	cmp	r0, #1
	blt	.LBB1_119
@ %bb.107:
	adds	r3, #168
	adds	r0, r2, r3
	asrs	r2, r0, #3
	adds	r0, r1, r3
	b	.LBB1_120
.LBB1_108:
	cmp	r4, #1
	bne	.LBB1_118
@ %bb.109:
	str	r3, [sp, #20]                   @ 4-byte Spill
	movs	r1, #1
	movs	r3, #0
	str	r3, [sp, #24]                   @ 4-byte Spill
	str	r0, [sp, #28]                   @ 4-byte Spill
	cmp	r6, r0
	str	r1, [sp, #36]                   @ 4-byte Spill
	bgt	.LBB1_111
@ %bb.110:
	ldr	r1, [sp, #24]                   @ 4-byte Reload
.LBB1_111:
	ldr	r3, [sp, #20]                   @ 4-byte Reload
	cmp	r6, r3
	ldr	r0, [sp, #32]                   @ 4-byte Reload
	blt	.LBB1_113
@ %bb.112:
	movs	r0, r1
.LBB1_113:
	ldr	r1, [sp, #40]                   @ 4-byte Reload
	cmp	r1, #2
	blo	.LBB1_115
@ %bb.114:
	ldr	r1, [sp, #24]                   @ 4-byte Reload
	str	r1, [sp, #36]                   @ 4-byte Spill
.LBB1_115:
	cmp	r0, #0
	bne	.LBB1_117
@ %bb.116:
	ldr	r0, [sp, #36]                   @ 4-byte Reload
	str	r0, [sp, #32]                   @ 4-byte Spill
.LBB1_117:
	ldr	r0, [sp, #32]                   @ 4-byte Reload
	cmp	r0, #0
	ldr	r0, [sp, #28]                   @ 4-byte Reload
	bne	.LBB1_94
	b	.LBB1_25
.LBB1_118:
	ldr	r1, [sp, #40]                   @ 4-byte Reload
	cmp	r1, #2
	blo	.LBB1_94
	b	.LBB1_25
.LBB1_119:
	adds	r3, #8
	subs	r0, r2, r3
	asrs	r2, r0, #3
	subs	r0, r1, r3
.LBB1_120:
	asrs	r0, r0, #3
	cmp	r0, r2
	bne	.LBB1_121
	b	.LBB1_21
.LBB1_121:
	movs	r0, r4
	movs	r1, r5
	bl	put_row
	b	.LBB1_21
	.p2align	2
@ %bb.122:
.LCPI1_0:
	.long	33595512                        @ 0x200a078
.LCPI1_1:
	.long	50343016                        @ 0x3002c68
.LCPI1_2:
	.long	50343088                        @ 0x3002cb0
.LCPI1_3:
	.long	57100                           @ 0xdf0c
.LCPI1_4:
	.long	7176                            @ 0x1c08
.LCPI1_5:
	.long	33816080                        @ 0x203fe10
.LCPI1_6:
	.long	WS_MX
.LCPI1_7:
	.long	4294443008                      @ 0xfff80000
.LCPI1_8:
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
	.pad	#28
	sub	sp, #28
	movs	r1, #28
	muls	r1, r0, r1
	ldr	r3, .LCPI3_0
	ldr	r2, [r1, r3]
	str	r2, [sp, #16]                   @ 4-byte Spill
	adds	r6, r1, r3
	ldr	r1, [r6, #4]
	ldr	r3, [r6, #8]
	lsrs	r2, r3, #16
	str	r2, [sp, #24]                   @ 4-byte Spill
	lsrs	r2, r1, #16
	str	r2, [sp, #20]                   @ 4-byte Spill
	movs	r2, #2
	mvns	r2, r2
	subs	r4, r0, #4
	ldr	r5, .LCPI3_1
	cmp	r4, r2
	blo	.LBB3_6
@ %bb.1:
	lsls	r2, r0, #1
	adds	r2, r5, r2
	subs	r2, #8
	ldrh	r4, [r2]
	ldr	r2, .LCPI3_2
	ldrh	r5, [r2]
	movs	r2, #7
	ands	r2, r5
	cmp	r2, #1
	bls	.LBB3_4
.LBB3_2:
	cmp	r0, #1
	ldr	r5, .LCPI3_1
	bne	.LBB3_6
@ %bb.3:
	ldr	r2, .LCPI3_5
	movs	r4, #0
	str	r4, [r2, #4]
	str	r4, [r2]
	strb	r4, [r2, #11]
	strb	r4, [r2, #10]
	b	.LBB3_6
.LBB3_4:
	cmp	r0, #2
	ldr	r5, .LCPI3_1
	blo	.LBB3_11
@ %bb.5:
	cmp	r2, #1
	bne	.LBB3_11
.LBB3_6:
	lsls	r2, r0, #2
	ldr	r4, [sp, #20]                   @ 4-byte Reload
	strh	r4, [r5, r2]
	adds	r2, r5, r2
	ldr	r4, [sp, #24]                   @ 4-byte Reload
	strh	r4, [r2, #2]
	lsls	r0, r0, #11
	ldr	r2, .LCPI3_8
	adds	r2, r0, r2
	lsrs	r0, r3, #19
	str	r0, [sp, #24]                   @ 4-byte Spill
	lsrs	r0, r1, #19
	str	r0, [sp, #4]                    @ 4-byte Spill
	movs	r0, #0
	ldr	r3, .LCPI3_9
	str	r2, [sp, #12]                   @ 4-byte Spill
.LBB3_7:                                @ =>This Loop Header: Depth=1
                                        @     Child Loop BB3_8 Depth 2
	str	r0, [sp, #8]                    @ 4-byte Spill
	ldr	r0, [sp, #24]                   @ 4-byte Reload
	lsls	r0, r0, #27
	lsrs	r0, r0, #22
	str	r0, [sp, #20]                   @ 4-byte Spill
	movs	r4, #32
	ldr	r6, [sp, #4]                    @ 4-byte Reload
.LBB3_8:                                @   Parent Loop BB3_7 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	movs	r1, r6
	ands	r1, r3
	ldr	r2, [sp, #24]                   @ 4-byte Reload
	ands	r2, r3
	ldr	r0, [sp, #16]                   @ 4-byte Reload
	movs	r5, r3
	bl	TileAt
	movs	r3, r5
	ldr	r2, [sp, #12]                   @ 4-byte Reload
	movs	r1, #31
	ands	r1, r6
	ldr	r5, [sp, #20]                   @ 4-byte Reload
	orrs	r1, r5
	lsls	r1, r1, #1
	strh	r0, [r2, r1]
	subs	r4, r4, #1
	adds	r6, r6, #1
	cmp	r4, #0
	bne	.LBB3_8
@ %bb.9:                                @   in Loop: Header=BB3_7 Depth=1
	ldr	r0, [sp, #24]                   @ 4-byte Reload
	adds	r0, r0, #1
	str	r0, [sp, #24]                   @ 4-byte Spill
	ldr	r0, [sp, #8]                    @ 4-byte Reload
	adds	r0, r0, #1
	cmp	r0, #32
	bne	.LBB3_7
.LBB3_10:
	add	sp, #28
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.LBB3_11:
	ldr	r2, .LCPI3_3
	ands	r4, r2
	lsls	r2, r0, #8
	ldr	r5, .LCPI3_4
	orrs	r5, r2
	cmp	r5, r4
	bne	.LBB3_2
@ %bb.12:
	movs	r1, r6
	adds	r1, #8
	str	r1, [sp, #8]                    @ 4-byte Spill
	adds	r4, r6, #4
	lsls	r1, r0, #2
	ldr	r3, .LCPI3_5
	str	r1, [sp, #12]                   @ 4-byte Spill
	adds	r1, r1, r3
	ldr	r5, [sp, #16]                   @ 4-byte Reload
	str	r5, [r1, #12]
	cmp	r0, #1
	bne	.LBB3_15
@ %bb.13:
	movs	r1, #0
	str	r1, [r3, #4]
	str	r1, [r3]
	strb	r1, [r3, #11]
	strb	r1, [r3, #10]
	ldrb	r1, [r5]
	cmp	r1, #2
	bhs	.LBB3_17
@ %bb.14:
	movs	r1, #8
	movs	r3, r1
	ldr	r6, [sp, #24]                   @ 4-byte Reload
	b	.LBB3_19
.LBB3_15:
	str	r4, [sp]                        @ 4-byte Spill
	ldrb	r1, [r5]
	cmp	r1, #2
	bhs	.LBB3_34
@ %bb.16:
	movs	r1, #8
	str	r1, [sp, #4]                    @ 4-byte Spill
	b	.LBB3_38
.LBB3_17:
	lsls	r2, r1, #8
	subs	r2, #240
	ldr	r3, .LCPI3_6
	subs	r1, r2, r3
	cmp	r1, r3
	ldr	r6, [sp, #24]                   @ 4-byte Reload
	bge	.LBB3_19
@ %bb.18:
	asrs	r1, r2, #1
	movs	r3, r1
.LBB3_19:
	ldr	r2, [sp, #20]                   @ 4-byte Reload
	cmp	r2, r3
	bgt	.LBB3_21
@ %bb.20:
	movs	r2, r3
.LBB3_21:
	cmp	r2, r1
	blt	.LBB3_23
@ %bb.22:
	movs	r2, r1
.LBB3_23:
	str	r2, [sp, #4]                    @ 4-byte Spill
	lsls	r1, r2, #16
	str	r1, [r4]
	ldr	r1, .LCPI3_7
	movs	r3, r1
	adds	r3, #48
	cmp	r6, r3
	push	{r6}
	pop	{r4}
	bgt	.LBB3_25
@ %bb.24:
	movs	r4, r3
.LBB3_25:
	ldrb	r5, [r5, #1]
	lsls	r2, r5, #8
	subs	r2, r2, r1
	subs	r2, #208
	cmp	r4, r2
	blt	.LBB3_27
@ %bb.26:
	movs	r4, r2
.LBB3_27:
	cmp	r2, r3
	push	{r6}
	pop	{r2}
	blt	.LBB3_29
@ %bb.28:
	movs	r2, r4
.LBB3_29:
	cmp	r5, #2
	push	{r6}
	pop	{r3}
	blo	.LBB3_31
@ %bb.30:
	movs	r3, r2
.LBB3_31:
	cmp	r1, #1
	push	{r6}
	pop	{r1}
	ldr	r4, .LCPI3_1
	blt	.LBB3_33
@ %bb.32:
	movs	r1, r3
.LBB3_33:
	lsls	r2, r1, #16
	ldr	r3, [sp, #8]                    @ 4-byte Reload
	str	r2, [r3]
	ldr	r2, [sp, #20]                   @ 4-byte Reload
	ldr	r6, [sp, #4]                    @ 4-byte Reload
	subs	r2, r6, r2
	ldr	r5, .LCPI3_5
	str	r2, [r5]
	ldr	r2, [sp, #24]                   @ 4-byte Reload
	subs	r2, r1, r2
	str	r2, [r5, #4]
	b	.LBB3_42
.LBB3_34:
	ldrh	r4, [r6, #20]
	ldrb	r2, [r6, #24]
	ldr	r1, [r3]
	cmp	r2, #35
	bls	.LBB3_35
	b	.LBB3_55
.LBB3_35:
	movs	r3, #0
	.p2align	2
	add	r2, pc
	ldrb	r2, [r2, #4]
	lsls	r2, r2, #1
.LCPI3_10:
	add	pc, r2
@ %bb.36:
	.p2align	2
.LJTI3_0:
	.byte	(.LBB3_37-(.LCPI3_10+4))/2
	.byte	(.LBB3_55-(.LCPI3_10+4))/2
	.byte	(.LBB3_54-(.LCPI3_10+4))/2
	.byte	(.LBB3_55-(.LCPI3_10+4))/2
	.byte	(.LBB3_54-(.LCPI3_10+4))/2
	.byte	(.LBB3_53-(.LCPI3_10+4))/2
	.byte	(.LBB3_55-(.LCPI3_10+4))/2
	.byte	(.LBB3_53-(.LCPI3_10+4))/2
	.byte	(.LBB3_37-(.LCPI3_10+4))/2
	.byte	(.LBB3_37-(.LCPI3_10+4))/2
	.byte	(.LBB3_37-(.LCPI3_10+4))/2
	.byte	(.LBB3_43-(.LCPI3_10+4))/2
	.byte	(.LBB3_55-(.LCPI3_10+4))/2
	.byte	(.LBB3_43-(.LCPI3_10+4))/2
	.byte	(.LBB3_37-(.LCPI3_10+4))/2
	.byte	(.LBB3_43-(.LCPI3_10+4))/2
	.byte	(.LBB3_43-(.LCPI3_10+4))/2
	.byte	(.LBB3_37-(.LCPI3_10+4))/2
	.byte	(.LBB3_37-(.LCPI3_10+4))/2
	.byte	(.LBB3_55-(.LCPI3_10+4))/2
	.byte	(.LBB3_37-(.LCPI3_10+4))/2
	.byte	(.LBB3_37-(.LCPI3_10+4))/2
	.byte	(.LBB3_37-(.LCPI3_10+4))/2
	.byte	(.LBB3_43-(.LCPI3_10+4))/2
	.byte	(.LBB3_55-(.LCPI3_10+4))/2
	.byte	(.LBB3_55-(.LCPI3_10+4))/2
	.byte	(.LBB3_55-(.LCPI3_10+4))/2
	.byte	(.LBB3_37-(.LCPI3_10+4))/2
	.byte	(.LBB3_37-(.LCPI3_10+4))/2
	.byte	(.LBB3_37-(.LCPI3_10+4))/2
	.byte	(.LBB3_37-(.LCPI3_10+4))/2
	.byte	(.LBB3_43-(.LCPI3_10+4))/2
	.byte	(.LBB3_37-(.LCPI3_10+4))/2
	.byte	(.LBB3_37-(.LCPI3_10+4))/2
	.byte	(.LBB3_55-(.LCPI3_10+4))/2
	.byte	(.LBB3_37-(.LCPI3_10+4))/2
	.p2align	1
.LBB3_37:
	ldr	r1, [sp, #20]                   @ 4-byte Reload
	adds	r1, r3, r1
	str	r1, [sp, #4]                    @ 4-byte Spill
	ldr	r3, .LCPI3_5
.LBB3_38:
	ldrh	r2, [r6, #22]
	ldrb	r4, [r6, #24]
	ldr	r1, [r3, #4]
	cmp	r4, #35
	ldr	r5, [sp, #24]                   @ 4-byte Reload
	bls	.LBB3_39
	b	.LBB3_52
.LBB3_39:
	movs	r3, #0
	lsls	r4, r4, #2
	movs	r6, r5
	adr	r5, .LJTI3_1
	ldr	r4, [r5, r4]
	movs	r5, r6
	mov	pc, r4
@ %bb.40:
	.p2align	2
.LJTI3_1:
	.long	.LBB3_41+1
	.long	.LBB3_52+1
	.long	.LBB3_52+1
	.long	.LBB3_49+1
	.long	.LBB3_49+1
	.long	.LBB3_52+1
	.long	.LBB3_45+1
	.long	.LBB3_45+1
	.long	.LBB3_41+1
	.long	.LBB3_41+1
	.long	.LBB3_41+1
	.long	.LBB3_52+1
	.long	.LBB3_46+1
	.long	.LBB3_46+1
	.long	.LBB3_41+1
	.long	.LBB3_52+1
	.long	.LBB3_52+1
	.long	.LBB3_41+1
	.long	.LBB3_41+1
	.long	.LBB3_52+1
	.long	.LBB3_41+1
	.long	.LBB3_41+1
	.long	.LBB3_41+1
	.long	.LBB3_52+1
	.long	.LBB3_52+1
	.long	.LBB3_52+1
	.long	.LBB3_52+1
	.long	.LBB3_41+1
	.long	.LBB3_41+1
	.long	.LBB3_41+1
	.long	.LBB3_41+1
	.long	.LBB3_52+1
	.long	.LBB3_41+1
	.long	.LBB3_41+1
	.long	.LBB3_52+1
	.long	.LBB3_41+1
.LBB3_41:
	ldr	r6, [sp, #4]                    @ 4-byte Reload
	lsls	r1, r6, #16
	ldr	r2, [sp]                        @ 4-byte Reload
	str	r1, [r2]
	adds	r1, r3, r5
	lsls	r2, r1, #16
	ldr	r3, [sp, #8]                    @ 4-byte Reload
	str	r2, [r3]
	ldr	r4, .LCPI3_1
	ldr	r5, .LCPI3_5
.LBB3_42:
	ldr	r2, [sp, #12]                   @ 4-byte Reload
	strh	r6, [r4, r2]
	adds	r2, r4, r2
	strh	r1, [r2, #2]
	movs	r4, r0
	bl	draw_wide
	adds	r0, r5, r4
	movs	r1, #1
	strb	r1, [r0, #8]
	b	.LBB3_10
.LBB3_43:
	ldr	r2, .LCPI3_0
	ldrh	r5, [r2, #48]
	cmp	r5, #241
	blo	.LBB3_37
@ %bb.44:
	subs	r4, #240
	muls	r1, r4, r1
	subs	r5, #240
	movs	r2, r0
	movs	r0, r1
	movs	r1, r5
	@APP
	svc	#6
	@NO_APP
	movs	r3, r0
	movs	r0, r2
	b	.LBB3_37
.LBB3_45:
	lsls	r3, r1, #1
	b	.LBB3_41
.LBB3_46:
	ldr	r4, [sp, #16]                   @ 4-byte Reload
	ldrb	r4, [r4, #1]
	cmp	r4, #2
	blo	.LBB3_41
@ %bb.47:
	ldr	r4, .LCPI3_0
	ldrh	r4, [r4, #50]
	cmp	r4, #209
	blo	.LBB3_41
@ %bb.48:
	subs	r2, #208
	muls	r1, r2, r1
	subs	r4, #208
	movs	r2, r0
	movs	r0, r1
	movs	r1, r4
	@APP
	svc	#6
	@NO_APP
	movs	r3, r0
	movs	r0, r2
	b	.LBB3_41
.LBB3_49:
	ldr	r2, [sp, #16]                   @ 4-byte Reload
	ldrb	r2, [r2, #1]
	cmp	r2, #1
	bhi	.LBB3_51
@ %bb.50:
	movs	r3, #0
	b	.LBB3_41
.LBB3_51:
	lsrs	r2, r1, #31
	adds	r1, r1, r2
	asrs	r3, r1, #1
	b	.LBB3_41
.LBB3_52:
	movs	r3, r1
	b	.LBB3_41
.LBB3_53:
	lsls	r3, r1, #1
	b	.LBB3_37
.LBB3_54:
	lsrs	r2, r1, #31
	adds	r1, r1, r2
	asrs	r3, r1, #1
	b	.LBB3_37
.LBB3_55:
	movs	r3, r1
	b	.LBB3_37
	.p2align	2
@ %bb.56:
.LCPI3_0:
	.long	33595512                        @ 0x200a078
.LCPI3_1:
	.long	50343016                        @ 0x3002c68
.LCPI3_2:
	.long	50343088                        @ 0x3002cb0
.LCPI3_3:
	.long	57100                           @ 0xdf0c
.LCPI3_4:
	.long	7176                            @ 0x1c08
.LCPI3_5:
	.long	33816068                        @ 0x203fe04
.LCPI3_6:
	.long	WS_MX
.LCPI3_7:
	.long	WS_MY
.LCPI3_8:
	.long	100720640                       @ 0x600e000
.LCPI3_9:
	.long	65535                           @ 0xffff
.Lfunc_end3:
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function draw_wide
	.code	16                              @ @draw_wide
	.thumb_func
draw_wide:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, lr}
	push	{r4, r5, r6, r7, lr}
	.setfp	r7, sp, #12
	add	r7, sp, #12
	.pad	#28
	sub	sp, #28
	movs	r1, #28
	muls	r1, r0, r1
	ldr	r2, .LCPI4_0
	ldr	r4, [r1, r2]
	adds	r1, r1, r2
	ldr	r2, [r1, #4]
	ldr	r1, [r1, #8]
	lsrs	r5, r1, #19
	lsrs	r6, r2, #19
	cmp	r0, #1
	bne	.LBB4_3
@ %bb.1:
	movs	r1, #1
	lsls	r1, r1, #9
	ldr	r2, .LCPI4_1
	movs	r3, #0
.LBB4_2:                                @ =>This Inner Loop Header: Depth=1
	stm	r2!, {r3}
	subs	r1, r1, #1
	bne	.LBB4_2
.LBB4_3:
	movs	r1, #3
	lsls	r1, r1, #25
	lsls	r0, r0, #12
	adds	r3, r0, r1
	movs	r0, r6
	adds	r0, #47
	str	r0, [sp, #16]                   @ 4-byte Spill
	subs	r0, r5, #4
	adds	r5, #27
	str	r5, [sp, #8]                    @ 4-byte Spill
	subs	r6, #16
	str	r6, [sp, #4]                    @ 4-byte Spill
	movs	r6, r0
	movs	r0, #31
	lsls	r0, r0, #6
	str	r0, [sp, #24]                   @ 4-byte Spill
	b	.LBB4_5
.LBB4_4:                                @   in Loop: Header=BB4_5 Depth=1
	adds	r0, r6, #1
	ldr	r1, [sp, #8]                    @ 4-byte Reload
	cmp	r6, r1
	push	{r0}
	pop	{r6}
	beq	.LBB4_18
.LBB4_5:                                @ =>This Loop Header: Depth=1
                                        @     Child Loop BB4_8 Depth 2
                                        @       Child Loop BB4_11 Depth 3
                                        @       Child Loop BB4_13 Depth 3
                                        @       Child Loop BB4_15 Depth 3
                                        @       Child Loop BB4_17 Depth 3
	lsls	r1, r6, #6
	ldr	r0, [sp, #24]                   @ 4-byte Reload
	ands	r1, r0
	str	r1, [sp, #20]                   @ 4-byte Spill
	ldr	r0, [sp, #4]                    @ 4-byte Reload
	str	r6, [sp, #12]                   @ 4-byte Spill
	b	.LBB4_8
.LBB4_6:                                @   in Loop: Header=BB4_8 Depth=2
	ldr	r0, .LCPI4_2
	ands	r1, r0
	ands	r2, r0
	movs	r0, r4
	bl	TileAt
	movs	r3, r6
	ldr	r6, [sp, #12]                   @ 4-byte Reload
.LBB4_7:                                @   in Loop: Header=BB4_8 Depth=2
	ldr	r1, [sp, #24]                   @ 4-byte Reload
	adds	r1, #64
	lsls	r2, r5, #6
	ands	r2, r1
	orrs	r2, r3
	lsls	r1, r5, #27
	lsrs	r1, r1, #26
	orrs	r1, r2
	ldr	r2, [sp, #20]                   @ 4-byte Reload
	orrs	r1, r2
	strh	r0, [r1]
	adds	r0, r5, #1
	ldr	r1, [sp, #16]                   @ 4-byte Reload
	cmp	r5, r1
	beq	.LBB4_4
.LBB4_8:                                @   Parent Loop BB4_5 Depth=1
                                        @ =>  This Loop Header: Depth=2
                                        @       Child Loop BB4_11 Depth 3
                                        @       Child Loop BB4_13 Depth 3
                                        @       Child Loop BB4_15 Depth 3
                                        @       Child Loop BB4_17 Depth 3
	movs	r5, r0
	ldrb	r1, [r4]
	movs	r0, #0
	cmp	r1, #0
	beq	.LBB4_7
@ %bb.9:                                @   in Loop: Header=BB4_8 Depth=2
	ldrb	r2, [r4, #1]
	cmp	r2, #0
	beq	.LBB4_7
@ %bb.10:                               @   in Loop: Header=BB4_8 Depth=2
	lsls	r0, r1, #5
	cmp	r5, #0
	push	{r5}
	pop	{r1}
	bpl	.LBB4_12
.LBB4_11:                               @   Parent Loop BB4_5 Depth=1
                                        @     Parent Loop BB4_8 Depth=2
                                        @ =>    This Inner Loop Header: Depth=3
	adds	r1, r1, r0
	@APP
	@NO_APP
	cmp	r1, #0
	bmi	.LBB4_11
.LBB4_12:                               @   in Loop: Header=BB4_8 Depth=2
	cmp	r1, r0
	blo	.LBB4_14
.LBB4_13:                               @   Parent Loop BB4_5 Depth=1
                                        @     Parent Loop BB4_8 Depth=2
                                        @ =>    This Inner Loop Header: Depth=3
	subs	r1, r1, r0
	@APP
	@NO_APP
	cmp	r1, r0
	bge	.LBB4_13
.LBB4_14:                               @   in Loop: Header=BB4_8 Depth=2
	lsls	r0, r2, #5
	cmp	r6, #0
	push	{r6}
	pop	{r2}
	bpl	.LBB4_16
.LBB4_15:                               @   Parent Loop BB4_5 Depth=1
                                        @     Parent Loop BB4_8 Depth=2
                                        @ =>    This Inner Loop Header: Depth=3
	adds	r2, r2, r0
	@APP
	@NO_APP
	cmp	r2, #0
	bmi	.LBB4_15
.LBB4_16:                               @   in Loop: Header=BB4_8 Depth=2
	movs	r6, r3
	cmp	r2, r0
	blo	.LBB4_6
.LBB4_17:                               @   Parent Loop BB4_5 Depth=1
                                        @     Parent Loop BB4_8 Depth=2
                                        @ =>    This Inner Loop Header: Depth=3
	subs	r2, r2, r0
	@APP
	@NO_APP
	cmp	r2, r0
	bge	.LBB4_17
	b	.LBB4_6
.LBB4_18:
	add	sp, #28
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.p2align	2
@ %bb.19:
.LCPI4_0:
	.long	33595512                        @ 0x200a078
.LCPI4_1:
	.long	100722688                       @ 0x600e800
.LCPI4_2:
	.long	65535                           @ 0xffff
.Lfunc_end4:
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
	.pad	#4
	sub	sp, #4
	ldr	r4, .LCPI5_0
	ldrh	r0, [r4]
	ldr	r2, .LCPI5_1
	ldr	r6, .LCPI5_2
	ldrh	r1, [r6]
	lsls	r1, r1, #29
	lsrs	r1, r1, #30
	ldr	r5, .LCPI5_5
	ldr	r3, .LCPI5_6
	bne	.LBB5_3
@ %bb.1:
	ands	r0, r2
	ldr	r1, .LCPI5_3
	cmp	r0, r1
	bne	.LBB5_3
@ %bb.2:
	ldr	r0, .LCPI5_4
	ldr	r0, [r0]
	ldr	r1, [r3]
	cmp	r0, r1
	beq	.LBB5_16
.LBB5_3:
	movs	r0, #0
	strb	r0, [r5]
.LBB5_4:
	ldrh	r0, [r4, #2]
	ldrh	r1, [r6]
	lsls	r1, r1, #29
	bne	.LBB5_7
@ %bb.5:
	ands	r0, r2
	ldr	r1, .LCPI5_9
	cmp	r0, r1
	bne	.LBB5_7
@ %bb.6:
	ldr	r0, .LCPI5_4
	ldr	r0, [r0, #28]
	ldr	r1, [r3, #4]
	cmp	r0, r1
	beq	.LBB5_20
.LBB5_7:
	movs	r0, #0
	strb	r0, [r5, #1]
.LBB5_8:
	ldrh	r0, [r4, #4]
	ldrh	r1, [r6]
	lsls	r1, r1, #29
	bne	.LBB5_11
@ %bb.9:
	ands	r0, r2
	ldr	r1, .LCPI5_10
	cmp	r0, r1
	bne	.LBB5_11
@ %bb.10:
	ldr	r0, .LCPI5_4
	ldr	r0, [r0, #56]
	ldr	r1, [r3, #8]
	cmp	r0, r1
	beq	.LBB5_24
.LBB5_11:
	movs	r0, #0
	strb	r0, [r5, #2]
.LBB5_12:
	ldrh	r0, [r4]
	ldrh	r1, [r6]
	lsls	r1, r1, #29
	lsrs	r1, r1, #30
	bne	.LBB5_15
@ %bb.13:
	ands	r0, r2
	ldr	r1, .LCPI5_3
	cmp	r0, r1
	bne	.LBB5_15
@ %bb.14:
	ldr	r0, .LCPI5_4
	ldr	r0, [r0]
	ldr	r1, [r3]
	cmp	r0, r1
	beq	.LBB5_28
.LBB5_15:
	add	sp, #4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.LBB5_16:
	ldr	r0, [r3]
	cmp	r0, #0
	beq	.LBB5_3
@ %bb.17:
	ldrb	r0, [r5]
	cmp	r0, #0
	bne	.LBB5_19
@ %bb.18:
	movs	r0, #1
	bl	draw_wide
	ldr	r3, .LCPI5_6
	ldr	r2, .LCPI5_1
.LBB5_19:
	movs	r0, #1
	strb	r0, [r5]
	ldrh	r0, [r4]
	ldr	r1, .LCPI5_7
	ands	r1, r0
	movs	r0, #33
	lsls	r0, r0, #9
	adds	r0, r1, r0
	ldr	r1, .LCPI5_8
	strh	r0, [r1, #2]
	b	.LBB5_4
.LBB5_20:
	ldr	r0, [r3, #4]
	cmp	r0, #0
	beq	.LBB5_7
@ %bb.21:
	ldrb	r0, [r5, #1]
	cmp	r0, #0
	bne	.LBB5_23
@ %bb.22:
	movs	r0, #2
	bl	draw_wide
	ldr	r3, .LCPI5_6
	ldr	r2, .LCPI5_1
.LBB5_23:
	movs	r0, #1
	strb	r0, [r5, #1]
	ldrh	r0, [r4, #2]
	ldr	r1, .LCPI5_7
	ands	r1, r0
	movs	r0, #17
	lsls	r0, r0, #10
	adds	r0, r1, r0
	ldr	r1, .LCPI5_8
	strh	r0, [r1, #4]
	b	.LBB5_8
.LBB5_24:
	ldr	r0, [r3, #8]
	cmp	r0, #0
	beq	.LBB5_11
@ %bb.25:
	ldrb	r0, [r5, #2]
	cmp	r0, #0
	bne	.LBB5_27
@ %bb.26:
	movs	r0, #3
	bl	draw_wide
	ldr	r3, .LCPI5_6
	ldr	r2, .LCPI5_1
.LBB5_27:
	movs	r0, #1
	strb	r0, [r5, #2]
	ldrh	r0, [r4, #4]
	ldr	r1, .LCPI5_7
	ands	r1, r0
	movs	r0, #35
	lsls	r0, r0, #9
	adds	r0, r1, r0
	ldr	r1, .LCPI5_8
	strh	r0, [r1, #6]
	b	.LBB5_12
.LBB5_28:
	ldr	r0, [r3]
	cmp	r0, #0
	beq	.LBB5_15
@ %bb.29:
	subs	r0, r4, #2
	ldrh	r1, [r0]
	ands	r1, r2
	movs	r2, #7
	lsls	r2, r2, #10
	cmp	r1, r2
	bne	.LBB5_15
@ %bb.30:
	movs	r1, #1
	lsls	r1, r1, #14
	ldrh	r0, [r0]
	orrs	r0, r1
	ldr	r1, .LCPI5_8
	strh	r0, [r1]
	ldrh	r0, [r4, #6]
	lsls	r0, r0, #23
	bne	.LBB5_15
@ %bb.31:
	movs	r0, #32
	ldr	r1, .LCPI5_11
	movs	r2, #0
.LBB5_32:                               @ =>This Inner Loop Header: Depth=1
	strh	r2, [r1, #2]
	strh	r2, [r1]
	adds	r1, #64
	subs	r0, r0, #1
	bne	.LBB5_32
	b	.LBB5_15
	.p2align	2
@ %bb.33:
.LCPI5_0:
	.long	50343010                        @ 0x3002c62
.LCPI5_1:
	.long	57100                           @ 0xdf0c
.LCPI5_2:
	.long	50343088                        @ 0x3002cb0
.LCPI5_3:
	.long	7432                            @ 0x1d08
.LCPI5_4:
	.long	33595540                        @ 0x200a094
.LCPI5_5:
	.long	33816077                        @ 0x203fe0d
.LCPI5_6:
	.long	33816084                        @ 0x203fe14
.LCPI5_7:
	.long	8447                            @ 0x20ff
.LCPI5_8:
	.long	67108872                        @ 0x4000008
.LCPI5_9:
	.long	7688                            @ 0x1e08
.LCPI5_10:
	.long	7944                            @ 0x1f08
.LCPI5_11:
	.long	100720700                       @ 0x600e03c
.Lfunc_end5:
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function put_col
	.code	16                              @ @put_col
	.thumb_func
put_col:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, lr}
	push	{r4, r5, r6, r7, lr}
	.setfp	r7, sp, #12
	add	r7, sp, #12
	.pad	#84
	sub	sp, #84
	str	r2, [sp, #8]                    @ 4-byte Spill
	movs	r2, #10
	str	r1, [sp, #16]                   @ 4-byte Spill
	ldrsh	r3, [r1, r2]
	ldr	r1, .LCPI6_0
	adds	r2, r1, r3
	adds	r2, #168
	asrs	r2, r2, #3
	subs	r1, r3, r1
	subs	r1, #8
	asrs	r6, r1, #3
	str	r2, [sp, #12]                   @ 4-byte Spill
	cmp	r6, r2
	ble	.LBB6_2
@ %bb.1:
	movs	r2, #0
	b	.LBB6_17
.LBB6_2:
	str	r0, [sp, #4]                    @ 4-byte Spill
	movs	r5, #0
	str	r6, [sp]                        @ 4-byte Spill
	movs	r4, r5
.LBB6_3:                                @ =>This Loop Header: Depth=1
                                        @     Child Loop BB6_6 Depth 2
                                        @     Child Loop BB6_8 Depth 2
                                        @     Child Loop BB6_10 Depth 2
                                        @     Child Loop BB6_12 Depth 2
	ldr	r0, [sp, #16]                   @ 4-byte Reload
	ldr	r0, [r0]
	ldrb	r3, [r0]
	cmp	r3, #0
	push	{r5}
	pop	{r1}
	beq	.LBB6_14
@ %bb.4:                                @   in Loop: Header=BB6_3 Depth=1
	ldrb	r2, [r0, #1]
	cmp	r2, #0
	push	{r5}
	pop	{r1}
	beq	.LBB6_14
@ %bb.5:                                @   in Loop: Header=BB6_3 Depth=1
	lsls	r3, r3, #5
	ldr	r1, [sp, #8]                    @ 4-byte Reload
	cmp	r1, #0
	bpl	.LBB6_7
.LBB6_6:                                @   Parent Loop BB6_3 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	adds	r1, r1, r3
	@APP
	@NO_APP
	cmp	r1, #0
	bmi	.LBB6_6
.LBB6_7:                                @   in Loop: Header=BB6_3 Depth=1
	cmp	r1, r3
	blo	.LBB6_9
.LBB6_8:                                @   Parent Loop BB6_3 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	subs	r1, r1, r3
	@APP
	@NO_APP
	cmp	r1, r3
	bge	.LBB6_8
.LBB6_9:                                @   in Loop: Header=BB6_3 Depth=1
	lsls	r3, r2, #5
	cmp	r6, #0
	push	{r6}
	pop	{r2}
	bpl	.LBB6_11
.LBB6_10:                               @   Parent Loop BB6_3 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	adds	r2, r2, r3
	@APP
	@NO_APP
	cmp	r2, #0
	bmi	.LBB6_10
.LBB6_11:                               @   in Loop: Header=BB6_3 Depth=1
	cmp	r2, r3
	blo	.LBB6_13
.LBB6_12:                               @   Parent Loop BB6_3 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	subs	r2, r2, r3
	@APP
	@NO_APP
	cmp	r2, r3
	bge	.LBB6_12
.LBB6_13:                               @   in Loop: Header=BB6_3 Depth=1
	ldr	r3, .LCPI6_1
	ands	r1, r3
	ands	r2, r3
	bl	TileAt
	movs	r1, r0
.LBB6_14:                               @   in Loop: Header=BB6_3 Depth=1
	lsls	r0, r4, #1
	add	r2, sp, #20
	strh	r1, [r2, r0]
	adds	r2, r4, #1
	ldr	r0, [sp, #12]                   @ 4-byte Reload
	cmp	r6, r0
	bge	.LBB6_16
@ %bb.15:                               @   in Loop: Header=BB6_3 Depth=1
	adds	r6, r6, #1
	cmp	r4, #31
	push	{r2}
	pop	{r4}
	blo	.LBB6_3
.LBB6_16:
	ldr	r0, [sp, #4]                    @ 4-byte Reload
	ldr	r6, [sp]                        @ 4-byte Reload
.LBB6_17:
	movs	r1, #255
	ands	r1, r2
	ldr	r3, [sp, #8]                    @ 4-byte Reload
	lsls	r4, r3, #6
	movs	r2, #31
	lsls	r2, r2, #6
	adds	r2, #64
	ands	r2, r4
	lsls	r0, r0, #12
	adds	r0, r0, r2
	lsls	r2, r3, #27
	lsrs	r2, r2, #26
	adds	r0, r0, r2
	lsls	r2, r6, #27
	lsrs	r2, r2, #21
	adds	r0, r0, r2
	movs	r2, #3
	lsls	r2, r2, #25
	adds	r3, r0, r2
	movs	r0, #128
	add	r2, sp, #20
	bl	BgCmdBuffer_WriteData
	add	sp, #84
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.p2align	2
@ %bb.18:
.LCPI6_0:
	.long	WS_MY
.LCPI6_1:
	.long	65535                           @ 0xffff
.Lfunc_end6:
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
	str	r2, [sp, #32]                   @ 4-byte Spill
	movs	r2, #6
	str	r1, [sp, #40]                   @ 4-byte Spill
	ldrsh	r1, [r1, r2]
	ldr	r2, .LCPI7_0
	adds	r3, r2, r1
	adds	r3, #248
	asrs	r3, r3, #3
	subs	r1, r1, r2
	subs	r1, #8
	asrs	r4, r1, #3
	str	r3, [sp, #24]                   @ 4-byte Spill
	cmp	r4, r3
	ble	.LBB7_2
.LBB7_1:
	add	sp, #108
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.LBB7_2:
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
	ldr	r0, [sp, #32]                   @ 4-byte Reload
	lsls	r0, r0, #27
	lsrs	r0, r0, #21
	str	r0, [sp, #4]                    @ 4-byte Spill
	adds	r1, #64
	str	r1, [sp, #8]                    @ 4-byte Spill
	b	.LBB7_4
.LBB7_3:                                @   in Loop: Header=BB7_4 Depth=1
	movs	r1, #255
	ldr	r5, [sp, #28]                   @ 4-byte Reload
	ands	r1, r5
	ldr	r4, [sp, #36]                   @ 4-byte Reload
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
	bgt	.LBB7_1
.LBB7_4:                                @ =>This Loop Header: Depth=1
                                        @     Child Loop BB7_12 Depth 2
                                        @       Child Loop BB7_15 Depth 3
                                        @       Child Loop BB7_17 Depth 3
                                        @       Child Loop BB7_19 Depth 3
                                        @       Child Loop BB7_21 Depth 3
	ldr	r0, [sp, #16]                   @ 4-byte Reload
	subs	r0, r0, r4
	str	r4, [sp, #36]                   @ 4-byte Spill
	movs	r1, r4
	ldr	r2, [sp, #12]                   @ 4-byte Reload
	ands	r1, r2
	movs	r2, #32
	subs	r1, r2, r1
	str	r1, [sp, #28]                   @ 4-byte Spill
	cmp	r1, r0
	blt	.LBB7_6
@ %bb.5:                                @   in Loop: Header=BB7_4 Depth=1
	str	r0, [sp, #28]                   @ 4-byte Spill
.LBB7_6:                                @   in Loop: Header=BB7_4 Depth=1
	cmp	r0, #1
	blt	.LBB7_3
@ %bb.7:                                @   in Loop: Header=BB7_4 Depth=1
	ldr	r4, [sp, #28]                   @ 4-byte Reload
	cmp	r4, #1
	bgt	.LBB7_9
@ %bb.8:                                @   in Loop: Header=BB7_4 Depth=1
	movs	r4, #1
.LBB7_9:                                @   in Loop: Header=BB7_4 Depth=1
	movs	r6, #0
	movs	r5, r6
	b	.LBB7_12
.LBB7_10:                               @   in Loop: Header=BB7_12 Depth=2
	ldr	r3, .LCPI7_1
	ands	r1, r3
	ands	r2, r3
	bl	TileAt
	movs	r1, r0
.LBB7_11:                               @   in Loop: Header=BB7_12 Depth=2
	lsls	r0, r5, #1
	add	r2, sp, #44
	strh	r1, [r2, r0]
	adds	r5, r5, #1
	cmp	r5, r4
	beq	.LBB7_3
.LBB7_12:                               @   Parent Loop BB7_4 Depth=1
                                        @ =>  This Loop Header: Depth=2
                                        @       Child Loop BB7_15 Depth 3
                                        @       Child Loop BB7_17 Depth 3
                                        @       Child Loop BB7_19 Depth 3
                                        @       Child Loop BB7_21 Depth 3
	ldr	r0, [sp, #40]                   @ 4-byte Reload
	ldr	r0, [r0]
	ldrb	r3, [r0]
	cmp	r3, #0
	push	{r6}
	pop	{r1}
	beq	.LBB7_11
@ %bb.13:                               @   in Loop: Header=BB7_12 Depth=2
	ldrb	r2, [r0, #1]
	cmp	r2, #0
	push	{r6}
	pop	{r1}
	beq	.LBB7_11
@ %bb.14:                               @   in Loop: Header=BB7_12 Depth=2
	lsls	r3, r3, #5
	ldr	r1, [sp, #36]                   @ 4-byte Reload
	adds	r1, r5, r1
	bpl	.LBB7_16
.LBB7_15:                               @   Parent Loop BB7_4 Depth=1
                                        @     Parent Loop BB7_12 Depth=2
                                        @ =>    This Inner Loop Header: Depth=3
	adds	r1, r1, r3
	@APP
	@NO_APP
	cmp	r1, #0
	bmi	.LBB7_15
.LBB7_16:                               @   in Loop: Header=BB7_12 Depth=2
	cmp	r1, r3
	blo	.LBB7_18
.LBB7_17:                               @   Parent Loop BB7_4 Depth=1
                                        @     Parent Loop BB7_12 Depth=2
                                        @ =>    This Inner Loop Header: Depth=3
	subs	r1, r1, r3
	@APP
	@NO_APP
	cmp	r1, r3
	bge	.LBB7_17
.LBB7_18:                               @   in Loop: Header=BB7_12 Depth=2
	lsls	r3, r2, #5
	ldr	r2, [sp, #32]                   @ 4-byte Reload
	cmp	r2, #0
	bpl	.LBB7_20
.LBB7_19:                               @   Parent Loop BB7_4 Depth=1
                                        @     Parent Loop BB7_12 Depth=2
                                        @ =>    This Inner Loop Header: Depth=3
	adds	r2, r2, r3
	@APP
	@NO_APP
	cmp	r2, #0
	bmi	.LBB7_19
.LBB7_20:                               @   in Loop: Header=BB7_12 Depth=2
	cmp	r2, r3
	blo	.LBB7_10
.LBB7_21:                               @   Parent Loop BB7_4 Depth=1
                                        @     Parent Loop BB7_12 Depth=2
                                        @ =>    This Inner Loop Header: Depth=3
	subs	r2, r2, r3
	@APP
	@NO_APP
	cmp	r2, r3
	bge	.LBB7_21
	b	.LBB7_10
	.p2align	2
@ %bb.22:
.LCPI7_0:
	.long	WS_MX
.LCPI7_1:
	.long	65535                           @ 0xffff
.Lfunc_end7:
	.cantunwind
	.fnend
                                        @ -- End function
