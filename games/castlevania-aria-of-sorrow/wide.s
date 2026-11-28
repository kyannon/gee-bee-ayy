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
	str	r3, [sp, #40]                   @ 4-byte Spill
	movs	r4, r0
	movs	r0, #28
	muls	r0, r4, r0
	ldr	r3, .LCPI1_0
	ldr	r6, [r0, r3]
	adds	r5, r0, r3
	movs	r0, #2
	mvns	r0, r0
	subs	r3, r4, #4
	cmp	r3, r0
	blo	.LBB1_16
@ %bb.1:
	lsls	r0, r4, #1
	ldr	r3, .LCPI1_1
	adds	r0, r3, r0
	subs	r0, #8
	ldrh	r0, [r0]
	ldr	r3, .LCPI1_2
	str	r6, [sp, #36]                   @ 4-byte Spill
	ldrh	r6, [r3]
	movs	r3, #7
	ands	r3, r6
	ldr	r6, [sp, #36]                   @ 4-byte Reload
	cmp	r3, #1
	bhi	.LBB1_16
@ %bb.2:
	cmp	r4, #2
	blo	.LBB1_4
@ %bb.3:
	cmp	r3, #1
	beq	.LBB1_16
.LBB1_4:
	ldr	r3, .LCPI1_3
	ands	r0, r3
	lsls	r3, r4, #8
	ldr	r6, .LCPI1_4
	orrs	r6, r3
	cmp	r6, r0
	ldr	r6, [sp, #36]                   @ 4-byte Reload
	bne	.LBB1_16
@ %bb.5:
	ldr	r0, .LCPI1_5
	ldrb	r0, [r4, r0]
	cmp	r0, #0
	beq	.LBB1_16
@ %bb.6:
	ldr	r0, .LCPI1_6
	lsls	r3, r0, #16
	movs	r0, #0
	str	r0, [sp, #16]                   @ 4-byte Spill
	cmp	r4, #1
	str	r3, [sp, #24]                   @ 4-byte Spill
	beq	.LBB1_8
@ %bb.7:
	ldr	r0, [sp, #16]                   @ 4-byte Reload
	str	r0, [sp, #24]                   @ 4-byte Spill
.LBB1_8:
	ldrb	r0, [r6]
	str	r0, [sp, #28]                   @ 4-byte Spill
	lsls	r0, r0, #8
	subs	r0, #240
	str	r0, [sp, #8]                    @ 4-byte Spill
	lsls	r0, r0, #16
	cmp	r4, #1
	bne	.LBB1_10
@ %bb.9:
	subs	r0, r0, r3
.LBB1_10:
	str	r0, [sp, #20]                   @ 4-byte Spill
	movs	r0, #1
	str	r0, [sp, #32]                   @ 4-byte Spill
	ldr	r0, [sp, #24]                   @ 4-byte Reload
	ldr	r3, [sp, #20]                   @ 4-byte Reload
	cmp	r3, r0
	ldr	r3, [sp, #32]                   @ 4-byte Reload
	blt	.LBB1_12
@ %bb.11:
	ldr	r3, [sp, #16]                   @ 4-byte Reload
.LBB1_12:
	str	r3, [sp, #12]                   @ 4-byte Spill
	ldr	r3, [sp, #28]                   @ 4-byte Reload
	cmp	r3, #2
	ldr	r3, [sp, #32]                   @ 4-byte Reload
	blo	.LBB1_14
@ %bb.13:
	ldr	r3, [sp, #16]                   @ 4-byte Reload
.LBB1_14:
	ldr	r0, [sp, #12]                   @ 4-byte Reload
	orrs	r3, r0
	ldr	r0, [sp, #28]                   @ 4-byte Reload
	cmp	r0, #2
	blo	.LBB1_41
@ %bb.15:
	ldr	r0, [sp, #8]                    @ 4-byte Reload
	lsls	r0, r0, #15
	b	.LBB1_42
.LBB1_16:
	ldrb	r0, [r6]
	cmp	r0, #2
	blo	.LBB1_20
@ %bb.17:
	cmp	r1, #1
	blt	.LBB1_32
@ %bb.18:
	movs	r0, r4
	movs	r3, r1
	movs	r1, r5
	str	r5, [sp, #36]                   @ 4-byte Spill
	movs	r5, r4
	movs	r4, r6
	movs	r6, r2
	movs	r2, r3
	bl	ScrollRight
.LBB1_19:
	movs	r2, r6
	movs	r6, r4
	movs	r4, r5
	ldr	r5, [sp, #36]                   @ 4-byte Reload
	b	.LBB1_22
.LBB1_20:
	movs	r0, #0
	str	r0, [r5, #4]
.LBB1_21:
	str	r0, [r5, #12]
.LBB1_22:
	ldrb	r0, [r6, #1]
	cmp	r0, #2
	blo	.LBB1_26
@ %bb.23:
	cmp	r2, #1
	blt	.LBB1_34
@ %bb.24:
	ldr	r0, [sp, #40]                   @ 4-byte Reload
	cmp	r0, #0
	beq	.LBB1_36
@ %bb.25:
	movs	r0, r4
	movs	r1, r5
	bl	ScrollDown0
	b	.LBB1_31
.LBB1_26:
	movs	r0, #0
	ldr	r1, [sp, #40]                   @ 4-byte Reload
	cmp	r1, #0
	beq	.LBB1_28
@ %bb.27:
	movs	r1, r0
	b	.LBB1_29
.LBB1_28:
	movs	r1, #3
	lsls	r1, r1, #20
.LBB1_29:
	str	r1, [r5, #8]
.LBB1_30:
	str	r0, [r5, #16]
.LBB1_31:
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
.LBB1_32:
	cmp	r1, #0
	bmi	.LBB1_37
@ %bb.33:
	movs	r0, #0
	b	.LBB1_21
.LBB1_34:
	cmp	r2, #0
	bmi	.LBB1_38
.LBB1_35:
	movs	r0, #0
	b	.LBB1_30
.LBB1_36:
	movs	r0, r4
	movs	r1, r5
	bl	ScrollDown
	b	.LBB1_31
.LBB1_37:
	movs	r0, r4
	movs	r3, r1
	movs	r1, r5
	str	r5, [sp, #36]                   @ 4-byte Spill
	movs	r5, r4
	movs	r4, r6
	movs	r6, r2
	movs	r2, r3
	bl	ScrollLeft
	b	.LBB1_19
.LBB1_38:
	ldr	r0, [sp, #40]                   @ 4-byte Reload
	cmp	r0, #0
	beq	.LBB1_40
@ %bb.39:
	movs	r0, r4
	movs	r1, r5
	bl	ScrollUp0
	b	.LBB1_31
.LBB1_40:
	movs	r0, r4
	movs	r1, r5
	bl	ScrollUp
	b	.LBB1_31
.LBB1_41:
	ldr	r0, [sp, #32]                   @ 4-byte Reload
	lsls	r0, r0, #19
.LBB1_42:
	cmp	r3, #0
	str	r0, [sp, #16]                   @ 4-byte Spill
	str	r0, [sp, #12]                   @ 4-byte Spill
	bne	.LBB1_44
@ %bb.43:
	ldr	r0, [sp, #24]                   @ 4-byte Reload
	str	r0, [sp, #12]                   @ 4-byte Spill
.LBB1_44:
	cmp	r3, #0
	ldr	r0, [sp, #20]                   @ 4-byte Reload
	bne	.LBB1_46
@ %bb.45:
	str	r0, [sp, #16]                   @ 4-byte Spill
.LBB1_46:
	ldr	r3, [r5, #4]
	ldrb	r0, [r6, #1]
	str	r0, [sp, #24]                   @ 4-byte Spill
	cmp	r1, #0
	str	r3, [sp, #20]                   @ 4-byte Spill
	beq	.LBB1_61
.LBB1_47:
	adds	r1, r3, r1
	ldr	r0, [sp, #12]                   @ 4-byte Reload
	cmp	r1, r0
	bgt	.LBB1_49
@ %bb.48:
	movs	r1, r0
.LBB1_49:
	ldr	r0, [sp, #16]                   @ 4-byte Reload
	cmp	r1, r0
	blt	.LBB1_51
@ %bb.50:
	movs	r1, r0
.LBB1_51:
	subs	r3, r1, r3
	movs	r0, #1
	lsls	r0, r0, #19
	cmp	r3, r0
	str	r3, [sp, #16]                   @ 4-byte Spill
	blt	.LBB1_53
@ %bb.52:
	movs	r3, r0
.LBB1_53:
	ldr	r0, .LCPI1_7
	cmp	r3, r0
	bgt	.LBB1_55
@ %bb.54:
	movs	r3, r0
.LBB1_55:
	ldr	r0, [sp, #28]                   @ 4-byte Reload
	cmp	r0, #2
	blo	.LBB1_57
@ %bb.56:
	movs	r0, r3
	b	.LBB1_58
.LBB1_57:
	movs	r0, #0
.LBB1_58:
	str	r0, [r5, #12]
	ldr	r0, [sp, #20]                   @ 4-byte Reload
	cmp	r1, r0
	beq	.LBB1_76
@ %bb.59:
	adds	r1, r5, #4
	str	r1, [sp, #28]                   @ 4-byte Spill
	adds	r1, r3, r0
	ldr	r3, [sp, #28]                   @ 4-byte Reload
	str	r1, [r3]
	asrs	r3, r1, #16
	asrs	r0, r0, #16
	str	r0, [sp, #28]                   @ 4-byte Spill
	ldr	r0, [sp, #16]                   @ 4-byte Reload
	ldr	r1, .LCPI1_6
	cmp	r0, #1
	blt	.LBB1_73
@ %bb.60:
	adds	r1, #248
	adds	r0, r3, r1
	asrs	r3, r0, #3
	ldr	r0, [sp, #28]                   @ 4-byte Reload
	adds	r0, r0, r1
	b	.LBB1_74
.LBB1_61:
	cmp	r4, #1
	bne	.LBB1_71
@ %bb.62:
	movs	r0, #1
	str	r0, [sp, #8]                    @ 4-byte Spill
	movs	r0, #0
	str	r0, [sp, #4]                    @ 4-byte Spill
	ldr	r0, [sp, #16]                   @ 4-byte Reload
	cmp	r3, r0
	ldr	r0, [sp, #8]                    @ 4-byte Reload
	bgt	.LBB1_64
@ %bb.63:
	ldr	r0, [sp, #4]                    @ 4-byte Reload
.LBB1_64:
	str	r0, [sp]                        @ 4-byte Spill
	ldr	r0, [sp, #12]                   @ 4-byte Reload
	cmp	r3, r0
	ldr	r3, [sp, #32]                   @ 4-byte Reload
	blt	.LBB1_66
@ %bb.65:
	ldr	r3, [sp]                        @ 4-byte Reload
.LBB1_66:
	ldr	r0, [sp, #28]                   @ 4-byte Reload
	cmp	r0, #2
	blo	.LBB1_68
@ %bb.67:
	ldr	r0, [sp, #4]                    @ 4-byte Reload
	str	r0, [sp, #8]                    @ 4-byte Spill
.LBB1_68:
	cmp	r3, #0
	ldr	r0, [sp, #32]                   @ 4-byte Reload
	bne	.LBB1_70
@ %bb.69:
	ldr	r0, [sp, #8]                    @ 4-byte Reload
.LBB1_70:
	cmp	r0, #0
	ldr	r3, [sp, #20]                   @ 4-byte Reload
	bne	.LBB1_47
	b	.LBB1_72
.LBB1_71:
	ldr	r0, [sp, #28]                   @ 4-byte Reload
	cmp	r0, #2
	blo	.LBB1_47
.LBB1_72:
	movs	r0, #0
	str	r0, [r5, #12]
	b	.LBB1_76
.LBB1_73:
	adds	r1, #8
	subs	r0, r3, r1
	asrs	r3, r0, #3
	ldr	r0, [sp, #28]                   @ 4-byte Reload
	subs	r0, r0, r1
.LBB1_74:
	asrs	r0, r0, #3
	cmp	r0, r3
	beq	.LBB1_76
@ %bb.75:
	movs	r0, r4
	movs	r1, r5
	movs	r6, r2
	movs	r2, r3
	bl	put_col
	movs	r2, r6
	ldr	r6, [sp, #36]                   @ 4-byte Reload
.LBB1_76:
	movs	r1, #0
	ldr	r0, [sp, #40]                   @ 4-byte Reload
	cmp	r0, #0
	str	r1, [sp, #20]                   @ 4-byte Spill
	bne	.LBB1_78
@ %bb.77:
	movs	r1, #48
.LBB1_78:
	ldr	r0, [sp, #24]                   @ 4-byte Reload
	lsls	r0, r0, #8
	str	r0, [sp, #40]                   @ 4-byte Spill
	lsls	r0, r1, #16
	ldr	r3, .LCPI1_8
	lsls	r3, r3, #16
	cmp	r4, #1
	str	r0, [sp, #28]                   @ 4-byte Spill
	str	r3, [sp, #24]                   @ 4-byte Spill
	bne	.LBB1_80
@ %bb.79:
	adds	r0, r0, r3
.LBB1_80:
	str	r0, [sp, #36]                   @ 4-byte Spill
	ldr	r3, [sp, #40]                   @ 4-byte Reload
	subs	r3, #160
	subs	r1, r3, r1
	lsls	r0, r1, #16
	cmp	r4, #1
	bne	.LBB1_82
@ %bb.81:
	ldr	r1, [sp, #24]                   @ 4-byte Reload
	subs	r0, r0, r1
.LBB1_82:
	ldr	r1, [sp, #36]                   @ 4-byte Reload
	str	r0, [sp, #24]                   @ 4-byte Spill
	cmp	r0, r1
	bge	.LBB1_84
@ %bb.83:
	movs	r1, #1
	str	r1, [sp, #20]                   @ 4-byte Spill
.LBB1_84:
	ldr	r0, [sp, #28]                   @ 4-byte Reload
	ldrb	r1, [r6, #1]
	str	r1, [sp, #40]                   @ 4-byte Spill
	cmp	r1, #2
	ldr	r6, [sp, #32]                   @ 4-byte Reload
	blo	.LBB1_86
@ %bb.85:
	ldr	r6, [sp, #20]                   @ 4-byte Reload
.LBB1_86:
	ldr	r1, [sp, #40]                   @ 4-byte Reload
	cmp	r1, #2
	blo	.LBB1_88
@ %bb.87:
	lsls	r0, r3, #15
.LBB1_88:
	cmp	r6, #0
	push	{r0}
	pop	{r3}
	bne	.LBB1_90
@ %bb.89:
	ldr	r3, [sp, #36]                   @ 4-byte Reload
.LBB1_90:
	cmp	r6, #0
	bne	.LBB1_92
@ %bb.91:
	ldr	r0, [sp, #24]                   @ 4-byte Reload
.LBB1_92:
	ldr	r6, [r5, #8]
	cmp	r2, #0
	beq	.LBB1_107
.LBB1_93:
	adds	r1, r6, r2
	cmp	r1, r3
	bgt	.LBB1_95
@ %bb.94:
	movs	r1, r3
.LBB1_95:
	cmp	r1, r0
	blt	.LBB1_97
@ %bb.96:
	movs	r1, r0
.LBB1_97:
	subs	r0, r1, r6
	movs	r2, #1
	lsls	r3, r2, #19
	cmp	r0, r3
	push	{r0}
	pop	{r2}
	blt	.LBB1_99
@ %bb.98:
	movs	r2, r3
.LBB1_99:
	ldr	r3, .LCPI1_7
	cmp	r2, r3
	bgt	.LBB1_101
@ %bb.100:
	movs	r2, r3
.LBB1_101:
	ldr	r3, [sp, #40]                   @ 4-byte Reload
	cmp	r3, #2
	blo	.LBB1_103
@ %bb.102:
	movs	r3, r2
	b	.LBB1_104
.LBB1_103:
	movs	r3, #0
.LBB1_104:
	str	r3, [r5, #16]
	cmp	r1, r6
	bne	.LBB1_105
	b	.LBB1_31
.LBB1_105:
	movs	r1, r5
	adds	r1, #8
	adds	r2, r2, r6
	str	r2, [r1]
	asrs	r2, r2, #16
	asrs	r1, r6, #16
	ldr	r3, .LCPI1_8
	cmp	r0, #1
	blt	.LBB1_118
@ %bb.106:
	adds	r3, #168
	adds	r0, r2, r3
	asrs	r2, r0, #3
	adds	r0, r1, r3
	b	.LBB1_119
.LBB1_107:
	cmp	r4, #1
	bne	.LBB1_117
@ %bb.108:
	str	r3, [sp, #20]                   @ 4-byte Spill
	movs	r1, #1
	movs	r3, #0
	str	r3, [sp, #24]                   @ 4-byte Spill
	str	r0, [sp, #28]                   @ 4-byte Spill
	cmp	r6, r0
	str	r1, [sp, #36]                   @ 4-byte Spill
	bgt	.LBB1_110
@ %bb.109:
	ldr	r1, [sp, #24]                   @ 4-byte Reload
.LBB1_110:
	ldr	r3, [sp, #20]                   @ 4-byte Reload
	cmp	r6, r3
	ldr	r0, [sp, #32]                   @ 4-byte Reload
	blt	.LBB1_112
@ %bb.111:
	movs	r0, r1
.LBB1_112:
	ldr	r1, [sp, #40]                   @ 4-byte Reload
	cmp	r1, #2
	blo	.LBB1_114
@ %bb.113:
	ldr	r1, [sp, #24]                   @ 4-byte Reload
	str	r1, [sp, #36]                   @ 4-byte Spill
.LBB1_114:
	cmp	r0, #0
	bne	.LBB1_116
@ %bb.115:
	ldr	r0, [sp, #36]                   @ 4-byte Reload
	str	r0, [sp, #32]                   @ 4-byte Spill
.LBB1_116:
	ldr	r0, [sp, #32]                   @ 4-byte Reload
	cmp	r0, #0
	ldr	r0, [sp, #28]                   @ 4-byte Reload
	bne	.LBB1_93
	b	.LBB1_35
.LBB1_117:
	ldr	r1, [sp, #40]                   @ 4-byte Reload
	cmp	r1, #2
	blo	.LBB1_93
	b	.LBB1_35
.LBB1_118:
	adds	r3, #8
	subs	r0, r2, r3
	asrs	r2, r0, #3
	subs	r0, r1, r3
.LBB1_119:
	asrs	r0, r0, #3
	cmp	r0, r2
	bne	.LBB1_120
	b	.LBB1_31
.LBB1_120:
	movs	r0, r4
	movs	r1, r5
	bl	put_row
	b	.LBB1_31
	.p2align	2
@ %bb.121:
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
	.long	33816064                        @ 0x203fe00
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
	.pad	#36
	sub	sp, #36
	movs	r2, #28
	muls	r2, r0, r2
	ldr	r3, .LCPI3_13
	ldr	r1, [r2, r3]
	str	r1, [sp, #24]                   @ 4-byte Spill
	adds	r1, r2, r3
	ldr	r6, [r1, #4]
	str	r1, [sp, #16]                   @ 4-byte Spill
	ldr	r1, [r1, #8]
	lsrs	r2, r1, #16
	str	r2, [sp, #32]                   @ 4-byte Spill
	lsrs	r2, r6, #16
	str	r2, [sp, #20]                   @ 4-byte Spill
	movs	r3, #2
	mvns	r3, r3
	subs	r4, r0, #4
	ldr	r5, .LCPI3_14
	cmp	r4, r3
	blo	.LBB3_7
@ %bb.1:
	lsls	r3, r0, #1
	adds	r3, r5, r3
	subs	r3, #8
	ldrh	r3, [r3]
	ldr	r4, .LCPI3_15
	movs	r5, r0
	ldrh	r2, [r4]
	movs	r4, #7
	ands	r4, r2
	ldr	r2, .LCPI3_16
	cmp	r4, #1
	bls	.LBB3_4
.LBB3_2:
	movs	r4, r2
	adds	r2, r2, r5
	subs	r2, r2, #4
	movs	r3, #0
	strb	r3, [r2]
	cmp	r5, #1
	push	{r5}
	pop	{r0}
	ldr	r5, .LCPI3_14
	bne	.LBB3_7
@ %bb.3:
	str	r3, [r4, #4]
	str	r3, [r4]
	b	.LBB3_7
.LBB3_4:
	cmp	r5, #2
	blo	.LBB3_12
@ %bb.5:
	cmp	r4, #1
	bne	.LBB3_12
@ %bb.6:
	adds	r2, r2, r5
	subs	r2, r2, #4
	movs	r3, #0
	strb	r3, [r2]
	movs	r0, r5
	ldr	r5, .LCPI3_14
.LBB3_7:
	lsls	r2, r0, #2
	ldr	r3, [sp, #20]                   @ 4-byte Reload
	strh	r3, [r5, r2]
	adds	r2, r5, r2
	ldr	r3, [sp, #32]                   @ 4-byte Reload
	strh	r3, [r2, #2]
	lsls	r2, r0, #11
	ldr	r3, .LCPI3_17
	adds	r2, r2, r3
	lsrs	r0, r1, #19
	str	r0, [sp, #32]                   @ 4-byte Spill
	lsrs	r0, r6, #19
	str	r0, [sp, #12]                   @ 4-byte Spill
	movs	r0, #0
	ldr	r3, .LCPI3_19
	str	r2, [sp, #20]                   @ 4-byte Spill
.LBB3_8:                                @ =>This Loop Header: Depth=1
                                        @     Child Loop BB3_9 Depth 2
	str	r0, [sp, #16]                   @ 4-byte Spill
	ldr	r0, [sp, #32]                   @ 4-byte Reload
	lsls	r0, r0, #27
	lsrs	r0, r0, #22
	str	r0, [sp, #28]                   @ 4-byte Spill
	movs	r4, #32
	ldr	r6, [sp, #12]                   @ 4-byte Reload
.LBB3_9:                                @   Parent Loop BB3_8 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	movs	r1, r6
	ands	r1, r3
	ldr	r2, [sp, #32]                   @ 4-byte Reload
	ands	r2, r3
	ldr	r0, [sp, #24]                   @ 4-byte Reload
	movs	r5, r3
	bl	TileAt
	movs	r3, r5
	ldr	r2, [sp, #20]                   @ 4-byte Reload
	movs	r1, #31
	ands	r1, r6
	ldr	r5, [sp, #28]                   @ 4-byte Reload
	orrs	r1, r5
	lsls	r1, r1, #1
	strh	r0, [r2, r1]
	subs	r4, r4, #1
	adds	r6, r6, #1
	cmp	r4, #0
	bne	.LBB3_9
@ %bb.10:                               @   in Loop: Header=BB3_8 Depth=1
	ldr	r0, [sp, #32]                   @ 4-byte Reload
	adds	r0, r0, #1
	str	r0, [sp, #32]                   @ 4-byte Spill
	ldr	r0, [sp, #16]                   @ 4-byte Reload
	adds	r0, r0, #1
	cmp	r0, #32
	bne	.LBB3_8
.LBB3_11:
	add	sp, #36
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.LBB3_12:
	ldr	r2, .LCPI3_4
	ands	r3, r2
	lsls	r2, r5, #8
	ldr	r4, .LCPI3_5
	orrs	r4, r2
	ldr	r2, .LCPI3_3
	cmp	r4, r3
	bne	.LBB3_2
@ %bb.13:
	ldr	r3, [sp, #16]                   @ 4-byte Reload
	movs	r6, r3
	adds	r6, #8
	adds	r0, r3, #4
	str	r0, [sp, #4]                    @ 4-byte Spill
	adds	r0, r2, r5
	subs	r0, r0, #4
	movs	r1, #1
	str	r1, [sp, #28]                   @ 4-byte Spill
	strb	r1, [r0]
	cmp	r5, #1
	str	r5, [sp, #12]                   @ 4-byte Spill
	str	r6, [sp, #8]                    @ 4-byte Spill
	bne	.LBB3_16
@ %bb.14:
	movs	r0, #0
	str	r0, [r2, #4]
	str	r0, [r2]
	ldr	r1, [sp, #24]                   @ 4-byte Reload
	ldrb	r1, [r1]
	cmp	r1, #2
	bhs	.LBB3_18
@ %bb.15:
	movs	r1, #8
	b	.LBB3_20
.LBB3_16:
	ldr	r0, [sp, #24]                   @ 4-byte Reload
	ldrb	r0, [r0]
	cmp	r0, #2
	bhs	.LBB3_42
@ %bb.17:
	movs	r4, #8
	b	.LBB3_46
.LBB3_18:
	lsls	r4, r1, #8
	subs	r4, #240
	ldr	r3, .LCPI3_6
	subs	r1, r4, r3
	cmp	r1, r3
	bge	.LBB3_21
@ %bb.19:
	asrs	r1, r4, #1
.LBB3_20:
	movs	r3, r1
.LBB3_21:
	ldr	r2, [sp, #20]                   @ 4-byte Reload
	cmp	r2, r3
	push	{r2}
	pop	{r4}
	bgt	.LBB3_23
@ %bb.22:
	movs	r4, r3
.LBB3_23:
	cmp	r4, r1
	ldr	r2, [sp, #24]                   @ 4-byte Reload
	blt	.LBB3_25
@ %bb.24:
	movs	r4, r1
.LBB3_25:
	str	r4, [sp, #16]                   @ 4-byte Spill
	lsls	r1, r4, #16
	ldr	r3, [sp, #4]                    @ 4-byte Reload
	str	r1, [r3]
	ldrb	r4, [r2, #1]
	movs	r1, #1
	cmp	r4, #2
	push	{r1}
	pop	{r5}
	blo	.LBB3_27
@ %bb.26:
	movs	r5, r0
.LBB3_27:
	ldr	r3, .LCPI3_7
	cmp	r3, #0
	bgt	.LBB3_29
@ %bb.28:
	ldr	r5, [sp, #28]                   @ 4-byte Reload
.LBB3_29:
	lsls	r2, r4, #8
	subs	r4, r2, r3
	subs	r4, #208
	adds	r3, #48
	cmp	r4, r3
	push	{r1}
	pop	{r6}
	blt	.LBB3_31
@ %bb.30:
	movs	r6, r0
.LBB3_31:
	cmp	r5, #0
	ldr	r0, [sp, #28]                   @ 4-byte Reload
	bne	.LBB3_33
@ %bb.32:
	movs	r0, r6
.LBB3_33:
	ldr	r5, [sp, #32]                   @ 4-byte Reload
	cmp	r5, r3
	bgt	.LBB3_35
@ %bb.34:
	movs	r5, r3
.LBB3_35:
	cmp	r5, r4
	ldr	r3, [sp, #8]                    @ 4-byte Reload
	blt	.LBB3_37
@ %bb.36:
	movs	r5, r4
.LBB3_37:
	cmp	r0, #0
	ldr	r0, [sp, #32]                   @ 4-byte Reload
	bne	.LBB3_39
@ %bb.38:
	movs	r0, r5
.LBB3_39:
	lsls	r2, r0, #16
	str	r2, [r3]
	ldr	r2, [sp, #20]                   @ 4-byte Reload
	ldr	r4, [sp, #16]                   @ 4-byte Reload
	subs	r2, r4, r2
	ldr	r3, .LCPI3_3
	str	r2, [r3]
	ldr	r2, [sp, #32]                   @ 4-byte Reload
	subs	r2, r0, r2
	str	r2, [r3, #4]
	ldr	r2, .LCPI3_1
	strh	r4, [r2, #4]
	strh	r0, [r2, #6]
	lsls	r1, r1, #9
	ldr	r2, .LCPI3_8
.LBB3_40:                               @ =>This Inner Loop Header: Depth=1
	movs	r3, #0
	stm	r2!, {r3}
	subs	r1, r1, #1
	bne	.LBB3_40
@ %bb.41:
	ldr	r3, [sp, #12]                   @ 4-byte Reload
	b	.LBB3_56
.LBB3_42:
	ldrh	r4, [r3, #20]
	ldrb	r1, [r3, #24]
	ldr	r0, [r2]
	cmp	r1, #35
	bls	.LBB3_43
	b	.LBB3_79
.LBB3_43:
	movs	r3, #0
	lsls	r1, r1, #1
	.p2align	2
	add	r1, pc
	ldrh	r1, [r1, #4]
	lsls	r1, r1, #1
.LCPI3_11:
	add	pc, r1
@ %bb.44:
	.p2align	2
.LJTI3_0:
	.short	(.LBB3_45-(.LCPI3_11+4))/2
	.short	(.LBB3_79-(.LCPI3_11+4))/2
	.short	(.LBB3_89-(.LCPI3_11+4))/2
	.short	(.LBB3_79-(.LCPI3_11+4))/2
	.short	(.LBB3_89-(.LCPI3_11+4))/2
	.short	(.LBB3_88-(.LCPI3_11+4))/2
	.short	(.LBB3_79-(.LCPI3_11+4))/2
	.short	(.LBB3_88-(.LCPI3_11+4))/2
	.short	(.LBB3_45-(.LCPI3_11+4))/2
	.short	(.LBB3_45-(.LCPI3_11+4))/2
	.short	(.LBB3_45-(.LCPI3_11+4))/2
	.short	(.LBB3_77-(.LCPI3_11+4))/2
	.short	(.LBB3_79-(.LCPI3_11+4))/2
	.short	(.LBB3_77-(.LCPI3_11+4))/2
	.short	(.LBB3_45-(.LCPI3_11+4))/2
	.short	(.LBB3_77-(.LCPI3_11+4))/2
	.short	(.LBB3_77-(.LCPI3_11+4))/2
	.short	(.LBB3_45-(.LCPI3_11+4))/2
	.short	(.LBB3_45-(.LCPI3_11+4))/2
	.short	(.LBB3_79-(.LCPI3_11+4))/2
	.short	(.LBB3_45-(.LCPI3_11+4))/2
	.short	(.LBB3_45-(.LCPI3_11+4))/2
	.short	(.LBB3_45-(.LCPI3_11+4))/2
	.short	(.LBB3_77-(.LCPI3_11+4))/2
	.short	(.LBB3_79-(.LCPI3_11+4))/2
	.short	(.LBB3_79-(.LCPI3_11+4))/2
	.short	(.LBB3_79-(.LCPI3_11+4))/2
	.short	(.LBB3_45-(.LCPI3_11+4))/2
	.short	(.LBB3_45-(.LCPI3_11+4))/2
	.short	(.LBB3_45-(.LCPI3_11+4))/2
	.short	(.LBB3_45-(.LCPI3_11+4))/2
	.short	(.LBB3_77-(.LCPI3_11+4))/2
	.short	(.LBB3_45-(.LCPI3_11+4))/2
	.short	(.LBB3_45-(.LCPI3_11+4))/2
	.short	(.LBB3_79-(.LCPI3_11+4))/2
	.short	(.LBB3_45-(.LCPI3_11+4))/2
	.p2align	1
.LBB3_45:
	ldr	r0, [sp, #20]                   @ 4-byte Reload
	adds	r4, r3, r0
	ldr	r3, [sp, #16]                   @ 4-byte Reload
.LBB3_46:
	ldrh	r2, [r3, #22]
	ldrb	r1, [r3, #24]
	ldr	r0, .LCPI3_3
	ldr	r3, [r0, #4]
	cmp	r1, #35
	bls	.LBB3_47
	b	.LBB3_87
.LBB3_47:
	movs	r0, #0
	lsls	r1, r1, #2
	movs	r5, r4
	adr	r4, .LJTI3_1
	ldr	r1, [r4, r1]
	movs	r4, r5
	mov	pc, r1
@ %bb.48:
	.p2align	2
.LJTI3_1:
	.long	.LBB3_55+1
	.long	.LBB3_87+1
	.long	.LBB3_87+1
	.long	.LBB3_84+1
	.long	.LBB3_84+1
	.long	.LBB3_87+1
	.long	.LBB3_80+1
	.long	.LBB3_80+1
	.long	.LBB3_55+1
	.long	.LBB3_55+1
	.long	.LBB3_55+1
	.long	.LBB3_87+1
	.long	.LBB3_81+1
	.long	.LBB3_81+1
	.long	.LBB3_55+1
	.long	.LBB3_87+1
	.long	.LBB3_87+1
	.long	.LBB3_55+1
	.long	.LBB3_55+1
	.long	.LBB3_87+1
	.long	.LBB3_55+1
	.long	.LBB3_55+1
	.long	.LBB3_55+1
	.long	.LBB3_87+1
	.long	.LBB3_87+1
	.long	.LBB3_87+1
	.long	.LBB3_87+1
	.long	.LBB3_55+1
	.long	.LBB3_55+1
	.long	.LBB3_55+1
	.long	.LBB3_55+1
	.long	.LBB3_87+1
	.long	.LBB3_55+1
	.long	.LBB3_55+1
	.long	.LBB3_87+1
	.long	.LBB3_55+1
	.p2align	2
@ %bb.49:
.LCPI3_13:
	.long	33595512                        @ 0x200a078
	.p2align	2
@ %bb.50:
.LCPI3_14:
	.long	50343016                        @ 0x3002c68
	.p2align	2
@ %bb.51:
.LCPI3_15:
	.long	50343088                        @ 0x3002cb0
	.p2align	2
@ %bb.52:
.LCPI3_16:
	.long	33816068                        @ 0x203fe04
	.p2align	2
@ %bb.53:
.LCPI3_17:
	.long	100720640                       @ 0x600e000
	.p2align	2
@ %bb.54:
.LCPI3_19:
	.long	65535                           @ 0xffff
	.p2align	1
.LBB3_55:
	ldr	r3, [sp, #12]                   @ 4-byte Reload
	lsls	r1, r3, #2
	ldr	r6, .LCPI3_1
	strh	r4, [r6, r1]
	lsls	r2, r4, #16
	ldr	r5, [sp, #4]                    @ 4-byte Reload
	str	r2, [r5]
	ldr	r2, [sp, #32]                   @ 4-byte Reload
	adds	r0, r0, r2
	lsls	r2, r0, #16
	ldr	r5, [sp, #8]                    @ 4-byte Reload
	str	r2, [r5]
	adds	r1, r6, r1
	strh	r0, [r1, #2]
.LBB3_56:
	movs	r1, #3
	lsls	r1, r1, #25
	lsls	r2, r3, #12
	orrs	r2, r1
	str	r2, [sp, #20]                   @ 4-byte Spill
	movs	r1, #31
	lsls	r1, r1, #6
	str	r1, [sp, #32]                   @ 4-byte Spill
	asrs	r0, r0, #3
	asrs	r1, r4, #3
	movs	r2, r1
	adds	r2, #47
	str	r2, [sp, #16]                   @ 4-byte Spill
	subs	r2, r0, #4
	adds	r0, #27
	str	r0, [sp, #4]                    @ 4-byte Spill
	subs	r1, #16
	str	r1, [sp]                        @ 4-byte Spill
	movs	r0, r2
	ldr	r4, [sp, #24]                   @ 4-byte Reload
	b	.LBB3_58
.LBB3_57:                               @   in Loop: Header=BB3_58 Depth=1
	ldr	r2, [sp, #8]                    @ 4-byte Reload
	adds	r0, r2, #1
	ldr	r1, [sp, #4]                    @ 4-byte Reload
	cmp	r2, r1
	bne	.LBB3_58
	b	.LBB3_11
.LBB3_58:                               @ =>This Loop Header: Depth=1
                                        @     Child Loop BB3_61 Depth 2
                                        @       Child Loop BB3_66 Depth 3
                                        @       Child Loop BB3_68 Depth 3
                                        @       Child Loop BB3_70 Depth 3
                                        @       Child Loop BB3_72 Depth 3
	str	r0, [sp, #8]                    @ 4-byte Spill
	lsls	r6, r0, #6
	ldr	r0, [sp, #32]                   @ 4-byte Reload
	ands	r6, r0
	ldr	r0, [sp]                        @ 4-byte Reload
	b	.LBB3_61
.LBB3_59:                               @   in Loop: Header=BB3_61 Depth=2
	ldr	r0, .LCPI3_9
	ands	r1, r0
	ands	r2, r0
	movs	r0, r4
	bl	TileAt
.LBB3_60:                               @   in Loop: Header=BB3_61 Depth=2
	ldr	r1, [sp, #32]                   @ 4-byte Reload
	adds	r1, #64
	lsls	r2, r5, #6
	ands	r2, r1
	ldr	r1, [sp, #20]                   @ 4-byte Reload
	orrs	r2, r1
	lsls	r1, r5, #27
	lsrs	r1, r1, #26
	orrs	r1, r2
	orrs	r1, r6
	strh	r0, [r1]
	adds	r0, r5, #1
	ldr	r1, [sp, #16]                   @ 4-byte Reload
	cmp	r5, r1
	beq	.LBB3_57
.LBB3_61:                               @   Parent Loop BB3_58 Depth=1
                                        @ =>  This Loop Header: Depth=2
                                        @       Child Loop BB3_66 Depth 3
                                        @       Child Loop BB3_68 Depth 3
                                        @       Child Loop BB3_70 Depth 3
                                        @       Child Loop BB3_72 Depth 3
	movs	r5, r0
	ldrb	r1, [r4, #1]
	rsbs	r0, r1, #0
	adcs	r0, r1
	ldrb	r2, [r4]
	cmp	r2, #0
	ldr	r3, [sp, #28]                   @ 4-byte Reload
	beq	.LBB3_63
@ %bb.62:                               @   in Loop: Header=BB3_61 Depth=2
	movs	r3, r0
.LBB3_63:                               @   in Loop: Header=BB3_61 Depth=2
	movs	r0, #0
	cmp	r3, #0
	bne	.LBB3_60
@ %bb.64:                               @   in Loop: Header=BB3_61 Depth=2
	lsls	r3, r1, #5
	lsls	r2, r2, #5
	ldr	r1, [sp, #12]                   @ 4-byte Reload
	cmp	r1, #2
	blt	.LBB3_73
@ %bb.65:                               @   in Loop: Header=BB3_61 Depth=2
	cmp	r5, #0
	push	{r5}
	pop	{r1}
	bpl	.LBB3_67
.LBB3_66:                               @   Parent Loop BB3_58 Depth=1
                                        @     Parent Loop BB3_61 Depth=2
                                        @ =>    This Inner Loop Header: Depth=3
	adds	r1, r1, r2
	@APP
	@NO_APP
	cmp	r1, #0
	bmi	.LBB3_66
.LBB3_67:                               @   in Loop: Header=BB3_61 Depth=2
	cmp	r1, r2
	blo	.LBB3_69
.LBB3_68:                               @   Parent Loop BB3_58 Depth=1
                                        @     Parent Loop BB3_61 Depth=2
                                        @ =>    This Inner Loop Header: Depth=3
	subs	r1, r1, r2
	@APP
	@NO_APP
	cmp	r1, r2
	bge	.LBB3_68
.LBB3_69:                               @   in Loop: Header=BB3_61 Depth=2
	ldr	r2, [sp, #8]                    @ 4-byte Reload
	cmp	r2, #0
	bpl	.LBB3_71
.LBB3_70:                               @   Parent Loop BB3_58 Depth=1
                                        @     Parent Loop BB3_61 Depth=2
                                        @ =>    This Inner Loop Header: Depth=3
	adds	r2, r2, r3
	@APP
	@NO_APP
	cmp	r2, #0
	bmi	.LBB3_70
.LBB3_71:                               @   in Loop: Header=BB3_61 Depth=2
	cmp	r2, r3
	blo	.LBB3_59
.LBB3_72:                               @   Parent Loop BB3_58 Depth=1
                                        @     Parent Loop BB3_61 Depth=2
                                        @ =>    This Inner Loop Header: Depth=3
	subs	r2, r2, r3
	@APP
	@NO_APP
	cmp	r2, r3
	bge	.LBB3_72
	b	.LBB3_59
.LBB3_73:                               @   in Loop: Header=BB3_61 Depth=2
	cmp	r5, #0
	bmi	.LBB3_60
@ %bb.74:                               @   in Loop: Header=BB3_61 Depth=2
	ldr	r1, [sp, #8]                    @ 4-byte Reload
	cmp	r1, #0
	bmi	.LBB3_60
@ %bb.75:                               @   in Loop: Header=BB3_61 Depth=2
	cmp	r2, r5
	bls	.LBB3_60
@ %bb.76:                               @   in Loop: Header=BB3_61 Depth=2
	cmp	r3, r1
	push	{r1}
	pop	{r2}
	push	{r5}
	pop	{r1}
	bgt	.LBB3_59
	b	.LBB3_60
.LBB3_77:
	ldr	r1, .LCPI3_0
	ldrh	r1, [r1, #48]
	cmp	r1, #241
	bhs	.LBB3_78
	b	.LBB3_45
.LBB3_78:
	subs	r4, #240
	muls	r0, r4, r0
	subs	r1, #240
	@APP
	svc	#6
	@NO_APP
.LBB3_79:
	movs	r3, r0
	b	.LBB3_45
.LBB3_80:
	lsls	r0, r3, #1
	b	.LBB3_55
.LBB3_81:
	ldr	r1, [sp, #24]                   @ 4-byte Reload
	ldrb	r1, [r1, #1]
	cmp	r1, #2
	bhs	.LBB3_82
	b	.LBB3_55
.LBB3_82:
	ldr	r1, .LCPI3_0
	ldrh	r1, [r1, #50]
	cmp	r1, #209
	bhs	.LBB3_83
	b	.LBB3_55
.LBB3_83:
	subs	r2, #208
	muls	r3, r2, r3
	subs	r1, #208
	movs	r0, r3
	@APP
	svc	#6
	@NO_APP
	b	.LBB3_55
.LBB3_84:
	ldr	r0, [sp, #24]                   @ 4-byte Reload
	ldrb	r0, [r0, #1]
	cmp	r0, #1
	bhi	.LBB3_86
@ %bb.85:
	movs	r0, #0
	b	.LBB3_55
.LBB3_86:
	lsrs	r0, r3, #31
	adds	r0, r3, r0
	asrs	r0, r0, #1
	b	.LBB3_55
.LBB3_87:
	movs	r0, r3
	b	.LBB3_55
.LBB3_88:
	lsls	r3, r0, #1
	b	.LBB3_45
.LBB3_89:
	lsrs	r1, r0, #31
	adds	r0, r0, r1
	asrs	r3, r0, #1
	b	.LBB3_45
@ %bb.90:
	.p2align	2
@ %bb.91:
.LCPI3_0:
	.long	33595512                        @ 0x200a078
.LCPI3_1:
	.long	50343016                        @ 0x3002c68
.LCPI3_3:
	.long	33816068                        @ 0x203fe04
.LCPI3_4:
	.long	57100                           @ 0xdf0c
.LCPI3_5:
	.long	7176                            @ 0x1c08
.LCPI3_6:
	.long	WS_MX
.LCPI3_7:
	.long	WS_MY
.LCPI3_8:
	.long	100722688                       @ 0x600e800
.LCPI3_9:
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
	ldr	r0, .LCPI4_0
	ldrh	r5, [r0]
	ldr	r4, .LCPI4_2
	ldrh	r1, [r4]
	lsls	r1, r1, #29
	lsrs	r1, r1, #30
	ldr	r3, .LCPI4_3
	ldr	r2, .LCPI4_5
	bne	.LBB4_4
@ %bb.1:
	ldr	r6, .LCPI4_1
	ands	r5, r6
	ldr	r6, .LCPI4_7
	ands	r6, r5
	cmp	r6, r3
	bne	.LBB4_4
@ %bb.2:
	ldrb	r5, [r2]
	cmp	r5, #0
	beq	.LBB4_4
@ %bb.3:
	ldrh	r5, [r0]
	ldr	r6, .LCPI4_8
	ands	r6, r5
	movs	r5, #33
	lsls	r5, r5, #9
	adds	r5, r6, r5
	ldr	r1, .LCPI4_6
	strh	r5, [r1, #2]
.LBB4_4:
	ldr	r5, .LCPI4_4
	ldrh	r6, [r0, #2]
	ldrh	r1, [r4]
	lsls	r1, r1, #29
	bne	.LBB4_8
@ %bb.5:
	ands	r6, r5
	ldr	r1, .LCPI4_9
	cmp	r6, r1
	bne	.LBB4_8
@ %bb.6:
	ldrb	r1, [r2, #1]
	cmp	r1, #0
	beq	.LBB4_8
@ %bb.7:
	ldrh	r1, [r0, #2]
	ldr	r6, .LCPI4_8
	ands	r6, r1
	movs	r1, #17
	lsls	r1, r1, #10
	adds	r1, r6, r1
	ldr	r6, .LCPI4_6
	strh	r1, [r6, #4]
.LBB4_8:
	ldrh	r6, [r0, #4]
	ldrh	r1, [r4]
	lsls	r1, r1, #29
	bne	.LBB4_12
@ %bb.9:
	ands	r6, r5
	ldr	r1, .LCPI4_10
	cmp	r6, r1
	bne	.LBB4_12
@ %bb.10:
	ldrb	r1, [r2, #2]
	cmp	r1, #0
	beq	.LBB4_12
@ %bb.11:
	ldrh	r1, [r0, #4]
	ldr	r6, .LCPI4_8
	ands	r6, r1
	movs	r1, #35
	lsls	r1, r1, #9
	adds	r1, r6, r1
	ldr	r6, .LCPI4_6
	strh	r1, [r6, #6]
.LBB4_12:
	ldrh	r6, [r0]
	ldrh	r1, [r4]
	lsls	r1, r1, #29
	lsrs	r1, r1, #30
	bne	.LBB4_19
@ %bb.13:
	ands	r6, r5
	cmp	r6, r3
	bne	.LBB4_19
@ %bb.14:
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB4_19
@ %bb.15:
	subs	r5, #12
	subs	r2, r0, #2
	ldrh	r1, [r2]
	ands	r1, r5
	ldr	r3, .LCPI4_7
	ands	r3, r1
	movs	r1, #7
	lsls	r1, r1, #10
	cmp	r3, r1
	bne	.LBB4_19
@ %bb.16:
	movs	r1, #1
	lsls	r1, r1, #14
	ldrh	r2, [r2]
	orrs	r2, r1
	ldr	r1, .LCPI4_6
	strh	r2, [r1]
	ldrh	r0, [r0, #6]
	lsls	r0, r0, #23
	bne	.LBB4_19
@ %bb.17:
	movs	r0, #32
	ldr	r1, .LCPI4_11
	movs	r2, #0
.LBB4_18:                               @ =>This Inner Loop Header: Depth=1
	strh	r2, [r1, #2]
	strh	r2, [r1]
	adds	r1, #64
	subs	r0, r0, #1
	bne	.LBB4_18
.LBB4_19:
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.p2align	2
@ %bb.20:
.LCPI4_0:
	.long	50343010                        @ 0x3002c62
.LCPI4_1:
	.long	4294958860                      @ 0xffffdf0c
.LCPI4_2:
	.long	50343088                        @ 0x3002cb0
.LCPI4_3:
	.long	7432                            @ 0x1d08
.LCPI4_4:
	.long	57100                           @ 0xdf0c
.LCPI4_5:
	.long	33816065                        @ 0x203fe01
.LCPI4_6:
	.long	67108872                        @ 0x4000008
.LCPI4_7:
	.long	65535                           @ 0xffff
.LCPI4_8:
	.long	8447                            @ 0x20ff
.LCPI4_9:
	.long	7688                            @ 0x1e08
.LCPI4_10:
	.long	7944                            @ 0x1f08
.LCPI4_11:
	.long	100720700                       @ 0x600e03c
.Lfunc_end4:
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
	.pad	#92
	sub	sp, #92
	str	r2, [sp, #12]                   @ 4-byte Spill
	str	r0, [sp, #8]                    @ 4-byte Spill
	movs	r0, #10
	str	r1, [sp, #20]                   @ 4-byte Spill
	ldrsh	r0, [r1, r0]
	ldr	r1, .LCPI5_0
	adds	r2, r1, r0
	adds	r2, #168
	asrs	r2, r2, #3
	subs	r0, r0, r1
	subs	r0, #8
	asrs	r6, r0, #3
	str	r2, [sp, #16]                   @ 4-byte Spill
	cmp	r6, r2
	ble	.LBB5_2
@ %bb.1:
	movs	r0, #0
	b	.LBB5_22
.LBB5_2:
	movs	r4, #0
	str	r6, [sp, #4]                    @ 4-byte Spill
	str	r4, [sp, #24]                   @ 4-byte Spill
.LBB5_3:                                @ =>This Loop Header: Depth=1
                                        @     Child Loop BB5_7 Depth 2
                                        @     Child Loop BB5_9 Depth 2
                                        @     Child Loop BB5_11 Depth 2
                                        @     Child Loop BB5_13 Depth 2
	ldr	r0, [sp, #20]                   @ 4-byte Reload
	ldr	r0, [r0]
	ldrb	r1, [r0]
	cmp	r1, #0
	ldr	r3, [sp, #24]                   @ 4-byte Reload
	beq	.LBB5_19
@ %bb.4:                                @   in Loop: Header=BB5_3 Depth=1
	ldrb	r2, [r0, #1]
	cmp	r2, #0
	ldr	r3, [sp, #24]                   @ 4-byte Reload
	beq	.LBB5_19
@ %bb.5:                                @   in Loop: Header=BB5_3 Depth=1
	lsls	r5, r2, #5
	lsls	r2, r1, #5
	ldr	r1, [sp, #8]                    @ 4-byte Reload
	cmp	r1, #2
	blt	.LBB5_14
@ %bb.6:                                @   in Loop: Header=BB5_3 Depth=1
	ldr	r1, [sp, #12]                   @ 4-byte Reload
	cmp	r1, #0
	bpl	.LBB5_8
.LBB5_7:                                @   Parent Loop BB5_3 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	adds	r1, r1, r2
	@APP
	@NO_APP
	cmp	r1, #0
	bmi	.LBB5_7
.LBB5_8:                                @   in Loop: Header=BB5_3 Depth=1
	cmp	r1, r2
	blo	.LBB5_10
.LBB5_9:                                @   Parent Loop BB5_3 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	subs	r1, r1, r2
	@APP
	@NO_APP
	cmp	r1, r2
	bge	.LBB5_9
.LBB5_10:                               @   in Loop: Header=BB5_3 Depth=1
	cmp	r6, #0
	push	{r6}
	pop	{r2}
	bpl	.LBB5_12
.LBB5_11:                               @   Parent Loop BB5_3 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	adds	r2, r2, r5
	@APP
	@NO_APP
	cmp	r2, #0
	bmi	.LBB5_11
.LBB5_12:                               @   in Loop: Header=BB5_3 Depth=1
	cmp	r2, r5
	blo	.LBB5_18
.LBB5_13:                               @   Parent Loop BB5_3 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	subs	r2, r2, r5
	@APP
	@NO_APP
	cmp	r2, r5
	bge	.LBB5_13
	b	.LBB5_18
.LBB5_14:                               @   in Loop: Header=BB5_3 Depth=1
	ldr	r1, [sp, #12]                   @ 4-byte Reload
	cmp	r1, #0
	ldr	r3, [sp, #24]                   @ 4-byte Reload
	bmi	.LBB5_19
@ %bb.15:                               @   in Loop: Header=BB5_3 Depth=1
	cmp	r6, #0
	ldr	r3, [sp, #24]                   @ 4-byte Reload
	bmi	.LBB5_19
@ %bb.16:                               @   in Loop: Header=BB5_3 Depth=1
	ldr	r1, [sp, #12]                   @ 4-byte Reload
	cmp	r2, r1
	ldr	r3, [sp, #24]                   @ 4-byte Reload
	bls	.LBB5_19
@ %bb.17:                               @   in Loop: Header=BB5_3 Depth=1
	cmp	r5, r6
	push	{r6}
	pop	{r2}
	ldr	r1, [sp, #12]                   @ 4-byte Reload
	ldr	r3, [sp, #24]                   @ 4-byte Reload
	ble	.LBB5_19
.LBB5_18:                               @   in Loop: Header=BB5_3 Depth=1
	ldr	r3, .LCPI5_1
	ands	r1, r3
	ands	r2, r3
	bl	TileAt
	movs	r3, r0
.LBB5_19:                               @   in Loop: Header=BB5_3 Depth=1
	lsls	r0, r4, #1
	add	r1, sp, #28
	strh	r3, [r1, r0]
	adds	r0, r4, #1
	ldr	r1, [sp, #16]                   @ 4-byte Reload
	cmp	r6, r1
	bge	.LBB5_21
@ %bb.20:                               @   in Loop: Header=BB5_3 Depth=1
	adds	r6, r6, #1
	cmp	r4, #31
	push	{r0}
	pop	{r4}
	blo	.LBB5_3
.LBB5_21:
	ldr	r6, [sp, #4]                    @ 4-byte Reload
.LBB5_22:
	movs	r1, #255
	ands	r1, r0
	ldr	r3, [sp, #12]                   @ 4-byte Reload
	lsls	r0, r3, #6
	movs	r2, #31
	lsls	r2, r2, #6
	adds	r2, #64
	ands	r2, r0
	ldr	r0, [sp, #8]                    @ 4-byte Reload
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
	add	r2, sp, #28
	bl	BgCmdBuffer_WriteData
	add	sp, #92
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.p2align	2
@ %bb.23:
.LCPI5_0:
	.long	WS_MY
.LCPI5_1:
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
	.pad	#116
	sub	sp, #116
	str	r2, [sp, #36]                   @ 4-byte Spill
	str	r0, [sp, #32]                   @ 4-byte Spill
	movs	r0, #6
	str	r1, [sp, #44]                   @ 4-byte Spill
	ldrsh	r0, [r1, r0]
	ldr	r1, .LCPI6_0
	adds	r2, r1, r0
	adds	r2, #248
	asrs	r2, r2, #3
	subs	r0, r0, r1
	subs	r0, #8
	asrs	r4, r0, #3
	str	r2, [sp, #24]                   @ 4-byte Spill
	cmp	r4, r2
	ble	.LBB6_2
.LBB6_1:
	add	sp, #116
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.LBB6_2:
	movs	r0, #3
	lsls	r0, r0, #25
	ldr	r1, [sp, #32]                   @ 4-byte Reload
	lsls	r1, r1, #12
	adds	r0, r1, r0
	str	r0, [sp, #20]                   @ 4-byte Spill
	ldr	r0, [sp, #24]                   @ 4-byte Reload
	adds	r0, r0, #1
	str	r0, [sp, #16]                   @ 4-byte Spill
	movs	r0, #31
	str	r0, [sp, #12]                   @ 4-byte Spill
	lsls	r1, r0, #6
	ldr	r0, [sp, #36]                   @ 4-byte Reload
	lsls	r0, r0, #27
	lsrs	r0, r0, #21
	str	r0, [sp, #4]                    @ 4-byte Spill
	adds	r1, #64
	str	r1, [sp, #8]                    @ 4-byte Spill
	b	.LBB6_4
.LBB6_3:                                @   in Loop: Header=BB6_4 Depth=1
	movs	r1, #255
	ldr	r5, [sp, #28]                   @ 4-byte Reload
	ands	r1, r5
	ldr	r4, [sp, #40]                   @ 4-byte Reload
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
	add	r2, sp, #52
	bl	BgCmdBuffer_WriteData
	adds	r4, r5, r4
	ldr	r0, [sp, #24]                   @ 4-byte Reload
	cmp	r4, r0
	bgt	.LBB6_1
.LBB6_4:                                @ =>This Loop Header: Depth=1
                                        @     Child Loop BB6_12 Depth 2
                                        @       Child Loop BB6_16 Depth 3
                                        @       Child Loop BB6_18 Depth 3
                                        @       Child Loop BB6_20 Depth 3
                                        @       Child Loop BB6_22 Depth 3
	ldr	r0, [sp, #16]                   @ 4-byte Reload
	subs	r0, r0, r4
	str	r4, [sp, #40]                   @ 4-byte Spill
	movs	r1, r4
	ldr	r2, [sp, #12]                   @ 4-byte Reload
	ands	r1, r2
	movs	r2, #32
	subs	r1, r2, r1
	str	r1, [sp, #28]                   @ 4-byte Spill
	cmp	r1, r0
	blt	.LBB6_6
@ %bb.5:                                @   in Loop: Header=BB6_4 Depth=1
	str	r0, [sp, #28]                   @ 4-byte Spill
.LBB6_6:                                @   in Loop: Header=BB6_4 Depth=1
	cmp	r0, #1
	blt	.LBB6_3
@ %bb.7:                                @   in Loop: Header=BB6_4 Depth=1
	ldr	r0, [sp, #28]                   @ 4-byte Reload
	cmp	r0, #1
	str	r0, [sp, #48]                   @ 4-byte Spill
	bgt	.LBB6_9
@ %bb.8:                                @   in Loop: Header=BB6_4 Depth=1
	movs	r0, #1
	str	r0, [sp, #48]                   @ 4-byte Spill
.LBB6_9:                                @   in Loop: Header=BB6_4 Depth=1
	movs	r6, #0
	movs	r5, r6
	b	.LBB6_12
.LBB6_10:                               @   in Loop: Header=BB6_12 Depth=2
	ldr	r3, .LCPI6_1
	ands	r1, r3
	ands	r2, r3
	bl	TileAt
	movs	r3, r0
.LBB6_11:                               @   in Loop: Header=BB6_12 Depth=2
	lsls	r0, r5, #1
	add	r1, sp, #52
	strh	r3, [r1, r0]
	adds	r5, r5, #1
	ldr	r0, [sp, #48]                   @ 4-byte Reload
	cmp	r5, r0
	beq	.LBB6_3
.LBB6_12:                               @   Parent Loop BB6_4 Depth=1
                                        @ =>  This Loop Header: Depth=2
                                        @       Child Loop BB6_16 Depth 3
                                        @       Child Loop BB6_18 Depth 3
                                        @       Child Loop BB6_20 Depth 3
                                        @       Child Loop BB6_22 Depth 3
	ldr	r0, [sp, #44]                   @ 4-byte Reload
	ldr	r0, [r0]
	ldrb	r2, [r0]
	cmp	r2, #0
	push	{r6}
	pop	{r3}
	beq	.LBB6_11
@ %bb.13:                               @   in Loop: Header=BB6_12 Depth=2
	ldrb	r4, [r0, #1]
	cmp	r4, #0
	push	{r6}
	pop	{r3}
	beq	.LBB6_11
@ %bb.14:                               @   in Loop: Header=BB6_12 Depth=2
	ldr	r1, [sp, #40]                   @ 4-byte Reload
	adds	r1, r5, r1
	lsls	r4, r4, #5
	lsls	r2, r2, #5
	ldr	r3, [sp, #32]                   @ 4-byte Reload
	cmp	r3, #2
	blt	.LBB6_23
@ %bb.15:                               @   in Loop: Header=BB6_12 Depth=2
	cmp	r1, #0
	bpl	.LBB6_17
.LBB6_16:                               @   Parent Loop BB6_4 Depth=1
                                        @     Parent Loop BB6_12 Depth=2
                                        @ =>    This Inner Loop Header: Depth=3
	adds	r1, r1, r2
	@APP
	@NO_APP
	cmp	r1, #0
	bmi	.LBB6_16
.LBB6_17:                               @   in Loop: Header=BB6_12 Depth=2
	cmp	r1, r2
	blo	.LBB6_19
.LBB6_18:                               @   Parent Loop BB6_4 Depth=1
                                        @     Parent Loop BB6_12 Depth=2
                                        @ =>    This Inner Loop Header: Depth=3
	subs	r1, r1, r2
	@APP
	@NO_APP
	cmp	r1, r2
	bge	.LBB6_18
.LBB6_19:                               @   in Loop: Header=BB6_12 Depth=2
	ldr	r2, [sp, #36]                   @ 4-byte Reload
	cmp	r2, #0
	bpl	.LBB6_21
.LBB6_20:                               @   Parent Loop BB6_4 Depth=1
                                        @     Parent Loop BB6_12 Depth=2
                                        @ =>    This Inner Loop Header: Depth=3
	adds	r2, r2, r4
	@APP
	@NO_APP
	cmp	r2, #0
	bmi	.LBB6_20
.LBB6_21:                               @   in Loop: Header=BB6_12 Depth=2
	cmp	r2, r4
	blo	.LBB6_10
.LBB6_22:                               @   Parent Loop BB6_4 Depth=1
                                        @     Parent Loop BB6_12 Depth=2
                                        @ =>    This Inner Loop Header: Depth=3
	subs	r2, r2, r4
	@APP
	@NO_APP
	cmp	r2, r4
	bge	.LBB6_22
	b	.LBB6_10
.LBB6_23:                               @   in Loop: Header=BB6_12 Depth=2
	cmp	r1, #0
	push	{r6}
	pop	{r3}
	bmi	.LBB6_11
@ %bb.24:                               @   in Loop: Header=BB6_12 Depth=2
	ldr	r3, [sp, #36]                   @ 4-byte Reload
	cmp	r3, #0
	push	{r6}
	pop	{r3}
	bmi	.LBB6_11
@ %bb.25:                               @   in Loop: Header=BB6_12 Depth=2
	cmp	r2, r1
	push	{r6}
	pop	{r3}
	bls	.LBB6_11
@ %bb.26:                               @   in Loop: Header=BB6_12 Depth=2
	ldr	r2, [sp, #36]                   @ 4-byte Reload
	cmp	r4, r2
	push	{r6}
	pop	{r3}
	bgt	.LBB6_10
	b	.LBB6_11
	.p2align	2
@ %bb.27:
.LCPI6_0:
	.long	WS_MX
.LCPI6_1:
	.long	65535                           @ 0xffff
.Lfunc_end6:
	.cantunwind
	.fnend
                                        @ -- End function
