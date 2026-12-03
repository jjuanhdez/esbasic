	.file	"esBASIC.c"
	.intel_syntax noprefix
	.text
	.p2align 4
	.type	LABEL$2147, @function
LABEL$2147:
.LFB161:
	.cfi_startproc
	endbr64
.L2:
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	push	rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	lea	rbx, tmp$885[rip+32736]
	lea	rbp, -32768[rbx]
	sub	rsp, 8
	.cfi_def_cfa_offset 32
	.p2align 4,,10
	.p2align 3
.L3:
	mov	rdi, rbx
	sub	rbx, 64
	call	fb_StrDelete@PLT
	cmp	rbx, rbp
	jne	.L3
	add	rsp, 8
	.cfi_def_cfa_offset 24
	pop	rbx
	.cfi_def_cfa_offset 16
	pop	rbp
	.cfi_def_cfa_offset 8
	ret
.L4:
	.cfi_endproc
.LFE161:
	.size	LABEL$2147, .-LABEL$2147
	.p2align 4
	.type	_ZN9DATAITEMTD1Ev, @function
_ZN9DATAITEMTD1Ev:
.LFB243:
	.cfi_startproc
	endbr64
.L9:
	add	rdi, 40
	jmp	fb_StrDelete@PLT
	.cfi_endproc
.LFE243:
	.size	_ZN9DATAITEMTD1Ev, .-_ZN9DATAITEMTD1Ev
	.p2align 4
	.type	_ZN8TYPEDEFTD1Ev, @function
_ZN8TYPEDEFTD1Ev:
.LFB251:
	.cfi_startproc
	endbr64
.L11:
	push	r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	mov	r12, rdi
	push	rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	lea	rbp, -32[rdi]
	push	rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	lea	rbx, 1760[rdi]
	.p2align 4,,10
	.p2align 3
.L12:
	lea	rdi, 32[rbx]
	call	fb_StrDelete@PLT
	mov	rdi, rbx
	sub	rbx, 56
	call	fb_StrDelete@PLT
	cmp	rbx, rbp
	jne	.L12
	pop	rbx
	.cfi_def_cfa_offset 24
	mov	rdi, r12
	pop	rbp
	.cfi_def_cfa_offset 16
	pop	r12
	.cfi_def_cfa_offset 8
	jmp	fb_StrDelete@PLT
	.cfi_endproc
.LFE251:
	.size	_ZN8TYPEDEFTD1Ev, .-_ZN8TYPEDEFTD1Ev
	.p2align 4
	.type	_ZN8PROCDEFTD1Ev, @function
_ZN8PROCDEFTD1Ev:
.LFB258:
	.cfi_startproc
	endbr64
.L16:
	push	r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	mov	r12, rdi
	push	rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	lea	rbp, 24[rdi]
	push	rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	lea	rbx, 536[rdi]
	.p2align 4,,10
	.p2align 3
.L17:
	mov	rdi, rbx
	sub	rbx, 32
	call	fb_StrDelete@PLT
	cmp	rbp, rbx
	jne	.L17
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	pop	rbx
	.cfi_def_cfa_offset 24
	mov	rdi, r12
	pop	rbp
	.cfi_def_cfa_offset 16
	pop	r12
	.cfi_def_cfa_offset 8
	jmp	fb_StrDelete@PLT
	.cfi_endproc
.LFE258:
	.size	_ZN8PROCDEFTD1Ev, .-_ZN8PROCDEFTD1Ev
	.p2align 4
	.type	_ZN6VALUETC1Ev, @function
_ZN6VALUETC1Ev:
.LFB205:
	.cfi_startproc
	pxor	xmm0, xmm0
	mov	BYTE PTR [rdi], 0
	mov	BYTE PTR 1[rdi], 0
	mov	BYTE PTR 2[rdi], 0
	mov	BYTE PTR 3[rdi], 0
	mov	QWORD PTR 8[rdi], 0
	mov	QWORD PTR 16[rdi], 0
	mov	QWORD PTR 24[rdi], 0
	mov	QWORD PTR 48[rdi], 0
	mov	QWORD PTR 56[rdi], 0
	movaps	XMMWORD PTR 32[rdi], xmm0
	ret
	.cfi_endproc
.LFE205:
	.size	_ZN6VALUETC1Ev, .-_ZN6VALUETC1Ev
	.p2align 4
	.type	_ZN9DATAITEMTC1Ev, @function
_ZN9DATAITEMTC1Ev:
.LFB240:
	.cfi_startproc
	endbr64
	pxor	xmm0, xmm0
	mov	BYTE PTR [rdi], 0
	mov	BYTE PTR 1[rdi], 0
	mov	BYTE PTR 2[rdi], 0
	mov	BYTE PTR 3[rdi], 0
	mov	QWORD PTR 8[rdi], 0
	mov	QWORD PTR 16[rdi], 0
	mov	QWORD PTR 24[rdi], 0
	mov	QWORD PTR 32[rdi], 0
	mov	QWORD PTR 56[rdi], 0
	movups	XMMWORD PTR 40[rdi], xmm0
	ret
	.cfi_endproc
.LFE240:
	.size	_ZN9DATAITEMTC1Ev, .-_ZN9DATAITEMTC1Ev
	.p2align 4
	.type	_ZN8TYPEDEFTC1Ev, @function
_ZN8TYPEDEFTC1Ev:
.LFB249:
	.cfi_startproc
	endbr64
	mov	QWORD PTR 16[rdi], 0
	pxor	xmm0, xmm0
	lea	rax, 24[rdi]
	lea	rdx, 1816[rdi]
	movups	XMMWORD PTR [rdi], xmm0
	.p2align 4,,10
	.p2align 3
.L23:
	mov	QWORD PTR 16[rax], 0
	add	rax, 56
	movups	XMMWORD PTR -56[rax], xmm0
	mov	BYTE PTR -32[rax], 0
	movups	XMMWORD PTR -24[rax], xmm0
	mov	QWORD PTR -8[rax], 0
	cmp	rax, rdx
	jne	.L23
	mov	QWORD PTR [rax], 0
	ret
	.cfi_endproc
.LFE249:
	.size	_ZN8TYPEDEFTC1Ev, .-_ZN8TYPEDEFTC1Ev
	.p2align 4
	.type	_ZN8PROCDEFTC1Ev, @function
_ZN8PROCDEFTC1Ev:
.LFB256:
	.cfi_startproc
	endbr64
	mov	QWORD PTR 16[rdi], 0
	pxor	xmm0, xmm0
	lea	rax, 56[rdi]
	lea	rdx, 568[rdi]
	mov	QWORD PTR 40[rdi], 0
	mov	BYTE PTR 48[rdi], 0
	movups	XMMWORD PTR [rdi], xmm0
	movups	XMMWORD PTR 24[rdi], xmm0
	.p2align 4,,10
	.p2align 3
.L26:
	mov	QWORD PTR 16[rax], 0
	add	rax, 32
	movups	XMMWORD PTR -32[rax], xmm0
	mov	BYTE PTR -8[rax], 0
	cmp	rax, rdx
	jne	.L26
	mov	QWORD PTR [rax], 0
	mov	QWORD PTR 576[rdi], 0
	mov	QWORD PTR 584[rdi], 0
	ret
	.cfi_endproc
.LFE256:
	.size	_ZN8PROCDEFTC1Ev, .-_ZN8PROCDEFTC1Ev
	.p2align 4
	.type	_ZN6VALUETaSERKS_, @function
_ZN6VALUETaSERKS_:
.LFB206:
	.cfi_startproc
.L29:
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	lea	rdx, 32[rsi]
	mov	rbp, rsi
	xor	r8d, r8d
	push	rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	mov	rcx, -1
	mov	rbx, rdi
	lea	rdi, 32[rdi]
	sub	rsp, 8
	.cfi_def_cfa_offset 32
	movzx	eax, BYTE PTR [rsi]
	mov	BYTE PTR -32[rdi], al
	movzx	eax, BYTE PTR 1[rsi]
	mov	BYTE PTR -31[rdi], al
	movzx	eax, BYTE PTR 2[rsi]
	mov	BYTE PTR -30[rdi], al
	movzx	eax, BYTE PTR 3[rsi]
	mov	BYTE PTR -29[rdi], al
	mov	rax, QWORD PTR 8[rsi]
	mov	QWORD PTR -24[rdi], rax
	mov	rax, QWORD PTR 16[rsi]
	mov	QWORD PTR -16[rdi], rax
	movsd	xmm0, QWORD PTR 24[rsi]
	mov	rsi, -1
	movsd	QWORD PTR -8[rdi], xmm0
	call	fb_StrAssign@PLT
	movsd	xmm0, QWORD PTR 56[rbp]
	movsd	QWORD PTR 56[rbx], xmm0
	add	rsp, 8
	.cfi_def_cfa_offset 24
	pop	rbx
	.cfi_def_cfa_offset 16
	pop	rbp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE206:
	.size	_ZN6VALUETaSERKS_, .-_ZN6VALUETaSERKS_
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"black"
.LC1:
	.string	"blue"
.LC2:
	.string	"green"
.LC3:
	.string	"cyan"
.LC4:
	.string	"red"
.LC5:
	.string	"magenta"
.LC6:
	.string	"brown"
.LC7:
	.string	"white"
.LC8:
	.string	"gray"
.LC9:
	.string	"darkgray"
.LC10:
	.string	"lightblue"
.LC11:
	.string	"lightgreen"
.LC12:
	.string	"lightcyan"
.LC13:
	.string	"lightred"
.LC14:
	.string	"lightmagenta"
.LC15:
	.string	"yellow"
.LC16:
	.string	"brightwhite"
	.text
	.p2align 4
	.globl	PARSECOLORVAL_
	.type	PARSECOLORVAL_, @function
PARSECOLORVAL_:
.LFB0:
	.cfi_startproc
	endbr64
	test	rdi, rdi
	je	.L68
	cmp	BYTE PTR [rdi], 0
	je	.L94
	movsd	xmm1, QWORD PTR 24[rdi]
	movsd	xmm2, QWORD PTR .LC20[rip]
	movsd	xmm3, QWORD PTR .LC17[rip]
	movapd	xmm0, xmm1
	andpd	xmm0, xmm2
	ucomisd	xmm3, xmm0
	ja	.L95
	cvttsd2si	rax, xmm1
	and	eax, 15
	ret
	.p2align 4,,10
	.p2align 3
.L95:
	cvttsd2si	rax, xmm1
	pxor	xmm0, xmm0
	movsd	xmm4, QWORD PTR .LC19[rip]
	cvtsi2sd	xmm0, rax
	movapd	xmm3, xmm0
	cmpnlesd	xmm3, xmm1
	andpd	xmm3, xmm4
	subsd	xmm0, xmm3
	andpd	xmm0, xmm2
	andnpd	xmm2, xmm1
	movapd	xmm1, xmm0
	orpd	xmm1, xmm2
	cvttsd2si	rax, xmm1
	and	eax, 15
	ret
	.p2align 4,,10
	.p2align 3
.L94:
	push	rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	add	rdi, 32
	sub	rsp, 32
	.cfi_def_cfa_offset 48
	call	fb_TRIM@PLT
	xor	esi, esi
	mov	rbx, rsp
	mov	rdi, rax
	call	fb_StrLcase2@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, rbx
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	ecx, 6
	lea	rdx, .LC0[rip]
	mov	rdi, rbx
	mov	rsi, -1
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L34
	mov	ecx, 5
	lea	rdx, .LC1[rip]
	mov	rsi, -1
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L96
	mov	ecx, 6
	lea	rdx, .LC2[rip]
	mov	rsi, -1
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L97
	mov	ecx, 5
	lea	rdx, .LC3[rip]
	mov	rsi, -1
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L98
	mov	ecx, 4
	lea	rdx, .LC4[rip]
	mov	rsi, -1
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L99
	mov	ecx, 8
	lea	rdx, .LC5[rip]
	mov	rsi, -1
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L100
	mov	ecx, 6
	lea	rdx, .LC6[rip]
	mov	rsi, -1
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L101
	mov	ecx, 6
	lea	rdx, .LC7[rip]
	mov	rsi, -1
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L65
.L49:
	mov	ecx, 5
	lea	rdx, .LC8[rip]
	mov	rsi, -1
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L102
.L65:
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	mov	eax, 7
	jmp	.L31
	.p2align 4,,10
	.p2align 3
.L34:
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	xor	eax, eax
.L31:
	add	rsp, 32
	.cfi_def_cfa_offset 16
	pop	rbx
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L68:
	.cfi_restore 3
.L32:
	mov	eax, 7
	ret
	.p2align 4,,10
	.p2align 3
.L96:
	.cfi_def_cfa_offset 48
	.cfi_offset 3, -16
.L36:
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	mov	eax, 1
	jmp	.L31
	.p2align 4,,10
	.p2align 3
.L97:
.L39:
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	mov	eax, 2
	jmp	.L31
	.p2align 4,,10
	.p2align 3
.L98:
.L41:
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	mov	eax, 3
	jmp	.L31
.L99:
.L43:
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	mov	eax, 4
	jmp	.L31
.L100:
.L45:
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	mov	eax, 5
	jmp	.L31
.L101:
.L47:
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	mov	eax, 6
	jmp	.L31
.L102:
	or	rsi, -1
	mov	ecx, 9
	lea	rdx, .LC9[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L103
	or	rsi, -1
	mov	ecx, 10
	lea	rdx, .LC10[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L104
	or	rsi, -1
	mov	ecx, 11
	lea	rdx, .LC11[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L105
	or	rsi, -1
	mov	ecx, 10
	lea	rdx, .LC12[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L106
	or	rsi, -1
	mov	ecx, 9
	lea	rdx, .LC13[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L107
	or	rsi, -1
	mov	ecx, 13
	lea	rdx, .LC14[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L108
	or	rsi, -1
	mov	ecx, 7
	lea	rdx, .LC15[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L109
	or	rsi, -1
	mov	ecx, 12
	lea	rdx, .LC16[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L65
.L66:
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	mov	eax, 15
	jmp	.L31
.L103:
.L51:
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	mov	eax, 8
	jmp	.L31
.L104:
.L54:
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	mov	eax, 9
	jmp	.L31
.L105:
.L56:
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	mov	eax, 10
	jmp	.L31
.L109:
.L64:
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	mov	eax, 14
	jmp	.L31
.L108:
.L62:
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	mov	eax, 13
	jmp	.L31
.L107:
.L60:
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	mov	eax, 12
	jmp	.L31
.L106:
.L58:
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	mov	eax, 11
	jmp	.L31
	.cfi_endproc
.LFE0:
	.size	PARSECOLORVAL_, .-PARSECOLORVAL_
	.section	.rodata.str1.1
.LC21:
	.string	"/"
.LC22:
	.string	"\\"
.LC23:
	.string	""
	.text
	.p2align 4
	.globl	GETDIRPATH_
	.type	GETDIRPATH_, @function
GETDIRPATH_:
.LFB1:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	pxor	xmm0, xmm0
	mov	rsi, -1
	lea	r15, .LC21[rip]
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	lea	r14, .LC22[rip]
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	mov	r13, rdi
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 72
	.cfi_def_cfa_offset 128
	mov	QWORD PTR 16[rsp], 0
	lea	rbp, 32[rsp]
	movaps	XMMWORD PTR [rsp], xmm0
	call	fb_StrLen@PLT
	mov	rbx, rax
	test	rax, rax
	jg	.L111
	jmp	.L112
	.p2align 4,,10
	.p2align 3
.L114:
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	sub	rbx, 1
	je	.L112
.L111:
	mov	edx, 1
	mov	rsi, rbx
	mov	rdi, r13
	call	fb_StrMid@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, rbp
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	ecx, 2
	mov	rdx, r15
	mov	rdi, rbp
	mov	rsi, -1
	call	fb_StrCompare@PLT
	mov	rdx, r14
	mov	ecx, 2
	mov	rdi, rbp
	mov	rsi, -1
	mov	r12d, eax
	call	fb_StrCompare@PLT
	cmp	r12d, 1
	mov	edx, eax
	sbb	eax, eax
	cmp	edx, 1
	sbb	edx, edx
	or	eax, edx
	je	.L114
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	mov	rsi, rbx
	mov	rdi, r13
	mov	rbx, rsp
	call	fb_LEFT@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, rbx
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
.L113:
	mov	rdi, rbx
	call	fb_StrAllocTempResult@PLT
	add	rsp, 72
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L112:
	.cfi_restore_state
	mov	rbx, rsp
	xor	r8d, r8d
	mov	ecx, 1
	mov	rsi, -1
	lea	rdx, .LC23[rip]
	mov	rdi, rbx
	call	fb_StrInit@PLT
	jmp	.L113
	.cfi_endproc
.LFE1:
	.size	GETDIRPATH_, .-GETDIRPATH_
	.p2align 4
	.globl	READFILE_
	.type	READFILE_, @function
READFILE_:
.LFB2:
	.cfi_startproc
	endbr64
	push	r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	pxor	xmm0, xmm0
	push	rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	mov	rbp, rdi
	push	rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	sub	rsp, 64
	.cfi_def_cfa_offset 96
	mov	QWORD PTR 16[rsp], 0
	mov	r12, rsp
	movaps	XMMWORD PTR [rsp], xmm0
	call	fb_FileFree@PLT
	xor	r9d, r9d
	xor	ecx, ecx
	xor	esi, esi
	mov	r8d, eax
	mov	edx, 1
	mov	rdi, rbp
	mov	ebx, eax
	call	fb_FileOpen@PLT
	test	eax, eax
	jne	.L129
	mov	edi, ebx
	call	fb_FileSize@PLT
	test	rax, rax
	jle	.L130
	mov	rdi, rax
	lea	rbp, 32[rsp]
	call	fb_SPACE@PLT
	xor	r8d, r8d
	mov	rdi, rbp
	mov	rcx, -1
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	rdx, rbp
	xor	esi, esi
	mov	edi, ebx
	mov	rcx, -1
	call	fb_FileGetStrLarge@PLT
	mov	edi, ebx
	call	fb_FileClose@PLT
	mov	rdi, r12
	xor	r8d, r8d
	mov	rdx, rbp
	mov	rcx, -1
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	jmp	.L126
	.p2align 4,,10
	.p2align 3
.L130:
	mov	edi, ebx
	call	fb_FileClose@PLT
.L129:
	xor	r8d, r8d
	mov	ecx, 1
	mov	rdi, r12
	mov	rsi, -1
	lea	rdx, .LC23[rip]
	call	fb_StrInit@PLT
.L126:
	mov	rdi, r12
	call	fb_StrAllocTempResult@PLT
	add	rsp, 64
	.cfi_def_cfa_offset 32
	pop	rbx
	.cfi_def_cfa_offset 24
	pop	rbp
	.cfi_def_cfa_offset 16
	pop	r12
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE2:
	.size	READFILE_, .-READFILE_
	.section	.rodata.str1.1
.LC24:
	.string	"\n"
.LC25:
	.string	"\r"
.LC26:
	.string	"import"
.LC27:
	.string	" "
.LC28:
	.string	"\t"
.LC29:
	.string	"\""
.LC30:
	.string	":"
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC31:
	.string	"Import error: Could not read file "
	.text
	.p2align 4
	.globl	PREPROCESSINCLUDES_
	.type	PREPROCESSINCLUDES_, @function
PREPROCESSINCLUDES_:
.LFB3:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	pxor	xmm0, xmm0
	xor	r8d, r8d
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	mov	rbx, rdi
	sub	rsp, 552
	.cfi_def_cfa_offset 608
	lea	r15, 128[rsp]
	mov	QWORD PTR 8[rsp], rdi
	mov	QWORD PTR 48[rsp], rsi
	mov	rdi, r15
	mov	rsi, -1
	mov	QWORD PTR 32[rsp], rdx
	lea	rdx, .LC23[rip]
	mov	QWORD PTR 40[rsp], rcx
	mov	ecx, 1
	mov	QWORD PTR 112[rsp], 0
	movaps	XMMWORD PTR 96[rsp], xmm0
	call	fb_StrInit@PLT
	mov	rsi, -1
	mov	rdi, rbx
	call	fb_StrLen@PLT
	test	rax, rax
	jle	.L132
	mov	r12, rax
	mov	rax, r15
	mov	r14d, 1
	mov	r15, r12
	lea	rbx, 160[rsp]
	mov	r12, rax
	lea	r13, 192[rsp]
.L133:
	mov	esi, 1
	lea	rdi, .LC24[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	rsi, QWORD PTR 8[rsp]
	mov	rdi, r14
	mov	rdx, rax
	call	fb_StrInstr@PLT
	pxor	xmm1, xmm1
	mov	QWORD PTR 16[rbx], 0
	mov	rbp, rax
	movaps	XMMWORD PTR [rbx], xmm1
	test	rax, rax
	jle	.L170
	mov	rdi, QWORD PTR 8[rsp]
	mov	rdx, rax
	mov	rsi, r14
	sub	rdx, r14
	lea	r14, 1[rbp]
	call	fb_StrMid@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, rbx
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrAssign@PLT
.L135:
	mov	esi, 1
	mov	rdi, rbx
	call	fb_RIGHT@PLT
	mov	ecx, 2
	lea	rdx, .LC25[rip]
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L136
	mov	rsi, -1
	mov	rdi, rbx
	call	fb_StrLen@PLT
	mov	rdi, rbx
	lea	rsi, -1[rax]
	call	fb_LEFT@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, rbx
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrAssign@PLT
.L136:
	mov	rdi, rbx
	call	fb_TRIM@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, r13
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	esi, 6
	mov	rdi, r13
	call	fb_LEFT@PLT
	xor	esi, esi
	mov	rdi, rax
	call	fb_StrLcase2@PLT
	mov	ecx, 7
	lea	rdx, .LC26[rip]
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L171
.L139:
.L153:
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdx, rbx
	mov	rdi, r12
	mov	rsi, -1
	call	fb_StrConcatAssign@PLT
	xor	r8d, r8d
	mov	ecx, 2
	mov	rdi, r12
	lea	rdx, .LC24[rip]
	mov	rsi, -1
	call	fb_StrConcatAssign@PLT
	mov	rdi, r13
	call	fb_StrDelete@PLT
	mov	rdi, rbx
	call	fb_StrDelete@PLT
.L152:
	cmp	r14, r15
	jle	.L133
	mov	r15, r12
.L132:
	lea	rbx, 96[rsp]
	mov	rdx, r15
	xor	r8d, r8d
	mov	rcx, -1
	mov	rsi, -1
	mov	rdi, rbx
	call	fb_StrInit@PLT
	mov	rdi, r15
	call	fb_StrDelete@PLT
	mov	rdi, rbx
	call	fb_StrAllocTempResult@PLT
	add	rsp, 552
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L170:
	.cfi_restore_state
	mov	rdi, QWORD PTR 8[rsp]
	mov	rsi, r14
	mov	rdx, -1
	lea	r14, 1[r15]
	call	fb_StrMid@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, rbx
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrAssign@PLT
	jmp	.L135
	.p2align 4,,10
	.p2align 3
.L171:
	mov	rsi, -1
	mov	rdi, r13
	call	fb_StrLen@PLT
	mov	edx, 1
	mov	esi, 7
	mov	rdi, r13
	mov	QWORD PTR 16[rsp], rax
	call	fb_StrMid@PLT
	mov	ecx, 2
	lea	rdx, .LC27[rip]
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	mov	edx, 1
	mov	esi, 7
	mov	rdi, r13
	mov	DWORD PTR 24[rsp], eax
	call	fb_StrMid@PLT
	mov	ecx, 2
	lea	rdx, .LC28[rip]
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	mov	edx, 1
	mov	esi, 7
	mov	rdi, r13
	mov	ebp, eax
	call	fb_StrMid@PLT
	mov	ecx, 2
	lea	rdx, .LC29[rip]
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	mov	edx, eax
	xor	eax, eax
	cmp	QWORD PTR 16[rsp], 6
	sete	al
	neg	eax
	cmp	DWORD PTR 24[rsp], 1
	sbb	ecx, ecx
	or	eax, ecx
	cmp	ebp, 1
	sbb	ecx, ecx
	or	eax, ecx
	cmp	edx, 1
	sbb	edx, edx
	or	eax, edx
	je	.L153
	mov	rdx, -1
	mov	esi, 7
	mov	rdi, r13
	call	fb_StrMid@PLT
	lea	rbp, 224[rsp]
	mov	rdi, rax
	call	fb_TRIM@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, rbp
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	esi, 1
	mov	rdi, rbp
	call	fb_LEFT@PLT
	mov	ecx, 2
	lea	rdx, .LC29[rip]
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L138
.L140:
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	jmp	.L153
	.p2align 4,,10
	.p2align 3
.L138:
	mov	esi, 1
	mov	rdi, rbp
	call	fb_RIGHT@PLT
	mov	ecx, 2
	lea	rdx, .LC29[rip]
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L140
	mov	rsi, -1
	mov	rdi, rbp
	call	fb_StrLen@PLT
	cmp	rax, 1
	jle	.L140
	mov	rsi, -1
	mov	rdi, rbp
	call	fb_StrLen@PLT
	mov	esi, 2
	mov	rdi, rbp
	lea	rdx, -2[rax]
	call	fb_StrMid@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rsi, -1
	mov	rdx, rax
	lea	rax, 320[rsp]
	mov	rdi, rax
	mov	QWORD PTR 16[rsp], rax
	call	fb_StrInit@PLT
	mov	esi, 1
	lea	rdi, .LC30[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	rsi, QWORD PTR 16[rsp]
	mov	edi, 1
	mov	rdx, rax
	call	fb_StrInstr@PLT
	mov	rdi, QWORD PTR 16[rsp]
	mov	esi, 1
	mov	QWORD PTR 56[rsp], rax
	call	fb_LEFT@PLT
	mov	ecx, 2
	lea	rdx, .LC21[rip]
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	mov	rdi, QWORD PTR 16[rsp]
	mov	esi, 1
	mov	DWORD PTR 24[rsp], eax
	call	fb_LEFT@PLT
	mov	ecx, 2
	lea	rdx, .LC22[rip]
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	mov	r8, QWORD PTR 56[rsp]
	mov	edx, eax
	xor	eax, eax
	test	r8, r8
	setg	al
	neg	eax
	cmp	DWORD PTR 24[rsp], 1
	sbb	ecx, ecx
	or	eax, ecx
	cmp	edx, 1
	sbb	edx, edx
	or	eax, edx
	jne	.L141
	mov	rcx, QWORD PTR 16[rsp]
	mov	rsi, QWORD PTR 48[rsp]
	pxor	xmm0, xmm0
	lea	rdi, 288[rsp]
	mov	r8, -1
	mov	rdx, -1
	mov	QWORD PTR 304[rsp], 0
	movaps	XMMWORD PTR 288[rsp], xmm0
	call	fb_StrConcat@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rsi, -1
	mov	rdx, rax
	lea	rax, 256[rsp]
	mov	rdi, rax
	mov	QWORD PTR 56[rsp], rax
	call	fb_StrInit@PLT
.L142:
	mov	rdx, QWORD PTR 56[rsp]
	lea	rax, 352[rsp]
	xor	r8d, r8d
	mov	rcx, -1
	mov	rsi, -1
	mov	rdi, rax
	mov	QWORD PTR 24[rsp], rax
	call	fb_StrInit@PLT
	mov	rdi, QWORD PTR 56[rsp]
	call	fb_StrDelete@PLT
	mov	rdi, QWORD PTR 24[rsp]
	xor	esi, esi
	call	fb_StrLcase2@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rsi, -1
	mov	rdx, rax
	lea	rax, 384[rsp]
	mov	rdi, rax
	mov	QWORD PTR 56[rsp], rax
	call	fb_StrInit@PLT
	mov	rax, QWORD PTR 40[rsp]
	xor	r8d, r8d
	mov	rax, QWORD PTR [rax]
	mov	QWORD PTR 64[rsp], rax
	sub	rax, 1
	js	.L144
	mov	QWORD PTR 64[rsp], r14
	mov	r14, QWORD PTR 32[rsp]
	mov	QWORD PTR 72[rsp], r15
	mov	r15, rax
	mov	QWORD PTR 80[rsp], rbx
	mov	rbx, r8
	mov	QWORD PTR 88[rsp], rbp
	mov	rbp, QWORD PTR 56[rsp]
	jmp	.L143
	.p2align 4,,10
	.p2align 3
.L145:
	add	rbx, 1
	cmp	r15, rbx
	jl	.L168
.L143:
	mov	rdx, QWORD PTR [r14]
	lea	rax, [rbx+rbx*2]
	mov	rcx, -1
	mov	rsi, -1
	lea	rdi, [rdx+rax*8]
	mov	rdx, rbp
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L145
	mov	r14, QWORD PTR 64[rsp]
	mov	r15, QWORD PTR 72[rsp]
	mov	rbx, QWORD PTR 80[rsp]
	mov	rbp, QWORD PTR 88[rsp]
.L146:
.L151:
	mov	rdi, QWORD PTR 56[rsp]
	call	fb_StrDelete@PLT
	mov	rdi, QWORD PTR 24[rsp]
	call	fb_StrDelete@PLT
	mov	rdi, QWORD PTR 16[rsp]
	call	fb_StrDelete@PLT
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	mov	rdi, r13
	call	fb_StrDelete@PLT
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	jmp	.L152
.L168:
	mov	r14, QWORD PTR 64[rsp]
	mov	r15, QWORD PTR 72[rsp]
	mov	rbx, QWORD PTR 80[rsp]
	mov	rbp, QWORD PTR 88[rsp]
.L144:
	mov	rdi, QWORD PTR 32[rsp]
	mov	esi, 1
	call	fb_ArrayUBound@PLT
	mov	rdx, rax
	mov	rax, QWORD PTR 40[rsp]
	mov	rax, QWORD PTR [rax]
	cmp	rax, rdx
	jg	.L148
	mov	rcx, QWORD PTR 32[rsp]
	lea	rdx, [rax+rax*2]
	xor	r8d, r8d
	mov	rsi, -1
	mov	rax, QWORD PTR [rcx]
	mov	rcx, -1
	lea	rdi, [rax+rdx*8]
	mov	rdx, QWORD PTR 56[rsp]
	call	fb_StrAssign@PLT
	mov	rax, QWORD PTR 40[rsp]
	add	QWORD PTR [rax], 1
.L147:
.L148:
	mov	rdi, QWORD PTR 24[rsp]
	call	READFILE_
	xor	r8d, r8d
	mov	rsi, -1
	mov	rcx, -1
	mov	rdx, rax
	lea	rax, 416[rsp]
	mov	rdi, rax
	mov	QWORD PTR 72[rsp], rax
	call	fb_StrInit@PLT
	mov	rdi, QWORD PTR 72[rsp]
	mov	rsi, -1
	call	fb_StrLen@PLT
	test	rax, rax
	je	.L149
	mov	rdi, QWORD PTR 24[rsp]
	pxor	xmm0, xmm0
	lea	rcx, 448[rsp]
	mov	QWORD PTR 464[rsp], 0
	movaps	XMMWORD PTR 448[rsp], xmm0
	mov	QWORD PTR 64[rsp], rcx
	call	GETDIRPATH_
	mov	rdi, QWORD PTR 64[rsp]
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	rcx, QWORD PTR 40[rsp]
	mov	rdx, QWORD PTR 32[rsp]
	mov	rsi, QWORD PTR 64[rsp]
	mov	rdi, QWORD PTR 72[rsp]
	call	PREPROCESSINCLUDES_
	pxor	xmm0, xmm0
	lea	rdi, 480[rsp]
	mov	r8d, 2
	mov	rsi, rax
	lea	rcx, .LC24[rip]
	mov	rdx, -1
	movaps	XMMWORD PTR 480[rsp], xmm0
	mov	QWORD PTR 496[rsp], 0
	call	fb_StrConcat@PLT
	pxor	xmm0, xmm0
	mov	rsi, r12
	lea	rdi, 512[rsp]
	mov	rcx, rax
	mov	r8, -1
	mov	rdx, -1
	movaps	XMMWORD PTR 512[rsp], xmm0
	mov	QWORD PTR 528[rsp], 0
	call	fb_StrConcat@PLT
	mov	rdi, r12
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR 64[rsp]
	call	fb_StrDelete@PLT
.L150:
	mov	rdi, QWORD PTR 72[rsp]
	call	fb_StrDelete@PLT
	jmp	.L151
.L141:
	lea	rax, 256[rsp]
	mov	rdx, QWORD PTR 16[rsp]
	xor	r8d, r8d
	mov	rcx, -1
	mov	rsi, -1
	mov	rdi, rax
	mov	QWORD PTR 56[rsp], rax
	call	fb_StrInit@PLT
	jmp	.L142
.L149:
	mov	esi, 34
	lea	rdi, .LC31[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	esi, 1
	lea	rdi, .LC29[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	rsi, QWORD PTR 24[rsp]
	xor	edx, edx
	xor	edi, edi
	call	fb_PrintString@PLT
	mov	esi, 1
	lea	rdi, .LC29[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	jmp	.L150
	.cfi_endproc
.LFE3:
	.size	PREPROCESSINCLUDES_, .-PREPROCESSINCLUDES_
	.p2align 4
	.globl	ADDTOKEN_
	.type	ADDTOKEN_, @function
ADDTOKEN_:
.LFB4:
	.cfi_startproc
	endbr64
.L173:
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	mov	rbx, rdi
	sub	rsp, 24
	.cfi_def_cfa_offset 80
	mov	r13, QWORD PTR 8[rdi]
	mov	QWORD PTR [rsp], rsi
	mov	QWORD PTR 8[rsp], rdx
	test	r13, r13
	jle	.L174
	mov	rax, QWORD PTR [rdi]
	cmp	r13, rax
	jle	.L175
	mov	r14, QWORD PTR 16[rdi]
.L176:
.L179:
	mov	rcx, QWORD PTR [rsp]
	sal	rax, 5
	mov	rdx, QWORD PTR 8[rsp]
	xor	r8d, r8d
	mov	rsi, -1
	mov	QWORD PTR 24[r14+rax], rcx
	mov	rdi, QWORD PTR [rbx]
	mov	rcx, -1
	sal	rdi, 5
	add	rdi, QWORD PTR 16[rbx]
	call	fb_StrAssign@PLT
	add	QWORD PTR [rbx], 1
	add	rsp, 24
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L175:
	.cfi_restore_state
	lea	rax, [r13+r13]
	mov	esi, 1
	xor	r15d, r15d
	mov	QWORD PTR 8[rdi], rax
	mov	rdi, r13
	sal	rdi, 6
	call	calloc@PLT
	mov	r14, rax
	mov	r12, rax
	.p2align 4,,10
	.p2align 3
.L177:
	mov	rdx, QWORD PTR 16[rbx]
	mov	rbp, r15
	mov	rdi, r12
	xor	r8d, r8d
	sal	rbp, 5
	mov	rcx, -1
	add	r15, 1
	add	r12, 32
	mov	rax, QWORD PTR 24[rdx+rbp]
	mov	rsi, -1
	add	rdx, rbp
	mov	QWORD PTR -8[r12], rax
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR 16[rbx]
	xor	r8d, r8d
	mov	ecx, 1
	lea	rdx, .LC23[rip]
	mov	rsi, -1
	add	rdi, rbp
	call	fb_StrAssign@PLT
	cmp	r13, r15
	jne	.L177
.L178:
	mov	rdi, QWORD PTR 16[rbx]
	call	free@PLT
	mov	QWORD PTR 16[rbx], r14
	mov	rax, QWORD PTR [rbx]
	jmp	.L179
	.p2align 4,,10
	.p2align 3
.L174:
	mov	QWORD PTR 8[rdi], 256
	mov	esi, 1
	mov	edi, 8192
	call	calloc@PLT
	mov	QWORD PTR 16[rbx], rax
	mov	r14, rax
	mov	rax, QWORD PTR [rbx]
	jmp	.L179
	.cfi_endproc
.LFE4:
	.size	ADDTOKEN_, .-ADDTOKEN_
	.p2align 4
	.globl	FREETOKENLIST_
	.type	FREETOKENLIST_, @function
FREETOKENLIST_:
.LFB5:
	.cfi_startproc
	endbr64
.L183:
	test	rdi, rdi
	je	.L182
	push	r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	push	r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	push	rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	mov	rbp, rdi
	push	rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	sub	rsp, 8
	.cfi_def_cfa_offset 48
	mov	rdi, QWORD PTR 16[rdi]
	test	rdi, rdi
	je	.L189
	mov	r12, QWORD PTR 0[rbp]
	sub	r12, 1
	js	.L186
	xor	ebx, ebx
	lea	r13, .LC23[rip]
	.p2align 4,,10
	.p2align 3
.L188:
	mov	rax, rbx
	xor	r8d, r8d
	mov	ecx, 1
	mov	rdx, r13
	sal	rax, 5
	mov	rsi, -1
	add	rbx, 1
	add	rdi, rax
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR 16[rbp]
	cmp	r12, rbx
	jge	.L188
.L186:
	call	free@PLT
.L185:
.L189:
	add	rsp, 8
	.cfi_def_cfa_offset 40
	mov	rdi, rbp
	pop	rbx
	.cfi_restore 3
	.cfi_def_cfa_offset 32
	pop	rbp
	.cfi_restore 6
	.cfi_def_cfa_offset 24
	pop	r12
	.cfi_restore 12
	.cfi_def_cfa_offset 16
	pop	r13
	.cfi_restore 13
	.cfi_def_cfa_offset 8
	jmp	free@PLT
.L184:
	.p2align 4,,10
	.p2align 3
.L182:
	ret
	.cfi_endproc
.LFE5:
	.size	FREETOKENLIST_, .-FREETOKENLIST_
	.p2align 4
	.globl	ISALPHA_
	.type	ISALPHA_, @function
ISALPHA_:
.LFB6:
	.cfi_startproc
	endbr64
.L197:
	push	rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	mov	rsi, -1
	mov	rbx, rdi
	call	fb_StrLen@PLT
	mov	rdx, rax
	xor	eax, eax
	test	rdx, rdx
	jne	.L202
	pop	rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L202:
	.cfi_restore_state
	mov	rdi, rbx
	mov	esi, 1
	call	fb_ASC@PLT
	pop	rbx
	.cfi_def_cfa_offset 8
	lea	edx, -65[rax]
	lea	ecx, -97[rax]
	cmp	edx, 26
	sbb	edx, edx
	cmp	ecx, 26
	sbb	ecx, ecx
	or	edx, ecx
	cmp	eax, 95
	sete	al
	movzx	eax, al
	neg	eax
	or	edx, eax
	setne	al
	ret
	.cfi_endproc
.LFE6:
	.size	ISALPHA_, .-ISALPHA_
	.p2align 4
	.globl	ISDIGIT_
	.type	ISDIGIT_, @function
ISDIGIT_:
.LFB7:
	.cfi_startproc
	endbr64
.L204:
	push	rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	mov	rsi, -1
	mov	rbx, rdi
	call	fb_StrLen@PLT
	mov	rdx, rax
	xor	eax, eax
	test	rdx, rdx
	jne	.L209
	pop	rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L209:
	.cfi_restore_state
	mov	rdi, rbx
	mov	esi, 1
	call	fb_ASC@PLT
	pop	rbx
	.cfi_def_cfa_offset 8
	sub	eax, 48
	cmp	eax, 9
	setbe	al
	ret
	.cfi_endproc
.LFE7:
	.size	ISDIGIT_, .-ISDIGIT_
	.section	.rodata.str1.1
.LC32:
	.string	"'"
.LC33:
	.string	"\\n"
.LC34:
	.string	"n"
.LC35:
	.string	"r"
.LC36:
	.string	"t"
.LC37:
	.string	"0"
.LC38:
	.string	"x"
.LC39:
	.string	"&H"
.LC40:
	.string	"."
.LC41:
	.string	"e"
.LC42:
	.string	"+"
.LC43:
	.string	"-"
.LC44:
	.string	"i"
.LC45:
	.string	"j"
.LC46:
	.string	"("
.LC47:
	.string	"$"
.LC48:
	.string	"rem"
.LC49:
	.string	")"
.LC50:
	.string	"{"
.LC51:
	.string	"}"
.LC52:
	.string	","
.LC53:
	.string	";"
.LC54:
	.string	"#"
.LC55:
	.string	"="
.LC56:
	.string	"++"
.LC57:
	.string	"+="
.LC58:
	.string	"*"
.LC59:
	.string	"--"
.LC60:
	.string	"-="
.LC61:
	.string	"**"
.LC62:
	.string	"*="
.LC63:
	.string	"/="
.LC64:
	.string	"^"
.LC65:
	.string	"\\="
.LC66:
	.string	"&"
.LC67:
	.string	"^="
.LC68:
	.string	"%"
.LC69:
	.string	"&="
.LC70:
	.string	"<"
.LC71:
	.string	">"
.LC72:
	.string	"<>"
.LC73:
	.string	"<="
.LC74:
	.string	"!"
.LC75:
	.string	">="
	.text
	.p2align 4
	.globl	TOKENIZE_
	.type	TOKENIZE_, @function
TOKENIZE_:
.LFB8:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	mov	esi, 1
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	mov	r14, rdi
	mov	edi, 24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 392
	.cfi_def_cfa_offset 448
	call	calloc@PLT
	mov	rsi, -1
	mov	rdi, r14
	mov	QWORD PTR 40[rsp], rax
	call	fb_StrLen@PLT
	test	rax, rax
	jle	.L485
	mov	r15, rax
	xor	r13d, r13d
	lea	rax, 352[rsp]
	mov	BYTE PTR 32[rsp], 1
	mov	QWORD PTR 48[rsp], rax
	lea	rax, .LC23[rip]
	mov	r12d, 1
	lea	rbp, 128[rsp]
	mov	QWORD PTR 24[rsp], rax
	lea	rax, 160[rsp]
	mov	QWORD PTR 8[rsp], rax
	lea	rax, 192[rsp]
	mov	QWORD PTR 16[rsp], rax
	mov	rax, r14
	mov	r14, r13
	mov	r13, rax
	jmp	.L211
	.p2align 4,,10
	.p2align 3
.L489:
	mov	rdx, QWORD PTR 24[rsp]
	xor	r8d, r8d
	mov	ecx, 1
	mov	rdi, rbp
	mov	rsi, -1
	call	fb_StrInit@PLT
.L213:
	mov	rdi, QWORD PTR 16[rsp]
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdx, rbp
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	cmp	r14, 3
	je	.L214
	cmp	r14, 2
	je	.L486
	cmp	r14, 1
	je	.L487
	test	r14, r14
	jne	.L371
.L225:
	mov	rdi, QWORD PTR 8[rsp]
	mov	ecx, 2
	lea	rdx, .LC25[rip]
	mov	rsi, -1
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L488
.L436:
	add	r12, 1
.L220:
.L370:
.L371:
	mov	rdi, QWORD PTR 16[rsp]
	call	fb_StrDelete@PLT
	mov	rdi, QWORD PTR 8[rsp]
	call	fb_StrDelete@PLT
	cmp	r12, r15
	jg	.L372
.L211:
	mov	edx, 1
	mov	rsi, r12
	mov	rdi, r13
	call	fb_StrMid@PLT
	mov	rdi, QWORD PTR 8[rsp]
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	cmp	r15, r12
	jle	.L489
	lea	rsi, 1[r12]
	mov	rdi, r13
	mov	edx, 1
	call	fb_StrMid@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, rbp
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	jmp	.L213
	.p2align 4,,10
	.p2align 3
.L214:
	mov	rdi, QWORD PTR 8[rsp]
	mov	ecx, 2
	lea	rdx, .LC32[rip]
	mov	rsi, -1
	call	fb_StrCompare@PLT
	mov	rdi, QWORD PTR 16[rsp]
	mov	ecx, 2
	lea	rdx, .LC21[rip]
	mov	rsi, -1
	mov	ebx, eax
	call	fb_StrCompare@PLT
	or	eax, ebx
	jne	.L490
	add	r12, 2
	xor	r14d, r14d
	jmp	.L371
	.p2align 4,,10
	.p2align 3
.L486:
.L216:
	mov	rdi, QWORD PTR 8[rsp]
	mov	ecx, 2
	lea	rdx, .LC24[rip]
	mov	rsi, -1
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L436
.L223:
.L224:
	mov	rbx, QWORD PTR 48[rsp]
	pxor	xmm0, xmm0
	xor	r8d, r8d
	xor	r14d, r14d
	mov	ecx, 3
	lea	rdx, .LC33[rip]
	mov	rsi, -1
	mov	QWORD PTR 16[rbx], 0
	mov	rdi, rbx
	movaps	XMMWORD PTR [rbx], xmm0
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR 40[rsp]
	mov	rdx, rbx
	mov	esi, 10
	call	ADDTOKEN_
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	mov	BYTE PTR 32[rsp], 1
	jmp	.L436
	.p2align 4,,10
	.p2align 3
.L485:
	lea	rax, 352[rsp]
	mov	QWORD PTR 48[rsp], rax
	lea	rax, .LC23[rip]
	mov	QWORD PTR 24[rsp], rax
.L372:
	mov	rbx, QWORD PTR 48[rsp]
	mov	rdx, QWORD PTR 24[rsp]
	pxor	xmm0, xmm0
	xor	r8d, r8d
	mov	ecx, 1
	mov	rsi, -1
	movaps	XMMWORD PTR 352[rsp], xmm0
	mov	QWORD PTR 368[rsp], 0
	mov	rdi, rbx
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR 40[rsp]
	mov	rdx, rbx
	mov	esi, 12
	call	ADDTOKEN_
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	mov	rax, QWORD PTR 40[rsp]
	add	rsp, 392
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L488:
	.cfi_restore_state
	mov	rdi, QWORD PTR 8[rsp]
	mov	ecx, 2
	lea	rdx, .LC24[rip]
	mov	rsi, -1
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L491
	mov	rdi, QWORD PTR 8[rsp]
	mov	ecx, 2
	lea	rdx, .LC27[rip]
	mov	rsi, -1
	call	fb_StrCompare@PLT
	mov	rdi, QWORD PTR 8[rsp]
	lea	rdx, .LC28[rip]
	mov	ecx, 2
	mov	rsi, -1
	mov	ebx, eax
	call	fb_StrCompare@PLT
	cmp	ebx, 1
	mov	edx, eax
	sbb	eax, eax
	cmp	edx, 1
	sbb	edx, edx
	or	eax, edx
	jne	.L436
	mov	rdi, QWORD PTR 8[rsp]
	mov	ecx, 2
	lea	rdx, .LC21[rip]
	mov	rsi, -1
	lea	rbx, .LC32[rip]
	call	fb_StrCompare@PLT
	mov	rdi, QWORD PTR 16[rsp]
	mov	rdx, rbx
	mov	ecx, 2
	mov	rsi, -1
	mov	DWORD PTR 56[rsp], eax
	call	fb_StrCompare@PLT
	or	eax, DWORD PTR 56[rsp]
	jne	.L492
	add	r12, 2
	mov	r14d, 3
	jmp	.L371
	.p2align 4,,10
	.p2align 3
.L490:
	mov	rdi, QWORD PTR 8[rsp]
	mov	ecx, 2
	lea	rdx, .LC24[rip]
	mov	rsi, -1
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L436
.L218:
	mov	rbx, QWORD PTR 48[rsp]
	pxor	xmm0, xmm0
	xor	r8d, r8d
	mov	ecx, 3
	lea	rdx, .LC33[rip]
	mov	rsi, -1
	mov	QWORD PTR 16[rbx], 0
	mov	rdi, rbx
	movaps	XMMWORD PTR [rbx], xmm0
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR 40[rsp]
	mov	rdx, rbx
	mov	esi, 10
	call	ADDTOKEN_
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	mov	BYTE PTR 32[rsp], 1
	jmp	.L436
	.p2align 4,,10
	.p2align 3
.L491:
	mov	rbx, QWORD PTR 48[rsp]
	pxor	xmm0, xmm0
	xor	r8d, r8d
	add	r12, 1
	mov	ecx, 3
	lea	rdx, .LC33[rip]
	mov	rsi, -1
	mov	QWORD PTR 16[rbx], 0
	mov	rdi, rbx
	movaps	XMMWORD PTR [rbx], xmm0
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR 40[rsp]
	mov	rdx, rbx
	mov	esi, 10
	call	ADDTOKEN_
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	mov	BYTE PTR 32[rsp], 1
	jmp	.L371
	.p2align 4,,10
	.p2align 3
.L487:
.L222:
	lea	rax, 224[rsp]
	mov	rdx, QWORD PTR 24[rsp]
	xor	r8d, r8d
	mov	ecx, 1
	mov	rsi, -1
	mov	rdi, rax
	mov	QWORD PTR 32[rsp], rax
	call	fb_StrInit@PLT
	cmp	r15, r12
	jl	.L226
	lea	rax, .LC29[rip]
	mov	QWORD PTR 56[rsp], rbp
	lea	rbx, 256[rsp]
	mov	QWORD PTR 64[rsp], r14
	mov	rbp, rax
	jmp	.L251
	.p2align 4,,10
	.p2align 3
.L227:
	cmp	r12, r15
	jge	.L231
	mov	edx, 1
	mov	rsi, r14
	mov	rdi, r13
	call	fb_StrMid@PLT
	mov	ecx, 2
	mov	rdx, rbp
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L231
	mov	rdi, QWORD PTR 32[rsp]
	xor	r8d, r8d
	mov	ecx, 2
	mov	rdx, rbp
	mov	rsi, -1
	add	r12, 2
	call	fb_StrConcatAssign@PLT
.L232:
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	cmp	r12, r15
	jg	.L493
.L251:
	mov	edx, 1
	mov	rsi, r12
	lea	r14, 1[r12]
	mov	rdi, r13
	call	fb_StrMid@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, rbx
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	ecx, 2
	mov	rdx, rbp
	mov	rdi, rbx
	mov	rsi, -1
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L227
	mov	ecx, 2
	lea	rdx, .LC22[rip]
	mov	rsi, -1
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L228
	cmp	r12, r15
	jl	.L233
.L228:
	mov	rdi, QWORD PTR 32[rsp]
	xor	r8d, r8d
	mov	rdx, rbx
	mov	r12, r14
	mov	rcx, -1
	mov	rsi, -1
	call	fb_StrConcatAssign@PLT
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	cmp	r12, r15
	jle	.L251
	.p2align 4,,10
	.p2align 3
.L493:
	mov	r14, QWORD PTR 64[rsp]
	mov	rbp, QWORD PTR 56[rsp]
.L226:
	mov	rbx, QWORD PTR 32[rsp]
	mov	esi, 2
	mov	rdx, rbx
.L480:
	mov	rdi, QWORD PTR 40[rsp]
	call	ADDTOKEN_
	mov	rdi, rbx
	call	fb_StrDelete@PLT
.L481:
	mov	BYTE PTR 32[rsp], 0
	jmp	.L371
	.p2align 4,,10
	.p2align 3
.L231:
	mov	rdi, rbx
	mov	rbp, QWORD PTR 56[rsp]
	mov	r12, r14
	xor	r14d, r14d
	call	fb_StrDelete@PLT
	jmp	.L226
	.p2align 4,,10
	.p2align 3
.L233:
	mov	rsi, r14
	mov	edx, 1
	mov	rdi, r13
	call	fb_StrMid@PLT
	lea	r14, 288[rsp]
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdx, rax
	mov	rsi, -1
	mov	rdi, r14
	call	fb_StrInit@PLT
	mov	ecx, 2
	lea	rdx, .LC34[rip]
	mov	rdi, r14
	mov	rsi, -1
	call	fb_StrCompare@PLT
	lea	rcx, 2[r12]
	mov	QWORD PTR 72[rsp], rcx
	test	eax, eax
	je	.L234
	mov	ecx, 2
	lea	rdx, .LC35[rip]
	mov	rsi, -1
	mov	rdi, r14
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L494
	mov	ecx, 2
	lea	rdx, .LC36[rip]
	mov	rsi, -1
	mov	rdi, r14
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L495
	mov	ecx, 2
	mov	rdx, rbp
	mov	rsi, -1
	mov	rdi, r14
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L496
	mov	ecx, 2
	lea	rdx, .LC22[rip]
	mov	rsi, -1
	mov	rdi, r14
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L497
	mov	ecx, 2
	lea	rdx, .LC37[rip]
	mov	rsi, -1
	mov	rdi, r14
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L498
	mov	ecx, 2
	lea	rdx, .LC38[rip]
	mov	rsi, -1
	mov	rdi, r14
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L472
.L248:
	lea	rax, 3[r12]
	cmp	rax, r15
	jg	.L472
	mov	rsi, QWORD PTR 72[rsp]
	mov	edx, 2
	mov	rdi, r13
	add	r12, 4
	call	fb_StrMid@PLT
	lea	r10, 320[rsp]
	xor	r9d, r9d
	or	r8, -1
	mov	rdi, r10
	mov	rdx, rax
	mov	ecx, 6
	mov	eax, r9d
	rep stosd
	lea	rsi, .LC39[rip]
	mov	rdi, r10
	mov	rcx, rdx
	mov	edx, 3
	call	fb_StrConcat@PLT
	mov	rdi, rax
	call	fb_VAL@PLT
	call	nearbyint@PLT
	mov	edi, 1
	xor	eax, eax
	cvttsd2si	rsi, xmm0
	call	fb_CHR@PLT
	mov	rdi, QWORD PTR 48[rsp]
	mov	ecx, 6
	mov	rsi, QWORD PTR 32[rsp]
	mov	rdx, rax
	xor	eax, eax
	or	r8, -1
	rep stosd
	mov	rdi, QWORD PTR 48[rsp]
	mov	rcx, rdx
	or	rdx, -1
	call	fb_StrConcat@PLT
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdi, QWORD PTR 32[rsp]
	mov	rdx, rax
	call	fb_StrAssign@PLT
	jmp	.L250
	.p2align 4,,10
	.p2align 3
.L234:
	mov	rdi, QWORD PTR 32[rsp]
	xor	r8d, r8d
	mov	ecx, 2
	lea	rdx, .LC24[rip]
	mov	rsi, -1
	call	fb_StrConcatAssign@PLT
.L240:
	mov	r12, QWORD PTR 72[rsp]
.L237:
.L250:
	mov	rdi, r14
	call	fb_StrDelete@PLT
	jmp	.L232
.L494:
.L236:
	mov	rdi, QWORD PTR 32[rsp]
	xor	r8d, r8d
	mov	ecx, 2
	lea	rdx, .LC25[rip]
	mov	rsi, -1
	call	fb_StrConcatAssign@PLT
	jmp	.L240
.L492:
	mov	rdi, QWORD PTR 8[rsp]
	mov	ecx, 2
	mov	rdx, rbx
	mov	rsi, -1
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L499
	add	r12, 1
	mov	r14d, 2
	jmp	.L371
.L495:
.L239:
	mov	rdi, QWORD PTR 32[rsp]
	xor	r8d, r8d
	mov	ecx, 2
	lea	rdx, .LC28[rip]
	mov	rsi, -1
	call	fb_StrConcatAssign@PLT
	jmp	.L240
.L499:
	lea	rax, .LC29[rip]
	mov	rdi, QWORD PTR 8[rsp]
	mov	ecx, 2
	mov	rsi, -1
	mov	rdx, rax
	mov	QWORD PTR 56[rsp], rax
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L500
	add	r12, 1
	mov	r14d, 1
	jmp	.L371
.L496:
.L242:
	mov	rdi, QWORD PTR 32[rsp]
	xor	r8d, r8d
	mov	ecx, 2
	mov	rdx, rbp
	mov	rsi, -1
	call	fb_StrConcatAssign@PLT
	jmp	.L240
.L497:
.L244:
	mov	rdi, QWORD PTR 32[rsp]
	xor	r8d, r8d
	mov	ecx, 2
	lea	rdx, .LC22[rip]
	mov	rsi, -1
	call	fb_StrConcatAssign@PLT
	jmp	.L240
.L500:
	mov	rdi, QWORD PTR 8[rsp]
	mov	rsi, -1
	call	fb_StrLen@PLT
	test	rax, rax
	jne	.L501
.L263:
	mov	rdi, QWORD PTR 8[rsp]
	mov	ecx, 2
	lea	rdx, .LC40[rip]
	mov	rsi, -1
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L265
.L268:
	mov	rdi, QWORD PTR 8[rsp]
	mov	rsi, -1
	call	fb_StrLen@PLT
	test	rax, rax
	jne	.L502
.L267:
	lea	rbx, .LC46[rip]
	mov	rdi, QWORD PTR 8[rsp]
	mov	ecx, 2
	mov	rsi, -1
	mov	rdx, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L503
	lea	rbx, .LC49[rip]
	mov	rdi, QWORD PTR 8[rsp]
	mov	ecx, 2
	mov	rsi, -1
	mov	rdx, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L504
	lea	rbx, .LC50[rip]
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 2
	mov	rdx, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L505
	lea	rbx, .LC51[rip]
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 2
	mov	rdx, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L506
	lea	rbx, .LC52[rip]
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 2
	mov	rdx, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L507
	lea	rbx, .LC53[rip]
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 2
	mov	rdx, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L508
	lea	rbx, .LC30[rip]
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 2
	mov	rdx, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L509
	lea	rbx, .LC54[rip]
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 2
	mov	rdx, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L510
	lea	rbx, .LC55[rip]
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 2
	mov	rdx, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L511
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 2
	lea	rdx, .LC42[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L512
	mov	rdi, QWORD PTR 8[rsp]
	mov	ecx, 2
	lea	rdx, .LC43[rip]
	or	rsi, -1
	call	fb_StrCompare@PLT
	mov	DWORD PTR 32[rsp], eax
	test	eax, eax
	je	.L513
	mov	rdi, QWORD PTR 8[rsp]
	mov	ecx, 2
	lea	rdx, .LC58[rip]
	or	rsi, -1
	call	fb_StrCompare@PLT
	mov	DWORD PTR 32[rsp], eax
	test	eax, eax
	je	.L514
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 2
	lea	rdx, .LC21[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L515
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 2
	lea	rdx, .LC22[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L516
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 2
	lea	rdx, .LC64[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L517
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 2
	lea	rdx, .LC66[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L518
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 2
	lea	rdx, .LC68[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L352
.L353:
	mov	rdi, QWORD PTR 48[rsp]
	mov	ecx, 6
	lea	rdx, .LC68[rip]
	xor	r8d, r8d
	rep stosd
	mov	ecx, 2
.L476:
	mov	rbx, QWORD PTR 48[rsp]
	or	rsi, -1
	mov	rdi, rbx
	call	fb_StrAssign@PLT
	mov	rdx, rbx
	mov	esi, 3
.L478:
	mov	rdi, QWORD PTR 40[rsp]
	add	r12, 1
	call	ADDTOKEN_
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	jmp	.L481
.L498:
.L246:
	xor	esi, esi
	mov	edi, 1
	xor	eax, eax
	call	fb_CHR@PLT
	mov	rdi, QWORD PTR 32[rsp]
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrConcatAssign@PLT
	jmp	.L240
.L472:
	mov	rdi, QWORD PTR 32[rsp]
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdx, r14
	mov	rsi, -1
	call	fb_StrConcatAssign@PLT
	jmp	.L240
.L501:
	mov	rdi, QWORD PTR 8[rsp]
	mov	esi, 1
	call	fb_ASC@PLT
	sub	eax, 48
	cmp	eax, 9
	ja	.L263
.L264:
	lea	rax, 224[rsp]
	mov	rdx, QWORD PTR 24[rsp]
	xor	r8d, r8d
	mov	ecx, 1
	mov	rsi, -1
	mov	rdi, rax
	mov	QWORD PTR 32[rsp], rax
	call	fb_StrInit@PLT
	cmp	r15, r12
	jl	.L270
	lea	rax, 288[rsp]
	lea	rcx, 320[rsp]
	mov	QWORD PTR 80[rsp], rbp
	mov	BYTE PTR 104[rsp], 0
	lea	rbx, 256[rsp]
	mov	rbp, rax
	mov	BYTE PTR 88[rsp], 0
	mov	BYTE PTR 103[rsp], 0
	mov	QWORD PTR 64[rsp], rax
	mov	QWORD PTR 56[rsp], rcx
	mov	QWORD PTR 72[rsp], r14
	jmp	.L297
	.p2align 4,,10
	.p2align 3
.L520:
	mov	rdx, QWORD PTR 24[rsp]
	xor	r8d, r8d
	mov	ecx, 1
	mov	rdi, rbx
	mov	rsi, -1
	call	fb_StrInit@PLT
.L272:
	mov	rdi, QWORD PTR 56[rsp]
	xor	r8d, r8d
	mov	rdx, rbx
	mov	rsi, -1
	mov	rcx, -1
	call	fb_StrInit@PLT
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	mov	rsi, -1
	mov	rdi, rbp
	call	fb_StrLen@PLT
	test	rax, rax
	jne	.L273
.L277:
	lea	rdx, .LC40[rip]
	mov	ecx, 2
	mov	rsi, -1
	mov	rdi, rbp
	call	fb_StrCompare@PLT
	movzx	r8d, BYTE PTR 88[rsp]
	movzx	r9d, BYTE PTR 104[rsp]
	mov	edx, eax
	movzx	eax, BYTE PTR 103[rsp]
	xor	r8d, 1
	xor	r9d, 1
	xor	eax, 1
	and	eax, r8d
	and	eax, r9d
	mov	r14d, eax
	test	edx, edx
	jne	.L276
	test	al, al
	je	.L276
	mov	rdi, QWORD PTR 32[rsp]
	xor	r8d, r8d
	mov	rdx, rbp
	add	r12, 1
	mov	rcx, -1
	mov	rsi, -1
	call	fb_StrConcatAssign@PLT
	mov	BYTE PTR 103[rsp], 1
.L278:
	mov	rdi, QWORD PTR 56[rsp]
	call	fb_StrDelete@PLT
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	cmp	r12, r15
	jg	.L519
.L297:
	mov	edx, 1
	mov	rsi, r12
	mov	rdi, r13
	call	fb_StrMid@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, rbp
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	cmp	r12, r15
	jge	.L520
	lea	rsi, 1[r12]
	mov	rdi, r13
	mov	edx, 1
	call	fb_StrMid@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, rbx
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	jmp	.L272
.L273:
	mov	esi, 1
	mov	rdi, rbp
	call	fb_ASC@PLT
	sub	eax, 48
	cmp	eax, 9
	ja	.L277
	mov	rdi, QWORD PTR 32[rsp]
	xor	r8d, r8d
	mov	rdx, rbp
	add	r12, 1
	mov	rcx, -1
	mov	rsi, -1
	call	fb_StrConcatAssign@PLT
	jmp	.L278
.L276:
	xor	esi, esi
	mov	rdi, rbp
	mov	BYTE PTR 120[rsp], r8b
	mov	BYTE PTR 112[rsp], r9b
	call	fb_StrLcase2@PLT
	mov	ecx, 2
	lea	rdx, .LC41[rip]
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L281
	movzx	r9d, BYTE PTR 112[rsp]
	movzx	r8d, BYTE PTR 120[rsp]
	test	r9b, r8b
	je	.L281
	mov	rdi, QWORD PTR 32[rsp]
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdx, rbp
	mov	rsi, -1
	call	fb_StrConcatAssign@PLT
	lea	rax, 1[r12]
	mov	QWORD PTR 88[rsp], rax
	cmp	r15, rax
	jge	.L521
	mov	rdi, QWORD PTR 56[rsp]
	mov	r14, QWORD PTR 72[rsp]
	mov	rbp, QWORD PTR 80[rsp]
	call	fb_StrDelete@PLT
	mov	rdi, QWORD PTR 64[rsp]
	call	fb_StrDelete@PLT
	mov	r12, QWORD PTR 88[rsp]
.L270:
	mov	rbx, QWORD PTR 32[rsp]
	mov	esi, 1
	mov	rdx, rbx
	jmp	.L480
.L521:
	mov	edx, 1
	mov	rsi, rax
	mov	rdi, r13
	call	fb_StrMid@PLT
	mov	ecx, 2
	lea	rdx, .LC42[rip]
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	mov	rsi, QWORD PTR 88[rsp]
	mov	edx, 1
	mov	rdi, r13
	mov	r14d, eax
	call	fb_StrMid@PLT
	lea	rdx, .LC43[rip]
	mov	ecx, 2
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	cmp	r14d, 1
	mov	edx, eax
	sbb	eax, eax
	cmp	edx, 1
	sbb	edx, edx
	or	eax, edx
	je	.L375
	mov	rsi, QWORD PTR 88[rsp]
	mov	edx, 1
	mov	rdi, r13
	add	r12, 2
	call	fb_StrMid@PLT
	mov	r14, QWORD PTR 32[rsp]
	pxor	xmm0, xmm0
	mov	r8, -1
	mov	rcx, rax
	mov	rax, QWORD PTR 48[rsp]
	mov	rdx, -1
	mov	rsi, r14
	mov	QWORD PTR 16[rax], 0
	mov	rdi, rax
	movaps	XMMWORD PTR [rax], xmm0
	call	fb_StrConcat@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, r14
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	BYTE PTR 88[rsp], 1
	jmp	.L278
.L281:
	mov	rsi, -1
	mov	rdi, rbp
	mov	ecx, 2
	lea	rdx, .LC21[rip]
	call	fb_StrCompare@PLT
	mov	rdi, QWORD PTR 56[rsp]
	mov	rsi, -1
	mov	DWORD PTR 104[rsp], eax
	call	fb_StrLen@PLT
	test	rax, rax
	jne	.L522
.L469:
	mov	rdi, QWORD PTR 64[rsp]
	xor	esi, esi
	mov	r14, QWORD PTR 72[rsp]
	mov	rbp, QWORD PTR 80[rsp]
	call	fb_StrLcase2@PLT
	mov	ecx, 2
	lea	rdx, .LC35[rip]
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	mov	rdi, QWORD PTR 64[rsp]
	xor	esi, esi
	mov	ebx, eax
	call	fb_StrLcase2@PLT
	mov	ecx, 2
	lea	rdx, .LC44[rip]
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	mov	rdi, QWORD PTR 64[rsp]
	xor	esi, esi
	mov	DWORD PTR 72[rsp], eax
	call	fb_StrLcase2@PLT
	mov	ecx, 2
	lea	rdx, .LC45[rip]
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	cmp	ebx, 1
	mov	edx, eax
	sbb	eax, eax
	cmp	DWORD PTR 72[rsp], 1
	sbb	ecx, ecx
	or	eax, ecx
	cmp	edx, 1
	sbb	edx, edx
	or	eax, edx
	je	.L287
	mov	rbx, QWORD PTR 64[rsp]
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdi, QWORD PTR 32[rsp]
	add	r12, 1
	mov	rdx, rbx
	call	fb_StrConcatAssign@PLT
	mov	rdi, QWORD PTR 56[rsp]
	call	fb_StrDelete@PLT
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	jmp	.L270
	.p2align 4,,10
	.p2align 3
.L375:
	mov	r12, QWORD PTR 88[rsp]
	mov	BYTE PTR 88[rsp], 1
.L286:
	mov	rdi, QWORD PTR 56[rsp]
	call	fb_StrDelete@PLT
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	jmp	.L297
.L291:
	mov	esi, 1
	mov	rdi, r12
	call	fb_ASC@PLT
	mov	rdi, r12
	mov	ebx, eax
	call	fb_StrDelete@PLT
	sub	ebx, 48
	cmp	ebx, 9
	ja	.L523
	add	rbp, 1
	cmp	r15, rbp
	jge	.L289
	mov	r14, QWORD PTR 72[rsp]
	mov	r12, QWORD PTR 104[rsp]
	mov	rbp, QWORD PTR 80[rsp]
.L287:
	mov	rdi, QWORD PTR 56[rsp]
	call	fb_StrDelete@PLT
	mov	rdi, QWORD PTR 64[rsp]
	call	fb_StrDelete@PLT
	jmp	.L270
.L522:
	mov	rdi, QWORD PTR 56[rsp]
	mov	esi, 1
	call	fb_ASC@PLT
	sub	eax, 48
	cmp	eax, 9
	ja	.L469
	mov	eax, DWORD PTR 104[rsp]
	test	eax, eax
	sete	al
	test	al, r14b
	je	.L469
	lea	rax, 1[r12]
	mov	QWORD PTR 120[rsp], rax
	cmp	r15, rax
	jl	.L470
	mov	QWORD PTR 112[rsp], rbx
	mov	r14, rax
	mov	rax, rbp
	mov	QWORD PTR 104[rsp], r12
	mov	r12, QWORD PTR 48[rsp]
	mov	rbp, r14
	mov	r14, rax
.L289:
	pxor	xmm1, xmm1
	mov	edx, 1
	mov	rsi, rbp
	mov	rdi, r13
	mov	QWORD PTR 16[r12], 0
	movaps	XMMWORD PTR [r12], xmm1
	call	fb_StrMid@PLT
	xor	r8d, r8d
	mov	rdi, r12
	mov	rsi, -1
	mov	rdx, rax
	mov	rcx, -1
	call	fb_StrAssign@PLT
	mov	rsi, -1
	mov	rdi, r12
	call	fb_StrLen@PLT
	test	rax, rax
	jne	.L291
	mov	rdi, QWORD PTR 48[rsp]
	mov	rax, r14
	mov	r12, QWORD PTR 104[rsp]
	mov	r14, rbp
	mov	rbx, QWORD PTR 112[rsp]
	mov	rbp, rax
	call	fb_StrDelete@PLT
.L292:
	cmp	r15, r14
	jl	.L470
	mov	edx, 1
	mov	rsi, r14
	mov	rdi, r13
	call	fb_StrMid@PLT
	xor	esi, esi
	mov	rdi, rax
	call	fb_StrLcase2@PLT
	mov	ecx, 2
	lea	rdx, .LC35[rip]
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L470
	mov	rdi, QWORD PTR 32[rsp]
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdx, rbp
	mov	rsi, -1
	call	fb_StrConcatAssign@PLT
	mov	BYTE PTR 104[rsp], 1
	mov	r12, QWORD PTR 120[rsp]
	jmp	.L286
.L503:
.L299:
	mov	rax, QWORD PTR 48[rsp]
	pxor	xmm0, xmm0
	mov	rdx, rbx
	xor	r8d, r8d
	mov	rsi, -1
	mov	ecx, 2
	mov	QWORD PTR 16[rax], 0
	mov	rbx, rax
	mov	rdi, rax
	movaps	XMMWORD PTR [rax], xmm0
	call	fb_StrAssign@PLT
	mov	rdx, rbx
	mov	esi, 4
	jmp	.L478
.L265:
	mov	rdi, QWORD PTR 16[rsp]
	mov	rsi, -1
	call	fb_StrLen@PLT
	test	rax, rax
	je	.L268
	mov	rdi, QWORD PTR 16[rsp]
	mov	esi, 1
	call	fb_ASC@PLT
	sub	eax, 48
	cmp	eax, 9
	jbe	.L264
	jmp	.L268
.L502:
	mov	rdi, QWORD PTR 8[rsp]
	mov	esi, 1
	call	fb_ASC@PLT
	lea	edx, -65[rax]
	lea	ecx, -97[rax]
	cmp	edx, 26
	sbb	edx, edx
	cmp	ecx, 26
	sbb	ecx, ecx
	or	edx, ecx
	cmp	eax, 95
	sete	al
	movzx	eax, al
	neg	eax
	or	edx, eax
	je	.L267
	lea	rax, 288[rsp]
	mov	rdx, QWORD PTR 24[rsp]
	xor	r8d, r8d
	or	rsi, -1
	mov	ecx, 1
	mov	rdi, rax
	mov	QWORD PTR 64[rsp], rax
	call	fb_StrInit@PLT
	cmp	r15, r12
	jl	.L300
	mov	QWORD PTR 56[rsp], rbp
	mov	rbp, QWORD PTR 48[rsp]
	jmp	.L306
.L301:
	mov	rsi, -1
	mov	rdi, rbp
	call	fb_StrLen@PLT
	test	rax, rax
	jne	.L524
.L302:
	lea	rdx, .LC47[rip]
	mov	ecx, 2
	mov	rsi, -1
	mov	rdi, rbp
	call	fb_StrCompare@PLT
	cmp	eax, 1
	movsx	eax, bl
	sbb	edx, edx
	neg	eax
	or	edx, eax
	je	.L305
	mov	rdi, QWORD PTR 64[rsp]
	xor	r8d, r8d
	mov	rdx, rbp
	add	r12, 1
	mov	rcx, -1
	mov	rsi, -1
	call	fb_StrConcatAssign@PLT
	mov	ecx, 2
	lea	rdx, .LC47[rip]
	mov	rdi, rbp
	mov	rsi, -1
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L305
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	cmp	r15, r12
	jl	.L525
.L306:
	mov	edx, 1
	mov	rsi, r12
	mov	rdi, r13
	xor	ebx, ebx
	call	fb_StrMid@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, rbp
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	rsi, -1
	mov	rdi, rbp
	call	fb_StrLen@PLT
	test	rax, rax
	je	.L301
	mov	esi, 1
	mov	rdi, rbp
	call	fb_ASC@PLT
	lea	edx, -65[rax]
	lea	ecx, -97[rax]
	cmp	edx, 26
	sbb	edx, edx
	cmp	ecx, 26
	sbb	ecx, ecx
	or	edx, ecx
	cmp	eax, 95
	sete	al
	movzx	eax, al
	neg	eax
	or	edx, eax
	setne	bl
	jmp	.L301
.L524:
	mov	esi, 1
	mov	rdi, rbp
	call	fb_ASC@PLT
	sub	eax, 48
	cmp	eax, 9
	setbe	al
	or	ebx, eax
	jmp	.L302
.L305:
	mov	rdi, QWORD PTR 48[rsp]
	mov	rbp, QWORD PTR 56[rsp]
	call	fb_StrDelete@PLT
.L300:
	mov	rdi, QWORD PTR 64[rsp]
	xor	esi, esi
	call	fb_StrLcase2@PLT
	or	rsi, -1
	mov	ecx, 4
	lea	rdx, .LC48[rip]
	mov	rdi, rax
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L378
	test	BYTE PTR 32[rsp], 1
	je	.L309
	cmp	r12, r15
	jle	.L526
.L309:
	mov	rdx, QWORD PTR 64[rsp]
	mov	rdi, QWORD PTR 40[rsp]
	xor	esi, esi
	call	ADDTOKEN_
	mov	BYTE PTR 32[rsp], 0
.L307:
	mov	rdi, QWORD PTR 64[rsp]
	call	fb_StrDelete@PLT
	jmp	.L371
.L504:
.L311:
	mov	rdi, QWORD PTR 48[rsp]
	mov	ecx, 6
	mov	rdx, rbx
	xor	r8d, r8d
	mov	rbx, QWORD PTR 48[rsp]
	or	rsi, -1
	rep stosd
	mov	ecx, 2
	mov	rdi, rbx
	call	fb_StrAssign@PLT
	mov	rdx, rbx
	mov	esi, 5
	jmp	.L478
.L505:
.L313:
	mov	rdi, QWORD PTR 48[rsp]
	mov	ecx, 6
	mov	rdx, rbx
	xor	r8d, r8d
	mov	rbx, QWORD PTR 48[rsp]
	or	rsi, -1
	rep stosd
	mov	ecx, 2
	mov	rdi, rbx
	call	fb_StrAssign@PLT
	mov	rdx, rbx
	mov	esi, 13
	jmp	.L478
.L470:
	mov	r14, QWORD PTR 72[rsp]
	mov	rbp, QWORD PTR 80[rsp]
	jmp	.L287
.L519:
	mov	r14, QWORD PTR 72[rsp]
	mov	rbp, QWORD PTR 80[rsp]
	jmp	.L270
.L523:
	mov	r12, QWORD PTR 104[rsp]
	mov	rbx, QWORD PTR 112[rsp]
	xchg	rbp, r14
	jmp	.L292
.L525:
	mov	rbp, QWORD PTR 56[rsp]
	jmp	.L300
.L378:
	mov	r14d, 2
	jmp	.L307
.L526:
	mov	edx, 1
	mov	rsi, r12
	mov	rdi, r13
	call	fb_StrMid@PLT
	lea	rbx, .LC30[rip]
	or	rsi, -1
	mov	ecx, 2
	mov	rdi, rax
	mov	rdx, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L309
	mov	rdi, QWORD PTR 48[rsp]
	mov	ecx, 6
	mov	rsi, QWORD PTR 64[rsp]
	mov	r8d, 2
	or	rdx, -1
	add	r12, 1
	rep stosd
	lea	rcx, 320[rsp]
	mov	r11, rcx
	mov	ecx, 6
	mov	rdi, r11
	rep stosd
	mov	rdi, r11
	mov	rcx, rbx
	call	fb_StrConcat@PLT
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rbx, QWORD PTR 48[rsp]
	mov	rdx, rax
	mov	rdi, rbx
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR 40[rsp]
	mov	rdx, rbx
	mov	esi, 11
	call	ADDTOKEN_
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	mov	BYTE PTR 32[rsp], 0
	jmp	.L307
.L507:
.L317:
	mov	rdi, QWORD PTR 48[rsp]
	mov	ecx, 6
	mov	rdx, rbx
	xor	r8d, r8d
	mov	rbx, QWORD PTR 48[rsp]
	or	rsi, -1
	rep stosd
	mov	ecx, 2
	mov	rdi, rbx
	call	fb_StrAssign@PLT
	mov	rdx, rbx
	mov	esi, 6
	jmp	.L478
.L506:
.L315:
	mov	rdi, QWORD PTR 48[rsp]
	mov	ecx, 6
	mov	rdx, rbx
	xor	r8d, r8d
	mov	rbx, QWORD PTR 48[rsp]
	or	rsi, -1
	rep stosd
	mov	ecx, 2
	mov	rdi, rbx
	call	fb_StrAssign@PLT
	mov	rdx, rbx
	mov	esi, 14
	jmp	.L478
.L352:
	mov	rdi, QWORD PTR 8[rsp]
	mov	ecx, 2
	lea	rdx, .LC70[rip]
	or	rsi, -1
	call	fb_StrCompare@PLT
	mov	ecx, 2
	lea	rdx, .LC71[rip]
	or	rsi, -1
	test	eax, eax
	je	.L463
	mov	rdi, QWORD PTR 8[rsp]
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L527
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 2
	lea	rdx, .LC74[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L528
	mov	rdi, QWORD PTR 8[rsp]
	mov	ecx, 2
	or	rsi, -1
	add	r12, 1
	lea	rdx, .LC40[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L529
	mov	rdx, QWORD PTR 8[rsp]
	mov	rdi, QWORD PTR 40[rsp]
	mov	esi, 3
	call	ADDTOKEN_
	jmp	.L481
.L518:
.L350:
	mov	rdi, QWORD PTR 16[rsp]
	mov	rdx, rbx
	or	rsi, -1
	mov	DWORD PTR 32[rsp], eax
	mov	ecx, 2
	call	fb_StrCompare@PLT
	mov	rdi, QWORD PTR 48[rsp]
	mov	ecx, 6
	test	eax, eax
	je	.L354
	mov	eax, DWORD PTR 32[rsp]
	xor	r8d, r8d
	lea	rdx, .LC66[rip]
	rep stosd
	mov	ecx, 2
	jmp	.L476
.L529:
.L366:
	mov	rdi, QWORD PTR 48[rsp]
	mov	ecx, 6
	xor	r8d, r8d
	lea	rdx, .LC40[rip]
	rep stosd
	mov	ecx, 2
.L484:
	mov	rbx, QWORD PTR 48[rsp]
	or	rsi, -1
	mov	rdi, rbx
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR 40[rsp]
	mov	rdx, rbx
	mov	esi, 3
	call	ADDTOKEN_
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	jmp	.L481
.L528:
.L363:
	mov	rdx, rbx
	mov	rbx, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 2
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L367
	mov	rdx, QWORD PTR 56[rsp]
	or	rsi, -1
	mov	rdi, rbx
	add	r12, 1
	mov	ecx, 2
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L481
	mov	rdi, QWORD PTR 48[rsp]
	mov	ecx, 6
	xor	eax, eax
	xor	r8d, r8d
	lea	rdx, .LC74[rip]
	rep stosd
	mov	ecx, 2
	jmp	.L484
.L354:
	rep stosd
	xor	r8d, r8d
	mov	ecx, 3
	lea	rdx, .LC69[rip]
.L482:
	mov	rbx, QWORD PTR 48[rsp]
	or	rsi, -1
	mov	rdi, rbx
	call	fb_StrAssign@PLT
	mov	rdx, rbx
	mov	esi, 15
.L477:
	mov	rdi, QWORD PTR 40[rsp]
	add	r12, 2
	call	ADDTOKEN_
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	jmp	.L481
.L367:
	mov	rdi, QWORD PTR 48[rsp]
	mov	ecx, 6
	xor	r8d, r8d
	lea	rdx, .LC72[rip]
	rep stosd
	mov	ecx, 3
.L474:
	mov	rbx, QWORD PTR 48[rsp]
	or	rsi, -1
	mov	rdi, rbx
	call	fb_StrAssign@PLT
	mov	rdx, rbx
	mov	esi, 3
	jmp	.L477
.L527:
.L358:
	mov	rdi, QWORD PTR 16[rsp]
	mov	ecx, 2
	or	rsi, -1
	mov	rdx, rbx
	call	fb_StrCompare@PLT
	mov	rdi, QWORD PTR 48[rsp]
	mov	ecx, 6
	mov	r8d, 0
	test	eax, eax
	mov	eax, 0
	rep stosd
	je	.L364
	mov	ecx, 2
	lea	rdx, .LC71[rip]
	jmp	.L476
.L463:
.L356:
	mov	rdi, QWORD PTR 16[rsp]
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L367
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 2
	mov	rdx, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L530
	mov	rdi, QWORD PTR 48[rsp]
	mov	ecx, 6
	xor	eax, eax
	xor	r8d, r8d
	lea	rdx, .LC70[rip]
	rep stosd
	mov	ecx, 2
	jmp	.L476
.L364:
	mov	ecx, 3
	lea	rdx, .LC75[rip]
	jmp	.L474
.L530:
	mov	rdi, QWORD PTR 48[rsp]
	xor	eax, eax
	mov	ecx, 6
	xor	r8d, r8d
	mov	rbx, QWORD PTR 48[rsp]
	lea	rdx, .LC73[rip]
	or	rsi, -1
	add	r12, 2
	rep stosd
	mov	ecx, 3
	mov	rdi, rbx
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR 40[rsp]
	mov	rdx, rbx
	mov	esi, 3
	call	ADDTOKEN_
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	mov	BYTE PTR 32[rsp], 0
	jmp	.L371
.L517:
.L347:
	mov	rdi, QWORD PTR 16[rsp]
	mov	rdx, rbx
	or	rsi, -1
	mov	DWORD PTR 32[rsp], eax
	mov	ecx, 2
	call	fb_StrCompare@PLT
	mov	rdi, QWORD PTR 48[rsp]
	mov	ecx, 6
	test	eax, eax
	je	.L351
	mov	eax, DWORD PTR 32[rsp]
	xor	r8d, r8d
	lea	rdx, .LC64[rip]
	rep stosd
	mov	ecx, 2
	jmp	.L476
.L516:
.L344:
	mov	rdi, QWORD PTR 16[rsp]
	mov	rdx, rbx
	or	rsi, -1
	mov	DWORD PTR 32[rsp], eax
	mov	ecx, 2
	call	fb_StrCompare@PLT
	mov	rdi, QWORD PTR 48[rsp]
	mov	ecx, 6
	test	eax, eax
	je	.L348
	mov	eax, DWORD PTR 32[rsp]
	xor	r8d, r8d
	lea	rdx, .LC22[rip]
	rep stosd
	mov	ecx, 2
	jmp	.L476
.L351:
	rep stosd
	xor	r8d, r8d
	mov	ecx, 3
	lea	rdx, .LC67[rip]
	jmp	.L482
.L348:
	rep stosd
	xor	r8d, r8d
	mov	ecx, 3
	lea	rdx, .LC65[rip]
	jmp	.L482
.L515:
.L339:
	mov	rdi, QWORD PTR 16[rsp]
	mov	rdx, rbx
	or	rsi, -1
	mov	DWORD PTR 32[rsp], eax
	mov	ecx, 2
	call	fb_StrCompare@PLT
	mov	rdi, QWORD PTR 48[rsp]
	mov	ecx, 6
	test	eax, eax
	je	.L345
	mov	eax, DWORD PTR 32[rsp]
	xor	r8d, r8d
	lea	rdx, .LC21[rip]
	rep stosd
	mov	ecx, 2
	jmp	.L476
.L514:
.L334:
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 2
	lea	rdx, .LC58[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L340
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 2
	mov	rdx, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L531
	mov	rdi, QWORD PTR 48[rsp]
	mov	eax, DWORD PTR 32[rsp]
	mov	ecx, 6
	xor	r8d, r8d
	lea	rdx, .LC58[rip]
	rep stosd
	mov	ecx, 2
	jmp	.L476
.L345:
	rep stosd
	xor	r8d, r8d
	mov	ecx, 3
	lea	rdx, .LC63[rip]
	jmp	.L482
.L531:
	mov	rdi, QWORD PTR 48[rsp]
	mov	ecx, 6
	xor	r8d, r8d
	lea	rdx, .LC62[rip]
	rep stosd
	mov	ecx, 3
	jmp	.L482
.L340:
	mov	rdi, QWORD PTR 48[rsp]
	mov	ecx, 6
	xor	r8d, r8d
	lea	rdx, .LC61[rip]
	rep stosd
	mov	ecx, 3
	jmp	.L474
.L513:
.L329:
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 2
	lea	rdx, .LC43[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L335
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 2
	mov	rdx, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L532
	mov	rdi, QWORD PTR 48[rsp]
	mov	eax, DWORD PTR 32[rsp]
	mov	ecx, 6
	xor	r8d, r8d
	lea	rdx, .LC43[rip]
	rep stosd
	mov	ecx, 2
	jmp	.L476
.L512:
.L327:
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 2
	lea	rdx, .LC42[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L330
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 2
	mov	rdx, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L533
	mov	rdi, QWORD PTR 48[rsp]
	mov	ecx, 6
	xor	eax, eax
	xor	r8d, r8d
	lea	rdx, .LC42[rip]
	rep stosd
	mov	ecx, 2
	jmp	.L476
.L532:
	mov	rdi, QWORD PTR 48[rsp]
	mov	ecx, 6
	xor	r8d, r8d
	lea	rdx, .LC60[rip]
	rep stosd
	mov	ecx, 3
	jmp	.L482
.L335:
	mov	rdi, QWORD PTR 48[rsp]
	mov	ecx, 6
	xor	r8d, r8d
	lea	rdx, .LC59[rip]
	rep stosd
	mov	ecx, 3
.L483:
	mov	rbx, QWORD PTR 48[rsp]
	or	rsi, -1
	mov	rdi, rbx
	call	fb_StrAssign@PLT
	mov	rdx, rbx
	mov	esi, 16
	jmp	.L477
.L533:
	mov	rdi, QWORD PTR 48[rsp]
	mov	ecx, 6
	xor	r8d, r8d
	lea	rdx, .LC57[rip]
	rep stosd
	mov	ecx, 3
	jmp	.L482
.L330:
	mov	rdi, QWORD PTR 48[rsp]
	mov	ecx, 6
	xor	r8d, r8d
	lea	rdx, .LC56[rip]
	rep stosd
	mov	ecx, 3
	jmp	.L483
.L511:
.L325:
	mov	rdi, QWORD PTR 48[rsp]
	mov	ecx, 6
	mov	rdx, rbx
	xor	r8d, r8d
	mov	rbx, QWORD PTR 48[rsp]
	or	rsi, -1
	rep stosd
	mov	ecx, 2
	mov	rdi, rbx
	call	fb_StrAssign@PLT
	mov	rdx, rbx
	mov	esi, 9
	jmp	.L478
.L510:
.L323:
	mov	rdi, QWORD PTR 48[rsp]
	mov	ecx, 6
	mov	rdx, rbx
	xor	r8d, r8d
	mov	rbx, QWORD PTR 48[rsp]
	or	rsi, -1
	rep stosd
	mov	ecx, 2
	mov	rdi, rbx
	call	fb_StrAssign@PLT
	mov	rdx, rbx
	mov	esi, 17
	jmp	.L478
.L509:
.L321:
	mov	rdi, QWORD PTR 48[rsp]
	mov	ecx, 6
	mov	rdx, rbx
	xor	r8d, r8d
	mov	rbx, QWORD PTR 48[rsp]
	or	rsi, -1
	rep stosd
	mov	ecx, 2
	mov	rdi, rbx
	call	fb_StrAssign@PLT
	mov	rdx, rbx
	mov	esi, 8
	jmp	.L478
.L508:
.L319:
	mov	rdi, QWORD PTR 48[rsp]
	mov	ecx, 6
	mov	rdx, rbx
	xor	r8d, r8d
	mov	rbx, QWORD PTR 48[rsp]
	or	rsi, -1
	rep stosd
	mov	ecx, 2
	mov	rdi, rbx
	call	fb_StrAssign@PLT
	mov	rdx, rbx
	mov	esi, 7
	jmp	.L478
	.cfi_endproc
.LFE8:
	.size	TOKENIZE_, .-TOKENIZE_
	.p2align 4
	.globl	HASHKEY_
	.type	HASHKEY_, @function
HASHKEY_:
.LFB9:
	.cfi_startproc
	endbr64
	push	r14
	.cfi_def_cfa_offset 16
	.cfi_offset 14, -16
	mov	r14, rsi
	mov	rsi, -1
	push	r13
	.cfi_def_cfa_offset 24
	.cfi_offset 13, -24
	mov	r13, rdi
	push	r12
	.cfi_def_cfa_offset 32
	.cfi_offset 12, -32
	push	rbp
	.cfi_def_cfa_offset 40
	.cfi_offset 6, -40
	push	rbx
	.cfi_def_cfa_offset 48
	.cfi_offset 3, -48
	call	fb_StrLen@PLT
	test	rax, rax
	jle	.L537
	mov	r12, rax
	mov	ebp, 1
	mov	ebx, -2128831035
	.p2align 4,,10
	.p2align 3
.L536:
	mov	rsi, rbp
	mov	edx, 1
	mov	rdi, r13
	add	rbp, 1
	call	fb_StrMid@PLT
	mov	esi, 1
	mov	rdi, rax
	call	fb_ASC@PLT
	xor	ebx, eax
	imul	ebx, ebx, 16777619
	cmp	r12, rbp
	jge	.L536
.L535:
	mov	eax, ebx
	xor	edx, edx
	pop	rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	pop	rbp
	.cfi_def_cfa_offset 32
	div	r14d
	pop	r12
	.cfi_def_cfa_offset 24
	pop	r13
	.cfi_def_cfa_offset 16
	pop	r14
	.cfi_def_cfa_offset 8
	mov	rax, rdx
	ret
	.p2align 4,,10
	.p2align 3
.L537:
	.cfi_restore_state
	mov	ebx, -2128831035
	jmp	.L535
	.cfi_endproc
.LFE9:
	.size	HASHKEY_, .-HASHKEY_
	.p2align 4
	.globl	MAPNEW_
	.type	MAPNEW_, @function
MAPNEW_:
.LFB10:
	.cfi_startproc
	endbr64
	push	rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	mov	esi, 1
	mov	edi, 24
	call	calloc@PLT
	mov	esi, 1
	mov	edi, 3584
	movdqa	xmm0, XMMWORD PTR .LC76[rip]
	mov	rbx, rax
	movups	XMMWORD PTR 8[rax], xmm0
	call	calloc@PLT
	mov	QWORD PTR [rbx], rax
	mov	rax, rbx
	pop	rbx
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE10:
	.size	MAPNEW_, .-MAPNEW_
	.p2align 4
	.globl	MAPRESIZE_
	.type	MAPRESIZE_, @function
MAPRESIZE_:
.LFB11:
	.cfi_startproc
	endbr64
.L543:
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	mov	esi, 1
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	mov	rbp, rdi
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 40
	.cfi_def_cfa_offset 96
	mov	r13, QWORD PTR 8[rdi]
	mov	r15, QWORD PTR [rdi]
	mov	QWORD PTR 16[rdi], 0
	lea	rax, [r13+r13]
	mov	QWORD PTR 24[rsp], r15
	mov	QWORD PTR 8[rdi], rax
	mov	rdi, r13
	sal	rdi, 4
	sub	rdi, rax
	sal	rdi, 3
	call	calloc@PLT
	sub	r13, 1
	mov	QWORD PTR 0[rbp], rax
	mov	QWORD PTR [rsp], r13
	js	.L544
	xor	ebx, ebx
	jmp	.L545
.L549:
.L552:
	.p2align 4,,10
	.p2align 3
.L553:
	add	rbx, 1
	add	r15, 56
	cmp	QWORD PTR [rsp], rbx
	jl	.L544
.L545:
	cmp	BYTE PTR 48[r15], 0
	je	.L553
	mov	rax, QWORD PTR 8[rbp]
	mov	rsi, -1
	mov	rdi, r15
	mov	r14d, -2128831035
	mov	QWORD PTR 8[rsp], rax
	call	fb_StrLen@PLT
	mov	r12, rax
	test	rax, rax
	jle	.L546
	mov	r13d, 1
	.p2align 4,,10
	.p2align 3
.L547:
	mov	rsi, r13
	mov	edx, 1
	mov	rdi, r15
	add	r13, 1
	call	fb_StrMid@PLT
	mov	esi, 1
	mov	rdi, rax
	call	fb_ASC@PLT
	xor	eax, r14d
	imul	r14d, eax, 16777619
	cmp	r12, r13
	jge	.L547
.L546:
	xor	edx, edx
	mov	eax, r14d
	mov	rsi, QWORD PTR 0[rbp]
	div	DWORD PTR 8[rsp]
	lea	r12, 0[0+rdx*8]
	sub	r12, rdx
	sal	r12, 3
	cmp	BYTE PTR 48[rsi+r12], 0
	lea	r10, 48[r12]
	je	.L550
	mov	rcx, QWORD PTR 8[rbp]
	.p2align 4,,10
	.p2align 3
.L551:
	lea	rax, 1[rdx]
	cqo
	idiv	rcx
	lea	r12, 0[0+rdx*8]
	sub	r12, rdx
	sal	r12, 3
	cmp	BYTE PTR 48[rsi+r12], 0
	lea	r10, 48[r12]
	jne	.L551
.L550:
	lea	rdi, [rsi+r12]
	mov	rdx, r15
	xor	r8d, r8d
	mov	QWORD PTR 16[rsp], r10
	mov	rcx, -1
	mov	rsi, -1
	add	rbx, 1
	call	fb_StrAssign@PLT
	mov	rax, QWORD PTR 0[rbp]
	lea	r11, 24[r15]
	xor	r8d, r8d
	mov	rdx, r11
	mov	rcx, -1
	mov	QWORD PTR 8[rsp], r11
	mov	rsi, -1
	lea	rdi, 24[rax+r12]
	call	fb_StrAssign@PLT
	mov	r10, QWORD PTR 16[rsp]
	mov	rdi, r15
	xor	r8d, r8d
	mov	rax, QWORD PTR 0[rbp]
	mov	ecx, 1
	add	r15, 56
	lea	rdx, .LC23[rip]
	mov	rsi, -1
	mov	BYTE PTR [rax+r10], 1
	add	QWORD PTR 16[rbp], 1
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR 8[rsp]
	xor	r8d, r8d
	mov	ecx, 1
	lea	rdx, .LC23[rip]
	mov	rsi, -1
	call	fb_StrAssign@PLT
	cmp	QWORD PTR [rsp], rbx
	jge	.L545
.L544:
	mov	rdi, QWORD PTR 24[rsp]
	add	rsp, 40
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	jmp	free@PLT
	.cfi_endproc
.LFE11:
	.size	MAPRESIZE_, .-MAPRESIZE_
	.p2align 4
	.globl	MAPPUT_
	.type	MAPPUT_, @function
MAPPUT_:
.LFB12:
	.cfi_startproc
	endbr64
.L560:
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 24
	.cfi_def_cfa_offset 80
	mov	QWORD PTR 8[rsp], rdx
	test	rdi, rdi
	je	.L559
	mov	r15, QWORD PTR 8[rdi]
	mov	rax, QWORD PTR 16[rdi]
	mov	rbp, rdi
	mov	r12, rsi
	lea	rdx, [rax+rax*4]
	lea	rax, 0[0+r15*8]
	add	rdx, rdx
	sub	rax, r15
	cmp	rdx, rax
	jge	.L577
.L562:
	mov	rsi, -1
	mov	rdi, r12
	mov	ebx, -2128831035
	call	fb_StrLen@PLT
	mov	r14, rax
	test	rax, rax
	jle	.L563
	mov	r13d, 1
	.p2align 4,,10
	.p2align 3
.L564:
	mov	rsi, r13
	mov	edx, 1
	mov	rdi, r12
	add	r13, 1
	call	fb_StrMid@PLT
	mov	esi, 1
	mov	rdi, rax
	call	fb_ASC@PLT
	xor	ebx, eax
	imul	ebx, ebx, 16777619
	cmp	r14, r13
	jge	.L564
.L563:
	mov	eax, ebx
	xor	edx, edx
	div	r15d
	jmp	.L576
	.p2align 4,,10
	.p2align 3
.L565:
	add	rdi, rbx
	mov	rcx, -1
	mov	rdx, r12
	mov	rsi, -1
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L566
	lea	rax, 1[r14]
	cqo
	idiv	QWORD PTR 8[rbp]
.L576:
	mov	rdi, QWORD PTR 0[rbp]
	lea	rbx, 0[0+rdx*8]
	mov	r14, rdx
	sub	rbx, rdx
	sal	rbx, 3
	cmp	BYTE PTR 48[rdi+rbx], 0
	lea	r15, 48[rbx]
	jne	.L565
	add	rdi, rbx
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdx, r12
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	rax, QWORD PTR 0[rbp]
	xor	r8d, r8d
	mov	rdx, QWORD PTR 8[rsp]
	mov	rcx, -1
	mov	rsi, -1
	lea	rdi, 24[rax+rbx]
	call	fb_StrAssign@PLT
	mov	rax, QWORD PTR 0[rbp]
	mov	BYTE PTR [rax+r15], 1
	add	QWORD PTR 16[rbp], 1
.L561:
.L559:
	add	rsp, 24
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L577:
	.cfi_restore_state
	call	MAPRESIZE_
	mov	r15, QWORD PTR 8[rbp]
	jmp	.L562
	.p2align 4,,10
	.p2align 3
.L566:
	mov	rax, QWORD PTR 0[rbp]
	mov	rdx, QWORD PTR 8[rsp]
	add	rsp, 24
	.cfi_def_cfa_offset 56
	xor	r8d, r8d
	mov	rcx, -1
	mov	rsi, -1
	lea	rdi, 24[rax+rbx]
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	jmp	fb_StrAssign@PLT
	.cfi_endproc
.LFE12:
	.size	MAPPUT_, .-MAPPUT_
	.p2align 4
	.globl	MAPGET_
	.type	MAPGET_, @function
MAPGET_:
.LFB13:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	pxor	xmm0, xmm0
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 56
	.cfi_def_cfa_offset 112
	mov	r14, QWORD PTR 8[rdi]
	cmp	rdi, 1
	lea	rax, 16[rsp]
	sbb	edx, edx
	movaps	XMMWORD PTR 16[rsp], xmm0
	mov	QWORD PTR 8[rsp], rax
	xor	eax, eax
	test	r14, r14
	mov	QWORD PTR 32[rsp], 0
	setle	al
	neg	eax
	or	edx, eax
	jne	.L584
	mov	rbp, rsi
	mov	rbx, rdi
	mov	rsi, -1
	mov	r12d, -2128831035
	mov	rdi, rbp
	call	fb_StrLen@PLT
	mov	r15, rax
	test	rax, rax
	jle	.L580
	mov	r13d, 1
	.p2align 4,,10
	.p2align 3
.L581:
	mov	rsi, r13
	mov	edx, 1
	mov	rdi, rbp
	add	r13, 1
	call	fb_StrMid@PLT
	mov	esi, 1
	mov	rdi, rax
	call	fb_ASC@PLT
	xor	r12d, eax
	imul	r12d, r12d, 16777619
	cmp	r15, r13
	jge	.L581
.L580:
	mov	eax, r12d
	xor	edx, edx
	div	r14d
	mov	r12, rdx
	mov	r14, rdx
	jmp	.L582
	.p2align 4,,10
	.p2align 3
.L590:
	add	rdi, r15
	mov	rcx, -1
	mov	rdx, rbp
	mov	rsi, -1
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L585
	lea	rax, 1[r14]
	cqo
	idiv	QWORD PTR 8[rbx]
	mov	r14, rdx
	cmp	rdx, r12
	je	.L584
.L582:
	mov	rdi, QWORD PTR [rbx]
	lea	rcx, 0[0+r14*8]
	sub	rcx, r14
	cmp	BYTE PTR 48[rdi+rcx*8], 0
	lea	r15, 0[0+rcx*8]
	jne	.L590
.L584:
	mov	rdi, QWORD PTR 8[rsp]
	xor	r8d, r8d
	mov	ecx, 1
	lea	rdx, .LC23[rip]
	mov	rsi, -1
	call	fb_StrInit@PLT
.L583:
	mov	rdi, QWORD PTR 8[rsp]
	call	fb_StrAllocTempResult@PLT
	add	rsp, 56
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L585:
	.cfi_restore_state
	mov	rax, QWORD PTR [rbx]
	mov	rdi, QWORD PTR 8[rsp]
	xor	r8d, r8d
	mov	rcx, -1
	mov	rsi, -1
	lea	rdx, 24[rax+r15]
	call	fb_StrInit@PLT
	jmp	.L583
	.cfi_endproc
.LFE13:
	.size	MAPGET_, .-MAPGET_
	.p2align 4
	.globl	MAPHASKEY_
	.type	MAPHASKEY_, @function
MAPHASKEY_:
.LFB14:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 8
	.cfi_def_cfa_offset 64
	mov	r14, QWORD PTR 8[rdi]
	cmp	rdi, 1
	sbb	edx, edx
	xor	eax, eax
	test	r14, r14
	setle	al
	neg	eax
	or	edx, eax
	je	.L602
.L592:
	add	rsp, 8
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	xor	eax, eax
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L602:
	.cfi_restore_state
	mov	r12, rsi
	mov	rbp, rdi
	mov	rsi, -1
	mov	ebx, -2128831035
	mov	rdi, r12
	call	fb_StrLen@PLT
	mov	r13, rax
	test	rax, rax
	jle	.L593
	mov	r15d, 1
	.p2align 4,,10
	.p2align 3
.L594:
	mov	rsi, r15
	mov	edx, 1
	mov	rdi, r12
	add	r15, 1
	call	fb_StrMid@PLT
	mov	esi, 1
	mov	rdi, rax
	call	fb_ASC@PLT
	xor	ebx, eax
	imul	ebx, ebx, 16777619
	cmp	r13, r15
	jge	.L594
.L593:
	mov	eax, ebx
	xor	edx, edx
	div	r14d
	mov	r13, rdx
	mov	rbx, rdx
	jmp	.L595
	.p2align 4,,10
	.p2align 3
.L603:
	add	rdi, rax
	mov	rcx, -1
	mov	rdx, r12
	mov	rsi, -1
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L598
	lea	rax, 1[rbx]
	cqo
	idiv	QWORD PTR 8[rbp]
	mov	rbx, rdx
	cmp	rdx, r13
	je	.L592
.L595:
	mov	rdi, QWORD PTR 0[rbp]
	lea	rcx, 0[0+rbx*8]
	sub	rcx, rbx
	cmp	BYTE PTR 48[rdi+rcx*8], 0
	lea	rax, 0[0+rcx*8]
	jne	.L603
	jmp	.L592
	.p2align 4,,10
	.p2align 3
.L598:
.L596:
	add	rsp, 8
	.cfi_def_cfa_offset 56
	mov	eax, 1
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE14:
	.size	MAPHASKEY_, .-MAPHASKEY_
	.p2align 4
	.globl	MAPDELETE_
	.type	MAPDELETE_, @function
MAPDELETE_:
.LFB15:
	.cfi_startproc
	endbr64
.L605:
	test	rdi, rdi
	je	.L604
	push	r14
	.cfi_def_cfa_offset 16
	.cfi_offset 14, -16
	push	r13
	.cfi_def_cfa_offset 24
	.cfi_offset 13, -24
	push	r12
	.cfi_def_cfa_offset 32
	.cfi_offset 12, -32
	push	rbp
	.cfi_def_cfa_offset 40
	.cfi_offset 6, -40
	mov	rbp, rdi
	push	rbx
	.cfi_def_cfa_offset 48
	.cfi_offset 3, -48
	mov	rdi, QWORD PTR [rdi]
	test	rdi, rdi
	je	.L611
	mov	r13, QWORD PTR 8[rbp]
	sub	r13, 1
	js	.L608
	xor	ebx, ebx
	xor	r14d, r14d
	lea	r12, .LC23[rip]
	.p2align 4,,10
	.p2align 3
.L610:
	add	rdi, rbx
	xor	r8d, r8d
	mov	ecx, 1
	mov	rdx, r12
	mov	rsi, -1
	add	r14, 1
	call	fb_StrAssign@PLT
	mov	rax, QWORD PTR 0[rbp]
	xor	r8d, r8d
	mov	rdx, r12
	mov	ecx, 1
	mov	rsi, -1
	lea	rdi, 24[rax+rbx]
	add	rbx, 56
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR 0[rbp]
	cmp	r13, r14
	jge	.L610
.L608:
	call	free@PLT
.L607:
.L611:
	pop	rbx
	.cfi_restore 3
	.cfi_def_cfa_offset 40
	mov	rdi, rbp
	pop	rbp
	.cfi_restore 6
	.cfi_def_cfa_offset 32
	pop	r12
	.cfi_restore 12
	.cfi_def_cfa_offset 24
	pop	r13
	.cfi_restore 13
	.cfi_def_cfa_offset 16
	pop	r14
	.cfi_restore 14
	.cfi_def_cfa_offset 8
	jmp	free@PLT
.L606:
	.p2align 4,,10
	.p2align 3
.L604:
	ret
	.cfi_endproc
.LFE15:
	.size	MAPDELETE_, .-MAPDELETE_
	.p2align 4
	.globl	ARRAYFREEDATA_
	.type	ARRAYFREEDATA_, @function
ARRAYFREEDATA_:
.LFB16:
	.cfi_startproc
	endbr64
.L619:
	test	rdi, rdi
	je	.L643
	push	r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	mov	edx, 1
	push	r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	mov	r12d, 1
	push	rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	mov	rbp, rdi
	push	rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	sub	rsp, 8
	.cfi_def_cfa_offset 48
	mov	rax, QWORD PTR 48[rdi]
	add	rax, 1
	sub	rax, QWORD PTR 40[rdi]
	cmp	QWORD PTR 32[rdi], 2
	je	.L646
.L622:
	xor	ecx, ecx
	test	rax, rax
	mov	rdi, QWORD PTR 80[rbp]
	setg	cl
	test	ecx, edx
	je	.L647
.L623:
	test	rdi, rdi
	je	.L628
	imul	r12, rax
	sub	r12, 1
	js	.L625
	xor	ebx, ebx
	lea	r13, .LC23[rip]
	.p2align 4,,10
	.p2align 3
.L627:
	lea	rax, [rbx+rbx*2]
	xor	r8d, r8d
	mov	ecx, 1
	mov	rdx, r13
	lea	rdi, [rdi+rax*8]
	mov	rsi, -1
	add	rbx, 1
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR 80[rbp]
	cmp	r12, rbx
	jge	.L627
.L625:
	call	free@PLT
	mov	QWORD PTR 80[rbp], 0
.L624:
.L628:
	mov	rdi, QWORD PTR 72[rbp]
	test	rdi, rdi
	je	.L618
	call	free@PLT
	mov	QWORD PTR 72[rbp], 0
.L621:
.L630:
.L631:
.L618:
	add	rsp, 8
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	pop	rbx
	.cfi_def_cfa_offset 32
	pop	rbp
	.cfi_def_cfa_offset 24
	pop	r12
	.cfi_def_cfa_offset 16
	pop	r13
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L647:
	.cfi_restore_state
	test	rdi, rdi
	jne	.L625
	jmp	.L628
	.p2align 4,,10
	.p2align 3
.L646:
	mov	rsi, QWORD PTR 64[rdi]
	lea	r12, 1[rsi]
	sub	r12, QWORD PTR 56[rdi]
	mov	rdi, QWORD PTR 80[rbp]
	test	r12, r12
	setg	dl
	xor	ecx, ecx
	test	rax, rax
	setg	cl
	test	ecx, edx
	jne	.L623
	jmp	.L647
	.p2align 4,,10
	.p2align 3
.L643:
	.cfi_def_cfa_offset 8
	.cfi_restore 3
	.cfi_restore 6
	.cfi_restore 12
	.cfi_restore 13
	ret
	.cfi_endproc
.LFE16:
	.size	ARRAYFREEDATA_, .-ARRAYFREEDATA_
	.section	.rodata.str1.8
	.align 8
.LC77:
	.string	"Array not dimensioned in ERASE: "
	.text
	.p2align 4
	.type	ARRAYERASE_.part.0, @function
ARRAYERASE_.part.0:
.LFB272:
	.cfi_startproc
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	mov	r14, rsi
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	mov	rbp, rdi
	mov	rdi, rsi
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 56
	.cfi_def_cfa_offset 112
	call	fb_TRIM@PLT
	xor	esi, esi
	lea	r13, 16[rsp]
	mov	rdi, rax
	call	fb_StrLcase2@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, r13
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	r12, QWORD PTR 0[rbp]
	sub	r12, 1
	js	.L650
	xor	r15d, r15d
	xor	ebx, ebx
	jmp	.L649
	.p2align 4,,10
	.p2align 3
.L654:
	add	rbx, 1
	add	r15, 88
	cmp	r12, rbx
	jl	.L650
.L649:
	mov	rdi, QWORD PTR 16[rbp]
	add	rdi, r15
	call	fb_TRIM@PLT
	xor	esi, esi
	mov	rdi, rax
	call	fb_StrLcase2@PLT
	mov	rcx, -1
	mov	rdx, r13
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L654
	mov	rdi, QWORD PTR 16[rbp]
	add	rdi, r15
	call	ARRAYFREEDATA_
	mov	rdi, QWORD PTR 16[rbp]
	xor	r8d, r8d
	mov	ecx, 1
	lea	rdx, .LC23[rip]
	mov	rsi, -1
	add	rdi, r15
	call	fb_StrAssign@PLT
	mov	rax, QWORD PTR 0[rbp]
	lea	rcx, -2[rax]
	mov	QWORD PTR 8[rsp], rcx
	cmp	rbx, rcx
	jg	.L651
	lea	rax, [rbx+rbx*4]
	lea	rax, [rbx+rax*2]
	lea	r15, 88[0+rax*8]
	.p2align 4,,10
	.p2align 3
.L652:
	mov	rax, QWORD PTR 16[rbp]
	xor	r8d, r8d
	add	rbx, 1
	mov	rcx, -1
	mov	rsi, -1
	lea	r14, [rax+r15]
	lea	r12, -88[rax+r15]
	add	r15, 88
	mov	rdx, r14
	mov	rdi, r12
	call	fb_StrAssign@PLT
	movzx	eax, BYTE PTR 24[r14]
	mov	BYTE PTR 24[r12], al
	movdqu	xmm0, XMMWORD PTR 48[r14]
	movdqu	xmm1, XMMWORD PTR 32[r14]
	movups	XMMWORD PTR 48[r12], xmm0
	movups	XMMWORD PTR 32[r12], xmm1
	mov	rax, QWORD PTR 64[r14]
	mov	QWORD PTR 64[r12], rax
	movdqu	xmm2, XMMWORD PTR 72[r14]
	movups	XMMWORD PTR 72[r12], xmm2
	cmp	QWORD PTR 8[rsp], rbx
	jge	.L652
	mov	rax, QWORD PTR 0[rbp]
.L651:
	lea	rdx, [rax+rax*4]
	xor	r8d, r8d
	mov	ecx, 1
	mov	rsi, -1
	lea	rdx, [rax+rdx*2]
	mov	rax, QWORD PTR 16[rbp]
	lea	rdi, -88[rax+rdx*8]
	lea	rdx, .LC23[rip]
	call	fb_StrAssign@PLT
	mov	rax, QWORD PTR 0[rbp]
	mov	rdi, r13
	lea	rdx, [rax+rax*4]
	lea	rax, [rax+rdx*2]
	mov	rdx, QWORD PTR 16[rbp]
	lea	rax, [rdx+rax*8]
	mov	QWORD PTR -16[rax], 0
	mov	rax, QWORD PTR 0[rbp]
	mov	rcx, QWORD PTR 16[rbp]
	lea	rdx, [rax+rax*4]
	lea	rax, [rax+rdx*2]
	lea	rax, [rcx+rax*8]
	mov	QWORD PTR -8[rax], 0
	sub	QWORD PTR 0[rbp], 1
	call	fb_StrDelete@PLT
	add	rsp, 56
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L650:
	.cfi_restore_state
	mov	esi, 32
	lea	rdi, .LC77[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	rsi, r14
	mov	edx, 1
	xor	edi, edi
	call	fb_PrintString@PLT
	mov	rdi, r13
	call	fb_StrDelete@PLT
	add	rsp, 56
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
.L653:
	.cfi_endproc
.LFE272:
	.size	ARRAYERASE_.part.0, .-ARRAYERASE_.part.0
	.p2align 4
	.globl	ARRAYLISTNEW_
	.type	ARRAYLISTNEW_, @function
ARRAYLISTNEW_:
.LFB17:
	.cfi_startproc
	endbr64
	push	rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	mov	esi, 1
	mov	edi, 24
	call	calloc@PLT
	mov	esi, 1
	mov	edi, 22528
	mov	QWORD PTR 8[rax], 256
	mov	rbx, rax
	call	calloc@PLT
	mov	QWORD PTR 16[rbx], rax
	mov	rax, rbx
	pop	rbx
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE17:
	.size	ARRAYLISTNEW_, .-ARRAYLISTNEW_
	.p2align 4
	.globl	ARRAYFIND_
	.type	ARRAYFIND_, @function
ARRAYFIND_:
.LFB18:
	.cfi_startproc
	endbr64
	push	r14
	.cfi_def_cfa_offset 16
	.cfi_offset 14, -16
	push	r13
	.cfi_def_cfa_offset 24
	.cfi_offset 13, -24
	push	r12
	.cfi_def_cfa_offset 32
	.cfi_offset 12, -32
	push	rbp
	.cfi_def_cfa_offset 40
	.cfi_offset 6, -40
	push	rbx
	.cfi_def_cfa_offset 48
	.cfi_offset 3, -48
	mov	rbx, rdi
	sub	rsp, 32
	.cfi_def_cfa_offset 80
	test	rdi, rdi
	je	.L666
	mov	rdi, rsi
	mov	r12, rsp
	xor	r13d, r13d
	xor	r14d, r14d
	call	fb_TRIM@PLT
	xor	esi, esi
	mov	rdi, rax
	call	fb_StrLcase2@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, r12
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	rbp, QWORD PTR [rbx]
	sub	rbp, 1
	jns	.L667
	jmp	.L668
	.p2align 4,,10
	.p2align 3
.L670:
	add	r14, 1
	add	r13, 88
	cmp	rbp, r14
	jl	.L668
.L667:
	mov	rdi, QWORD PTR 16[rbx]
	add	rdi, r13
	call	fb_TRIM@PLT
	xor	esi, esi
	mov	rdi, rax
	call	fb_StrLcase2@PLT
	mov	rcx, -1
	mov	rdx, r12
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L670
	mov	rdi, r12
	add	r13, QWORD PTR 16[rbx]
	call	fb_StrDelete@PLT
	add	rsp, 32
	.cfi_remember_state
	.cfi_def_cfa_offset 48
	mov	rax, r13
	pop	rbx
	.cfi_def_cfa_offset 40
	pop	rbp
	.cfi_def_cfa_offset 32
	pop	r12
	.cfi_def_cfa_offset 24
	pop	r13
	.cfi_def_cfa_offset 16
	pop	r14
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L668:
	.cfi_restore_state
	mov	rdi, r12
	call	fb_StrDelete@PLT
.L666:
.L669:
	add	rsp, 32
	.cfi_def_cfa_offset 48
	xor	r13d, r13d
	pop	rbx
	.cfi_def_cfa_offset 40
	mov	rax, r13
	pop	rbp
	.cfi_def_cfa_offset 32
	pop	r12
	.cfi_def_cfa_offset 24
	pop	r13
	.cfi_def_cfa_offset 16
	pop	r14
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE18:
	.size	ARRAYFIND_, .-ARRAYFIND_
	.section	.rodata.str1.1
.LC78:
	.string	"Invalid array bounds for "
.LC79:
	.string	"Invalid 2D array bounds for "
	.text
	.p2align 4
	.globl	ARRAYCREATE_
	.type	ARRAYCREATE_, @function
ARRAYCREATE_:
.LFB19:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 104
	.cfi_def_cfa_offset 160
	mov	QWORD PTR [rsp], r9
	test	rdi, rdi
	je	.L681
	mov	r13, rdi
	mov	rdi, rsi
	mov	r15, r9
	mov	r12, rdx
	mov	rbp, rcx
	mov	rbx, r8
	lea	r14, 64[rsp]
	call	fb_TRIM@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, r14
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	esi, 1
	mov	rdi, r14
	call	fb_RIGHT@PLT
	mov	ecx, 2
	lea	rdx, .LC47[rip]
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	mov	DWORD PTR 16[rsp], eax
	cmp	r12, 1
	je	.L682
	xor	eax, eax
	cmp	rbp, rbx
	setg	al
	xor	edx, edx
	neg	eax
	cmp	QWORD PTR 160[rsp], r15
	setl	dl
	neg	edx
	or	eax, edx
	jne	.L713
.L683:
.L688:
	lea	r15, 1[rbx]
	mov	rcx, r15
	sub	rcx, rbp
	mov	QWORD PTR 8[rsp], rcx
	cmp	r12, 2
	jne	.L687
	mov	rax, QWORD PTR 160[rsp]
	mov	rsi, QWORD PTR [rsp]
	sub	rax, rsi
	add	rax, 1
	imul	rcx, rax
	mov	QWORD PTR 8[rsp], rcx
.L687:
	mov	esi, DWORD PTR 16[rsp]
	mov	rdi, r13
	test	esi, esi
	mov	rsi, r14
	sete	BYTE PTR 23[rsp]
	call	ARRAYFIND_
	mov	r15, rax
	test	rax, rax
	je	.L714
	mov	rdi, rax
	call	ARRAYFREEDATA_
	movzx	eax, BYTE PTR 23[rsp]
	mov	QWORD PTR 32[r15], r12
	mov	QWORD PTR 40[r15], rbp
	mov	BYTE PTR 24[r15], al
	mov	rax, QWORD PTR [rsp]
	mov	QWORD PTR 48[r15], rbx
	mov	QWORD PTR 56[r15], rax
	mov	rax, QWORD PTR 160[rsp]
	mov	QWORD PTR 64[r15], rax
	mov	rax, QWORD PTR 8[rsp]
	test	rax, rax
	jle	.L712
	mov	ecx, DWORD PTR 16[rsp]
	test	ecx, ecx
	je	.L693
	sal	rax, 3
	mov	esi, 1
	mov	rdi, rax
	call	calloc@PLT
	mov	QWORD PTR 72[r15], rax
	.p2align 4,,10
	.p2align 3
.L712:
	mov	rdi, r14
	call	fb_StrDelete@PLT
	mov	eax, 1
.L686:
.L680:
	add	rsp, 104
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L682:
	.cfi_restore_state
	lea	r15, 1[rbx]
	lea	rax, -1[rbp]
	sub	r15, rbp
	mov	QWORD PTR 8[rsp], r15
	cmp	rax, rbx
	jle	.L687
	mov	esi, 25
	lea	rdi, .LC78[rip]
	jmp	.L711
	.p2align 4,,10
	.p2align 3
.L714:
	mov	rdx, QWORD PTR 0[r13]
	mov	r15, QWORD PTR 8[r13]
	cmp	rdx, r15
	jge	.L690
	mov	rax, QWORD PTR 16[r13]
.L691:
.L700:
	lea	rcx, [rdx+rdx*4]
	xor	r8d, r8d
	mov	rsi, -1
	lea	rdx, [rdx+rcx*2]
	mov	rcx, -1
	lea	r9, [rax+rdx*8]
	mov	rdx, r14
	mov	rdi, r9
	mov	QWORD PTR 24[rsp], r9
	call	fb_StrAssign@PLT
	mov	r9, QWORD PTR 24[rsp]
	movzx	eax, BYTE PTR 23[rsp]
	pxor	xmm0, xmm0
	mov	BYTE PTR 24[r9], al
	mov	rax, QWORD PTR [rsp]
	mov	QWORD PTR 32[r9], r12
	mov	QWORD PTR 56[r9], rax
	mov	rax, QWORD PTR 160[rsp]
	mov	QWORD PTR 40[r9], rbp
	mov	QWORD PTR 64[r9], rax
	mov	rax, QWORD PTR 8[rsp]
	mov	QWORD PTR 48[r9], rbx
	movups	XMMWORD PTR 72[r9], xmm0
	test	rax, rax
	jle	.L704
	mov	edx, DWORD PTR 16[rsp]
	mov	QWORD PTR [rsp], r9
	test	edx, edx
	je	.L702
	sal	rax, 3
	mov	esi, 1
	mov	rdi, rax
	call	calloc@PLT
	mov	r9, QWORD PTR [rsp]
	mov	QWORD PTR 72[r9], rax
.L701:
.L703:
.L704:
	add	QWORD PTR 0[r13], 1
	jmp	.L712
	.p2align 4,,10
	.p2align 3
.L713:
	mov	esi, 28
	lea	rdi, .LC79[rip]
.L711:
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	xor	edi, edi
	mov	edx, 1
	mov	rsi, r14
	call	fb_PrintString@PLT
	mov	rdi, r14
	call	fb_StrDelete@PLT
.L681:
	xor	eax, eax
	jmp	.L680
	.p2align 4,,10
	.p2align 3
.L693:
.L692:
.L694:
.L695:
	lea	rdi, [rax+rax*2]
	mov	esi, 1
	sal	rdi, 3
	call	calloc@PLT
	mov	QWORD PTR 80[r15], rax
	jmp	.L712
	.p2align 4,,10
	.p2align 3
.L702:
	lea	rdi, [rax+rax*2]
	mov	esi, 1
	sal	rdi, 3
	call	calloc@PLT
	mov	r9, QWORD PTR [rsp]
	mov	QWORD PTR 80[r9], rax
	jmp	.L704
	.p2align 4,,10
	.p2align 3
.L690:
	lea	rax, [r15+r15]
	mov	esi, 1
	lea	rdx, [rax+r15*8]
	mov	QWORD PTR 8[r13], rax
	lea	rdi, [rax+rdx*2]
	sal	rdi, 3
	call	calloc@PLT
	sub	r15, 1
	mov	rcx, r15
	js	.L699
	mov	QWORD PTR 24[rsp], rax
	xor	r10d, r10d
	xor	r15d, r15d
	mov	QWORD PTR 56[rsp], r14
	mov	QWORD PTR 32[rsp], r12
	mov	r12, rcx
	mov	QWORD PTR 40[rsp], rbp
	mov	rbp, rax
	mov	QWORD PTR 48[rsp], rbx
	mov	rbx, r10
	.p2align 4,,10
	.p2align 3
.L698:
	mov	r14, QWORD PTR 16[r13]
	mov	rdi, rbp
	xor	r8d, r8d
	add	rbx, 1
	mov	rcx, -1
	mov	rsi, -1
	add	rbp, 88
	add	r14, r15
	mov	rdx, r14
	call	fb_StrAssign@PLT
	movzx	eax, BYTE PTR 24[r14]
	mov	rdi, QWORD PTR 16[r13]
	xor	r8d, r8d
	mov	ecx, 1
	lea	rdx, .LC23[rip]
	mov	rsi, -1
	mov	BYTE PTR -64[rbp], al
	mov	rax, QWORD PTR 32[r14]
	add	rdi, r15
	add	r15, 88
	mov	QWORD PTR -56[rbp], rax
	mov	rax, QWORD PTR 40[r14]
	mov	QWORD PTR -48[rbp], rax
	mov	rax, QWORD PTR 48[r14]
	mov	QWORD PTR -40[rbp], rax
	mov	rax, QWORD PTR 56[r14]
	mov	QWORD PTR -32[rbp], rax
	mov	rax, QWORD PTR 64[r14]
	mov	QWORD PTR -24[rbp], rax
	mov	rax, QWORD PTR 72[r14]
	mov	QWORD PTR -16[rbp], rax
	mov	rax, QWORD PTR 80[r14]
	mov	QWORD PTR -8[rbp], rax
	call	fb_StrAssign@PLT
	cmp	r12, rbx
	jge	.L698
	mov	rax, QWORD PTR 24[rsp]
	mov	r12, QWORD PTR 32[rsp]
	mov	rbp, QWORD PTR 40[rsp]
	mov	rbx, QWORD PTR 48[rsp]
	mov	r14, QWORD PTR 56[rsp]
.L699:
	mov	rdi, QWORD PTR 16[r13]
	mov	QWORD PTR 24[rsp], rax
	call	free@PLT
	mov	rax, QWORD PTR 24[rsp]
	mov	rdx, QWORD PTR 0[r13]
	mov	QWORD PTR 16[r13], rax
	jmp	.L700
	.cfi_endproc
.LFE19:
	.size	ARRAYCREATE_, .-ARRAYCREATE_
	.section	.rodata.str1.8
	.align 8
.LC80:
	.string	"Illegal function call (negative array size): "
	.align 8
.LC81:
	.string	"Cannot change dimensions with REDIM PRESERVE: "
	.align 8
.LC82:
	.string	"Invalid bounds in REDIM PRESERVE: "
	.text
	.p2align 4
	.globl	ARRAYREDIM_
	.type	ARRAYREDIM_, @function
ARRAYREDIM_:
.LFB20:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	mov	rax, r9
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	mov	r14d, edx
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	mov	rbp, rsi
	mov	rsi, r8
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	mov	rbx, rcx
	sub	rsp, 72
	.cfi_def_cfa_offset 128
	cmp	rcx, 2
	sete	cl
	shr	rax, 63
	and	eax, ecx
	sar	rsi, 63
	mov	BYTE PTR 8[rsp], cl
	neg	eax
	or	eax, esi
	jne	.L716
	mov	rsi, rbp
	mov	r13, rdi
	mov	r12, r8
	mov	r15, r9
	call	ARRAYFIND_
	movzx	ecx, BYTE PTR 8[rsp]
	test	rax, rax
	mov	rdx, rax
	je	.L772
	mov	rsi, QWORD PTR 40[rax]
	xor	r9d, r9d
	cmp	rbx, 2
	jne	.L720
	mov	r9, QWORD PTR 56[rax]
.L720:
	test	r14b, r14b
	je	.L723
	cmp	QWORD PTR 32[rdx], rbx
	jne	.L773
	xor	eax, eax
	cmp	r12, rsi
	setl	al
	xor	edi, edi
	neg	eax
	cmp	r9, r15
	setg	dil
	neg	edi
	or	eax, edi
	test	cl, cl
	mov	ecx, 0
	cmove	eax, ecx
	lea	rcx, -1[rsi]
	cmp	rcx, r12
	setg	dil
	xor	ecx, ecx
	cmp	rbx, 1
	sete	cl
	and	ecx, edi
	neg	ecx
	or	eax, ecx
	jne	.L774
	mov	rax, QWORD PTR 48[rdx]
	lea	r14, 1[r12]
	sub	r14, rsi
	lea	r13, 1[rax]
	sub	r13, rsi
	cmp	rbx, 2
	je	.L775
	mov	rcx, r14
	mov	r8d, 1
	mov	ebx, 1
.L728:
	cmp	BYTE PTR 24[rdx], 0
	je	.L776
	mov	QWORD PTR 8[rsp], r8
	xor	eax, eax
	test	rcx, rcx
	jg	.L777
.L739:
	mov	rdi, rdx
	mov	QWORD PTR 16[rsp], rax
	mov	QWORD PTR 8[rsp], rdx
	call	ARRAYFREEDATA_
	mov	rdx, QWORD PTR 8[rsp]
	mov	rax, QWORD PTR 16[rsp]
	mov	QWORD PTR 80[rdx], rax
.L740:
.L722:
	mov	QWORD PTR 48[rdx], r12
	mov	eax, 1
	mov	QWORD PTR 64[rdx], r15
	jmp	.L715
	.p2align 4,,10
	.p2align 3
.L716:
	mov	esi, 45
	lea	rdi, .LC80[rip]
.L770:
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	edx, 1
	mov	rsi, rbp
	xor	edi, edi
	call	fb_PrintString@PLT
	xor	eax, eax
.L715:
	add	rsp, 72
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L773:
	.cfi_restore_state
	mov	esi, 46
	lea	rdi, .LC81[rip]
	jmp	.L770
	.p2align 4,,10
	.p2align 3
.L772:
	sub	rsp, 8
	.cfi_def_cfa_offset 136
	xor	r9d, r9d
	mov	r8, r12
	xor	ecx, ecx
	push	r15
	.cfi_def_cfa_offset 144
.L771:
	mov	rdx, rbx
	mov	rsi, rbp
	mov	rdi, r13
	call	ARRAYCREATE_
	pop	rdx
	.cfi_def_cfa_offset 136
	pop	rcx
	.cfi_def_cfa_offset 128
	add	rsp, 72
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L723:
	.cfi_restore_state
	sub	rsp, 8
	.cfi_remember_state
	.cfi_def_cfa_offset 136
	mov	r8, r12
	mov	rcx, rsi
	push	r15
	.cfi_def_cfa_offset 144
	jmp	.L771
	.p2align 4,,10
	.p2align 3
.L776:
	.cfi_restore_state
	xor	ebp, ebp
	test	rcx, rcx
	jg	.L778
.L731:
.L745:
.L746:
	mov	rdi, rdx
	mov	QWORD PTR 8[rsp], rdx
	call	ARRAYFREEDATA_
	mov	rdx, QWORD PTR 8[rsp]
	mov	QWORD PTR 72[rdx], rbp
	jmp	.L740
	.p2align 4,,10
	.p2align 3
.L774:
	mov	esi, 34
	lea	rdi, .LC82[rip]
	jmp	.L770
	.p2align 4,,10
	.p2align 3
.L775:
	mov	rax, QWORD PTR 64[rdx]
	lea	rbx, 1[r15]
	sub	rbx, r9
	lea	r8, 1[rax]
	mov	rcx, rbx
	imul	rcx, r14
	sub	r8, r9
	jmp	.L728
	.p2align 4,,10
	.p2align 3
.L777:
	lea	rdi, [rcx+rcx*2]
	mov	esi, 1
	mov	QWORD PTR 16[rsp], rdx
	sal	rdi, 3
	call	calloc@PLT
	mov	rdx, QWORD PTR 16[rsp]
	cmp	QWORD PTR 80[rdx], 0
	setne	cl
	xor	esi, esi
	test	rax, rax
	setne	sil
	test	esi, ecx
	je	.L739
	mov	r8, QWORD PTR 8[rsp]
	cmp	rbx, r8
	mov	rbp, r8
	cmovle	rbp, rbx
	cmp	r13, r14
	cmovg	r13, r14
	sub	r13, 1
	mov	QWORD PTR 16[rsp], r13
	js	.L739
	sub	rbp, 1
	js	.L739
	sub	rbx, r8
	mov	QWORD PTR 32[rsp], r8
	xor	r13d, r13d
	lea	r14, [rbx+rbx*2]
	mov	QWORD PTR 56[rsp], r15
	lea	rbx, 0[0+r14*8]
	mov	QWORD PTR 40[rsp], rax
	mov	QWORD PTR 24[rsp], rbx
	mov	rbx, rax
	mov	rax, r13
	mov	QWORD PTR 48[rsp], r12
	mov	r12, rdx
	.p2align 4,,10
	.p2align 3
.L736:
	lea	r9, 0[r13+r13*2]
	xor	r15d, r15d
	mov	QWORD PTR 8[rsp], r13
	lea	r14, 0[0+r9*8]
	mov	r13, r15
	mov	r15, rax
	.p2align 4,,10
	.p2align 3
.L737:
	mov	rdx, QWORD PTR 80[r12]
	lea	rdi, [rbx+r14]
	xor	r8d, r8d
	add	r13, 1
	mov	rcx, -1
	mov	rsi, -1
	add	rdx, r14
	add	r14, 24
	call	fb_StrAssign@PLT
	cmp	rbp, r13
	jge	.L737
	mov	rcx, QWORD PTR 32[rsp]
	mov	r13, QWORD PTR 8[rsp]
	mov	rax, r15
	add	rax, 1
	add	r13, rcx
	mov	rcx, QWORD PTR 24[rsp]
	add	rbx, rcx
	cmp	QWORD PTR 16[rsp], rax
	jge	.L736
.L733:
.L738:
	mov	rdx, r12
	mov	rax, QWORD PTR 40[rsp]
	mov	r12, QWORD PTR 48[rsp]
	mov	r15, QWORD PTR 56[rsp]
	jmp	.L739
	.p2align 4,,10
	.p2align 3
.L778:
	lea	rdi, 0[0+rcx*8]
	mov	esi, 1
	mov	QWORD PTR 16[rsp], rdx
	mov	QWORD PTR 8[rsp], r8
	call	calloc@PLT
	mov	rdx, QWORD PTR 16[rsp]
	mov	rbp, rax
	cmp	QWORD PTR 72[rdx], 0
	setne	al
	xor	ecx, ecx
	test	rbp, rbp
	setne	cl
	test	ecx, eax
	je	.L746
	mov	r8, QWORD PTR 8[rsp]
	cmp	rbx, r8
	mov	rsi, r8
	cmovle	rsi, rbx
	cmp	r13, r14
	cmovg	r13, r14
	sub	r13, 1
	js	.L746
	mov	rax, rsi
	sub	rax, 1
	js	.L746
	mov	r11, r8
	mov	rdi, rbp
	sal	rsi, 3
	xor	r10d, r10d
	neg	r11
	xor	r9d, r9d
	sal	r11, 3
	lea	rbx, [r11+rbx*8]
	.p2align 4,,10
	.p2align 3
.L743:
	lea	rax, 0[0+r10*8]
	.p2align 4,,10
	.p2align 3
.L744:
	mov	rcx, QWORD PTR 72[rdx]
	movsd	xmm0, QWORD PTR [rcx+rax]
	movsd	QWORD PTR [rdi+rax], xmm0
	add	rax, 8
	cmp	rsi, rax
	jne	.L744
	add	r9, 1
	add	r10, r8
	add	rdi, rbx
	sub	rsi, r11
	cmp	r13, r9
	jge	.L743
	jmp	.L746
	.cfi_endproc
.LFE20:
	.size	ARRAYREDIM_, .-ARRAYREDIM_
	.p2align 4
	.globl	ARRAYINSERTAT_
	.type	ARRAYINSERTAT_, @function
ARRAYINSERTAT_:
.LFB21:
	.cfi_startproc
	endbr64
.L780:
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	xor	eax, eax
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 40
	.cfi_def_cfa_offset 96
	cmp	QWORD PTR 32[rdi], 1
	setne	al
	mov	QWORD PTR 16[rsp], rdx
	neg	eax
	cmp	rdi, 1
	movsd	QWORD PTR 24[rsp], xmm0
	sbb	edx, edx
	or	eax, edx
	jne	.L779
	mov	rbx, rsi
	mov	rsi, QWORD PTR 48[rdi]
	mov	rax, QWORD PTR 40[rdi]
	mov	edx, 0
	mov	rbp, rdi
	lea	r12, 1[rsi]
	sub	r12, rax
	cmovs	r12, rdx
	sub	rbx, rax
	mov	eax, 0
	cmovs	rbx, rax
	lea	rax, 1[r12]
	cmp	rbx, r12
	mov	QWORD PTR 8[rsp], rax
	cmovg	rbx, r12
	cmp	BYTE PTR 24[rdi], 0
	lea	rcx, -1[rbx]
	jne	.L782
	lea	rdi, 0[0+rax*8]
	mov	esi, 1
	mov	QWORD PTR 16[rsp], rcx
	call	calloc@PLT
	mov	rcx, QWORD PTR 16[rsp]
	movsd	xmm0, QWORD PTR 24[rsp]
	mov	r13, rax
	cmp	rcx, -1
	je	.L821
	mov	rdx, QWORD PTR 72[rbp]
	cmp	rcx, 2
	jbe	.L805
	lea	rcx, 8[rdx]
	xor	eax, eax
	cmp	r13, rcx
	jne	.L822
	.p2align 4,,10
	.p2align 3
.L796:
	movsd	xmm1, QWORD PTR [rdx+rax*8]
	movsd	QWORD PTR 0[r13+rax*8], xmm1
	add	rax, 1
	cmp	rbx, rax
	jne	.L796
.L821:
	lea	rcx, 0[0+rbx*8]
	.p2align 4,,10
	.p2align 3
.L794:
	lea	rax, -1[r12]
	movsd	QWORD PTR 0[r13+rbx*8], xmm0
	cmp	rbx, rax
	jg	.L785
	mov	rdi, r12
	mov	rdx, QWORD PTR 72[rbp]
	sub	rdi, rbx
	lea	rax, -1[rdi]
	cmp	rax, 2
	jbe	.L802
	cmp	r13, rdx
	jne	.L823
	.p2align 4,,10
	.p2align 3
.L802:
	movsd	xmm0, QWORD PTR [rdx+rbx*8]
	movsd	QWORD PTR 8[r13+rbx*8], xmm0
	add	rbx, 1
	cmp	r12, rbx
	jne	.L802
.L785:
	mov	rdi, rbp
	call	ARRAYFREEDATA_
	mov	QWORD PTR 72[rbp], r13
	jmp	.L790
	.p2align 4,,10
	.p2align 3
.L782:
	lea	rdi, [rax+rax*2]
	mov	esi, 1
	xor	r15d, r15d
	xor	r14d, r14d
	sal	rdi, 3
	mov	QWORD PTR 24[rsp], rcx
	call	calloc@PLT
	mov	rcx, QWORD PTR 24[rsp]
	mov	r13, rax
	cmp	rcx, -1
	je	.L789
	.p2align 4,,10
	.p2align 3
.L786:
	mov	rdx, QWORD PTR 80[rbp]
	lea	rdi, 0[r13+r15]
	xor	r8d, r8d
	add	r14, 1
	mov	rcx, -1
	mov	rsi, -1
	add	rdx, r15
	add	r15, 24
	call	fb_StrAssign@PLT
	cmp	rbx, r14
	jne	.L786
.L789:
	lea	r9, [rbx+rbx*2]
	mov	rdx, QWORD PTR 16[rsp]
	xor	r8d, r8d
	sub	r12, 1
	lea	r14, 0[0+r9*8]
	mov	rcx, -1
	mov	rsi, -1
	lea	rdi, 0[r13+r14]
	lea	r15, 24[r13]
	call	fb_StrAssign@PLT
	cmp	rbx, r12
	jg	.L788
	.p2align 4,,10
	.p2align 3
.L787:
	mov	rdx, QWORD PTR 80[rbp]
	lea	rdi, [r15+r14]
	xor	r8d, r8d
	add	rbx, 1
	mov	rcx, -1
	mov	rsi, -1
	add	rdx, r14
	add	r14, 24
	call	fb_StrAssign@PLT
	cmp	r12, rbx
	jge	.L787
.L788:
	mov	rdi, rbp
	call	ARRAYFREEDATA_
	mov	QWORD PTR 80[rbp], r13
.L790:
	mov	rax, QWORD PTR 40[rbp]
	mov	rcx, QWORD PTR 8[rsp]
	lea	rax, -1[rcx+rax]
	mov	QWORD PTR 48[rbp], rax
.L781:
.L779:
	add	rsp, 40
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L822:
	.cfi_restore_state
	mov	rcx, rbx
	shr	rcx
	sal	rcx, 4
	.p2align 4,,10
	.p2align 3
.L792:
	movupd	xmm2, XMMWORD PTR [rdx+rax]
	movups	XMMWORD PTR 0[r13+rax], xmm2
	add	rax, 16
	cmp	rax, rcx
	jne	.L792
	lea	rcx, 0[0+rbx*8]
	test	bl, 1
	je	.L794
	mov	rax, rcx
	and	rax, -16
	movsd	xmm1, QWORD PTR [rdx+rax]
	movsd	QWORD PTR 0[r13+rax], xmm1
	jmp	.L794
	.p2align 4,,10
	.p2align 3
.L805:
	xor	eax, eax
	jmp	.L796
	.p2align 4,,10
	.p2align 3
.L823:
	mov	rsi, rdi
	add	rcx, rdx
	lea	r8, 8[r13+rbx*8]
	xor	eax, eax
	shr	rsi
	sal	rsi, 4
	.p2align 4,,10
	.p2align 3
.L799:
	movupd	xmm3, XMMWORD PTR [rcx+rax]
	movups	XMMWORD PTR [r8+rax], xmm3
	add	rax, 16
	cmp	rax, rsi
	jne	.L799
	mov	rax, rdi
	and	rax, -2
	add	rax, rbx
	and	edi, 1
	je	.L785
	movsd	xmm0, QWORD PTR [rdx+rax*8]
	mov	rdi, rbp
	movsd	QWORD PTR 8[r13+rax*8], xmm0
	call	ARRAYFREEDATA_
	mov	QWORD PTR 72[rbp], r13
	jmp	.L790
	.cfi_endproc
.LFE21:
	.size	ARRAYINSERTAT_, .-ARRAYINSERTAT_
	.section	.rodata.str1.8
	.align 8
.LC83:
	.string	"Cannot delete from empty array"
	.align 8
.LC84:
	.string	"Subscript out of range in DELETE"
	.text
	.p2align 4
	.globl	ARRAYDELETEAT_
	.type	ARRAYDELETEAT_, @function
ARRAYDELETEAT_:
.LFB22:
	.cfi_startproc
	endbr64
.L825:
	xor	eax, eax
	cmp	QWORD PTR 32[rdi], 1
	setne	al
	neg	eax
	cmp	rdi, 1
	sbb	edx, edx
	or	eax, edx
	je	.L878
	ret
	.p2align 4,,10
	.p2align 3
.L878:
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	mov	rbx, rdi
	sub	rsp, 24
	.cfi_def_cfa_offset 80
	mov	rdx, QWORD PTR 40[rdi]
	mov	rbp, QWORD PTR 48[rdi]
	sub	rbp, rdx
	lea	rax, 1[rbp]
	test	rax, rax
	jle	.L827
	sub	rsi, rdx
	mov	rcx, rsi
	mov	r14, rsi
	sar	rcx, 63
	cmp	rax, rsi
	setle	al
	mov	rdx, rcx
	movzx	eax, al
	neg	eax
	or	edx, eax
	jne	.L879
	test	rbp, rbp
	je	.L880
	cmp	BYTE PTR 24[rdi], 0
	lea	r15, -1[rsi]
	jne	.L881
	lea	rdi, 0[0+rbp*8]
	mov	esi, 1
	call	calloc@PLT
	mov	r12, rax
	cmp	r15, -1
	je	.L882
	mov	rdx, QWORD PTR 72[rbx]
	cmp	r15, 2
	jbe	.L856
	lea	rcx, 8[rdx]
	xor	eax, eax
	cmp	r12, rcx
	jne	.L883
	.p2align 4,,10
	.p2align 3
.L847:
	movsd	xmm0, QWORD PTR [rdx+rax*8]
	movsd	QWORD PTR [r12+rax*8], xmm0
	add	rax, 1
	cmp	r14, rax
	jne	.L847
	.p2align 4,,10
	.p2align 3
.L848:
	lea	rax, 1[r14]
	cmp	rbp, rax
	jl	.L845
.L835:
	mov	r8, rbp
	sub	r8, r14
	lea	rcx, -1[r8]
	cmp	rcx, 2
	jbe	.L853
	lea	rsi, 0[0+r14*8]
	lea	rdi, [r12+rsi]
	lea	rcx, 16[rdx+rsi]
	cmp	rdi, rcx
	jne	.L884
	.p2align 4,,10
	.p2align 3
.L853:
	movsd	xmm0, QWORD PTR [rdx+rax*8]
	mov	rcx, rax
	movsd	QWORD PTR -8[r12+rax*8], xmm0
	add	rax, 1
	cmp	rbp, rcx
	jne	.L853
	.p2align 4,,10
	.p2align 3
.L845:
	mov	rdi, rbx
	call	ARRAYFREEDATA_
	mov	QWORD PTR 72[rbx], r12
.L840:
	mov	rax, QWORD PTR 40[rbx]
	lea	rax, -1[rbp+rax]
	mov	QWORD PTR 48[rbx], rax
	add	rsp, 24
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L827:
	.cfi_restore_state
	mov	esi, 30
	lea	rdi, .LC83[rip]
.L877:
	call	fb_StrAllocTempDescZEx@PLT
	add	rsp, 24
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	mov	edx, 1
	xor	edi, edi
	pop	rbx
	.cfi_restore 3
	.cfi_def_cfa_offset 48
	mov	rsi, rax
	pop	rbp
	.cfi_restore 6
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_restore 12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_restore 13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_restore 14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_restore 15
	.cfi_def_cfa_offset 8
	jmp	fb_PrintString@PLT
	.p2align 4,,10
	.p2align 3
.L880:
	.cfi_restore_state
	call	ARRAYFREEDATA_
	mov	rax, QWORD PTR 40[rbx]
	sub	rax, 1
	mov	QWORD PTR 48[rbx], rax
	add	rsp, 24
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
.L826:
	.p2align 4,,10
	.p2align 3
.L879:
	.cfi_restore_state
	mov	esi, 32
	lea	rdi, .LC84[rip]
	jmp	.L877
	.p2align 4,,10
	.p2align 3
.L881:
	lea	rdi, 0[rbp+rbp*2]
	mov	esi, 1
	xor	r12d, r12d
	xor	r13d, r13d
	sal	rdi, 3
	call	calloc@PLT
	mov	QWORD PTR 8[rsp], rax
	cmp	r15, -1
	je	.L885
	.p2align 4,,10
	.p2align 3
.L836:
	mov	rdx, QWORD PTR 80[rbx]
	mov	rax, QWORD PTR 8[rsp]
	xor	r8d, r8d
	add	r13, 1
	mov	rcx, -1
	mov	rsi, -1
	add	rdx, r12
	lea	rdi, [rax+r12]
	add	r12, 24
	call	fb_StrAssign@PLT
	cmp	r13, r15
	jle	.L836
	add	r14, 1
	cmp	rbp, r14
	jl	.L838
.L837:
	mov	rax, QWORD PTR 8[rsp]
	lea	r12, [r14+r14*2]
	sal	r12, 3
	lea	r15, -24[rax]
	.p2align 4,,10
	.p2align 3
.L841:
	mov	rdx, QWORD PTR 80[rbx]
	lea	rdi, [r15+r12]
	xor	r8d, r8d
	add	r14, 1
	mov	rcx, -1
	mov	rsi, -1
	add	rdx, r12
	add	r12, 24
	call	fb_StrAssign@PLT
	cmp	rbp, r14
	jge	.L841
.L838:
	mov	rdi, rbx
	call	ARRAYFREEDATA_
	mov	rax, QWORD PTR 8[rsp]
	mov	QWORD PTR 80[rbx], rax
	jmp	.L840
	.p2align 4,,10
	.p2align 3
.L884:
	lea	r9, 8[rdx+rsi]
	mov	rsi, r8
	xor	ecx, ecx
	shr	rsi
	sal	rsi, 4
	.p2align 4,,10
	.p2align 3
.L850:
	movupd	xmm2, XMMWORD PTR [r9+rcx]
	movups	XMMWORD PTR [rdi+rcx], xmm2
	add	rcx, 16
	cmp	rsi, rcx
	jne	.L850
	mov	rcx, r8
	and	rcx, -2
	add	rax, rcx
	and	r8d, 1
	je	.L845
	movsd	xmm0, QWORD PTR [rdx+rax*8]
	movsd	QWORD PTR -8[r12+rax*8], xmm0
	jmp	.L845
	.p2align 4,,10
	.p2align 3
.L883:
	mov	rcx, r14
	shr	rcx
	sal	rcx, 4
	.p2align 4,,10
	.p2align 3
.L843:
	movupd	xmm1, XMMWORD PTR [rdx+rax]
	movups	XMMWORD PTR [r12+rax], xmm1
	add	rax, 16
	cmp	rcx, rax
	jne	.L843
	test	r14b, 1
	je	.L848
	lea	rax, 0[0+r14*8]
	and	rax, -16
	movsd	xmm0, QWORD PTR [rdx+rax]
	movsd	QWORD PTR [r12+rax], xmm0
	jmp	.L848
	.p2align 4,,10
	.p2align 3
.L856:
	xor	eax, eax
	jmp	.L847
.L882:
	mov	rdx, QWORD PTR 72[rbx]
	mov	eax, 1
	jmp	.L835
.L885:
	mov	r14d, 1
	jmp	.L837
	.cfi_endproc
.LFE22:
	.size	ARRAYDELETEAT_, .-ARRAYDELETEAT_
	.p2align 4
	.globl	ARRAYERASE_
	.type	ARRAYERASE_, @function
ARRAYERASE_:
.LFB23:
	.cfi_startproc
	endbr64
.L887:
	test	rdi, rdi
	je	.L886
	jmp	ARRAYERASE_.part.0
.L888:
	.p2align 4,,10
	.p2align 3
.L886:
	ret
	.cfi_endproc
.LFE23:
	.size	ARRAYERASE_, .-ARRAYERASE_
	.p2align 4
	.globl	ARRAYLISTDELETE_
	.type	ARRAYLISTDELETE_, @function
ARRAYLISTDELETE_:
.LFB24:
	.cfi_startproc
	endbr64
.L890:
	test	rdi, rdi
	je	.L889
	push	r14
	.cfi_def_cfa_offset 16
	.cfi_offset 14, -16
	push	r13
	.cfi_def_cfa_offset 24
	.cfi_offset 13, -24
	push	r12
	.cfi_def_cfa_offset 32
	.cfi_offset 12, -32
	push	rbp
	.cfi_def_cfa_offset 40
	.cfi_offset 6, -40
	mov	rbp, rdi
	push	rbx
	.cfi_def_cfa_offset 48
	.cfi_offset 3, -48
	mov	rdi, QWORD PTR 16[rdi]
	test	rdi, rdi
	je	.L896
	mov	r12, QWORD PTR 0[rbp]
	sub	r12, 1
	js	.L893
	xor	ebx, ebx
	xor	r14d, r14d
	lea	r13, .LC23[rip]
	.p2align 4,,10
	.p2align 3
.L895:
	add	rdi, rbx
	add	r14, 1
	call	ARRAYFREEDATA_
	mov	rdi, QWORD PTR 16[rbp]
	xor	r8d, r8d
	mov	rdx, r13
	mov	ecx, 1
	mov	rsi, -1
	add	rdi, rbx
	add	rbx, 88
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR 16[rbp]
	cmp	r12, r14
	jge	.L895
.L893:
	call	free@PLT
.L892:
.L896:
	pop	rbx
	.cfi_restore 3
	.cfi_def_cfa_offset 40
	mov	rdi, rbp
	pop	rbp
	.cfi_restore 6
	.cfi_def_cfa_offset 32
	pop	r12
	.cfi_restore 12
	.cfi_def_cfa_offset 24
	pop	r13
	.cfi_restore 13
	.cfi_def_cfa_offset 16
	pop	r14
	.cfi_restore 14
	.cfi_def_cfa_offset 8
	jmp	free@PLT
.L891:
	.p2align 4,,10
	.p2align 3
.L889:
	ret
	.cfi_endproc
.LFE24:
	.size	ARRAYLISTDELETE_, .-ARRAYLISTDELETE_
	.p2align 4
	.globl	FILEINITALL_
	.type	FILEINITALL_, @function
FILEINITALL_:
.LFB25:
	.cfi_startproc
	endbr64
.L904:
	pxor	xmm0, xmm0
	movaps	XMMWORD PTR G_FILEHANDLES$[rip], xmm0
	movaps	XMMWORD PTR G_FILEMODES$[rip], xmm0
	movaps	XMMWORD PTR G_FILEHANDLES$[rip+16], xmm0
	movaps	XMMWORD PTR G_FILEMODES$[rip+16], xmm0
	movaps	XMMWORD PTR G_FILEHANDLES$[rip+32], xmm0
	movaps	XMMWORD PTR G_FILEMODES$[rip+32], xmm0
	movaps	XMMWORD PTR G_FILEHANDLES$[rip+48], xmm0
	movaps	XMMWORD PTR G_FILEMODES$[rip+48], xmm0
	movaps	XMMWORD PTR G_FILEHANDLES$[rip+64], xmm0
	movaps	XMMWORD PTR G_FILEMODES$[rip+64], xmm0
	movaps	XMMWORD PTR G_FILEHANDLES$[rip+80], xmm0
	movaps	XMMWORD PTR G_FILEMODES$[rip+80], xmm0
	movaps	XMMWORD PTR G_FILEHANDLES$[rip+96], xmm0
	movaps	XMMWORD PTR G_FILEMODES$[rip+96], xmm0
	movaps	XMMWORD PTR G_FILEHANDLES$[rip+112], xmm0
	movaps	XMMWORD PTR G_FILEMODES$[rip+112], xmm0
	movaps	XMMWORD PTR G_FILEHANDLES$[rip+128], xmm0
	movaps	XMMWORD PTR G_FILEMODES$[rip+128], xmm0
	movaps	XMMWORD PTR G_FILEHANDLES$[rip+144], xmm0
	movaps	XMMWORD PTR G_FILEMODES$[rip+144], xmm0
	movaps	XMMWORD PTR G_FILEHANDLES$[rip+160], xmm0
	movaps	XMMWORD PTR G_FILEMODES$[rip+160], xmm0
	movaps	XMMWORD PTR G_FILEHANDLES$[rip+176], xmm0
	movaps	XMMWORD PTR G_FILEMODES$[rip+176], xmm0
	movaps	XMMWORD PTR G_FILEHANDLES$[rip+192], xmm0
	movaps	XMMWORD PTR G_FILEMODES$[rip+192], xmm0
	movaps	XMMWORD PTR G_FILEHANDLES$[rip+208], xmm0
	movaps	XMMWORD PTR G_FILEMODES$[rip+208], xmm0
	movaps	XMMWORD PTR G_FILEHANDLES$[rip+224], xmm0
	movaps	XMMWORD PTR G_FILEMODES$[rip+224], xmm0
	movaps	XMMWORD PTR G_FILEHANDLES$[rip+240], xmm0
	movaps	XMMWORD PTR G_FILEMODES$[rip+240], xmm0
	ret
	.cfi_endproc
.LFE25:
	.size	FILEINITALL_, .-FILEINITALL_
	.section	.rodata.str1.8
	.align 8
.LC85:
	.string	"Too many open files (no free channel)"
	.text
	.p2align 4
	.globl	FILEFREECHANNEL_
	.type	FILEFREECHANNEL_, @function
FILEFREECHANNEL_:
.LFB26:
	.cfi_startproc
	endbr64
	mov	eax, 1
	lea	rdx, G_FILEHANDLES$[rip-8]
	jmp	.L906
	.p2align 4,,10
	.p2align 3
.L916:
	add	rax, 1
	cmp	rax, 33
	je	.L915
.L906:
	cmp	QWORD PTR [rdx+rax*8], 0
	jne	.L916
	ret
	.p2align 4,,10
	.p2align 3
.L915:
.L908:
.L909:
.L907:
	sub	rsp, 8
	.cfi_def_cfa_offset 16
	mov	esi, 37
	lea	rdi, .LC85[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	xor	eax, eax
	add	rsp, 8
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE26:
	.size	FILEFREECHANNEL_, .-FILEFREECHANNEL_
	.section	.rodata.str1.1
.LC86:
	.string	"Bad file number: #"
.LC87:
	.string	"File channel not open: #"
	.section	.rodata.str1.8
	.align 8
.LC88:
	.string	"Bad file mode for input on channel #"
	.align 8
.LC89:
	.string	"Bad file mode for output on channel #"
	.text
	.p2align 4
	.globl	FILEGETHANDLE_
	.type	FILEGETHANDLE_, @function
FILEGETHANDLE_:
.LFB27:
	.cfi_startproc
	endbr64
	xor	eax, eax
	test	rdi, rdi
	push	rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	mov	rbx, rdi
	setle	al
	xor	ecx, ecx
	neg	eax
	cmp	rdi, 32
	setg	cl
	neg	ecx
	or	eax, ecx
	jne	.L918
	lea	rax, G_FILEHANDLES$[rip-8]
	mov	rax, QWORD PTR [rax+rdi*8]
	test	rax, rax
	je	.L935
	lea	rcx, G_FILEMODES$[rip-8]
	mov	rcx, QWORD PTR [rcx+rdi*8]
	test	sil, sil
	je	.L922
	lea	rsi, -2[rcx]
	cmp	rsi, 1
	jbe	.L936
.L922:
	cmp	rcx, 1
	jne	.L917
	mov	esi, 37
	lea	rdi, .LC89[rip]
	test	dl, dl
	jne	.L934
.L924:
.L917:
	pop	rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L935:
	.cfi_restore_state
	mov	esi, 24
	lea	rdi, .LC87[rip]
.L934:
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	rsi, rbx
	mov	edx, 1
	xor	edi, edi
	call	fb_PrintLongint@PLT
	xor	eax, eax
	pop	rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L918:
	.cfi_restore_state
	mov	esi, 18
	lea	rdi, .LC86[rip]
	jmp	.L934
	.p2align 4,,10
	.p2align 3
.L936:
	mov	esi, 36
	lea	rdi, .LC88[rip]
	jmp	.L934
	.cfi_endproc
.LFE27:
	.size	FILEGETHANDLE_, .-FILEGETHANDLE_
	.section	.rodata.str1.1
.LC90:
	.string	"Invalid file channel (#1..#"
.LC91:
	.string	"): "
.LC92:
	.string	"File channel already open: #"
.LC93:
	.string	"input"
.LC94:
	.string	"output"
.LC95:
	.string	"o"
.LC96:
	.string	"w"
.LC97:
	.string	"append"
.LC98:
	.string	"a"
.LC99:
	.string	"binary"
.LC100:
	.string	"b"
.LC101:
	.string	"rw"
.LC102:
	.string	"random"
.LC103:
	.string	"Invalid file open mode: "
.LC104:
	.string	"Cannot open file: "
	.text
	.p2align 4
	.globl	FILEOPEN_
	.type	FILEOPEN_, @function
FILEOPEN_:
.LFB28:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	xor	eax, eax
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	mov	rbx, rdx
	sub	rsp, 56
	.cfi_def_cfa_offset 112
	test	rdx, rdx
	setle	al
	neg	eax
	cmp	rdx, 32
	setg	dl
	movzx	edx, dl
	neg	edx
	or	eax, edx
	jne	.L938
	lea	rax, G_FILEHANDLES$[rip-8]
	lea	r13, [rax+rbx*8]
	cmp	QWORD PTR 0[r13], 0
	je	.L939
	mov	esi, 28
	lea	rdi, .LC92[rip]
.L1001:
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	edx, 1
	mov	rsi, rbx
	xor	edi, edi
	call	fb_PrintLongint@PLT
.L941:
	xor	eax, eax
.L944:
.L937:
	add	rsp, 56
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L939:
	.cfi_restore_state
	mov	rbp, rdi
	mov	r12, rsi
	call	fb_FileFree@PLT
	movsx	r15, eax
	mov	r14, r15
	test	r15, r15
	jle	.L1002
	mov	rdi, r12
	call	fb_TRIM@PLT
	xor	esi, esi
	mov	rdi, rax
	call	fb_StrLcase2@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rsi, -1
	mov	rdx, rax
	lea	rax, 16[rsp]
	mov	rdi, rax
	mov	QWORD PTR 8[rsp], rax
	call	fb_StrInit@PLT
	mov	rdi, QWORD PTR 8[rsp]
	mov	ecx, 6
	lea	rdx, .LC93[rip]
	mov	rsi, -1
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L945
.L946:
	mov	rdi, QWORD PTR 8[rsp]
	mov	ecx, 2
	lea	rdx, .LC44[rip]
	mov	rsi, -1
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L1003
.L945:
	xor	edx, edx
	xor	r9d, r9d
	mov	r8d, r14d
	xor	ecx, ecx
	mov	esi, 2
	mov	rdi, rbp
	call	fb_FileOpen@PLT
	mov	edx, 1
	cdqe
.L950:
	test	rax, rax
	jne	.L959
	lea	rax, G_FILEMODES$[rip-8]
	mov	QWORD PTR 0[r13], r15
	mov	rdi, QWORD PTR 8[rsp]
	mov	QWORD PTR [rax+rbx*8], rdx
	call	fb_StrDelete@PLT
	mov	eax, 1
	jmp	.L937
	.p2align 4,,10
	.p2align 3
.L938:
	mov	esi, 27
	lea	rdi, .LC90[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	esi, 32
	xor	edi, edi
	xor	edx, edx
	call	fb_PrintLongint@PLT
	mov	esi, 3
	lea	rdi, .LC91[rip]
	jmp	.L1001
	.p2align 4,,10
	.p2align 3
.L1002:
	mov	esi, 37
	lea	rdi, .LC85[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	jmp	.L941
	.p2align 4,,10
	.p2align 3
.L959:
	mov	esi, 18
	lea	rdi, .LC104[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	xor	edi, edi
	mov	edx, 1
	mov	rsi, rbp
	call	fb_PrintString@PLT
	mov	rdi, QWORD PTR 8[rsp]
	call	fb_StrDelete@PLT
	jmp	.L941
	.p2align 4,,10
	.p2align 3
.L1003:
.L947:
	mov	rdi, QWORD PTR 8[rsp]
	mov	ecx, 2
	lea	rdx, .LC35[rip]
	mov	rsi, -1
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L945
	mov	rdi, QWORD PTR 8[rsp]
	mov	ecx, 7
	lea	rdx, .LC94[rip]
	mov	rsi, -1
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L948
.L949:
	mov	rdi, QWORD PTR 8[rsp]
	mov	ecx, 2
	lea	rdx, .LC95[rip]
	mov	rsi, -1
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L948
.L951:
	mov	rdi, QWORD PTR 8[rsp]
	mov	ecx, 2
	lea	rdx, .LC96[rip]
	mov	rsi, -1
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L1004
	.p2align 4,,10
	.p2align 3
.L948:
	xor	edx, edx
	xor	r9d, r9d
	mov	r8d, r14d
	xor	ecx, ecx
	mov	esi, 3
	mov	rdi, rbp
	call	fb_FileOpen@PLT
	mov	edx, 2
	cdqe
	jmp	.L950
.L1004:
	mov	rdi, QWORD PTR 8[rsp]
	mov	ecx, 7
	lea	rdx, .LC97[rip]
	mov	rsi, -1
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L952
.L953:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 2
	lea	rdx, .LC98[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L1005
.L952:
	xor	edx, edx
	xor	r9d, r9d
	mov	r8d, r14d
	xor	ecx, ecx
	mov	esi, 4
	mov	rdi, rbp
	call	fb_FileOpen@PLT
	mov	edx, 3
	cdqe
	jmp	.L950
.L1005:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 7
	lea	rdx, .LC99[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L954
.L955:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 2
	lea	rdx, .LC100[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L954
.L956:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 3
	lea	rdx, .LC101[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L1006
.L954:
	xor	edx, edx
	xor	r9d, r9d
	mov	r8d, r14d
	xor	ecx, ecx
	xor	esi, esi
	mov	rdi, rbp
	call	fb_FileOpen@PLT
	mov	edx, 4
	cdqe
	jmp	.L950
.L1006:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 7
	lea	rdx, .LC102[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L1007
	mov	esi, 24
	lea	rdi, .LC103[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	xor	edi, edi
	mov	edx, 1
	mov	rsi, r12
	call	fb_PrintString@PLT
	mov	rdi, QWORD PTR 8[rsp]
	call	fb_StrDelete@PLT
	jmp	.L941
.L1007:
.L958:
	xor	edx, edx
	xor	r9d, r9d
	mov	r8d, r15d
	xor	ecx, ecx
	mov	esi, 1
	mov	rdi, rbp
	call	fb_FileOpen@PLT
	mov	edx, 5
	cdqe
	jmp	.L950
	.cfi_endproc
.LFE28:
	.size	FILEOPEN_, .-FILEOPEN_
	.section	.rodata.str1.8
	.align 8
.LC105:
	.string	"Invalid file channel in CLOSE: #"
	.text
	.p2align 4
	.globl	FILECLOSE_
	.type	FILECLOSE_, @function
FILECLOSE_:
.LFB29:
	.cfi_startproc
	endbr64
.L1009:
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	xor	eax, eax
	push	rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	mov	rbx, rdi
	sub	rsp, 8
	.cfi_def_cfa_offset 32
	test	rdi, rdi
	setle	al
	xor	edx, edx
	neg	eax
	cmp	rdi, 32
	setg	dl
	neg	edx
	or	eax, edx
	jne	.L1010
	lea	rax, G_FILEHANDLES$[rip-8]
	lea	rbp, [rax+rdi*8]
	mov	rdi, QWORD PTR 0[rbp]
	test	rdi, rdi
	jne	.L1020
.L1011:
.L1013:
.L1014:
	add	rsp, 8
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	pop	rbx
	.cfi_def_cfa_offset 16
	pop	rbp
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1020:
	.cfi_restore_state
	call	fb_FileClose@PLT
	lea	rax, G_FILEMODES$[rip-8]
	mov	QWORD PTR 0[rbp], 0
	mov	QWORD PTR [rax+rbx*8], 0
	add	rsp, 8
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	pop	rbx
	.cfi_def_cfa_offset 16
	pop	rbp
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1010:
	.cfi_restore_state
	mov	esi, 32
	lea	rdi, .LC105[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	add	rsp, 8
	.cfi_def_cfa_offset 24
	mov	rsi, rbx
	xor	edi, edi
	pop	rbx
	.cfi_def_cfa_offset 16
	mov	edx, 1
	pop	rbp
	.cfi_def_cfa_offset 8
	jmp	fb_PrintLongint@PLT
	.cfi_endproc
.LFE29:
	.size	FILECLOSE_, .-FILECLOSE_
	.p2align 4
	.globl	FILECLOSEALL_
	.type	FILECLOSEALL_, @function
FILECLOSEALL_:
.LFB30:
	.cfi_startproc
	endbr64
.L1022:
	push	r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	push	rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	lea	rbp, G_FILEMODES$[rip]
	push	rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	lea	rbx, G_FILEHANDLES$[rip]
	lea	r12, 256[rbx]
	.p2align 4,,10
	.p2align 3
.L1023:
	mov	rdi, QWORD PTR [rbx]
	test	rdi, rdi
	je	.L1026
	call	fb_FileClose@PLT
	mov	QWORD PTR [rbx], 0
	mov	QWORD PTR 0[rbp], 0
.L1024:
.L1025:
.L1026:
	add	rbx, 8
	add	rbp, 8
	cmp	rbx, r12
	jne	.L1023
	pop	rbx
	.cfi_def_cfa_offset 24
	pop	rbp
	.cfi_def_cfa_offset 16
	pop	r12
	.cfi_def_cfa_offset 8
	ret
.L1027:
.L1028:
	.cfi_endproc
.LFE30:
	.size	FILECLOSEALL_, .-FILECLOSEALL_
	.p2align 4
	.globl	FILEISEOF_
	.type	FILEISEOF_, @function
FILEISEOF_:
.LFB31:
	.cfi_startproc
	endbr64
	xor	eax, eax
	test	rdi, rdi
	push	rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	mov	rbx, rdi
	setle	al
	xor	edx, edx
	neg	eax
	cmp	rdi, 32
	setg	dl
	neg	edx
	or	eax, edx
	jne	.L1035
	lea	rax, G_FILEHANDLES$[rip-8]
	mov	rdi, QWORD PTR [rax+rdi*8]
	test	rdi, rdi
	je	.L1043
	call	fb_FileEof@PLT
	pop	rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	test	eax, eax
	setne	al
	ret
.L1038:
	.p2align 4,,10
	.p2align 3
.L1043:
	.cfi_restore_state
	mov	esi, 24
	lea	rdi, .LC87[rip]
.L1042:
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	rsi, rbx
	mov	edx, 1
	xor	edi, edi
	call	fb_PrintLongint@PLT
	mov	eax, 1
	pop	rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1035:
	.cfi_restore_state
	mov	esi, 18
	lea	rdi, .LC86[rip]
	jmp	.L1042
	.cfi_endproc
.LFE31:
	.size	FILEISEOF_, .-FILEISEOF_
	.p2align 4
	.globl	FILELOF_
	.type	FILELOF_, @function
FILELOF_:
.LFB32:
	.cfi_startproc
	endbr64
	xor	eax, eax
	test	rdi, rdi
	push	rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	mov	rbx, rdi
	setle	al
	xor	edx, edx
	neg	eax
	cmp	rdi, 32
	setg	dl
	neg	edx
	or	eax, edx
	jne	.L1045
	lea	rax, G_FILEHANDLES$[rip-8]
	mov	rdi, QWORD PTR [rax+rdi*8]
	test	rdi, rdi
	je	.L1053
	pop	rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	jmp	fb_FileSize@PLT
	.p2align 4,,10
	.p2align 3
.L1053:
	.cfi_restore_state
	mov	esi, 24
	lea	rdi, .LC87[rip]
.L1052:
.L1048:
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	rsi, rbx
	mov	edx, 1
	xor	edi, edi
	call	fb_PrintLongint@PLT
	xor	eax, eax
	pop	rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1045:
	.cfi_restore_state
	mov	esi, 18
	lea	rdi, .LC86[rip]
	jmp	.L1052
	.cfi_endproc
.LFE32:
	.size	FILELOF_, .-FILELOF_
	.p2align 4
	.globl	FILETELL_
	.type	FILETELL_, @function
FILETELL_:
.LFB33:
	.cfi_startproc
	endbr64
	xor	eax, eax
	test	rdi, rdi
	push	rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	mov	rbx, rdi
	setle	al
	xor	edx, edx
	neg	eax
	cmp	rdi, 32
	setg	dl
	neg	edx
	or	eax, edx
	jne	.L1055
	lea	rax, G_FILEHANDLES$[rip-8]
	mov	rdi, QWORD PTR [rax+rdi*8]
	test	rdi, rdi
	je	.L1063
	pop	rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	jmp	fb_FileTell@PLT
	.p2align 4,,10
	.p2align 3
.L1063:
	.cfi_restore_state
	mov	esi, 24
	lea	rdi, .LC87[rip]
.L1062:
.L1058:
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	rsi, rbx
	mov	edx, 1
	xor	edi, edi
	call	fb_PrintLongint@PLT
	xor	eax, eax
	pop	rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1055:
	.cfi_restore_state
	mov	esi, 18
	lea	rdi, .LC86[rip]
	jmp	.L1062
	.cfi_endproc
.LFE33:
	.size	FILETELL_, .-FILETELL_
	.section	.rodata.str1.8
	.align 8
.LC106:
	.string	"Illegal file position in SEEK (must be >= 1): "
	.text
	.p2align 4
	.globl	FILESEEK_
	.type	FILESEEK_, @function
FILESEEK_:
.LFB34:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	xor	eax, eax
	push	rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	mov	rbx, rdi
	sub	rsp, 8
	.cfi_def_cfa_offset 32
	test	rdi, rdi
	setle	al
	xor	edx, edx
	neg	eax
	cmp	rdi, 32
	setg	dl
	neg	edx
	or	eax, edx
	jne	.L1065
	lea	rax, G_FILEHANDLES$[rip-8]
	mov	rdi, QWORD PTR [rax+rdi*8]
	test	rdi, rdi
	je	.L1076
	mov	rbp, rsi
	test	rsi, rsi
	jle	.L1077
	call	fb_FileSeekLarge@PLT
	add	rsp, 8
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	mov	eax, 1
	pop	rbx
	.cfi_def_cfa_offset 16
	pop	rbp
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1076:
	.cfi_restore_state
	mov	esi, 24
	lea	rdi, .LC87[rip]
.L1075:
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	edx, 1
	mov	rsi, rbx
	xor	edi, edi
	call	fb_PrintLongint@PLT
	xor	eax, eax
.L1071:
.L1078:
	add	rsp, 8
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	pop	rbx
	.cfi_def_cfa_offset 16
	pop	rbp
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1077:
	.cfi_restore_state
	mov	esi, 46
	lea	rdi, .LC106[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	edx, 1
	mov	rsi, rbp
	xor	edi, edi
	call	fb_PrintLongint@PLT
	xor	eax, eax
	jmp	.L1078
	.p2align 4,,10
	.p2align 3
.L1065:
	mov	esi, 18
	lea	rdi, .LC86[rip]
	jmp	.L1075
	.cfi_endproc
.LFE34:
	.size	FILESEEK_, .-FILESEEK_
	.p2align 4
	.globl	FILEEXISTS_
	.type	FILEEXISTS_, @function
FILEEXISTS_:
.LFB35:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	push	rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	sub	rsp, 40
	.cfi_def_cfa_offset 64
	call	fb_TRIM@PLT
	mov	rbx, rsp
	xor	r8d, r8d
	mov	rsi, -1
	mov	rdi, rbx
	mov	rdx, rax
	mov	rcx, -1
	call	fb_StrInit@PLT
	mov	rsi, -1
	mov	rdi, rbx
	call	fb_StrLen@PLT
	test	rax, rax
	je	.L1080
	call	fb_FileFree@PLT
	xor	r9d, r9d
	xor	ecx, ecx
	xor	esi, esi
	mov	r8d, eax
	mov	edx, 1
	mov	rdi, rbx
	mov	ebp, eax
	call	fb_FileOpen@PLT
	test	eax, eax
	je	.L1081
.L1080:
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	add	rsp, 40
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	xor	eax, eax
	pop	rbx
	.cfi_def_cfa_offset 16
	pop	rbp
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1081:
	.cfi_restore_state
.L1082:
	mov	edi, ebp
	call	fb_FileClose@PLT
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	add	rsp, 40
	.cfi_def_cfa_offset 24
	mov	eax, 1
	pop	rbx
	.cfi_def_cfa_offset 16
	pop	rbp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE35:
	.size	FILEEXISTS_, .-FILEEXISTS_
	.section	.rodata.str1.1
.LC107:
	.string	"Cannot delete file (KILL): "
	.text
	.p2align 4
	.globl	FILEKILL_
	.type	FILEKILL_, @function
FILEKILL_:
.LFB36:
	.cfi_startproc
	endbr64
	push	rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	sub	rsp, 32
	.cfi_def_cfa_offset 48
	call	fb_TRIM@PLT
	mov	rbx, rsp
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, rbx
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	rdi, rbx
	call	fb_FileKill@PLT
	test	eax, eax
	jne	.L1088
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	add	rsp, 32
	.cfi_remember_state
	.cfi_def_cfa_offset 16
	mov	eax, 1
	pop	rbx
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1088:
	.cfi_restore_state
.L1089:
	mov	esi, 27
	lea	rdi, .LC107[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	rsi, rbx
	mov	edx, 1
	xor	edi, edi
	call	fb_PrintString@PLT
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	add	rsp, 32
	.cfi_def_cfa_offset 16
	xor	eax, eax
	pop	rbx
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE36:
	.size	FILEKILL_, .-FILEKILL_
	.section	.rodata.str1.1
.LC108:
	.string	"Cannot rename file (NAME): "
.LC109:
	.string	" -> "
	.text
	.p2align 4
	.globl	FILERENAME_
	.type	FILERENAME_, @function
FILERENAME_:
.LFB37:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	push	rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	mov	rbx, rsi
	sub	rsp, 72
	.cfi_def_cfa_offset 96
	call	fb_TRIM@PLT
	mov	rbp, rsp
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdx, rax
	mov	rsi, -1
	mov	rdi, rbp
	call	fb_StrInit@PLT
	mov	rdi, rbx
	lea	rbx, 32[rsp]
	call	fb_TRIM@PLT
	xor	r8d, r8d
	mov	rdi, rbx
	mov	rsi, -1
	mov	rdx, rax
	mov	rcx, -1
	call	fb_StrInit@PLT
	mov	rsi, QWORD PTR 32[rsp]
	mov	rdi, QWORD PTR [rsp]
	call	rename@PLT
	test	eax, eax
	jne	.L1092
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	add	rsp, 72
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	mov	eax, 1
	pop	rbx
	.cfi_def_cfa_offset 16
	pop	rbp
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1092:
	.cfi_restore_state
.L1093:
	mov	esi, 27
	lea	rdi, .LC108[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	xor	edx, edx
	mov	rsi, rbp
	xor	edi, edi
	call	fb_PrintString@PLT
	mov	esi, 4
	lea	rdi, .LC109[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	rsi, rbx
	mov	edx, 1
	xor	edi, edi
	call	fb_PrintString@PLT
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	add	rsp, 72
	.cfi_def_cfa_offset 24
	xor	eax, eax
	pop	rbx
	.cfi_def_cfa_offset 16
	pop	rbp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE37:
	.size	FILERENAME_, .-FILERENAME_
	.p2align 4
	.globl	STRLEFT_
	.type	STRLEFT_, @function
STRLEFT_:
.LFB38:
	.cfi_startproc
	endbr64
	push	r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	pxor	xmm0, xmm0
	push	rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	mov	rbp, rsi
	mov	rsi, -1
	push	rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	mov	rbx, rdi
	sub	rsp, 32
	.cfi_def_cfa_offset 64
	mov	QWORD PTR 16[rsp], 0
	mov	r12, rsp
	movaps	XMMWORD PTR [rsp], xmm0
	call	fb_StrLen@PLT
	mov	rdx, rax
	xor	eax, eax
	test	rbp, rbp
	setle	al
	neg	eax
	cmp	rdx, 1
	sbb	edx, edx
	or	eax, edx
	jne	.L1096
	mov	rsi, -1
	mov	rdi, rbx
	call	fb_StrLen@PLT
	cmp	rbp, rax
	jge	.L1102
	mov	rsi, rbp
	mov	rdi, rbx
	call	fb_LEFT@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, r12
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	jmp	.L1099
	.p2align 4,,10
	.p2align 3
.L1096:
	xor	r8d, r8d
	mov	ecx, 1
	mov	rdi, r12
	mov	rsi, -1
	lea	rdx, .LC23[rip]
	call	fb_StrInit@PLT
.L1099:
	mov	rdi, r12
	call	fb_StrAllocTempResult@PLT
	add	rsp, 32
	.cfi_remember_state
	.cfi_def_cfa_offset 32
	pop	rbx
	.cfi_def_cfa_offset 24
	pop	rbp
	.cfi_def_cfa_offset 16
	pop	r12
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1102:
	.cfi_restore_state
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdx, rbx
	mov	rdi, r12
	mov	rsi, -1
	call	fb_StrInit@PLT
	jmp	.L1099
	.cfi_endproc
.LFE38:
	.size	STRLEFT_, .-STRLEFT_
	.p2align 4
	.globl	STRRIGHT_
	.type	STRRIGHT_, @function
STRRIGHT_:
.LFB39:
	.cfi_startproc
	endbr64
	push	r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	pxor	xmm0, xmm0
	push	rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	mov	rbp, rsi
	mov	rsi, -1
	push	rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	mov	rbx, rdi
	sub	rsp, 32
	.cfi_def_cfa_offset 64
	mov	QWORD PTR 16[rsp], 0
	mov	r12, rsp
	movaps	XMMWORD PTR [rsp], xmm0
	call	fb_StrLen@PLT
	mov	rdx, rax
	xor	eax, eax
	test	rbp, rbp
	setle	al
	neg	eax
	cmp	rdx, 1
	sbb	edx, edx
	or	eax, edx
	jne	.L1104
	mov	rsi, -1
	mov	rdi, rbx
	call	fb_StrLen@PLT
	cmp	rbp, rax
	jge	.L1110
	mov	rsi, rbp
	mov	rdi, rbx
	call	fb_RIGHT@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, r12
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	jmp	.L1107
	.p2align 4,,10
	.p2align 3
.L1104:
	xor	r8d, r8d
	mov	ecx, 1
	mov	rdi, r12
	mov	rsi, -1
	lea	rdx, .LC23[rip]
	call	fb_StrInit@PLT
.L1107:
	mov	rdi, r12
	call	fb_StrAllocTempResult@PLT
	add	rsp, 32
	.cfi_remember_state
	.cfi_def_cfa_offset 32
	pop	rbx
	.cfi_def_cfa_offset 24
	pop	rbp
	.cfi_def_cfa_offset 16
	pop	r12
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1110:
	.cfi_restore_state
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdx, rbx
	mov	rdi, r12
	mov	rsi, -1
	call	fb_StrInit@PLT
	jmp	.L1107
	.cfi_endproc
.LFE39:
	.size	STRRIGHT_, .-STRRIGHT_
	.p2align 4
	.globl	STRMID_
	.type	STRMID_, @function
STRMID_:
.LFB40:
	.cfi_startproc
	endbr64
	push	r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	pxor	xmm0, xmm0
	mov	r13, rdi
	push	r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	push	rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	mov	rbp, rdx
	push	rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	mov	rbx, rsi
	mov	rsi, -1
	sub	rsp, 40
	.cfi_def_cfa_offset 80
	mov	QWORD PTR 16[rsp], 0
	mov	r12, rsp
	movaps	XMMWORD PTR [rsp], xmm0
	call	fb_StrLen@PLT
	mov	rdx, rax
	cmp	rax, 1
	sbb	eax, eax
	cmp	rdx, rbx
	setl	dl
	movzx	edx, dl
	neg	edx
	or	eax, edx
	xor	edx, edx
	test	rbx, rbx
	setle	dl
	neg	edx
	or	eax, edx
	jne	.L1112
	test	rbp, rbp
	js	.L1120
	je	.L1112
	mov	rdx, rbp
.L1119:
	mov	rsi, rbx
	mov	rdi, r13
	call	fb_StrMid@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, r12
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	jmp	.L1115
	.p2align 4,,10
	.p2align 3
.L1112:
	xor	r8d, r8d
	mov	ecx, 1
	mov	rdi, r12
	mov	rsi, -1
	lea	rdx, .LC23[rip]
	call	fb_StrInit@PLT
.L1115:
	mov	rdi, r12
	call	fb_StrAllocTempResult@PLT
	add	rsp, 40
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	pop	rbx
	.cfi_def_cfa_offset 32
	pop	rbp
	.cfi_def_cfa_offset 24
	pop	r12
	.cfi_def_cfa_offset 16
	pop	r13
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1120:
	.cfi_restore_state
	mov	rdx, -1
	jmp	.L1119
	.cfi_endproc
.LFE40:
	.size	STRMID_, .-STRMID_
	.p2align 4
	.globl	STRSLICE_
	.type	STRSLICE_, @function
STRSLICE_:
.LFB41:
	.cfi_startproc
	endbr64
	push	r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	pxor	xmm0, xmm0
	mov	r13d, ecx
	push	r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	mov	r12, rdx
	push	rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	mov	rbp, rdi
	push	rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	mov	rbx, rsi
	mov	rsi, -1
	sub	rsp, 40
	.cfi_def_cfa_offset 80
	mov	QWORD PTR 16[rsp], 0
	movaps	XMMWORD PTR [rsp], xmm0
	call	fb_StrLen@PLT
	test	rax, rax
	je	.L1122
	test	rbx, rbx
	jns	.L1123
	add	rbx, rax
	mov	edx, 0
	cmovs	rbx, rdx
.L1123:
	cmp	rbx, rax
	jge	.L1122
	test	r13b, r13b
	je	.L1126
.L1127:
	cmp	rbx, r12
	jl	.L1133
.L1122:
	mov	rbx, rsp
	xor	r8d, r8d
	mov	ecx, 1
	mov	rsi, -1
	lea	rdx, .LC23[rip]
	mov	rdi, rbx
	call	fb_StrInit@PLT
.L1125:
	mov	rdi, rbx
	call	fb_StrAllocTempResult@PLT
	add	rsp, 40
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	pop	rbx
	.cfi_def_cfa_offset 32
	pop	rbp
	.cfi_def_cfa_offset 24
	pop	r12
	.cfi_def_cfa_offset 16
	pop	r13
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1133:
	.cfi_restore_state
	cmp	rax, r12
	cmovg	rax, r12
	.p2align 4,,10
	.p2align 3
.L1126:
	sub	rax, rbx
	lea	rsi, 1[rbx]
	mov	rdi, rbp
	mov	rdx, rax
	mov	rbx, rsp
	call	fb_StrMid@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, rbx
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	jmp	.L1125
	.cfi_endproc
.LFE41:
	.size	STRSLICE_, .-STRSLICE_
	.p2align 4
	.globl	STRRINSTR_
	.type	STRRINSTR_, @function
STRRINSTR_:
.LFB42:
	.cfi_startproc
	endbr64
	push	r14
	.cfi_def_cfa_offset 16
	.cfi_offset 14, -16
	push	r13
	.cfi_def_cfa_offset 24
	.cfi_offset 13, -24
	mov	r13, rsi
	mov	rsi, -1
	push	r12
	.cfi_def_cfa_offset 32
	.cfi_offset 12, -32
	mov	r12, rdi
	push	rbp
	.cfi_def_cfa_offset 40
	.cfi_offset 6, -40
	push	rbx
	.cfi_def_cfa_offset 48
	.cfi_offset 3, -48
	mov	rbx, rdx
	call	fb_StrLen@PLT
	mov	rsi, -1
	mov	rdi, r13
	mov	r14, rax
	call	fb_StrLen@PLT
	cmp	r14, 1
	mov	rbp, rax
	sbb	eax, eax
	cmp	rbp, 1
	sbb	edx, edx
	or	eax, edx
	xor	edx, edx
	cmp	r14, rbp
	setl	dl
	neg	edx
	or	eax, edx
	jne	.L1138
	add	r14, 1
	sub	r14, rbp
	test	rbx, rbx
	setg	al
	xor	edx, edx
	cmp	r14, rbx
	setg	dl
	test	edx, eax
	jne	.L1139
	test	r14, r14
	jle	.L1138
	mov	rbx, r14
	jmp	.L1139
	.p2align 4,,10
	.p2align 3
.L1140:
	sub	rbx, 1
	je	.L1138
.L1139:
	mov	rdx, rbp
	mov	rsi, rbx
	mov	rdi, r12
	call	fb_StrMid@PLT
	mov	rcx, -1
	mov	rdx, r13
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L1140
.L1136:
	mov	rax, rbx
	pop	rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	pop	rbp
	.cfi_def_cfa_offset 32
	pop	r12
	.cfi_def_cfa_offset 24
	pop	r13
	.cfi_def_cfa_offset 16
	pop	r14
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1138:
	.cfi_restore_state
	xor	ebx, ebx
	mov	rax, rbx
	pop	rbx
	.cfi_def_cfa_offset 40
	pop	rbp
	.cfi_def_cfa_offset 32
	pop	r12
	.cfi_def_cfa_offset 24
	pop	r13
	.cfi_def_cfa_offset 16
	pop	r14
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE42:
	.size	STRRINSTR_, .-STRRINSTR_
	.p2align 4
	.globl	STRREPLACE_
	.type	STRREPLACE_, @function
STRREPLACE_:
.LFB43:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	pxor	xmm0, xmm0
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	mov	r14, rsi
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	mov	rbx, rdi
	mov	rdi, r14
	sub	rsp, 168
	.cfi_def_cfa_offset 224
	mov	QWORD PTR 8[rsp], rsi
	lea	rax, 32[rsp]
	mov	rsi, -1
	mov	QWORD PTR 16[rsp], rdx
	movaps	XMMWORD PTR 32[rsp], xmm0
	mov	QWORD PTR 24[rsp], rax
	mov	QWORD PTR 48[rsp], 0
	call	fb_StrLen@PLT
	mov	rsi, -1
	mov	rdi, rbx
	mov	r15, rax
	mov	QWORD PTR [rsp], rax
	call	fb_StrLen@PLT
	cmp	r15, 1
	mov	rdx, rax
	sbb	eax, eax
	cmp	rdx, 1
	sbb	edx, edx
	or	eax, edx
	jne	.L1146
	lea	r13, 64[rsp]
	xor	r8d, r8d
	mov	ecx, 1
	mov	rsi, -1
	lea	rdx, .LC23[rip]
	mov	rdi, r13
	lea	rbp, 128[rsp]
	call	fb_StrInit@PLT
	mov	rdx, r14
	mov	rsi, rbx
	mov	edi, 1
	call	fb_StrInstr@PLT
	mov	r14d, 1
	mov	r15, rax
	test	rax, rax
	jle	.L1147
	lea	r12, 96[rsp]
	.p2align 4,,10
	.p2align 3
.L1148:
	mov	rdx, r15
	mov	rsi, r14
	mov	rdi, rbx
	sub	rdx, r14
	call	fb_StrMid@PLT
	mov	rcx, QWORD PTR 16[rsp]
	pxor	xmm1, xmm1
	mov	r8, -1
	mov	rsi, rax
	mov	rdx, -1
	mov	rdi, r12
	movaps	XMMWORD PTR [r12], xmm1
	mov	QWORD PTR 16[r12], 0
	call	fb_StrConcat@PLT
	pxor	xmm1, xmm1
	mov	rsi, r13
	mov	rdi, rbp
	movaps	XMMWORD PTR 0[rbp], xmm1
	mov	rcx, rax
	mov	r8, -1
	mov	rdx, -1
	mov	QWORD PTR 16[rbp], 0
	call	fb_StrConcat@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, r13
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	rax, QWORD PTR [rsp]
	mov	rdx, QWORD PTR 8[rsp]
	mov	rsi, rbx
	lea	r14, [rax+r15]
	mov	rdi, r14
	call	fb_StrInstr@PLT
	mov	r15, rax
	test	rax, rax
	jg	.L1148
.L1147:
	mov	rdx, -1
	mov	rsi, r14
	mov	rdi, rbx
	call	fb_StrMid@PLT
	pxor	xmm0, xmm0
	mov	rsi, r13
	mov	rdi, rbp
	mov	rcx, rax
	mov	r8, -1
	mov	rdx, -1
	movaps	XMMWORD PTR 128[rsp], xmm0
	mov	QWORD PTR 144[rsp], 0
	call	fb_StrConcat@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, r13
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR 24[rsp]
	xor	r8d, r8d
	mov	rdx, r13
	mov	rcx, -1
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	rdi, r13
	call	fb_StrDelete@PLT
.L1149:
	mov	rdi, QWORD PTR 24[rsp]
	call	fb_StrAllocTempResult@PLT
	add	rsp, 168
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1146:
	.cfi_restore_state
	mov	rdi, QWORD PTR 24[rsp]
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdx, rbx
	mov	rsi, -1
	call	fb_StrInit@PLT
	jmp	.L1149
	.cfi_endproc
.LFE43:
	.size	STRREPLACE_, .-STRREPLACE_
	.p2align 4
	.globl	STRREPEAT_
	.type	STRREPEAT_, @function
STRREPEAT_:
.LFB44:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	pxor	xmm0, xmm0
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	mov	r12, rsi
	mov	rsi, -1
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	mov	rbp, rdi
	mov	rdi, r12
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 104
	.cfi_def_cfa_offset 160
	mov	QWORD PTR 16[rsp], 0
	mov	r13, rsp
	movaps	XMMWORD PTR [rsp], xmm0
	call	fb_StrLen@PLT
	mov	rdx, rax
	xor	eax, eax
	test	rbp, rbp
	setle	al
	neg	eax
	cmp	rdx, 1
	sbb	edx, edx
	or	eax, edx
	jne	.L1153
	lea	rbx, 32[rsp]
	xor	r8d, r8d
	mov	ecx, 1
	mov	rsi, -1
	lea	rdx, .LC23[rip]
	mov	rdi, rbx
	mov	r15d, 1
	call	fb_StrInit@PLT
	lea	r14, 64[rsp]
	.p2align 4,,10
	.p2align 3
.L1154:
	pxor	xmm1, xmm1
	mov	rcx, r12
	mov	rsi, rbx
	mov	rdi, r14
	mov	r8, -1
	movaps	XMMWORD PTR [r14], xmm1
	add	r15, 1
	mov	rdx, -1
	mov	QWORD PTR 16[r14], 0
	call	fb_StrConcat@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, rbx
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrAssign@PLT
	cmp	rbp, r15
	jge	.L1154
.L1156:
	mov	rdi, r13
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdx, rbx
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	rdi, rbx
	call	fb_StrDelete@PLT
.L1155:
	mov	rdi, r13
	call	fb_StrAllocTempResult@PLT
	add	rsp, 104
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1153:
	.cfi_restore_state
	xor	r8d, r8d
	mov	ecx, 1
	mov	rdi, r13
	mov	rsi, -1
	lea	rdx, .LC23[rip]
	call	fb_StrInit@PLT
	jmp	.L1155
	.cfi_endproc
.LFE44:
	.size	STRREPEAT_, .-STRREPEAT_
	.p2align 4
	.globl	STRWORD_
	.type	STRWORD_, @function
STRWORD_:
.LFB45:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	pxor	xmm0, xmm0
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	mov	r12, rdx
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	mov	rbp, rdi
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	mov	rbx, rsi
	sub	rsp, 72
	.cfi_def_cfa_offset 128
	mov	QWORD PTR 16[rsp], rsi
	mov	rsi, -1
	mov	QWORD PTR 48[rsp], 0
	movaps	XMMWORD PTR 32[rsp], xmm0
	call	fb_StrLen@PLT
	mov	rdx, rax
	xor	eax, eax
	test	rbx, rbx
	setle	al
	neg	eax
	cmp	rdx, 1
	sbb	edx, edx
	or	eax, edx
	jne	.L1166
	mov	rsi, -1
	mov	rdi, r12
	lea	r14, .LC27[rip]
	call	fb_StrLen@PLT
	test	rax, rax
	je	.L1190
.L1161:
	mov	rsi, -1
	mov	rdi, rbp
	mov	ebx, 1
	call	fb_StrLen@PLT
	mov	rsi, -1
	mov	rdi, r12
	lea	r15, .LC28[rip]
	mov	r13, rax
	call	fb_StrLen@PLT
	mov	ecx, 2
	mov	rdx, r14
	mov	rdi, r12
	mov	rsi, -1
	mov	QWORD PTR 24[rsp], rax
	call	fb_StrCompare@PLT
	mov	QWORD PTR 8[rsp], 0
	test	eax, eax
	jne	.L1191
.L1164:
	cmp	rbx, r13
	jle	.L1168
	jmp	.L1166
	.p2align 4,,10
	.p2align 3
.L1192:
	add	rbx, 1
	cmp	r13, rbx
	jl	.L1166
.L1168:
	mov	edx, 1
	mov	rsi, rbx
	mov	rdi, rbp
	call	fb_StrMid@PLT
	mov	ecx, 2
	mov	rdx, r14
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	mov	edx, 1
	mov	rsi, rbx
	mov	rdi, rbp
	mov	r12d, eax
	call	fb_StrMid@PLT
	mov	rdx, r15
	mov	ecx, 2
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	cmp	r12d, 1
	mov	edx, eax
	sbb	eax, eax
	cmp	edx, 1
	sbb	edx, edx
	or	eax, edx
	jne	.L1192
	mov	r12, rbx
	cmp	r13, rbx
	jge	.L1173
	jmp	.L1169
	.p2align 4,,10
	.p2align 3
.L1193:
	mov	edx, 1
	mov	rsi, r12
	mov	rdi, rbp
	call	fb_StrMid@PLT
	mov	ecx, 2
	mov	rdx, r15
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	neg	eax
	sbb	eax, eax
	test	eax, eax
	je	.L1169
	add	r12, 1
	cmp	r13, r12
	jl	.L1169
.L1173:
	mov	edx, 1
	mov	rsi, r12
	mov	rdi, rbp
	call	fb_StrMid@PLT
	mov	ecx, 2
	mov	rdx, r14
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	neg	eax
	sbb	eax, eax
	test	eax, eax
	jne	.L1193
.L1169:
	add	QWORD PTR 8[rsp], 1
	mov	rax, QWORD PTR 8[rsp]
	cmp	QWORD PTR 16[rsp], rax
	je	.L1194
	mov	rbx, r12
	cmp	rbx, r13
	jle	.L1168
	.p2align 4,,10
	.p2align 3
.L1166:
	lea	rbx, 32[rsp]
	xor	r8d, r8d
	mov	ecx, 1
	mov	rsi, -1
	lea	rdx, .LC23[rip]
	mov	rdi, rbx
	call	fb_StrInit@PLT
.L1163:
	mov	rdi, rbx
	call	fb_StrAllocTempResult@PLT
	add	rsp, 72
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
.L1190:
	.cfi_restore_state
	xor	r8d, r8d
	mov	ecx, 2
	mov	rdx, r14
	mov	rdi, r12
	mov	rsi, -1
	call	fb_StrAssign@PLT
	jmp	.L1161
.L1191:
	mov	r13d, 1
	jmp	.L1165
	.p2align 4,,10
	.p2align 3
.L1196:
	cmp	QWORD PTR 16[rsp], r13
	je	.L1195
	mov	rcx, QWORD PTR 24[rsp]
	add	r13, 1
	lea	rbx, [rcx+rax]
.L1165:
	mov	rdx, r12
	mov	rsi, rbp
	mov	rdi, rbx
	call	fb_StrInstr@PLT
	test	rax, rax
	jne	.L1196
	mov	rdx, -1
	cmp	QWORD PTR 16[rsp], r13
	jne	.L1166
.L1189:
	mov	rsi, rbx
	mov	rdi, rbp
	lea	rbx, 32[rsp]
	call	fb_StrMid@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, rbx
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	jmp	.L1163
.L1194:
	mov	rdx, r12
	sub	rdx, rbx
	jmp	.L1189
.L1195:
	sub	rax, rbx
	mov	rdx, rax
	jmp	.L1189
	.cfi_endproc
.LFE45:
	.size	STRWORD_, .-STRWORD_
	.section	.rodata.str1.8
	.align 8
.LC110:
	.string	"Expected destination string array in SPLIT: "
	.text
	.p2align 4
	.globl	STRSPLIT_
	.type	STRSPLIT_, @function
STRSPLIT_:
.LFB46:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	mov	r12, rsi
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	mov	rbx, rdi
	mov	rdi, rdx
	sub	rsp, 56
	.cfi_def_cfa_offset 112
	call	fb_TRIM@PLT
	lea	rbp, 16[rsp]
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdx, rax
	mov	rsi, -1
	mov	rdi, rbp
	call	fb_StrInit@PLT
	mov	esi, 1
	mov	rdi, rbp
	call	fb_RIGHT@PLT
	mov	ecx, 2
	lea	rdx, .LC47[rip]
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L1198
	mov	rsi, -1
	mov	rdi, rbx
	call	fb_StrLen@PLT
	test	rax, rax
	jne	.L1199
	sub	rsp, 8
	.cfi_def_cfa_offset 120
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	xor	r9d, r9d
	xor	ecx, ecx
	push	0
	.cfi_def_cfa_offset 128
	mov	r8, -1
	mov	rsi, rbp
	mov	edx, 1
	call	ARRAYCREATE_
	mov	rdi, rbp
	mov	BYTE PTR 24[rsp], al
	call	fb_StrDelete@PLT
	pop	r8
	.cfi_def_cfa_offset 120
	pop	r9
	.cfi_def_cfa_offset 112
	movzx	eax, BYTE PTR 8[rsp]
	add	rsp, 56
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1198:
	.cfi_restore_state
	mov	esi, 44
	lea	rdi, .LC110[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	edx, 1
	mov	rsi, rbp
	xor	edi, edi
	call	fb_PrintString@PLT
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	xor	eax, eax
.L1204:
.L1230:
	add	rsp, 56
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1199:
	.cfi_restore_state
	mov	rsi, -1
	mov	rdi, r12
	call	fb_StrLen@PLT
	mov	r13, rax
	test	rax, rax
	jne	.L1228
	mov	rsi, -1
	mov	rdi, rbx
	call	fb_StrLen@PLT
	sub	rsp, 8
	.cfi_def_cfa_offset 120
	mov	rsi, rbp
	xor	r9d, r9d
	push	0
	.cfi_def_cfa_offset 128
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	lea	r14, -1[rax]
	xor	ecx, ecx
	mov	r8, r14
	mov	edx, 1
	call	ARRAYCREATE_
	pop	rsi
	.cfi_def_cfa_offset 120
	pop	rdi
	.cfi_def_cfa_offset 112
	test	al, al
	je	.L1207
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	rsi, rbp
	xor	r12d, r12d
	call	ARRAYFIND_
	mov	r15, rax
	test	r14, r14
	js	.L1227
	.p2align 4,,10
	.p2align 3
.L1208:
	add	r13, 1
	mov	edx, 1
	mov	rdi, rbx
	mov	rsi, r13
	call	fb_StrMid@PLT
	mov	rdi, QWORD PTR 80[r15]
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdx, rax
	mov	rsi, -1
	add	rdi, r12
	add	r12, 24
	call	fb_StrAssign@PLT
	cmp	r14, r13
	jge	.L1208
.L1227:
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	add	rsp, 56
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	mov	eax, 1
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1228:
	.cfi_restore_state
	mov	rsi, -1
	mov	rdi, r12
	call	fb_StrLen@PLT
	mov	rdx, r12
	mov	rsi, rbx
	mov	edi, 1
	mov	r13, rax
	call	fb_StrInstr@PLT
	test	rax, rax
	jle	.L1214
	mov	r15d, 1
	.p2align 4,,10
	.p2align 3
.L1206:
	lea	rdi, 0[r13+rax]
	mov	rdx, r12
	mov	rsi, rbx
	mov	r14, r15
	add	r15, 1
	call	fb_StrInstr@PLT
	test	rax, rax
	jg	.L1206
.L1205:
	sub	rsp, 8
	.cfi_def_cfa_offset 120
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	xor	ecx, ecx
	xor	r9d, r9d
	push	0
	.cfi_def_cfa_offset 128
	mov	edx, 1
	mov	r8, r14
	mov	rsi, rbp
	call	ARRAYCREATE_
	pop	rdx
	.cfi_def_cfa_offset 120
	pop	rcx
	.cfi_def_cfa_offset 112
	test	al, al
	je	.L1207
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	rsi, rbp
	xor	r14d, r14d
	call	ARRAYFIND_
	mov	rdx, r12
	mov	rsi, rbx
	mov	edi, 1
	mov	r15, rax
	call	fb_StrInstr@PLT
	mov	ecx, 1
	mov	r9, rax
	test	rax, rax
	jle	.L1229
	.p2align 4,,10
	.p2align 3
.L1212:
	mov	rdx, r9
	mov	rsi, rcx
	mov	rdi, rbx
	mov	QWORD PTR 8[rsp], r9
	sub	rdx, rcx
	call	fb_StrMid@PLT
	lea	rcx, [r14+r14*2]
	xor	r8d, r8d
	mov	rsi, -1
	mov	rdx, rax
	mov	rax, QWORD PTR 80[r15]
	add	r14, 1
	lea	rdi, [rax+rcx*8]
	mov	rcx, -1
	call	fb_StrAssign@PLT
	mov	r9, QWORD PTR 8[rsp]
	mov	rdx, r12
	mov	rsi, rbx
	lea	rcx, 0[r13+r9]
	mov	rdi, rcx
	mov	QWORD PTR 8[rsp], rcx
	call	fb_StrInstr@PLT
	mov	rcx, QWORD PTR 8[rsp]
	test	rax, rax
	mov	r9, rax
	jg	.L1212
	lea	r12, [r14+r14*2]
	sal	r12, 3
.L1213:
	mov	rsi, rcx
	mov	rdi, rbx
	mov	rdx, -1
	call	fb_StrMid@PLT
	mov	rdi, QWORD PTR 80[r15]
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdx, rax
	mov	rsi, -1
	add	rdi, r12
	call	fb_StrAssign@PLT
	jmp	.L1227
	.p2align 4,,10
	.p2align 3
.L1207:
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	xor	eax, eax
	jmp	.L1230
.L1214:
	xor	r14d, r14d
	jmp	.L1205
.L1229:
	xor	r12d, r12d
	jmp	.L1213
	.cfi_endproc
.LFE46:
	.size	STRSPLIT_, .-STRSPLIT_
	.section	.rodata.str1.1
.LC111:
	.string	"Expected 1D array in JOIN$: "
	.text
	.p2align 4
	.globl	STRJOIN_
	.type	STRJOIN_, @function
STRJOIN_:
.LFB47:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	pxor	xmm0, xmm0
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	mov	rbp, rdi
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 120
	.cfi_def_cfa_offset 176
	mov	QWORD PTR 8[rsp], rsi
	mov	rsi, rdi
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	lea	rax, 16[rsp]
	mov	QWORD PTR [rsp], rax
	mov	QWORD PTR 32[rsp], 0
	movaps	XMMWORD PTR 16[rsp], xmm0
	call	ARRAYFIND_
	cmp	QWORD PTR 32[rax], 1
	mov	rbx, rax
	setne	al
	movzx	eax, al
	neg	eax
	cmp	rbx, 1
	sbb	edx, edx
	or	eax, edx
	jne	.L1232
	mov	r13, QWORD PTR 48[rbx]
	sub	r13, QWORD PTR 40[rbx]
	lea	rdx, 1[r13]
	test	rdx, rdx
	jle	.L1234
	movsx	edx, BYTE PTR 24[rbx]
	cmp	QWORD PTR 72[rbx], 0
	sete	sil
	xor	ecx, ecx
	test	dl, dl
	sete	cl
	and	ecx, esi
	neg	ecx
	cmp	QWORD PTR 80[rbx], 0
	cmovne	edx, eax
	neg	edx
	or	ecx, edx
	jne	.L1234
	lea	rbp, 48[rsp]
	xor	r8d, r8d
	mov	ecx, 1
	xor	r15d, r15d
	lea	rdx, .LC23[rip]
	mov	rsi, -1
	mov	rdi, rbp
	call	fb_StrInit@PLT
	lea	r12, 80[rsp]
	jmp	.L1237
	.p2align 4,,10
	.p2align 3
.L1244:
	mov	rax, QWORD PTR 72[rbx]
	movsd	xmm0, QWORD PTR [rax+r15*8]
	call	fb_DoubleToStr@PLT
	mov	rdi, rax
	call	fb_TRIM@PLT
	pxor	xmm2, xmm2
	mov	QWORD PTR 16[r12], 0
	mov	rcx, rax
	movaps	XMMWORD PTR [r12], xmm2
.L1243:
.L1239:
.L1240:
	mov	r8, -1
	mov	rdx, -1
	mov	rsi, rbp
	mov	rdi, r12
	call	fb_StrConcat@PLT
	xor	r8d, r8d
	mov	rdi, rbp
	lea	r14, 1[r15]
	mov	rdx, rax
	mov	rcx, -1
	mov	rsi, -1
	call	fb_StrAssign@PLT
	cmp	r13, r15
	je	.L1241
	pxor	xmm1, xmm1
	mov	rcx, QWORD PTR 8[rsp]
	mov	rsi, rbp
	mov	rdi, r12
	movaps	XMMWORD PTR [r12], xmm1
	mov	r8, -1
	mov	r15, r14
	mov	rdx, -1
	mov	QWORD PTR 16[r12], 0
	call	fb_StrConcat@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, rbp
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrAssign@PLT
.L1237:
	cmp	BYTE PTR 24[rbx], 0
	je	.L1244
	pxor	xmm3, xmm3
	lea	rax, [r15+r15*2]
	mov	QWORD PTR 16[r12], 0
	movaps	XMMWORD PTR [r12], xmm3
	mov	rdx, QWORD PTR 80[rbx]
	lea	rcx, [rdx+rax*8]
	jmp	.L1243
	.p2align 4,,10
	.p2align 3
.L1232:
	mov	esi, 28
	lea	rdi, .LC111[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	edx, 1
	mov	rsi, rbp
	xor	edi, edi
	call	fb_PrintString@PLT
.L1234:
	mov	rdi, QWORD PTR [rsp]
	xor	r8d, r8d
	mov	ecx, 1
	lea	rdx, .LC23[rip]
	mov	rsi, -1
	call	fb_StrInit@PLT
.L1235:
	mov	rdi, QWORD PTR [rsp]
	call	fb_StrAllocTempResult@PLT
	add	rsp, 120
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1241:
	.cfi_restore_state
	mov	rdi, QWORD PTR [rsp]
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdx, rbp
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	jmp	.L1235
	.cfi_endproc
.LFE47:
	.size	STRJOIN_, .-STRJOIN_
	.section	.rodata.str1.8
	.align 8
.LC112:
	.string	"Base out of range in BASE$ (must be 2..36)"
	.align 8
.LC113:
	.string	"0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ"
	.text
	.p2align 4
	.globl	STRTOBASE_
	.type	STRTOBASE_, @function
STRTOBASE_:
.LFB48:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	pxor	xmm1, xmm1
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 136
	.cfi_def_cfa_offset 192
	lea	rax, 32[rsp]
	movaps	XMMWORD PTR 32[rsp], xmm1
	mov	QWORD PTR 16[rsp], rax
	xor	eax, eax
	cmp	rdi, 1
	mov	QWORD PTR 48[rsp], 0
	setle	al
	xor	edx, edx
	neg	eax
	cmp	rdi, 36
	setg	dl
	neg	edx
	or	eax, edx
	jne	.L1246
	mov	rbp, rdi
	lea	rbx, 64[rsp]
	lea	r12, 96[rsp]
	mov	r13, rsi
	call	fb_FIXDouble@PLT
	call	nearbyint@PLT
	mov	ecx, 1
	lea	rdx, .LC23[rip]
	mov	rdi, rbx
	cvttsd2si	rax, xmm0
	mov	rsi, -1
	mov	r10, rax
	mov	QWORD PTR 24[rsp], rax
	neg	r10
	cmovs	r10, rax
	xor	r8d, r8d
	mov	r15, r10
	call	fb_StrInit@PLT
	test	r15, r15
	je	.L1260
	.p2align 4,,10
	.p2align 3
.L1252:
	mov	rax, r15
	xor	edx, edx
	mov	esi, 36
	div	rbp
	lea	rdi, .LC113[rip]
	mov	QWORD PTR 8[rsp], rdx
	mov	r14, rax
	call	fb_StrAllocTempDescZEx@PLT
	mov	rdx, QWORD PTR 8[rsp]
	mov	rdi, rax
	lea	rsi, 1[rdx]
	mov	edx, 1
	call	fb_StrMid@PLT
	pxor	xmm2, xmm2
	mov	rcx, rbx
	mov	rdi, r12
	mov	rsi, rax
	movaps	XMMWORD PTR [r12], xmm2
	mov	r8, -1
	mov	rdx, -1
	mov	QWORD PTR 16[r12], 0
	call	fb_StrConcat@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, rbx
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	rax, r15
	mov	r15, r14
	cmp	rax, rbp
	jnb	.L1252
.L1251:
	lea	rbp, .LC37[rip]
	jmp	.L1250
	.p2align 4,,10
	.p2align 3
.L1253:
	lea	rdi, 96[rsp]
	pxor	xmm0, xmm0
	mov	rcx, rbx
	mov	rsi, rbp
	mov	r8, -1
	mov	edx, 2
	movaps	XMMWORD PTR 96[rsp], xmm0
	mov	QWORD PTR 112[rsp], 0
	call	fb_StrConcat@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, rbx
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrAssign@PLT
.L1250:
	mov	rsi, -1
	mov	rdi, rbx
	call	fb_StrLen@PLT
	cmp	rax, r13
	jl	.L1253
	cmp	QWORD PTR 24[rsp], 0
	js	.L1261
.L1254:
	mov	rdi, QWORD PTR 16[rsp]
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdx, rbx
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	rdi, rbx
	call	fb_StrDelete@PLT
.L1249:
	mov	rdi, QWORD PTR 16[rsp]
	call	fb_StrAllocTempResult@PLT
	add	rsp, 136
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1246:
	.cfi_restore_state
	mov	esi, 42
	lea	rdi, .LC112[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edi, edi
	mov	edx, 1
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	rdi, QWORD PTR 16[rsp]
	xor	r8d, r8d
	mov	ecx, 1
	lea	rdx, .LC23[rip]
	mov	rsi, -1
	call	fb_StrInit@PLT
	jmp	.L1249
	.p2align 4,,10
	.p2align 3
.L1261:
	lea	rdi, 96[rsp]
	pxor	xmm0, xmm0
	mov	rcx, rbx
	mov	r8, -1
	mov	edx, 2
	lea	rsi, .LC43[rip]
	movaps	XMMWORD PTR 96[rsp], xmm0
	mov	QWORD PTR 112[rsp], 0
	call	fb_StrConcat@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, rbx
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrAssign@PLT
	jmp	.L1254
	.p2align 4,,10
	.p2align 3
.L1260:
	xor	r8d, r8d
	mov	ecx, 2
	mov	rdi, rbx
	mov	rsi, -1
	lea	rdx, .LC37[rip]
	call	fb_StrAssign@PLT
	jmp	.L1251
	.cfi_endproc
.LFE48:
	.size	STRTOBASE_, .-STRTOBASE_
	.p2align 4
	.globl	STRFORMAT_
	.type	STRFORMAT_, @function
STRFORMAT_:
.LFB49:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 120
	.cfi_def_cfa_offset 176
	movsd	QWORD PTR [rsp], xmm0
	pxor	xmm0, xmm0
	lea	rbx, 48[rsp]
	lea	rbp, 16[rsp]
	movaps	XMMWORD PTR 16[rsp], xmm0
	mov	QWORD PTR 32[rsp], 0
	call	fb_TRIM@PLT
	xor	r8d, r8d
	mov	rdi, rbx
	mov	rsi, -1
	mov	rdx, rax
	mov	rcx, -1
	call	fb_StrInit@PLT
	mov	rsi, -1
	mov	rdi, rbx
	call	fb_StrLen@PLT
	test	rax, rax
	je	.L1263
	lea	r13, .LC40[rip]
	mov	esi, 1
	mov	rdi, r13
	call	fb_StrAllocTempDescZEx@PLT
	mov	rsi, rbx
	mov	edi, 1
	mov	rdx, rax
	call	fb_StrInstr@PLT
	mov	r12, rax
	test	rax, rax
	jle	.L1276
	mov	rsi, -1
	mov	rdi, rbx
	call	fb_StrLen@PLT
	pxor	xmm1, xmm1
	movsd	xmm0, QWORD PTR .LC115[rip]
	sub	rax, r12
	lea	r12, 80[rsp]
	cvtsi2sd	xmm1, rax
	mov	r14, rax
	call	pow@PLT
	movsd	QWORD PTR 8[rsp], xmm0
	movsd	xmm0, QWORD PTR [rsp]
	call	fb_SGNDouble@PLT
	pxor	xmm0, xmm0
	movsd	xmm1, QWORD PTR [rsp]
	cvtsi2sd	xmm0, eax
	mulsd	xmm1, QWORD PTR 8[rsp]
	mulsd	xmm0, QWORD PTR .LC114[rip]
	addsd	xmm0, xmm1
	call	fb_FIXDouble@PLT
	divsd	xmm0, QWORD PTR 8[rsp]
	call	fb_DoubleToStr@PLT
	mov	rdi, rax
	call	fb_TRIM@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, r12
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	esi, 1
	mov	rdi, r13
	call	fb_StrAllocTempDescZEx@PLT
	mov	rsi, r12
	mov	edi, 1
	mov	rdx, rax
	call	fb_StrInstr@PLT
	mov	r15, rax
	test	rax, rax
	jne	.L1277
	xor	r8d, r8d
	mov	ecx, 2
	mov	rdx, r13
	mov	rdi, r12
	mov	rsi, -1
	call	fb_StrConcatAssign@PLT
	mov	esi, 1
	lea	rdi, .LC37[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	rdi, r14
	mov	rsi, rax
.L1274:
	call	fb_StrFill2@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, r12
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrConcatAssign@PLT
.L1268:
.L1270:
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdx, r12
	mov	rdi, rbp
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	rdi, r12
	call	fb_StrDelete@PLT
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	jmp	.L1266
	.p2align 4,,10
	.p2align 3
.L1263:
	movsd	xmm0, QWORD PTR [rsp]
.L1275:
	call	fb_DoubleToStr@PLT
	mov	rdi, rax
	call	fb_TRIM@PLT
	mov	rdi, rbp
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	rdi, rbx
	call	fb_StrDelete@PLT
.L1266:
	mov	rdi, rbp
	call	fb_StrAllocTempResult@PLT
	add	rsp, 120
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1276:
	.cfi_restore_state
	movsd	xmm0, QWORD PTR [rsp]
	call	fb_SGNDouble@PLT
	pxor	xmm0, xmm0
	cvtsi2sd	xmm0, eax
	mulsd	xmm0, QWORD PTR .LC114[rip]
	addsd	xmm0, QWORD PTR [rsp]
	call	fb_FIXDouble@PLT
	jmp	.L1275
	.p2align 4,,10
	.p2align 3
.L1277:
	mov	rsi, -1
	mov	rdi, r12
	call	fb_StrLen@PLT
	mov	r13, rax
	sub	rax, r15
	cmp	r14, rax
	jle	.L1270
	mov	esi, 1
	lea	rdi, .LC37[rip]
	call	fb_StrAllocTempDescZEx@PLT
	lea	rdi, [r14+r15]
	mov	rsi, rax
	sub	rdi, r13
	jmp	.L1274
	.cfi_endproc
.LFE49:
	.size	STRFORMAT_, .-STRFORMAT_
	.p2align 4
	.globl	MATHNAN_
	.type	MATHNAN_, @function
MATHNAN_:
.LFB50:
	.cfi_startproc
	endbr64
	pxor	xmm0, xmm0
	divsd	xmm0, xmm0
	ret
	.cfi_endproc
.LFE50:
	.size	MATHNAN_, .-MATHNAN_
	.p2align 4
	.globl	MATHABS_
	.type	MATHABS_, @function
MATHABS_:
.LFB51:
	.cfi_startproc
	endbr64
	andpd	xmm0, XMMWORD PTR .LC18[rip]
	ret
	.cfi_endproc
.LFE51:
	.size	MATHABS_, .-MATHABS_
	.p2align 4
	.globl	MATHSGN_
	.type	MATHSGN_, @function
MATHSGN_:
.LFB52:
	.cfi_startproc
	endbr64
	sub	rsp, 8
	.cfi_def_cfa_offset 16
	call	fb_SGNDouble@PLT
	pxor	xmm0, xmm0
	add	rsp, 8
	.cfi_def_cfa_offset 8
	cvtsi2sd	xmm0, eax
	ret
	.cfi_endproc
.LFE52:
	.size	MATHSGN_, .-MATHSGN_
	.section	.rodata.str1.8
	.align 8
.LC118:
	.string	"Domain error in SQR/SQRT (negative argument)"
	.text
	.p2align 4
	.globl	MATHSQRT_
	.type	MATHSQRT_, @function
MATHSQRT_:
.LFB53:
	.cfi_startproc
	endbr64
	pxor	xmm1, xmm1
	sub	rsp, 24
	.cfi_def_cfa_offset 32
	mov	QWORD PTR 8[rsp], 0
	comisd	xmm1, xmm0
	ja	.L1283
	sqrtsd	xmm0, xmm0
	add	rsp, 24
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1283:
	.cfi_restore_state
.L1284:
	mov	esi, 44
	lea	rdi, .LC118[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	pxor	xmm0, xmm0
	add	rsp, 24
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE53:
	.size	MATHSQRT_, .-MATHSQRT_
	.p2align 4
	.globl	MATHFLOOR_
	.type	MATHFLOOR_, @function
MATHFLOOR_:
.LFB54:
	.cfi_startproc
	endbr64
	movsd	xmm2, QWORD PTR .LC20[rip]
	movsd	xmm3, QWORD PTR .LC17[rip]
	movapd	xmm1, xmm0
	andpd	xmm1, xmm2
	ucomisd	xmm3, xmm1
	jbe	.L1287
	cvttsd2si	rax, xmm0
	pxor	xmm1, xmm1
	movsd	xmm4, QWORD PTR .LC19[rip]
	cvtsi2sd	xmm1, rax
	movapd	xmm3, xmm1
	cmpnlesd	xmm3, xmm0
	andpd	xmm3, xmm4
	subsd	xmm1, xmm3
	andpd	xmm1, xmm2
	andnpd	xmm2, xmm0
	orpd	xmm1, xmm2
	movapd	xmm0, xmm1
.L1287:
	ret
	.cfi_endproc
.LFE54:
	.size	MATHFLOOR_, .-MATHFLOOR_
	.p2align 4
	.globl	MATHCEIL_
	.type	MATHCEIL_, @function
MATHCEIL_:
.LFB55:
	.cfi_startproc
	endbr64
	movsd	xmm3, QWORD PTR .LC20[rip]
	movsd	xmm4, QWORD PTR .LC17[rip]
	movapd	xmm2, xmm0
	movapd	xmm1, xmm0
	andpd	xmm2, xmm3
	ucomisd	xmm4, xmm2
	jbe	.L1289
	cvttsd2si	rax, xmm0
	pxor	xmm2, xmm2
	movsd	xmm4, QWORD PTR .LC19[rip]
	cvtsi2sd	xmm2, rax
	movapd	xmm0, xmm2
	cmpnlesd	xmm0, xmm1
	andpd	xmm0, xmm4
	subsd	xmm2, xmm0
	andpd	xmm2, xmm3
	andnpd	xmm3, xmm1
	orpd	xmm2, xmm3
	movapd	xmm0, xmm2
.L1289:
	comisd	xmm1, xmm0
	jbe	.L1288
	addsd	xmm0, QWORD PTR .LC19[rip]
.L1290:
.L1288:
	ret
	.cfi_endproc
.LFE55:
	.size	MATHCEIL_, .-MATHCEIL_
	.p2align 4
	.globl	MATHFIX_
	.type	MATHFIX_, @function
MATHFIX_:
.LFB56:
	.cfi_startproc
	endbr64
	jmp	fb_FIXDouble@PLT
	.cfi_endproc
.LFE56:
	.size	MATHFIX_, .-MATHFIX_
	.p2align 4
	.globl	MATHFRAC_
	.type	MATHFRAC_, @function
MATHFRAC_:
.LFB57:
	.cfi_startproc
	endbr64
	sub	rsp, 24
	.cfi_def_cfa_offset 32
	movsd	QWORD PTR 8[rsp], xmm0
	call	fb_FIXDouble@PLT
	movsd	xmm1, QWORD PTR 8[rsp]
	add	rsp, 24
	.cfi_def_cfa_offset 8
	subsd	xmm1, xmm0
	movapd	xmm0, xmm1
	ret
	.cfi_endproc
.LFE57:
	.size	MATHFRAC_, .-MATHFRAC_
	.section	.rodata.str1.1
.LC119:
	.string	"Division by zero in REMAINDER"
	.text
	.p2align 4
	.globl	MATHREMAINDER_
	.type	MATHREMAINDER_, @function
MATHREMAINDER_:
.LFB58:
	.cfi_startproc
	endbr64
	movapd	xmm2, xmm0
	pxor	xmm0, xmm0
	sub	rsp, 40
	.cfi_def_cfa_offset 48
	mov	QWORD PTR 24[rsp], 0
	ucomisd	xmm1, xmm0
	jp	.L1300
	jne	.L1300
.L1299:
	mov	esi, 29
	lea	rdi, .LC119[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	pxor	xmm0, xmm0
	add	rsp, 40
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	divsd	xmm0, xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L1300:
	.cfi_restore_state
	movapd	xmm0, xmm2
	movsd	QWORD PTR 8[rsp], xmm2
	divsd	xmm0, xmm1
	movsd	QWORD PTR [rsp], xmm1
	call	fb_FIXDouble@PLT
	movsd	xmm1, QWORD PTR [rsp]
	movsd	xmm2, QWORD PTR 8[rsp]
	add	rsp, 40
	.cfi_def_cfa_offset 8
	mulsd	xmm1, xmm0
	subsd	xmm2, xmm1
	movapd	xmm0, xmm2
	ret
	.cfi_endproc
.LFE58:
	.size	MATHREMAINDER_, .-MATHREMAINDER_
	.p2align 4
	.globl	MATHROUND_
	.type	MATHROUND_, @function
MATHROUND_:
.LFB59:
	.cfi_startproc
	endbr64
	sub	rsp, 40
	.cfi_def_cfa_offset 48
	mov	QWORD PTR 24[rsp], 0
	movsd	QWORD PTR [rsp], xmm0
	test	rdi, rdi
	jle	.L1308
.L1304:
	pxor	xmm1, xmm1
	movsd	xmm0, QWORD PTR .LC115[rip]
	cvtsi2sd	xmm1, rdi
	call	pow@PLT
	movsd	QWORD PTR 8[rsp], xmm0
	movsd	xmm0, QWORD PTR [rsp]
	call	fb_SGNDouble@PLT
	pxor	xmm0, xmm0
	movsd	xmm1, QWORD PTR [rsp]
	cvtsi2sd	xmm0, eax
	mulsd	xmm1, QWORD PTR 8[rsp]
	mulsd	xmm0, QWORD PTR .LC114[rip]
	addsd	xmm0, xmm1
	call	fb_FIXDouble@PLT
	divsd	xmm0, QWORD PTR 8[rsp]
	add	rsp, 40
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1308:
	.cfi_restore_state
	call	fb_SGNDouble@PLT
	pxor	xmm0, xmm0
	cvtsi2sd	xmm0, eax
	mulsd	xmm0, QWORD PTR .LC114[rip]
	addsd	xmm0, QWORD PTR [rsp]
	add	rsp, 40
	.cfi_def_cfa_offset 8
	jmp	fb_FIXDouble@PLT
	.cfi_endproc
.LFE59:
	.size	MATHROUND_, .-MATHROUND_
	.p2align 4
	.globl	MATHMIN_
	.type	MATHMIN_, @function
MATHMIN_:
.LFB60:
	.cfi_startproc
	endbr64
.L1310:
	pxor	xmm0, xmm0
	test	rsi, rsi
	jle	.L1309
	mov	rax, QWORD PTR [rdi]
	movsd	xmm0, QWORD PTR [rax]
	cmp	rsi, 1
	je	.L1309
	add	rax, 8
	mov	edx, 1
	.p2align 4,,10
	.p2align 3
.L1314:
	movsd	xmm1, QWORD PTR [rax]
	add	rdx, 1
	add	rax, 8
	minsd	xmm1, xmm0
	movapd	xmm0, xmm1
	cmp	rsi, rdx
	jne	.L1314
.L1311:
.L1309:
	ret
	.cfi_endproc
.LFE60:
	.size	MATHMIN_, .-MATHMIN_
	.p2align 4
	.globl	MATHMAX_
	.type	MATHMAX_, @function
MATHMAX_:
.LFB61:
	.cfi_startproc
	endbr64
.L1322:
	pxor	xmm0, xmm0
	test	rsi, rsi
	jle	.L1321
	mov	rax, QWORD PTR [rdi]
	movsd	xmm0, QWORD PTR [rax]
	cmp	rsi, 1
	je	.L1321
	add	rax, 8
	mov	edx, 1
	.p2align 4,,10
	.p2align 3
.L1326:
	movsd	xmm1, QWORD PTR [rax]
	add	rdx, 1
	add	rax, 8
	maxsd	xmm1, xmm0
	movapd	xmm0, xmm1
	cmp	rsi, rdx
	jne	.L1326
.L1323:
.L1321:
	ret
	.cfi_endproc
.LFE61:
	.size	MATHMAX_, .-MATHMAX_
	.p2align 4
	.globl	MATHSIN_
	.type	MATHSIN_, @function
MATHSIN_:
.LFB62:
	.cfi_startproc
	endbr64
	jmp	sin@PLT
	.cfi_endproc
.LFE62:
	.size	MATHSIN_, .-MATHSIN_
	.p2align 4
	.globl	MATHCOS_
	.type	MATHCOS_, @function
MATHCOS_:
.LFB63:
	.cfi_startproc
	endbr64
	jmp	cos@PLT
	.cfi_endproc
.LFE63:
	.size	MATHCOS_, .-MATHCOS_
	.p2align 4
	.globl	MATHTAN_
	.type	MATHTAN_, @function
MATHTAN_:
.LFB64:
	.cfi_startproc
	endbr64
	jmp	tan@PLT
	.cfi_endproc
.LFE64:
	.size	MATHTAN_, .-MATHTAN_
	.section	.rodata.str1.8
	.align 8
.LC121:
	.string	"Domain error in ASIN (must be between -1 and 1)"
	.text
	.p2align 4
	.globl	MATHASIN_
	.type	MATHASIN_, @function
MATHASIN_:
.LFB65:
	.cfi_startproc
	endbr64
	movsd	xmm1, QWORD PTR .LC120[rip]
	xor	eax, eax
	comisd	xmm1, xmm0
	seta	al
	xor	edx, edx
	neg	eax
	comisd	xmm0, QWORD PTR .LC19[rip]
	seta	dl
	neg	edx
	or	eax, edx
	jne	.L1337
	jmp	asin@PLT
	.p2align 4,,10
	.p2align 3
.L1337:
.L1338:
	sub	rsp, 8
	.cfi_def_cfa_offset 16
	mov	esi, 47
	lea	rdi, .LC121[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	pxor	xmm0, xmm0
	add	rsp, 8
	.cfi_def_cfa_offset 8
	divsd	xmm0, xmm0
	ret
	.cfi_endproc
.LFE65:
	.size	MATHASIN_, .-MATHASIN_
	.section	.rodata.str1.8
	.align 8
.LC122:
	.string	"Domain error in ACOS (must be between -1 and 1)"
	.text
	.p2align 4
	.globl	MATHACOS_
	.type	MATHACOS_, @function
MATHACOS_:
.LFB66:
	.cfi_startproc
	endbr64
	movsd	xmm1, QWORD PTR .LC120[rip]
	xor	eax, eax
	comisd	xmm1, xmm0
	seta	al
	xor	edx, edx
	neg	eax
	comisd	xmm0, QWORD PTR .LC19[rip]
	seta	dl
	neg	edx
	or	eax, edx
	jne	.L1342
	jmp	acos@PLT
	.p2align 4,,10
	.p2align 3
.L1342:
.L1343:
	sub	rsp, 8
	.cfi_def_cfa_offset 16
	mov	esi, 47
	lea	rdi, .LC122[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	pxor	xmm0, xmm0
	add	rsp, 8
	.cfi_def_cfa_offset 8
	divsd	xmm0, xmm0
	ret
	.cfi_endproc
.LFE66:
	.size	MATHACOS_, .-MATHACOS_
	.p2align 4
	.globl	MATHATAN_
	.type	MATHATAN_, @function
MATHATAN_:
.LFB67:
	.cfi_startproc
	endbr64
	jmp	atan@PLT
	.cfi_endproc
.LFE67:
	.size	MATHATAN_, .-MATHATAN_
	.p2align 4
	.globl	MATHATAN2_
	.type	MATHATAN2_, @function
MATHATAN2_:
.LFB68:
	.cfi_startproc
	endbr64
	jmp	atan2@PLT
	.cfi_endproc
.LFE68:
	.size	MATHATAN2_, .-MATHATAN2_
	.p2align 4
	.globl	MATHEXP_
	.type	MATHEXP_, @function
MATHEXP_:
.LFB69:
	.cfi_startproc
	endbr64
	jmp	exp@PLT
	.cfi_endproc
.LFE69:
	.size	MATHEXP_, .-MATHEXP_
	.section	.rodata.str1.8
	.align 8
.LC123:
	.string	"Domain error in LOG/LN (argument must be > 0)"
	.align 8
.LC124:
	.string	"Domain error in LOG base (must be > 0 and <> 1)"
	.text
	.p2align 4
	.globl	MATHLOG_
	.type	MATHLOG_, @function
MATHLOG_:
.LFB70:
	.cfi_startproc
	endbr64
	pxor	xmm2, xmm2
	sub	rsp, 40
	.cfi_def_cfa_offset 48
	mov	QWORD PTR 24[rsp], 0
	comisd	xmm2, xmm0
	jnb	.L1350
	test	dil, dil
	je	.L1360
	xor	edx, edx
	comisd	xmm2, xmm1
	mov	ecx, 0
	setnb	dl
	xor	eax, eax
	neg	edx
	ucomisd	xmm1, QWORD PTR .LC19[rip]
	setnp	al
	cmovne	eax, ecx
	neg	eax
	or	edx, eax
	jne	.L1361
	movsd	QWORD PTR 8[rsp], xmm1
	call	log@PLT
	movsd	xmm1, QWORD PTR 8[rsp]
	movsd	QWORD PTR [rsp], xmm0
	movapd	xmm0, xmm1
	call	log@PLT
	movsd	xmm2, QWORD PTR [rsp]
	add	rsp, 40
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	divsd	xmm2, xmm0
	movapd	xmm0, xmm2
	ret
	.p2align 4,,10
	.p2align 3
.L1360:
	.cfi_restore_state
	add	rsp, 40
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	jmp	log@PLT
	.p2align 4,,10
	.p2align 3
.L1350:
	.cfi_restore_state
	mov	esi, 45
	lea	rdi, .LC123[rip]
.L1359:
.L1353:
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	pxor	xmm2, xmm2
	add	rsp, 40
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	divsd	xmm2, xmm2
	movapd	xmm0, xmm2
	ret
	.p2align 4,,10
	.p2align 3
.L1361:
	.cfi_restore_state
	mov	esi, 47
	lea	rdi, .LC124[rip]
	jmp	.L1359
	.cfi_endproc
.LFE70:
	.size	MATHLOG_, .-MATHLOG_
	.section	.rodata.str1.8
	.align 8
.LC126:
	.string	"Domain error in LOG10 (argument must be > 0)"
	.text
	.p2align 4
	.globl	MATHLOG10_
	.type	MATHLOG10_, @function
MATHLOG10_:
.LFB71:
	.cfi_startproc
	endbr64
	pxor	xmm1, xmm1
	sub	rsp, 8
	.cfi_def_cfa_offset 16
	comisd	xmm1, xmm0
	jnb	.L1363
	call	log@PLT
	mulsd	xmm0, QWORD PTR .LC125[rip]
	add	rsp, 8
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1363:
	.cfi_restore_state
.L1364:
	mov	esi, 44
	lea	rdi, .LC126[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	pxor	xmm1, xmm1
	add	rsp, 8
	.cfi_def_cfa_offset 8
	divsd	xmm1, xmm1
	movapd	xmm0, xmm1
	ret
	.cfi_endproc
.LFE71:
	.size	MATHLOG10_, .-MATHLOG10_
	.p2align 4
	.globl	MATHTANH_
	.type	MATHTANH_, @function
MATHTANH_:
.LFB72:
	.cfi_startproc
	endbr64
	comisd	xmm0, QWORD PTR .LC127[rip]
	ja	.L1368
.L1367:
	movsd	xmm2, QWORD PTR .LC128[rip]
	movsd	xmm1, QWORD PTR .LC120[rip]
	comisd	xmm2, xmm0
	ja	.L1371
	addsd	xmm0, xmm0
	sub	rsp, 8
	.cfi_def_cfa_offset 16
	call	exp@PLT
	movsd	xmm2, QWORD PTR .LC19[rip]
	add	rsp, 8
	.cfi_def_cfa_offset 8
	movapd	xmm1, xmm0
	subsd	xmm1, xmm2
	addsd	xmm0, xmm2
	divsd	xmm1, xmm0
	movapd	xmm0, xmm1
	ret
	.p2align 4,,10
	.p2align 3
.L1368:
	movsd	xmm1, QWORD PTR .LC19[rip]
.L1371:
	movapd	xmm0, xmm1
	ret
	.cfi_endproc
.LFE72:
	.size	MATHTANH_, .-MATHTANH_
	.p2align 4
	.globl	MATHISNAN_
	.type	MATHISNAN_, @function
MATHISNAN_:
.LFB73:
	.cfi_startproc
	endbr64
	ucomisd	xmm0, xmm0
	mov	eax, 0x000000000
	cmovp	rax, QWORD PTR .LC19[rip]
	movq	xmm0, rax
	ret
.L1375:
	.cfi_endproc
.LFE73:
	.size	MATHISNAN_, .-MATHISNAN_
	.p2align 4
	.globl	MATHISINF_
	.type	MATHISINF_, @function
MATHISINF_:
.LFB74:
	.cfi_startproc
	endbr64
.L1380:
	ucomisd	xmm0, xmm0
	pxor	xmm1, xmm1
	jp	.L1379
.L1382:
	andpd	xmm0, XMMWORD PTR .LC18[rip]
	movsd	xmm2, QWORD PTR .LC129[rip]
	movsd	xmm1, QWORD PTR .LC19[rip]
	cmpltsd	xmm2, xmm0
	andpd	xmm1, xmm2
.L1379:
	movapd	xmm0, xmm1
	ret
	.cfi_endproc
.LFE74:
	.size	MATHISINF_, .-MATHISINF_
	.p2align 4
	.globl	DICTLISTNEW_
	.type	DICTLISTNEW_, @function
DICTLISTNEW_:
.LFB75:
	.cfi_startproc
	endbr64
	push	rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	mov	esi, 1
	mov	edi, 24
	call	calloc@PLT
	mov	esi, 1
	mov	edi, 512
	mov	QWORD PTR 8[rax], 16
	mov	rbx, rax
	call	calloc@PLT
	mov	QWORD PTR 16[rbx], rax
	mov	rax, rbx
	pop	rbx
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE75:
	.size	DICTLISTNEW_, .-DICTLISTNEW_
	.p2align 4
	.globl	DICTFIND_
	.type	DICTFIND_, @function
DICTFIND_:
.LFB76:
	.cfi_startproc
	endbr64
	push	r14
	.cfi_def_cfa_offset 16
	.cfi_offset 14, -16
	push	r13
	.cfi_def_cfa_offset 24
	.cfi_offset 13, -24
	push	r12
	.cfi_def_cfa_offset 32
	.cfi_offset 12, -32
	push	rbp
	.cfi_def_cfa_offset 40
	.cfi_offset 6, -40
	mov	rbp, rdi
	push	rbx
	.cfi_def_cfa_offset 48
	.cfi_offset 3, -48
	sub	rsp, 32
	.cfi_def_cfa_offset 80
	test	rdi, rdi
	je	.L1390
	mov	rdi, rsi
	mov	r13, rsp
	xor	r14d, r14d
	call	fb_TRIM@PLT
	xor	esi, esi
	mov	rdi, rax
	call	fb_StrLcase2@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, r13
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	r12, QWORD PTR 0[rbp]
	sub	r12, 1
	jns	.L1391
	jmp	.L1392
	.p2align 4,,10
	.p2align 3
.L1394:
	add	r14, 1
	cmp	r12, r14
	jl	.L1392
.L1391:
	mov	rdi, QWORD PTR 16[rbp]
	mov	rbx, r14
	sal	rbx, 5
	add	rdi, rbx
	call	fb_TRIM@PLT
	xor	esi, esi
	mov	rdi, rax
	call	fb_StrLcase2@PLT
	mov	rcx, -1
	mov	rdx, r13
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L1394
	mov	rdi, r13
	add	rbx, QWORD PTR 16[rbp]
	call	fb_StrDelete@PLT
	add	rsp, 32
	.cfi_remember_state
	.cfi_def_cfa_offset 48
	mov	rax, rbx
	pop	rbx
	.cfi_def_cfa_offset 40
	pop	rbp
	.cfi_def_cfa_offset 32
	pop	r12
	.cfi_def_cfa_offset 24
	pop	r13
	.cfi_def_cfa_offset 16
	pop	r14
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1392:
	.cfi_restore_state
	mov	rdi, r13
	call	fb_StrDelete@PLT
.L1390:
.L1393:
	add	rsp, 32
	.cfi_def_cfa_offset 48
	xor	ebx, ebx
	mov	rax, rbx
	pop	rbx
	.cfi_def_cfa_offset 40
	pop	rbp
	.cfi_def_cfa_offset 32
	pop	r12
	.cfi_def_cfa_offset 24
	pop	r13
	.cfi_def_cfa_offset 16
	pop	r14
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE76:
	.size	DICTFIND_, .-DICTFIND_
	.p2align 4
	.type	DICTCREATE_.part.0, @function
DICTCREATE_.part.0:
.LFB280:
	.cfi_startproc
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	mov	rbx, rdi
	mov	rdi, rsi
	sub	rsp, 56
	.cfi_def_cfa_offset 112
	call	fb_TRIM@PLT
	lea	r13, 16[rsp]
	xor	r8d, r8d
	mov	rsi, -1
	mov	rdi, r13
	mov	rdx, rax
	mov	rcx, -1
	call	fb_StrInit@PLT
	mov	rsi, r13
	mov	rdi, rbx
	call	DICTFIND_
	test	rax, rax
	je	.L1429
	mov	r15, QWORD PTR 24[rax]
	mov	rbp, rax
	test	r15, r15
	je	.L1408
.L1409:
	mov	rdi, QWORD PTR [r15]
	test	rdi, rdi
	je	.L1414
	mov	rax, QWORD PTR 8[r15]
	sub	rax, 1
	mov	QWORD PTR [rsp], rax
	js	.L1411
	xor	ebx, ebx
	xor	r14d, r14d
	lea	r12, .LC23[rip]
	.p2align 4,,10
	.p2align 3
.L1413:
	add	rdi, rbx
	xor	r8d, r8d
	mov	ecx, 1
	mov	rdx, r12
	mov	rsi, -1
	add	r14, 1
	call	fb_StrAssign@PLT
	mov	rax, QWORD PTR [r15]
	xor	r8d, r8d
	mov	ecx, 1
	mov	rdx, r12
	mov	rsi, -1
	lea	rdi, 24[rax+rbx]
	add	rbx, 56
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR [r15]
	cmp	QWORD PTR [rsp], r14
	jge	.L1413
.L1411:
	call	free@PLT
.L1410:
.L1414:
	mov	rdi, r15
	call	free@PLT
.L1408:
	mov	esi, 1
	mov	edi, 24
	call	calloc@PLT
	mov	esi, 1
	mov	edi, 3584
	movdqa	xmm0, XMMWORD PTR .LC76[rip]
	mov	rbx, rax
	movups	XMMWORD PTR 8[rax], xmm0
	call	calloc@PLT
	mov	rdi, r13
	mov	QWORD PTR [rbx], rax
	mov	QWORD PTR 24[rbp], rbx
	call	fb_StrDelete@PLT
	add	rsp, 56
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
.L1415:
	.p2align 4,,10
	.p2align 3
.L1429:
	.cfi_restore_state
	mov	rax, QWORD PTR [rbx]
	mov	r14, QWORD PTR 8[rbx]
	cmp	rax, r14
	jge	.L1406
	mov	rcx, QWORD PTR 16[rbx]
	mov	QWORD PTR 8[rsp], rcx
.L1407:
.L1419:
	mov	rdi, QWORD PTR 8[rsp]
	sal	rax, 5
	mov	rdx, r13
	xor	r8d, r8d
	mov	rcx, -1
	mov	rsi, -1
	add	rdi, rax
	call	fb_StrAssign@PLT
	mov	esi, 1
	mov	edi, 24
	call	calloc@PLT
	mov	esi, 1
	mov	edi, 3584
	movdqa	xmm0, XMMWORD PTR .LC76[rip]
	mov	rbp, rax
	movups	XMMWORD PTR 8[rax], xmm0
	call	calloc@PLT
	mov	rdx, QWORD PTR 16[rbx]
	mov	rdi, r13
	mov	QWORD PTR 0[rbp], rax
	mov	rax, QWORD PTR [rbx]
	sal	rax, 5
	mov	QWORD PTR 24[rdx+rax], rbp
	add	QWORD PTR [rbx], 1
	call	fb_StrDelete@PLT
	add	rsp, 56
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1406:
	.cfi_restore_state
	lea	rax, [r14+r14]
	mov	rdi, r14
	mov	esi, 1
	xor	r15d, r15d
	mov	QWORD PTR 8[rbx], rax
	sal	rdi, 6
	lea	r12, .LC23[rip]
	call	calloc@PLT
	sub	r14, 1
	mov	QWORD PTR 8[rsp], rax
	mov	rbp, rax
	mov	QWORD PTR [rsp], r14
	js	.L1418
	.p2align 4,,10
	.p2align 3
.L1417:
	mov	rdx, QWORD PTR 16[rbx]
	mov	r14, r15
	mov	rdi, rbp
	xor	r8d, r8d
	sal	r14, 5
	mov	rcx, -1
	add	r15, 1
	add	rbp, 32
	add	rdx, r14
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR 16[rbx]
	xor	r8d, r8d
	mov	rdx, r12
	mov	ecx, 1
	mov	rsi, -1
	mov	rax, QWORD PTR 24[rdi+r14]
	add	rdi, r14
	mov	QWORD PTR -8[rbp], rax
	call	fb_StrAssign@PLT
	cmp	QWORD PTR [rsp], r15
	jge	.L1417
.L1418:
	mov	rdi, QWORD PTR 16[rbx]
	call	free@PLT
	mov	rax, QWORD PTR 8[rsp]
	mov	QWORD PTR 16[rbx], rax
	mov	rax, QWORD PTR [rbx]
	jmp	.L1419
	.cfi_endproc
.LFE280:
	.size	DICTCREATE_.part.0, .-DICTCREATE_.part.0
	.p2align 4
	.globl	DICTCREATE_
	.type	DICTCREATE_, @function
DICTCREATE_:
.LFB77:
	.cfi_startproc
	endbr64
.L1431:
	test	rdi, rdi
	je	.L1430
	jmp	DICTCREATE_.part.0
.L1432:
	.p2align 4,,10
	.p2align 3
.L1430:
	ret
	.cfi_endproc
.LFE77:
	.size	DICTCREATE_, .-DICTCREATE_
	.p2align 4
	.globl	DICTLISTDELETE_
	.type	DICTLISTDELETE_, @function
DICTLISTDELETE_:
.LFB78:
	.cfi_startproc
	endbr64
.L1434:
	test	rdi, rdi
	je	.L1433
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	mov	r14, rdi
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 40
	.cfi_def_cfa_offset 96
	mov	rdi, QWORD PTR 16[rdi]
	test	rdi, rdi
	je	.L1448
	mov	rax, QWORD PTR [r14]
	xor	r12d, r12d
	lea	rbp, .LC23[rip]
	sub	rax, 1
	mov	QWORD PTR 24[rsp], rax
	js	.L1438
	.p2align 4,,10
	.p2align 3
.L1437:
	mov	rbx, r12
	xor	r8d, r8d
	mov	ecx, 1
	mov	rdx, rbp
	sal	rbx, 5
	mov	rsi, -1
	add	rdi, rbx
	mov	QWORD PTR 16[rsp], rbx
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR 16[r14]
	mov	r13, QWORD PTR 24[rdi+rbx]
	test	r13, r13
	je	.L1445
.L1439:
	mov	rdi, QWORD PTR 0[r13]
	test	rdi, rdi
	je	.L1444
	mov	rax, QWORD PTR 8[r13]
	sub	rax, 1
	mov	QWORD PTR 8[rsp], rax
	js	.L1441
	xor	ebx, ebx
	xor	r15d, r15d
	.p2align 4,,10
	.p2align 3
.L1443:
	add	rdi, rbx
	xor	r8d, r8d
	mov	ecx, 1
	mov	rdx, rbp
	mov	rsi, -1
	add	r15, 1
	call	fb_StrAssign@PLT
	mov	rax, QWORD PTR 0[r13]
	xor	r8d, r8d
	mov	rdx, rbp
	mov	ecx, 1
	mov	rsi, -1
	lea	rdi, 24[rax+rbx]
	add	rbx, 56
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR 0[r13]
	cmp	QWORD PTR 8[rsp], r15
	jge	.L1443
.L1441:
	call	free@PLT
.L1440:
.L1444:
	mov	rdi, r13
	call	free@PLT
	mov	rax, QWORD PTR 16[r14]
	mov	rdx, QWORD PTR 16[rsp]
	mov	QWORD PTR 24[rax+rdx], 0
	mov	rdi, QWORD PTR 16[r14]
.L1445:
.L1446:
.L1447:
	add	r12, 1
	cmp	QWORD PTR 24[rsp], r12
	jge	.L1437
.L1438:
	call	free@PLT
.L1436:
.L1448:
	add	rsp, 40
	.cfi_def_cfa_offset 56
	mov	rdi, r14
	pop	rbx
	.cfi_restore 3
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_restore 6
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_restore 12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_restore 13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_restore 14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_restore 15
	.cfi_def_cfa_offset 8
	jmp	free@PLT
.L1435:
	.p2align 4,,10
	.p2align 3
.L1433:
	ret
	.cfi_endproc
.LFE78:
	.size	DICTLISTDELETE_, .-DICTLISTDELETE_
	.section	.rodata.str1.8
	.align 8
.LC130:
	.string	"Dictionary not defined in DLEN: "
	.text
	.p2align 4
	.globl	DICTLEN_
	.type	DICTLEN_, @function
DICTLEN_:
.LFB79:
	.cfi_startproc
	endbr64
	push	rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	mov	rbx, rsi
	call	DICTFIND_
	mov	rdx, QWORD PTR 24[rax]
	cmp	rax, 1
	sbb	eax, eax
	cmp	rdx, 1
	sbb	ecx, ecx
	or	eax, ecx
	jne	.L1465
	mov	rax, QWORD PTR 16[rdx]
	pop	rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1465:
	.cfi_restore_state
.L1466:
	mov	esi, 32
	lea	rdi, .LC130[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	rsi, rbx
	mov	edx, 1
	xor	edi, edi
	call	fb_PrintString@PLT
	xor	eax, eax
	pop	rbx
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE79:
	.size	DICTLEN_, .-DICTLEN_
	.p2align 4
	.globl	DICTHASKEY_
	.type	DICTHASKEY_, @function
DICTHASKEY_:
.LFB80:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	mov	r12, rdx
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 8
	.cfi_def_cfa_offset 64
	call	DICTFIND_
	mov	rbx, QWORD PTR 24[rax]
	cmp	rax, 1
	sbb	eax, eax
	cmp	rbx, 1
	sbb	edx, edx
	or	eax, edx
	je	.L1479
.L1469:
	xor	eax, eax
.L1468:
	add	rsp, 8
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1479:
	.cfi_restore_state
	mov	r14, QWORD PTR 8[rbx]
	test	r14, r14
	jle	.L1469
	mov	rsi, -1
	mov	rdi, r12
	mov	ebp, -2128831035
	call	fb_StrLen@PLT
	mov	r13, rax
	test	rax, rax
	jle	.L1470
	mov	r15d, 1
	.p2align 4,,10
	.p2align 3
.L1471:
	mov	rsi, r15
	mov	edx, 1
	mov	rdi, r12
	add	r15, 1
	call	fb_StrMid@PLT
	mov	esi, 1
	mov	rdi, rax
	call	fb_ASC@PLT
	xor	ebp, eax
	imul	ebp, ebp, 16777619
	cmp	r13, r15
	jge	.L1471
.L1470:
	mov	eax, ebp
	xor	edx, edx
	div	r14d
	mov	r13, rdx
	mov	rbp, rdx
	jmp	.L1472
	.p2align 4,,10
	.p2align 3
.L1480:
	add	rdi, rax
	mov	rcx, -1
	mov	rdx, r12
	mov	rsi, -1
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L1475
	lea	rax, 1[rbp]
	cqo
	idiv	QWORD PTR 8[rbx]
	mov	rbp, rdx
	cmp	rdx, r13
	je	.L1469
.L1472:
	mov	rdi, QWORD PTR [rbx]
	lea	rcx, 0[0+rbp*8]
	sub	rcx, rbp
	cmp	BYTE PTR 48[rdi+rcx*8], 0
	lea	rax, 0[0+rcx*8]
	jne	.L1480
	jmp	.L1469
	.p2align 4,,10
	.p2align 3
.L1475:
.L1473:
	mov	eax, 1
	jmp	.L1468
	.cfi_endproc
.LFE80:
	.size	DICTHASKEY_, .-DICTHASKEY_
	.section	.rodata.str1.8
	.align 8
.LC131:
	.string	"Dictionary not defined in DDEL: "
	.text
	.p2align 4
	.globl	DICTDELKEY_
	.type	DICTDELKEY_, @function
DICTDELKEY_:
.LFB81:
	.cfi_startproc
	endbr64
.L1482:
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	mov	r12, rdx
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	mov	rbp, rsi
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 88
	.cfi_def_cfa_offset 144
	call	DICTFIND_
	mov	rbx, QWORD PTR 24[rax]
	cmp	rax, 1
	sbb	eax, eax
	cmp	rbx, 1
	sbb	edx, edx
	or	eax, edx
	jne	.L1483
	xor	eax, eax
	mov	r14, QWORD PTR 8[rbx]
	cmp	QWORD PTR 16[rbx], 0
	setle	al
	xor	edx, edx
	neg	eax
	test	r14, r14
	setle	dl
	neg	edx
	or	eax, edx
	je	.L1497
.L1485:
.L1492:
.L1481:
	add	rsp, 88
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1497:
	.cfi_restore_state
	mov	rsi, -1
	mov	rdi, r12
	mov	ebp, -2128831035
	call	fb_StrLen@PLT
	mov	r13, rax
	test	rax, rax
	jle	.L1486
	mov	r15d, 1
	.p2align 4,,10
	.p2align 3
.L1487:
	mov	rsi, r15
	mov	edx, 1
	mov	rdi, r12
	add	r15, 1
	call	fb_StrMid@PLT
	mov	esi, 1
	mov	rdi, rax
	call	fb_ASC@PLT
	xor	ebp, eax
	imul	ebp, ebp, 16777619
	cmp	r13, r15
	jge	.L1487
.L1486:
	mov	eax, ebp
	xor	edx, edx
	div	r14d
	mov	r13, rdx
	mov	rbp, rdx
	jmp	.L1488
	.p2align 4,,10
	.p2align 3
.L1498:
	add	rdi, r14
	mov	rdx, r12
	add	rbp, 1
	mov	rcx, -1
	mov	rsi, -1
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L1490
	mov	rax, rbp
	cqo
	idiv	QWORD PTR 8[rbx]
	mov	rbp, rdx
	cmp	rdx, r13
	je	.L1481
.L1488:
	mov	rdi, QWORD PTR [rbx]
	lea	rcx, 0[0+rbp*8]
	sub	rcx, rbp
	cmp	BYTE PTR 48[rdi+rcx*8], 0
	lea	r14, 0[0+rcx*8]
	jne	.L1498
	jmp	.L1481
	.p2align 4,,10
	.p2align 3
.L1483:
	mov	esi, 32
	lea	rdi, .LC131[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	add	rsp, 88
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	mov	rsi, rbp
	xor	edi, edi
	pop	rbx
	.cfi_def_cfa_offset 48
	mov	edx, 1
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	jmp	fb_PrintString@PLT
	.p2align 4,,10
	.p2align 3
.L1490:
	.cfi_restore_state
	mov	rax, QWORD PTR [rbx]
	xor	r8d, r8d
	mov	ecx, 1
	lea	rdx, .LC23[rip]
	mov	rsi, -1
	mov	BYTE PTR 48[rax+r14], 0
	mov	rdi, QWORD PTR [rbx]
	add	rdi, r14
	call	fb_StrAssign@PLT
	mov	rax, QWORD PTR [rbx]
	xor	r8d, r8d
	mov	ecx, 1
	lea	rdx, .LC23[rip]
	mov	rsi, -1
	lea	rdi, 24[rax+r14]
	call	fb_StrAssign@PLT
	mov	rax, rbp
	sub	QWORD PTR 16[rbx], 1
	cqo
	idiv	QWORD PTR 8[rbx]
	mov	r13, rdx
	mov	rdx, QWORD PTR [rbx]
	lea	rbp, 0[0+r13*8]
	sub	rbp, r13
	sal	rbp, 3
	cmp	BYTE PTR 48[rdx+rbp], 0
	lea	r12, 48[rbp]
	je	.L1481
	lea	r15, 16[rsp]
	lea	r14, 48[rsp]
	.p2align 4,,10
	.p2align 3
.L1491:
	add	rdx, rbp
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, r15
	mov	rsi, -1
	call	fb_StrInit@PLT
	lea	r10, 24[rbp]
	xor	r8d, r8d
	mov	rdi, r14
	mov	rdx, r10
	mov	rcx, -1
	add	rdx, QWORD PTR [rbx]
	mov	rsi, -1
	mov	QWORD PTR 8[rsp], r10
	call	fb_StrInit@PLT
	mov	rax, QWORD PTR [rbx]
	xor	r8d, r8d
	mov	ecx, 1
	lea	rdx, .LC23[rip]
	mov	rsi, -1
	mov	BYTE PTR [rax+r12], 0
	mov	rdi, QWORD PTR [rbx]
	add	rdi, rbp
	call	fb_StrAssign@PLT
	xor	r8d, r8d
	mov	ecx, 1
	mov	rdi, QWORD PTR 8[rsp]
	lea	rdx, .LC23[rip]
	add	rdi, QWORD PTR [rbx]
	mov	rsi, -1
	call	fb_StrAssign@PLT
	sub	QWORD PTR 16[rbx], 1
	mov	rsi, r15
	mov	rdx, r14
	mov	rdi, rbx
	call	MAPPUT_
	lea	rax, 1[r13]
	mov	rdi, r14
	cqo
	idiv	QWORD PTR 8[rbx]
	mov	r13, rdx
	call	fb_StrDelete@PLT
	lea	rbp, 0[0+r13*8]
	mov	rdi, r15
	call	fb_StrDelete@PLT
	sub	rbp, r13
	mov	rdx, QWORD PTR [rbx]
	sal	rbp, 3
	cmp	BYTE PTR 48[rdx+rbp], 0
	lea	r12, 48[rbp]
	jne	.L1491
	jmp	.L1481
	.cfi_endproc
.LFE81:
	.size	DICTDELKEY_, .-DICTDELKEY_
	.section	.rodata.str1.8
	.align 8
.LC132:
	.string	"Dictionary not defined in DCLEAR: "
	.text
	.p2align 4
	.globl	DICTCLEAR_
	.type	DICTCLEAR_, @function
DICTCLEAR_:
.LFB82:
	.cfi_startproc
	endbr64
.L1500:
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	mov	rbx, rsi
	sub	rsp, 8
	.cfi_def_cfa_offset 64
	call	DICTFIND_
	test	rax, rax
	je	.L1501
	mov	r14, QWORD PTR 24[rax]
	mov	rbp, rax
	test	r14, r14
	je	.L1502
.L1503:
	mov	rdi, QWORD PTR [r14]
	test	rdi, rdi
	je	.L1508
	mov	r13, QWORD PTR 8[r14]
	sub	r13, 1
	js	.L1505
	xor	ebx, ebx
	xor	r15d, r15d
	lea	r12, .LC23[rip]
	.p2align 4,,10
	.p2align 3
.L1507:
	add	rdi, rbx
	xor	r8d, r8d
	mov	ecx, 1
	mov	rdx, r12
	mov	rsi, -1
	add	r15, 1
	call	fb_StrAssign@PLT
	mov	rax, QWORD PTR [r14]
	xor	r8d, r8d
	mov	ecx, 1
	mov	rdx, r12
	mov	rsi, -1
	lea	rdi, 24[rax+rbx]
	add	rbx, 56
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR [r14]
	cmp	r13, r15
	jge	.L1507
.L1505:
	call	free@PLT
.L1504:
.L1508:
	mov	rdi, r14
	call	free@PLT
.L1502:
	mov	esi, 1
	mov	edi, 24
	call	calloc@PLT
	mov	esi, 1
	mov	edi, 3584
	movdqa	xmm0, XMMWORD PTR .LC76[rip]
	mov	rbx, rax
	movups	XMMWORD PTR 8[rax], xmm0
	call	calloc@PLT
	mov	QWORD PTR [rbx], rax
	mov	QWORD PTR 24[rbp], rbx
	add	rsp, 8
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1501:
	.cfi_restore_state
	mov	esi, 34
	lea	rdi, .LC132[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	add	rsp, 8
	.cfi_def_cfa_offset 56
	mov	rsi, rbx
	xor	edi, edi
	pop	rbx
	.cfi_def_cfa_offset 48
	mov	edx, 1
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	jmp	fb_PrintString@PLT
.L1509:
	.cfi_endproc
.LFE82:
	.size	DICTCLEAR_, .-DICTCLEAR_
	.section	.rodata.str1.8
	.align 8
.LC133:
	.string	"Dictionary not defined in DKEYS: "
	.align 8
.LC134:
	.string	"Expected destination string array in DKEYS: "
	.text
	.p2align 4
	.globl	DICTKEYSTOARRAY_
	.type	DICTKEYSTOARRAY_, @function
DICTKEYSTOARRAY_:
.LFB83:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	mov	r12, rdx
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	mov	rbp, rsi
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 56
	.cfi_def_cfa_offset 112
	call	DICTFIND_
	mov	rbx, rax
	cmp	QWORD PTR 24[rax], 1
	sbb	eax, eax
	cmp	rbx, 1
	sbb	edx, edx
	or	eax, edx
	jne	.L1519
	mov	rdi, r12
	lea	rbp, 16[rsp]
	call	fb_TRIM@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, rbp
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	esi, 1
	mov	rdi, rbp
	call	fb_RIGHT@PLT
	mov	ecx, 2
	lea	rdx, .LC47[rip]
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L1544
	mov	r13, QWORD PTR 24[rbx]
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	r15, QWORD PTR 16[r13]
	test	r15, r15
	jle	.L1545
	sub	rsp, 8
	.cfi_def_cfa_offset 120
	xor	ecx, ecx
	mov	rsi, rbp
	xor	r9d, r9d
	push	0
	.cfi_def_cfa_offset 128
	lea	r8, -1[r15]
	mov	edx, 1
	call	ARRAYCREATE_
	pop	rcx
	.cfi_def_cfa_offset 120
	pop	rsi
	.cfi_def_cfa_offset 112
	test	al, al
	je	.L1543
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	rsi, rbp
	call	ARRAYFIND_
	mov	r10, rax
	test	rax, rax
	je	.L1543
	mov	r9, QWORD PTR 8[r13]
	mov	ebx, 48
	xor	r12d, r12d
	xor	r14d, r14d
	sub	r9, 1
	js	.L1530
	.p2align 4,,10
	.p2align 3
.L1529:
	mov	rax, QWORD PTR 0[r13]
	cmp	BYTE PTR [rax+rbx], 0
	je	.L1531
	cmp	r15, r14
	jle	.L1531
	lea	rdx, -48[rax+rbx]
	mov	rax, QWORD PTR 80[r10]
	lea	rcx, [r14+r14*2]
	xor	r8d, r8d
	mov	rsi, -1
	mov	QWORD PTR 8[rsp], r9
	add	r14, 1
	lea	rdi, [rax+rcx*8]
	mov	rcx, -1
	mov	QWORD PTR [rsp], r10
	call	fb_StrAssign@PLT
	mov	r9, QWORD PTR 8[rsp]
	mov	r10, QWORD PTR [rsp]
.L1531:
.L1532:
.L1533:
.L1534:
.L1535:
	add	r12, 1
	add	rbx, 56
	cmp	r9, r12
	jge	.L1529
.L1530:
.L1525:
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	mov	eax, 1
	jmp	.L1518
	.p2align 4,,10
	.p2align 3
.L1519:
	mov	esi, 33
	lea	rdi, .LC133[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	edx, 1
	mov	rsi, rbp
	xor	edi, edi
	call	fb_PrintString@PLT
.L1522:
	xor	eax, eax
.L1518:
	add	rsp, 56
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1544:
	.cfi_restore_state
	mov	esi, 44
	lea	rdi, .LC134[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	edx, 1
	mov	rsi, rbp
	xor	edi, edi
	call	fb_PrintString@PLT
.L1543:
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	jmp	.L1522
	.p2align 4,,10
	.p2align 3
.L1545:
	sub	rsp, 8
	.cfi_def_cfa_offset 120
	mov	edx, 1
	mov	rsi, rbp
	xor	r9d, r9d
	push	0
	.cfi_def_cfa_offset 128
	mov	r8, -1
	xor	ecx, ecx
	call	ARRAYCREATE_
	mov	rdi, rbp
	mov	BYTE PTR 16[rsp], al
	call	fb_StrDelete@PLT
	pop	rax
	.cfi_def_cfa_offset 120
	pop	rdx
	.cfi_def_cfa_offset 112
	movzx	eax, BYTE PTR [rsp]
	add	rsp, 56
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE83:
	.size	DICTKEYSTOARRAY_, .-DICTKEYSTOARRAY_
	.section	.rodata.str1.1
.LC135:
	.string	"CPLX:"
	.text
	.p2align 4
	.globl	CENCODE_
	.type	CENCODE_, @function
CENCODE_:
.LFB84:
	.cfi_startproc
	endbr64
	push	r14
	.cfi_def_cfa_offset 16
	.cfi_offset 14, -16
	pxor	xmm2, xmm2
	movq	r14, xmm0
	movapd	xmm0, xmm1
	push	rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	push	rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	add	rsp, -128
	.cfi_def_cfa_offset 160
	movaps	XMMWORD PTR 96[rsp], xmm2
	lea	rbp, 96[rsp]
	mov	QWORD PTR 112[rsp], 0
	call	fb_DoubleToStr@PLT
	mov	rdi, rax
	call	fb_TRIM@PLT
	movq	xmm0, r14
	mov	rbx, rax
	call	fb_DoubleToStr@PLT
	mov	rdi, rax
	call	fb_TRIM@PLT
	mov	rdi, rsp
	pxor	xmm2, xmm2
	mov	r8, -1
	mov	rcx, rax
	mov	edx, 6
	lea	rsi, .LC135[rip]
	movaps	XMMWORD PTR [rsp], xmm2
	mov	QWORD PTR 16[rsp], 0
	call	fb_StrConcat@PLT
	lea	rdi, 32[rsp]
	pxor	xmm2, xmm2
	mov	r8d, 2
	mov	rsi, rax
	lea	rcx, .LC52[rip]
	movaps	XMMWORD PTR 32[rsp], xmm2
	mov	rdx, -1
	mov	QWORD PTR 48[rsp], 0
	call	fb_StrConcat@PLT
	pxor	xmm2, xmm2
	mov	rcx, rbx
	lea	rdi, 64[rsp]
	mov	rsi, rax
	mov	r8, -1
	movaps	XMMWORD PTR 64[rsp], xmm2
	mov	rdx, -1
	mov	QWORD PTR 80[rsp], 0
	call	fb_StrConcat@PLT
	mov	rdi, rbp
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	rdi, rbp
	call	fb_StrAllocTempResult@PLT
	sub	rsp, -128
	.cfi_def_cfa_offset 32
	pop	rbx
	.cfi_def_cfa_offset 24
	pop	rbp
	.cfi_def_cfa_offset 16
	pop	r14
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE84:
	.size	CENCODE_, .-CENCODE_
	.p2align 4
	.globl	CDECODE_
	.type	CDECODE_, @function
CDECODE_:
.LFB85:
	.cfi_startproc
	endbr64
	push	r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	push	r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	mov	r12, rsi
	mov	esi, 5
	push	rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	mov	rbp, rdx
	push	rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	mov	rbx, rdi
	sub	rsp, 40
	.cfi_def_cfa_offset 80
	call	fb_LEFT@PLT
	mov	ecx, 6
	lea	rdx, .LC135[rip]
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L1553
.L1549:
.L1551:
	add	rsp, 40
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	xor	eax, eax
	pop	rbx
	.cfi_def_cfa_offset 32
	pop	rbp
	.cfi_def_cfa_offset 24
	pop	r12
	.cfi_def_cfa_offset 16
	pop	r13
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1553:
	.cfi_restore_state
	mov	rdi, rbx
	mov	rdx, -1
	mov	esi, 6
	mov	r13, rsp
	call	fb_StrMid@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, r13
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	esi, 1
	lea	rdi, .LC52[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	rsi, r13
	mov	edi, 1
	mov	rdx, rax
	call	fb_StrInstr@PLT
	mov	rbx, rax
	test	rax, rax
	jle	.L1550
	lea	rsi, -1[rax]
	mov	rdi, r13
	call	fb_LEFT@PLT
	mov	rdi, rax
	call	fb_VAL@PLT
	lea	rsi, 1[rbx]
	mov	rdx, -1
	mov	rdi, r13
	movsd	QWORD PTR [r12], xmm0
	call	fb_StrMid@PLT
	mov	rdi, rax
	call	fb_VAL@PLT
	mov	rdi, r13
	movsd	QWORD PTR 0[rbp], xmm0
	call	fb_StrDelete@PLT
	add	rsp, 40
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	mov	eax, 1
	pop	rbx
	.cfi_def_cfa_offset 32
	pop	rbp
	.cfi_def_cfa_offset 24
	pop	r12
	.cfi_def_cfa_offset 16
	pop	r13
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1550:
	.cfi_restore_state
	mov	rdi, r13
	call	fb_StrDelete@PLT
	jmp	.L1549
	.cfi_endproc
.LFE85:
	.size	CDECODE_, .-CDECODE_
	.section	.rodata.str1.1
.LC137:
	.string	"-i"
.LC138:
	.string	" + "
.LC139:
	.string	" - "
	.text
	.p2align 4
	.globl	CFORMAT_
	.type	CFORMAT_, @function
CFORMAT_:
.LFB86:
	.cfi_startproc
	endbr64
.L1555:
	push	r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	pxor	xmm2, xmm2
	push	rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	push	rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	sub	rsp, 256
	.cfi_def_cfa_offset 288
	movq	xmm3, QWORD PTR .LC18[rip]
	movsd	xmm4, QWORD PTR .LC136[rip]
	movaps	XMMWORD PTR 32[rsp], xmm2
	movapd	xmm2, xmm0
	mov	QWORD PTR 48[rsp], 0
	andpd	xmm2, xmm3
	andpd	xmm3, xmm1
	cmpnltsd	xmm2, xmm4
	comisd	xmm4, xmm3
	andpd	xmm2, xmm0
	ja	.L1556
	pxor	xmm0, xmm0
	ucomisd	xmm1, xmm0
	jp	.L1575
	jne	.L1575
.L1556:
	movapd	xmm0, xmm2
	lea	rbx, 32[rsp]
	call	fb_DoubleToStr@PLT
	mov	rdi, rax
	call	fb_TRIM@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, rbx
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
.L1561:
	mov	rdi, rbx
	call	fb_StrAllocTempResult@PLT
	add	rsp, 256
	.cfi_remember_state
	.cfi_def_cfa_offset 32
	pop	rbx
	.cfi_def_cfa_offset 24
	pop	rbp
	.cfi_def_cfa_offset 16
	pop	r12
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1575:
	.cfi_restore_state
	ucomisd	xmm1, QWORD PTR .LC19[rip]
	pxor	xmm0, xmm0
	lea	rbp, 64[rsp]
	mov	QWORD PTR 80[rsp], 0
	movaps	XMMWORD PTR 64[rsp], xmm0
	jp	.L1558
	je	.L1579
.L1558:
	ucomisd	xmm1, QWORD PTR .LC120[rip]
	jp	.L1562
	jne	.L1562
	xor	r8d, r8d
	mov	ecx, 3
	mov	rdi, rbp
	mov	rsi, -1
	lea	rdx, .LC137[rip]
	movsd	QWORD PTR 8[rsp], xmm2
	call	fb_StrAssign@PLT
	movsd	xmm2, QWORD PTR 8[rsp]
	pxor	xmm0, xmm0
	ucomisd	xmm2, xmm0
	jp	.L1570
	je	.L1567
.L1570:
	lea	rbx, 96[rsp]
	xor	r8d, r8d
	mov	ecx, 2
	mov	rsi, -1
	lea	rdx, .LC44[rip]
	mov	rdi, rbx
	movsd	QWORD PTR 8[rsp], xmm2
	call	fb_StrInit@PLT
	movsd	xmm2, QWORD PTR 8[rsp]
	jmp	.L1573
	.p2align 4,,10
	.p2align 3
.L1562:
	movapd	xmm0, xmm1
	movsd	QWORD PTR 24[rsp], xmm2
	lea	rbx, .LC44[rip]
	movsd	QWORD PTR 16[rsp], xmm3
	movsd	QWORD PTR 8[rsp], xmm1
	call	fb_DoubleToStr@PLT
	mov	rdi, rax
	call	fb_TRIM@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, rbp
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrAssign@PLT
	xor	r8d, r8d
	mov	ecx, 2
	mov	rdx, rbx
	mov	rsi, -1
	mov	rdi, rbp
	call	fb_StrConcatAssign@PLT
	movsd	xmm2, QWORD PTR 24[rsp]
	pxor	xmm0, xmm0
	movsd	xmm1, QWORD PTR 8[rsp]
	movsd	xmm3, QWORD PTR 16[rsp]
	ucomisd	xmm2, xmm0
	jp	.L1568
	jne	.L1568
.L1567:
	lea	rbx, 32[rsp]
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdx, rbp
.L1578:
	mov	rdi, rbx
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	jmp	.L1561
	.p2align 4,,10
	.p2align 3
.L1579:
	xor	r8d, r8d
	mov	ecx, 2
	mov	rdi, rbp
	mov	rsi, -1
	lea	rdx, .LC44[rip]
	movsd	QWORD PTR 8[rsp], xmm2
	call	fb_StrAssign@PLT
	movsd	xmm2, QWORD PTR 8[rsp]
	pxor	xmm0, xmm0
	ucomisd	xmm2, xmm0
	jp	.L1565
	je	.L1567
.L1565:
	movapd	xmm0, xmm2
	lea	rbx, 32[rsp]
	call	fb_DoubleToStr@PLT
	mov	rdi, rax
	call	fb_TRIM@PLT
	pxor	xmm0, xmm0
	lea	rdi, 192[rsp]
	mov	r8d, 4
	mov	rsi, rax
	lea	rcx, .LC138[rip]
	mov	rdx, -1
	movaps	XMMWORD PTR 192[rsp], xmm0
	mov	QWORD PTR 208[rsp], 0
	call	fb_StrConcat@PLT
	pxor	xmm0, xmm0
	mov	rcx, rbp
	mov	r8, -1
	mov	rdx, -1
	mov	rsi, rax
	lea	rdi, 224[rsp]
	mov	QWORD PTR 240[rsp], 0
	movaps	XMMWORD PTR 224[rsp], xmm0
	call	fb_StrConcat@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdx, rax
	jmp	.L1578
	.p2align 4,,10
	.p2align 3
.L1568:
	pxor	xmm0, xmm0
	comisd	xmm1, xmm0
	ja	.L1565
	movapd	xmm0, xmm3
	movsd	QWORD PTR 8[rsp], xmm2
	call	fb_DoubleToStr@PLT
	mov	rdi, rax
	call	fb_TRIM@PLT
	pxor	xmm0, xmm0
	mov	rcx, rbx
	lea	rdi, 128[rsp]
	mov	rsi, rax
	mov	r8d, 2
	mov	rdx, -1
	movaps	XMMWORD PTR 128[rsp], xmm0
	mov	QWORD PTR 144[rsp], 0
	lea	rbx, 96[rsp]
	call	fb_StrConcat@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, rbx
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	movsd	xmm2, QWORD PTR 8[rsp]
.L1573:
	lea	r12, 224[rsp]
	xor	r8d, r8d
	mov	rdx, rbx
	mov	rcx, -1
	mov	rsi, -1
	mov	rdi, r12
	movsd	QWORD PTR 8[rsp], xmm2
	call	fb_StrInit@PLT
	mov	rdi, rbx
	lea	rbx, 32[rsp]
	call	fb_StrDelete@PLT
	movsd	xmm2, QWORD PTR 8[rsp]
	movapd	xmm0, xmm2
	call	fb_DoubleToStr@PLT
	mov	rdi, rax
	call	fb_TRIM@PLT
	pxor	xmm0, xmm0
	lea	rdi, 160[rsp]
	mov	r8d, 4
	mov	rsi, rax
	lea	rcx, .LC139[rip]
	mov	rdx, -1
	movaps	XMMWORD PTR 160[rsp], xmm0
	mov	QWORD PTR 176[rsp], 0
	call	fb_StrConcat@PLT
	pxor	xmm0, xmm0
	mov	rcx, r12
	lea	rdi, 192[rsp]
	mov	rsi, rax
	mov	r8, -1
	mov	rdx, -1
	movaps	XMMWORD PTR 192[rsp], xmm0
	mov	QWORD PTR 208[rsp], 0
	call	fb_StrConcat@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, rbx
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	rdi, r12
	call	fb_StrDelete@PLT
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	jmp	.L1561
	.cfi_endproc
.LFE86:
	.size	CFORMAT_, .-CFORMAT_
	.p2align 4
	.globl	CABS_
	.type	CABS_, @function
CABS_:
.LFB87:
	.cfi_startproc
	endbr64
	pxor	xmm4, xmm4
	movq	xmm2, QWORD PTR .LC18[rip]
	movapd	xmm3, xmm1
	ucomisd	xmm0, xmm4
	andpd	xmm3, xmm2
	jp	.L1586
	jne	.L1586
	movapd	xmm0, xmm3
	ret
	.p2align 4,,10
	.p2align 3
.L1586:
	pxor	xmm4, xmm4
	andpd	xmm2, xmm0
	ucomisd	xmm1, xmm4
	jp	.L1587
	je	.L1585
.L1587:
	comisd	xmm2, xmm3
	jnb	.L1584
	divsd	xmm0, xmm1
	mulsd	xmm0, xmm0
	addsd	xmm0, QWORD PTR .LC19[rip]
	sqrtsd	xmm0, xmm0
	mulsd	xmm3, xmm0
	movapd	xmm0, xmm3
	ret
	.p2align 4,,10
	.p2align 3
.L1585:
.L1581:
	movapd	xmm3, xmm2
	movapd	xmm0, xmm3
	ret
	.p2align 4,,10
	.p2align 3
.L1584:
	divsd	xmm1, xmm0
	mulsd	xmm1, xmm1
	addsd	xmm1, QWORD PTR .LC19[rip]
	sqrtsd	xmm1, xmm1
	movapd	xmm3, xmm1
	mulsd	xmm3, xmm2
	movapd	xmm0, xmm3
	ret
	.cfi_endproc
.LFE87:
	.size	CABS_, .-CABS_
	.p2align 4
	.globl	CADD_
	.type	CADD_, @function
CADD_:
.LFB88:
	.cfi_startproc
	endbr64
.L1589:
	addsd	xmm0, xmm2
	addsd	xmm1, xmm3
	movsd	QWORD PTR [rdi], xmm0
	movsd	QWORD PTR [rsi], xmm1
	ret
	.cfi_endproc
.LFE88:
	.size	CADD_, .-CADD_
	.p2align 4
	.globl	CSUB_
	.type	CSUB_, @function
CSUB_:
.LFB89:
	.cfi_startproc
	endbr64
.L1591:
	subsd	xmm0, xmm2
	subsd	xmm1, xmm3
	movsd	QWORD PTR [rdi], xmm0
	movsd	QWORD PTR [rsi], xmm1
	ret
	.cfi_endproc
.LFE89:
	.size	CSUB_, .-CSUB_
	.p2align 4
	.globl	CMUL_
	.type	CMUL_, @function
CMUL_:
.LFB90:
	.cfi_startproc
	endbr64
.L1593:
	movapd	xmm4, xmm0
	movapd	xmm5, xmm1
	mulsd	xmm4, xmm2
	mulsd	xmm5, xmm3
	mulsd	xmm0, xmm3
	mulsd	xmm2, xmm1
	subsd	xmm4, xmm5
	addsd	xmm0, xmm2
	movsd	QWORD PTR [rdi], xmm4
	movsd	QWORD PTR [rsi], xmm0
	ret
	.cfi_endproc
.LFE90:
	.size	CMUL_, .-CMUL_
	.section	.rodata.str1.8
	.align 8
.LC140:
	.string	"Division by zero in complex arithmetic"
	.text
	.p2align 4
	.globl	CDIV_
	.type	CDIV_, @function
CDIV_:
.LFB91:
	.cfi_startproc
	endbr64
.L1595:
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movapd	xmm4, xmm0
	pxor	xmm0, xmm0
	mov	rbp, rdi
	push	rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	mov	rbx, rsi
	sub	rsp, 8
	.cfi_def_cfa_offset 32
	ucomisd	xmm2, xmm0
	jp	.L1596
	jne	.L1596
	xor	eax, eax
	ucomisd	xmm3, xmm0
	mov	edx, 0
	setnp	al
	cmovne	eax, edx
	test	eax, eax
	jne	.L1598
.L1596:
	movq	xmm0, QWORD PTR .LC18[rip]
	movapd	xmm5, xmm2
	andpd	xmm5, xmm0
	andpd	xmm0, xmm3
	comisd	xmm5, xmm0
	jb	.L1606
.L1602:
	movapd	xmm5, xmm3
	divsd	xmm5, xmm2
	mulsd	xmm3, xmm5
	movapd	xmm0, xmm5
	mulsd	xmm0, xmm1
	mulsd	xmm5, xmm4
	addsd	xmm3, xmm2
	addsd	xmm0, xmm4
	subsd	xmm1, xmm5
	divsd	xmm0, xmm3
	divsd	xmm1, xmm3
	movsd	QWORD PTR 0[rbp], xmm0
	movsd	QWORD PTR [rbx], xmm1
	add	rsp, 8
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	pop	rbx
	.cfi_def_cfa_offset 16
	pop	rbp
	.cfi_def_cfa_offset 8
	ret
.L1601:
	.p2align 4,,10
	.p2align 3
.L1606:
	.cfi_restore_state
	movapd	xmm5, xmm2
	movapd	xmm0, xmm4
	divsd	xmm5, xmm3
	mulsd	xmm2, xmm5
	mulsd	xmm0, xmm5
	mulsd	xmm5, xmm1
	addsd	xmm3, xmm2
	addsd	xmm0, xmm1
	subsd	xmm5, xmm4
	divsd	xmm0, xmm3
	movapd	xmm1, xmm5
	divsd	xmm1, xmm3
	movsd	QWORD PTR 0[rbp], xmm0
	movsd	QWORD PTR [rbx], xmm1
	add	rsp, 8
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	pop	rbx
	.cfi_def_cfa_offset 16
	pop	rbp
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1598:
	.cfi_restore_state
	mov	esi, 38
	lea	rdi, .LC140[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	pxor	xmm0, xmm0
	movapd	xmm1, xmm0
	movsd	QWORD PTR 0[rbp], xmm0
	movsd	QWORD PTR [rbx], xmm1
	add	rsp, 8
	.cfi_def_cfa_offset 24
	pop	rbx
	.cfi_def_cfa_offset 16
	pop	rbp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE91:
	.size	CDIV_, .-CDIV_
	.p2align 4
	.globl	CEXP_
	.type	CEXP_, @function
CEXP_:
.LFB93:
	.cfi_startproc
	endbr64
.L1608:
	push	r14
	.cfi_def_cfa_offset 16
	.cfi_offset 14, -16
	movq	r14, xmm0
	movapd	xmm0, xmm1
	push	rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	mov	rbp, rdi
	push	rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	mov	rbx, rsi
	sub	rsp, 16
	.cfi_def_cfa_offset 48
	lea	rdi, 8[rsp]
	mov	rsi, rsp
	call	sincos@PLT
	movq	xmm0, r14
	call	exp@PLT
	movsd	xmm1, QWORD PTR [rsp]
	mulsd	xmm1, xmm0
	movsd	QWORD PTR 0[rbp], xmm1
	mulsd	xmm0, QWORD PTR 8[rsp]
	movsd	QWORD PTR [rbx], xmm0
	add	rsp, 16
	.cfi_def_cfa_offset 32
	pop	rbx
	.cfi_def_cfa_offset 24
	pop	rbp
	.cfi_def_cfa_offset 16
	pop	r14
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE93:
	.size	CEXP_, .-CEXP_
	.section	.rodata.str1.1
.LC141:
	.string	"Domain error in CLOG(0)"
	.text
	.p2align 4
	.globl	CLOG_
	.type	CLOG_, @function
CLOG_:
.LFB94:
	.cfi_startproc
	endbr64
.L1611:
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movapd	xmm3, xmm0
	pxor	xmm0, xmm0
	movapd	xmm2, xmm1
	push	rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	mov	rbp, rdi
	mov	rbx, rsi
	sub	rsp, 24
	.cfi_def_cfa_offset 48
	ucomisd	xmm3, xmm0
	jp	.L1612
	jne	.L1612
	xor	eax, eax
	ucomisd	xmm1, xmm0
	mov	edx, 0
	setnp	al
	cmovne	eax, edx
	test	eax, eax
	jne	.L1614
	movapd	xmm0, xmm1
	andpd	xmm0, XMMWORD PTR .LC18[rip]
.L1615:
.L1618:
	movsd	QWORD PTR 8[rsp], xmm2
	movsd	QWORD PTR [rsp], xmm3
	call	log@PLT
	movsd	xmm3, QWORD PTR [rsp]
	movsd	xmm2, QWORD PTR 8[rsp]
	movsd	QWORD PTR 0[rbp], xmm0
	movapd	xmm1, xmm3
	movapd	xmm0, xmm2
	call	atan2@PLT
	movsd	QWORD PTR [rbx], xmm0
	add	rsp, 24
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	pop	rbx
	.cfi_def_cfa_offset 16
	pop	rbp
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1612:
	.cfi_restore_state
	pxor	xmm4, xmm4
	movq	xmm1, QWORD PTR .LC18[rip]
	movapd	xmm0, xmm3
	ucomisd	xmm2, xmm4
	andpd	xmm0, xmm1
	jp	.L1620
	je	.L1615
.L1620:
	andpd	xmm1, xmm2
	comisd	xmm0, xmm1
	jnb	.L1617
	movapd	xmm0, xmm3
	divsd	xmm0, xmm2
	mulsd	xmm0, xmm0
	addsd	xmm0, QWORD PTR .LC19[rip]
	sqrtsd	xmm0, xmm0
	mulsd	xmm0, xmm1
	jmp	.L1615
	.p2align 4,,10
	.p2align 3
.L1614:
	mov	esi, 23
	lea	rdi, .LC141[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	movsd	xmm1, QWORD PTR .LC120[rip]
	pxor	xmm0, xmm0
	divsd	xmm1, xmm0
	movsd	QWORD PTR 0[rbp], xmm1
	movsd	QWORD PTR [rbx], xmm0
	add	rsp, 24
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	pop	rbx
	.cfi_def_cfa_offset 16
	pop	rbp
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1617:
	.cfi_restore_state
	movapd	xmm1, xmm2
	divsd	xmm1, xmm3
	mulsd	xmm1, xmm1
	addsd	xmm1, QWORD PTR .LC19[rip]
	sqrtsd	xmm1, xmm1
	mulsd	xmm0, xmm1
	jmp	.L1615
	.cfi_endproc
.LFE94:
	.size	CLOG_, .-CLOG_
	.p2align 4
	.globl	CPOW_
	.type	CPOW_, @function
CPOW_:
.LFB92:
	.cfi_startproc
	endbr64
.L1623:
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rdi
	push	rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	mov	rbx, rsi
	sub	rsp, 72
	.cfi_def_cfa_offset 96
	movsd	QWORD PTR [rsp], xmm2
	pxor	xmm2, xmm2
	ucomisd	xmm0, xmm2
	movsd	QWORD PTR 8[rsp], xmm3
	jp	.L1624
	jne	.L1624
	xor	eax, eax
	ucomisd	xmm1, xmm2
	mov	edx, 0
	setnp	al
	cmovne	eax, edx
	test	eax, eax
	jne	.L1626
.L1624:
.L1627:
	lea	rdi, 48[rsp]
	lea	rsi, 56[rsp]
	mov	QWORD PTR 48[rsp], 0
	call	CLOG_
	movsd	xmm2, QWORD PTR 56[rsp]
	movsd	xmm0, QWORD PTR [rsp]
	lea	rdi, 40[rsp]
	movsd	xmm1, QWORD PTR 48[rsp]
	movsd	xmm3, QWORD PTR 8[rsp]
	lea	rsi, 32[rsp]
	mulsd	xmm0, xmm2
	movsd	QWORD PTR 24[rsp], xmm2
	mulsd	xmm3, xmm1
	movsd	QWORD PTR 16[rsp], xmm1
	addsd	xmm0, xmm3
	call	sincos@PLT
	movsd	xmm1, QWORD PTR 16[rsp]
	mulsd	xmm1, QWORD PTR [rsp]
	movsd	xmm2, QWORD PTR 24[rsp]
	mulsd	xmm2, QWORD PTR 8[rsp]
	subsd	xmm1, xmm2
	movapd	xmm0, xmm1
	call	exp@PLT
	movsd	xmm1, QWORD PTR 32[rsp]
	mulsd	xmm1, xmm0
	mulsd	xmm0, QWORD PTR 40[rsp]
	movsd	QWORD PTR 0[rbp], xmm1
	movsd	QWORD PTR [rbx], xmm0
	add	rsp, 72
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	pop	rbx
	.cfi_def_cfa_offset 16
	pop	rbp
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1626:
	.cfi_restore_state
	movsd	xmm4, QWORD PTR [rsp]
	ucomisd	xmm4, xmm2
	jp	.L1630
	jne	.L1630
	xor	eax, eax
	ucomisd	xmm3, xmm2
	pxor	xmm1, xmm1
	setnp	al
	cmovne	eax, edx
	test	eax, eax
	je	.L1628
	movsd	xmm1, QWORD PTR .LC19[rip]
.L1628:
	pxor	xmm0, xmm0
	movsd	QWORD PTR 0[rbp], xmm1
	movsd	QWORD PTR [rbx], xmm0
	add	rsp, 72
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	pop	rbx
	.cfi_def_cfa_offset 16
	pop	rbp
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1630:
	.cfi_restore_state
	pxor	xmm1, xmm1
	jmp	.L1628
	.cfi_endproc
.LFE92:
	.size	CPOW_, .-CPOW_
	.p2align 4
	.globl	CLOG10_
	.type	CLOG10_, @function
CLOG10_:
.LFB95:
	.cfi_startproc
	endbr64
.L1637:
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movapd	xmm4, xmm0
	pxor	xmm0, xmm0
	movapd	xmm3, xmm1
	push	rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	mov	rbp, rdi
	mov	rbx, rsi
	sub	rsp, 56
	.cfi_def_cfa_offset 80
	ucomisd	xmm4, xmm0
	mov	QWORD PTR 32[rsp], 0
	mov	QWORD PTR 40[rsp], 0
	jp	.L1638
	jne	.L1638
	xor	eax, eax
	ucomisd	xmm1, xmm0
	mov	edx, 0
	setnp	al
	cmovne	eax, edx
	test	eax, eax
	jne	.L1640
	movapd	xmm0, xmm1
	andpd	xmm0, XMMWORD PTR .LC18[rip]
.L1641:
	movsd	QWORD PTR 24[rsp], xmm3
	movsd	QWORD PTR 16[rsp], xmm4
	call	log@PLT
	movsd	xmm4, QWORD PTR 16[rsp]
	movsd	xmm3, QWORD PTR 24[rsp]
	movsd	QWORD PTR 8[rsp], xmm0
	movapd	xmm1, xmm4
	movapd	xmm0, xmm3
	call	atan2@PLT
	movsd	xmm1, QWORD PTR .LC125[rip]
	movsd	xmm2, QWORD PTR 8[rsp]
	mulsd	xmm0, xmm1
.L1644:
	mulsd	xmm2, xmm1
	movsd	QWORD PTR 0[rbp], xmm2
	movsd	QWORD PTR [rbx], xmm0
	add	rsp, 56
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	pop	rbx
	.cfi_def_cfa_offset 16
	pop	rbp
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1638:
	.cfi_restore_state
	pxor	xmm2, xmm2
	movq	xmm1, QWORD PTR .LC18[rip]
	movapd	xmm0, xmm4
	ucomisd	xmm3, xmm2
	andpd	xmm0, xmm1
	jp	.L1646
	je	.L1641
.L1646:
	andpd	xmm1, xmm3
	comisd	xmm0, xmm1
	jnb	.L1643
	movapd	xmm0, xmm4
	divsd	xmm0, xmm3
	mulsd	xmm0, xmm0
	addsd	xmm0, QWORD PTR .LC19[rip]
	sqrtsd	xmm0, xmm0
	mulsd	xmm0, xmm1
	jmp	.L1641
	.p2align 4,,10
	.p2align 3
.L1640:
	mov	esi, 23
	lea	rdi, .LC141[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	movsd	xmm2, QWORD PTR .LC120[rip]
	pxor	xmm0, xmm0
	movsd	xmm1, QWORD PTR .LC125[rip]
	divsd	xmm2, xmm0
	jmp	.L1644
	.p2align 4,,10
	.p2align 3
.L1643:
	movapd	xmm1, xmm3
	divsd	xmm1, xmm4
	mulsd	xmm1, xmm1
	addsd	xmm1, QWORD PTR .LC19[rip]
	sqrtsd	xmm1, xmm1
	mulsd	xmm0, xmm1
	jmp	.L1641
	.cfi_endproc
.LFE95:
	.size	CLOG10_, .-CLOG10_
	.p2align 4
	.globl	CSQRT_
	.type	CSQRT_, @function
CSQRT_:
.LFB96:
	.cfi_startproc
	endbr64
.L1649:
	pxor	xmm3, xmm3
	movq	xmm2, QWORD PTR .LC18[rip]
	movapd	xmm4, xmm1
	ucomisd	xmm0, xmm3
	andpd	xmm4, xmm2
	jp	.L1650
	jne	.L1650
	ucomisd	xmm1, xmm3
	jp	.L1652
	jne	.L1652
	movapd	xmm0, xmm3
	movapd	xmm2, xmm3
.L1654:
.L1661:
	movsd	QWORD PTR [rdi], xmm0
	movsd	QWORD PTR [rsi], xmm2
	ret
	.p2align 4,,10
	.p2align 3
.L1650:
	pxor	xmm3, xmm3
	andpd	xmm2, xmm0
	ucomisd	xmm1, xmm3
	jp	.L1666
	je	.L1655
.L1666:
	comisd	xmm2, xmm4
	jnb	.L1657
	movapd	xmm2, xmm0
	divsd	xmm2, xmm1
	mulsd	xmm2, xmm2
	addsd	xmm2, QWORD PTR .LC19[rip]
	sqrtsd	xmm2, xmm2
	mulsd	xmm2, xmm4
.L1655:
	pxor	xmm3, xmm3
	ucomisd	xmm2, xmm3
	jp	.L1667
	je	.L1662
.L1667:
	pxor	xmm5, xmm5
	comisd	xmm0, xmm5
	jnb	.L1663
	subsd	xmm2, xmm0
	movsd	xmm3, QWORD PTR .LC114[rip]
	comisd	xmm1, xmm5
	mulsd	xmm4, xmm3
	mulsd	xmm2, xmm3
	movapd	xmm0, xmm4
	sqrtsd	xmm2, xmm2
	divsd	xmm0, xmm2
	jnb	.L1661
.L1659:
	xorpd	xmm2, XMMWORD PTR .LC142[rip]
	jmp	.L1661
	.p2align 4,,10
	.p2align 3
.L1663:
	movapd	xmm4, xmm2
.L1652:
	addsd	xmm0, xmm4
	movsd	xmm2, QWORD PTR .LC114[rip]
	mulsd	xmm0, xmm2
	mulsd	xmm2, xmm1
	sqrtsd	xmm0, xmm0
	divsd	xmm2, xmm0
	movsd	QWORD PTR [rdi], xmm0
	movsd	QWORD PTR [rsi], xmm2
	ret
	.p2align 4,,10
	.p2align 3
.L1662:
	pxor	xmm0, xmm0
	movapd	xmm2, xmm0
	movsd	QWORD PTR [rdi], xmm0
	movsd	QWORD PTR [rsi], xmm2
	ret
	.p2align 4,,10
	.p2align 3
.L1657:
	movapd	xmm3, xmm1
	divsd	xmm3, xmm0
	mulsd	xmm3, xmm3
	addsd	xmm3, QWORD PTR .LC19[rip]
	sqrtsd	xmm3, xmm3
	mulsd	xmm2, xmm3
	jmp	.L1655
	.cfi_endproc
.LFE96:
	.size	CSQRT_, .-CSQRT_
	.p2align 4
	.globl	CSIN_
	.type	CSIN_, @function
CSIN_:
.LFB97:
	.cfi_startproc
	endbr64
.L1670:
	push	r14
	.cfi_def_cfa_offset 16
	.cfi_offset 14, -16
	movq	r14, xmm1
	push	rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	mov	rbp, rdi
	push	rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	mov	rbx, rsi
	sub	rsp, 32
	.cfi_def_cfa_offset 64
	lea	rdi, 24[rsp]
	lea	rsi, 16[rsp]
	call	sincos@PLT
	movq	xmm0, r14
	call	exp@PLT
	movsd	QWORD PTR 8[rsp], xmm0
	movq	xmm0, r14
	xorpd	xmm0, XMMWORD PTR .LC142[rip]
	call	exp@PLT
	movsd	xmm2, QWORD PTR 8[rsp]
	movsd	xmm3, QWORD PTR .LC114[rip]
	movapd	xmm1, xmm2
	subsd	xmm2, xmm0
	addsd	xmm1, xmm0
	mulsd	xmm1, QWORD PTR 24[rsp]
	mulsd	xmm1, xmm3
	movsd	QWORD PTR 0[rbp], xmm1
	mulsd	xmm2, QWORD PTR 16[rsp]
	mulsd	xmm2, xmm3
	movsd	QWORD PTR [rbx], xmm2
	add	rsp, 32
	.cfi_def_cfa_offset 32
	pop	rbx
	.cfi_def_cfa_offset 24
	pop	rbp
	.cfi_def_cfa_offset 16
	pop	r14
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE97:
	.size	CSIN_, .-CSIN_
	.p2align 4
	.globl	CCOS_
	.type	CCOS_, @function
CCOS_:
.LFB98:
	.cfi_startproc
	endbr64
.L1673:
	push	r14
	.cfi_def_cfa_offset 16
	.cfi_offset 14, -16
	movq	r14, xmm1
	push	rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	mov	rbp, rdi
	push	rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	mov	rbx, rsi
	sub	rsp, 32
	.cfi_def_cfa_offset 64
	lea	rdi, 24[rsp]
	lea	rsi, 16[rsp]
	call	sincos@PLT
	movq	xmm0, r14
	call	exp@PLT
	movq	xmm4, QWORD PTR .LC142[rip]
	movsd	QWORD PTR 8[rsp], xmm0
	movq	xmm0, r14
	xorpd	xmm0, xmm4
	call	exp@PLT
	movsd	xmm2, QWORD PTR 8[rsp]
	movsd	xmm3, QWORD PTR .LC114[rip]
	movq	xmm4, QWORD PTR .LC142[rip]
	movapd	xmm1, xmm2
	subsd	xmm2, xmm0
	addsd	xmm1, xmm0
	mulsd	xmm1, QWORD PTR 16[rsp]
	mulsd	xmm1, xmm3
	movsd	QWORD PTR 0[rbp], xmm1
	movsd	xmm1, QWORD PTR 24[rsp]
	xorpd	xmm1, xmm4
	mulsd	xmm1, xmm2
	movapd	xmm0, xmm1
	mulsd	xmm0, xmm3
	movsd	QWORD PTR [rbx], xmm0
	add	rsp, 32
	.cfi_def_cfa_offset 32
	pop	rbx
	.cfi_def_cfa_offset 24
	pop	rbp
	.cfi_def_cfa_offset 16
	pop	r14
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE98:
	.size	CCOS_, .-CCOS_
	.p2align 4
	.globl	CTAN_
	.type	CTAN_, @function
CTAN_:
.LFB99:
	.cfi_startproc
	endbr64
.L1676:
	push	r14
	.cfi_def_cfa_offset 16
	.cfi_offset 14, -16
	movq	r14, xmm1
	push	rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	mov	rbp, rsi
	push	rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	mov	rbx, rdi
	sub	rsp, 32
	.cfi_def_cfa_offset 64
	lea	rdi, 24[rsp]
	lea	rsi, 16[rsp]
	call	sincos@PLT
	movq	xmm0, r14
	call	exp@PLT
	movq	xmm3, QWORD PTR .LC142[rip]
	movsd	QWORD PTR 8[rsp], xmm0
	movq	xmm0, r14
	xorpd	xmm0, xmm3
	call	exp@PLT
	movsd	xmm2, QWORD PTR 8[rsp]
	mov	rsi, rbp
	movsd	xmm4, QWORD PTR 24[rsp]
	movsd	xmm1, QWORD PTR 16[rsp]
	movq	xmm3, QWORD PTR .LC142[rip]
	mov	rdi, rbx
	movapd	xmm5, xmm2
	subsd	xmm2, xmm0
	addsd	xmm5, xmm0
	xorpd	xmm3, xmm4
	movsd	xmm0, QWORD PTR .LC114[rip]
	add	rsp, 32
	.cfi_def_cfa_offset 32
	pop	rbx
	.cfi_def_cfa_offset 24
	pop	rbp
	.cfi_def_cfa_offset 16
	mulsd	xmm3, xmm2
	pop	r14
	.cfi_def_cfa_offset 8
	mulsd	xmm4, xmm5
	movapd	xmm6, xmm5
	mulsd	xmm6, xmm1
	mulsd	xmm1, xmm2
	mulsd	xmm3, xmm0
	mulsd	xmm4, xmm0
	mulsd	xmm6, xmm0
	mulsd	xmm1, xmm0
	movapd	xmm0, xmm4
	movapd	xmm2, xmm6
	jmp	CDIV_
	.cfi_endproc
.LFE99:
	.size	CTAN_, .-CTAN_
	.p2align 4
	.globl	CSINH_
	.type	CSINH_, @function
CSINH_:
.LFB100:
	.cfi_startproc
	endbr64
.L1679:
	push	r14
	.cfi_def_cfa_offset 16
	.cfi_offset 14, -16
	movq	r14, xmm0
	movapd	xmm0, xmm1
	push	rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	mov	rbp, rdi
	push	rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	mov	rbx, rsi
	sub	rsp, 32
	.cfi_def_cfa_offset 64
	lea	rdi, 24[rsp]
	lea	rsi, 16[rsp]
	call	sincos@PLT
	movq	xmm0, r14
	call	exp@PLT
	movsd	QWORD PTR 8[rsp], xmm0
	movq	xmm0, r14
	xorpd	xmm0, XMMWORD PTR .LC142[rip]
	call	exp@PLT
	movsd	xmm1, QWORD PTR 8[rsp]
	movsd	xmm3, QWORD PTR .LC114[rip]
	movapd	xmm2, xmm1
	addsd	xmm1, xmm0
	subsd	xmm2, xmm0
	mulsd	xmm2, QWORD PTR 16[rsp]
	mulsd	xmm2, xmm3
	movsd	QWORD PTR 0[rbp], xmm2
	mulsd	xmm1, QWORD PTR 24[rsp]
	mulsd	xmm1, xmm3
	movsd	QWORD PTR [rbx], xmm1
	add	rsp, 32
	.cfi_def_cfa_offset 32
	pop	rbx
	.cfi_def_cfa_offset 24
	pop	rbp
	.cfi_def_cfa_offset 16
	pop	r14
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE100:
	.size	CSINH_, .-CSINH_
	.p2align 4
	.globl	CCOSH_
	.type	CCOSH_, @function
CCOSH_:
.LFB101:
	.cfi_startproc
	endbr64
.L1682:
	push	r14
	.cfi_def_cfa_offset 16
	.cfi_offset 14, -16
	movq	r14, xmm0
	movapd	xmm0, xmm1
	push	rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	mov	rbp, rdi
	push	rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	mov	rbx, rsi
	sub	rsp, 32
	.cfi_def_cfa_offset 64
	lea	rdi, 24[rsp]
	lea	rsi, 16[rsp]
	call	sincos@PLT
	movq	xmm0, r14
	call	exp@PLT
	movsd	QWORD PTR 8[rsp], xmm0
	movq	xmm0, r14
	xorpd	xmm0, XMMWORD PTR .LC142[rip]
	call	exp@PLT
	movsd	xmm1, QWORD PTR 8[rsp]
	movsd	xmm3, QWORD PTR .LC114[rip]
	movapd	xmm2, xmm1
	subsd	xmm1, xmm0
	addsd	xmm2, xmm0
	mulsd	xmm2, QWORD PTR 16[rsp]
	mulsd	xmm2, xmm3
	movsd	QWORD PTR 0[rbp], xmm2
	mulsd	xmm1, QWORD PTR 24[rsp]
	mulsd	xmm1, xmm3
	movsd	QWORD PTR [rbx], xmm1
	add	rsp, 32
	.cfi_def_cfa_offset 32
	pop	rbx
	.cfi_def_cfa_offset 24
	pop	rbp
	.cfi_def_cfa_offset 16
	pop	r14
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE101:
	.size	CCOSH_, .-CCOSH_
	.p2align 4
	.globl	CTANH_
	.type	CTANH_, @function
CTANH_:
.LFB102:
	.cfi_startproc
	endbr64
.L1685:
	push	r14
	.cfi_def_cfa_offset 16
	.cfi_offset 14, -16
	movq	r14, xmm0
	movapd	xmm0, xmm1
	push	rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	mov	rbp, rsi
	push	rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	mov	rbx, rdi
	sub	rsp, 32
	.cfi_def_cfa_offset 64
	lea	rdi, 24[rsp]
	lea	rsi, 16[rsp]
	call	sincos@PLT
	movq	xmm0, r14
	call	exp@PLT
	movsd	QWORD PTR 8[rsp], xmm0
	movq	xmm0, r14
	xorpd	xmm0, XMMWORD PTR .LC142[rip]
	call	exp@PLT
	movsd	xmm2, QWORD PTR 8[rsp]
	mov	rsi, rbp
	mov	rdi, rbx
	movsd	xmm5, QWORD PTR 16[rsp]
	movsd	xmm1, QWORD PTR 24[rsp]
	movapd	xmm4, xmm2
	addsd	xmm2, xmm0
	subsd	xmm4, xmm0
	movapd	xmm6, xmm5
	movsd	xmm0, QWORD PTR .LC114[rip]
	add	rsp, 32
	.cfi_def_cfa_offset 32
	pop	rbx
	.cfi_def_cfa_offset 24
	pop	rbp
	.cfi_def_cfa_offset 16
	mulsd	xmm6, xmm2
	pop	r14
	.cfi_def_cfa_offset 8
	movapd	xmm3, xmm4
	mulsd	xmm4, xmm5
	mulsd	xmm3, xmm1
	mulsd	xmm1, xmm2
	mulsd	xmm6, xmm0
	mulsd	xmm4, xmm0
	mulsd	xmm3, xmm0
	mulsd	xmm1, xmm0
	movapd	xmm2, xmm6
	movapd	xmm0, xmm4
	jmp	CDIV_
	.cfi_endproc
.LFE102:
	.size	CTANH_, .-CTANH_
	.p2align 4
	.globl	CASIN_
	.type	CASIN_, @function
CASIN_:
.LFB103:
	.cfi_startproc
	endbr64
.L1688:
	movapd	xmm2, xmm1
	movapd	xmm5, xmm0
	movapd	xmm4, xmm0
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mulsd	xmm2, xmm1
	push	rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	pxor	xmm3, xmm3
	mov	rbp, rdi
	mulsd	xmm0, xmm0
	mov	rbx, rsi
	mulsd	xmm5, xmm1
	sub	rsp, 40
	.cfi_def_cfa_offset 64
	movsd	xmm7, QWORD PTR .LC19[rip]
	subsd	xmm0, xmm2
	movapd	xmm2, xmm7
	addsd	xmm5, xmm5
	subsd	xmm2, xmm0
	movq	xmm0, QWORD PTR .LC18[rip]
	movapd	xmm6, xmm5
	andpd	xmm6, xmm0
	ucomisd	xmm2, xmm3
	jp	.L1689
	jne	.L1689
	ucomisd	xmm5, xmm3
	jp	.L1691
	jne	.L1691
	movapd	xmm2, xmm3
	movapd	xmm0, xmm3
	movq	xmm3, QWORD PTR .LC142[rip]
.L1693:
.L1700:
	addsd	xmm4, xmm2
	subsd	xmm0, xmm1
	movaps	XMMWORD PTR [rsp], xmm3
	lea	rdi, 16[rsp]
	lea	rsi, 24[rsp]
	mov	QWORD PTR 16[rsp], 0
	movapd	xmm1, xmm4
	call	CLOG_
	movsd	xmm0, QWORD PTR 24[rsp]
	movapd	xmm3, XMMWORD PTR [rsp]
	movsd	QWORD PTR 0[rbp], xmm0
	movsd	xmm0, QWORD PTR 16[rsp]
	xorpd	xmm0, xmm3
	movsd	QWORD PTR [rbx], xmm0
	add	rsp, 40
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	pop	rbx
	.cfi_def_cfa_offset 16
	pop	rbp
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1689:
	.cfi_restore_state
	pxor	xmm3, xmm3
	andpd	xmm0, xmm2
	ucomisd	xmm5, xmm3
	jp	.L1705
	je	.L1694
.L1705:
	comisd	xmm0, xmm6
	jnb	.L1696
	movapd	xmm3, xmm2
	divsd	xmm3, xmm5
	mulsd	xmm3, xmm3
	addsd	xmm3, xmm7
	movapd	xmm0, xmm3
	sqrtsd	xmm0, xmm0
	mulsd	xmm0, xmm6
.L1694:
	pxor	xmm3, xmm3
	ucomisd	xmm0, xmm3
	jp	.L1706
	je	.L1701
.L1706:
	pxor	xmm7, xmm7
	comisd	xmm2, xmm7
	jnb	.L1702
	subsd	xmm0, xmm2
	movsd	xmm3, QWORD PTR .LC114[rip]
	comisd	xmm7, xmm5
	mulsd	xmm6, xmm3
	movapd	xmm2, xmm0
	mulsd	xmm2, xmm3
	movq	xmm3, QWORD PTR .LC142[rip]
	movapd	xmm0, xmm6
	sqrtsd	xmm2, xmm2
	divsd	xmm0, xmm2
	jnb	.L1700
.L1698:
	xorpd	xmm2, xmm3
	jmp	.L1700
	.p2align 4,,10
	.p2align 3
.L1702:
	movapd	xmm6, xmm0
.L1691:
	addsd	xmm2, xmm6
	movsd	xmm6, QWORD PTR .LC114[rip]
	movq	xmm3, QWORD PTR .LC142[rip]
	xorpd	xmm5, xmm3
	movapd	xmm0, xmm2
	movapd	xmm2, xmm5
	mulsd	xmm0, xmm6
	mulsd	xmm2, xmm6
	sqrtsd	xmm0, xmm0
	divsd	xmm2, xmm0
	jmp	.L1700
	.p2align 4,,10
	.p2align 3
.L1701:
	pxor	xmm2, xmm2
	movq	xmm3, QWORD PTR .LC142[rip]
	movapd	xmm0, xmm2
	jmp	.L1700
	.p2align 4,,10
	.p2align 3
.L1696:
	movapd	xmm3, xmm5
	divsd	xmm3, xmm2
	mulsd	xmm3, xmm3
	addsd	xmm3, xmm7
	sqrtsd	xmm3, xmm3
	mulsd	xmm0, xmm3
	jmp	.L1694
	.cfi_endproc
.LFE103:
	.size	CASIN_, .-CASIN_
	.p2align 4
	.globl	CACOS_
	.type	CACOS_, @function
CACOS_:
.LFB104:
	.cfi_startproc
	endbr64
.L1711:
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rdi
	push	rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	mov	rbx, rsi
	sub	rsp, 24
	.cfi_def_cfa_offset 48
	lea	rsi, 8[rsp]
	mov	rdi, rsp
	call	CASIN_
	movsd	xmm0, QWORD PTR .LC143[rip]
	subsd	xmm0, QWORD PTR [rsp]
	movsd	QWORD PTR 0[rbp], xmm0
	movsd	xmm0, QWORD PTR 8[rsp]
	xorpd	xmm0, XMMWORD PTR .LC142[rip]
	movsd	QWORD PTR [rbx], xmm0
	add	rsp, 24
	.cfi_def_cfa_offset 24
	pop	rbx
	.cfi_def_cfa_offset 16
	pop	rbp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE104:
	.size	CACOS_, .-CACOS_
	.p2align 4
	.globl	CATAN_
	.type	CATAN_, @function
CATAN_:
.LFB105:
	.cfi_startproc
	endbr64
.L1714:
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movapd	xmm4, xmm1
	movapd	xmm3, xmm0
	movapd	xmm1, xmm0
	push	rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	movapd	xmm0, xmm4
	mov	rbp, rdi
	mov	rbx, rsi
	sub	rsp, 40
	.cfi_def_cfa_offset 64
	movsd	xmm2, QWORD PTR .LC19[rip]
	xorpd	xmm1, XMMWORD PTR .LC142[rip]
	lea	rsi, 8[rsp]
	mov	rdi, rsp
	addsd	xmm0, xmm2
	subsd	xmm2, xmm4
	call	CDIV_
	movsd	xmm0, QWORD PTR [rsp]
	movsd	xmm1, QWORD PTR 8[rsp]
	lea	rdi, 16[rsp]
	mov	QWORD PTR 16[rsp], 0
	lea	rsi, 24[rsp]
	call	CLOG_
	movsd	xmm0, QWORD PTR .LC144[rip]
	mulsd	xmm0, QWORD PTR 24[rsp]
	movsd	QWORD PTR 0[rbp], xmm0
	movsd	xmm0, QWORD PTR .LC114[rip]
	mulsd	xmm0, QWORD PTR 16[rsp]
	movsd	QWORD PTR [rbx], xmm0
	add	rsp, 40
	.cfi_def_cfa_offset 24
	pop	rbx
	.cfi_def_cfa_offset 16
	pop	rbp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE105:
	.size	CATAN_, .-CATAN_
	.p2align 4
	.globl	MXVALIDNUM_
	.type	MXVALIDNUM_, @function
MXVALIDNUM_:
.LFB106:
	.cfi_startproc
	endbr64
	xor	eax, eax
	test	rdi, rdi
	je	.L1716
	movzx	ecx, BYTE PTR 24[rdi]
	neg	cl
	sbb	edx, edx
	test	edx, edx
	jne	.L1716
.L1717:
	mov	eax, 1
	test	rsi, rsi
	jle	.L1716
	cmp	QWORD PTR 32[rdi], rsi
	sete	al
.L1716:
	ret
	.cfi_endproc
.LFE106:
	.size	MXVALIDNUM_, .-MXVALIDNUM_
	.p2align 4
	.globl	MXSHAPE_
	.type	MXSHAPE_, @function
MXSHAPE_:
.LFB107:
	.cfi_startproc
	endbr64
.L1723:
	mov	rcx, QWORD PTR 48[rdi]
	mov	rax, QWORD PTR 32[rdi]
	add	rcx, 1
	sub	rcx, QWORD PTR 40[rdi]
	mov	QWORD PTR [rsi], rcx
	cmp	rax, 1
	je	.L1726
	mov	rax, QWORD PTR 64[rdi]
	add	rax, 1
	sub	rax, QWORD PTR 56[rdi]
.L1725:
.L1726:
	mov	QWORD PTR [rdx], rax
	ret
	.cfi_endproc
.LFE107:
	.size	MXSHAPE_, .-MXSHAPE_
	.p2align 4
	.globl	MXENSURE2D_
	.type	MXENSURE2D_, @function
MXENSURE2D_:
.LFB108:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	xor	eax, eax
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	mov	r12, rdx
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 104
	.cfi_def_cfa_offset 160
	test	rsi, rsi
	setle	al
	neg	eax
	test	rdx, rdx
	setle	dl
	movzx	edx, dl
	neg	edx
	or	eax, edx
	jne	.L1730
	mov	r15, QWORD PTR G_ARRAYS$[rip]
	test	r15, r15
	je	.L1730
	lea	rax, -1[r12]
	mov	rbx, rsi
	lea	r13, 64[rsp]
	mov	rbp, rdi
	mov	QWORD PTR 8[rsp], rax
	lea	rax, -1[rsi]
	mov	QWORD PTR 16[rsp], rax
	call	fb_TRIM@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, r13
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	esi, 1
	mov	rdi, r13
	call	fb_RIGHT@PLT
	mov	ecx, 2
	lea	rdx, .LC47[rip]
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	mov	rsi, r13
	mov	rdi, r15
	test	eax, eax
	mov	DWORD PTR 28[rsp], eax
	sete	BYTE PTR 27[rsp]
	imul	rbx, r12
	call	ARRAYFIND_
	mov	r12, rax
	test	rax, rax
	je	.L1750
	mov	rdi, rax
	call	ARRAYFREEDATA_
	movzx	eax, BYTE PTR 27[rsp]
	movdqa	xmm0, XMMWORD PTR .LC145[rip]
	mov	QWORD PTR 56[r12], 0
	mov	BYTE PTR 24[r12], al
	mov	rax, QWORD PTR 16[rsp]
	movups	XMMWORD PTR 32[r12], xmm0
	mov	QWORD PTR 48[r12], rax
	mov	rax, QWORD PTR 8[rsp]
	mov	QWORD PTR 64[r12], rax
	test	rbx, rbx
	jle	.L1749
	mov	edx, DWORD PTR 28[rsp]
	test	edx, edx
	je	.L1735
	lea	rdi, 0[0+rbx*8]
	mov	esi, 1
	call	calloc@PLT
	mov	QWORD PTR 72[r12], rax
.L1749:
	mov	rdi, r13
	call	fb_StrDelete@PLT
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	add	rsp, 104
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	mov	rsi, rbp
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	jmp	ARRAYFIND_
	.p2align 4,,10
	.p2align 3
.L1730:
	.cfi_restore_state
	add	rsp, 104
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	xor	eax, eax
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1750:
	.cfi_restore_state
	mov	rdx, QWORD PTR [r15]
	mov	r12, QWORD PTR 8[r15]
	cmp	rdx, r12
	jge	.L1732
	mov	rax, QWORD PTR 16[r15]
.L1733:
.L1742:
	lea	rcx, [rdx+rdx*4]
	xor	r8d, r8d
	mov	rsi, -1
	lea	rdx, [rdx+rcx*2]
	mov	rcx, -1
	lea	r12, [rax+rdx*8]
	mov	rdx, r13
	mov	rdi, r12
	call	fb_StrAssign@PLT
	movzx	eax, BYTE PTR 27[rsp]
	movdqa	xmm0, XMMWORD PTR .LC145[rip]
	mov	QWORD PTR 56[r12], 0
	mov	BYTE PTR 24[r12], al
	mov	rax, QWORD PTR 16[rsp]
	movups	XMMWORD PTR 32[r12], xmm0
	pxor	xmm0, xmm0
	mov	QWORD PTR 48[r12], rax
	mov	rax, QWORD PTR 8[rsp]
	movups	XMMWORD PTR 72[r12], xmm0
	mov	QWORD PTR 64[r12], rax
	test	rbx, rbx
	jle	.L1746
	mov	eax, DWORD PTR 28[rsp]
	test	eax, eax
	je	.L1744
	lea	rdi, 0[0+rbx*8]
	mov	esi, 1
	call	calloc@PLT
	mov	QWORD PTR 72[r12], rax
.L1743:
.L1745:
.L1746:
	add	QWORD PTR [r15], 1
	jmp	.L1749
	.p2align 4,,10
	.p2align 3
.L1735:
.L1734:
.L1736:
.L1737:
	lea	rdi, [rbx+rbx*2]
	mov	esi, 1
	sal	rdi, 3
	call	calloc@PLT
	mov	QWORD PTR 80[r12], rax
	jmp	.L1749
	.p2align 4,,10
	.p2align 3
.L1744:
	lea	rdi, [rbx+rbx*2]
	mov	esi, 1
	sal	rdi, 3
	call	calloc@PLT
	mov	QWORD PTR 80[r12], rax
	jmp	.L1746
	.p2align 4,,10
	.p2align 3
.L1732:
	lea	rax, [r12+r12]
	mov	esi, 1
	lea	rdx, [rax+r12*8]
	mov	QWORD PTR 8[r15], rax
	lea	rdi, [rax+rdx*2]
	sal	rdi, 3
	call	calloc@PLT
	sub	r12, 1
	mov	rcx, r12
	js	.L1741
	mov	QWORD PTR 32[rsp], rax
	xor	r11d, r11d
	xor	r14d, r14d
	mov	r12, rcx
	mov	QWORD PTR 56[rsp], r13
	mov	QWORD PTR 40[rsp], rbx
	mov	rbx, rax
	mov	QWORD PTR 48[rsp], rbp
	mov	rbp, r11
	.p2align 4,,10
	.p2align 3
.L1740:
	mov	r13, QWORD PTR 16[r15]
	mov	rdi, rbx
	xor	r8d, r8d
	add	rbp, 1
	mov	rcx, -1
	mov	rsi, -1
	add	rbx, 88
	add	r13, r14
	mov	rdx, r13
	call	fb_StrAssign@PLT
	movzx	eax, BYTE PTR 24[r13]
	xor	r8d, r8d
	mov	ecx, 1
	lea	rdx, .LC23[rip]
	mov	rsi, -1
	mov	BYTE PTR -64[rbx], al
	mov	rax, QWORD PTR 32[r13]
	mov	QWORD PTR -56[rbx], rax
	mov	rax, QWORD PTR 40[r13]
	mov	QWORD PTR -48[rbx], rax
	mov	rax, QWORD PTR 48[r13]
	mov	QWORD PTR -40[rbx], rax
	mov	rax, QWORD PTR 56[r13]
	mov	QWORD PTR -32[rbx], rax
	mov	rax, QWORD PTR 64[r13]
	mov	QWORD PTR -24[rbx], rax
	mov	rax, QWORD PTR 72[r13]
	mov	QWORD PTR -16[rbx], rax
	mov	rax, QWORD PTR 80[r13]
	mov	QWORD PTR -8[rbx], rax
	mov	rdi, QWORD PTR 16[r15]
	add	rdi, r14
	add	r14, 88
	call	fb_StrAssign@PLT
	cmp	r12, rbp
	jge	.L1740
	mov	rax, QWORD PTR 32[rsp]
	mov	rbx, QWORD PTR 40[rsp]
	mov	rbp, QWORD PTR 48[rsp]
	mov	r13, QWORD PTR 56[rsp]
.L1741:
	mov	rdi, QWORD PTR 16[r15]
	mov	QWORD PTR 32[rsp], rax
	call	free@PLT
	mov	rax, QWORD PTR 32[rsp]
	mov	rdx, QWORD PTR [r15]
	mov	QWORD PTR 16[r15], rax
	jmp	.L1742
	.cfi_endproc
.LFE108:
	.size	MXENSURE2D_, .-MXENSURE2D_
	.p2align 4
	.globl	MXENSURE1D_
	.type	MXENSURE1D_, @function
MXENSURE1D_:
.LFB109:
	.cfi_startproc
	endbr64
	test	rsi, rsi
	jle	.L1773
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 88
	.cfi_def_cfa_offset 144
	mov	r15, QWORD PTR G_ARRAYS$[rip]
	test	r15, r15
	je	.L1754
	lea	rax, -1[rsi]
	lea	r13, 48[rsp]
	mov	rbp, rdi
	mov	rbx, rsi
	mov	QWORD PTR [rsp], rax
	call	fb_TRIM@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, r13
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	esi, 1
	mov	rdi, r13
	call	fb_RIGHT@PLT
	mov	ecx, 2
	lea	rdx, .LC47[rip]
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	mov	rsi, r13
	mov	rdi, r15
	test	eax, eax
	mov	DWORD PTR 8[rsp], eax
	sete	BYTE PTR 15[rsp]
	call	ARRAYFIND_
	mov	r12, rax
	test	rax, rax
	je	.L1777
	mov	rdi, rax
	call	ARRAYFREEDATA_
	movzx	eax, BYTE PTR 15[rsp]
	mov	edx, DWORD PTR 8[rsp]
	mov	QWORD PTR 56[r12], 0
	movdqa	xmm0, XMMWORD PTR .LC147[rip]
	mov	QWORD PTR 64[r12], 0
	mov	BYTE PTR 24[r12], al
	mov	rax, QWORD PTR [rsp]
	movups	XMMWORD PTR 32[r12], xmm0
	mov	QWORD PTR 48[r12], rax
	test	edx, edx
	je	.L1758
	lea	rdi, 0[0+rbx*8]
	mov	esi, 1
	call	calloc@PLT
	mov	QWORD PTR 72[r12], rax
.L1776:
	mov	rdi, r13
	call	fb_StrDelete@PLT
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	add	rsp, 88
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	mov	rsi, rbp
	pop	rbx
	.cfi_restore 3
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_restore 6
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_restore 12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_restore 13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_restore 14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_restore 15
	.cfi_def_cfa_offset 8
	jmp	ARRAYFIND_
	.p2align 4,,10
	.p2align 3
.L1754:
	.cfi_restore_state
	add	rsp, 88
	.cfi_def_cfa_offset 56
	xor	eax, eax
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1773:
	.cfi_restore 3
	.cfi_restore 6
	.cfi_restore 12
	.cfi_restore 13
	.cfi_restore 14
	.cfi_restore 15
	xor	eax, eax
	ret
	.p2align 4,,10
	.p2align 3
.L1777:
	.cfi_def_cfa_offset 144
	.cfi_offset 3, -56
	.cfi_offset 6, -48
	.cfi_offset 12, -40
	.cfi_offset 13, -32
	.cfi_offset 14, -24
	.cfi_offset 15, -16
	mov	rdx, QWORD PTR [r15]
	mov	r12, QWORD PTR 8[r15]
	cmp	rdx, r12
	jge	.L1756
	mov	rax, QWORD PTR 16[r15]
.L1757:
.L1766:
	lea	rcx, [rdx+rdx*4]
	xor	r8d, r8d
	mov	rsi, -1
	lea	rdx, [rdx+rcx*2]
	mov	rcx, -1
	lea	r12, [rax+rdx*8]
	mov	rdx, r13
	mov	rdi, r12
	call	fb_StrAssign@PLT
	movzx	eax, BYTE PTR 15[rsp]
	movdqa	xmm0, XMMWORD PTR .LC147[rip]
	mov	QWORD PTR 56[r12], 0
	mov	QWORD PTR 64[r12], 0
	mov	BYTE PTR 24[r12], al
	mov	rax, QWORD PTR [rsp]
	movups	XMMWORD PTR 32[r12], xmm0
	pxor	xmm0, xmm0
	mov	QWORD PTR 48[r12], rax
	mov	eax, DWORD PTR 8[rsp]
	movups	XMMWORD PTR 72[r12], xmm0
	test	eax, eax
	je	.L1767
	lea	rdi, 0[0+rbx*8]
	mov	esi, 1
	call	calloc@PLT
	mov	QWORD PTR 72[r12], rax
.L1768:
.L1769:
.L1770:
	add	QWORD PTR [r15], 1
	jmp	.L1776
	.p2align 4,,10
	.p2align 3
.L1758:
.L1759:
.L1760:
.L1761:
	lea	rdi, [rbx+rbx*2]
	mov	esi, 1
	sal	rdi, 3
	call	calloc@PLT
	mov	QWORD PTR 80[r12], rax
	jmp	.L1776
	.p2align 4,,10
	.p2align 3
.L1767:
	lea	rdi, [rbx+rbx*2]
	mov	esi, 1
	sal	rdi, 3
	call	calloc@PLT
	mov	QWORD PTR 80[r12], rax
	jmp	.L1770
	.p2align 4,,10
	.p2align 3
.L1756:
	lea	rax, [r12+r12]
	mov	esi, 1
	lea	rdx, [rax+r12*8]
	mov	QWORD PTR 8[r15], rax
	lea	rdi, [rax+rdx*2]
	sal	rdi, 3
	call	calloc@PLT
	sub	r12, 1
	mov	rcx, r12
	js	.L1765
	mov	QWORD PTR 16[rsp], rax
	xor	r11d, r11d
	xor	r14d, r14d
	mov	r12, rcx
	mov	QWORD PTR 40[rsp], r13
	mov	QWORD PTR 24[rsp], rbp
	mov	rbp, rax
	mov	QWORD PTR 32[rsp], rbx
	mov	rbx, r11
	.p2align 4,,10
	.p2align 3
.L1764:
	mov	r13, QWORD PTR 16[r15]
	mov	rdi, rbp
	xor	r8d, r8d
	add	rbx, 1
	mov	rcx, -1
	mov	rsi, -1
	add	rbp, 88
	add	r13, r14
	mov	rdx, r13
	call	fb_StrAssign@PLT
	movzx	eax, BYTE PTR 24[r13]
	xor	r8d, r8d
	mov	ecx, 1
	lea	rdx, .LC23[rip]
	mov	rsi, -1
	mov	BYTE PTR -64[rbp], al
	mov	rax, QWORD PTR 32[r13]
	mov	QWORD PTR -56[rbp], rax
	mov	rax, QWORD PTR 40[r13]
	mov	QWORD PTR -48[rbp], rax
	mov	rax, QWORD PTR 48[r13]
	mov	QWORD PTR -40[rbp], rax
	mov	rax, QWORD PTR 56[r13]
	mov	QWORD PTR -32[rbp], rax
	mov	rax, QWORD PTR 64[r13]
	mov	QWORD PTR -24[rbp], rax
	mov	rax, QWORD PTR 72[r13]
	mov	QWORD PTR -16[rbp], rax
	mov	rax, QWORD PTR 80[r13]
	mov	QWORD PTR -8[rbp], rax
	mov	rdi, QWORD PTR 16[r15]
	add	rdi, r14
	add	r14, 88
	call	fb_StrAssign@PLT
	cmp	r12, rbx
	jge	.L1764
	mov	rax, QWORD PTR 16[rsp]
	mov	rbp, QWORD PTR 24[rsp]
	mov	rbx, QWORD PTR 32[rsp]
	mov	r13, QWORD PTR 40[rsp]
.L1765:
	mov	rdi, QWORD PTR 16[r15]
	mov	QWORD PTR 16[rsp], rax
	call	free@PLT
	mov	rax, QWORD PTR 16[rsp]
	mov	rdx, QWORD PTR [r15]
	mov	QWORD PTR 16[r15], rax
	jmp	.L1766
	.cfi_endproc
.LFE109:
	.size	MXENSURE1D_, .-MXENSURE1D_
	.section	.rodata.str1.1
.LC148:
	.string	"Invalid matrix size in MXID"
	.text
	.p2align 4
	.globl	MXID_
	.type	MXID_, @function
MXID_:
.LFB110:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	push	rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	sub	rsp, 24
	.cfi_def_cfa_offset 48
	mov	QWORD PTR 8[rsp], 0
	test	rsi, rsi
	jle	.L1779
	sub	rsp, 8
	.cfi_def_cfa_offset 56
	lea	r8, -1[rsi]
	mov	rbp, rdi
	mov	rbx, rsi
	push	r8
	.cfi_def_cfa_offset 64
	mov	rsi, rdi
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	xor	ecx, ecx
	mov	edx, 2
	xor	r9d, r9d
	call	ARRAYCREATE_
	pop	rdx
	.cfi_def_cfa_offset 56
	pop	rcx
	.cfi_def_cfa_offset 48
	test	al, al
	je	.L1784
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	rsi, rbp
	call	ARRAYFIND_
	test	rax, rax
	je	.L1784
	movsd	xmm0, QWORD PTR .LC19[rip]
	lea	rdi, 8[0+rbx*8]
	xor	ecx, ecx
	xor	edx, edx
	.p2align 4,,10
	.p2align 3
.L1785:
	mov	rsi, QWORD PTR 72[rax]
	add	rdx, 1
	movsd	QWORD PTR [rsi+rcx], xmm0
	add	rcx, rdi
	cmp	rbx, rdx
	jne	.L1785
.L1781:
.L1786:
	add	rsp, 24
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	pop	rbx
	.cfi_def_cfa_offset 16
	pop	rbp
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1779:
	.cfi_restore_state
	mov	esi, 27
	lea	rdi, .LC148[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
.L1784:
	add	rsp, 24
	.cfi_def_cfa_offset 24
	pxor	xmm0, xmm0
	pop	rbx
	.cfi_def_cfa_offset 16
	pop	rbp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE110:
	.size	MXID_, .-MXID_
	.section	.rodata.str1.1
.LC149:
	.string	"Invalid matrix size in MXONES"
	.text
	.p2align 4
	.globl	MXONES_
	.type	MXONES_, @function
MXONES_:
.LFB111:
	.cfi_startproc
	endbr64
	push	r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	xor	eax, eax
	push	rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	mov	rbp, rdx
	push	rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	sub	rsp, 16
	.cfi_def_cfa_offset 48
	test	rsi, rsi
	mov	QWORD PTR 8[rsp], 0
	setle	al
	neg	eax
	test	rdx, rdx
	setle	dl
	movzx	edx, dl
	neg	edx
	or	eax, edx
	jne	.L1790
	sub	rsp, 8
	.cfi_def_cfa_offset 56
	lea	rax, -1[rbp]
	lea	r8, -1[rsi]
	mov	r12, rdi
	push	rax
	.cfi_def_cfa_offset 64
	mov	rbx, rsi
	mov	rsi, rdi
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	xor	ecx, ecx
	mov	edx, 2
	xor	r9d, r9d
	call	ARRAYCREATE_
	pop	rdx
	.cfi_def_cfa_offset 56
	pop	rcx
	.cfi_def_cfa_offset 48
	test	al, al
	je	.L1790
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	rsi, r12
	call	ARRAYFIND_
	test	rax, rax
	je	.L1790
	imul	rbx, rbp
	movsd	xmm0, QWORD PTR .LC19[rip]
	xor	edx, edx
	mov	rsi, rbx
	sub	rsi, 1
	js	.L1789
	.p2align 4,,10
	.p2align 3
.L1791:
	mov	rcx, QWORD PTR 72[rax]
	movsd	QWORD PTR [rcx+rdx*8], xmm0
	add	rdx, 1
	cmp	rsi, rdx
	jge	.L1791
	add	rsp, 16
	.cfi_remember_state
	.cfi_def_cfa_offset 32
	pop	rbx
	.cfi_def_cfa_offset 24
	pop	rbp
	.cfi_def_cfa_offset 16
	pop	r12
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1790:
	.cfi_restore_state
	mov	esi, 29
	lea	rdi, .LC149[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	pxor	xmm0, xmm0
.L1792:
.L1789:
	add	rsp, 16
	.cfi_def_cfa_offset 32
	pop	rbx
	.cfi_def_cfa_offset 24
	pop	rbp
	.cfi_def_cfa_offset 16
	pop	r12
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE111:
	.size	MXONES_, .-MXONES_
	.section	.rodata.str1.8
	.align 8
.LC150:
	.string	"Invalid matrix size in MXZEROS"
	.text
	.p2align 4
	.globl	MXZEROS_
	.type	MXZEROS_, @function
MXZEROS_:
.LFB112:
	.cfi_startproc
	endbr64
	push	rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	xor	eax, eax
	sub	rsp, 16
	.cfi_def_cfa_offset 32
	test	rsi, rsi
	mov	QWORD PTR 8[rsp], 0
	setle	al
	xor	ecx, ecx
	neg	eax
	test	rdx, rdx
	setle	cl
	neg	ecx
	or	eax, ecx
	jne	.L1805
	sub	rsp, 8
	.cfi_def_cfa_offset 40
	sub	rdx, 1
	lea	r8, -1[rsi]
	mov	rbx, rdi
	push	rdx
	.cfi_def_cfa_offset 48
	mov	rsi, rdi
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	xor	ecx, ecx
	mov	edx, 2
	xor	r9d, r9d
	call	ARRAYCREATE_
	pop	rdx
	.cfi_def_cfa_offset 40
	pop	rcx
	.cfi_def_cfa_offset 32
	test	al, al
	je	.L1805
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	rsi, rbx
	call	ARRAYFIND_
	test	rax, rax
	je	.L1805
.L1806:
	movsd	xmm0, QWORD PTR .LC19[rip]
	add	rsp, 16
	.cfi_remember_state
	.cfi_def_cfa_offset 16
	pop	rbx
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1805:
	.cfi_restore_state
	mov	esi, 30
	lea	rdi, .LC150[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	add	rsp, 16
	.cfi_def_cfa_offset 16
	pxor	xmm0, xmm0
	pop	rbx
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE112:
	.size	MXZEROS_, .-MXZEROS_
	.section	.rodata.str1.1
.LC151:
	.string	"Invalid matrix size in MXRND"
	.text
	.p2align 4
	.globl	MXRND_
	.type	MXRND_, @function
MXRND_:
.LFB113:
	.cfi_startproc
	endbr64
	push	r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	xor	eax, eax
	push	rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	push	rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	mov	rbx, rdx
	sub	rsp, 16
	.cfi_def_cfa_offset 48
	test	rsi, rsi
	mov	QWORD PTR 8[rsp], 0
	setle	al
	neg	eax
	test	rdx, rdx
	setle	dl
	movzx	edx, dl
	neg	edx
	or	eax, edx
	jne	.L1813
	sub	rsp, 8
	.cfi_def_cfa_offset 56
	lea	rax, -1[rbx]
	lea	r8, -1[rsi]
	mov	r12, rdi
	push	rax
	.cfi_def_cfa_offset 64
	mov	rbp, rsi
	mov	rsi, rdi
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	xor	ecx, ecx
	mov	edx, 2
	xor	r9d, r9d
	call	ARRAYCREATE_
	pop	rdx
	.cfi_def_cfa_offset 56
	pop	rcx
	.cfi_def_cfa_offset 48
	test	al, al
	je	.L1813
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	rsi, r12
	call	ARRAYFIND_
	mov	r12, rax
	test	rax, rax
	je	.L1813
	imul	rbp, rbx
	xor	ebx, ebx
	sub	rbp, 1
	js	.L1816
	.p2align 4,,10
	.p2align 3
.L1814:
	movss	xmm0, DWORD PTR .LC152[rip]
	call	fb_Rnd@PLT
	mov	rdx, QWORD PTR 72[r12]
	movsd	QWORD PTR [rdx+rbx*8], xmm0
	add	rbx, 1
	cmp	rbp, rbx
	jge	.L1814
.L1816:
	movsd	xmm0, QWORD PTR .LC19[rip]
	add	rsp, 16
	.cfi_remember_state
	.cfi_def_cfa_offset 32
	pop	rbx
	.cfi_def_cfa_offset 24
	pop	rbp
	.cfi_def_cfa_offset 16
	pop	r12
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1813:
	.cfi_restore_state
	mov	esi, 28
	lea	rdi, .LC151[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	add	rsp, 16
	.cfi_def_cfa_offset 32
	pxor	xmm0, xmm0
	pop	rbx
	.cfi_def_cfa_offset 24
	pop	rbp
	.cfi_def_cfa_offset 16
	pop	r12
	.cfi_def_cfa_offset 8
	ret
.L1815:
	.cfi_endproc
.LFE113:
	.size	MXRND_, .-MXRND_
	.section	.rodata.str1.8
	.align 8
.LC153:
	.string	"Invalid numeric vector/matrix in MXCOPY"
	.text
	.p2align 4
	.globl	MXCOPY_
	.type	MXCOPY_, @function
MXCOPY_:
.LFB114:
	.cfi_startproc
	endbr64
	push	r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	mov	r13, rsi
	mov	rsi, rdi
	push	r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	push	rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	push	rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	sub	rsp, 24
	.cfi_def_cfa_offset 64
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	QWORD PTR 8[rsp], 0
	call	ARRAYFIND_
	test	rax, rax
	je	.L1828
	mov	rbx, rax
	movzx	eax, BYTE PTR 24[rax]
	neg	al
	sbb	eax, eax
	test	eax, eax
	je	.L1855
.L1828:
	mov	esi, 39
	lea	rdi, .LC153[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
.L1831:
.L1836:
	add	rsp, 24
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	pxor	xmm0, xmm0
	pop	rbx
	.cfi_def_cfa_offset 32
	pop	rbp
	.cfi_def_cfa_offset 24
	pop	r12
	.cfi_def_cfa_offset 16
	pop	r13
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1855:
	.cfi_restore_state
	cmp	QWORD PTR 32[rbx], 1
	mov	rbp, QWORD PTR 48[rbx]
	mov	rax, QWORD PTR 40[rbx]
	jne	.L1829
	sub	rbp, rax
	lea	rax, 1[rbp]
	test	rax, rax
	jle	.L1831
	sub	rsp, 8
	.cfi_def_cfa_offset 72
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	xor	ecx, ecx
	xor	r9d, r9d
	push	0
	.cfi_def_cfa_offset 80
	mov	edx, 1
	mov	r8, rbp
	mov	rsi, r13
	call	ARRAYCREATE_
	pop	rdx
	.cfi_def_cfa_offset 72
	pop	rcx
	.cfi_def_cfa_offset 64
	test	al, al
	je	.L1831
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	rsi, r13
	call	ARRAYFIND_
	test	rax, rax
	je	.L1831
	xor	edx, edx
	.p2align 4,,10
	.p2align 3
.L1835:
	mov	rcx, QWORD PTR 72[rbx]
	movsd	xmm0, QWORD PTR [rcx+rdx*8]
	mov	rcx, QWORD PTR 72[rax]
	movsd	QWORD PTR [rcx+rdx*8], xmm0
	mov	rcx, rdx
	add	rdx, 1
	cmp	rbp, rcx
	jne	.L1835
.L1837:
	movsd	xmm0, QWORD PTR .LC19[rip]
.L1856:
	add	rsp, 24
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	pop	rbx
	.cfi_def_cfa_offset 32
	pop	rbp
	.cfi_def_cfa_offset 24
	pop	r12
	.cfi_def_cfa_offset 16
	pop	r13
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1829:
	.cfi_restore_state
	lea	rcx, 1[rbp]
	sub	rcx, rax
	mov	rax, QWORD PTR 64[rbx]
	mov	rbp, rcx
	lea	r12, 1[rax]
	xor	eax, eax
	sub	r12, QWORD PTR 56[rbx]
	test	rcx, rcx
	setle	al
	xor	edx, edx
	neg	eax
	test	r12, r12
	setle	dl
	neg	edx
	or	eax, edx
	jne	.L1831
	sub	rsp, 8
	.cfi_def_cfa_offset 72
	lea	rax, -1[r12]
	lea	r8, -1[rcx]
	mov	rsi, r13
	push	rax
	.cfi_def_cfa_offset 80
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	xor	r9d, r9d
	xor	ecx, ecx
	mov	edx, 2
	call	ARRAYCREATE_
	pop	rsi
	.cfi_def_cfa_offset 72
	pop	rdi
	.cfi_def_cfa_offset 64
	test	al, al
	je	.L1831
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	rsi, r13
	call	ARRAYFIND_
	test	rax, rax
	je	.L1831
	mov	rcx, rbp
	imul	rcx, r12
	sub	rcx, 1
	js	.L1837
	xor	edx, edx
	.p2align 4,,10
	.p2align 3
.L1838:
	mov	rsi, QWORD PTR 72[rbx]
	movsd	xmm0, QWORD PTR [rsi+rdx*8]
	mov	rsi, QWORD PTR 72[rax]
	movsd	QWORD PTR [rsi+rdx*8], xmm0
	add	rdx, 1
	cmp	rdx, rcx
	jle	.L1838
	movsd	xmm0, QWORD PTR .LC19[rip]
	jmp	.L1856
	.cfi_endproc
.LFE114:
	.size	MXCOPY_, .-MXCOPY_
	.section	.rodata.str1.8
	.align 8
.LC154:
	.string	"Type mismatch: MXDIAG requires numeric array/matrix"
	.align 8
.LC155:
	.string	"Type mismatch in MXDIAG destination"
	.text
	.p2align 4
	.globl	MXDIAG_
	.type	MXDIAG_, @function
MXDIAG_:
.LFB115:
	.cfi_startproc
	endbr64
	push	r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	push	r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	mov	r12, rsi
	mov	rsi, rdi
	push	rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	push	rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	sub	rsp, 24
	.cfi_def_cfa_offset 64
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	QWORD PTR 8[rsp], 0
	call	ARRAYFIND_
	test	rax, rax
	je	.L1858
	mov	rbx, rax
	movzx	eax, BYTE PTR 24[rax]
	neg	al
	sbb	eax, eax
	test	eax, eax
	je	.L1890
.L1858:
	mov	esi, 51
	lea	rdi, .LC154[rip]
.L1889:
.L1866:
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	add	rsp, 24
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	pxor	xmm0, xmm0
	pop	rbx
	.cfi_def_cfa_offset 32
	pop	rbp
	.cfi_def_cfa_offset 24
	pop	r12
	.cfi_def_cfa_offset 16
	pop	r13
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1890:
	.cfi_restore_state
	cmp	QWORD PTR 32[rbx], 1
	mov	rbp, QWORD PTR 48[rbx]
	mov	rax, QWORD PTR 40[rbx]
	je	.L1891
	mov	rcx, QWORD PTR 64[rbx]
	add	rbp, 1
	sub	rbp, rax
	lea	r13, 1[rcx]
	sub	r13, QWORD PTR 56[rbx]
	cmp	rbp, r13
	cmovg	rbp, r13
	test	rbp, rbp
	jle	.L1867
	sub	rsp, 8
	.cfi_def_cfa_offset 72
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	xor	ecx, ecx
	xor	r9d, r9d
	push	0
	.cfi_def_cfa_offset 80
	mov	edx, 1
	lea	r8, -1[rbp]
	mov	rsi, r12
	call	ARRAYCREATE_
	pop	rdx
	.cfi_def_cfa_offset 72
	pop	rcx
	.cfi_def_cfa_offset 64
	test	al, al
	je	.L1867
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	rsi, r12
	call	ARRAYFIND_
	test	rax, rax
	je	.L1867
	lea	rdi, 8[0+r13*8]
	xor	ecx, ecx
	xor	edx, edx
	.p2align 4,,10
	.p2align 3
.L1868:
	mov	rsi, QWORD PTR 72[rbx]
	movsd	xmm0, QWORD PTR [rsi+rcx]
	mov	rsi, QWORD PTR 72[rax]
	add	rcx, rdi
	movsd	QWORD PTR [rsi+rdx*8], xmm0
	add	rdx, 1
	cmp	rdx, rbp
	jne	.L1868
	movsd	xmm0, QWORD PTR .LC19[rip]
.L1892:
	add	rsp, 24
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	pop	rbx
	.cfi_def_cfa_offset 32
	pop	rbp
	.cfi_def_cfa_offset 24
	pop	r12
	.cfi_def_cfa_offset 16
	pop	r13
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1891:
	.cfi_restore_state
	sub	rbp, rax
	lea	rax, 1[rbp]
	test	rax, rax
	jle	.L1867
	sub	rsp, 8
	.cfi_def_cfa_offset 72
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	rsi, r12
	xor	ecx, ecx
	push	rbp
	.cfi_def_cfa_offset 80
	xor	r9d, r9d
	mov	r8, rbp
	mov	edx, 2
	call	ARRAYCREATE_
	pop	rsi
	.cfi_def_cfa_offset 72
	pop	rdi
	.cfi_def_cfa_offset 64
	test	al, al
	je	.L1867
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	rsi, r12
	call	ARRAYFIND_
	test	rax, rax
	je	.L1867
	lea	rdi, 16[0+rbp*8]
	xor	ecx, ecx
	xor	edx, edx
	.p2align 4,,10
	.p2align 3
.L1865:
	mov	rsi, QWORD PTR 72[rbx]
	movsd	xmm0, QWORD PTR [rsi+rdx*8]
	mov	rsi, QWORD PTR 72[rax]
	add	rdx, 1
	movsd	QWORD PTR [rsi+rcx], xmm0
	add	rcx, rdi
	cmp	rbp, rdx
	jge	.L1865
	movsd	xmm0, QWORD PTR .LC19[rip]
	jmp	.L1892
	.p2align 4,,10
	.p2align 3
.L1867:
	mov	esi, 35
	lea	rdi, .LC155[rip]
	jmp	.L1889
	.cfi_endproc
.LFE115:
	.size	MXDIAG_, .-MXDIAG_
	.section	.rodata.str1.1
.LC156:
	.string	"Invalid numeric vector/matrix"
	.text
	.p2align 4
	.globl	MXROWS_
	.type	MXROWS_, @function
MXROWS_:
.LFB116:
	.cfi_startproc
	endbr64
	sub	rsp, 24
	.cfi_def_cfa_offset 32
	mov	rsi, rdi
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	QWORD PTR 8[rsp], 0
	call	ARRAYFIND_
	test	rax, rax
	je	.L1894
	mov	rcx, QWORD PTR 48[rax]
	pxor	xmm0, xmm0
	lea	rdx, 1[rcx]
	sub	rdx, QWORD PTR 40[rax]
	add	rsp, 24
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	cvtsi2sd	xmm0, rdx
	ret
	.p2align 4,,10
	.p2align 3
.L1894:
	.cfi_restore_state
.L1895:
	mov	esi, 29
	lea	rdi, .LC156[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	pxor	xmm0, xmm0
	add	rsp, 24
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE116:
	.size	MXROWS_, .-MXROWS_
	.p2align 4
	.globl	MXCOLS_
	.type	MXCOLS_, @function
MXCOLS_:
.LFB117:
	.cfi_startproc
	endbr64
	sub	rsp, 24
	.cfi_def_cfa_offset 32
	mov	rsi, rdi
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	QWORD PTR 8[rsp], 0
	call	ARRAYFIND_
	test	rax, rax
	je	.L1898
	cmp	QWORD PTR 32[rax], 1
	movsd	xmm0, QWORD PTR .LC19[rip]
	je	.L1897
	mov	rcx, QWORD PTR 64[rax]
	pxor	xmm0, xmm0
	lea	rdx, 1[rcx]
	sub	rdx, QWORD PTR 56[rax]
	cvtsi2sd	xmm0, rdx
.L1900:
.L1897:
	add	rsp, 24
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1898:
	.cfi_restore_state
	mov	esi, 29
	lea	rdi, .LC156[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	pxor	xmm0, xmm0
	add	rsp, 24
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE117:
	.size	MXCOLS_, .-MXCOLS_
	.section	.rodata.str1.1
.LC157:
	.string	"Invalid numeric matrix"
	.text
	.p2align 4
	.globl	MXTRACE_
	.type	MXTRACE_, @function
MXTRACE_:
.LFB118:
	.cfi_startproc
	endbr64
	sub	rsp, 24
	.cfi_def_cfa_offset 32
	mov	rsi, rdi
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	QWORD PTR 8[rsp], 0
	call	ARRAYFIND_
	test	rax, rax
	je	.L1903
	movzx	edi, BYTE PTR 24[rax]
	neg	dil
	sbb	edx, edx
	test	edx, edx
	je	.L1914
.L1903:
	mov	esi, 22
	lea	rdi, .LC157[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
.L1913:
	pxor	xmm0, xmm0
	add	rsp, 24
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L1905:
.L1906:
	.p2align 4,,10
	.p2align 3
.L1914:
	.cfi_restore_state
	cmp	QWORD PTR 32[rax], 2
	jne	.L1903
	mov	rdi, QWORD PTR 64[rax]
	mov	rcx, QWORD PTR 48[rax]
	lea	rdx, 1[rdi]
	add	rcx, 1
	sub	rdx, QWORD PTR 56[rax]
	sub	rcx, QWORD PTR 40[rax]
	cmp	rcx, rdx
	cmovg	rcx, rdx
	sub	rcx, 1
	js	.L1913
	lea	rsi, 8[0+rdx*8]
	pxor	xmm0, xmm0
	mov	rdx, QWORD PTR 72[rax]
	xor	eax, eax
	.p2align 4,,10
	.p2align 3
.L1907:
	add	rax, 1
	addsd	xmm0, QWORD PTR [rdx]
	add	rdx, rsi
	cmp	rcx, rax
	jge	.L1907
	add	rsp, 24
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE118:
	.size	MXTRACE_, .-MXTRACE_
	.p2align 4
	.globl	MXNORM_
	.type	MXNORM_, @function
MXNORM_:
.LFB119:
	.cfi_startproc
	endbr64
	sub	rsp, 24
	.cfi_def_cfa_offset 32
	mov	rsi, rdi
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	QWORD PTR 8[rsp], 0
	call	ARRAYFIND_
	test	rax, rax
	je	.L1916
	movzx	ecx, BYTE PTR 24[rax]
	neg	cl
	sbb	edx, edx
	test	edx, edx
	je	.L1935
.L1916:
	mov	esi, 29
	lea	rdi, .LC156[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
.L1934:
	pxor	xmm0, xmm0
	add	rsp, 24
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1935:
	.cfi_restore_state
	mov	rdi, QWORD PTR 48[rax]
	lea	rdx, 1[rdi]
	sub	rdx, QWORD PTR 40[rax]
	cmp	QWORD PTR 32[rax], 1
	je	.L1918
	mov	rdi, QWORD PTR 64[rax]
	lea	rcx, 1[rdi]
	sub	rcx, QWORD PTR 56[rax]
	imul	rdx, rcx
.L1917:
.L1918:
	mov	rdi, rdx
	sub	rdi, 1
	js	.L1934
	mov	rsi, QWORD PTR 72[rax]
	cmp	rdx, 1
	je	.L1925
	mov	rcx, rdx
	mov	rax, rsi
	pxor	xmm0, xmm0
	shr	rcx
	sal	rcx, 4
	add	rcx, rsi
	.p2align 4,,10
	.p2align 3
.L1923:
	movupd	xmm1, XMMWORD PTR [rax]
	add	rax, 16
	mulpd	xmm1, xmm1
	addsd	xmm0, xmm1
	unpckhpd	xmm1, xmm1
	addsd	xmm0, xmm1
	cmp	rcx, rax
	jne	.L1923
	test	dl, 1
	je	.L1924
	and	rdx, -2
.L1922:
	movsd	xmm1, QWORD PTR [rsi+rdx*8]
	mulsd	xmm1, xmm1
	addsd	xmm0, xmm1
.L1924:
.L1920:
.L1921:
	sqrtsd	xmm0, xmm0
	add	rsp, 24
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L1925:
	.cfi_restore_state
	xor	edx, edx
	pxor	xmm0, xmm0
	jmp	.L1922
	.cfi_endproc
.LFE119:
	.size	MXNORM_, .-MXNORM_
	.p2align 4
	.globl	MXSUM_
	.type	MXSUM_, @function
MXSUM_:
.LFB120:
	.cfi_startproc
	endbr64
	sub	rsp, 24
	.cfi_def_cfa_offset 32
	mov	rsi, rdi
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	QWORD PTR 8[rsp], 0
	call	ARRAYFIND_
	test	rax, rax
	je	.L1937
	movzx	ecx, BYTE PTR 24[rax]
	neg	cl
	sbb	edx, edx
	test	edx, edx
	je	.L1957
.L1937:
	mov	esi, 29
	lea	rdi, .LC156[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
.L1956:
	pxor	xmm0, xmm0
.L1941:
.L1942:
.L1936:
	add	rsp, 24
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1957:
	.cfi_restore_state
	mov	rdi, QWORD PTR 48[rax]
	lea	rdx, 1[rdi]
	sub	rdx, QWORD PTR 40[rax]
	cmp	QWORD PTR 32[rax], 1
	je	.L1939
	mov	rdi, QWORD PTR 64[rax]
	lea	rcx, 1[rdi]
	sub	rcx, QWORD PTR 56[rax]
	imul	rdx, rcx
.L1938:
.L1939:
	mov	rdi, rdx
	sub	rdi, 1
	js	.L1956
	mov	rsi, QWORD PTR 72[rax]
	cmp	rdx, 1
	je	.L1947
	mov	rcx, rdx
	mov	rax, rsi
	pxor	xmm0, xmm0
	shr	rcx
	sal	rcx, 4
	add	rcx, rsi
	.p2align 4,,10
	.p2align 3
.L1944:
	addsd	xmm0, QWORD PTR [rax]
	add	rax, 16
	addsd	xmm0, QWORD PTR -8[rax]
	cmp	rcx, rax
	jne	.L1944
	test	dl, 1
	je	.L1936
	and	rdx, -2
.L1943:
	addsd	xmm0, QWORD PTR [rsi+rdx*8]
	add	rsp, 24
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L1947:
	.cfi_restore_state
	xor	edx, edx
	pxor	xmm0, xmm0
	jmp	.L1943
	.cfi_endproc
.LFE120:
	.size	MXSUM_, .-MXSUM_
	.p2align 4
	.globl	MXMEAN_
	.type	MXMEAN_, @function
MXMEAN_:
.LFB121:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rsi, rdi
	push	rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	mov	rbx, rdi
	sub	rsp, 24
	.cfi_def_cfa_offset 48
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	QWORD PTR 8[rsp], 0
	call	ARRAYFIND_
	test	rax, rax
	je	.L1959
	movzx	ecx, BYTE PTR 24[rax]
	neg	cl
	sbb	edx, edx
	test	edx, edx
	je	.L1969
.L1959:
	mov	esi, 29
	lea	rdi, .LC156[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
.L1964:
	add	rsp, 24
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	pxor	xmm0, xmm0
	pop	rbx
	.cfi_def_cfa_offset 16
	pop	rbp
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1969:
	.cfi_restore_state
	mov	rcx, QWORD PTR 48[rax]
	lea	rbp, 1[rcx]
	sub	rbp, QWORD PTR 40[rax]
	cmp	QWORD PTR 32[rax], 1
	je	.L1961
	mov	rcx, QWORD PTR 64[rax]
	lea	rdx, 1[rcx]
	sub	rdx, QWORD PTR 56[rax]
	imul	rbp, rdx
.L1960:
.L1961:
	test	rbp, rbp
	je	.L1964
.L1963:
	mov	rdi, rbx
	call	MXSUM_
	pxor	xmm1, xmm1
	add	rsp, 24
	.cfi_def_cfa_offset 24
	cvtsi2sd	xmm1, rbp
	pop	rbx
	.cfi_def_cfa_offset 16
	pop	rbp
	.cfi_def_cfa_offset 8
	divsd	xmm0, xmm1
	ret
	.cfi_endproc
.LFE121:
	.size	MXMEAN_, .-MXMEAN_
	.p2align 4
	.globl	MXMIN_
	.type	MXMIN_, @function
MXMIN_:
.LFB122:
	.cfi_startproc
	endbr64
	sub	rsp, 24
	.cfi_def_cfa_offset 32
	mov	rsi, rdi
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	QWORD PTR 8[rsp], 0
	call	ARRAYFIND_
	test	rax, rax
	je	.L1971
	movzx	ecx, BYTE PTR 24[rax]
	neg	cl
	sbb	edx, edx
	test	edx, edx
	je	.L1984
.L1971:
	mov	esi, 29
	lea	rdi, .LC156[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	pxor	xmm0, xmm0
.L1974:
.L1976:
.L1970:
	add	rsp, 24
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1984:
	.cfi_restore_state
	mov	rcx, QWORD PTR 48[rax]
	lea	rdx, 1[rcx]
	sub	rdx, QWORD PTR 40[rax]
	cmp	QWORD PTR 32[rax], 1
	je	.L1973
	mov	rsi, QWORD PTR 64[rax]
	lea	rcx, 1[rsi]
	sub	rcx, QWORD PTR 56[rax]
	imul	rdx, rcx
.L1972:
.L1973:
	mov	rcx, QWORD PTR 72[rax]
	lea	rax, -1[rdx]
	movsd	xmm0, QWORD PTR [rcx]
	test	rax, rax
	jle	.L1970
	lea	rax, 8[rcx]
	lea	rdx, [rcx+rdx*8]
	.p2align 4,,10
	.p2align 3
.L1975:
	movsd	xmm1, QWORD PTR [rax]
	add	rax, 8
	minsd	xmm1, xmm0
	movapd	xmm0, xmm1
	cmp	rdx, rax
	jne	.L1975
	add	rsp, 24
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE122:
	.size	MXMIN_, .-MXMIN_
	.p2align 4
	.globl	MXMAX_
	.type	MXMAX_, @function
MXMAX_:
.LFB123:
	.cfi_startproc
	endbr64
	sub	rsp, 24
	.cfi_def_cfa_offset 32
	mov	rsi, rdi
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	QWORD PTR 8[rsp], 0
	call	ARRAYFIND_
	test	rax, rax
	je	.L1986
	movzx	ecx, BYTE PTR 24[rax]
	neg	cl
	sbb	edx, edx
	test	edx, edx
	je	.L1999
.L1986:
	mov	esi, 29
	lea	rdi, .LC156[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	pxor	xmm0, xmm0
.L1989:
.L1991:
.L1985:
	add	rsp, 24
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L1999:
	.cfi_restore_state
	mov	rcx, QWORD PTR 48[rax]
	lea	rdx, 1[rcx]
	sub	rdx, QWORD PTR 40[rax]
	cmp	QWORD PTR 32[rax], 1
	je	.L1988
	mov	rsi, QWORD PTR 64[rax]
	lea	rcx, 1[rsi]
	sub	rcx, QWORD PTR 56[rax]
	imul	rdx, rcx
.L1987:
.L1988:
	mov	rcx, QWORD PTR 72[rax]
	lea	rax, -1[rdx]
	movsd	xmm0, QWORD PTR [rcx]
	test	rax, rax
	jle	.L1985
	lea	rax, 8[rcx]
	lea	rdx, [rcx+rdx*8]
	.p2align 4,,10
	.p2align 3
.L1990:
	movsd	xmm1, QWORD PTR [rax]
	add	rax, 8
	maxsd	xmm1, xmm0
	movapd	xmm0, xmm1
	cmp	rdx, rax
	jne	.L1990
	add	rsp, 24
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE123:
	.size	MXMAX_, .-MXMAX_
	.p2align 4
	.globl	MXEQUAL_
	.type	MXEQUAL_, @function
MXEQUAL_:
.LFB124:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsi
	mov	rsi, rdi
	push	rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	sub	rsp, 24
	.cfi_def_cfa_offset 48
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	movsd	QWORD PTR 8[rsp], xmm0
	call	ARRAYFIND_
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	rsi, rbp
	mov	rbx, rax
	call	ARRAYFIND_
	pxor	xmm0, xmm0
	test	rbx, rbx
	je	.L2000
	test	rax, rax
	je	.L2000
	movzx	ecx, BYTE PTR 24[rax]
	movsx	edx, BYTE PTR 24[rbx]
	neg	cl
	sbb	ecx, ecx
	neg	edx
	or	ecx, edx
	jne	.L2000
	mov	rdx, QWORD PTR 32[rbx]
	cmp	rdx, QWORD PTR 32[rax]
	je	.L2022
.L2000:
	add	rsp, 24
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	pop	rbx
	.cfi_def_cfa_offset 16
	pop	rbp
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L2022:
	.cfi_restore_state
	mov	rsi, QWORD PTR 48[rbx]
	mov	rdi, QWORD PTR 48[rax]
	add	rsi, 1
	add	rdi, 1
	sub	rsi, QWORD PTR 40[rbx]
	sub	rdi, QWORD PTR 40[rax]
	cmp	rdx, 1
	je	.L2003
	mov	rcx, QWORD PTR 64[rbx]
	lea	rdx, 1[rcx]
	mov	rcx, QWORD PTR 64[rax]
	sub	rdx, QWORD PTR 56[rbx]
	add	rcx, 1
	sub	rcx, QWORD PTR 56[rax]
	cmp	rcx, rdx
	setne	cl
	movzx	ecx, cl
	neg	ecx
.L2002:
.L2003:
	cmp	rdi, rsi
	pxor	xmm0, xmm0
	setne	dil
	movzx	edi, dil
	neg	edi
	or	edi, ecx
	jne	.L2000
	imul	rdx, rsi
	sub	rdx, 1
	js	.L2014
	mov	rcx, QWORD PTR 72[rax]
	mov	rsi, QWORD PTR 72[rbx]
	xor	eax, eax
	movq	xmm1, QWORD PTR .LC18[rip]
	jmp	.L2004
	.p2align 4,,10
	.p2align 3
.L2020:
	add	rax, 1
	cmp	rdx, rax
	jl	.L2014
.L2004:
	movsd	xmm0, QWORD PTR [rsi+rax*8]
	subsd	xmm0, QWORD PTR [rcx+rax*8]
	andpd	xmm0, xmm1
	comisd	xmm0, QWORD PTR 8[rsp]
	jbe	.L2020
	pxor	xmm0, xmm0
	jmp	.L2000
	.p2align 4,,10
	.p2align 3
.L2014:
.L2001:
.L2007:
	movsd	xmm0, QWORD PTR .LC19[rip]
	jmp	.L2000
	.cfi_endproc
.LFE124:
	.size	MXEQUAL_, .-MXEQUAL_
	.section	.rodata.str1.8
	.align 8
.LC158:
	.string	"Row index out of range in MXROW"
	.text
	.p2align 4
	.globl	MXROW_
	.type	MXROW_, @function
MXROW_:
.LFB125:
	.cfi_startproc
	endbr64
	push	r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	mov	r13, rdx
	push	r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	push	rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	push	rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	mov	rbx, rsi
	mov	rsi, rdi
	sub	rsp, 24
	.cfi_def_cfa_offset 64
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	QWORD PTR 8[rsp], 0
	call	ARRAYFIND_
	test	rax, rax
	je	.L2024
	mov	rbp, rax
	movzx	eax, BYTE PTR 24[rax]
	neg	al
	sbb	eax, eax
	test	eax, eax
	je	.L2044
.L2024:
	mov	esi, 22
	lea	rdi, .LC157[rip]
.L2043:
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
.L2029:
	add	rsp, 24
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	pxor	xmm0, xmm0
	pop	rbx
	.cfi_def_cfa_offset 32
	pop	rbp
	.cfi_def_cfa_offset 24
	pop	r12
	.cfi_def_cfa_offset 16
	pop	r13
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L2044:
	.cfi_restore_state
	cmp	QWORD PTR 32[rbp], 2
	jne	.L2024
	mov	rax, QWORD PTR 48[rbp]
	mov	rdx, QWORD PTR 40[rbp]
	mov	r12, QWORD PTR 64[rbp]
	mov	rcx, QWORD PTR 56[rbp]
	add	rax, 1
	sub	rbx, rdx
	sub	rax, rdx
	mov	rdi, rbx
	cmp	rbx, rax
	setge	al
	sar	rdi, 63
	movzx	eax, al
	neg	eax
	or	eax, edi
	jne	.L2045
	add	r12, 1
	sub	r12, rcx
	test	r12, r12
	jle	.L2029
	sub	rsp, 8
	.cfi_def_cfa_offset 72
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	xor	ecx, ecx
	xor	r9d, r9d
	push	0
	.cfi_def_cfa_offset 80
	mov	edx, 1
	lea	r8, -1[r12]
	mov	rsi, r13
	call	ARRAYCREATE_
	pop	rdx
	.cfi_def_cfa_offset 72
	pop	rcx
	.cfi_def_cfa_offset 64
	test	al, al
	je	.L2029
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	rsi, r13
	call	ARRAYFIND_
	test	rax, rax
	je	.L2029
	imul	rbx, r12
	xor	ecx, ecx
	lea	rdx, 0[0+rbx*8]
	.p2align 4,,10
	.p2align 3
.L2032:
	mov	rsi, QWORD PTR 72[rbp]
	movsd	xmm0, QWORD PTR [rsi+rdx]
	mov	rsi, QWORD PTR 72[rax]
	add	rdx, 8
	movsd	QWORD PTR [rsi+rcx*8], xmm0
	add	rcx, 1
	cmp	rcx, r12
	jne	.L2032
.L2027:
.L2033:
	movsd	xmm0, QWORD PTR .LC19[rip]
	add	rsp, 24
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	pop	rbx
	.cfi_def_cfa_offset 32
	pop	rbp
	.cfi_def_cfa_offset 24
	pop	r12
	.cfi_def_cfa_offset 16
	pop	r13
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L2045:
	.cfi_restore_state
	mov	esi, 31
	lea	rdi, .LC158[rip]
	jmp	.L2043
	.cfi_endproc
.LFE125:
	.size	MXROW_, .-MXROW_
	.section	.rodata.str1.8
	.align 8
.LC159:
	.string	"Column index out of range in MXCOL"
	.text
	.p2align 4
	.globl	MXCOL_
	.type	MXCOL_, @function
MXCOL_:
.LFB126:
	.cfi_startproc
	endbr64
	push	r14
	.cfi_def_cfa_offset 16
	.cfi_offset 14, -16
	push	r13
	.cfi_def_cfa_offset 24
	.cfi_offset 13, -24
	mov	r13, rdx
	push	r12
	.cfi_def_cfa_offset 32
	.cfi_offset 12, -32
	push	rbp
	.cfi_def_cfa_offset 40
	.cfi_offset 6, -40
	push	rbx
	.cfi_def_cfa_offset 48
	.cfi_offset 3, -48
	mov	rbx, rsi
	mov	rsi, rdi
	sub	rsp, 16
	.cfi_def_cfa_offset 64
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	QWORD PTR 8[rsp], 0
	call	ARRAYFIND_
	test	rax, rax
	je	.L2047
	mov	rbp, rax
	movzx	eax, BYTE PTR 24[rax]
	neg	al
	sbb	eax, eax
	test	eax, eax
	je	.L2068
.L2047:
	mov	esi, 22
	lea	rdi, .LC157[rip]
.L2067:
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
.L2052:
	add	rsp, 16
	.cfi_remember_state
	.cfi_def_cfa_offset 48
	pxor	xmm0, xmm0
	pop	rbx
	.cfi_def_cfa_offset 40
	pop	rbp
	.cfi_def_cfa_offset 32
	pop	r12
	.cfi_def_cfa_offset 24
	pop	r13
	.cfi_def_cfa_offset 16
	pop	r14
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L2068:
	.cfi_restore_state
	cmp	QWORD PTR 32[rbp], 2
	jne	.L2047
	mov	rax, QWORD PTR 56[rbp]
	mov	rdx, QWORD PTR 64[rbp]
	mov	r12, QWORD PTR 48[rbp]
	mov	rcx, QWORD PTR 40[rbp]
	lea	rdi, 1[rdx]
	sub	rbx, rax
	sub	rdi, rax
	mov	rax, rbx
	sar	rax, 63
	mov	r14, rdi
	mov	rdx, rax
	xor	eax, eax
	cmp	rbx, rdi
	setge	al
	neg	eax
	or	edx, eax
	jne	.L2069
	add	r12, 1
	sub	r12, rcx
	test	r12, r12
	jle	.L2052
	sub	rsp, 8
	.cfi_def_cfa_offset 72
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	xor	ecx, ecx
	xor	r9d, r9d
	push	0
	.cfi_def_cfa_offset 80
	mov	edx, 1
	lea	r8, -1[r12]
	mov	rsi, r13
	call	ARRAYCREATE_
	pop	rdx
	.cfi_def_cfa_offset 72
	pop	rcx
	.cfi_def_cfa_offset 64
	test	al, al
	je	.L2052
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	rsi, r13
	call	ARRAYFIND_
	lea	rdi, 0[0+r14*8]
	lea	rdx, 0[0+rbx*8]
	xor	ecx, ecx
	test	rax, rax
	je	.L2052
	.p2align 4,,10
	.p2align 3
.L2055:
	mov	rsi, QWORD PTR 72[rbp]
	movsd	xmm0, QWORD PTR [rsi+rdx]
	mov	rsi, QWORD PTR 72[rax]
	add	rdx, rdi
	movsd	QWORD PTR [rsi+rcx*8], xmm0
	add	rcx, 1
	cmp	rcx, r12
	jne	.L2055
.L2050:
.L2056:
	movsd	xmm0, QWORD PTR .LC19[rip]
	add	rsp, 16
	.cfi_remember_state
	.cfi_def_cfa_offset 48
	pop	rbx
	.cfi_def_cfa_offset 40
	pop	rbp
	.cfi_def_cfa_offset 32
	pop	r12
	.cfi_def_cfa_offset 24
	pop	r13
	.cfi_def_cfa_offset 16
	pop	r14
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L2069:
	.cfi_restore_state
	mov	esi, 34
	lea	rdi, .LC159[rip]
	jmp	.L2067
	.cfi_endproc
.LFE126:
	.size	MXCOL_, .-MXCOL_
	.section	.rodata.str1.8
	.align 8
.LC160:
	.string	"Invalid 2D numeric matrix in MXADD/MXSUB"
	.align 8
.LC161:
	.string	"Dimension mismatch in MXADD/MXSUB"
	.text
	.p2align 4
	.globl	MXADDSUB_
	.type	MXADDSUB_, @function
MXADDSUB_:
.LFB127:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	mov	r15, rdx
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	mov	r14, rdi
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	mov	r13, rcx
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	mov	r12, rsi
	mov	rsi, rdi
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 40
	.cfi_def_cfa_offset 96
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	QWORD PTR 24[rsp], 0
	call	ARRAYFIND_
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	rsi, r12
	mov	rbx, rax
	call	ARRAYFIND_
	mov	rcx, rax
	xor	eax, eax
	test	rbx, rbx
	je	.L2071
	movzx	edi, BYTE PTR 24[rbx]
	neg	dil
	sbb	edx, edx
	test	edx, edx
	je	.L2107
.L2071:
	test	rcx, rcx
	je	.L2072
	movzx	edi, BYTE PTR 24[rcx]
	neg	dil
	sbb	edx, edx
	test	edx, edx
	je	.L2108
.L2072:
	mov	esi, 40
	lea	rdi, .LC160[rip]
.L2106:
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
.L2077:
.L2082:
	add	rsp, 40
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	pxor	xmm0, xmm0
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L2108:
	.cfi_restore_state
	cmp	QWORD PTR 32[rcx], 2
	jne	.L2072
	test	al, al
	je	.L2072
	mov	rax, QWORD PTR 48[rbx]
	mov	r10, QWORD PTR 32[rbx]
	lea	rbp, 1[rax]
	sub	rbp, QWORD PTR 40[rbx]
	cmp	r10, 1
	je	.L2074
	mov	rax, QWORD PTR 64[rbx]
	lea	r10, 1[rax]
	sub	r10, QWORD PTR 56[rbx]
.L2073:
.L2074:
	mov	rax, QWORD PTR 48[rcx]
	xor	edx, edx
	add	rax, 1
	sub	rax, QWORD PTR 40[rcx]
	cmp	rax, rbp
	mov	rax, QWORD PTR 64[rcx]
	setne	dl
	add	rax, 1
	sub	rax, QWORD PTR 56[rcx]
	neg	edx
	cmp	rax, r10
	setne	al
	movzx	eax, al
	neg	eax
	or	edx, eax
	jne	.L2109
	xor	eax, eax
	test	rbp, rbp
	setle	al
	xor	edx, edx
	neg	eax
	test	r10, r10
	setle	dl
	neg	edx
	or	eax, edx
	jne	.L2077
	sub	rsp, 8
	.cfi_def_cfa_offset 104
	lea	rax, -1[r10]
	xor	ecx, ecx
	mov	edx, 2
	mov	QWORD PTR 16[rsp], r10
	xor	r9d, r9d
	lea	r8, -1[rbp]
	mov	rsi, r15
	push	rax
	.cfi_def_cfa_offset 112
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	call	ARRAYCREATE_
	pop	rdx
	.cfi_def_cfa_offset 104
	pop	rcx
	.cfi_def_cfa_offset 96
	test	al, al
	je	.L2077
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	rsi, r15
	call	ARRAYFIND_
	mov	r10, QWORD PTR 8[rsp]
	test	rax, rax
	mov	rbx, rax
	je	.L2077
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	rsi, r14
	mov	QWORD PTR 8[rsp], r10
	call	ARRAYFIND_
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	rsi, r12
	mov	r14, rax
	call	ARRAYFIND_
	mov	r10, QWORD PTR 8[rsp]
	imul	rbp, r10
	sub	rbp, 1
	js	.L2084
	pxor	xmm1, xmm1
	xor	edx, edx
	cvtsi2sd	xmm1, r13
	.p2align 4,,10
	.p2align 3
.L2083:
	mov	rsi, QWORD PTR 72[rax]
	mov	rcx, QWORD PTR 72[rbx]
	movsd	xmm0, QWORD PTR [rsi+rdx*8]
	mov	rsi, QWORD PTR 72[r14]
	mulsd	xmm0, xmm1
	addsd	xmm0, QWORD PTR [rsi+rdx*8]
	movsd	QWORD PTR [rcx+rdx*8], xmm0
	add	rdx, 1
	cmp	rbp, rdx
	jge	.L2083
.L2084:
	movsd	xmm0, QWORD PTR .LC19[rip]
	add	rsp, 40
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L2107:
	.cfi_restore_state
	cmp	QWORD PTR 32[rbx], 2
	sete	al
	jmp	.L2071
	.p2align 4,,10
	.p2align 3
.L2109:
	mov	esi, 33
	lea	rdi, .LC161[rip]
	jmp	.L2106
	.cfi_endproc
.LFE127:
	.size	MXADDSUB_, .-MXADDSUB_
	.p2align 4
	.globl	MXSCALE_
	.type	MXSCALE_, @function
MXSCALE_:
.LFB128:
	.cfi_startproc
	endbr64
	push	r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	push	r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	mov	r12, rsi
	mov	rsi, rdi
	push	rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	push	rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	sub	rsp, 40
	.cfi_def_cfa_offset 80
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	QWORD PTR 24[rsp], 0
	movsd	QWORD PTR 8[rsp], xmm0
	call	ARRAYFIND_
	test	rax, rax
	je	.L2111
	mov	rbx, rax
	movzx	eax, BYTE PTR 24[rax]
	neg	al
	sbb	eax, eax
	test	eax, eax
	je	.L2137
.L2111:
	mov	esi, 29
	lea	rdi, .LC156[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
.L2114:
.L2119:
	add	rsp, 40
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	pxor	xmm0, xmm0
	pop	rbx
	.cfi_def_cfa_offset 32
	pop	rbp
	.cfi_def_cfa_offset 24
	pop	r12
	.cfi_def_cfa_offset 16
	pop	r13
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L2137:
	.cfi_restore_state
	mov	rax, QWORD PTR 48[rbx]
	movsd	xmm0, QWORD PTR 8[rsp]
	lea	rbp, 1[rax]
	sub	rbp, QWORD PTR 40[rbx]
	cmp	QWORD PTR 32[rbx], 1
	je	.L2112
	mov	rax, QWORD PTR 64[rbx]
	lea	r13, 1[rax]
	xor	eax, eax
	sub	r13, QWORD PTR 56[rbx]
	test	rbp, rbp
	setle	al
	xor	edx, edx
	neg	eax
	test	r13, r13
	setle	dl
	neg	edx
	or	eax, edx
	jne	.L2114
	movsd	QWORD PTR 8[rsp], xmm0
	lea	rax, -1[r13]
	sub	rsp, 8
	.cfi_def_cfa_offset 88
	xor	ecx, ecx
	push	rax
	.cfi_def_cfa_offset 96
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	rsi, r12
	xor	r9d, r9d
	lea	r8, -1[rbp]
	mov	edx, 2
	call	ARRAYCREATE_
	pop	rsi
	.cfi_def_cfa_offset 88
	pop	rdi
	.cfi_def_cfa_offset 80
	test	al, al
	je	.L2114
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	rsi, r12
	call	ARRAYFIND_
	movsd	xmm0, QWORD PTR 8[rsp]
	test	rax, rax
	je	.L2114
	imul	rbp, r13
	sub	rbp, 1
	js	.L2120
	xor	edx, edx
	.p2align 4,,10
	.p2align 3
.L2121:
	mov	rsi, QWORD PTR 72[rbx]
	mov	rcx, QWORD PTR 72[rax]
	movsd	xmm1, QWORD PTR [rsi+rdx*8]
	mulsd	xmm1, xmm0
	movsd	QWORD PTR [rcx+rdx*8], xmm1
	add	rdx, 1
	cmp	rdx, rbp
	jle	.L2121
.L2120:
	movsd	xmm0, QWORD PTR .LC19[rip]
.L2138:
	add	rsp, 40
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	pop	rbx
	.cfi_def_cfa_offset 32
	pop	rbp
	.cfi_def_cfa_offset 24
	pop	r12
	.cfi_def_cfa_offset 16
	pop	r13
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L2112:
	.cfi_restore_state
	test	rbp, rbp
	jle	.L2114
	movsd	QWORD PTR 8[rsp], xmm0
	sub	rsp, 8
	.cfi_def_cfa_offset 88
	xor	ecx, ecx
	xor	r9d, r9d
	push	0
	.cfi_def_cfa_offset 96
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	lea	r8, -1[rbp]
	mov	rsi, r12
	mov	edx, 1
	call	ARRAYCREATE_
	pop	rdx
	.cfi_def_cfa_offset 88
	pop	rcx
	.cfi_def_cfa_offset 80
	test	al, al
	je	.L2114
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	rsi, r12
	call	ARRAYFIND_
	test	rax, rax
	je	.L2114
	movsd	xmm0, QWORD PTR 8[rsp]
	xor	edx, edx
	.p2align 4,,10
	.p2align 3
.L2118:
	mov	rsi, QWORD PTR 72[rbx]
	mov	rcx, QWORD PTR 72[rax]
	movsd	xmm1, QWORD PTR [rsi+rdx*8]
	mulsd	xmm1, xmm0
	movsd	QWORD PTR [rcx+rdx*8], xmm1
	add	rdx, 1
	cmp	rdx, rbp
	jne	.L2118
	movsd	xmm0, QWORD PTR .LC19[rip]
	jmp	.L2138
	.cfi_endproc
.LFE128:
	.size	MXSCALE_, .-MXSCALE_
	.section	.rodata.str1.8
	.align 8
.LC164:
	.string	"Invalid 2D numeric matrix in MXTRANS"
	.text
	.p2align 4
	.globl	MXTRANS_
	.type	MXTRANS_, @function
MXTRANS_:
.LFB129:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	mov	r15, rsi
	mov	rsi, rdi
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 104
	.cfi_def_cfa_offset 160
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	QWORD PTR 8[rsp], 0
	call	ARRAYFIND_
	test	rax, rax
	je	.L2140
	mov	r12, rax
	movzx	eax, BYTE PTR 24[rax]
	neg	al
	sbb	eax, eax
	test	eax, eax
	je	.L2166
.L2140:
	mov	esi, 36
	lea	rdi, .LC164[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
.L2146:
	add	rsp, 104
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	pxor	xmm0, xmm0
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L2166:
	.cfi_restore_state
	cmp	QWORD PTR 32[r12], 2
	jne	.L2140
	mov	rax, QWORD PTR 48[r12]
	pxor	xmm0, xmm0
	lea	rbx, 16[rsp]
	xor	ecx, ecx
	movaps	XMMWORD PTR 16[rsp], xmm0
	sub	rsp, 8
	.cfi_def_cfa_offset 168
	mov	rdi, rbx
	xor	r9d, r9d
	lea	r8, 1[rax]
	mov	rax, QWORD PTR 64[r12]
	mov	edx, -1
	movdqa	xmm0, XMMWORD PTR .LC162[rip]
	mov	r14, r8
	sub	r14, QWORD PTR 40[r12]
	mov	esi, 8
	mov	r8d, 1
	lea	rbp, 1[rax]
	mov	r13, r14
	sub	rbp, QWORD PTR 56[r12]
	xor	eax, eax
	movaps	XMMWORD PTR 40[rsp], xmm0
	imul	r13, rbp
	movdqa	xmm0, XMMWORD PTR .LC163[rip]
	mov	QWORD PTR 88[rsp], 0
	movaps	XMMWORD PTR 56[rsp], xmm0
	pxor	xmm0, xmm0
	sub	r13, 1
	movaps	XMMWORD PTR 72[rsp], xmm0
	push	r13
	.cfi_def_cfa_offset 176
	call	fb_ArrayRedimEx@PLT
	pop	rsi
	.cfi_def_cfa_offset 168
	xor	eax, eax
	pop	rdi
	.cfi_def_cfa_offset 160
	xor	edx, edx
	test	r13, r13
	js	.L2145
	.p2align 4,,10
	.p2align 3
.L2141:
	mov	rcx, QWORD PTR 72[r12]
	add	rdx, 1
	movsd	xmm0, QWORD PTR [rcx+rax]
	mov	rcx, QWORD PTR 16[rsp]
	movsd	QWORD PTR [rcx+rax], xmm0
	add	rax, 8
	cmp	r13, rdx
	jge	.L2141
.L2145:
	xor	eax, eax
	test	rbp, rbp
	setle	al
	xor	edx, edx
	neg	eax
	test	r14, r14
	setle	dl
	neg	edx
	or	eax, edx
	jne	.L2143
	sub	rsp, 8
	.cfi_def_cfa_offset 168
	lea	r12, -1[r14]
	lea	r13, -1[rbp]
	xor	ecx, ecx
	push	r12
	.cfi_def_cfa_offset 176
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	xor	r9d, r9d
	mov	r8, r13
	mov	edx, 2
	mov	rsi, r15
	call	ARRAYCREATE_
	pop	rdx
	.cfi_def_cfa_offset 168
	pop	rcx
	.cfi_def_cfa_offset 160
	test	al, al
	je	.L2143
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	rsi, r15
	call	ARRAYFIND_
	test	rax, rax
	je	.L2143
	lea	r8, 0[0+r14*8]
	xor	r10d, r10d
	xor	r9d, r9d
	.p2align 4,,10
	.p2align 3
.L2147:
	lea	rsi, 0[0+r10*8]
	lea	rcx, 0[0+r9*8]
	xor	edx, edx
	.p2align 4,,10
	.p2align 3
.L2148:
	mov	rdi, QWORD PTR 16[rsp]
	add	rdx, 1
	movsd	xmm0, QWORD PTR [rdi+rsi]
	mov	rdi, QWORD PTR 72[rax]
	add	rsi, 8
	movsd	QWORD PTR [rdi+rcx], xmm0
	add	rcx, r8
	cmp	rdx, r13
	jle	.L2148
.L2149:
.L2150:
	add	r9, 1
	add	r10, rbp
	cmp	r9, r12
	jle	.L2147
.L2151:
.L2144:
	mov	rdi, rbx
	call	fb_ArrayErase@PLT
	movsd	xmm0, QWORD PTR .LC19[rip]
	add	rsp, 104
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L2143:
	.cfi_restore_state
	mov	rdi, rbx
	call	fb_ArrayErase@PLT
	jmp	.L2146
	.cfi_endproc
.LFE129:
	.size	MXTRANS_, .-MXTRANS_
	.section	.rodata.str1.8
	.align 8
.LC165:
	.string	"Invalid 2D numeric matrix in MXPROD"
	.align 8
.LC166:
	.string	"Dimension mismatch in MXPROD (cols of A must equal rows of B)"
	.text
	.p2align 4
	.globl	MXPROD_
	.type	MXPROD_, @function
MXPROD_:
.LFB130:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	mov	rbx, rsi
	mov	rsi, rdi
	sub	rsp, 168
	.cfi_def_cfa_offset 224
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	QWORD PTR 32[rsp], rdx
	mov	QWORD PTR 72[rsp], 0
	call	ARRAYFIND_
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	rsi, rbx
	mov	rbp, rax
	call	ARRAYFIND_
	mov	rbx, rax
	xor	eax, eax
	test	rbp, rbp
	je	.L2168
	movzx	ecx, BYTE PTR 24[rbp]
	neg	cl
	sbb	edx, edx
	test	edx, edx
	je	.L2224
.L2168:
	test	rbx, rbx
	je	.L2169
	movzx	ecx, BYTE PTR 24[rbx]
	neg	cl
	sbb	edx, edx
	test	edx, edx
	je	.L2225
.L2169:
	mov	esi, 35
	lea	rdi, .LC165[rip]
.L2223:
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
.L2174:
	pxor	xmm0, xmm0
.L2186:
.L2167:
	add	rsp, 168
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L2225:
	.cfi_restore_state
	cmp	QWORD PTR 32[rbx], 2
	jne	.L2169
	test	al, al
	je	.L2169
	mov	r14, QWORD PTR 32[rbp]
	mov	rcx, QWORD PTR 48[rbp]
	mov	rdi, QWORD PTR 40[rbp]
	cmp	r14, 1
	je	.L2171
	mov	rax, QWORD PTR 64[rbp]
	add	rax, 1
	sub	rax, QWORD PTR 56[rbp]
	mov	r14, rax
.L2170:
.L2171:
	mov	rax, QWORD PTR 48[rbx]
	mov	rdx, QWORD PTR 64[rbx]
	mov	rsi, QWORD PTR 56[rbx]
	add	rax, 1
	sub	rax, QWORD PTR 40[rbx]
	cmp	rax, r14
	je	.L2226
	mov	esi, 61
	lea	rdi, .LC166[rip]
	jmp	.L2223
	.p2align 4,,10
	.p2align 3
.L2224:
	cmp	QWORD PTR 32[rbp], 2
	sete	al
	jmp	.L2168
.L2226:
	add	rdx, 1
	pxor	xmm0, xmm0
	lea	r13, 1[rcx]
	xor	r9d, r9d
	movaps	XMMWORD PTR 80[rsp], xmm0
	sub	rdx, rsi
	sub	r13, rdi
	lea	rdi, 80[rsp]
	movdqa	xmm0, XMMWORD PTR .LC162[rip]
	mov	rax, rdx
	xor	ecx, ecx
	mov	r15, rdx
	imul	rax, r13
	mov	QWORD PTR 40[rsp], rdi
	sub	rsp, 8
	.cfi_def_cfa_offset 232
	mov	esi, 8
	movaps	XMMWORD PTR 104[rsp], xmm0
	mov	r8d, 1
	mov	edx, -1
	movdqa	xmm0, XMMWORD PTR .LC163[rip]
	mov	QWORD PTR 152[rsp], 0
	movaps	XMMWORD PTR 120[rsp], xmm0
	pxor	xmm0, xmm0
	lea	r12, -1[rax]
	xor	eax, eax
	movaps	XMMWORD PTR 136[rsp], xmm0
	push	r12
	.cfi_def_cfa_offset 240
	call	fb_ArrayRedimEx@PLT
	pop	rsi
	.cfi_def_cfa_offset 232
	sub	r13, 1
	pop	rdi
	.cfi_def_cfa_offset 224
	mov	QWORD PTR 48[rsp], r13
	js	.L2184
	mov	r10, r14
	lea	r9, -1[r15]
	sub	r10, 1
	js	.L2176
	mov	QWORD PTR 56[rsp], r12
	mov	rsi, r13
	xor	r13d, r13d
	xor	ecx, ecx
	mov	QWORD PTR 24[rsp], r15
	xor	eax, eax
	pxor	xmm2, xmm2
	mov	rdi, r14
	lea	r11, 0[0+r15*8]
	mov	rdx, r13
	.p2align 4,,10
	.p2align 3
.L2177:
	mov	r8, rdx
	mov	r15, rdi
	mov	QWORD PTR 8[rsp], rax
	xor	r12d, r12d
	neg	r8
	mov	QWORD PTR 16[rsp], rdx
	lea	r13, 0[0+rcx*8]
	mov	rdi, rsi
	sal	r8, 3
	mov	r14, r8
	neg	r14
	mov	QWORD PTR [rsp], r14
	jmp	.L2179
	.p2align 4,,10
	.p2align 3
.L2181:
	add	r12, 1
	add	r13, 8
	add	r8, r11
	cmp	r10, r12
	jl	.L2227
.L2179:
	mov	rax, QWORD PTR 72[rbp]
	movsd	xmm1, QWORD PTR [rax+r13]
	ucomisd	xmm1, xmm2
	jp	.L2183
	je	.L2181
.L2183:
	mov	rax, QWORD PTR [rsp]
	xor	esi, esi
	test	r9, r9
	js	.L2181
	.p2align 4,,10
	.p2align 3
.L2178:
	mov	r14, QWORD PTR 72[rbx]
	mov	rdx, QWORD PTR 80[rsp]
	add	rsi, 1
	add	r14, r8
	add	rdx, rax
	movsd	xmm0, QWORD PTR [r14+rax]
	add	rax, 8
	mulsd	xmm0, xmm1
	addsd	xmm0, QWORD PTR [rdx]
	movsd	QWORD PTR [rdx], xmm0
	cmp	r9, rsi
	jge	.L2178
	add	r12, 1
	add	r13, 8
	add	r8, r11
	cmp	r10, r12
	jge	.L2179
.L2227:
	mov	rax, QWORD PTR 8[rsp]
	mov	rdx, QWORD PTR 16[rsp]
	mov	rsi, rdi
	add	rcx, r15
	mov	rdi, r15
	mov	r15, QWORD PTR 24[rsp]
	add	rax, 1
	add	rdx, r15
	cmp	rsi, rax
	jge	.L2177
	mov	r12, QWORD PTR 56[rsp]
.L2176:
	test	r15, r15
	jle	.L2184
	sub	rsp, 8
	.cfi_def_cfa_offset 232
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	xor	ecx, ecx
	mov	edx, 2
	push	r9
	.cfi_def_cfa_offset 240
	mov	rbx, QWORD PTR 48[rsp]
	xor	r9d, r9d
	mov	r8, QWORD PTR 64[rsp]
	mov	rsi, rbx
	call	ARRAYCREATE_
	pop	rdx
	.cfi_def_cfa_offset 232
	pop	rcx
	.cfi_def_cfa_offset 224
	test	al, al
	je	.L2184
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	rsi, rbx
	call	ARRAYFIND_
	mov	rsi, rax
	test	rax, rax
	je	.L2184
	xor	eax, eax
	xor	edx, edx
	test	r12, r12
	js	.L2187
	.p2align 4,,10
	.p2align 3
.L2185:
	mov	rcx, QWORD PTR 80[rsp]
	add	rdx, 1
	movsd	xmm0, QWORD PTR [rcx+rax]
	mov	rcx, QWORD PTR 72[rsi]
	movsd	QWORD PTR [rcx+rax], xmm0
	add	rax, 8
	cmp	r12, rdx
	jge	.L2185
.L2187:
	mov	rdi, QWORD PTR 40[rsp]
	call	fb_ArrayErase@PLT
	movsd	xmm0, QWORD PTR .LC19[rip]
	jmp	.L2167
.L2184:
	mov	rdi, QWORD PTR 40[rsp]
	call	fb_ArrayErase@PLT
	jmp	.L2174
	.cfi_endproc
.LFE130:
	.size	MXPROD_, .-MXPROD_
	.section	.rodata.str1.8
	.align 8
.LC167:
	.string	"Invalid 2D numeric matrix in MXHADAMARD"
	.align 8
.LC168:
	.string	"Invalid 2D numeric matrix in MXDIVEL"
	.align 8
.LC169:
	.string	"Dimension mismatch in MXHADAMARD"
	.section	.rodata.str1.1
.LC170:
	.string	"Dimension mismatch in MXDIVEL"
.LC171:
	.string	"Division by zero in MXDIVEL"
	.text
	.p2align 4
	.globl	MXELEMOP_
	.type	MXELEMOP_, @function
MXELEMOP_:
.LFB131:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	mov	r13, rdx
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	mov	r12d, ecx
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	mov	rbp, rsi
	mov	rsi, rdi
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 56
	.cfi_def_cfa_offset 112
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	QWORD PTR 8[rsp], 0
	call	ARRAYFIND_
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	rsi, rbp
	mov	rbx, rax
	call	ARRAYFIND_
	mov	rbp, rax
	xor	eax, eax
	test	rbx, rbx
	je	.L2229
	movzx	ecx, BYTE PTR 24[rbx]
	neg	cl
	sbb	edx, edx
	test	edx, edx
	je	.L2269
.L2229:
	test	rbp, rbp
	je	.L2230
	movzx	ecx, BYTE PTR 24[rbp]
	neg	cl
	sbb	edx, edx
	test	edx, edx
	jne	.L2230
	cmp	QWORD PTR 32[rbp], 2
	jne	.L2230
	test	al, al
	je	.L2230
	mov	rax, QWORD PTR 48[rbx]
	mov	r15, QWORD PTR 32[rbx]
	lea	r14, 1[rax]
	sub	r14, QWORD PTR 40[rbx]
	cmp	r15, 1
	je	.L2232
	mov	rax, QWORD PTR 64[rbx]
	lea	r15, 1[rax]
	sub	r15, QWORD PTR 56[rbx]
.L2231:
.L2232:
	mov	rax, QWORD PTR 48[rbp]
	xor	edx, edx
	add	rax, 1
	sub	rax, QWORD PTR 40[rbp]
	cmp	rax, r14
	mov	rax, QWORD PTR 64[rbp]
	setne	dl
	add	rax, 1
	sub	rax, QWORD PTR 56[rbp]
	neg	edx
	cmp	rax, r15
	setne	al
	movzx	eax, al
	neg	eax
	or	edx, eax
	je	.L2270
	lea	rbx, 16[rsp]
	xor	r8d, r8d
	test	r12b, r12b
	jne	.L2240
	mov	ecx, 33
	lea	rdx, .LC169[rip]
	mov	rsi, -1
	mov	rdi, rbx
	call	fb_StrInit@PLT
	jmp	.L2236
	.p2align 4,,10
	.p2align 3
.L2230:
	lea	rbx, 16[rsp]
	xor	r8d, r8d
	test	r12b, r12b
	je	.L2271
	mov	ecx, 37
	lea	rdx, .LC168[rip]
	mov	rsi, -1
	mov	rdi, rbx
	call	fb_StrInit@PLT
.L2236:
	xor	edi, edi
	mov	edx, 1
	mov	rsi, rbx
	call	fb_PrintString@PLT
	mov	rdi, rbx
	call	fb_StrDelete@PLT
.L2239:
	pxor	xmm0, xmm0
.L2228:
	add	rsp, 56
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L2269:
	.cfi_restore_state
	cmp	QWORD PTR 32[rbx], 2
	sete	al
	jmp	.L2229
	.p2align 4,,10
	.p2align 3
.L2271:
	mov	ecx, 40
	lea	rdx, .LC167[rip]
	mov	rsi, -1
	mov	rdi, rbx
	call	fb_StrInit@PLT
	jmp	.L2236
	.p2align 4,,10
	.p2align 3
.L2240:
.L2241:
	mov	ecx, 30
	lea	rdx, .LC170[rip]
	mov	rsi, -1
	mov	rdi, rbx
	call	fb_StrInit@PLT
	jmp	.L2236
	.p2align 4,,10
	.p2align 3
.L2270:
	mov	rsi, r14
	mov	rdx, r15
	mov	rdi, r13
	call	MXENSURE2D_
	mov	rsi, rax
	test	rax, rax
	je	.L2239
	mov	rdx, r14
	imul	rdx, r15
	sub	rdx, 1
	js	.L2242
	xor	eax, eax
	test	r12b, r12b
	je	.L2243
	pxor	xmm2, xmm2
	jmp	.L2246
	.p2align 4,,10
	.p2align 3
.L2251:
	mov	r8, QWORD PTR 72[rbx]
	mov	rdi, QWORD PTR 72[rsi]
	add	rax, 1
	movsd	xmm0, QWORD PTR [r8+rcx]
	divsd	xmm0, xmm1
	movsd	QWORD PTR [rdi+rcx], xmm0
	cmp	rdx, rax
	jl	.L2242
.L2246:
	mov	rdi, QWORD PTR 72[rbp]
	lea	rcx, 0[0+rax*8]
	movsd	xmm1, QWORD PTR [rdi+rax*8]
	ucomisd	xmm1, xmm2
	jp	.L2251
	jne	.L2251
	mov	esi, 27
	lea	rdi, .LC171[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	jmp	.L2239
	.p2align 4,,10
	.p2align 3
.L2243:
	mov	r8, QWORD PTR 72[rbx]
	mov	rdi, QWORD PTR 72[rbp]
	mov	rcx, QWORD PTR 72[rsi]
	movsd	xmm0, QWORD PTR [r8+rax*8]
	mulsd	xmm0, QWORD PTR [rdi+rax*8]
	movsd	QWORD PTR [rcx+rax*8], xmm0
	add	rax, 1
	cmp	rdx, rax
	jge	.L2243
.L2242:
.L2237:
	movsd	xmm0, QWORD PTR .LC19[rip]
	jmp	.L2228
	.cfi_endproc
.LFE131:
	.size	MXELEMOP_, .-MXELEMOP_
	.p2align 4
	.globl	MXHADAMARD_
	.type	MXHADAMARD_, @function
MXHADAMARD_:
.LFB132:
	.cfi_startproc
	endbr64
	xor	ecx, ecx
	jmp	MXELEMOP_
	.cfi_endproc
.LFE132:
	.size	MXHADAMARD_, .-MXHADAMARD_
	.p2align 4
	.globl	MXDIVEL_
	.type	MXDIVEL_, @function
MXDIVEL_:
.LFB133:
	.cfi_startproc
	endbr64
	mov	ecx, 1
	jmp	MXELEMOP_
	.cfi_endproc
.LFE133:
	.size	MXDIVEL_, .-MXDIVEL_
	.p2align 4
	.globl	MXINNEROP_
	.type	MXINNEROP_, @function
MXINNEROP_:
.LFB134:
	.cfi_startproc
	endbr64
	push	rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	mov	ebx, esi
	mov	rsi, rdi
	sub	rsp, 16
	.cfi_def_cfa_offset 32
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	QWORD PTR 8[rsp], 0
	call	ARRAYFIND_
	test	rax, rax
	je	.L2275
	movzx	ecx, BYTE PTR 24[rax]
	neg	cl
	sbb	edx, edx
	test	edx, edx
	je	.L2307
.L2275:
	mov	esi, 29
	lea	rdi, .LC156[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	pxor	xmm0, xmm0
.L2274:
	add	rsp, 16
	.cfi_remember_state
	.cfi_def_cfa_offset 16
	pop	rbx
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L2307:
	.cfi_restore_state
	mov	rcx, QWORD PTR 48[rax]
	lea	rdx, 1[rcx]
	sub	rdx, QWORD PTR 40[rax]
	cmp	QWORD PTR 32[rax], 1
	je	.L2277
	mov	rcx, QWORD PTR 64[rax]
	add	rcx, 1
	sub	rcx, QWORD PTR 56[rax]
	imul	rdx, rcx
.L2276:
.L2277:
	test	bl, bl
	mov	rbx, rdx
	jne	.L2278
	sub	rbx, 1
	js	.L2288
	mov	rsi, QWORD PTR 72[rax]
	cmp	rdx, 1
	je	.L2308
	mov	rcx, rdx
	mov	rax, rsi
	pxor	xmm0, xmm0
	shr	rcx
	sal	rcx, 4
	add	rcx, rsi
	.p2align 4,,10
	.p2align 3
.L2284:
	addsd	xmm0, QWORD PTR [rax]
	add	rax, 16
	addsd	xmm0, QWORD PTR -8[rax]
	cmp	rax, rcx
	jne	.L2284
	test	dl, 1
	je	.L2274
	and	rdx, -2
.L2280:
	addsd	xmm0, QWORD PTR [rsi+rdx*8]
	add	rsp, 16
	.cfi_remember_state
	.cfi_def_cfa_offset 16
	pop	rbx
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L2278:
	.cfi_restore_state
	sub	rbx, 1
	js	.L2290
	mov	rax, QWORD PTR 72[rax]
	movsd	xmm0, QWORD PTR .LC19[rip]
	lea	rcx, [rax+rdx*8]
	and	edx, 1
	je	.L2283
	mulsd	xmm0, QWORD PTR [rax]
	add	rax, 8
	cmp	rcx, rax
	je	.L2274
	.p2align 4,,10
	.p2align 3
.L2283:
	mulsd	xmm0, QWORD PTR [rax]
	add	rax, 16
	mulsd	xmm0, QWORD PTR -8[rax]
	cmp	rcx, rax
	jne	.L2283
	jmp	.L2274
.L2290:
.L2279:
.L2282:
	movsd	xmm0, QWORD PTR .LC19[rip]
	jmp	.L2274
.L2288:
	pxor	xmm0, xmm0
	jmp	.L2274
.L2308:
	xor	edx, edx
	pxor	xmm0, xmm0
	jmp	.L2280
	.cfi_endproc
.LFE134:
	.size	MXINNEROP_, .-MXINNEROP_
	.p2align 4
	.globl	MXDIM_
	.type	MXDIM_, @function
MXDIM_:
.LFB135:
	.cfi_startproc
	endbr64
	push	rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	xor	eax, eax
	sub	rsp, 16
	.cfi_def_cfa_offset 32
	test	rsi, rsi
	mov	QWORD PTR 8[rsp], 0
	setle	al
	xor	ecx, ecx
	neg	eax
	test	rdx, rdx
	setle	cl
	neg	ecx
	or	eax, ecx
	jne	.L2312
	sub	rsp, 8
	.cfi_def_cfa_offset 40
	sub	rdx, 1
	lea	r8, -1[rsi]
	mov	rbx, rdi
	push	rdx
	.cfi_def_cfa_offset 48
	mov	rsi, rdi
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	xor	ecx, ecx
	mov	edx, 2
	xor	r9d, r9d
	call	ARRAYCREATE_
	pop	rdx
	.cfi_def_cfa_offset 40
	pop	rcx
	.cfi_def_cfa_offset 32
	test	al, al
	je	.L2312
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	rsi, rbx
	call	ARRAYFIND_
	test	rax, rax
	je	.L2312
.L2311:
	movsd	xmm0, QWORD PTR .LC19[rip]
	add	rsp, 16
	.cfi_remember_state
	.cfi_def_cfa_offset 16
	pop	rbx
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L2312:
	.cfi_restore_state
	add	rsp, 16
	.cfi_def_cfa_offset 16
	pxor	xmm0, xmm0
	pop	rbx
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE135:
	.size	MXDIM_, .-MXDIM_
	.p2align 4
	.globl	MXROWSCOUNT_
	.type	MXROWSCOUNT_, @function
MXROWSCOUNT_:
.LFB136:
	.cfi_startproc
	endbr64
.L2321:
	xor	eax, eax
	test	rdi, rdi
	je	.L2320
	mov	rax, QWORD PTR 48[rdi]
	add	rax, 1
	sub	rax, QWORD PTR 40[rdi]
.L2320:
	ret
	.cfi_endproc
.LFE136:
	.size	MXROWSCOUNT_, .-MXROWSCOUNT_
	.p2align 4
	.globl	MXCOLSCOUNT_
	.type	MXCOLSCOUNT_, @function
MXCOLSCOUNT_:
.LFB137:
	.cfi_startproc
	endbr64
.L2325:
	xor	eax, eax
	test	rdi, rdi
	je	.L2324
	mov	rax, QWORD PTR 32[rdi]
	cmp	rax, 1
	je	.L2324
	mov	rax, QWORD PTR 64[rdi]
	add	rax, 1
	sub	rax, QWORD PTR 56[rdi]
.L2324:
	ret
	.cfi_endproc
.LFE137:
	.size	MXCOLSCOUNT_, .-MXCOLSCOUNT_
	.section	.rodata.str1.8
	.align 8
.LC172:
	.string	"Invalid 2D numeric matrix in MXPOWEL"
	.text
	.p2align 4
	.globl	MXPOWEL_
	.type	MXPOWEL_, @function
MXPOWEL_:
.LFB138:
	.cfi_startproc
	endbr64
	push	r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	mov	r13, rsi
	mov	rsi, rdi
	push	r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	push	rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	push	rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	sub	rsp, 40
	.cfi_def_cfa_offset 80
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	QWORD PTR 24[rsp], 0
	movsd	QWORD PTR 8[rsp], xmm0
	call	ARRAYFIND_
	test	rax, rax
	je	.L2332
	mov	rbp, rax
	movzx	eax, BYTE PTR 24[rax]
	neg	al
	sbb	eax, eax
	test	eax, eax
	je	.L2350
.L2332:
	mov	esi, 36
	lea	rdi, .LC172[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
.L2334:
.L2338:
	add	rsp, 40
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	pxor	xmm0, xmm0
	pop	rbx
	.cfi_def_cfa_offset 32
	pop	rbp
	.cfi_def_cfa_offset 24
	pop	r12
	.cfi_def_cfa_offset 16
	pop	r13
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L2350:
	.cfi_restore_state
	cmp	QWORD PTR 32[rbp], 2
	jne	.L2332
	mov	rax, QWORD PTR 48[rbp]
	lea	r12, 1[rax]
	mov	rax, QWORD PTR 64[rbp]
	sub	r12, QWORD PTR 40[rbp]
	lea	rbx, 1[rax]
	xor	eax, eax
	sub	rbx, QWORD PTR 56[rbp]
	test	r12, r12
	setle	al
	xor	edx, edx
	neg	eax
	test	rbx, rbx
	setle	dl
	neg	edx
	or	eax, edx
	jne	.L2334
	sub	rsp, 8
	.cfi_def_cfa_offset 88
	lea	rax, -1[rbx]
	xor	ecx, ecx
	mov	edx, 2
	push	rax
	.cfi_def_cfa_offset 96
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	xor	r9d, r9d
	lea	r8, -1[r12]
	mov	rsi, r13
	call	ARRAYCREATE_
	pop	rdx
	.cfi_def_cfa_offset 88
	pop	rcx
	.cfi_def_cfa_offset 80
	test	al, al
	je	.L2334
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	rsi, r13
	call	ARRAYFIND_
	movsd	xmm1, QWORD PTR 8[rsp]
	test	rax, rax
	mov	r13, rax
	je	.L2334
	imul	r12, rbx
	xor	ebx, ebx
	sub	r12, 1
	js	.L2339
	.p2align 4,,10
	.p2align 3
.L2337:
	mov	rdx, QWORD PTR 72[rbp]
	movsd	QWORD PTR 8[rsp], xmm1
	movsd	xmm0, QWORD PTR [rdx+rbx*8]
	call	pow@PLT
	mov	rdx, QWORD PTR 72[r13]
	movsd	xmm1, QWORD PTR 8[rsp]
	movsd	QWORD PTR [rdx+rbx*8], xmm0
	add	rbx, 1
	cmp	r12, rbx
	jge	.L2337
.L2339:
	movsd	xmm0, QWORD PTR .LC19[rip]
	add	rsp, 40
	.cfi_def_cfa_offset 40
	pop	rbx
	.cfi_def_cfa_offset 32
	pop	rbp
	.cfi_def_cfa_offset 24
	pop	r12
	.cfi_def_cfa_offset 16
	pop	r13
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE138:
	.size	MXPOWEL_, .-MXPOWEL_
	.section	.rodata.str1.8
	.align 8
.LC173:
	.string	"Invalid numeric vectors in MXDOT"
	.section	.rodata.str1.1
.LC174:
	.string	"Dimension mismatch in MXDOT"
	.text
	.p2align 4
	.globl	MXDOT_
	.type	MXDOT_, @function
MXDOT_:
.LFB139:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsi
	mov	rsi, rdi
	push	rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	sub	rsp, 24
	.cfi_def_cfa_offset 48
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	QWORD PTR 8[rsp], 0
	call	ARRAYFIND_
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	rsi, rbp
	mov	rbx, rax
	call	ARRAYFIND_
	xor	edx, edx
	test	rbx, rbx
	je	.L2352
	movzx	ecx, BYTE PTR 24[rbx]
	neg	cl
	sbb	ecx, ecx
	test	ecx, ecx
	je	.L2384
.L2352:
	test	rax, rax
	je	.L2353
	movzx	edi, BYTE PTR 24[rax]
	neg	dil
	sbb	ecx, ecx
	test	ecx, ecx
	je	.L2385
.L2353:
	mov	esi, 32
	lea	rdi, .LC173[rip]
.L2383:
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
.L2365:
	pxor	xmm0, xmm0
.L2358:
.L2356:
.L2351:
	add	rsp, 24
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	pop	rbx
	.cfi_def_cfa_offset 16
	pop	rbp
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L2385:
	.cfi_restore_state
	cmp	QWORD PTR 32[rax], 1
	jne	.L2353
	test	dl, dl
	je	.L2353
	mov	rdx, QWORD PTR 48[rbx]
	mov	rcx, QWORD PTR 48[rax]
	sub	rdx, QWORD PTR 40[rbx]
	sub	rcx, QWORD PTR 40[rax]
	cmp	rdx, rcx
	jne	.L2386
	test	rdx, rdx
	js	.L2365
	mov	rcx, QWORD PTR 72[rbx]
	mov	rsi, QWORD PTR 72[rax]
	lea	rdi, 1[rdx]
	je	.L2366
	mov	rdx, rdi
	xor	eax, eax
	pxor	xmm0, xmm0
	shr	rdx
	sal	rdx, 4
	.p2align 4,,10
	.p2align 3
.L2360:
	movupd	xmm1, XMMWORD PTR [rcx+rax]
	movupd	xmm3, XMMWORD PTR [rsi+rax]
	add	rax, 16
	mulpd	xmm1, xmm3
	addsd	xmm0, xmm1
	unpckhpd	xmm1, xmm1
	addsd	xmm0, xmm1
	cmp	rdx, rax
	jne	.L2360
	test	dil, 1
	je	.L2351
	and	rdi, -2
	mov	rdx, rdi
.L2359:
	movsd	xmm1, QWORD PTR [rsi+rdx*8]
	mulsd	xmm1, QWORD PTR [rcx+rdx*8]
	add	rsp, 24
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	pop	rbx
	.cfi_def_cfa_offset 16
	pop	rbp
	.cfi_def_cfa_offset 8
	addsd	xmm0, xmm1
	ret
	.p2align 4,,10
	.p2align 3
.L2384:
	.cfi_restore_state
	cmp	QWORD PTR 32[rbx], 1
	sete	dl
	jmp	.L2352
	.p2align 4,,10
	.p2align 3
.L2386:
	mov	esi, 27
	lea	rdi, .LC174[rip]
	jmp	.L2383
.L2366:
	pxor	xmm0, xmm0
	jmp	.L2359
	.cfi_endproc
.LFE139:
	.size	MXDOT_, .-MXDOT_
	.section	.rodata.str1.8
	.align 8
.LC175:
	.string	"Invalid numeric vectors in MXCROSS"
	.section	.rodata.str1.1
.LC176:
	.string	"MXCROSS requires 3D vectors"
	.text
	.p2align 4
	.globl	MXCROSS_
	.type	MXCROSS_, @function
MXCROSS_:
.LFB140:
	.cfi_startproc
	endbr64
	push	r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	mov	r12, rdx
	push	rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	mov	rbp, rsi
	mov	rsi, rdi
	push	rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	sub	rsp, 64
	.cfi_def_cfa_offset 96
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	QWORD PTR 56[rsp], 0
	call	ARRAYFIND_
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	rsi, rbp
	mov	rbx, rax
	call	ARRAYFIND_
	xor	edx, edx
	test	rbx, rbx
	je	.L2388
	movzx	esi, BYTE PTR 24[rbx]
	neg	sil
	sbb	ecx, ecx
	test	ecx, ecx
	je	.L2412
.L2388:
	test	rax, rax
	je	.L2389
	movzx	ecx, BYTE PTR 24[rax]
	neg	cl
	sbb	ecx, ecx
	test	ecx, ecx
	je	.L2413
.L2389:
	mov	esi, 34
	lea	rdi, .LC175[rip]
.L2411:
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
.L2394:
	add	rsp, 64
	.cfi_remember_state
	.cfi_def_cfa_offset 32
	pxor	xmm0, xmm0
	pop	rbx
	.cfi_def_cfa_offset 24
	pop	rbp
	.cfi_def_cfa_offset 16
	pop	r12
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L2413:
	.cfi_restore_state
	cmp	QWORD PTR 32[rax], 1
	jne	.L2389
	test	dl, dl
	je	.L2389
	mov	rdx, QWORD PTR 48[rbx]
	sub	rdx, QWORD PTR 40[rbx]
	cmp	rdx, 2
	mov	rcx, QWORD PTR 48[rax]
	setne	dl
	sub	rcx, QWORD PTR 40[rax]
	movzx	edx, dl
	neg	edx
	cmp	rcx, 2
	setne	cl
	movzx	ecx, cl
	neg	ecx
	or	edx, ecx
	jne	.L2414
	mov	rdx, QWORD PTR 72[rbx]
	mov	rax, QWORD PTR 72[rax]
	sub	rsp, 8
	.cfi_def_cfa_offset 104
	xor	ecx, ecx
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	xor	r9d, r9d
	mov	r8d, 2
	mov	rsi, r12
	movsd	xmm2, QWORD PTR 8[rdx]
	movsd	xmm6, QWORD PTR 16[rdx]
	movsd	xmm5, QWORD PTR [rdx]
	movsd	xmm3, QWORD PTR 16[rax]
	mov	edx, 1
	movsd	xmm7, QWORD PTR 8[rax]
	movsd	xmm4, QWORD PTR [rax]
	movsd	QWORD PTR 8[rsp], xmm2
	movsd	QWORD PTR 16[rsp], xmm3
	movsd	QWORD PTR 24[rsp], xmm6
	movsd	QWORD PTR 32[rsp], xmm7
	movsd	QWORD PTR 40[rsp], xmm4
	movsd	QWORD PTR 48[rsp], xmm5
	push	0
	.cfi_def_cfa_offset 112
	call	ARRAYCREATE_
	pop	rdx
	.cfi_def_cfa_offset 104
	pop	rcx
	.cfi_def_cfa_offset 96
	test	al, al
	je	.L2394
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	rsi, r12
	call	ARRAYFIND_
	test	rax, rax
	je	.L2394
.L2392:
	movsd	xmm2, QWORD PTR [rsp]
	movsd	xmm3, QWORD PTR 16[rsp]
	movsd	xmm4, QWORD PTR 8[rsp]
	movsd	xmm5, QWORD PTR 24[rsp]
	movapd	xmm0, xmm2
	movapd	xmm1, xmm3
	movsd	xmm6, QWORD PTR 32[rsp]
	movsd	xmm7, QWORD PTR 40[rsp]
	mulsd	xmm0, xmm4
	mov	rdx, QWORD PTR 72[rax]
	mulsd	xmm1, xmm5
	mulsd	xmm3, xmm6
	mulsd	xmm4, xmm7
	mulsd	xmm5, xmm7
	mulsd	xmm2, xmm6
	subsd	xmm0, xmm1
	movsd	QWORD PTR [rdx], xmm0
	movapd	xmm0, xmm3
	mov	rdx, QWORD PTR 72[rax]
	subsd	xmm0, xmm4
	movsd	QWORD PTR 8[rdx], xmm0
	movapd	xmm0, xmm5
	mov	rax, QWORD PTR 72[rax]
	subsd	xmm0, xmm2
	movsd	QWORD PTR 16[rax], xmm0
	movsd	xmm0, QWORD PTR .LC19[rip]
	add	rsp, 64
	.cfi_remember_state
	.cfi_def_cfa_offset 32
	pop	rbx
	.cfi_def_cfa_offset 24
	pop	rbp
	.cfi_def_cfa_offset 16
	pop	r12
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L2412:
	.cfi_restore_state
	cmp	QWORD PTR 32[rbx], 1
	sete	dl
	jmp	.L2388
	.p2align 4,,10
	.p2align 3
.L2414:
	mov	esi, 27
	lea	rdi, .LC176[rip]
	jmp	.L2411
	.cfi_endproc
.LFE140:
	.size	MXCROSS_, .-MXCROSS_
	.section	.rodata.str1.8
	.align 8
.LC177:
	.string	"Invalid 2D numeric matrix in MXDET"
	.align 8
.LC178:
	.string	"Matrix must be square for MXDET"
	.text
	.p2align 4
	.globl	MXDET_
	.type	MXDET_, @function
MXDET_:
.LFB141:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	mov	rsi, rdi
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 168
	.cfi_def_cfa_offset 224
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	QWORD PTR 72[rsp], 0
	call	ARRAYFIND_
	test	rax, rax
	je	.L2416
	mov	rbp, rax
	movzx	eax, BYTE PTR 24[rax]
	neg	al
	sbb	eax, eax
	test	eax, eax
	je	.L2464
.L2416:
	mov	esi, 34
	lea	rdi, .LC177[rip]
.L2462:
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
.L2423:
	pxor	xmm0, xmm0
.L2415:
	add	rsp, 168
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
.L2464:
	.cfi_restore_state
	cmp	QWORD PTR 32[rbp], 2
	jne	.L2416
	mov	rax, QWORD PTR 48[rbp]
	mov	esi, 31
	lea	rdi, .LC178[rip]
	lea	rbx, 1[rax]
	mov	rax, QWORD PTR 64[rbp]
	sub	rbx, QWORD PTR 40[rbp]
	add	rax, 1
	sub	rax, QWORD PTR 56[rbp]
	cmp	rbx, rax
	jne	.L2462
	pxor	xmm0, xmm0
	mov	r12, rbx
	lea	r15, 80[rsp]
	sub	rsp, 8
	.cfi_def_cfa_offset 232
	movaps	XMMWORD PTR 88[rsp], xmm0
	imul	r12, rbx
	mov	edx, -1
	xor	ecx, ecx
	movdqa	xmm0, XMMWORD PTR .LC162[rip]
	xor	r9d, r9d
	mov	rdi, r15
	xor	eax, eax
	mov	r8d, 1
	mov	esi, 8
	mov	QWORD PTR 152[rsp], 0
	movaps	XMMWORD PTR 104[rsp], xmm0
	movdqa	xmm0, XMMWORD PTR .LC163[rip]
	sub	r12, 1
	movaps	XMMWORD PTR 120[rsp], xmm0
	pxor	xmm0, xmm0
	movaps	XMMWORD PTR 136[rsp], xmm0
	push	r12
	.cfi_def_cfa_offset 240
	call	fb_ArrayRedimEx@PLT
	pop	rax
	.cfi_def_cfa_offset 232
	xor	eax, eax
	pop	rdx
	.cfi_def_cfa_offset 224
	xor	edx, edx
	test	r12, r12
	js	.L2424
	.p2align 4,,10
	.p2align 3
.L2420:
	mov	rcx, QWORD PTR 72[rbp]
	add	rdx, 1
	movsd	xmm0, QWORD PTR [rcx+rax]
	mov	rcx, QWORD PTR 80[rsp]
	movsd	QWORD PTR [rcx+rax], xmm0
	add	rax, 8
	cmp	r12, rdx
	jge	.L2420
.L2424:
	mov	r8, rbx
	movsd	xmm0, QWORD PTR .LC19[rip]
	sub	r8, 1
	js	.L2422
	lea	rax, 8[0+rbx*8]
	mov	QWORD PTR 56[rsp], r15
	xor	r14d, r14d
	xor	ecx, ecx
	lea	r10, 0[0+rbx*8]
	mov	QWORD PTR 48[rsp], rax
	movsd	xmm5, QWORD PTR .LC19[rip]
	mov	r12d, 8
	mov	rax, r10
	mov	r13, r10
	mov	r11d, 2
	xor	r9d, r9d
	neg	rax
	movq	xmm4, QWORD PTR .LC18[rip]
	mov	QWORD PTR 32[rsp], 0
	mov	QWORD PTR 40[rsp], rax
	movsd	xmm6, QWORD PTR .LC179[rip]
	movq	xmm7, QWORD PTR .LC142[rip]
	.p2align 4,,10
	.p2align 3
.L2425:
	mov	r15, QWORD PTR 80[rsp]
	lea	rax, 1[r9]
	movsd	xmm3, QWORD PTR [r14+r15]
	movapd	xmm1, xmm3
	andpd	xmm1, xmm4
	cmp	rax, r8
	jg	.L2442
	lea	rsi, [r15+r13]
	mov	rdi, r9
	mov	rdx, rax
	.p2align 4,,10
	.p2align 3
.L2428:
	movsd	xmm0, QWORD PTR [rsi]
	andpd	xmm0, xmm4
	comisd	xmm0, xmm1
	maxsd	xmm0, xmm1
	cmova	rdi, rdx
	add	rdx, 1
	movapd	xmm1, xmm0
	add	rsi, r10
	cmp	r8, rdx
	jge	.L2428
.L2429:
	comisd	xmm6, xmm0
	ja	.L2459
	cmp	rcx, rdi
	jne	.L2465
.L2463:
	mulsd	xmm5, xmm3
	add	QWORD PTR 32[rsp], rbx
	mov	rbp, rax
	mov	rdx, r15
	mov	QWORD PTR 16[rsp], rax
	sub	rbp, rcx
	mov	r9, QWORD PTR 40[rsp]
	mov	rsi, r13
	mov	QWORD PTR 24[rsp], rcx
	sal	rbp, 3
	mov	rdi, rax
	mov	r15, rbx
	.p2align 4,,10
	.p2align 3
.L2436:
	movsd	xmm2, QWORD PTR [rsi+rdx]
	movsd	xmm1, QWORD PTR [r12+rdx]
	lea	rax, [rsi+rbp]
	add	rax, rdx
	mov	rdx, r11
	divsd	xmm2, xmm3
	movsd	xmm0, QWORD PTR [rax]
	mulsd	xmm1, xmm2
	subsd	xmm0, xmm1
	movsd	QWORD PTR [rax], xmm0
	lea	rax, 16[rsi]
	cmp	r8, r11
	jl	.L2438
	mov	QWORD PTR 8[rsp], rdi
	.p2align 4,,10
	.p2align 3
.L2437:
	mov	rdi, QWORD PTR 80[rsp]
	lea	rbx, [rax+r9]
	add	rdx, 1
	movsd	xmm1, QWORD PTR [rbx+rdi]
	lea	rcx, [rax+rdi]
	add	rax, 8
	movsd	xmm0, QWORD PTR [rcx]
	mulsd	xmm1, xmm2
	subsd	xmm0, xmm1
	movsd	QWORD PTR [rcx], xmm0
	cmp	rdx, r8
	jle	.L2437
	mov	rdi, QWORD PTR 8[rsp]
.L2438:
.L2439:
	add	rdi, 1
	sub	r9, r10
	cmp	rdi, r8
	jg	.L2440
	mov	rdx, QWORD PTR 80[rsp]
	add	rsi, r10
	jmp	.L2436
	.p2align 4,,10
	.p2align 3
.L2440:
	mov	rsi, QWORD PTR 48[rsp]
	mov	rax, QWORD PTR 16[rsp]
	mov	rbx, r15
	add	r11, 1
	mov	rcx, QWORD PTR 24[rsp]
	add	r14, rsi
	add	r13, rsi
	add	r12, rsi
	mov	r9, rax
	add	rcx, 1
	jmp	.L2425
.L2465:
	cmp	rcx, r8
	jg	.L2433
	imul	rdi, rbx
	mov	rsi, QWORD PTR 32[rsp]
	add	r9, rdi
	sub	rdi, rsi
	mov	rsi, r12
	movsd	xmm0, QWORD PTR [r15+r9*8]
	movsd	QWORD PTR -8[r12+r15], xmm0
	mov	rdx, QWORD PTR 80[rsp]
	movsd	QWORD PTR [rdx+r9*8], xmm3
	lea	rdx, 0[0+rdi*8]
	mov	rdi, r11
	.p2align 4,,10
	.p2align 3
.L2434:
	mov	r15, QWORD PTR 80[rsp]
	lea	r9, [rdx+rsi]
	movsd	xmm1, QWORD PTR [r9+r15]
	lea	rbp, [rsi+r15]
	add	rsi, 8
	movsd	xmm0, QWORD PTR 0[rbp]
	movsd	QWORD PTR 0[rbp], xmm1
	mov	rbp, QWORD PTR 80[rsp]
	movsd	QWORD PTR 0[rbp+r9], xmm0
	mov	r9, rdi
	add	rdi, 1
	cmp	rbx, r9
	jne	.L2434
	mov	r15, QWORD PTR 80[rsp]
	movsd	xmm3, QWORD PTR [r14+r15]
.L2433:
	xorpd	xmm5, xmm7
	jmp	.L2463
.L2442:
	comisd	xmm6, xmm1
	mov	r15, QWORD PTR 56[rsp]
	ja	.L2430
	mulsd	xmm3, xmm5
	movapd	xmm0, xmm3
.L2422:
.L2419:
	mov	rdi, r15
	movsd	QWORD PTR 8[rsp], xmm0
	call	fb_ArrayErase@PLT
	movsd	xmm0, QWORD PTR 8[rsp]
	jmp	.L2415
.L2459:
	mov	r15, QWORD PTR 56[rsp]
.L2430:
	mov	rdi, r15
	call	fb_ArrayErase@PLT
	jmp	.L2423
	.cfi_endproc
.LFE141:
	.size	MXDET_, .-MXDET_
	.section	.rodata.str1.8
	.align 8
.LC180:
	.string	"Invalid 2D numeric matrix in MXINV"
	.align 8
.LC181:
	.string	"Matrix must be square for MXINV"
	.section	.rodata.str1.1
.LC182:
	.string	"Singular matrix in MXINV"
	.text
	.p2align 4
	.globl	MXINV_
	.type	MXINV_, @function
MXINV_:
.LFB142:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 200
	.cfi_def_cfa_offset 256
	mov	QWORD PTR 56[rsp], rsi
	mov	rsi, rdi
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	QWORD PTR 104[rsp], 0
	call	ARRAYFIND_
	test	rax, rax
	je	.L2467
	mov	r12, rax
	movzx	eax, BYTE PTR 24[rax]
	neg	al
	sbb	eax, eax
	test	eax, eax
	je	.L2533
.L2467:
	mov	esi, 34
	lea	rdi, .LC180[rip]
.L2532:
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
.L2473:
	pxor	xmm0, xmm0
.L2466:
	add	rsp, 200
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
.L2533:
	.cfi_restore_state
	cmp	QWORD PTR 32[r12], 2
	jne	.L2467
	mov	rax, QWORD PTR 48[r12]
	mov	esi, 31
	lea	rdi, .LC181[rip]
	lea	rbx, 1[rax]
	mov	rax, QWORD PTR 64[r12]
	sub	rbx, QWORD PTR 40[r12]
	add	rax, 1
	sub	rax, QWORD PTR 56[r12]
	cmp	rbx, rax
	jne	.L2532
	pxor	xmm0, xmm0
	mov	rax, rbx
	lea	rdi, 112[rsp]
	sub	rsp, 8
	.cfi_def_cfa_offset 264
	movaps	XMMWORD PTR 120[rsp], xmm0
	imul	rax, rbx
	xor	ecx, ecx
	mov	edx, -1
	movdqa	xmm0, XMMWORD PTR .LC162[rip]
	mov	QWORD PTR 72[rsp], rdi
	xor	r9d, r9d
	mov	esi, 8
	mov	QWORD PTR 184[rsp], 0
	mov	r8d, 1
	lea	rbp, [rbx+rbx]
	movaps	XMMWORD PTR 136[rsp], xmm0
	movdqa	xmm0, XMMWORD PTR .LC163[rip]
	lea	rax, -1[rax+rax]
	movaps	XMMWORD PTR 152[rsp], xmm0
	pxor	xmm0, xmm0
	movaps	XMMWORD PTR 168[rsp], xmm0
	push	rax
	.cfi_def_cfa_offset 272
	xor	eax, eax
	call	fb_ArrayRedimEx@PLT
	mov	rcx, rbx
	pop	rax
	.cfi_def_cfa_offset 264
	pop	rdx
	.cfi_def_cfa_offset 256
	sub	rcx, 1
	js	.L2471
	lea	r14, 8[0+rbp*8]
	mov	rax, rbp
	mov	r10, rbx
	xor	edi, edi
	mov	QWORD PTR 40[rsp], r14
	sub	rax, rbx
	xor	r9d, r9d
	xor	r8d, r8d
	lea	r11, 0[0+rbx*8]
	movsd	xmm0, QWORD PTR .LC19[rip]
	lea	r13, 0[0+rax*8]
	mov	QWORD PTR 72[rsp], r11
	.p2align 4,,10
	.p2align 3
.L2472:
	lea	rax, 0[0+r9*8]
	xor	esi, esi
	.p2align 4,,10
	.p2align 3
.L2474:
	mov	rdx, QWORD PTR 72[r12]
	add	rsi, 1
	movsd	xmm1, QWORD PTR [rdx+rax]
	lea	rdx, [rdi+rax]
	add	rdx, QWORD PTR 112[rsp]
	add	rax, 8
	movsd	QWORD PTR [rdx], xmm1
	cmp	rsi, rcx
	jle	.L2474
.L2475:
	mov	rax, QWORD PTR 112[rsp]
	add	r8, 1
	add	r9, rbx
	add	rdi, r13
	movsd	QWORD PTR [rax+r11], xmm0
	add	r11, r14
	cmp	r8, rcx
	jle	.L2472
	mov	rax, QWORD PTR 40[rsp]
	mov	QWORD PTR 80[rsp], r10
	xor	r15d, r15d
	xor	r12d, r12d
	mov	QWORD PTR 16[rsp], 0
	movq	xmm4, QWORD PTR .LC18[rip]
	lea	r9, -1[rbp]
	lea	r11, -8[rax]
	mov	rax, rbp
	mov	QWORD PTR 88[rsp], r13
	movsd	xmm5, QWORD PTR .LC179[rip]
	neg	rax
	mov	QWORD PTR 24[rsp], r11
	lea	r14, 0[0+rax*8]
	xor	eax, eax
	mov	QWORD PTR 48[rsp], rcx
	mov	rcx, rax
	.p2align 4,,10
	.p2align 3
.L2495:
	mov	rdi, QWORD PTR 112[rsp]
	mov	rdx, QWORD PTR 48[rsp]
	mov	rax, rcx
	add	rcx, 1
	movsd	xmm3, QWORD PTR [r15+rdi]
	movapd	xmm2, xmm3
	andpd	xmm2, xmm4
	cmp	rcx, rdx
	jg	.L2498
	mov	rdx, QWORD PTR 24[rsp]
	lea	rsi, [rdi+rdx]
	mov	rdx, rcx
	.p2align 4,,10
	.p2align 3
.L2479:
	movsd	xmm1, QWORD PTR [rsi]
	andpd	xmm1, xmm4
	comisd	xmm1, xmm2
	maxsd	xmm1, xmm2
	cmova	rax, rdx
	add	rdx, 1
	movapd	xmm2, xmm1
	add	rsi, r11
	cmp	rbx, rdx
	jne	.L2479
.L2480:
	comisd	xmm5, xmm1
	ja	.L2481
	cmp	r12, rax
	jne	.L2534
.L2482:
.L2488:
.L2489:
	mov	rax, QWORD PTR 16[rsp]
	lea	r13, 0[0+rax*8]
	test	r9, r9
	js	.L2484
.L2486:
	add	rdi, r13
	lea	rdx, 8[r13]
	mov	eax, 1
	movsd	xmm1, QWORD PTR [rdi]
	divsd	xmm1, xmm3
	movsd	QWORD PTR [rdi], xmm1
	.p2align 4,,10
	.p2align 3
.L2492:
	mov	rsi, QWORD PTR 112[rsp]
	add	rax, 1
	add	rsi, rdx
	add	rdx, 8
	movsd	xmm1, QWORD PTR [rsi]
	divsd	xmm1, xmm3
	movsd	QWORD PTR [rsi], xmm1
	cmp	rax, r9
	jle	.L2492
.L2484:
	mov	QWORD PTR 32[rsp], rcx
	mov	r8, r13
	xor	r10d, r10d
	xor	esi, esi
	lea	rdi, 0[0+r12*8]
	.p2align 4,,10
	.p2align 3
.L2491:
	cmp	rsi, r12
	je	.L2493
	mov	rdx, QWORD PTR 112[rsp]
	movsd	xmm3, QWORD PTR [rdi+rdx]
	test	r9, r9
	js	.L2493
	movsd	xmm2, QWORD PTR [rdx+r13]
	lea	rax, 0[0+r10*8]
	mov	QWORD PTR [rsp], rsi
	lea	rcx, [rax+rdx]
	mov	QWORD PTR 8[rsp], rbp
	add	rax, 8
	mov	edx, 1
	mulsd	xmm2, xmm3
	movsd	xmm1, QWORD PTR [rcx]
	subsd	xmm1, xmm2
	movsd	QWORD PTR [rcx], xmm1
	.p2align 4,,10
	.p2align 3
.L2494:
	mov	rsi, QWORD PTR 112[rsp]
	lea	rbp, [r8+rax]
	add	rdx, 1
	movsd	xmm2, QWORD PTR 0[rbp+rsi]
	lea	rcx, [rax+rsi]
	add	rax, 8
	movsd	xmm1, QWORD PTR [rcx]
	mulsd	xmm2, xmm3
	subsd	xmm1, xmm2
	movsd	QWORD PTR [rcx], xmm1
	cmp	rdx, r9
	jle	.L2494
	mov	rsi, QWORD PTR [rsp]
	mov	rbp, QWORD PTR 8[rsp]
.L2493:
	add	rsi, 1
	add	rdi, r11
	add	r10, rbp
	add	r8, r14
	cmp	rsi, rbx
	jne	.L2491
	mov	rax, QWORD PTR 40[rsp]
	mov	rcx, QWORD PTR 32[rsp]
	add	r12, 1
	add	QWORD PTR 16[rsp], rbp
	add	QWORD PTR 24[rsp], rax
	add	r15, rax
	cmp	rcx, rbx
	jne	.L2495
.L2496:
	mov	r10, QWORD PTR 80[rsp]
	mov	rdi, QWORD PTR 56[rsp]
	mov	rdx, rbx
	mov	rsi, rbx
	mov	r13, QWORD PTR 88[rsp]
	movsd	QWORD PTR 8[rsp], xmm0
	mov	QWORD PTR [rsp], r10
	call	MXENSURE2D_
	mov	rdi, rax
	test	rax, rax
	je	.L2500
	mov	rsi, QWORD PTR 72[rsp]
	mov	r10, QWORD PTR [rsp]
	xor	r8d, r8d
	movsd	xmm0, QWORD PTR 8[rsp]
	neg	rsi
.L2501:
	lea	rax, 0[0+r10*8]
	xor	edx, edx
	.p2align 4,,10
	.p2align 3
.L2502:
	mov	rcx, QWORD PTR 112[rsp]
	add	rdx, 1
	movsd	xmm1, QWORD PTR [rcx+rax]
	mov	rcx, QWORD PTR 72[rdi]
	add	rcx, rax
	add	rax, 8
	movsd	QWORD PTR [rcx+rsi], xmm1
	cmp	rdx, rbx
	jne	.L2502
.L2503:
.L2504:
	add	r8, 1
	add	r10, rbp
	sub	rsi, r13
	cmp	r8, rbx
	jne	.L2501
.L2499:
.L2470:
	mov	rdi, QWORD PTR 64[rsp]
	movsd	QWORD PTR [rsp], xmm0
	call	fb_ArrayErase@PLT
	movsd	xmm0, QWORD PTR [rsp]
	jmp	.L2466
	.p2align 4,,10
	.p2align 3
.L2534:
	test	r9, r9
	js	.L2535
	imul	rax, rbp
	mov	rsi, QWORD PTR 16[rsp]
	lea	r13, 0[0+rsi*8]
	movsd	xmm2, QWORD PTR [rdi+rax*8]
	lea	rdx, 0[r13+rdi]
	movsd	xmm1, QWORD PTR [rdx]
	movsd	QWORD PTR [rdx], xmm2
	mov	rdx, QWORD PTR 112[rsp]
	movsd	QWORD PTR [rdx+rax*8], xmm1
	sub	rax, rsi
	lea	rdx, 8[r13]
	mov	esi, 1
	sal	rax, 3
	.p2align 4,,10
	.p2align 3
.L2485:
	mov	r10, QWORD PTR 112[rsp]
	lea	rdi, [rax+rdx]
	add	rsi, 1
	movsd	xmm2, QWORD PTR [rdi+r10]
	lea	r8, [rdx+r10]
	add	rdx, 8
	movsd	xmm1, QWORD PTR [r8]
	movsd	QWORD PTR [r8], xmm2
	mov	r8, QWORD PTR 112[rsp]
	movsd	QWORD PTR [r8+rdi], xmm1
	cmp	rsi, r9
	jle	.L2485
	mov	rdi, QWORD PTR 112[rsp]
	movsd	xmm3, QWORD PTR [r15+rdi]
	jmp	.L2486
.L2498:
	comisd	xmm5, xmm2
	jbe	.L2489
.L2481:
	mov	esi, 24
	lea	rdi, .LC182[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edi, edi
	mov	edx, 1
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	rdi, QWORD PTR 64[rsp]
	call	fb_ArrayErase@PLT
	jmp	.L2473
.L2535:
	mov	rax, QWORD PTR 16[rsp]
	lea	r13, 0[0+rax*8]
	jmp	.L2484
.L2471:
	mov	rdi, QWORD PTR 56[rsp]
	mov	rdx, rbx
	mov	rsi, rbx
	call	MXENSURE2D_
	movsd	xmm0, QWORD PTR .LC19[rip]
	test	rax, rax
	jne	.L2499
.L2500:
	mov	rdi, QWORD PTR 64[rsp]
	call	fb_ArrayErase@PLT
	jmp	.L2473
	.cfi_endproc
.LFE142:
	.size	MXINV_, .-MXINV_
	.section	.rodata.str1.8
	.align 8
.LC183:
	.string	"Invalid vector/matrix in MXSOLVE"
	.align 8
.LC184:
	.string	"MXSOLVE requires a square coefficient matrix A"
	.align 8
.LC185:
	.string	"Type mismatch in MXSOLVE destination"
	.align 8
.LC186:
	.string	"Dimension mismatch in MXSOLVE (size of b must match rows of A)"
	.align 8
.LC187:
	.string	"Singular or inconsistent system in MXSOLVE"
	.text
	.p2align 4
	.globl	MXSOLVE_
	.type	MXSOLVE_, @function
MXSOLVE_:
.LFB143:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	mov	rbx, rsi
	mov	rsi, rdi
	sub	rsp, 200
	.cfi_def_cfa_offset 256
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	QWORD PTR 56[rsp], rdx
	mov	QWORD PTR 104[rsp], 0
	call	ARRAYFIND_
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	rsi, rbx
	mov	r12, rax
	call	ARRAYFIND_
	test	r12, r12
	je	.L2537
	mov	r13, rax
	movzx	eax, BYTE PTR 24[r12]
	neg	al
	sbb	eax, eax
	test	eax, eax
	jne	.L2537
	cmp	QWORD PTR 32[r12], 2
	sete	al
	test	r13, r13
	je	.L2537
	movzx	edi, BYTE PTR 24[r13]
	neg	dil
	sbb	edx, edx
	test	edx, edx
	jne	.L2537
	test	al, al
	je	.L2537
	mov	rax, QWORD PTR 48[r12]
	lea	rbx, 1[rax]
	mov	rax, QWORD PTR 64[r12]
	sub	rbx, QWORD PTR 40[r12]
	add	rax, 1
	sub	rax, QWORD PTR 56[r12]
	cmp	rax, rbx
	jne	.L2619
	mov	rdi, QWORD PTR 48[r13]
	lea	rdx, 1[rdi]
	sub	rdx, QWORD PTR 40[r13]
	cmp	rdx, rax
	setne	al
	xor	edx, edx
	movzx	eax, al
	neg	eax
	cmp	QWORD PTR 32[r13], 1
	setne	dl
	neg	edx
	or	eax, edx
	jne	.L2620
	pxor	xmm0, xmm0
	lea	r15, 1[rbx]
	lea	rdi, 112[rsp]
	xor	r9d, r9d
	movaps	XMMWORD PTR 112[rsp], xmm0
	mov	rax, r15
	sub	rsp, 8
	.cfi_def_cfa_offset 264
	xor	ecx, ecx
	movdqa	xmm0, XMMWORD PTR .LC162[rip]
	imul	rax, rbx
	mov	QWORD PTR 72[rsp], rdi
	mov	esi, 8
	mov	r8d, 1
	mov	edx, -1
	mov	rbp, rbx
	mov	QWORD PTR 184[rsp], 0
	movaps	XMMWORD PTR 136[rsp], xmm0
	movdqa	xmm0, XMMWORD PTR .LC163[rip]
	mov	QWORD PTR 80[rsp], rax
	sub	rax, 1
	movaps	XMMWORD PTR 152[rsp], xmm0
	pxor	xmm0, xmm0
	movaps	XMMWORD PTR 168[rsp], xmm0
	push	rax
	.cfi_def_cfa_offset 272
	xor	eax, eax
	call	fb_ArrayRedimEx@PLT
	pop	rsi
	.cfi_def_cfa_offset 264
	pop	rdi
	.cfi_def_cfa_offset 256
	sub	rbp, 1
	js	.L2544
	mov	QWORD PTR 80[rsp], rbx
	xor	esi, esi
	xor	r9d, r9d
	xor	r8d, r8d
	xor	edi, edi
	.p2align 4,,10
	.p2align 3
.L2545:
	lea	rax, 0[0+r8*8]
	xor	ecx, ecx
	.p2align 4,,10
	.p2align 3
.L2546:
	mov	rdx, QWORD PTR 72[r12]
	add	rcx, 1
	movsd	xmm0, QWORD PTR [rdx+rax]
	lea	rdx, [rsi+rax]
	add	rdx, QWORD PTR 112[rsp]
	add	rax, 8
	movsd	QWORD PTR [rdx], xmm0
	cmp	rcx, rbp
	jle	.L2546
.L2547:
	mov	rax, QWORD PTR 72[r13]
	lea	rdx, [r9+rbx]
	add	r8, rbx
	add	r9, r15
	add	rsi, 8
	movsd	xmm0, QWORD PTR [rax+rdi*8]
	mov	rax, QWORD PTR 112[rsp]
	add	rdi, 1
	movsd	QWORD PTR [rax+rdx*8], xmm0
	cmp	rdi, rbp
	jle	.L2545
	lea	rax, 2[rbx]
	xor	r9d, r9d
	mov	rdx, QWORD PTR 112[rsp]
	xor	r12d, r12d
	lea	rsi, 0[0+rax*8]
	mov	QWORD PTR 88[rsp], rax
	mov	rax, r15
	movq	xmm3, QWORD PTR .LC18[rip]
	neg	rax
	lea	rdi, -8[rsi]
	mov	QWORD PTR 48[rsp], rbp
	xor	r10d, r10d
	movsd	xmm4, QWORD PTR .LC179[rip]
	mov	rcx, rdi
	mov	rbp, rsi
	lea	r14, 0[0+rax*8]
	mov	r11d, 2
	mov	rax, r15
	mov	r13d, 8
	mov	r15, r9
	.p2align 4,,10
	.p2align 3
.L2561:
	movsd	xmm2, QWORD PTR [r12+rdx]
	mov	r9, QWORD PTR 48[rsp]
	lea	rsi, 1[r10]
	mov	QWORD PTR 24[rsp], rsi
	movapd	xmm1, xmm2
	andpd	xmm1, xmm3
	cmp	rsi, r9
	jg	.L2565
	lea	r8, [rdx+rcx]
	mov	r9, r10
	.p2align 4,,10
	.p2align 3
.L2551:
	movsd	xmm0, QWORD PTR [r8]
	andpd	xmm0, xmm3
	comisd	xmm0, xmm1
	maxsd	xmm0, xmm1
	cmova	r9, rsi
	add	rsi, 1
	movapd	xmm1, xmm0
	add	r8, rdi
	cmp	rsi, rbx
	jne	.L2551
.L2552:
	comisd	xmm4, xmm0
	ja	.L2553
	cmp	r10, r9
	jne	.L2621
.L2554:
	cmp	QWORD PTR 24[rsp], rbx
	je	.L2562
	jg	.L2556
.L2573:
	mov	QWORD PTR 32[rsp], rax
	mov	r8, QWORD PTR 24[rsp]
	mov	r9, r14
	mov	rsi, rcx
	mov	QWORD PTR 40[rsp], rcx
	lea	r10, 8[rcx]
	.p2align 4,,10
	.p2align 3
.L2560:
	movsd	xmm1, QWORD PTR 0[r13+rdx]
	movsd	xmm2, QWORD PTR [rsi+rdx]
	lea	rax, [r10+rdx]
	divsd	xmm2, QWORD PTR [r12+rdx]
	movsd	xmm0, QWORD PTR [rax]
	mov	rdx, r11
	mulsd	xmm1, xmm2
	subsd	xmm0, xmm1
	movsd	QWORD PTR [rax], xmm0
	lea	rax, 16[rsi]
	cmp	r11, rbx
	jg	.L2564
	mov	QWORD PTR 8[rsp], r8
	mov	QWORD PTR 16[rsp], r11
	.p2align 4,,10
	.p2align 3
.L2559:
	mov	r8, QWORD PTR 112[rsp]
	lea	r11, [r9+rax]
	add	rdx, 1
	movsd	xmm1, QWORD PTR [r11+r8]
	lea	rcx, [rax+r8]
	add	rax, 8
	movsd	xmm0, QWORD PTR [rcx]
	mulsd	xmm1, xmm2
	subsd	xmm0, xmm1
	movsd	QWORD PTR [rcx], xmm0
	cmp	rdx, rbx
	jle	.L2559
	mov	r8, QWORD PTR 8[rsp]
	mov	r11, QWORD PTR 16[rsp]
.L2564:
	add	r8, 1
	add	rsi, rdi
	add	r10, rdi
	add	r9, r14
	cmp	r8, rbx
	je	.L2622
	mov	rdx, QWORD PTR 112[rsp]
	jmp	.L2560
.L2537:
	mov	esi, 32
	lea	rdi, .LC183[rip]
.L2616:
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
.L2543:
	pxor	xmm0, xmm0
.L2536:
	add	rsp, 200
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
.L2619:
	.cfi_restore_state
	mov	esi, 46
	lea	rdi, .LC184[rip]
	jmp	.L2616
.L2620:
	mov	esi, 62
	lea	rdi, .LC186[rip]
	jmp	.L2616
	.p2align 4,,10
	.p2align 3
.L2622:
	mov	rax, QWORD PTR 32[rsp]
	mov	rcx, QWORD PTR 40[rsp]
.L2618:
	mov	rdx, QWORD PTR 112[rsp]
.L2556:
	mov	r10, QWORD PTR 24[rsp]
	add	r12, rbp
	add	r13, rbp
	add	r15, rax
	add	rcx, rbp
	add	r11, 1
	jmp	.L2561
.L2621:
	cmp	r10, rbx
	jg	.L2554
	imul	r9, rax
	add	r10, r9
	movsd	xmm0, QWORD PTR [rdx+r10*8]
	movsd	QWORD PTR -8[rdx+r13], xmm0
	mov	rdx, QWORD PTR 112[rsp]
	movsd	QWORD PTR [rdx+r10*8], xmm2
	cmp	QWORD PTR 24[rsp], rbx
	jg	.L2618
	mov	QWORD PTR 8[rsp], rax
	sub	r9, r15
	mov	r8, QWORD PTR 24[rsp]
	mov	rsi, r13
	lea	rdx, 0[0+r9*8]
	.p2align 4,,10
	.p2align 3
.L2557:
	mov	r10, QWORD PTR 112[rsp]
	lea	rax, [rdx+rsi]
	add	r8, 1
	movsd	xmm1, QWORD PTR [rax+r10]
	lea	r9, [rsi+r10]
	add	rsi, 8
	movsd	xmm0, QWORD PTR [r9]
	movsd	QWORD PTR [r9], xmm1
	mov	r9, QWORD PTR 112[rsp]
	movsd	QWORD PTR [r9+rax], xmm0
	cmp	r8, rbx
	jle	.L2557
	mov	rax, QWORD PTR 8[rsp]
	cmp	QWORD PTR 24[rsp], rbx
	je	.L2562
	mov	rdx, QWORD PTR 112[rsp]
	jmp	.L2573
.L2565:
	comisd	xmm4, xmm1
	jbe	.L2554
.L2553:
	mov	esi, 42
	lea	rdi, .LC187[rip]
.L2617:
	call	fb_StrAllocTempDescZEx@PLT
	xor	edi, edi
	mov	edx, 1
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	rdi, QWORD PTR 64[rsp]
	call	fb_ArrayErase@PLT
	jmp	.L2543
.L2562:
	mov	rbp, QWORD PTR 48[rsp]
	sub	rsp, 8
	.cfi_def_cfa_offset 264
	xor	ecx, ecx
	mov	edx, 1
	push	0
	.cfi_def_cfa_offset 272
	mov	r13, QWORD PTR 72[rsp]
	xor	r9d, r9d
	mov	r15, rax
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	r8, rbp
	mov	rsi, r13
	call	ARRAYCREATE_
	pop	rdx
	.cfi_def_cfa_offset 264
	pop	rcx
	.cfi_def_cfa_offset 256
	test	al, al
	je	.L2544
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	rsi, r13
	call	ARRAYFIND_
	mov	r13, rax
	test	rax, rax
	je	.L2544
	mov	r11, QWORD PTR 88[rsp]
	mov	rdx, r15
	lea	rdi, -8[r14]
	xor	r10d, r10d
	mov	rcx, QWORD PTR 72[rsp]
	not	rdx
	mov	QWORD PTR 8[rsp], rdi
	imul	r11, rbp
	mov	QWORD PTR 24[rsp], r13
	mov	r9, QWORD PTR 80[rsp]
	lea	rdi, 0[0+rdx*8]
	sub	rcx, r15
	mov	QWORD PTR 16[rsp], rdi
	lea	rax, [rcx+rbx]
	lea	rbx, 0[rbp+rcx]
	sal	rax, 3
	sal	r11, 3
	sal	rbx, 3
.L2566:
	mov	rsi, QWORD PTR 112[rsp]
	mov	rdi, QWORD PTR 24[rsp]
	mov	rdx, r9
	movsd	xmm0, QWORD PTR [rax+rsi]
	mov	rdi, QWORD PTR 72[rdi]
	cmp	r9, rbp
	jg	.L2570
	cmp	r10, 1
	je	.L2567
	mov	r8, r10
	lea	r13, [rsi+rbx]
	lea	r12, [rdi+r9*8]
	shr	r8
	lea	rdx, 8[r13]
	sub	r12, r13
	sal	r8, 4
	add	r8, rdx
	.p2align 4,,10
	.p2align 3
.L2568:
	movupd	xmm1, XMMWORD PTR -8[r12+rdx]
	movupd	xmm5, XMMWORD PTR [rdx]
	add	rdx, 16
	mulpd	xmm1, xmm5
	subsd	xmm0, xmm1
	unpckhpd	xmm1, xmm1
	subsd	xmm0, xmm1
	cmp	rdx, r8
	jne	.L2568
	test	r10b, 1
	je	.L2570
	mov	rdx, r10
	and	rdx, -2
	add	rdx, r9
.L2567:
	lea	r8, [rcx+rdx]
	movsd	xmm1, QWORD PTR [rsi+r8*8]
	mulsd	xmm1, QWORD PTR [rdi+rdx*8]
	subsd	xmm0, xmm1
.L2570:
	divsd	xmm0, QWORD PTR [r11+rsi]
	add	r10, 1
	add	rax, r14
	sub	rcx, r15
	movsd	QWORD PTR -8[rdi+r9*8], xmm0
	mov	rdi, QWORD PTR 8[rsp]
	add	r11, rdi
	mov	rdi, QWORD PTR 16[rsp]
	add	rbx, rdi
	sub	r9, 1
	jne	.L2566
.L2571:
.L2540:
	mov	rdi, QWORD PTR 64[rsp]
	call	fb_ArrayErase@PLT
	movsd	xmm0, QWORD PTR .LC19[rip]
	jmp	.L2536
.L2544:
	mov	esi, 36
	lea	rdi, .LC185[rip]
	jmp	.L2617
	.cfi_endproc
.LFE143:
	.size	MXSOLVE_, .-MXSOLVE_
	.section	.rodata.str1.8
	.align 8
.LC188:
	.string	"Invalid 2D numeric matrix in MXLU"
	.align 8
.LC189:
	.string	"Matrix must be square for MXLU"
	.align 8
.LC190:
	.string	"Zero pivot encountered in MXLU"
	.text
	.p2align 4
	.globl	MXLU_
	.type	MXLU_, @function
MXLU_:
.LFB144:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	mov	rbp, rdx
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	mov	rbx, rsi
	mov	rsi, rdi
	sub	rsp, 312
	.cfi_def_cfa_offset 368
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	QWORD PTR 136[rsp], 0
	call	ARRAYFIND_
	test	rax, rax
	je	.L2624
	mov	r12, rax
	movzx	eax, BYTE PTR 24[rax]
	neg	al
	sbb	eax, eax
	test	eax, eax
	je	.L2685
.L2624:
	mov	esi, 33
	lea	rdi, .LC188[rip]
.L2684:
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
.L2627:
	pxor	xmm0, xmm0
.L2656:
.L2623:
	add	rsp, 312
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
.L2685:
	.cfi_restore_state
	cmp	QWORD PTR 32[r12], 2
	jne	.L2624
	mov	rax, QWORD PTR 48[r12]
	add	rax, 1
	sub	rax, QWORD PTR 40[r12]
	mov	QWORD PTR 16[rsp], rax
	mov	rdi, rax
	mov	rax, QWORD PTR 64[r12]
	add	rax, 1
	sub	rax, QWORD PTR 56[r12]
	cmp	rdi, rax
	je	.L2686
	mov	esi, 30
	lea	rdi, .LC189[rip]
	jmp	.L2684
.L2686:
	mov	r15, rdi
	movdqa	xmm2, XMMWORD PTR .LC162[rip]
	xor	r9d, r9d
	xor	ecx, ecx
	mov	rax, r15
	pxor	xmm3, xmm3
	pxor	xmm0, xmm0
	mov	edx, -1
	imul	rax, r15
	movdqa	xmm1, XMMWORD PTR .LC163[rip]
	lea	rdi, 144[rsp]
	movaps	XMMWORD PTR 144[rsp], xmm3
	mov	QWORD PTR 96[rsp], rdi
	sub	rsp, 8
	.cfi_def_cfa_offset 376
	mov	r8d, 1
	mov	esi, 8
	movaps	XMMWORD PTR 168[rsp], xmm2
	lea	r10, -1[rax]
	xor	eax, eax
	movaps	XMMWORD PTR 184[rsp], xmm1
	movaps	XMMWORD PTR 200[rsp], xmm0
	mov	QWORD PTR 216[rsp], 0
	push	r10
	.cfi_def_cfa_offset 384
	mov	QWORD PTR 24[rsp], r10
	call	fb_ArrayRedimEx@PLT
	mov	r10, QWORD PTR 24[rsp]
	pxor	xmm3, xmm3
	xor	ecx, ecx
	pxor	xmm0, xmm0
	xor	r9d, r9d
	mov	edx, -1
	xor	eax, eax
	mov	r8d, 1
	mov	esi, 8
	mov	QWORD PTR [rsp], r10
	movdqa	xmm2, XMMWORD PTR .LC162[rip]
	movdqa	xmm1, XMMWORD PTR .LC163[rip]
	lea	rdi, 240[rsp]
	mov	QWORD PTR 24[rsp], r10
	mov	QWORD PTR 104[rsp], rdi
	mov	QWORD PTR 304[rsp], 0
	movaps	XMMWORD PTR 240[rsp], xmm3
	movaps	XMMWORD PTR 256[rsp], xmm2
	movaps	XMMWORD PTR 272[rsp], xmm1
	movaps	XMMWORD PTR 288[rsp], xmm0
	call	fb_ArrayRedimEx@PLT
	mov	rdi, r15
	sub	r15, 1
	pop	rax
	.cfi_def_cfa_offset 376
	mov	rax, r15
	pop	rdx
	.cfi_def_cfa_offset 368
	mov	r10, QWORD PTR 8[rsp]
	js	.L2628
	mov	r15, rdi
	lea	rdi, 8[0+rdi*8]
	xor	edx, edx
	xor	ecx, ecx
	lea	r14, 0[0+r15*8]
	mov	QWORD PTR 64[rsp], rdi
	mov	r13, r15
	movq	xmm4, QWORD PTR .LC18[rip]
	mov	QWORD PTR 48[rsp], r14
	sal	r13, 4
	movsd	xmm3, QWORD PTR .LC179[rip]
	mov	r15, -1
	mov	QWORD PTR 104[rsp], r10
	movsd	xmm5, QWORD PTR .LC19[rip]
	mov	QWORD PTR 56[rsp], 0
	mov	QWORD PTR 8[rsp], 0
	mov	QWORD PTR 112[rsp], rbx
	mov	QWORD PTR 120[rsp], rbp
	mov	rbp, rax
	.p2align 4,,10
	.p2align 3
.L2629:
	cmp	rbp, rcx
	jl	.L2651
	cmp	r15, 4
	jbe	.L2652
	movabs	rax, -9223372036854775808
	cmp	rcx, rax
	jne	.L2687
.L2652:
	mov	rdi, QWORD PTR 56[rsp]
	lea	r10, 0[0+rdx*8]
	mov	r8, rcx
	.p2align 4,,10
	.p2align 3
.L2637:
	mov	r11, QWORD PTR 224[rsp]
	test	r15, r15
	js	.L2658
	mov	r9, QWORD PTR 144[rsp]
	lea	rsi, [r11+r8*8]
	pxor	xmm1, xmm1
	xor	eax, eax
	add	r9, r10
	.p2align 4,,10
	.p2align 3
.L2636:
	movsd	xmm0, QWORD PTR [rsi]
	mulsd	xmm0, QWORD PTR [r9]
	add	rax, 1
	add	rsi, r14
	add	r9, 8
	addsd	xmm1, xmm0
	cmp	rax, r15
	jle	.L2636
.L2635:
	mov	rax, QWORD PTR 72[r12]
	add	r8, 1
	movsd	xmm0, QWORD PTR [rax+rdi]
	add	rdi, 8
	subsd	xmm0, xmm1
	movsd	QWORD PTR -8[rdi+r11], xmm0
	cmp	r8, rbp
	jle	.L2637
.L2651:
	mov	rax, QWORD PTR 224[rsp]
	mov	rbx, QWORD PTR 8[rsp]
	movsd	xmm0, QWORD PTR [rax+rbx]
	andpd	xmm0, xmm4
	comisd	xmm3, xmm0
	ja	.L2639
	mov	rax, QWORD PTR 144[rsp]
	movsd	QWORD PTR [rax+rbx], xmm5
	lea	rax, 1[rcx]
	mov	r9, rax
	cmp	rax, rbp
	jg	.L2681
	cmp	r15, 4
	jbe	.L2640
	movabs	rbx, -9223372036854775808
	cmp	rcx, rbx
	jne	.L2688
.L2640:
	mov	rbx, QWORD PTR 16[rsp]
	mov	rsi, QWORD PTR 48[rsp]
	mov	QWORD PTR 32[rsp], rax
	lea	r11, 0[0+rcx*8]
	mov	QWORD PTR 24[rsp], r13
	mov	r13, QWORD PTR 8[rsp]
	add	rdx, rbx
	mov	QWORD PTR 40[rsp], rdx
	mov	rdi, rdx
	.p2align 4,,10
	.p2align 3
.L2649:
	mov	r8, QWORD PTR 144[rsp]
	mov	r10, QWORD PTR 224[rsp]
	test	r15, r15
	js	.L2659
	lea	rcx, [r8+rdi*8]
	lea	rdx, [r10+r11]
	pxor	xmm1, xmm1
	xor	eax, eax
	.p2align 4,,10
	.p2align 3
.L2648:
	movsd	xmm0, QWORD PTR [rdx]
	mulsd	xmm0, QWORD PTR [rcx]
	add	rax, 1
	add	rcx, 8
	add	rdx, r14
	addsd	xmm1, xmm0
	cmp	rax, r15
	jle	.L2648
.L2647:
	mov	rax, QWORD PTR 72[r12]
	add	r9, 1
	add	rdi, rbx
	movsd	xmm0, QWORD PTR [rax+rsi]
	subsd	xmm0, xmm1
	divsd	xmm0, QWORD PTR 0[r13+r10]
	movsd	QWORD PTR [rsi+r8], xmm0
	add	rsi, r14
	cmp	rbp, r9
	jge	.L2649
	mov	r13, QWORD PTR 24[rsp]
	mov	rax, QWORD PTR 32[rsp]
	mov	rdx, QWORD PTR 40[rsp]
.L2646:
	mov	rbx, QWORD PTR 64[rsp]
	add	r15, 1
	add	QWORD PTR 8[rsp], rbx
	mov	rcx, rax
	add	QWORD PTR 48[rsp], rbx
	add	QWORD PTR 56[rsp], rbx
	jmp	.L2629
.L2658:
	pxor	xmm1, xmm1
	jmp	.L2635
.L2659:
	pxor	xmm1, xmm1
	jmp	.L2647
.L2687:
	mov	r9, rcx
	mov	QWORD PTR 40[rsp], rcx
	mov	r11, rcx
	mov	rbx, QWORD PTR 56[rsp]
	and	r9, -2
	mov	QWORD PTR 72[rsp], rdx
	shr	r11
	mov	rsi, rcx
	lea	rax, 0[0+rdx*8]
	lea	r10, [rdx+r9]
	mov	QWORD PTR 24[rsp], rax
	mov	rax, QWORD PTR 16[rsp]
	sal	r10, 3
	imul	r9, rax
	mov	rax, rcx
	and	eax, 1
	mov	QWORD PTR 32[rsp], rax
	.p2align 4,,10
	.p2align 3
.L2633:
	mov	rdi, QWORD PTR 224[rsp]
	pxor	xmm1, xmm1
	test	r15, r15
	js	.L2632
	mov	rax, QWORD PTR 24[rsp]
	mov	r8, QWORD PTR 144[rsp]
	xor	edx, edx
	pxor	xmm1, xmm1
	lea	rcx, [r8+rax]
	lea	rax, [rdi+rsi*8]
	.p2align 4,,10
	.p2align 3
.L2630:
	movsd	xmm0, QWORD PTR [rax]
	movupd	xmm6, XMMWORD PTR [rcx]
	add	rdx, 1
	add	rcx, 16
	movhpd	xmm0, QWORD PTR [rax+r14]
	add	rax, r13
	mulpd	xmm0, xmm6
	addsd	xmm1, xmm0
	unpckhpd	xmm0, xmm0
	addsd	xmm1, xmm0
	cmp	r11, rdx
	jne	.L2630
	cmp	QWORD PTR 32[rsp], 0
	je	.L2632
	lea	rax, [r9+rsi]
	movsd	xmm0, QWORD PTR [rdi+rax*8]
	mulsd	xmm0, QWORD PTR [r8+r10]
	addsd	xmm1, xmm0
.L2632:
	mov	rax, QWORD PTR 72[r12]
	add	rsi, 1
	movsd	xmm0, QWORD PTR [rax+rbx]
	add	rbx, 8
	subsd	xmm0, xmm1
	movsd	QWORD PTR -8[rbx+rdi], xmm0
	cmp	rsi, rbp
	jle	.L2633
	mov	rcx, QWORD PTR 40[rsp]
	mov	rdx, QWORD PTR 72[rsp]
	jmp	.L2651
.L2688:
	lea	r11, 0[0+rcx*8]
	mov	rdi, QWORD PTR 16[rsp]
	mov	rbx, rcx
	mov	QWORD PTR 72[rsp], rax
	mov	QWORD PTR 32[rsp], r11
	mov	r11, rcx
	shr	rbx
	and	r11, -2
	add	rdx, rdi
	mov	QWORD PTR 24[rsp], rbp
	imul	rdi, r11
	mov	QWORD PTR 80[rsp], rdx
	mov	rsi, rdx
	mov	r10, rdi
	mov	rdi, QWORD PTR 48[rsp]
	add	r10, rcx
	and	ecx, 1
	mov	QWORD PTR 40[rsp], rcx
	sal	r10, 3
	mov	rbp, rdi
	.p2align 4,,10
	.p2align 3
.L2645:
	mov	rdi, QWORD PTR 144[rsp]
	mov	r8, QWORD PTR 224[rsp]
	pxor	xmm1, xmm1
	test	r15, r15
	js	.L2644
	mov	rax, QWORD PTR 32[rsp]
	lea	rcx, [rdi+rsi*8]
	xor	edx, edx
	pxor	xmm1, xmm1
	add	rax, r8
	.p2align 4,,10
	.p2align 3
.L2642:
	movsd	xmm0, QWORD PTR [rax]
	movupd	xmm7, XMMWORD PTR [rcx]
	add	rdx, 1
	add	rcx, 16
	movhpd	xmm0, QWORD PTR [rax+r14]
	add	rax, r13
	mulpd	xmm0, xmm7
	addsd	xmm1, xmm0
	unpckhpd	xmm0, xmm0
	addsd	xmm1, xmm0
	cmp	rdx, rbx
	jne	.L2642
	cmp	QWORD PTR 40[rsp], 0
	je	.L2644
	lea	rax, [r11+rsi]
	movsd	xmm0, QWORD PTR [rdi+rax*8]
	mulsd	xmm0, QWORD PTR [r10+r8]
	addsd	xmm1, xmm0
.L2644:
	mov	rax, QWORD PTR 72[r12]
	add	r9, 1
	movsd	xmm0, QWORD PTR [rax+rbp]
	mov	rax, QWORD PTR 8[rsp]
	subsd	xmm0, xmm1
	divsd	xmm0, QWORD PTR [rax+r8]
	mov	rax, QWORD PTR 16[rsp]
	movsd	QWORD PTR 0[rbp+rdi], xmm0
	add	rbp, r14
	add	rsi, rax
	mov	rax, QWORD PTR 24[rsp]
	cmp	r9, rax
	jle	.L2645
	mov	rbp, rax
	mov	rdx, QWORD PTR 80[rsp]
	mov	rax, QWORD PTR 72[rsp]
	jmp	.L2646
.L2681:
	mov	r10, QWORD PTR 104[rsp]
	mov	rbx, QWORD PTR 112[rsp]
	mov	rbp, QWORD PTR 120[rsp]
.L2628:
	mov	r15, QWORD PTR 16[rsp]
	mov	rdi, rbx
	mov	QWORD PTR 8[rsp], r10
	mov	rdx, r15
	mov	rsi, r15
	call	MXENSURE2D_
	mov	rdx, r15
	mov	rsi, r15
	mov	rdi, rbp
	mov	rbx, rax
	call	MXENSURE2D_
	cmp	rbx, 1
	mov	r10, QWORD PTR 8[rsp]
	mov	rcx, rax
	sbb	eax, eax
	cmp	rcx, 1
	sbb	edx, edx
	or	eax, edx
	jne	.L2689
	xor	eax, eax
	xor	edx, edx
	test	r10, r10
	js	.L2657
.L2655:
	mov	rsi, QWORD PTR 144[rsp]
	add	rdx, 1
	movsd	xmm0, QWORD PTR [rsi+rax]
	mov	rsi, QWORD PTR 72[rbx]
	movsd	QWORD PTR [rsi+rax], xmm0
	mov	rsi, QWORD PTR 224[rsp]
	movsd	xmm0, QWORD PTR [rsi+rax]
	mov	rsi, QWORD PTR 72[rcx]
	movsd	QWORD PTR [rsi+rax], xmm0
	add	rax, 8
	cmp	r10, rdx
	jge	.L2655
.L2657:
	mov	rdi, QWORD PTR 88[rsp]
	call	fb_ArrayErase@PLT
	mov	rdi, QWORD PTR 96[rsp]
	call	fb_ArrayErase@PLT
	movsd	xmm0, QWORD PTR .LC19[rip]
	jmp	.L2623
.L2639:
	mov	esi, 30
	lea	rdi, .LC190[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	rdi, QWORD PTR 88[rsp]
	call	fb_ArrayErase@PLT
	mov	rdi, QWORD PTR 96[rsp]
	call	fb_ArrayErase@PLT
	jmp	.L2627
.L2689:
	mov	rdi, QWORD PTR 88[rsp]
	call	fb_ArrayErase@PLT
	mov	rdi, QWORD PTR 96[rsp]
	call	fb_ArrayErase@PLT
	jmp	.L2627
	.cfi_endproc
.LFE144:
	.size	MXLU_, .-MXLU_
	.section	.rodata.str1.8
	.align 8
.LC191:
	.string	"Invalid 2D numeric matrix in MXQR"
	.section	.rodata.str1.1
.LC192:
	.string	"MXQR requires rows >= columns"
	.section	.rodata.str1.8
	.align 8
.LC193:
	.string	"Linearly dependent columns in MXQR"
	.text
	.p2align 4
	.globl	MXQR_
	.type	MXQR_, @function
MXQR_:
.LFB145:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 248
	.cfi_def_cfa_offset 304
	mov	QWORD PTR 24[rsp], rsi
	mov	rsi, rdi
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	QWORD PTR 32[rsp], rdx
	mov	QWORD PTR 72[rsp], 0
	call	ARRAYFIND_
	test	rax, rax
	je	.L2691
	mov	rbp, rax
	movzx	eax, BYTE PTR 24[rax]
	neg	al
	sbb	eax, eax
	test	eax, eax
	je	.L2741
.L2691:
	mov	esi, 33
	lea	rdi, .LC191[rip]
.L2740:
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
.L2694:
	pxor	xmm0, xmm0
.L2715:
.L2690:
	add	rsp, 248
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
.L2741:
	.cfi_restore_state
	cmp	QWORD PTR 32[rbp], 2
	jne	.L2691
	mov	rax, QWORD PTR 48[rbp]
	lea	rbx, 1[rax]
	mov	rax, QWORD PTR 64[rbp]
	sub	rbx, QWORD PTR 40[rbp]
	add	rax, 1
	sub	rax, QWORD PTR 56[rbp]
	mov	r15, rax
	cmp	rbx, rax
	jl	.L2742
	mov	rax, rbx
	movdqa	xmm2, XMMWORD PTR .LC162[rip]
	xor	r9d, r9d
	xor	ecx, ecx
	imul	rax, r15
	movdqa	xmm1, XMMWORD PTR .LC163[rip]
	pxor	xmm3, xmm3
	pxor	xmm0, xmm0
	lea	rdi, 80[rsp]
	movaps	XMMWORD PTR 80[rsp], xmm3
	sub	rsp, 8
	.cfi_def_cfa_offset 312
	mov	r8d, 1
	movaps	XMMWORD PTR 104[rsp], xmm2
	mov	edx, -1
	mov	esi, 8
	lea	r14, -1[rax]
	movaps	XMMWORD PTR 120[rsp], xmm1
	xor	eax, eax
	movaps	XMMWORD PTR 136[rsp], xmm0
	mov	QWORD PTR 56[rsp], rdi
	mov	QWORD PTR 152[rsp], 0
	push	r14
	.cfi_def_cfa_offset 320
	call	fb_ArrayRedimEx@PLT
	mov	rax, r15
	pxor	xmm3, xmm3
	pxor	xmm0, xmm0
	imul	rax, r15
	xor	r9d, r9d
	xor	ecx, ecx
	mov	edx, -1
	movdqa	xmm2, XMMWORD PTR .LC162[rip]
	movdqa	xmm1, XMMWORD PTR .LC163[rip]
	mov	esi, 8
	lea	rdi, 176[rsp]
	mov	r8d, 1
	mov	QWORD PTR 56[rsp], rdi
	lea	r10, -1[rax]
	xor	eax, eax
	mov	QWORD PTR 240[rsp], 0
	mov	QWORD PTR [rsp], r10
	mov	QWORD PTR 16[rsp], r10
	movaps	XMMWORD PTR 176[rsp], xmm3
	movaps	XMMWORD PTR 192[rsp], xmm2
	movaps	XMMWORD PTR 208[rsp], xmm1
	movaps	XMMWORD PTR 224[rsp], xmm0
	call	fb_ArrayRedimEx@PLT
	pop	rax
	.cfi_def_cfa_offset 312
	xor	eax, eax
	pop	rdx
	.cfi_def_cfa_offset 304
	xor	edx, edx
	test	r14, r14
	mov	r10, QWORD PTR [rsp]
	js	.L2698
	.p2align 4,,10
	.p2align 3
.L2695:
	mov	rcx, QWORD PTR 72[rbp]
	add	rdx, 1
	movsd	xmm0, QWORD PTR [rcx+rax]
	mov	rcx, QWORD PTR 80[rsp]
	movsd	QWORD PTR [rcx+rax], xmm0
	add	rax, 8
	cmp	r14, rdx
	jge	.L2695
.L2698:
	mov	rbp, r15
	sub	rbp, 1
	js	.L2697
	mov	rdx, rbx
	sub	rdx, 1
	js	.L2699
	mov	QWORD PTR 56[rsp], r14
	xor	esi, esi
	xor	r12d, r12d
	xor	r13d, r13d
	movsd	xmm3, QWORD PTR .LC179[rip]
	lea	rax, 8[0+r15*8]
	mov	r8, r10
	mov	rcx, r15
	lea	rdi, 0[0+r15*8]
	.p2align 4,,10
	.p2align 3
.L2711:
	mov	r10, QWORD PTR 80[rsp]
	lea	r15, 0[0+rsi*8]
	pxor	xmm1, xmm1
	xor	r9d, r9d
	add	r10, r15
	.p2align 4,,10
	.p2align 3
.L2700:
	movsd	xmm0, QWORD PTR [r10]
	add	r9, 1
	add	r10, rdi
	mulsd	xmm0, xmm0
	addsd	xmm1, xmm0
	cmp	r9, rdx
	jle	.L2700
.L2701:
	sqrtsd	xmm1, xmm1
	comisd	xmm3, xmm1
	ja	.L2699
	mov	r9, QWORD PTR 160[rsp]
	mov	r10, r15
	movsd	QWORD PTR [r9+r13], xmm1
	xor	r9d, r9d
	.p2align 4,,10
	.p2align 3
.L2702:
	mov	r11, QWORD PTR 80[rsp]
	add	r9, 1
	add	r11, r10
	add	r10, rdi
	movsd	xmm0, QWORD PTR [r11]
	divsd	xmm0, xmm1
	movsd	QWORD PTR [r11], xmm0
	cmp	r9, rbx
	jne	.L2702
.L2703:
	add	rsi, 1
	mov	r14, rsi
	cmp	rsi, rbp
	jg	.L2743
	mov	QWORD PTR 16[rsp], rax
	mov	r11d, 8
	mov	r10, -8
	mov	QWORD PTR 8[rsp], r13
	mov	r13, r8
	.p2align 4,,10
	.p2align 3
.L2704:
	mov	r8, QWORD PTR 80[rsp]
	xor	r9d, r9d
	pxor	xmm1, xmm1
	add	r8, r15
	.p2align 4,,10
	.p2align 3
.L2705:
	movsd	xmm0, QWORD PTR [r8+r11]
	mulsd	xmm0, QWORD PTR [r8]
	add	r9, 1
	add	r8, rdi
	addsd	xmm1, xmm0
	cmp	r9, rbx
	jne	.L2705
.L2706:
	mov	r8, QWORD PTR 160[rsp]
	mov	r9, r12
	mov	QWORD PTR [rsp], r13
	sub	r9, r10
	movsd	QWORD PTR [r9+r8], xmm1
	lea	r8, 0[0+r14*8]
	xor	r9d, r9d
	.p2align 4,,10
	.p2align 3
.L2707:
	mov	rax, QWORD PTR 80[rsp]
	add	r9, 1
	lea	r13, [r8+rax]
	add	rax, r10
	movsd	xmm2, QWORD PTR [rax+r8]
	movsd	xmm0, QWORD PTR 0[r13]
	add	r8, rdi
	mulsd	xmm2, xmm1
	subsd	xmm0, xmm2
	movsd	QWORD PTR 0[r13], xmm0
	cmp	r9, rbx
	jne	.L2707
.L2708:
.L2709:
	add	r14, 1
	mov	r13, QWORD PTR [rsp]
	sub	r10, 8
	add	r11, 8
	cmp	r14, rbp
	jle	.L2704
	mov	rax, QWORD PTR 16[rsp]
	mov	r8, r13
	mov	r13, QWORD PTR 8[rsp]
	add	r12, rax
	add	r13, rax
	jmp	.L2711
.L2742:
	mov	esi, 29
	lea	rdi, .LC192[rip]
	jmp	.L2740
.L2743:
	mov	r14, QWORD PTR 56[rsp]
	mov	r10, r8
	mov	r15, rcx
.L2697:
	mov	rdi, QWORD PTR 24[rsp]
	mov	rsi, rbx
	mov	rdx, r15
	mov	QWORD PTR [rsp], r10
	call	MXENSURE2D_
	mov	rdi, QWORD PTR 32[rsp]
	mov	rdx, r15
	mov	rsi, r15
	mov	rbx, rax
	call	MXENSURE2D_
	cmp	rbx, 1
	mov	r10, QWORD PTR [rsp]
	mov	rcx, rax
	sbb	eax, eax
	cmp	rcx, 1
	sbb	edx, edx
	or	eax, edx
	jne	.L2744
	xor	eax, eax
	xor	edx, edx
	test	r14, r14
	js	.L2716
.L2713:
	mov	rsi, QWORD PTR 80[rsp]
	add	rdx, 1
	movsd	xmm0, QWORD PTR [rsi+rax]
	mov	rsi, QWORD PTR 72[rbx]
	movsd	QWORD PTR [rsi+rax], xmm0
	add	rax, 8
	cmp	r14, rdx
	jge	.L2713
.L2716:
	xor	eax, eax
	xor	edx, edx
	test	r10, r10
	js	.L2717
.L2714:
	mov	rsi, QWORD PTR 160[rsp]
	add	rdx, 1
	movsd	xmm0, QWORD PTR [rsi+rax]
	mov	rsi, QWORD PTR 72[rcx]
	movsd	QWORD PTR [rsi+rax], xmm0
	add	rax, 8
	cmp	r10, rdx
	jge	.L2714
.L2717:
	mov	rdi, QWORD PTR 40[rsp]
	call	fb_ArrayErase@PLT
	mov	rdi, QWORD PTR 48[rsp]
	call	fb_ArrayErase@PLT
	movsd	xmm0, QWORD PTR .LC19[rip]
	jmp	.L2690
.L2699:
	mov	esi, 34
	lea	rdi, .LC193[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	rdi, QWORD PTR 40[rsp]
	call	fb_ArrayErase@PLT
	mov	rdi, QWORD PTR 48[rsp]
	call	fb_ArrayErase@PLT
	jmp	.L2694
.L2744:
	mov	rdi, QWORD PTR 40[rsp]
	call	fb_ArrayErase@PLT
	mov	rdi, QWORD PTR 48[rsp]
	call	fb_ArrayErase@PLT
	jmp	.L2694
	.cfi_endproc
.LFE145:
	.size	MXQR_, .-MXQR_
	.section	.rodata.str1.1
.LC194:
	.string	"Invalid 2D numeric matrix"
	.text
	.p2align 4
	.globl	MXRANK_
	.type	MXRANK_, @function
MXRANK_:
.LFB146:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	mov	rsi, rdi
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 136
	.cfi_def_cfa_offset 192
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	QWORD PTR 40[rsp], 0
	call	ARRAYFIND_
	test	rax, rax
	je	.L2746
	mov	rbx, rax
	movzx	eax, BYTE PTR 24[rax]
	neg	al
	sbb	eax, eax
	test	eax, eax
	je	.L2805
.L2746:
	mov	esi, 25
	lea	rdi, .LC194[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	pxor	xmm0, xmm0
.L2745:
	add	rsp, 136
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
.L2805:
	.cfi_restore_state
	cmp	QWORD PTR 32[rbx], 2
	jne	.L2746
	mov	rax, QWORD PTR 48[rbx]
	pxor	xmm0, xmm0
	lea	r12, 48[rsp]
	xor	r9d, r9d
	movaps	XMMWORD PTR 48[rsp], xmm0
	sub	rsp, 8
	.cfi_def_cfa_offset 200
	mov	edx, -1
	xor	ecx, ecx
	add	rax, 1
	sub	rax, QWORD PTR 40[rbx]
	mov	r8d, 1
	mov	rdi, r12
	mov	QWORD PTR 16[rsp], rax
	mov	rsi, rax
	mov	rax, QWORD PTR 64[rbx]
	movdqa	xmm0, XMMWORD PTR .LC162[rip]
	add	rax, 1
	sub	rax, QWORD PTR 56[rbx]
	mov	QWORD PTR 120[rsp], 0
	imul	rsi, rax
	movaps	XMMWORD PTR 72[rsp], xmm0
	mov	r14, rax
	xor	eax, eax
	movdqa	xmm0, XMMWORD PTR .LC163[rip]
	mov	rbp, rsi
	movaps	XMMWORD PTR 88[rsp], xmm0
	pxor	xmm0, xmm0
	mov	esi, 8
	sub	rbp, 1
	movaps	XMMWORD PTR 104[rsp], xmm0
	push	rbp
	.cfi_def_cfa_offset 208
	call	fb_ArrayRedimEx@PLT
	pop	rax
	.cfi_def_cfa_offset 200
	xor	eax, eax
	pop	rdx
	.cfi_def_cfa_offset 192
	xor	edx, edx
	test	rbp, rbp
	js	.L2752
	.p2align 4,,10
	.p2align 3
.L2747:
	mov	rcx, QWORD PTR 72[rbx]
	add	rdx, 1
	movsd	xmm0, QWORD PTR [rcx+rax]
	mov	rcx, QWORD PTR 48[rsp]
	movsd	QWORD PTR [rcx+rax], xmm0
	add	rax, 8
	cmp	rbp, rdx
	jge	.L2747
.L2752:
	cmp	QWORD PTR 8[rsp], 0
	lea	r8, -1[r14]
	jle	.L2775
	test	r8, r8
	js	.L2775
	mov	rax, QWORD PTR 8[rsp]
	mov	QWORD PTR 24[rsp], r12
	xor	esi, esi
	xor	ebp, ebp
	movq	xmm3, QWORD PTR .LC18[rip]
	movsd	xmm4, QWORD PTR .LC179[rip]
	lea	rdi, 0[0+r14*8]
	mov	r11d, 1
	lea	r10, -1[rax]
	mov	rax, r14
	neg	rax
	sal	rax, 3
	mov	QWORD PTR 16[rsp], rax
	.p2align 4,,10
	.p2align 3
.L2772:
	mov	rbx, rbp
	mov	r12, QWORD PTR 48[rsp]
	lea	rcx, 1[rbp]
	imul	rbx, r14
	lea	r9, [rbx+rsi]
	sal	r9, 3
	lea	r13, [r9+r12]
	movsd	xmm2, QWORD PTR 0[r13]
	movapd	xmm1, xmm2
	andpd	xmm1, xmm3
	cmp	rcx, r10
	jg	.L2753
	lea	rax, [rbx+r14]
	mov	rdx, rbp
	mov	QWORD PTR [rsp], rax
	add	rax, rsi
	lea	r15, [r12+rax*8]
	mov	rax, rcx
	.p2align 4,,10
	.p2align 3
.L2756:
	movsd	xmm0, QWORD PTR [r15]
	andpd	xmm0, xmm3
	comisd	xmm0, xmm1
	maxsd	xmm0, xmm1
	cmova	rdx, rax
	add	rax, 1
	movapd	xmm1, xmm0
	add	r15, rdi
	cmp	r10, rax
	jge	.L2756
.L2757:
	comisd	xmm4, xmm0
	lea	rax, 1[rsi]
	jbe	.L2806
.L2758:
.L2771:
	mov	rsi, rax
	add	r11, 1
	cmp	r8, rax
	jl	.L2777
	mov	rax, QWORD PTR 8[rsp]
	cmp	rbp, rax
	jl	.L2772
.L2777:
	pxor	xmm0, xmm0
	mov	r12, QWORD PTR 24[rsp]
	cvtsi2sd	xmm0, rbp
.L2750:
.L2751:
	mov	rdi, r12
	movsd	QWORD PTR [rsp], xmm0
	call	fb_ArrayErase@PLT
	movsd	xmm0, QWORD PTR [rsp]
	jmp	.L2745
	.p2align 4,,10
	.p2align 3
.L2806:
	cmp	rbp, rdx
	jne	.L2807
	cmp	r8, rsi
	jl	.L2768
.L2764:
	mov	rbx, QWORD PTR [rsp]
	mov	QWORD PTR [rsp], r9
	mov	rbp, rcx
	mov	r13, rcx
	add	rbx, rsi
	mov	rsi, rbx
	mov	rbx, QWORD PTR 16[rsp]
	sal	rsi, 3
	.p2align 4,,10
	.p2align 3
.L2761:
	lea	rdx, [rsi+r12]
	mov	rcx, QWORD PTR [rsp]
	movsd	xmm0, QWORD PTR [rdx]
	movsd	xmm1, QWORD PTR [rcx+r12]
	mov	rcx, r11
	movapd	xmm2, xmm0
	divsd	xmm2, xmm1
	mulsd	xmm1, xmm2
	subsd	xmm0, xmm1
	movsd	QWORD PTR [rdx], xmm0
	lea	rdx, 8[rsi]
	cmp	r8, r11
	jl	.L2770
	.p2align 4,,10
	.p2align 3
.L2767:
	mov	r12, QWORD PTR 48[rsp]
	lea	r15, [rbx+rdx]
	add	rcx, 1
	movsd	xmm1, QWORD PTR [r15+r12]
	lea	r9, [rdx+r12]
	add	rdx, 8
	movsd	xmm0, QWORD PTR [r9]
	mulsd	xmm1, xmm2
	subsd	xmm0, xmm1
	movsd	QWORD PTR [r9], xmm0
	cmp	rcx, r8
	jle	.L2767
.L2770:
	add	rbp, 1
	add	rsi, rdi
	sub	rbx, rdi
	cmp	rbp, r10
	jg	.L2801
	mov	r12, QWORD PTR 48[rsp]
	jmp	.L2761
	.p2align 4,,10
	.p2align 3
.L2801:
	mov	rcx, r13
.L2768:
	mov	rbp, rcx
	jmp	.L2771
.L2807:
	cmp	r8, rsi
	jl	.L2768
	imul	rdx, r14
	mov	r15, rdx
	lea	rdx, [rdx+rsi]
	movsd	xmm0, QWORD PTR [r12+rdx*8]
	movsd	QWORD PTR 0[r13], xmm0
	mov	rbp, QWORD PTR 48[rsp]
	movsd	QWORD PTR 0[rbp+rdx*8], xmm2
	mov	rbp, r11
	cmp	r8, r11
	jl	.L2804
	lea	rdx, [rax+rbx]
	sub	r15, rbx
	sal	rdx, 3
	sal	r15, 3
	.p2align 4,,10
	.p2align 3
.L2765:
	mov	r13, QWORD PTR 48[rsp]
	lea	rbx, [r15+rdx]
	add	rbp, 1
	movsd	xmm1, QWORD PTR [rbx+r13]
	lea	r12, [rdx+r13]
	add	rdx, 8
	movsd	xmm0, QWORD PTR [r12]
	movsd	QWORD PTR [r12], xmm1
	mov	r12, QWORD PTR 48[rsp]
	movsd	QWORD PTR [r12+rbx], xmm0
	cmp	rbp, r8
	jle	.L2765
.L2804:
	mov	r12, QWORD PTR 48[rsp]
	jmp	.L2764
.L2753:
	comisd	xmm4, xmm1
	lea	rax, 1[rsi]
	ja	.L2771
	mov	rbp, rcx
	jmp	.L2771
.L2775:
	pxor	xmm0, xmm0
	jmp	.L2750
	.cfi_endproc
.LFE146:
	.size	MXRANK_, .-MXRANK_
	.section	.rodata.str1.8
	.align 8
.LC195:
	.string	"MXPOW requires square matrix and exponent >= 0"
	.text
	.p2align 4
	.globl	MXPOW_
	.type	MXPOW_, @function
MXPOW_:
.LFB147:
	.cfi_startproc
	endbr64
	push	r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	push	r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	mov	r12, rdx
	push	rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	mov	rbp, rdi
	push	rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	mov	rbx, rsi
	mov	rsi, rdi
	sub	rsp, 24
	.cfi_def_cfa_offset 64
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	QWORD PTR [rsp], 0
	call	ARRAYFIND_
	test	rax, rax
	je	.L2809
	movzx	ecx, BYTE PTR 24[rax]
	neg	cl
	sbb	edx, edx
	test	edx, edx
	je	.L2842
.L2809:
	mov	esi, 25
	lea	rdi, .LC194[rip]
.L2841:
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
.L2822:
	pxor	xmm0, xmm0
.L2808:
	add	rsp, 24
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	pop	rbx
	.cfi_def_cfa_offset 32
	pop	rbp
	.cfi_def_cfa_offset 24
	pop	r12
	.cfi_def_cfa_offset 16
	pop	r13
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L2842:
	.cfi_restore_state
	cmp	QWORD PTR 32[rax], 2
	jne	.L2809
	mov	rcx, QWORD PTR 48[rax]
	lea	r13, 1[rcx]
	mov	rcx, QWORD PTR 64[rax]
	sub	r13, QWORD PTR 40[rax]
	lea	rdx, 1[rcx]
	sub	rdx, QWORD PTR 56[rax]
	mov	rcx, rbx
	cmp	rdx, r13
	setne	al
	sar	rcx, 63
	movzx	eax, al
	neg	eax
	or	eax, ecx
	jne	.L2843
	test	rbx, rbx
	je	.L2844
	mov	rsi, r12
	mov	rdi, rbp
	call	MXCOPY_
	movapd	xmm1, xmm0
	pxor	xmm0, xmm0
	ucomisd	xmm1, xmm0
	jp	.L2816
	je	.L2822
.L2816:
	mov	r13d, 2
	cmp	rbx, 1
	je	.L2819
	.p2align 4,,10
	.p2align 3
.L2818:
	mov	rdx, r12
	mov	rsi, rbp
	mov	rdi, r12
	call	MXPROD_
	pxor	xmm2, xmm2
	ucomisd	xmm0, xmm2
	jp	.L2828
	je	.L2822
.L2825:
.L2827:
.L2828:
	add	r13, 1
	cmp	rbx, r13
	jge	.L2818
.L2819:
.L2812:
	movsd	xmm0, QWORD PTR .LC19[rip]
	jmp	.L2808
	.p2align 4,,10
	.p2align 3
.L2844:
	mov	QWORD PTR 8[rsp], 0
	test	r13, r13
	jle	.L2820
	sub	rsp, 8
	.cfi_def_cfa_offset 72
	lea	r8, -1[r13]
	xor	ecx, ecx
	mov	edx, 2
	push	r8
	.cfi_def_cfa_offset 80
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	xor	r9d, r9d
	mov	rsi, r12
	call	ARRAYCREATE_
	pop	rdx
	.cfi_def_cfa_offset 72
	pop	rcx
	.cfi_def_cfa_offset 64
	test	al, al
	je	.L2822
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	rsi, r12
	call	ARRAYFIND_
	test	rax, rax
	je	.L2822
	movsd	xmm0, QWORD PTR .LC19[rip]
	lea	rsi, 8[0+r13*8]
	xor	edx, edx
	.p2align 4,,10
	.p2align 3
.L2826:
	mov	rcx, QWORD PTR 72[rax]
	add	rbx, 1
	movsd	QWORD PTR [rcx+rdx], xmm0
	add	rdx, rsi
	cmp	r13, rbx
	jne	.L2826
	jmp	.L2808
	.p2align 4,,10
	.p2align 3
.L2843:
	mov	esi, 46
	lea	rdi, .LC195[rip]
	jmp	.L2841
	.p2align 4,,10
	.p2align 3
.L2820:
	mov	esi, 27
	lea	rdi, .LC148[rip]
	jmp	.L2841
	.cfi_endproc
.LFE147:
	.size	MXPOW_, .-MXPOW_
	.section	.rodata.str1.1
.LC196:
	.string	"Array not dimensioned: "
	.text
	.p2align 4
	.globl	MXPRINT_
	.type	MXPRINT_, @function
MXPRINT_:
.LFB148:
	.cfi_startproc
	endbr64
.L2846:
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	mov	r15, rsi
	mov	rsi, rdi
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	mov	rbx, rdi
	sub	rsp, 40
	.cfi_def_cfa_offset 96
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	call	ARRAYFIND_
	test	rax, rax
	je	.L2847
	mov	r12, rax
	mov	rax, QWORD PTR 48[rax]
	sub	rax, QWORD PTR 40[r12]
	cmp	QWORD PTR 32[r12], 1
	mov	QWORD PTR 8[rsp], rax
	jne	.L2881
	xor	ebx, ebx
	cmp	QWORD PTR 8[rsp], 0
	lea	rbp, .LC27[rip]
	jns	.L2852
	jmp	.L2853
	.p2align 4,,10
	.p2align 3
.L2858:
	mov	rsi, -1
	mov	rdi, r15
	call	fb_StrLen@PLT
	test	rax, rax
	jle	.L2882
	mov	rdi, r15
	call	fb_PrintUsingInit@PLT
	mov	rax, QWORD PTR 72[r12]
	xor	edi, edi
	xor	esi, esi
	movsd	xmm0, QWORD PTR [rax+rbx*8]
	call	fb_PrintUsingDouble@PLT
	xor	edi, edi
	call	fb_PrintUsingEnd@PLT
.L2879:
.L2856:
.L2857:
	mov	esi, 1
	mov	rdi, rbp
	add	rbx, 1
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	cmp	QWORD PTR 8[rsp], rbx
	jl	.L2853
.L2852:
	cmp	BYTE PTR 24[r12], 0
	je	.L2858
	mov	rdx, QWORD PTR 80[r12]
	lea	rax, [rbx+rbx*2]
	xor	edi, edi
	lea	rsi, [rdx+rax*8]
	xor	edx, edx
	call	fb_PrintString@PLT
	jmp	.L2879
	.p2align 4,,10
	.p2align 3
.L2881:
	mov	rax, QWORD PTR 64[r12]
	add	rax, 1
	sub	rax, QWORD PTR 56[r12]
	cmp	QWORD PTR 8[rsp], 0
	mov	QWORD PTR 24[rsp], rax
	js	.L2845
	mov	QWORD PTR 16[rsp], 0
	lea	r13, -1[rax]
	lea	r14, .LC28[rip]
	mov	QWORD PTR [rsp], 0
	.p2align 4,,10
	.p2align 3
.L2851:
	test	r13, r13
	js	.L2864
	mov	rax, QWORD PTR 16[rsp]
	xor	ebp, ebp
	lea	rbx, 0[0+rax*8]
	jmp	.L2867
	.p2align 4,,10
	.p2align 3
.L2865:
	mov	rsi, -1
	mov	rdi, r15
	call	fb_StrLen@PLT
	test	rax, rax
	jle	.L2883
	mov	rdi, r15
	call	fb_PrintUsingInit@PLT
	mov	rax, QWORD PTR 72[r12]
	xor	edi, edi
	xor	esi, esi
	movsd	xmm0, QWORD PTR [rax+rbx]
	call	fb_PrintUsingDouble@PLT
	xor	edi, edi
	call	fb_PrintUsingEnd@PLT
.L2880:
.L2862:
.L2863:
	mov	esi, 1
	mov	rdi, r14
	add	rbp, 1
	add	rbx, 8
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	cmp	r13, rbp
	jl	.L2864
.L2867:
	cmp	BYTE PTR 24[r12], 0
	je	.L2865
	lea	rsi, [rbx+rbx*2]
	xor	edx, edx
	add	rsi, QWORD PTR 80[r12]
	xor	edi, edi
	call	fb_PrintString@PLT
	jmp	.L2880
	.p2align 4,,10
	.p2align 3
.L2883:
	mov	rax, QWORD PTR 72[r12]
	movsd	xmm0, QWORD PTR [rax+rbx]
	call	fb_DoubleToStr@PLT
	mov	rdi, rax
	call	fb_TRIM@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	jmp	.L2880
	.p2align 4,,10
	.p2align 3
.L2864:
	mov	esi, 1
	xor	edi, edi
	call	fb_PrintVoid@PLT
	add	QWORD PTR [rsp], 1
	mov	rdx, QWORD PTR 24[rsp]
	mov	rax, QWORD PTR [rsp]
	add	QWORD PTR 16[rsp], rdx
	cmp	QWORD PTR 8[rsp], rax
	jge	.L2851
.L2868:
.L2869:
.L2870:
.L2845:
	add	rsp, 40
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L2882:
	.cfi_restore_state
	mov	rax, QWORD PTR 72[r12]
	movsd	xmm0, QWORD PTR [rax+rbx*8]
	call	fb_DoubleToStr@PLT
	mov	rdi, rax
	call	fb_TRIM@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	jmp	.L2879
	.p2align 4,,10
	.p2align 3
.L2853:
	add	rsp, 40
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	mov	esi, 1
	xor	edi, edi
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	jmp	fb_PrintVoid@PLT
.L2847:
	.cfi_restore_state
	mov	esi, 23
	lea	rdi, .LC196[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	add	rsp, 40
	.cfi_def_cfa_offset 56
	mov	rsi, rbx
	xor	edi, edi
	pop	rbx
	.cfi_def_cfa_offset 48
	mov	edx, 1
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	jmp	fb_PrintString@PLT
	.cfi_endproc
.LFE148:
	.size	MXPRINT_, .-MXPRINT_
	.p2align 4
	.globl	RGCD_
	.type	RGCD_, @function
RGCD_:
.LFB149:
	.cfi_startproc
	endbr64
	mov	rax, rdi
	mov	rdx, rsi
	neg	rax
	cmovs	rax, rdi
	neg	rdx
	cmovs	rdx, rsi
	test	rsi, rsi
	je	.L2890
	.p2align 4,,10
	.p2align 3
.L2885:
	mov	rcx, rdx
	cqo
	idiv	rcx
	mov	rax, rcx
	test	rdx, rdx
	jne	.L2885
.L2886:
	mov	rax, rcx
	ret
	.p2align 4,,10
	.p2align 3
.L2890:
	test	rdi, rdi
	mov	ecx, 1
	cmovne	rcx, rax
	mov	rax, rcx
	ret
	.cfi_endproc
.LFE149:
	.size	RGCD_, .-RGCD_
	.section	.rodata.str1.8
	.align 8
.LC197:
	.string	"Division by zero in rational number (denominator = 0)"
	.text
	.p2align 4
	.globl	RNORMALIZE_
	.type	RNORMALIZE_, @function
RNORMALIZE_:
.LFB150:
	.cfi_startproc
	endbr64
.L2892:
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rdi
	push	rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	mov	rbx, rsi
	sub	rsp, 8
	.cfi_def_cfa_offset 32
	mov	rcx, QWORD PTR [rsi]
	test	rcx, rcx
	je	.L2893
	mov	rsi, QWORD PTR [rdi]
	test	rsi, rsi
	jne	.L2894
	mov	QWORD PTR [rbx], 1
.L2891:
	add	rsp, 8
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	pop	rbx
	.cfi_def_cfa_offset 16
	pop	rbp
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L2894:
	.cfi_restore_state
	test	rcx, rcx
	jns	.L2909
	neg	rsi
	mov	QWORD PTR [rdi], rsi
	mov	rdi, QWORD PTR [rbx]
	mov	r8, rdi
	mov	rcx, rdi
	neg	r8
	mov	QWORD PTR [rbx], r8
	mov	rsi, QWORD PTR 0[rbp]
	mov	rdx, rsi
	neg	rdx
	mov	rax, rdx
	cmovs	rax, rsi
	neg	rcx
	cmovs	rcx, rdi
	test	r8, r8
	jne	.L2900
	jmp	.L2910
	.p2align 4,,10
	.p2align 3
.L2905:
	mov	rcx, rdx
.L2900:
	cqo
	idiv	rcx
	mov	rax, rcx
	test	rdx, rdx
	jne	.L2905
.L2899:
	cmp	rcx, 1
	jle	.L2891
.L2896:
.L2901:
.L2902:
	mov	rax, rsi
	cqo
	idiv	rcx
	mov	QWORD PTR 0[rbp], rax
	mov	rax, QWORD PTR [rbx]
	cqo
	idiv	rcx
	mov	QWORD PTR [rbx], rax
	add	rsp, 8
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	pop	rbx
	.cfi_def_cfa_offset 16
	pop	rbp
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L2893:
	.cfi_restore_state
	mov	esi, 53
	lea	rdi, .LC197[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	QWORD PTR 0[rbp], 0
	mov	QWORD PTR [rbx], 1
	add	rsp, 8
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	pop	rbx
	.cfi_def_cfa_offset 16
	pop	rbp
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L2909:
	.cfi_restore_state
	mov	rdx, rsi
	neg	rdx
	mov	rax, rdx
	cmovs	rax, rsi
	jmp	.L2900
	.p2align 4,,10
	.p2align 3
.L2910:
	mov	rcx, rax
	jmp	.L2899
	.cfi_endproc
.LFE150:
	.size	RNORMALIZE_, .-RNORMALIZE_
	.p2align 4
	.type	RFROMDOUBLE_.part.0, @function
RFROMDOUBLE_.part.0:
.LFB297:
	.cfi_startproc
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	pxor	xmm1, xmm1
	xor	r15d, r15d
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	mov	r14, rsi
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	mov	r12d, 1
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	mov	ebx, 64
	sub	rsp, 56
	.cfi_def_cfa_offset 112
	comisd	xmm1, xmm0
	andpd	xmm0, XMMWORD PTR .LC18[rip]
	movsd	xmm5, QWORD PTR .LC19[rip]
	mov	QWORD PTR 40[rsp], rdi
	movapd	xmm2, xmm0
	movsd	QWORD PTR 16[rsp], xmm0
	movsd	xmm0, QWORD PTR .LC19[rip]
	movapd	xmm1, xmm2
	seta	r15b
	xor	r13d, r13d
	xor	ebp, ebp
	cmpltsd	xmm0, xmm2
	neg	r15d
	mov	DWORD PTR 36[rsp], r15d
	mov	r15d, 1
	andpd	xmm1, xmm0
	andnpd	xmm0, xmm5
	orpd	xmm0, xmm1
	movsd	QWORD PTR 24[rsp], xmm0
	jmp	.L2912
	.p2align 4,,10
	.p2align 3
.L2920:
	pxor	xmm0, xmm0
	pxor	xmm1, xmm1
	cvtsi2sd	xmm1, rax
	cvtsi2sd	xmm0, rsi
	divsd	xmm0, xmm1
	movsd	xmm1, QWORD PTR 16[rsp]
	subsd	xmm1, xmm0
	andpd	xmm1, XMMWORD PTR .LC18[rip]
	movapd	xmm0, xmm1
	movsd	xmm1, QWORD PTR .LC179[rip]
	mulsd	xmm1, QWORD PTR 24[rsp]
	comisd	xmm1, xmm0
	jnb	.L2913
	pxor	xmm1, xmm1
	movsd	xmm2, QWORD PTR 8[rsp]
	movsd	xmm4, QWORD PTR .LC136[rip]
	cvtsi2sd	xmm1, rdi
	subsd	xmm2, xmm1
	comisd	xmm4, xmm2
	movapd	xmm0, xmm2
	jnb	.L2913
	movsd	xmm2, QWORD PTR .LC19[rip]
	mov	rbp, r15
	mov	r12, r13
	divsd	xmm2, xmm0
	sub	rbx, 1
	je	.L2913
	mov	r13, rax
	mov	r15, rsi
.L2912:
	movapd	xmm0, xmm2
	movsd	QWORD PTR 8[rsp], xmm2
	call	fb_FIXDouble@PLT
	call	nearbyint@PLT
	cvttsd2si	rdi, xmm0
	mov	rax, rdi
	mov	rsi, rdi
	imul	rax, r13
	imul	rsi, r15
	add	rax, r12
	add	rsi, rbp
	cmp	rax, 1000000000
	jle	.L2920
	mov	rax, r13
	mov	rsi, r15
.L2913:
.L2914:
	mov	ecx, DWORD PTR 36[rsp]
	mov	rdx, rsi
	neg	rdx
	test	ecx, ecx
	mov	rcx, QWORD PTR 40[rsp]
	cmovne	rsi, rdx
	mov	rdi, rcx
	mov	QWORD PTR [rcx], rsi
	mov	rsi, r14
	mov	QWORD PTR [r14], rax
	add	rsp, 56
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	jmp	RNORMALIZE_
	.cfi_endproc
.LFE297:
	.size	RFROMDOUBLE_.part.0, .-RFROMDOUBLE_.part.0
	.section	.rodata.str1.8
	.align 8
.LC198:
	.string	"Division by zero in negative rational power"
	.text
	.p2align 4
	.type	RPOW_.part.0, @function
RPOW_.part.0:
.LFB299:
	.cfi_startproc
	push	r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	mov	r12, r8
	push	rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	mov	rbp, rcx
	push	rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	mov	rbx, rdx
	sub	rsp, 16
	.cfi_def_cfa_offset 48
	mov	QWORD PTR [rsp], rdi
	mov	QWORD PTR 8[rsp], rsi
	test	rdx, rdx
	jns	.L2925
	test	rdi, rdi
	je	.L2923
	mov	QWORD PTR [rsp], rsi
	neg	rbx
	mov	QWORD PTR 8[rsp], rdi
.L2922:
.L2925:
	lea	rsi, 8[rsp]
	mov	rdi, rsp
	call	RNORMALIZE_
	test	rbx, rbx
	jle	.L2930
	mov	rdx, QWORD PTR [rsp]
	mov	rax, QWORD PTR 8[rsp]
	mov	ecx, 1
	mov	esi, 1
	test	bl, 1
	je	.L2929
	.p2align 4,,10
	.p2align 3
.L2940:
	imul	rsi, rdx
	imul	rcx, rax
.L2928:
.L2929:
	sar	rbx
	je	.L2926
.L2941:
	imul	rdx, rdx
	imul	rax, rax
	test	bl, 1
	jne	.L2940
	sar	rbx
	jne	.L2941
.L2926:
	mov	QWORD PTR 0[rbp], rsi
	mov	rdi, rbp
	mov	rsi, r12
	mov	QWORD PTR [r12], rcx
	add	rsp, 16
	.cfi_remember_state
	.cfi_def_cfa_offset 32
	pop	rbx
	.cfi_def_cfa_offset 24
	pop	rbp
	.cfi_def_cfa_offset 16
	pop	r12
	.cfi_def_cfa_offset 8
	jmp	RNORMALIZE_
	.p2align 4,,10
	.p2align 3
.L2923:
	.cfi_restore_state
	mov	esi, 43
	lea	rdi, .LC198[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	QWORD PTR 0[rbp], 0
	mov	QWORD PTR [r12], 1
	add	rsp, 16
	.cfi_remember_state
	.cfi_def_cfa_offset 32
	pop	rbx
	.cfi_def_cfa_offset 24
	pop	rbp
	.cfi_def_cfa_offset 16
	pop	r12
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L2930:
	.cfi_restore_state
	mov	ecx, 1
	mov	esi, 1
	jmp	.L2926
.L2924:
	.cfi_endproc
.LFE299:
	.size	RPOW_.part.0, .-RPOW_.part.0
	.section	.rodata.str1.1
.LC199:
	.string	"RAT:"
	.text
	.p2align 4
	.globl	RENCODE_
	.type	RENCODE_, @function
RENCODE_:
.LFB151:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	pxor	xmm0, xmm0
	push	rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	sub	rsp, 152
	.cfi_def_cfa_offset 176
	mov	QWORD PTR [rsp], rdi
	mov	rdi, rsp
	lea	rbp, 112[rsp]
	mov	QWORD PTR 8[rsp], rsi
	lea	rsi, 8[rsp]
	movaps	XMMWORD PTR 112[rsp], xmm0
	mov	QWORD PTR 128[rsp], 0
	call	RNORMALIZE_
	mov	rdi, QWORD PTR 8[rsp]
	call	fb_LongintToStr@PLT
	mov	rdi, rax
	call	fb_TRIM@PLT
	mov	rdi, QWORD PTR [rsp]
	mov	rbx, rax
	call	fb_LongintToStr@PLT
	mov	rdi, rax
	call	fb_TRIM@PLT
	lea	rdi, 16[rsp]
	pxor	xmm0, xmm0
	mov	r8, -1
	mov	rcx, rax
	mov	edx, 5
	movaps	XMMWORD PTR 16[rsp], xmm0
	lea	rsi, .LC199[rip]
	mov	QWORD PTR 32[rsp], 0
	call	fb_StrConcat@PLT
	lea	rdi, 48[rsp]
	pxor	xmm0, xmm0
	mov	r8d, 2
	mov	rsi, rax
	lea	rcx, .LC21[rip]
	movaps	XMMWORD PTR 48[rsp], xmm0
	mov	rdx, -1
	mov	QWORD PTR 64[rsp], 0
	call	fb_StrConcat@PLT
	pxor	xmm0, xmm0
	mov	rcx, rbx
	lea	rdi, 80[rsp]
	mov	rsi, rax
	mov	r8, -1
	movaps	XMMWORD PTR 80[rsp], xmm0
	mov	rdx, -1
	mov	QWORD PTR 96[rsp], 0
	call	fb_StrConcat@PLT
	mov	rdi, rbp
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	rdi, rbp
	call	fb_StrAllocTempResult@PLT
	add	rsp, 152
	.cfi_def_cfa_offset 24
	pop	rbx
	.cfi_def_cfa_offset 16
	pop	rbp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE151:
	.size	RENCODE_, .-RENCODE_
	.p2align 4
	.globl	RDECODE_
	.type	RDECODE_, @function
RDECODE_:
.LFB152:
	.cfi_startproc
	endbr64
	push	r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	push	r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	mov	r12, rdx
	push	rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	mov	rbp, rsi
	mov	esi, 4
	push	rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	mov	rbx, rdi
	sub	rsp, 40
	.cfi_def_cfa_offset 80
	call	fb_LEFT@PLT
	mov	ecx, 5
	lea	rdx, .LC199[rip]
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L2949
.L2945:
.L2947:
	add	rsp, 40
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	xor	eax, eax
	pop	rbx
	.cfi_def_cfa_offset 32
	pop	rbp
	.cfi_def_cfa_offset 24
	pop	r12
	.cfi_def_cfa_offset 16
	pop	r13
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L2949:
	.cfi_restore_state
	mov	rdi, rbx
	mov	rdx, -1
	mov	esi, 5
	mov	r13, rsp
	call	fb_StrMid@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, r13
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	esi, 1
	lea	rdi, .LC21[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	rsi, r13
	mov	edi, 1
	mov	rdx, rax
	call	fb_StrInstr@PLT
	mov	rbx, rax
	test	rax, rax
	jle	.L2946
	lea	rsi, -1[rax]
	mov	rdi, r13
	call	fb_LEFT@PLT
	mov	rdi, rax
	call	fb_VAL@PLT
	call	nearbyint@PLT
	lea	rsi, 1[rbx]
	mov	rdx, -1
	mov	rdi, r13
	cvttsd2si	rax, xmm0
	mov	QWORD PTR 0[rbp], rax
	call	fb_StrMid@PLT
	mov	rdi, rax
	call	fb_VAL@PLT
	call	nearbyint@PLT
	mov	rsi, r12
	mov	rdi, rbp
	cvttsd2si	rax, xmm0
	mov	QWORD PTR [r12], rax
	call	RNORMALIZE_
	mov	rdi, r13
	call	fb_StrDelete@PLT
	add	rsp, 40
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	mov	eax, 1
	pop	rbx
	.cfi_def_cfa_offset 32
	pop	rbp
	.cfi_def_cfa_offset 24
	pop	r12
	.cfi_def_cfa_offset 16
	pop	r13
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L2946:
	.cfi_restore_state
	mov	rdi, r13
	call	fb_StrDelete@PLT
	jmp	.L2945
	.cfi_endproc
.LFE152:
	.size	RDECODE_, .-RDECODE_
	.p2align 4
	.globl	RFORMAT_
	.type	RFORMAT_, @function
RFORMAT_:
.LFB153:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	pxor	xmm0, xmm0
	push	rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	sub	rsp, 120
	.cfi_def_cfa_offset 144
	mov	QWORD PTR [rsp], rdi
	mov	rdi, rsp
	lea	rbx, 80[rsp]
	mov	QWORD PTR 8[rsp], rsi
	lea	rsi, 8[rsp]
	mov	QWORD PTR 96[rsp], 0
	movaps	XMMWORD PTR 80[rsp], xmm0
	call	RNORMALIZE_
	mov	rdi, QWORD PTR 8[rsp]
	cmp	rdi, 1
	je	.L2951
	call	fb_LongintToStr@PLT
	mov	rdi, rax
	call	fb_TRIM@PLT
	mov	rdi, QWORD PTR [rsp]
	mov	rbp, rax
	call	fb_LongintToStr@PLT
	mov	rdi, rax
	call	fb_TRIM@PLT
	pxor	xmm0, xmm0
	lea	rdi, 16[rsp]
	mov	r8d, 2
	mov	rsi, rax
	lea	rcx, .LC21[rip]
	movaps	XMMWORD PTR 16[rsp], xmm0
	mov	rdx, -1
	mov	QWORD PTR 32[rsp], 0
	call	fb_StrConcat@PLT
	pxor	xmm0, xmm0
	lea	rdi, 48[rsp]
	mov	rcx, rbp
	mov	rsi, rax
	mov	r8, -1
	mov	rdx, -1
	mov	QWORD PTR 64[rsp], 0
	movaps	XMMWORD PTR 48[rsp], xmm0
	call	fb_StrConcat@PLT
.L2954:
.L2952:
	mov	rdi, rbx
	mov	rdx, rax
	xor	r8d, r8d
	mov	rcx, -1
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	rdi, rbx
	call	fb_StrAllocTempResult@PLT
	add	rsp, 120
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	pop	rbx
	.cfi_def_cfa_offset 16
	pop	rbp
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L2951:
	.cfi_restore_state
	mov	rdi, QWORD PTR [rsp]
	call	fb_LongintToStr@PLT
	mov	rdi, rax
	call	fb_TRIM@PLT
	jmp	.L2954
	.cfi_endproc
.LFE153:
	.size	RFORMAT_, .-RFORMAT_
	.p2align 4
	.globl	RFROMDOUBLE_
	.type	RFROMDOUBLE_, @function
RFROMDOUBLE_:
.LFB154:
	.cfi_startproc
	endbr64
.L2956:
	pxor	xmm1, xmm1
	ucomisd	xmm0, xmm1
	jp	.L2960
	jne	.L2960
	mov	QWORD PTR [rdi], 0
	mov	QWORD PTR [rsi], 1
	ret
	.p2align 4,,10
	.p2align 3
.L2960:
	jmp	RFROMDOUBLE_.part.0
.L2959:
	.cfi_endproc
.LFE154:
	.size	RFROMDOUBLE_, .-RFROMDOUBLE_
	.p2align 4
	.globl	RADD_
	.type	RADD_, @function
RADD_:
.LFB155:
	.cfi_startproc
	endbr64
.L2962:
	mov	r10, rdi
	mov	rdi, rsi
	mov	rsi, rcx
	push	rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	mov	rax, rdi
	mov	r11, rdx
	neg	rax
	cmovs	rax, rdi
	neg	rcx
	cmovs	rcx, rsi
	test	rsi, rsi
	jne	.L2963
	jmp	.L2972
	.p2align 4,,10
	.p2align 3
.L2973:
	mov	rcx, rdx
.L2963:
	cqo
	idiv	rcx
	mov	rax, rcx
	test	rdx, rdx
	jne	.L2973
.L2965:
	mov	rax, rdi
	cqo
	idiv	rcx
	mov	rbx, rax
	mov	rax, rsi
	cqo
	idiv	rcx
	mov	rdi, rax
.L2964:
	imul	r10, rdi
	mov	rdi, r8
	imul	r11, rbx
	imul	rsi, rbx
	pop	rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	add	r10, r11
	mov	QWORD PTR [r8], r10
	mov	QWORD PTR [r9], rsi
	mov	rsi, r9
	jmp	RNORMALIZE_
	.p2align 4,,10
	.p2align 3
.L2972:
	.cfi_restore_state
	test	rdi, rdi
	jne	.L2974
	xor	ebx, ebx
	jmp	.L2964
.L2974:
	mov	rcx, rax
	jmp	.L2965
	.cfi_endproc
.LFE155:
	.size	RADD_, .-RADD_
	.p2align 4
	.globl	RSUB_
	.type	RSUB_, @function
RSUB_:
.LFB156:
	.cfi_startproc
	endbr64
.L2976:
	mov	r10, rdi
	mov	rdi, rsi
	mov	rsi, rcx
	push	rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	mov	rax, rdi
	mov	r11, rdx
	neg	rax
	cmovs	rax, rdi
	neg	rcx
	cmovs	rcx, rsi
	test	rsi, rsi
	jne	.L2977
	jmp	.L2986
	.p2align 4,,10
	.p2align 3
.L2987:
	mov	rcx, rdx
.L2977:
	cqo
	idiv	rcx
	mov	rax, rcx
	test	rdx, rdx
	jne	.L2987
.L2979:
	mov	rax, rdi
	cqo
	idiv	rcx
	mov	rbx, rax
	mov	rax, rsi
	cqo
	idiv	rcx
	mov	rdi, rax
.L2978:
	imul	r10, rdi
	mov	rdi, r8
	imul	r11, rbx
	imul	rsi, rbx
	pop	rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	sub	r10, r11
	mov	QWORD PTR [r8], r10
	mov	QWORD PTR [r9], rsi
	mov	rsi, r9
	jmp	RNORMALIZE_
	.p2align 4,,10
	.p2align 3
.L2986:
	.cfi_restore_state
	test	rdi, rdi
	jne	.L2988
	xor	ebx, ebx
	jmp	.L2978
.L2988:
	mov	rcx, rax
	jmp	.L2979
	.cfi_endproc
.LFE156:
	.size	RSUB_, .-RSUB_
	.p2align 4
	.globl	RMUL_
	.type	RMUL_, @function
RMUL_:
.LFB157:
	.cfi_startproc
	endbr64
.L2990:
	mov	rax, rdi
	mov	r11, rcx
	mov	r10, rdx
	neg	rax
	cmovs	rax, rdi
	neg	rcx
	cmovs	rcx, r11
	test	r11, r11
	jne	.L2991
	jmp	.L3007
	.p2align 4,,10
	.p2align 3
.L3008:
	mov	rcx, rdx
.L2991:
	cqo
	idiv	rcx
	mov	rax, rcx
	test	rdx, rdx
	jne	.L3008
.L2993:
	mov	rax, rdi
	cqo
	idiv	rcx
	mov	rdi, rax
	mov	rax, r11
	cqo
	idiv	rcx
	mov	r11, rax
.L2992:
	mov	rdx, r10
	mov	rcx, rsi
	neg	rdx
	mov	rax, rdx
	cmovs	rax, r10
	neg	rcx
	cmovs	rcx, rsi
	test	rsi, rsi
	jne	.L2994
	jmp	.L3009
	.p2align 4,,10
	.p2align 3
.L3010:
	mov	rcx, rdx
.L2994:
	cqo
	idiv	rcx
	mov	rax, rcx
	test	rdx, rdx
	jne	.L3010
.L2996:
	mov	rax, r10
	cqo
	idiv	rcx
	mov	r10, rax
	mov	rax, rsi
	cqo
	idiv	rcx
.L2995:
	imul	rdi, r10
	mov	rsi, r9
	imul	r11, rax
	mov	QWORD PTR [r8], rdi
	mov	rdi, r8
	mov	QWORD PTR [r9], r11
	jmp	RNORMALIZE_
	.p2align 4,,10
	.p2align 3
.L3009:
	test	r10, r10
	jne	.L3011
	xor	eax, eax
	jmp	.L2995
	.p2align 4,,10
	.p2align 3
.L3007:
	test	rdi, rdi
	jne	.L3012
	xor	r11d, r11d
	jmp	.L2992
.L3011:
	mov	rcx, rax
	jmp	.L2996
.L3012:
	mov	rcx, rax
	jmp	.L2993
	.cfi_endproc
.LFE157:
	.size	RMUL_, .-RMUL_
	.section	.rodata.str1.8
	.align 8
.LC200:
	.string	"Division by zero in rational arithmetic"
	.text
	.p2align 4
	.globl	RDIV_
	.type	RDIV_, @function
RDIV_:
.LFB158:
	.cfi_startproc
	endbr64
.L3014:
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, r9
	push	rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	mov	rbx, r8
	sub	rsp, 8
	.cfi_def_cfa_offset 32
	test	rdx, rdx
	je	.L3015
	mov	r10, rdi
	mov	rdi, rcx
	mov	rcx, rdx
	mov	r11, rdx
	mov	rax, r10
	neg	rax
	cmovs	rax, r10
	neg	rcx
	cmovs	rcx, rdx
	jmp	.L3016
	.p2align 4,,10
	.p2align 3
.L3028:
	mov	rcx, rdx
.L3016:
	cqo
	idiv	rcx
	mov	rax, rcx
	test	rdx, rdx
	jne	.L3028
	mov	rax, r10
	cqo
	idiv	rcx
	mov	r10, rax
	mov	rax, r11
	cqo
	idiv	rcx
	mov	rdx, rdi
	mov	rcx, rsi
	neg	rdx
	mov	r11, rax
	mov	rax, rdx
	cmovs	rax, rdi
	neg	rcx
	cmovs	rcx, rsi
	test	rsi, rsi
	jne	.L3018
	test	rdi, rdi
	jne	.L3029
	xor	eax, eax
	jmp	.L3020
	.p2align 4,,10
	.p2align 3
.L3030:
	mov	rcx, rdx
.L3018:
	cqo
	idiv	rcx
	mov	rax, rcx
	test	rdx, rdx
	jne	.L3030
.L3021:
	mov	rax, rdi
	cqo
	idiv	rcx
	mov	rdi, rax
	mov	rax, rsi
	cqo
	idiv	rcx
.L3020:
	imul	r10, rdi
	mov	rsi, rbp
	mov	rdi, rbx
	imul	r11, rax
	mov	QWORD PTR [rbx], r10
	mov	QWORD PTR 0[rbp], r11
	add	rsp, 8
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	pop	rbx
	.cfi_def_cfa_offset 16
	pop	rbp
	.cfi_def_cfa_offset 8
	jmp	RNORMALIZE_
	.p2align 4,,10
	.p2align 3
.L3015:
	.cfi_restore_state
	mov	esi, 39
	lea	rdi, .LC200[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	QWORD PTR [rbx], 0
	mov	QWORD PTR 0[rbp], 1
	add	rsp, 8
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	pop	rbx
	.cfi_def_cfa_offset 16
	pop	rbp
	.cfi_def_cfa_offset 8
	ret
.L3029:
	.cfi_restore_state
	mov	rcx, rax
	jmp	.L3021
.L3022:
	.cfi_endproc
.LFE158:
	.size	RDIV_, .-RDIV_
	.p2align 4
	.globl	RPOW_
	.type	RPOW_, @function
RPOW_:
.LFB159:
	.cfi_startproc
	endbr64
.L3032:
	test	rdx, rdx
	je	.L3033
	jmp	RPOW_.part.0
	.p2align 4,,10
	.p2align 3
.L3033:
	mov	QWORD PTR [rcx], 1
	mov	QWORD PTR [r8], 1
	ret
.L3034:
	.cfi_endproc
.LFE159:
	.size	RPOW_, .-RPOW_
	.p2align 4
	.globl	DATARESET_
	.type	DATARESET_, @function
DATARESET_:
.LFB163:
	.cfi_startproc
	endbr64
.L3036:
	cmp	QWORD PTR G_DATAEXPRCAP$[rip], 0
	push	r14
	.cfi_def_cfa_offset 16
	.cfi_offset 14, -16
	push	r13
	.cfi_def_cfa_offset 24
	.cfi_offset 13, -24
	push	r12
	.cfi_def_cfa_offset 32
	.cfi_offset 12, -32
	push	rbp
	.cfi_def_cfa_offset 40
	.cfi_offset 6, -40
	push	rbx
	.cfi_def_cfa_offset 48
	.cfi_offset 3, -48
	jle	.L3037
	mov	rcx, QWORD PTR G_DATAEXPRCNT$[rip]
	xor	eax, eax
	lea	rsi, G_DATAEXPRS$[rip]
	sub	rcx, 1
	js	.L3037
	.p2align 4,,10
	.p2align 3
.L3038:
	mov	rdx, QWORD PTR [rsi]
	lea	rdx, [rdx+rax*8]
	cmp	QWORD PTR [rdx], 0
	je	.L3039
	mov	QWORD PTR [rdx], 0
.L3039:
.L3040:
	add	rax, 1
	cmp	rcx, rax
	jge	.L3038
.L3037:
	mov	rbp, QWORD PTR G_DATALABELS$[rip]
	mov	QWORD PTR G_DATAEXPRCNT$[rip], 0
	mov	QWORD PTR G_DATACNT$[rip], 0
	mov	QWORD PTR G_DATAPTR$[rip], 0
	test	rbp, rbp
	je	.L3042
.L3043:
	mov	rdi, QWORD PTR 0[rbp]
	test	rdi, rdi
	je	.L3048
	mov	r13, QWORD PTR 8[rbp]
	sub	r13, 1
	js	.L3045
	xor	ebx, ebx
	xor	r14d, r14d
	lea	r12, .LC23[rip]
	.p2align 4,,10
	.p2align 3
.L3047:
	add	rdi, rbx
	xor	r8d, r8d
	mov	ecx, 1
	mov	rdx, r12
	mov	rsi, -1
	add	r14, 1
	call	fb_StrAssign@PLT
	mov	rax, QWORD PTR 0[rbp]
	xor	r8d, r8d
	mov	rdx, r12
	mov	ecx, 1
	mov	rsi, -1
	lea	rdi, 24[rax+rbx]
	add	rbx, 56
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR 0[rbp]
	cmp	r13, r14
	jge	.L3047
.L3045:
	call	free@PLT
.L3044:
.L3048:
	mov	rdi, rbp
	call	free@PLT
.L3042:
	mov	esi, 1
	mov	edi, 24
	call	calloc@PLT
	mov	esi, 1
	mov	edi, 3584
	movdqa	xmm0, XMMWORD PTR .LC76[rip]
	mov	rbx, rax
	movups	XMMWORD PTR 8[rax], xmm0
	call	calloc@PLT
	mov	QWORD PTR G_DATALABELS$[rip], rbx
	mov	QWORD PTR [rbx], rax
	pop	rbx
	.cfi_def_cfa_offset 40
	pop	rbp
	.cfi_def_cfa_offset 32
	pop	r12
	.cfi_def_cfa_offset 24
	pop	r13
	.cfi_def_cfa_offset 16
	pop	r14
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE163:
	.size	DATARESET_, .-DATARESET_
	.p2align 4
	.globl	DATAADDEXPR_
	.type	DATAADDEXPR_, @function
DATAADDEXPR_:
.LFB164:
	.cfi_startproc
	endbr64
.L3060:
	mov	rax, QWORD PTR G_DATAEXPRCNT$[rip]
	mov	rdx, QWORD PTR G_DATAEXPRCAP$[rip]
	push	rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	mov	rbx, rdi
	cmp	rax, rdx
	jl	.L3063
	test	rdx, rdx
	jne	.L3066
	mov	eax, 63
	mov	edx, 64
.L3062:
	sub	rsp, 8
	.cfi_def_cfa_offset 24
	mov	QWORD PTR G_DATAEXPRCAP$[rip], rdx
	xor	ecx, ecx
	xor	r9d, r9d
	push	rax
	.cfi_def_cfa_offset 32
	mov	edx, -1
	xor	eax, eax
	mov	r8d, 1
	mov	esi, 8
	lea	rdi, G_DATAEXPRS$[rip]
	call	fb_ArrayRedimPresvEx@PLT
	mov	rax, QWORD PTR G_DATAEXPRCNT$[rip]
	pop	rdx
	.cfi_def_cfa_offset 24
	pop	rcx
	.cfi_def_cfa_offset 16
.L3061:
.L3063:
	mov	rdx, QWORD PTR G_DATAEXPRS$[rip]
	mov	QWORD PTR [rdx+rax*8], rbx
	add	rax, 1
	pop	rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	mov	QWORD PTR G_DATAEXPRCNT$[rip], rax
	ret
	.p2align 4,,10
	.p2align 3
.L3066:
	.cfi_restore_state
	add	rdx, rdx
	lea	rax, -1[rdx]
	jmp	.L3062
	.cfi_endproc
.LFE164:
	.size	DATAADDEXPR_, .-DATAADDEXPR_
	.p2align 4
	.globl	DATAADDVALUE_
	.type	DATAADDVALUE_, @function
DATAADDVALUE_:
.LFB165:
	.cfi_startproc
	endbr64
.L3068:
	mov	rax, QWORD PTR G_DATACNT$[rip]
	mov	rdx, QWORD PTR G_DATACAP$[rip]
	push	rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	mov	rbx, rdi
	cmp	rax, rdx
	jl	.L3071
	test	rdx, rdx
	jne	.L3076
	mov	eax, 63
	mov	edx, 64
.L3070:
	sub	rsp, 8
	.cfi_def_cfa_offset 24
	mov	QWORD PTR G_DATACAP$[rip], rdx
	lea	rcx, _ZN9DATAITEMTD1Ev[rip]
	lea	rdx, _ZN9DATAITEMTC1Ev[rip]
	push	rax
	.cfi_def_cfa_offset 32
	xor	r9d, r9d
	mov	r8d, 1
	mov	esi, 64
	lea	rdi, G_DATAITEMS$[rip]
	xor	eax, eax
	call	fb_ArrayRedimPresvObj@PLT
	mov	rax, QWORD PTR G_DATACNT$[rip]
	pop	rdx
	.cfi_def_cfa_offset 24
	pop	rcx
	.cfi_def_cfa_offset 16
.L3069:
.L3071:
	mov	rdx, QWORD PTR G_DATAITEMS$[rip]
	mov	rdi, rax
	sal	rdi, 6
	add	rdx, rdi
	test	rbx, rbx
	je	.L3072
.L3073:
	movzx	eax, BYTE PTR [rbx]
	xor	r8d, r8d
	mov	rcx, -1
	mov	rsi, -1
	mov	BYTE PTR [rdx], al
	movzx	edx, BYTE PTR 1[rbx]
	mov	rax, QWORD PTR G_DATAITEMS$[rip]
	mov	BYTE PTR 1[rdi+rax], dl
	movzx	edx, BYTE PTR 2[rbx]
	mov	rax, QWORD PTR G_DATAITEMS$[rip]
	mov	BYTE PTR 2[rdi+rax], dl
	movzx	edx, BYTE PTR 3[rbx]
	mov	rax, QWORD PTR G_DATAITEMS$[rip]
	mov	BYTE PTR 3[rdi+rax], dl
	movsd	xmm0, QWORD PTR 24[rbx]
	mov	rax, QWORD PTR G_DATAITEMS$[rip]
	movsd	QWORD PTR 24[rdi+rax], xmm0
	movsd	xmm0, QWORD PTR 56[rbx]
	mov	rax, QWORD PTR G_DATAITEMS$[rip]
	movsd	QWORD PTR 32[rdi+rax], xmm0
	mov	rdx, QWORD PTR 8[rbx]
	mov	rax, QWORD PTR G_DATAITEMS$[rip]
	mov	QWORD PTR 8[rdi+rax], rdx
	mov	rdx, QWORD PTR 16[rbx]
	mov	rax, QWORD PTR G_DATAITEMS$[rip]
	mov	QWORD PTR 16[rdi+rax], rdx
	add	rdi, QWORD PTR G_DATAITEMS$[rip]
	lea	rdx, 32[rbx]
	add	rdi, 40
	call	fb_StrAssign@PLT
	mov	rax, QWORD PTR G_DATACNT$[rip]
	pop	rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	add	rax, 1
	mov	QWORD PTR G_DATACNT$[rip], rax
	ret
	.p2align 4,,10
	.p2align 3
.L3076:
	.cfi_restore_state
	add	rdx, rdx
	lea	rax, -1[rdx]
	jmp	.L3070
	.p2align 4,,10
	.p2align 3
.L3072:
	mov	BYTE PTR [rdx], 1
	mov	rdx, QWORD PTR G_DATAITEMS$[rip]
	add	rax, 1
	mov	QWORD PTR G_DATACNT$[rip], rax
	mov	QWORD PTR 24[rdi+rdx], 0x000000000
	pop	rbx
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE165:
	.size	DATAADDVALUE_, .-DATAADDVALUE_
	.p2align 4
	.globl	TYPERESET_
	.type	TYPERESET_, @function
TYPERESET_:
.LFB166:
	.cfi_startproc
	endbr64
.L3078:
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 8
	.cfi_def_cfa_offset 64
	mov	r15, QWORD PTR G_TYPEDEFCNT$[rip]
	sub	r15, 1
	js	.L3080
	mov	r13d, 1792
	xor	r14d, r14d
	lea	r12, G_TYPEDEFS$[rip]
	lea	rbp, .LC23[rip]
	.p2align 4,,10
	.p2align 3
.L3079:
	mov	rdi, QWORD PTR [r12]
	xor	r8d, r8d
	mov	ecx, 1
	mov	rdx, rbp
	lea	rbx, -1792[r13]
	mov	rsi, -1
	add	rdi, rbx
	call	fb_StrAssign@PLT
	.p2align 4,,10
	.p2align 3
.L3081:
	mov	rax, QWORD PTR [r12]
	xor	r8d, r8d
	mov	ecx, 1
	mov	rdx, rbp
	mov	rsi, -1
	lea	rdi, 24[rbx+rax]
	call	fb_StrAssign@PLT
	mov	rax, QWORD PTR [r12]
	xor	r8d, r8d
	mov	rdx, rbp
	mov	ecx, 1
	mov	rsi, -1
	lea	rdi, 56[rbx+rax]
	add	rbx, 56
	call	fb_StrAssign@PLT
	cmp	r13, rbx
	jne	.L3081
.L3082:
.L3083:
	add	r14, 1
	add	r13, 1824
	cmp	r15, r14
	jge	.L3079
.L3080:
	cmp	QWORD PTR G_TYPEDEFCAP$[rip], 0
	mov	QWORD PTR G_TYPEDEFCNT$[rip], 0
	jne	.L3077
	lea	r12, _ZN8TYPEDEFTD1Ev[rip]
	lea	rbp, _ZN8TYPEDEFTC1Ev[rip]
	lea	rbx, G_TYPEDEFS$[rip]
	mov	rdx, r12
	mov	rsi, rbp
	mov	rdi, rbx
	call	fb_ArrayEraseObj@PLT
	sub	rsp, 8
	.cfi_def_cfa_offset 72
	mov	rdx, rbp
	xor	r9d, r9d
	push	15
	.cfi_def_cfa_offset 80
	mov	r8d, 1
	mov	rcx, r12
	mov	esi, 1824
	mov	QWORD PTR G_TYPEDEFCAP$[rip], 16
	mov	rdi, rbx
	xor	eax, eax
	call	fb_ArrayRedimObj@PLT
	pop	rax
	.cfi_def_cfa_offset 72
	pop	rdx
	.cfi_def_cfa_offset 64
.L3084:
.L3085:
.L3086:
.L3077:
	add	rsp, 8
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE166:
	.size	TYPERESET_, .-TYPERESET_
	.p2align 4
	.globl	TYPEFINDDEF_
	.type	TYPEFINDDEF_, @function
TYPEFINDDEF_:
.LFB167:
	.cfi_startproc
	endbr64
	push	r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	push	r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	push	rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	push	rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	sub	rsp, 40
	.cfi_def_cfa_offset 80
	call	fb_TRIM@PLT
	xor	esi, esi
	mov	r12, rsp
	mov	rdi, rax
	call	fb_StrLcase2@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, r12
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	rbp, QWORD PTR G_TYPEDEFCNT$[rip]
	sub	rbp, 1
	js	.L3094
	xor	ebx, ebx
	lea	r13, G_TYPEDEFS$[rip]
	jmp	.L3093
	.p2align 4,,10
	.p2align 3
.L3096:
	add	rbx, 1
	cmp	rbp, rbx
	jl	.L3094
.L3093:
	imul	rdi, rbx, 1824
	mov	rdx, r12
	add	rdi, QWORD PTR 0[r13]
	mov	rcx, -1
	mov	rsi, -1
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L3096
	mov	rdi, r12
	call	fb_StrDelete@PLT
	add	rsp, 40
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	mov	rax, rbx
	pop	rbx
	.cfi_def_cfa_offset 32
	pop	rbp
	.cfi_def_cfa_offset 24
	pop	r12
	.cfi_def_cfa_offset 16
	pop	r13
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L3094:
	.cfi_restore_state
.L3095:
	mov	rdi, r12
	mov	rbx, -1
	call	fb_StrDelete@PLT
	add	rsp, 40
	.cfi_def_cfa_offset 40
	mov	rax, rbx
	pop	rbx
	.cfi_def_cfa_offset 32
	pop	rbp
	.cfi_def_cfa_offset 24
	pop	r12
	.cfi_def_cfa_offset 16
	pop	r13
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE167:
	.size	TYPEFINDDEF_, .-TYPEFINDDEF_
	.p2align 4
	.globl	PROCFIND_
	.type	PROCFIND_, @function
PROCFIND_:
.LFB169:
	.cfi_startproc
	endbr64
	push	r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	push	r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	push	rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	push	rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	sub	rsp, 40
	.cfi_def_cfa_offset 80
	call	fb_TRIM@PLT
	xor	esi, esi
	mov	r12, rsp
	mov	rdi, rax
	call	fb_StrLcase2@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, r12
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	rbp, QWORD PTR G_PROCCNT$[rip]
	sub	rbp, 1
	js	.L3106
	xor	ebx, ebx
	lea	r13, G_PROCS$[rip]
	jmp	.L3105
	.p2align 4,,10
	.p2align 3
.L3108:
	add	rbx, 1
	cmp	rbp, rbx
	jl	.L3106
.L3105:
	lea	rax, [rbx+rbx*8]
	mov	rcx, -1
	mov	rdx, r12
	mov	rsi, -1
	lea	rdi, [rbx+rax*4]
	sal	rdi, 4
	add	rdi, QWORD PTR 0[r13]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L3108
	mov	rdi, r12
	call	fb_StrDelete@PLT
	add	rsp, 40
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	mov	rax, rbx
	pop	rbx
	.cfi_def_cfa_offset 32
	pop	rbp
	.cfi_def_cfa_offset 24
	pop	r12
	.cfi_def_cfa_offset 16
	pop	r13
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L3106:
	.cfi_restore_state
.L3107:
	mov	rdi, r12
	mov	rbx, -1
	call	fb_StrDelete@PLT
	add	rsp, 40
	.cfi_def_cfa_offset 40
	mov	rax, rbx
	pop	rbx
	.cfi_def_cfa_offset 32
	pop	rbp
	.cfi_def_cfa_offset 24
	pop	r12
	.cfi_def_cfa_offset 16
	pop	r13
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE169:
	.size	PROCFIND_, .-PROCFIND_
	.p2align 4
	.globl	GETTOKEN
	.type	GETTOKEN, @function
GETTOKEN:
.LFB170:
	.cfi_startproc
	endbr64
	mov	eax, 0
	add	rsi, QWORD PTR 8[rdi]
	cmovs	rsi, rax
	mov	rax, QWORD PTR [rdi]
	mov	rdx, QWORD PTR [rax]
	mov	rax, QWORD PTR 16[rax]
	cmp	rdx, rsi
	jle	.L3117
	sal	rsi, 5
	add	rax, rsi
	ret
	.p2align 4,,10
	.p2align 3
.L3117:
.L3118:
	sal	rdx, 5
	lea	rax, -32[rax+rdx]
	ret
	.cfi_endproc
.LFE170:
	.size	GETTOKEN, .-GETTOKEN
	.p2align 4
	.globl	MATCH
	.type	MATCH, @function
MATCH:
.LFB171:
	.cfi_startproc
	endbr64
	mov	rdx, QWORD PTR 8[rdi]
	mov	rcx, QWORD PTR [rdi]
	xor	eax, eax
	test	rdx, rdx
	mov	r8, QWORD PTR [rcx]
	mov	rcx, QWORD PTR 16[rcx]
	cmovns	rax, rdx
	cmp	rax, r8
	jge	.L3120
	sal	rax, 5
	add	rax, rcx
.L3121:
.L3122:
	xor	ecx, ecx
	cmp	QWORD PTR 24[rax], rsi
	jne	.L3119
	add	rdx, 1
	mov	ecx, 1
	mov	QWORD PTR 8[rdi], rdx
.L3119:
	mov	eax, ecx
	ret
	.p2align 4,,10
	.p2align 3
.L3120:
	sal	r8, 5
	lea	rax, -32[rcx+r8]
	jmp	.L3121
	.cfi_endproc
.LFE171:
	.size	MATCH, .-MATCH
	.p2align 4
	.globl	MATCHWORD
	.type	MATCHWORD, @function
MATCHWORD:
.LFB172:
	.cfi_startproc
	endbr64
	push	r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	xor	edx, edx
	push	rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	push	rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	mov	rbx, rdi
	mov	rdi, rsi
	mov	rax, QWORD PTR 8[rbx]
	mov	rcx, QWORD PTR [rbx]
	test	rax, rax
	mov	rbp, QWORD PTR 16[rcx]
	cmovs	rax, rdx
	mov	rdx, QWORD PTR [rcx]
	cmp	rax, rdx
	jge	.L3125
.L3126:
	sal	rax, 5
	add	rbp, rax
	cmp	QWORD PTR 24[rbp], 0
	je	.L3127
.L3129:
	pop	rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	xor	eax, eax
	pop	rbp
	.cfi_def_cfa_offset 16
	pop	r12
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L3125:
	.cfi_restore_state
	sal	rdx, 5
	lea	rbp, -32[rbp+rdx]
	cmp	QWORD PTR 24[rbp], 0
	jne	.L3129
.L3127:
	xor	esi, esi
	call	fb_StrLcase2@PLT
	mov	rdi, rbp
	mov	r12, rax
	call	fb_TRIM@PLT
	xor	esi, esi
	mov	rdi, rax
	call	fb_StrLcase2@PLT
	mov	rcx, -1
	mov	rdx, r12
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L3129
.L3128:
	add	QWORD PTR 8[rbx], 1
	mov	eax, 1
	pop	rbx
	.cfi_def_cfa_offset 24
	pop	rbp
	.cfi_def_cfa_offset 16
	pop	r12
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE172:
	.size	MATCHWORD, .-MATCHWORD
	.section	.rodata.str1.1
.LC201:
	.string	"Expected token: "
.LC202:
	.string	" (got '"
.LC203:
	.string	"')"
	.text
	.p2align 4
	.globl	CONSUME
	.type	CONSUME, @function
CONSUME:
.LFB173:
	.cfi_startproc
	endbr64
	push	r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	mov	r12, rsi
	xor	edx, edx
	push	rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	push	rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	mov	rax, QWORD PTR 8[rdi]
	mov	rbx, rdi
	mov	rsi, QWORD PTR [rdi]
	test	rax, rax
	cmovns	rdx, rax
	mov	rcx, QWORD PTR [rsi]
	mov	rbp, QWORD PTR 16[rsi]
	cmp	rdx, rcx
	jge	.L3135
	sal	rdx, 5
	add	rbp, rdx
.L3136:
	cmp	QWORD PTR 24[rbp], r12
	je	.L3140
	mov	esi, 16
	lea	rdi, .LC201[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	xor	edx, edx
	mov	rsi, r12
	xor	edi, edi
	call	fb_PrintLongint@PLT
	mov	esi, 7
	lea	rdi, .LC202[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	xor	edx, edx
	mov	rsi, rbp
	xor	edi, edi
	call	fb_PrintString@PLT
	mov	esi, 2
	lea	rdi, .LC203[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	rax, QWORD PTR G_PARSEERROR$[rip]
	cmp	rax, 65534
	jg	.L3142
	add	rax, 1
	mov	QWORD PTR G_PARSEERROR$[rip], rax
.L3142:
	mov	rax, QWORD PTR 8[rbx]
.L3137:
.L3139:
.L3140:
	add	rax, 1
	mov	QWORD PTR 8[rbx], rax
	mov	rax, rbp
	pop	rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	pop	rbp
	.cfi_def_cfa_offset 16
	pop	r12
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L3135:
	.cfi_restore_state
	sal	rcx, 5
	lea	rbp, -32[rbp+rcx]
	jmp	.L3136
	.cfi_endproc
.LFE173:
	.size	CONSUME, .-CONSUME
	.p2align 4
	.globl	ADDSTMT
	.type	ADDSTMT, @function
ADDSTMT:
.LFB174:
	.cfi_startproc
	endbr64
.L3144:
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsi
	push	rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	mov	rbx, rdi
	sub	rsp, 8
	.cfi_def_cfa_offset 32
	mov	rsi, QWORD PTR 8[rdi]
	test	rsi, rsi
	jle	.L3145
	mov	rax, QWORD PTR [rdi]
	mov	rdi, QWORD PTR 16[rdi]
	cmp	rsi, rax
	jle	.L3151
.L3146:
.L3148:
	mov	QWORD PTR [rdi+rax*8], rbp
	add	QWORD PTR [rbx], 1
	add	rsp, 8
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	pop	rbx
	.cfi_def_cfa_offset 16
	pop	rbp
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L3151:
	.cfi_restore_state
	lea	rax, [rsi+rsi]
	sal	rsi, 4
	mov	QWORD PTR 8[rbx], rax
	call	realloc@PLT
	mov	QWORD PTR 16[rbx], rax
	mov	rdi, rax
	mov	rax, QWORD PTR [rbx]
	mov	QWORD PTR [rdi+rax*8], rbp
	add	QWORD PTR [rbx], 1
	add	rsp, 8
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	pop	rbx
	.cfi_def_cfa_offset 16
	pop	rbp
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L3145:
	.cfi_restore_state
	mov	QWORD PTR 8[rdi], 64
	mov	esi, 1
	mov	edi, 512
	call	calloc@PLT
	mov	QWORD PTR 16[rbx], rax
	mov	rdi, rax
	mov	rax, QWORD PTR [rbx]
	mov	QWORD PTR [rdi+rax*8], rbp
	add	QWORD PTR [rbx], 1
	add	rsp, 8
	.cfi_def_cfa_offset 24
	pop	rbx
	.cfi_def_cfa_offset 16
	pop	rbp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE174:
	.size	ADDSTMT, .-ADDSTMT
	.section	.rodata.str1.1
.LC204:
	.string	"pi"
.LC205:
	.string	"tau"
.LC206:
	.string	"euler"
.LC207:
	.string	"epsilon"
.LC208:
	.string	"null"
.LC209:
	.string	"inf"
.LC210:
	.string	"nan"
.LC211:
	.string	"true"
.LC212:
	.string	"false"
.LC213:
	.string	"and"
.LC214:
	.string	"or"
.LC215:
	.string	"xor"
.LC216:
	.string	"not"
.LC217:
	.string	"mod"
.LC218:
	.string	"div"
.LC219:
	.string	"to"
.LC220:
	.string	"step"
.LC221:
	.string	"then"
.LC222:
	.string	"else"
.LC223:
	.string	"elseif"
.LC224:
	.string	"endif"
.LC225:
	.string	"end"
.LC226:
	.string	"if"
.LC227:
	.string	"for"
.LC228:
	.string	"next"
.LC229:
	.string	"while"
.LC230:
	.string	"wend"
.LC231:
	.string	"do"
.LC232:
	.string	"loop"
.LC233:
	.string	"until"
.LC234:
	.string	"goto"
.LC235:
	.string	"gosub"
.LC236:
	.string	"return"
.LC237:
	.string	"print"
.LC238:
	.string	"line"
.LC239:
	.string	"let"
.LC240:
	.string	"dim"
.LC241:
	.string	"redim"
.LC242:
	.string	"preserve"
.LC243:
	.string	"erase"
.LC244:
	.string	"swap"
.LC245:
	.string	"inc"
.LC246:
	.string	"dec"
.LC247:
	.string	"break"
.LC248:
	.string	"continue"
.LC249:
	.string	"cycle"
.LC250:
	.string	"select"
.LC251:
	.string	"case"
.LC252:
	.string	"is"
.LC253:
	.string	"endselect"
.LC254:
	.string	"endsel"
.LC255:
	.string	"push"
.LC256:
	.string	"pop"
.LC257:
	.string	"insert"
.LC258:
	.string	"delete"
.LC259:
	.string	"sort"
.LC260:
	.string	"reverse"
.LC261:
	.string	"split"
.LC262:
	.string	"dict"
.LC263:
	.string	"dset"
.LC264:
	.string	"ddel"
.LC265:
	.string	"keyremove"
.LC266:
	.string	"dclear"
.LC267:
	.string	"dkeys"
.LC268:
	.string	"mat"
.LC269:
	.string	"open"
.LC270:
	.string	"close"
.LC271:
	.string	"seek"
.LC272:
	.string	"kill"
.LC273:
	.string	"name"
.LC274:
	.string	"as"
.LC275:
	.string	"cls"
.LC276:
	.string	"clear"
.LC277:
	.string	"color"
.LC278:
	.string	"colour"
.LC279:
	.string	"locate"
.LC280:
	.string	"at"
.LC281:
	.string	"inverse"
.LC282:
	.string	"normal"
.LC283:
	.string	"beep"
.LC284:
	.string	"bell"
.LC285:
	.string	"alert"
.LC286:
	.string	"sound"
.LC287:
	.string	"playsound"
.LC288:
	.string	"sleep"
.LC289:
	.string	"wait"
.LC290:
	.string	"pause"
.LC291:
	.string	"nop"
.LC292:
	.string	"stop"
.LC293:
	.string	"system"
.LC294:
	.string	"data"
.LC295:
	.string	"read"
.LC296:
	.string	"restore"
.LC297:
	.string	"type"
.LC298:
	.string	"endtype"
.LC299:
	.string	"exit"
.LC300:
	.string	"sub"
.LC301:
	.string	"endsub"
.LC302:
	.string	"function"
.LC303:
	.string	"endfunction"
.LC304:
	.string	"local"
.LC305:
	.string	"call"
.LC306:
	.string	"byval"
.LC307:
	.string	"byref"
	.text
	.p2align 4
	.globl	ISRESERVEDWORD
	.type	ISRESERVEDWORD, @function
ISRESERVEDWORD:
.LFB175:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	push	rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	sub	rsp, 40
	.cfi_def_cfa_offset 64
	call	fb_TRIM@PLT
	xor	esi, esi
	mov	rbx, rsp
	mov	rdi, rax
	call	fb_StrLcase2@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, rbx
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	ecx, 3
	lea	rdx, .LC204[rip]
	mov	rdi, rbx
	mov	rsi, -1
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L3599
.L3153:
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	mov	eax, 1
.L3152:
	add	rsp, 40
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	pop	rbx
	.cfi_def_cfa_offset 16
	pop	rbp
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L3599:
	.cfi_restore_state
.L3154:
	mov	ecx, 4
	lea	rdx, .LC205[rip]
	mov	rsi, -1
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3155:
	mov	ecx, 6
	lea	rdx, .LC206[rip]
	mov	rsi, -1
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3156:
	mov	ecx, 8
	lea	rdx, .LC207[rip]
	mov	rsi, -1
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3157:
	mov	ecx, 5
	lea	rdx, .LC208[rip]
	mov	rsi, -1
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3158:
	mov	ecx, 4
	lea	rdx, .LC209[rip]
	mov	rsi, -1
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3159:
	mov	ecx, 4
	lea	rdx, .LC210[rip]
	mov	rsi, -1
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3160:
	mov	ecx, 5
	lea	rdx, .LC211[rip]
	mov	rsi, -1
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3161:
	mov	ecx, 6
	lea	rdx, .LC212[rip]
	mov	rsi, -1
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3162:
	mov	ecx, 4
	lea	rdx, .LC213[rip]
	mov	rsi, -1
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3163:
	or	rsi, -1
	mov	ecx, 3
	lea	rdx, .LC214[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3164:
	or	rsi, -1
	mov	ecx, 4
	lea	rdx, .LC215[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3165:
	or	rsi, -1
	mov	ecx, 4
	lea	rdx, .LC216[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3166:
	or	rsi, -1
	mov	ecx, 4
	lea	rdx, .LC217[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3167:
	or	rsi, -1
	mov	ecx, 4
	lea	rdx, .LC218[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3168:
	or	rsi, -1
	mov	ecx, 3
	lea	rdx, .LC219[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3169:
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC220[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3170:
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC221[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3171:
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC222[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3172:
	or	rsi, -1
	mov	ecx, 7
	lea	rdx, .LC223[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3173:
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC224[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3174:
	or	rsi, -1
	mov	ecx, 4
	lea	rdx, .LC225[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3175:
	or	rsi, -1
	mov	ecx, 3
	lea	rdx, .LC226[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3176:
	or	rsi, -1
	mov	ecx, 4
	lea	rdx, .LC227[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3177:
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC228[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3178:
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC229[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3179:
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC230[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3180:
	or	rsi, -1
	mov	ecx, 3
	lea	rdx, .LC231[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3181:
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC232[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3182:
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC233[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3183:
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC234[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3184:
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC235[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3185:
	or	rsi, -1
	mov	ecx, 7
	lea	rdx, .LC236[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3186:
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC237[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3187:
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC93[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3188:
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC238[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3189:
	or	rsi, -1
	mov	ecx, 4
	lea	rdx, .LC239[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3190:
	or	rsi, -1
	mov	ecx, 4
	lea	rdx, .LC240[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3191:
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC241[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3192:
	or	rsi, -1
	mov	ecx, 9
	lea	rdx, .LC242[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3193:
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC243[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3194:
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC244[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3195:
	or	rsi, -1
	mov	ecx, 4
	lea	rdx, .LC245[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3196:
	or	rsi, -1
	mov	ecx, 4
	lea	rdx, .LC246[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3197:
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC247[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3198:
	or	rsi, -1
	mov	ecx, 9
	lea	rdx, .LC248[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3199:
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC249[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3200:
	or	rsi, -1
	mov	ecx, 7
	lea	rdx, .LC250[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3201:
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC251[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3202:
	or	rsi, -1
	mov	ecx, 3
	lea	rdx, .LC252[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3203:
	or	rsi, -1
	mov	ecx, 10
	lea	rdx, .LC253[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3204:
	or	rsi, -1
	mov	ecx, 7
	lea	rdx, .LC254[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3205:
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC255[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3206:
	lea	rbp, .LC97[rip]
	or	rsi, -1
	mov	ecx, 7
	mov	rdi, rbx
	mov	rdx, rbp
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3207:
	or	rsi, -1
	mov	ecx, 4
	lea	rdx, .LC256[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3208:
	or	rsi, -1
	mov	ecx, 7
	lea	rdx, .LC257[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3209:
	or	rsi, -1
	mov	ecx, 7
	lea	rdx, .LC258[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3210:
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC259[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3211:
	or	rsi, -1
	mov	ecx, 8
	lea	rdx, .LC260[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3212:
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC261[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3213:
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC262[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3214:
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC263[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3215:
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC264[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3216:
	or	rsi, -1
	mov	ecx, 10
	lea	rdx, .LC265[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3217:
	or	rsi, -1
	mov	ecx, 7
	lea	rdx, .LC266[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3218:
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC267[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3219:
	or	rsi, -1
	mov	ecx, 4
	lea	rdx, .LC268[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3220:
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC269[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3221:
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC270[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3222:
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC271[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3223:
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC272[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3224:
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC273[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3225:
	or	rsi, -1
	mov	ecx, 3
	lea	rdx, .LC274[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3226:
	or	rsi, -1
	mov	ecx, 7
	lea	rdx, .LC99[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3227:
	or	rsi, -1
	mov	ecx, 7
	lea	rdx, .LC94[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3228:
	or	rsi, -1
	mov	ecx, 7
	mov	rdx, rbp
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3229:
	or	rsi, -1
	mov	ecx, 7
	lea	rdx, .LC102[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3230:
	or	rsi, -1
	mov	ecx, 4
	lea	rdx, .LC275[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3231:
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC276[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3232:
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC277[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3233:
	or	rsi, -1
	mov	ecx, 7
	lea	rdx, .LC278[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3234:
	or	rsi, -1
	mov	ecx, 7
	lea	rdx, .LC279[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3235:
	or	rsi, -1
	mov	ecx, 3
	lea	rdx, .LC280[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3236:
	or	rsi, -1
	mov	ecx, 8
	lea	rdx, .LC281[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3237:
	or	rsi, -1
	mov	ecx, 7
	lea	rdx, .LC282[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3238:
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC283[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3239:
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC284[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3240:
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC285[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3241:
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC286[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3242:
	or	rsi, -1
	mov	ecx, 10
	lea	rdx, .LC287[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3243:
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC288[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3244:
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC289[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3245:
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC290[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3246:
	or	rsi, -1
	mov	ecx, 4
	lea	rdx, .LC291[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3247:
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC292[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3248:
	or	rsi, -1
	mov	ecx, 7
	lea	rdx, .LC293[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3249:
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC294[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3250:
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC295[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3251:
	or	rsi, -1
	mov	ecx, 8
	lea	rdx, .LC296[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3252:
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC297[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3253:
	or	rsi, -1
	mov	ecx, 8
	lea	rdx, .LC298[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3254:
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC299[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3255:
	or	rsi, -1
	mov	ecx, 7
	lea	rdx, .LC26[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3256:
	or	rsi, -1
	mov	ecx, 4
	lea	rdx, .LC300[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3257:
	or	rsi, -1
	mov	ecx, 7
	lea	rdx, .LC301[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3258:
	or	rsi, -1
	mov	ecx, 9
	lea	rdx, .LC302[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3259:
	or	rsi, -1
	mov	ecx, 12
	lea	rdx, .LC303[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3260:
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC304[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3261:
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC305[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3262:
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC306[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
.L3263:
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC307[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3153
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	xor	eax, eax
	jmp	.L3152
	.cfi_endproc
.LFE175:
	.size	ISRESERVEDWORD, .-ISRESERVEDWORD
	.p2align 4
	.globl	MAKEBINOP
	.type	MAKEBINOP, @function
MAKEBINOP:
.LFB176:
	.cfi_startproc
	endbr64
	push	r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	mov	r13, rdi
	mov	edi, 48
	push	r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	mov	r12, rsi
	mov	esi, 1
	push	rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	mov	rbp, rdx
	push	rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	sub	rsp, 8
	.cfi_def_cfa_offset 48
	call	calloc@PLT
	mov	rdx, r13
	xor	r8d, r8d
	mov	rcx, -1
	mov	QWORD PTR [rax], 3
	mov	rbx, rax
	lea	rdi, 8[rax]
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	QWORD PTR 32[rbx], r12
	mov	rax, rbx
	mov	QWORD PTR 40[rbx], rbp
	add	rsp, 8
	.cfi_def_cfa_offset 40
	pop	rbx
	.cfi_def_cfa_offset 32
	pop	rbp
	.cfi_def_cfa_offset 24
	pop	r12
	.cfi_def_cfa_offset 16
	pop	r13
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE176:
	.size	MAKEBINOP, .-MAKEBINOP
	.p2align 4
	.globl	EXPRESSION
	.type	EXPRESSION, @function
EXPRESSION:
.LFB187:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	mov	r13, rdi
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 72
	.cfi_def_cfa_offset 128
	call	XOREXPR
	mov	rbp, rsp
	mov	r14, rax
	jmp	.L3603
	.p2align 4,,10
	.p2align 3
.L3607:
	lea	r12, 32[rsp]
	mov	rdi, r13
	call	XOREXPR
	pxor	xmm0, xmm0
	xor	r8d, r8d
	mov	rdi, r12
	mov	ecx, 3
	lea	rdx, .LC214[rip]
	movaps	XMMWORD PTR 32[rsp], xmm0
	mov	r15, rax
	mov	QWORD PTR 48[rsp], 0
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	esi, 1
	mov	edi, 48
	call	calloc@PLT
	xor	r8d, r8d
	mov	rdx, r12
	mov	rcx, -1
	mov	QWORD PTR [rax], 3
	mov	rbx, rax
	lea	rdi, 8[rax]
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	QWORD PTR 32[rbx], r14
	mov	rdi, r12
	mov	r14, rbx
	mov	QWORD PTR 40[rbx], r15
	call	fb_StrDelete@PLT
.L3603:
	pxor	xmm0, xmm0
	xor	r8d, r8d
	mov	ecx, 3
	mov	rdi, rbp
	lea	rdx, .LC214[rip]
	mov	rsi, -1
	movaps	XMMWORD PTR 0[rbp], xmm0
	mov	QWORD PTR 16[rbp], 0
	call	fb_StrAssign@PLT
	mov	rdi, r13
	mov	rsi, rbp
	call	MATCHWORD
	mov	rdi, rbp
	mov	ebx, eax
	call	fb_StrDelete@PLT
	test	bl, bl
	jne	.L3607
	add	rsp, 72
	.cfi_def_cfa_offset 56
	mov	rax, r14
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE187:
	.size	EXPRESSION, .-EXPRESSION
	.section	.rodata.str1.8
	.align 8
.LC309:
	.string	"Unexpected token in expression: '"
	.align 8
.LC310:
	.string	"Expected field name after array element"
	.section	.rodata.str1.1
.LC311:
	.string	"Expected field name after '.'"
	.text
	.p2align 4
	.globl	ATOMIC
	.type	ATOMIC, @function
ATOMIC:
.LFB177:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	xor	eax, eax
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	mov	rbx, rdi
	sub	rsp, 184
	.cfi_def_cfa_offset 240
	mov	rdx, QWORD PTR 8[rdi]
	mov	rsi, QWORD PTR [rdi]
	test	rdx, rdx
	mov	rcx, QWORD PTR [rsi]
	mov	rbp, QWORD PTR 16[rsi]
	cmovns	rax, rdx
	cmp	rcx, rax
	jle	.L3609
.L3610:
	sal	rax, 5
	add	rbp, rax
	mov	rax, QWORD PTR 24[rbp]
	cmp	rax, 1
	je	.L3611
.L3698:
	cmp	rax, 2
	je	.L3696
	cmp	rax, 4
	je	.L3625
	test	rax, rax
	jne	.L3697
	mov	rdi, rbp
	lea	r12, 16[rsp]
	lea	rbp, 48[rsp]
	call	fb_TRIM@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rsi, -1
	mov	rdx, rax
	mov	rdi, r12
	lea	r14, .LC211[rip]
	call	fb_StrInit@PLT
	xor	esi, esi
	mov	rdi, r12
	call	fb_StrLcase2@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, rbp
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	add	QWORD PTR 8[rbx], 1
	mov	rdx, r14
	mov	rdi, rbp
	mov	ecx, 5
	mov	rsi, -1
	call	fb_StrCompare@PLT
	lea	rdx, .LC212[rip]
	mov	ecx, 6
	mov	rdi, rbp
	mov	rsi, -1
	mov	r13d, eax
	call	fb_StrCompare@PLT
	cmp	r13d, 1
	mov	edx, eax
	sbb	eax, eax
	cmp	edx, 1
	sbb	edx, edx
	or	eax, edx
	jne	.L3630
	mov	rdx, QWORD PTR 8[rbx]
	mov	rsi, QWORD PTR [rbx]
	xor	eax, eax
	test	rdx, rdx
	mov	rcx, QWORD PTR [rsi]
	mov	rdi, QWORD PTR 16[rsi]
	cmovns	rax, rdx
	cmp	rax, rcx
	jge	.L3631
	sal	rax, 5
	add	rdi, rax
.L3632:
	mov	rax, QWORD PTR 24[rdi]
	cmp	rax, 4
	je	.L3633
	cmp	rax, 3
	je	.L3634
.L3672:
	mov	esi, 1
	mov	edi, 32
	call	calloc@PLT
	xor	r8d, r8d
	mov	rdx, r12
	mov	rcx, -1
	mov	QWORD PTR [rax], 2
	lea	rdi, 8[rax]
	mov	rsi, -1
	mov	r13, rax
	call	fb_StrAssign@PLT
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	mov	rdi, r12
	call	fb_StrDelete@PLT
.L3608:
	add	rsp, 184
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	mov	rax, r13
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L3609:
	.cfi_restore_state
	sal	rcx, 5
	lea	rbp, -32[rbp+rcx]
	mov	rax, QWORD PTR 24[rbp]
	cmp	rax, 1
	jne	.L3698
.L3611:
	add	rdx, 1
	mov	rdi, rbp
	mov	QWORD PTR 8[rbx], rdx
	lea	rbx, 112[rsp]
	call	fb_TRIM@PLT
	xor	esi, esi
	mov	rdi, rax
	call	fb_StrLcase2@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, rbx
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	esi, 1
	mov	rdi, rbx
	call	fb_RIGHT@PLT
	mov	ecx, 2
	lea	rdx, .LC35[rip]
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L3699
	mov	rsi, -1
	mov	rdi, rbx
	lea	rbp, 144[rsp]
	call	fb_StrLen@PLT
	mov	rdi, rbx
	lea	rsi, -1[rax]
	call	fb_LEFT@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, rbp
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	esi, 1
	lea	rdi, .LC21[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	rsi, rbp
	mov	edi, 1
	mov	rdx, rax
	call	fb_StrInstr@PLT
	mov	esi, 1
	mov	edi, 24
	mov	r12, rax
	call	calloc@PLT
	mov	QWORD PTR [rax], 7
	mov	r13, rax
	test	r12, r12
	jle	.L3700
	lea	rsi, -1[r12]
	mov	rdi, rbp
	call	fb_LEFT@PLT
	mov	rdi, rax
	call	fb_VAL@PLT
	call	nearbyint@PLT
	lea	rsi, 1[r12]
	mov	rdx, -1
	mov	rdi, rbp
	cvttsd2si	rax, xmm0
	mov	QWORD PTR 8[r13], rax
	call	fb_StrMid@PLT
	mov	rdi, rax
	call	fb_VAL@PLT
	call	nearbyint@PLT
	lea	rsi, 16[r13]
	lea	rdi, 8[r13]
	cvttsd2si	rax, xmm0
	mov	QWORD PTR 16[r13], rax
	call	RNORMALIZE_
.L3620:
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	jmp	.L3608
	.p2align 4,,10
	.p2align 3
.L3625:
	add	rdx, 1
	mov	rdi, rbx
	mov	QWORD PTR 8[rbx], rdx
	call	EXPRESSION
	mov	esi, 5
	mov	rdi, rbx
	mov	r13, rax
	call	CONSUME
	jmp	.L3608
	.p2align 4,,10
	.p2align 3
.L3699:
	mov	esi, 1
	mov	rdi, rbx
	call	fb_RIGHT@PLT
	mov	ecx, 2
	lea	rdx, .LC44[rip]
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	mov	esi, 1
	mov	rdi, rbx
	mov	ebp, eax
	call	fb_RIGHT@PLT
	lea	rdx, .LC45[rip]
	mov	ecx, 2
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	cmp	ebp, 1
	mov	edx, eax
	sbb	eax, eax
	cmp	edx, 1
	sbb	edx, edx
	or	eax, edx
	jne	.L3701
	mov	esi, 1
	mov	edi, 16
	call	calloc@PLT
	mov	rdi, rbx
	mov	r13, rax
	call	fb_VAL@PLT
	mov	rdi, rbx
	movsd	QWORD PTR 8[r13], xmm0
	call	fb_StrDelete@PLT
	jmp	.L3608
	.p2align 4,,10
	.p2align 3
.L3630:
	mov	esi, 1
	mov	edi, 16
	call	calloc@PLT
	mov	ecx, 5
	mov	rdx, r14
	mov	rdi, rbp
	mov	QWORD PTR [rax], 5
	mov	rsi, -1
	mov	r13, rax
	call	fb_StrCompare@PLT
	mov	rdi, rbp
	test	eax, eax
	sete	BYTE PTR 8[r13]
	call	fb_StrDelete@PLT
	mov	rdi, r12
	call	fb_StrDelete@PLT
	jmp	.L3608
	.p2align 4,,10
	.p2align 3
.L3696:
	add	rdx, 1
	mov	esi, 1
	mov	edi, 32
	mov	QWORD PTR 8[rbx], rdx
	call	calloc@PLT
	xor	r8d, r8d
	mov	rdx, rbp
	mov	rcx, -1
	mov	QWORD PTR [rax], 1
	lea	rdi, 8[rax]
	mov	rsi, -1
	mov	r13, rax
	call	fb_StrAssign@PLT
	jmp	.L3608
	.p2align 4,,10
	.p2align 3
.L3631:
	sal	rcx, 5
	lea	rdi, -32[rdi+rcx]
	jmp	.L3632
	.p2align 4,,10
	.p2align 3
.L3701:
	mov	esi, 1
	mov	edi, 24
	call	calloc@PLT
	mov	rdi, rbx
	mov	rsi, -1
	mov	QWORD PTR [rax], 6
	mov	r13, rax
	mov	QWORD PTR 8[rax], 0x000000000
	call	fb_StrLen@PLT
	mov	rdi, rbx
	lea	rsi, -1[rax]
	call	fb_LEFT@PLT
	mov	rdi, rax
	call	fb_VAL@PLT
	mov	rdi, rbx
	movsd	QWORD PTR 16[r13], xmm0
	call	fb_StrDelete@PLT
	jmp	.L3608
	.p2align 4,,10
	.p2align 3
.L3700:
	mov	esi, 1
	lea	rdi, .LC40[rip]
	lea	r15, 16[r13]
	call	fb_StrAllocTempDescZEx@PLT
	mov	rsi, rbp
	mov	edi, 1
	lea	r12, 8[r13]
	mov	rdx, rax
	call	fb_StrInstr@PLT
	mov	esi, 1
	lea	rdi, .LC41[rip]
	mov	r14, rax
	call	fb_StrAllocTempDescZEx@PLT
	mov	rsi, rbp
	mov	edi, 1
	mov	rdx, rax
	call	fb_StrInstr@PLT
	mov	rdx, rax
	xor	eax, eax
	test	r14, r14
	setg	al
	neg	eax
	test	rdx, rdx
	setg	dl
	movzx	edx, dl
	neg	edx
	or	eax, edx
	je	.L3618
	mov	rdi, rbp
	call	fb_VAL@PLT
	pxor	xmm1, xmm1
	ucomisd	xmm0, xmm1
	jp	.L3677
	je	.L3621
.L3677:
	mov	rsi, r15
	mov	rdi, r12
	call	RFROMDOUBLE_.part.0
	jmp	.L3620
	.p2align 4,,10
	.p2align 3
.L3633:
	add	rdx, 1
	mov	esi, 1
	mov	edi, 168
	mov	QWORD PTR 8[rbx], rdx
	call	calloc@PLT
	xor	r8d, r8d
	mov	rdx, rbp
	mov	rcx, -1
	mov	QWORD PTR [rax], 4
	lea	r14, 8[rax]
	mov	rsi, -1
	mov	r13, rax
	mov	rdi, r14
	call	fb_StrAssign@PLT
	mov	rax, QWORD PTR 8[rbx]
	mov	rdx, QWORD PTR [rbx]
	xor	ecx, ecx
	mov	QWORD PTR 160[r13], 0
	test	rax, rax
	mov	rdi, QWORD PTR [rdx]
	cmovns	rcx, rax
	cmp	rcx, rdi
	jl	.L3636
	mov	rsi, QWORD PTR 16[rdx]
	mov	rcx, rdi
	sal	rcx, 5
	lea	rcx, -32[rsi+rcx]
.L3638:
	cmp	QWORD PTR 24[rcx], 5
	je	.L3702
.L3639:
	xor	r15d, r15d
	test	rax, rax
	cmovns	r15, rax
	cmp	r15, rdi
	jge	.L3641
	sal	r15, 5
	add	r15, rsi
	mov	rcx, QWORD PTR 24[r15]
	cmp	rcx, 17
	je	.L3643
.L3646:
	test	rcx, rcx
	jne	.L3647
	lea	rcx, 1[rax]
	xor	r8d, r8d
	test	rcx, rcx
	cmovs	rcx, r8
	cmp	rcx, rdi
	jge	.L3648
	sal	rcx, 5
	add	rcx, rsi
.L3649:
	cmp	QWORD PTR 24[rcx], 4
	jne	.L3647
	add	rax, 2
	mov	ecx, 0
	cmovs	rax, rcx
	cmp	rax, rdi
	jge	.L3650
	sal	rax, 5
	add	rax, rsi
.L3651:
	cmp	QWORD PTR 24[rax], 5
	je	.L3652
	.p2align 4,,10
	.p2align 3
.L3647:
	cmp	QWORD PTR 160[r13], 15
	jle	.L3653
	mov	rax, QWORD PTR 8[rbx]
.L3654:
.L3657:
.L3658:
	xor	ecx, ecx
	test	rax, rax
	mov	rdi, QWORD PTR [rdx]
	cmovns	rcx, rax
	cmp	rcx, rdi
	jge	.L3659
	sal	rcx, 5
	cmp	QWORD PTR 24[rsi+rcx], 6
	je	.L3661
.L3660:
	mov	esi, 5
	mov	rdi, rbx
	call	CONSUME
	mov	rax, QWORD PTR 8[rbx]
	mov	rdx, QWORD PTR [rbx]
.L3640:
.L3662:
	xor	ecx, ecx
	test	rax, rax
	mov	rdi, QWORD PTR 16[rdx]
	cmovs	rax, rcx
	mov	rcx, QWORD PTR [rdx]
	cmp	rax, rcx
	jge	.L3663
	sal	rax, 5
	add	rdi, rax
.L3664:
	cmp	QWORD PTR 24[rdi], 3
	je	.L3703
.L3695:
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	mov	rdi, r12
	call	fb_StrDelete@PLT
	jmp	.L3608
	.p2align 4,,10
	.p2align 3
.L3697:
	mov	esi, 33
	lea	rdi, .LC309[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	xor	edx, edx
	mov	rsi, rbp
	xor	edi, edi
	call	fb_PrintString@PLT
	mov	esi, 1
	lea	rdi, .LC32[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	rax, QWORD PTR G_PARSEERROR$[rip]
	cmp	rax, 65534
	jg	.L3628
	add	rax, 1
	mov	QWORD PTR G_PARSEERROR$[rip], rax
.L3628:
.L3624:
	add	QWORD PTR 8[rbx], 1
	xor	r13d, r13d
	jmp	.L3608
	.p2align 4,,10
	.p2align 3
.L3618:
	mov	rdi, rbp
	call	fb_VAL@PLT
	call	nearbyint@PLT
	mov	QWORD PTR 16[r13], 1
	mov	rsi, r15
	mov	rdi, r12
	cvttsd2si	rax, xmm0
	mov	QWORD PTR 8[r13], rax
	call	RNORMALIZE_
	jmp	.L3620
	.p2align 4,,10
	.p2align 3
.L3636:
	mov	rsi, QWORD PTR 16[rdx]
	sal	rcx, 5
	add	rcx, rsi
	jmp	.L3638
	.p2align 4,,10
	.p2align 3
.L3641:
	mov	rcx, rdi
	sal	rcx, 5
	lea	r15, -32[rsi+rcx]
	mov	rcx, QWORD PTR 24[r15]
	cmp	rcx, 17
	jne	.L3646
.L3643:
	add	rax, 1
	mov	r15d, 0
	mov	QWORD PTR 8[rbx], rax
	cmovns	r15, rax
	mov	rdi, QWORD PTR [rdx]
	mov	rsi, QWORD PTR 16[rdx]
	cmp	r15, rdi
	jge	.L3645
	sal	r15, 5
	add	r15, rsi
	mov	rcx, QWORD PTR 24[r15]
	jmp	.L3646
	.p2align 4,,10
	.p2align 3
.L3663:
	sal	rcx, 5
	lea	rdi, -32[rdi+rcx]
	jmp	.L3664
	.p2align 4,,10
	.p2align 3
.L3659:
	sal	rdi, 5
	cmp	QWORD PTR -8[rsi+rdi], 6
	jne	.L3660
.L3661:
	add	rax, 1
	mov	QWORD PTR 8[rbx], rax
	mov	rdi, QWORD PTR [rdx]
	mov	rsi, QWORD PTR 16[rdx]
	jmp	.L3639
	.p2align 4,,10
	.p2align 3
.L3653:
	mov	rdi, rbx
	call	EXPRESSION
	mov	rdx, QWORD PTR 160[r13]
	mov	QWORD PTR 32[r13+rdx*8], rax
	mov	rdx, QWORD PTR [rbx]
	add	QWORD PTR 160[r13], 1
	mov	rax, QWORD PTR 8[rbx]
	mov	rsi, QWORD PTR 16[rdx]
	jmp	.L3658
.L3669:
.L3671:
	.p2align 4,,10
	.p2align 3
.L3634:
	lea	rax, .LC40[rip]
	mov	ecx, 2
	mov	rsi, -1
	mov	rdx, rax
	mov	QWORD PTR 8[rsp], rax
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L3672
	mov	rax, QWORD PTR 8[rbx]
	mov	rcx, QWORD PTR [rbx]
	mov	edx, 0
	add	rax, 1
	mov	QWORD PTR 8[rbx], rax
	cmovs	rax, rdx
	mov	rdx, QWORD PTR [rcx]
	cmp	rax, rdx
	jge	.L3673
	sal	rax, 5
	add	rax, QWORD PTR 16[rcx]
	mov	rdi, rax
.L3674:
	cmp	QWORD PTR 24[rdi], 0
	jne	.L3675
	call	fb_TRIM@PLT
	lea	r14, 144[rsp]
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdx, rax
	mov	rdi, r14
	mov	rsi, -1
	call	fb_StrInit@PLT
	add	QWORD PTR 8[rbx], 1
	mov	esi, 1
	mov	edi, 32
	call	calloc@PLT
	mov	rcx, QWORD PTR 8[rsp]
	lea	rdi, 80[rsp]
	mov	rsi, r12
	mov	QWORD PTR [rax], 2
	pxor	xmm0, xmm0
	mov	r8d, 2
	mov	r13, rax
	mov	rdx, -1
	movaps	XMMWORD PTR 80[rsp], xmm0
	mov	QWORD PTR 96[rsp], 0
	call	fb_StrConcat@PLT
	pxor	xmm0, xmm0
	mov	rcx, r14
	lea	rdi, 112[rsp]
	mov	rsi, rax
	mov	r8, -1
	movaps	XMMWORD PTR 112[rsp], xmm0
	mov	rdx, -1
	mov	QWORD PTR 128[rsp], 0
	call	fb_StrConcat@PLT
	lea	rdi, 8[r13]
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	rdi, r14
	call	fb_StrDelete@PLT
	jmp	.L3695
	.p2align 4,,10
	.p2align 3
.L3702:
	add	rax, 1
	mov	QWORD PTR 8[rbx], rax
	jmp	.L3662
	.p2align 4,,10
	.p2align 3
.L3621:
	movdqa	xmm0, XMMWORD PTR .LC308[rip]
	movups	XMMWORD PTR 8[r13], xmm0
	jmp	.L3620
	.p2align 4,,10
	.p2align 3
.L3648:
	mov	rcx, rdi
	sal	rcx, 5
	lea	rcx, -32[rsi+rcx]
	jmp	.L3649
	.p2align 4,,10
	.p2align 3
.L3703:
	lea	rax, .LC40[rip]
	mov	ecx, 2
	mov	rsi, -1
	mov	rdx, rax
	mov	QWORD PTR 8[rsp], rax
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L3695
	mov	rax, QWORD PTR 8[rbx]
	mov	edx, 0
	add	rax, 1
	cmovns	rdx, rax
	mov	QWORD PTR 8[rbx], rax
	mov	rdi, rdx
	mov	rdx, QWORD PTR [rbx]
	mov	rax, QWORD PTR [rdx]
	cmp	rdi, rax
	jge	.L3666
	sal	rdi, 5
	add	rdi, QWORD PTR 16[rdx]
.L3667:
	cmp	QWORD PTR 24[rdi], 0
	jne	.L3668
	call	fb_TRIM@PLT
	lea	r15, 144[rsp]
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdx, rax
	mov	rdi, r15
	mov	rsi, -1
	call	fb_StrInit@PLT
	add	QWORD PTR 8[rbx], 1
	xor	esi, esi
	mov	rdi, r15
	call	fb_StrLcase2@PLT
	mov	rcx, QWORD PTR 8[rsp]
	lea	rdi, 80[rsp]
	mov	rsi, rbp
	pxor	xmm0, xmm0
	mov	r8d, 2
	mov	rdx, -1
	mov	rbx, rax
	movaps	XMMWORD PTR 80[rsp], xmm0
	mov	QWORD PTR 96[rsp], 0
	call	fb_StrConcat@PLT
	pxor	xmm0, xmm0
	mov	rcx, rbx
	lea	rdi, 112[rsp]
	mov	rsi, rax
	mov	r8, -1
	movaps	XMMWORD PTR 112[rsp], xmm0
	mov	rdx, -1
	mov	QWORD PTR 128[rsp], 0
	call	fb_StrConcat@PLT
	mov	rdi, r14
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	rdi, r15
	call	fb_StrDelete@PLT
	jmp	.L3695
	.p2align 4,,10
	.p2align 3
.L3645:
	mov	rcx, rdi
	sal	rcx, 5
	lea	r15, -32[rsi+rcx]
	mov	rcx, QWORD PTR 24[r15]
	jmp	.L3646
.L3675:
	mov	esi, 29
	lea	rdi, .LC311[rip]
	xor	r13d, r13d
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	mov	rdi, r12
	call	fb_StrDelete@PLT
	jmp	.L3608
.L3673:
	mov	rax, QWORD PTR 16[rcx]
	sal	rdx, 5
	lea	rdi, -32[rax+rdx]
	jmp	.L3674
.L3650:
	sal	rdi, 5
	lea	rax, -32[rsi+rdi]
	jmp	.L3651
.L3652:
	mov	esi, 1
	mov	edi, 32
	call	calloc@PLT
	mov	rdi, r15
	mov	QWORD PTR [rax], 1
	mov	QWORD PTR 8[rsp], rax
	call	fb_TRIM@PLT
	mov	r15, QWORD PTR 8[rsp]
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdx, rax
	mov	rsi, -1
	lea	rdi, 8[r15]
	call	fb_StrAssign@PLT
	mov	rax, QWORD PTR 160[r13]
	cmp	rax, 15
	jg	.L3656
	mov	QWORD PTR 32[r13+rax*8], r15
	add	QWORD PTR 160[r13], 1
.L3655:
.L3656:
	mov	rax, QWORD PTR 8[rbx]
	mov	rdx, QWORD PTR [rbx]
	add	rax, 3
	mov	QWORD PTR 8[rbx], rax
	mov	rsi, QWORD PTR 16[rdx]
	jmp	.L3658
.L3668:
	mov	esi, 39
	lea	rdi, .LC310[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	mov	rdi, r12
	call	fb_StrDelete@PLT
	jmp	.L3608
.L3666:
	mov	rdx, QWORD PTR 16[rdx]
	sal	rax, 5
	lea	rdi, -32[rdx+rax]
	jmp	.L3667
	.cfi_endproc
.LFE177:
	.size	ATOMIC, .-ATOMIC
	.p2align 4
	.globl	UNARYEXPR
	.type	UNARYEXPR, @function
UNARYEXPR:
.LFB179:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	xor	edx, edx
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	mov	rbx, rdi
	sub	rsp, 72
	.cfi_def_cfa_offset 128
	mov	rax, QWORD PTR 8[rdi]
	mov	rcx, QWORD PTR [rdi]
	test	rax, rax
	mov	rbp, QWORD PTR 16[rcx]
	cmovs	rax, rdx
	mov	rdx, QWORD PTR [rcx]
	cmp	rax, rdx
	jge	.L3705
.L3706:
	sal	rax, 5
	add	rbp, rax
	cmp	QWORD PTR 24[rbp], 3
	je	.L3707
.L3710:
	mov	rdi, rbx
	call	ATOMIC
	mov	rdi, QWORD PTR 8[rbx]
	mov	rdx, QWORD PTR [rbx]
	mov	r12, rax
	xor	eax, eax
	test	rdi, rdi
	cmovs	rdi, rax
	mov	rax, QWORD PTR [rdx]
	cmp	rdi, rax
	jl	.L3708
.L3712:
	mov	rdx, QWORD PTR 16[rdx]
	sal	rax, 5
	lea	rbp, -32[rdx+rax]
	cmp	QWORD PTR 24[rbp], 3
	je	.L3724
.L3704:
	add	rsp, 72
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	mov	rax, r12
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L3705:
	.cfi_restore_state
	sal	rdx, 5
	lea	rbp, -32[rbp+rdx]
	cmp	QWORD PTR 24[rbp], 3
	jne	.L3710
.L3707:
	lea	r13, .LC42[rip]
	mov	ecx, 2
	mov	rdi, rbp
	mov	rsi, -1
	mov	rdx, r13
	lea	r14, .LC43[rip]
	call	fb_StrCompare@PLT
	mov	rdx, r14
	mov	ecx, 2
	mov	rdi, rbp
	mov	rsi, -1
	mov	r12d, eax
	call	fb_StrCompare@PLT
	cmp	r12d, 1
	mov	edx, eax
	sbb	eax, eax
	cmp	edx, 1
	sbb	edx, edx
	or	eax, edx
	je	.L3710
	lea	r15, 32[rsp]
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdx, rbp
	mov	rsi, -1
	mov	rdi, r15
	call	fb_StrInit@PLT
	add	QWORD PTR 8[rbx], 1
	mov	rdi, rbx
	call	UNARYEXPR
	mov	ecx, 2
	mov	rdx, r13
	mov	rdi, r15
	mov	rsi, -1
	mov	r12, rax
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3716
	mov	rbp, rsp
	mov	esi, 1
	mov	edi, 16
	call	calloc@PLT
	pxor	xmm0, xmm0
	xor	r8d, r8d
	mov	rdx, r14
	mov	ecx, 2
	mov	rdi, rbp
	movaps	XMMWORD PTR [rsp], xmm0
	mov	r13, rax
	mov	QWORD PTR 16[rsp], 0
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	esi, 1
	mov	edi, 48
	call	calloc@PLT
	xor	r8d, r8d
	mov	rdx, rbp
	mov	rcx, -1
	mov	QWORD PTR [rax], 3
	mov	rbx, rax
	mov	rsi, -1
	lea	rdi, 8[rax]
	call	fb_StrAssign@PLT
	mov	QWORD PTR 40[rbx], r12
	mov	rdi, rbp
	mov	r12, rbx
	mov	QWORD PTR 32[rbx], r13
	call	fb_StrDelete@PLT
	mov	rdi, r15
	call	fb_StrDelete@PLT
	jmp	.L3704
	.p2align 4,,10
	.p2align 3
.L3708:
	sal	rdi, 5
	add	rdi, QWORD PTR 16[rdx]
	mov	rbp, rdi
	cmp	QWORD PTR 24[rbp], 3
	jne	.L3704
.L3724:
	lea	r14, .LC64[rip]
	mov	ecx, 2
	mov	rsi, -1
	mov	rdi, rbp
	mov	rdx, r14
	call	fb_StrCompare@PLT
	lea	rdx, .LC61[rip]
	mov	ecx, 3
	mov	rdi, rbp
	mov	rsi, -1
	mov	r13d, eax
	call	fb_StrCompare@PLT
	cmp	r13d, 1
	mov	edx, eax
	sbb	eax, eax
	cmp	edx, 1
	sbb	edx, edx
	or	eax, edx
	je	.L3704
	add	QWORD PTR 8[rbx], 1
	mov	rdi, rbx
	lea	rbp, 32[rsp]
	call	UNARYEXPR
	pxor	xmm0, xmm0
	xor	r8d, r8d
	mov	rdx, r14
	mov	ecx, 2
	mov	rdi, rbp
	movaps	XMMWORD PTR 32[rsp], xmm0
	mov	r13, rax
	mov	QWORD PTR 48[rsp], 0
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	esi, 1
	mov	edi, 48
	call	calloc@PLT
	xor	r8d, r8d
	mov	rdx, rbp
	mov	rcx, -1
	mov	QWORD PTR [rax], 3
	mov	rbx, rax
	lea	rdi, 8[rax]
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	QWORD PTR 32[rbx], r12
	mov	rdi, rbp
	mov	r12, rbx
	mov	QWORD PTR 40[rbx], r13
	call	fb_StrDelete@PLT
	jmp	.L3704
	.p2align 4,,10
	.p2align 3
.L3716:
.L3715:
	mov	rdi, r15
	call	fb_StrDelete@PLT
	jmp	.L3704
	.cfi_endproc
.LFE179:
	.size	UNARYEXPR, .-UNARYEXPR
	.p2align 4
	.globl	POWEREXPR
	.type	POWEREXPR, @function
POWEREXPR:
.LFB178:
	.cfi_startproc
	endbr64
	push	r14
	.cfi_def_cfa_offset 16
	.cfi_offset 14, -16
	push	r13
	.cfi_def_cfa_offset 24
	.cfi_offset 13, -24
	push	r12
	.cfi_def_cfa_offset 32
	.cfi_offset 12, -32
	push	rbp
	.cfi_def_cfa_offset 40
	.cfi_offset 6, -40
	mov	rbp, rdi
	push	rbx
	.cfi_def_cfa_offset 48
	.cfi_offset 3, -48
	sub	rsp, 32
	.cfi_def_cfa_offset 80
	call	ATOMIC
	mov	rdi, QWORD PTR 8[rbp]
	mov	rdx, QWORD PTR 0[rbp]
	mov	r12, rax
	xor	eax, eax
	test	rdi, rdi
	cmovs	rdi, rax
	mov	rax, QWORD PTR [rdx]
	cmp	rdi, rax
	jge	.L3726
.L3727:
	mov	rbx, QWORD PTR 16[rdx]
	sal	rdi, 5
	add	rbx, rdi
	cmp	QWORD PTR 24[rbx], 3
	je	.L3735
.L3725:
	add	rsp, 32
	.cfi_remember_state
	.cfi_def_cfa_offset 48
	mov	rax, r12
	pop	rbx
	.cfi_def_cfa_offset 40
	pop	rbp
	.cfi_def_cfa_offset 32
	pop	r12
	.cfi_def_cfa_offset 24
	pop	r13
	.cfi_def_cfa_offset 16
	pop	r14
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L3726:
	.cfi_restore_state
	mov	rdx, QWORD PTR 16[rdx]
	sal	rax, 5
	lea	rbx, -32[rdx+rax]
	cmp	QWORD PTR 24[rbx], 3
	jne	.L3725
.L3735:
	lea	r14, .LC64[rip]
	mov	ecx, 2
	mov	rsi, -1
	mov	rdi, rbx
	mov	rdx, r14
	call	fb_StrCompare@PLT
	lea	rdx, .LC61[rip]
	mov	ecx, 3
	mov	rdi, rbx
	mov	rsi, -1
	mov	r13d, eax
	call	fb_StrCompare@PLT
	cmp	r13d, 1
	mov	edx, eax
	sbb	eax, eax
	cmp	edx, 1
	sbb	edx, edx
	or	eax, edx
	je	.L3725
.L3729:
	add	QWORD PTR 8[rbp], 1
	mov	rdi, rbp
	mov	rbp, rsp
	call	UNARYEXPR
	pxor	xmm0, xmm0
	xor	r8d, r8d
	mov	rdx, r14
	mov	ecx, 2
	mov	rdi, rbp
	movaps	XMMWORD PTR [rsp], xmm0
	mov	r13, rax
	mov	QWORD PTR 16[rsp], 0
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	esi, 1
	mov	edi, 48
	call	calloc@PLT
	xor	r8d, r8d
	mov	rdx, rbp
	mov	rcx, -1
	mov	QWORD PTR [rax], 3
	mov	rbx, rax
	lea	rdi, 8[rax]
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	QWORD PTR 32[rbx], r12
	mov	rdi, rbp
	mov	r12, rbx
	mov	QWORD PTR 40[rbx], r13
	call	fb_StrDelete@PLT
	jmp	.L3725
	.cfi_endproc
.LFE178:
	.size	POWEREXPR, .-POWEREXPR
	.p2align 4
	.globl	FACTOR
	.type	FACTOR, @function
FACTOR:
.LFB180:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	mov	rbp, rdi
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 152
	.cfi_def_cfa_offset 208
	call	UNARYEXPR
	lea	r12, 16[rsp]
	mov	r13, rax
	.p2align 4,,10
	.p2align 3
.L3737:
	mov	rax, QWORD PTR 8[rbp]
	mov	rcx, QWORD PTR 0[rbp]
	xor	edx, edx
	test	rax, rax
	mov	rbx, QWORD PTR 16[rcx]
	cmovs	rax, rdx
	mov	rdx, QWORD PTR [rcx]
	cmp	rax, rdx
	jge	.L3738
	sal	rax, 5
	add	rbx, rax
.L3739:
	mov	rdi, rbx
	call	fb_TRIM@PLT
	xor	esi, esi
	mov	rdi, rax
	call	fb_StrLcase2@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, r12
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	rax, QWORD PTR 24[rbx]
	cmp	rax, 3
	je	.L3757
.L3740:
	test	rax, rax
	je	.L3758
.L3743:
	mov	rdi, r12
	call	fb_StrDelete@PLT
	add	rsp, 152
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	mov	rax, r13
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L3738:
	.cfi_restore_state
	sal	rdx, 5
	lea	rbx, -32[rbx+rdx]
	jmp	.L3739
	.p2align 4,,10
	.p2align 3
.L3758:
	mov	ecx, 4
	lea	rdx, .LC217[rip]
	mov	rdi, r12
	mov	rsi, -1
	call	fb_StrCompare@PLT
	lea	r14, .LC218[rip]
	mov	ecx, 4
	mov	rdi, r12
	mov	rdx, r14
	mov	rsi, -1
	mov	r15d, eax
	call	fb_StrCompare@PLT
	cmp	r15d, 1
	mov	edx, eax
	sbb	eax, eax
	cmp	edx, 1
	sbb	edx, edx
	or	eax, edx
	je	.L3743
.L3741:
	mov	ecx, 4
	mov	rdx, r14
	mov	rsi, -1
	mov	rdi, r12
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3744
	mov	ecx, 2
	lea	rdx, .LC68[rip]
	mov	rsi, -1
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L3759
	lea	rbx, 48[rsp]
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdx, r12
	mov	rsi, -1
	mov	rdi, rbx
	call	fb_StrInit@PLT
.L3748:
	lea	r15, 80[rsp]
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdx, rbx
	mov	rdi, r15
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	rdi, rbx
	call	fb_StrDelete@PLT
.L3747:
	lea	rbx, 112[rsp]
	mov	rdx, r15
	xor	r8d, r8d
	mov	rcx, -1
	mov	rsi, -1
	mov	rdi, rbx
	call	fb_StrInit@PLT
	mov	rdi, r15
	call	fb_StrDelete@PLT
	add	QWORD PTR 8[rbp], 1
	mov	rdi, rbp
	call	UNARYEXPR
	mov	esi, 1
	mov	edi, 48
	mov	r14, rax
	call	calloc@PLT
	xor	r8d, r8d
	mov	rdx, rbx
	mov	rcx, -1
	mov	QWORD PTR [rax], 3
	mov	r15, rax
	mov	rsi, -1
	lea	rdi, 8[rax]
	call	fb_StrAssign@PLT
	mov	QWORD PTR 32[r15], r13
	mov	rdi, rbx
	mov	r13, r15
	mov	QWORD PTR 40[r15], r14
	call	fb_StrDelete@PLT
	mov	rdi, r12
	call	fb_StrDelete@PLT
	jmp	.L3737
	.p2align 4,,10
	.p2align 3
.L3744:
	lea	r15, 80[rsp]
	xor	r8d, r8d
	mov	ecx, 2
	mov	rsi, -1
	lea	rdx, .LC22[rip]
	mov	rdi, r15
	call	fb_StrInit@PLT
	jmp	.L3747
	.p2align 4,,10
	.p2align 3
.L3759:
	lea	rbx, 48[rsp]
	xor	r8d, r8d
	mov	ecx, 4
	mov	rsi, -1
	lea	rdx, .LC217[rip]
	mov	rdi, rbx
	call	fb_StrInit@PLT
	jmp	.L3748
	.p2align 4,,10
	.p2align 3
.L3757:
	mov	ecx, 2
	lea	rdx, .LC58[rip]
	mov	rsi, -1
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	mov	ecx, 2
	lea	rdx, .LC21[rip]
	mov	rdi, rbx
	mov	rsi, -1
	mov	r15d, eax
	call	fb_StrCompare@PLT
	mov	ecx, 2
	lea	rdx, .LC22[rip]
	mov	rdi, rbx
	mov	rsi, -1
	mov	DWORD PTR 12[rsp], eax
	call	fb_StrCompare@PLT
	mov	ecx, 2
	lea	rdx, .LC68[rip]
	mov	rdi, rbx
	mov	rsi, -1
	mov	r14d, eax
	call	fb_StrCompare@PLT
	cmp	r15d, 1
	mov	edx, eax
	sbb	eax, eax
	cmp	DWORD PTR 12[rsp], 1
	sbb	ecx, ecx
	or	eax, ecx
	cmp	r14d, 1
	lea	r14, .LC218[rip]
	sbb	ecx, ecx
	or	eax, ecx
	cmp	edx, 1
	sbb	edx, edx
	or	eax, edx
	jne	.L3741
	mov	rax, QWORD PTR 24[rbx]
	jmp	.L3740
	.cfi_endproc
.LFE180:
	.size	FACTOR, .-FACTOR
	.p2align 4
	.globl	TERM
	.type	TERM, @function
TERM:
.LFB181:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	lea	r14, .LC42[rip]
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	mov	r13, rdi
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 40
	.cfi_def_cfa_offset 96
	call	FACTOR
	mov	rbp, rsp
	mov	r12, rax
	jmp	.L3761
	.p2align 4,,10
	.p2align 3
.L3770:
.L3763:
	sal	rax, 5
	add	rbx, rax
	cmp	QWORD PTR 24[rbx], 3
	jne	.L3760
.L3771:
	mov	ecx, 2
	mov	rdx, r14
	mov	rsi, -1
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	lea	rdx, .LC43[rip]
	mov	ecx, 2
	mov	rdi, rbx
	mov	rsi, -1
	mov	r15d, eax
	call	fb_StrCompare@PLT
	cmp	r15d, 1
	mov	edx, eax
	sbb	eax, eax
	cmp	edx, 1
	sbb	edx, edx
	or	eax, edx
	je	.L3760
	mov	rdx, rbx
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, rbp
	mov	rsi, -1
	call	fb_StrInit@PLT
	add	QWORD PTR 8[r13], 1
	mov	rdi, r13
	call	FACTOR
	mov	esi, 1
	mov	edi, 48
	mov	r15, rax
	call	calloc@PLT
	xor	r8d, r8d
	mov	rdx, rbp
	mov	rcx, -1
	mov	QWORD PTR [rax], 3
	mov	rbx, rax
	lea	rdi, 8[rax]
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	QWORD PTR 32[rbx], r12
	mov	rdi, rbp
	mov	r12, rbx
	mov	QWORD PTR 40[rbx], r15
	call	fb_StrDelete@PLT
.L3761:
	mov	rax, QWORD PTR 8[r13]
	mov	rcx, QWORD PTR 0[r13]
	xor	edx, edx
	test	rax, rax
	mov	rbx, QWORD PTR 16[rcx]
	cmovs	rax, rdx
	mov	rdx, QWORD PTR [rcx]
	cmp	rax, rdx
	jl	.L3770
	sal	rdx, 5
	lea	rbx, -32[rbx+rdx]
	cmp	QWORD PTR 24[rbx], 3
	je	.L3771
.L3760:
	add	rsp, 40
	.cfi_def_cfa_offset 56
	mov	rax, r12
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE181:
	.size	TERM, .-TERM
	.p2align 4
	.globl	CONCATEXPR
	.type	CONCATEXPR, @function
CONCATEXPR:
.LFB182:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	mov	r13, rdi
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	lea	r12, .LC66[rip]
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 40
	.cfi_def_cfa_offset 96
	call	TERM
	mov	rbp, rax
	jmp	.L3773
	.p2align 4,,10
	.p2align 3
.L3782:
.L3775:
	sal	rax, 5
	add	rdi, rax
	cmp	QWORD PTR 24[rdi], 3
	jne	.L3772
.L3783:
	mov	ecx, 2
	mov	rdx, r12
	mov	rsi, -1
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L3772
	add	QWORD PTR 8[r13], 1
	mov	r14, rsp
	mov	rdi, r13
	call	TERM
	pxor	xmm0, xmm0
	xor	r8d, r8d
	mov	rdx, r12
	mov	ecx, 2
	mov	rdi, r14
	movaps	XMMWORD PTR [rsp], xmm0
	mov	r15, rax
	mov	QWORD PTR 16[rsp], 0
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	esi, 1
	mov	edi, 48
	call	calloc@PLT
	xor	r8d, r8d
	mov	rdx, r14
	mov	rcx, -1
	mov	QWORD PTR [rax], 3
	mov	rbx, rax
	lea	rdi, 8[rax]
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	QWORD PTR 32[rbx], rbp
	mov	rdi, r14
	mov	rbp, rbx
	mov	QWORD PTR 40[rbx], r15
	call	fb_StrDelete@PLT
.L3773:
	mov	rax, QWORD PTR 8[r13]
	mov	rcx, QWORD PTR 0[r13]
	xor	edx, edx
	test	rax, rax
	mov	rdi, QWORD PTR 16[rcx]
	cmovs	rax, rdx
	mov	rdx, QWORD PTR [rcx]
	cmp	rax, rdx
	jl	.L3782
	sal	rdx, 5
	lea	rdi, -32[rdi+rdx]
	cmp	QWORD PTR 24[rdi], 3
	je	.L3783
.L3772:
	add	rsp, 40
	.cfi_def_cfa_offset 56
	mov	rax, rbp
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE182:
	.size	CONCATEXPR, .-CONCATEXPR
	.section	.rodata.str1.1
.LC312:
	.string	"=="
	.text
	.p2align 4
	.globl	COMPARISON
	.type	COMPARISON, @function
COMPARISON:
.LFB183:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	mov	r15, rdi
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 104
	.cfi_def_cfa_offset 160
	call	CONCATEXPR
	mov	rbx, QWORD PTR 8[r15]
	mov	rdx, QWORD PTR [r15]
	mov	rbp, rax
	xor	eax, eax
	test	rbx, rbx
	cmovs	rbx, rax
	mov	rax, QWORD PTR [rdx]
	cmp	rbx, rax
	jge	.L3785
.L3786:
	sal	rbx, 5
	add	rbx, QWORD PTR 16[rdx]
	mov	rax, QWORD PTR 24[rbx]
	cmp	rax, 3
	je	.L3812
.L3787:
	lea	r12, .LC55[rip]
	lea	r13, .LC312[rip]
	cmp	rax, 9
	jne	.L3784
.L3792:
	mov	ecx, 3
	mov	rdx, r13
	mov	rsi, -1
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L3789
	lea	r14, 32[rsp]
	xor	r8d, r8d
	mov	ecx, 2
	mov	rdx, r12
	mov	rsi, -1
	mov	rdi, r14
	call	fb_StrInit@PLT
.L3793:
	lea	r13, 64[rsp]
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdx, r14
	mov	rsi, -1
	mov	rdi, r13
	call	fb_StrInit@PLT
	mov	rdi, r14
	call	fb_StrDelete@PLT
	add	QWORD PTR 8[r15], 1
	mov	rdx, r12
	mov	rdi, r13
	mov	ecx, 2
	mov	rsi, -1
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L3800
	mov	rdx, QWORD PTR 8[r15]
	mov	rsi, QWORD PTR [r15]
	xor	eax, eax
	test	rdx, rdx
	mov	rcx, QWORD PTR [rsi]
	mov	rdi, QWORD PTR 16[rsi]
	cmovns	rax, rdx
	cmp	rax, rcx
	jl	.L3813
	sal	rcx, 5
	lea	rdi, -32[rdi+rcx]
.L3797:
	mov	rax, QWORD PTR 24[rdi]
	cmp	rax, 9
	je	.L3798
	cmp	rax, 3
	je	.L3814
.L3795:
.L3800:
	mov	rdi, r15
	call	CONCATEXPR
	mov	esi, 1
	mov	edi, 48
	mov	r12, rax
	call	calloc@PLT
	xor	r8d, r8d
	mov	rdx, r13
	mov	rcx, -1
	mov	QWORD PTR [rax], 3
	mov	rbx, rax
	lea	rdi, 8[rax]
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	QWORD PTR 32[rbx], rbp
	mov	rdi, r13
	mov	rbp, rbx
	mov	QWORD PTR 40[rbx], r12
	call	fb_StrDelete@PLT
.L3791:
.L3784:
	add	rsp, 104
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	mov	rax, rbp
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L3789:
	.cfi_restore_state
	lea	r14, 32[rsp]
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdx, rbx
	mov	rsi, -1
	mov	rdi, r14
	call	fb_StrInit@PLT
	jmp	.L3793
	.p2align 4,,10
	.p2align 3
.L3785:
	mov	rdx, QWORD PTR 16[rdx]
	sal	rax, 5
	lea	rbx, -32[rdx+rax]
	mov	rax, QWORD PTR 24[rbx]
	cmp	rax, 3
	jne	.L3787
.L3812:
	lea	r12, .LC55[rip]
	mov	ecx, 2
	mov	rdi, rbx
	mov	rsi, -1
	mov	rdx, r12
	lea	r13, .LC312[rip]
	call	fb_StrCompare@PLT
	mov	ecx, 3
	mov	rdx, r13
	mov	rdi, rbx
	mov	rsi, -1
	mov	DWORD PTR 12[rsp], eax
	call	fb_StrCompare@PLT
	mov	ecx, 3
	lea	rdx, .LC72[rip]
	mov	rdi, rbx
	mov	rsi, -1
	mov	r14d, eax
	call	fb_StrCompare@PLT
	mov	ecx, 2
	lea	rdx, .LC70[rip]
	mov	rdi, rbx
	mov	rsi, -1
	mov	DWORD PTR 16[rsp], eax
	call	fb_StrCompare@PLT
	mov	ecx, 2
	lea	rdx, .LC71[rip]
	mov	rdi, rbx
	mov	rsi, -1
	mov	DWORD PTR 20[rsp], eax
	call	fb_StrCompare@PLT
	mov	ecx, 3
	lea	rdx, .LC73[rip]
	mov	rdi, rbx
	mov	rsi, -1
	mov	DWORD PTR 24[rsp], eax
	call	fb_StrCompare@PLT
	mov	ecx, 3
	lea	rdx, .LC75[rip]
	mov	rdi, rbx
	mov	rsi, -1
	mov	DWORD PTR 28[rsp], eax
	call	fb_StrCompare@PLT
	cmp	DWORD PTR 12[rsp], 1
	mov	edx, eax
	sbb	eax, eax
	cmp	r14d, 1
	sbb	ecx, ecx
	or	eax, ecx
	cmp	DWORD PTR 16[rsp], 1
	sbb	ecx, ecx
	or	eax, ecx
	cmp	DWORD PTR 20[rsp], 1
	sbb	ecx, ecx
	or	eax, ecx
	cmp	DWORD PTR 24[rsp], 1
	sbb	ecx, ecx
	or	eax, ecx
	cmp	DWORD PTR 28[rsp], 1
	sbb	ecx, ecx
	or	eax, ecx
	cmp	edx, 1
	sbb	edx, edx
	or	eax, edx
	jne	.L3792
	mov	rax, QWORD PTR 24[rbx]
	jmp	.L3787
	.p2align 4,,10
	.p2align 3
.L3813:
	sal	rax, 5
	add	rdi, rax
	jmp	.L3797
	.p2align 4,,10
	.p2align 3
.L3814:
	mov	ecx, 2
	mov	rdx, r12
	mov	rsi, -1
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L3800
	mov	rdx, QWORD PTR 8[r15]
.L3798:
	add	rdx, 1
	mov	QWORD PTR 8[r15], rdx
	jmp	.L3800
	.cfi_endproc
.LFE183:
	.size	COMPARISON, .-COMPARISON
	.p2align 4
	.globl	NOTEXPR
	.type	NOTEXPR, @function
NOTEXPR:
.LFB184:
	.cfi_startproc
	endbr64
	push	r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	lea	r13, .LC216[rip]
	pxor	xmm0, xmm0
	xor	r8d, r8d
	push	r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	mov	ecx, 4
	mov	rdx, r13
	mov	rsi, -1
	push	rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	push	rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	mov	rbx, rdi
	sub	rsp, 72
	.cfi_def_cfa_offset 112
	mov	r12, rsp
	movaps	XMMWORD PTR [rsp], xmm0
	mov	QWORD PTR 16[rsp], 0
	mov	rdi, r12
	call	fb_StrAssign@PLT
	mov	rsi, r12
	mov	rdi, rbx
	call	MATCHWORD
	mov	rdi, r12
	mov	ebp, eax
	call	fb_StrDelete@PLT
	mov	rdi, rbx
	test	bpl, bpl
	jne	.L3816
	call	COMPARISON
	add	rsp, 72
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	mov	rbx, rax
	mov	rax, rbx
	pop	rbx
	.cfi_def_cfa_offset 32
	pop	rbp
	.cfi_def_cfa_offset 24
	pop	r12
	.cfi_def_cfa_offset 16
	pop	r13
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L3816:
	.cfi_restore_state
.L3817:
	call	NOTEXPR
	lea	rbp, 32[rsp]
	mov	rdx, r13
	xor	r8d, r8d
	pxor	xmm1, xmm1
	mov	ecx, 4
	mov	rdi, rbp
	mov	r12, rax
	mov	rsi, -1
	movaps	XMMWORD PTR 32[rsp], xmm1
	mov	QWORD PTR 48[rsp], 0
	call	fb_StrAssign@PLT
	mov	esi, 1
	mov	edi, 48
	call	calloc@PLT
	mov	rdx, rbp
	xor	r8d, r8d
	mov	rcx, -1
	mov	QWORD PTR [rax], 3
	mov	rbx, rax
	lea	rdi, 8[rax]
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	QWORD PTR 40[rbx], r12
	mov	rdi, rbp
	mov	QWORD PTR 32[rbx], 0
	call	fb_StrDelete@PLT
	add	rsp, 72
	.cfi_def_cfa_offset 40
	mov	rax, rbx
	pop	rbx
	.cfi_def_cfa_offset 32
	pop	rbp
	.cfi_def_cfa_offset 24
	pop	r12
	.cfi_def_cfa_offset 16
	pop	r13
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE184:
	.size	NOTEXPR, .-NOTEXPR
	.p2align 4
	.globl	ANDEXPR
	.type	ANDEXPR, @function
ANDEXPR:
.LFB185:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	mov	r12, rdi
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 136
	.cfi_def_cfa_offset 192
	call	NOTEXPR
	mov	rbp, rsp
	mov	r14, rax
	jmp	.L3820
	.p2align 4,,10
	.p2align 3
.L3828:
	mov	rdi, r12
	lea	rbx, 96[rsp]
	call	COMPARISON
	mov	r15, rax
.L3823:
	pxor	xmm0, xmm0
	xor	r8d, r8d
	mov	ecx, 4
	mov	rdi, rbx
	mov	QWORD PTR 16[rbx], 0
	lea	rdx, .LC213[rip]
	mov	rsi, -1
	movaps	XMMWORD PTR [rbx], xmm0
	call	fb_StrAssign@PLT
	mov	esi, 1
	mov	edi, 48
	call	calloc@PLT
	xor	r8d, r8d
	mov	rdx, rbx
	mov	rcx, -1
	mov	QWORD PTR [rax], 3
	mov	r13, rax
	lea	rdi, 8[rax]
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	QWORD PTR 32[r13], r14
	mov	rdi, rbx
	mov	r14, r13
	mov	QWORD PTR 40[r13], r15
	call	fb_StrDelete@PLT
.L3820:
	pxor	xmm1, xmm1
	xor	r8d, r8d
	mov	ecx, 4
	mov	rdi, rbp
	lea	rdx, .LC213[rip]
	mov	rsi, -1
	movaps	XMMWORD PTR 0[rbp], xmm1
	mov	QWORD PTR 16[rbp], 0
	call	fb_StrAssign@PLT
	mov	rdi, r12
	mov	rsi, rbp
	call	MATCHWORD
	mov	rdi, rbp
	mov	ebx, eax
	call	fb_StrDelete@PLT
	test	bl, bl
	je	.L3826
	lea	rbx, 32[rsp]
	pxor	xmm1, xmm1
	xor	r8d, r8d
	mov	ecx, 4
	lea	rdx, .LC216[rip]
	mov	rsi, -1
	mov	rdi, rbx
	movaps	XMMWORD PTR 32[rsp], xmm1
	mov	QWORD PTR 48[rsp], 0
	call	fb_StrAssign@PLT
	mov	rdi, r12
	mov	rsi, rbx
	call	MATCHWORD
	mov	rdi, rbx
	mov	r13d, eax
	call	fb_StrDelete@PLT
	test	r13b, r13b
	je	.L3828
	lea	rbx, 64[rsp]
	pxor	xmm2, xmm2
	xor	r8d, r8d
	mov	ecx, 4
	lea	rdx, .LC216[rip]
	mov	rsi, -1
	mov	rdi, rbx
	movaps	XMMWORD PTR 64[rsp], xmm2
	mov	QWORD PTR 80[rsp], 0
	call	fb_StrAssign@PLT
	mov	rsi, rbx
	mov	rdi, r12
	call	MATCHWORD
	mov	rdi, rbx
	mov	r13d, eax
	call	fb_StrDelete@PLT
	mov	rdi, r12
	test	r13b, r13b
	jne	.L3824
	call	COMPARISON
	lea	rbx, 96[rsp]
	mov	r13, rax
.L3825:
	pxor	xmm0, xmm0
	xor	r8d, r8d
	mov	ecx, 4
	mov	rdi, rbx
	mov	QWORD PTR 16[rbx], 0
	lea	rdx, .LC216[rip]
	mov	rsi, -1
	movaps	XMMWORD PTR [rbx], xmm0
	call	fb_StrAssign@PLT
	mov	esi, 1
	mov	edi, 48
	call	calloc@PLT
	xor	r8d, r8d
	mov	rdx, rbx
	mov	rcx, -1
	mov	QWORD PTR [rax], 3
	mov	r15, rax
	lea	rdi, 8[rax]
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	QWORD PTR 32[r15], 0
	mov	rdi, rbx
	mov	QWORD PTR 40[r15], r13
	call	fb_StrDelete@PLT
	jmp	.L3823
	.p2align 4,,10
	.p2align 3
.L3824:
	call	NOTEXPR
	lea	rbx, 96[rsp]
	pxor	xmm3, xmm3
	xor	r8d, r8d
	mov	ecx, 4
	mov	rdi, rbx
	movaps	XMMWORD PTR 96[rsp], xmm3
	mov	r15, rax
	lea	rdx, .LC216[rip]
	mov	rsi, -1
	mov	QWORD PTR 112[rsp], 0
	call	fb_StrAssign@PLT
	mov	esi, 1
	mov	edi, 48
	call	calloc@PLT
	xor	r8d, r8d
	mov	rdx, rbx
	mov	rcx, -1
	mov	QWORD PTR [rax], 3
	mov	r13, rax
	lea	rdi, 8[rax]
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	QWORD PTR 32[r13], 0
	mov	rdi, rbx
	mov	QWORD PTR 40[r13], r15
	call	fb_StrDelete@PLT
	jmp	.L3825
	.p2align 4,,10
	.p2align 3
.L3826:
	add	rsp, 136
	.cfi_def_cfa_offset 56
	mov	rax, r14
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE185:
	.size	ANDEXPR, .-ANDEXPR
	.p2align 4
	.globl	XOREXPR
	.type	XOREXPR, @function
XOREXPR:
.LFB186:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	mov	r13, rdi
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 72
	.cfi_def_cfa_offset 128
	call	ANDEXPR
	mov	rbp, rsp
	mov	r14, rax
	jmp	.L3830
	.p2align 4,,10
	.p2align 3
.L3834:
	lea	r12, 32[rsp]
	mov	rdi, r13
	call	ANDEXPR
	pxor	xmm0, xmm0
	xor	r8d, r8d
	mov	rdi, r12
	mov	ecx, 4
	lea	rdx, .LC215[rip]
	movaps	XMMWORD PTR 32[rsp], xmm0
	mov	r15, rax
	mov	QWORD PTR 48[rsp], 0
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	esi, 1
	mov	edi, 48
	call	calloc@PLT
	xor	r8d, r8d
	mov	rdx, r12
	mov	rcx, -1
	mov	QWORD PTR [rax], 3
	mov	rbx, rax
	lea	rdi, 8[rax]
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	QWORD PTR 32[rbx], r14
	mov	rdi, r12
	mov	r14, rbx
	mov	QWORD PTR 40[rbx], r15
	call	fb_StrDelete@PLT
.L3830:
	pxor	xmm0, xmm0
	xor	r8d, r8d
	mov	ecx, 4
	mov	rdi, rbp
	lea	rdx, .LC215[rip]
	mov	rsi, -1
	movaps	XMMWORD PTR 0[rbp], xmm0
	mov	QWORD PTR 16[rbp], 0
	call	fb_StrAssign@PLT
	mov	rdi, r13
	mov	rsi, rbp
	call	MATCHWORD
	mov	rdi, rbp
	mov	ebx, eax
	call	fb_StrDelete@PLT
	test	bl, bl
	jne	.L3834
	add	rsp, 72
	.cfi_def_cfa_offset 56
	mov	rax, r14
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE186:
	.size	XOREXPR, .-XOREXPR
	.section	.rodata.str1.1
.LC313:
	.string	"Undefined label in GOTO: "
	.section	.rodata.str1.8
	.align 8
.LC314:
	.string	"Undefined label in IF...GOTO: "
	.section	.rodata.str1.1
.LC315:
	.string	"Undefined label in GOSUB: "
.LC316:
	.string	"WEND without WHILE"
.LC317:
	.string	"WEND does not match DO"
.LC318:
	.string	"LOOP without DO"
.LC319:
	.string	"LOOP does not match WHILE"
.LC320:
	.string	"Unclosed WHILE or DO loop"
.LC321:
	.string	"ELSEIF/ELSE without IF"
.LC322:
	.string	"END IF without IF"
.LC323:
	.string	"IF without END IF"
.LC324:
	.string	"NEXT without FOR"
.LC325:
	.string	"FOR without NEXT"
.LC326:
	.string	"CASE without SELECT CASE"
	.section	.rodata.str1.8
	.align 8
.LC327:
	.string	"END SELECT without SELECT CASE"
	.align 8
.LC328:
	.string	"SELECT CASE without END SELECT"
	.text
	.p2align 4
	.globl	RESOLVEBLOCKS_
	.type	RESOLVEBLOCKS_, @function
RESOLVEBLOCKS_:
.LFB190:
	.cfi_startproc
	endbr64
.L3836:
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	lea	r11, -274432[rsp]
	.cfi_def_cfa 11, 274488
.LPSRL0:
	sub	rsp, 4096
	or	DWORD PTR [rsp], 0
	cmp	rsp, r11
	jne	.LPSRL0
	.cfi_def_cfa_register 7
	sub	rsp, 40
	.cfi_def_cfa_offset 274528
	mov	rdx, QWORD PTR [rdi]
	mov	r13, rdx
	mov	rbx, rdi
	lea	r12, 143392[rsp]
	sub	r13, 1
	js	.L3838
	mov	r14, rsi
	xor	ebp, ebp
	jmp	.L3837
.L3842:
.L3847:
.L3848:
.L3849:
	.p2align 4,,10
	.p2align 3
.L3850:
	add	rbp, 1
	cmp	r13, rbp
	jl	.L4004
.L3837:
	mov	rax, QWORD PTR 16[rbx]
	mov	rax, QWORD PTR [rax+rbp*8]
	mov	rdx, QWORD PTR [rax]
	cmp	rdx, 3
	je	.L4005
	cmp	rdx, 4
	je	.L4006
	cmp	rdx, 6
	jne	.L3850
.L3845:
.L3846:
	lea	r15, 8[rax]
	mov	rdi, r14
	mov	rsi, r15
	call	MAPGET_
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrLen@PLT
	test	rax, rax
	jne	.L3850
	mov	esi, 26
	lea	rdi, .LC315[rip]
.L3998:
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	add	rbp, 1
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	edx, 1
	mov	rsi, r15
	xor	edi, edi
	call	fb_PrintString@PLT
	add	QWORD PTR G_PARSEERROR$[rip], 1
	cmp	r13, rbp
	jge	.L3837
.L4004:
	mov	rdx, QWORD PTR [rbx]
.L3838:
	lea	rsi, 32[rsp]
	xor	eax, eax
	mov	ecx, 256
	xor	ebp, ebp
	mov	rdi, rsi
	sub	rdx, 1
	mov	r14, -1
	rep stosq
	mov	r13, rdx
	jns	.L3853
	jmp	.L3876
	.p2align 4,,10
	.p2align 3
.L3873:
	cmp	rcx, 11
	je	.L4007
	cmp	rcx, 29
	jne	.L3871
	test	r14, r14
	js	.L3864
	mov	rax, QWORD PTR 32[rsp+r14*8]
	mov	rdx, QWORD PTR [rsi+rax*8]
	cmp	QWORD PTR [rdx], 28
	jne	.L4008
	mov	QWORD PTR 24[rdx], rbp
	mov	QWORD PTR 24[rdi], rax
.L3867:
	sub	r14, 1
.L3857:
.L3868:
.L3869:
.L3870:
.L3871:
	add	rbp, 1
	cmp	r13, rbp
	jl	.L3872
.L3853:
	mov	rsi, QWORD PTR 16[rbx]
	xor	eax, eax
	mov	rdi, QWORD PTR [rsi+rbp*8]
	mov	rcx, QWORD PTR [rdi]
	cmp	rcx, 10
	sete	al
	xor	edx, edx
	neg	eax
	cmp	rcx, 28
	sete	dl
	neg	edx
	or	eax, edx
	je	.L3873
	add	r14, 1
	mov	QWORD PTR 32[rsp+r14*8], rbp
	add	rbp, 1
	cmp	r13, rbp
	jge	.L3853
.L3872:
	test	r14, r14
	js	.L3876
	mov	esi, 25
	lea	rdi, .LC320[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	add	QWORD PTR G_PARSEERROR$[rip], 1
.L3854:
.L3876:
	xor	ebp, ebp
	mov	ecx, 256
	mov	edx, 131072
	xor	esi, esi
	lea	r14, 2080[rsp]
	mov	rax, rbp
	mov	r15, -1
	mov	rdi, r14
	rep stosq
	lea	rax, 12320[rsp]
	mov	rdi, rax
	mov	QWORD PTR 24[rsp], rax
	call	memset@PLT
	mov	rdx, QWORD PTR [rbx]
	mov	ecx, 256
	mov	rax, rbp
	lea	rdi, 4128[rsp]
	mov	r13, rdx
	mov	QWORD PTR 8[rsp], rdi
	rep stosq
	sub	r13, 1
	js	.L3906
	.p2align 4,,10
	.p2align 3
.L3877:
	mov	rdi, QWORD PTR 16[rbx]
	mov	rdx, QWORD PTR [rdi+rbp*8]
	mov	rax, QWORD PTR [rdx]
	cmp	rax, 4
	je	.L4009
	xor	edx, edx
	cmp	rax, 12
	sete	dl
	xor	esi, esi
	neg	edx
	cmp	rax, 13
	sete	sil
	neg	esi
	or	edx, esi
	jne	.L4010
	cmp	rax, 14
	jne	.L3901
	test	r15, r15
	js	.L3888
	lea	rax, 0[0+r15*8]
	mov	rdx, QWORD PTR 2080[rsp+rax]
	mov	rdx, QWORD PTR [rdi+rdx*8]
	mov	rsi, QWORD PTR [rdx]
	cmp	rsi, 4
	jne	.L3889
	mov	QWORD PTR 56[rdx], rbp
.L3891:
	mov	rdi, QWORD PTR 4128[rsp+rax]
	sub	rdi, 1
	js	.L3892
	mov	rax, QWORD PTR 24[rsp]
	mov	r9, r15
	sal	r9, 9
	add	r9, rax
	xor	eax, eax
	jmp	.L3893
	.p2align 4,,10
	.p2align 3
.L3895:
	cmp	rsi, 12
	je	.L4011
.L3896:
	cmp	rsi, 13
	jne	.L3897
	mov	QWORD PTR 8[rdx], rbp
.L3894:
.L3897:
	add	rax, 1
	cmp	rdi, rax
	jl	.L3892
.L3893:
	mov	rsi, QWORD PTR [r9+rax*8]
	mov	rdx, QWORD PTR 16[rbx]
	mov	rdx, QWORD PTR [rdx+rsi*8]
	mov	rsi, QWORD PTR [rdx]
	cmp	rsi, 4
	jne	.L3895
	add	rax, 1
	mov	QWORD PTR 64[rdx], rbp
	cmp	rdi, rax
	jge	.L3893
.L3892:
	sub	r15, 1
.L3882:
.L3899:
.L3900:
.L3901:
	add	rbp, 1
	cmp	r13, rbp
	jge	.L3877
.L3902:
	test	r15, r15
	js	.L4001
	mov	esi, 17
	lea	rdi, .LC323[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	add	QWORD PTR G_PARSEERROR$[rip], 1
.L4001:
	mov	rdx, QWORD PTR [rbx]
.L3878:
.L3906:
	xor	eax, eax
	mov	ecx, 256
	xor	ebp, ebp
	sub	rdx, 1
	lea	rsi, 6176[rsp]
	mov	r14, -1
	mov	r13, rdx
	mov	rdi, rsi
	rep stosq
	js	.L3925
	.p2align 4,,10
	.p2align 3
.L3907:
	mov	rsi, QWORD PTR 16[rbx]
	mov	rax, QWORD PTR [rsi+rbp*8]
	mov	rcx, QWORD PTR [rax]
	xor	eax, eax
	cmp	rcx, 8
	sete	al
	xor	edx, edx
	neg	eax
	cmp	rcx, 23
	sete	dl
	neg	edx
	or	eax, edx
	jne	.L4012
	cmp	rcx, 9
	jne	.L3920
	test	r14, r14
	js	.L3911
	mov	rax, QWORD PTR 6176[rsp+r14*8]
	mov	rax, QWORD PTR [rsi+rax*8]
	mov	rdx, QWORD PTR [rax]
	cmp	rdx, 8
	je	.L3916
.L3912:
	cmp	rdx, 23
	jne	.L3915
.L3916:
	mov	QWORD PTR 56[rax], rbp
.L3915:
	sub	r14, 1
.L3910:
.L3917:
.L3918:
.L3919:
	.p2align 4,,10
	.p2align 3
.L3920:
	add	rbp, 1
	cmp	r13, rbp
	jge	.L3907
.L3921:
	test	r14, r14
	js	.L3925
	mov	esi, 16
	lea	rdi, .LC325[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	add	QWORD PTR G_PARSEERROR$[rip], 1
.L3908:
.L3925:
	xor	ebp, ebp
	mov	ecx, 256
	xor	esi, esi
	mov	r13, -1
	lea	rdx, 8224[rsp]
	mov	rax, rbp
	lea	r15, 10272[rsp]
	mov	rdi, rdx
	mov	edx, 131072
	rep stosq
	mov	rdi, r12
	call	memset@PLT
	mov	r14, QWORD PTR [rbx]
	mov	ecx, 256
	mov	rdi, r15
	mov	rax, rbp
	rep stosq
	sub	r14, 1
	jns	.L3926
	jmp	.L3835
	.p2align 4,,10
	.p2align 3
.L3949:
	cmp	rax, 45
	je	.L4013
	cmp	rax, 46
	jne	.L3947
	test	r13, r13
	js	.L3937
	lea	rax, 0[0+r13*8]
	mov	rcx, QWORD PTR 8224[rsp+rax]
	mov	rdx, QWORD PTR [rdx+rcx*8]
	mov	QWORD PTR 24[rdx], rbp
	mov	rdx, QWORD PTR 10272[rsp+rax]
	test	rdx, rdx
	jne	.L4014
	mov	rax, QWORD PTR 16[rbx]
	mov	rax, QWORD PTR [rax+rcx*8]
	mov	QWORD PTR 16[rax], rbp
.L3941:
.L3944:
	sub	r13, 1
.L3930:
.L3945:
.L3946:
.L3947:
	add	rbp, 1
	cmp	r14, rbp
	jl	.L3948
.L3926:
	mov	rdx, QWORD PTR 16[rbx]
	mov	rax, QWORD PTR [rdx+rbp*8]
	mov	rax, QWORD PTR [rax]
	cmp	rax, 44
	jne	.L3949
	add	r13, 1
	lea	rax, 0[0+r13*8]
	mov	QWORD PTR 8224[rsp+rax], rbp
	add	rbp, 1
	mov	QWORD PTR 10272[rsp+rax], 0
	cmp	r14, rbp
	jge	.L3926
.L3948:
	test	r13, r13
	js	.L3835
	mov	esi, 30
	lea	rdi, .LC328[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	add	QWORD PTR G_PARSEERROR$[rip], 1
.L3927:
.L3952:
.L3953:
.L3835:
	add	rsp, 274472
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L4005:
	.cfi_restore_state
	lea	r15, 8[rax]
	mov	rdi, r14
	mov	rsi, r15
	call	MAPGET_
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrLen@PLT
	mov	esi, 25
	lea	rdi, .LC313[rip]
	test	rax, rax
	jne	.L3850
	jmp	.L3998
	.p2align 4,,10
	.p2align 3
.L4006:
	lea	r15, 16[rax]
	mov	rdi, r15
	call	fb_TRIM@PLT
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrLen@PLT
	test	rax, rax
	jle	.L3850
	mov	QWORD PTR 16[r12], 0
	pxor	xmm0, xmm0
	mov	rdi, r15
	movaps	XMMWORD PTR [r12], xmm0
	call	fb_TRIM@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, r12
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	rsi, r12
	mov	rdi, r14
	call	MAPGET_
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrLen@PLT
	mov	rdi, r12
	mov	QWORD PTR 8[rsp], rax
	call	fb_StrDelete@PLT
	mov	rax, QWORD PTR 8[rsp]
	mov	esi, 30
	lea	rdi, .LC314[rip]
	test	rax, rax
	jne	.L3850
	jmp	.L3998
	.p2align 4,,10
	.p2align 3
.L4007:
	test	r14, r14
	js	.L3860
	mov	rax, QWORD PTR 32[rsp+r14*8]
	mov	rdx, QWORD PTR [rsi+rax*8]
	cmp	QWORD PTR [rdx], 10
	jne	.L4015
	mov	QWORD PTR 16[rdx], rbp
	mov	QWORD PTR 8[rdi], rax
	jmp	.L3867
	.p2align 4,,10
	.p2align 3
.L4012:
	add	r14, 1
	mov	QWORD PTR 6176[rsp+r14*8], rbp
	add	rbp, 1
	cmp	r13, rbp
	jge	.L3907
	jmp	.L3921
	.p2align 4,,10
	.p2align 3
.L4010:
	test	r15, r15
	js	.L3884
	lea	rax, 0[0+r15*8]
	lea	rdx, [r14+rax]
	mov	rsi, QWORD PTR [rdx]
	mov	rsi, QWORD PTR [rdi+rsi*8]
	mov	rdi, QWORD PTR [rsi]
	cmp	rdi, 4
	je	.L4016
.L3885:
	cmp	rdi, 12
	jne	.L3887
	mov	QWORD PTR 16[rsi], rbp
.L3887:
	mov	rcx, QWORD PTR 8[rsp]
	mov	QWORD PTR [rdx], rbp
	mov	rdx, r15
	sal	rdx, 6
	add	rax, rcx
	add	rdx, QWORD PTR [rax]
	mov	QWORD PTR 12320[rsp+rdx*8], rbp
	add	rbp, 1
	add	QWORD PTR [rax], 1
	cmp	r13, rbp
	jge	.L3877
	jmp	.L3902
	.p2align 4,,10
	.p2align 3
.L4013:
	test	r13, r13
	js	.L3933
	lea	rcx, 0[0+r13*8]
	mov	rsi, r13
	lea	rdi, [r15+rcx]
	sal	rsi, 6
	mov	rax, QWORD PTR [rdi]
	add	rsi, rax
	lea	r8, 0[0+rsi*8]
	test	rax, rax
	jle	.L4017
	mov	rax, QWORD PTR -8[r12+r8]
	mov	rax, QWORD PTR [rdx+rax*8]
	mov	QWORD PTR 792[rax], rbp
.L3936:
	mov	QWORD PTR [r12+rsi*8], rbp
	add	QWORD PTR [rdi], 1
	jmp	.L3947
	.p2align 4,,10
	.p2align 3
.L4009:
	lea	rdi, 16[rdx]
	mov	QWORD PTR 16[rsp], rdx
	call	fb_TRIM@PLT
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrLen@PLT
	mov	rdx, QWORD PTR 16[rsp]
	or	rax, QWORD PTR 40[rdx]
	jne	.L3901
	add	r15, 1
	lea	rax, 0[0+r15*8]
	mov	QWORD PTR 2080[rsp+rax], rbp
	mov	QWORD PTR 4128[rsp+rax], 1
	mov	rax, r15
	sal	rax, 9
	mov	QWORD PTR 12320[rsp+rax], rbp
	add	rbp, 1
	cmp	r13, rbp
	jge	.L3877
	jmp	.L3902
	.p2align 4,,10
	.p2align 3
.L4016:
	mov	QWORD PTR 56[rsi], rbp
	jmp	.L3887
	.p2align 4,,10
	.p2align 3
.L3884:
	mov	esi, 22
	lea	rdi, .LC321[rip]
.L4000:
	call	fb_StrAllocTempDescZEx@PLT
	add	rbp, 1
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	add	QWORD PTR G_PARSEERROR$[rip], 1
	cmp	r13, rbp
	jge	.L3877
	jmp	.L3902
	.p2align 4,,10
	.p2align 3
.L3888:
	mov	esi, 17
	lea	rdi, .LC322[rip]
	jmp	.L4000
	.p2align 4,,10
	.p2align 3
.L4017:
	mov	rax, QWORD PTR 8224[rsp+rcx]
	mov	rax, QWORD PTR [rdx+rax*8]
	mov	QWORD PTR 16[rax], rbp
	jmp	.L3936
	.p2align 4,,10
	.p2align 3
.L3911:
	mov	esi, 16
	lea	rdi, .LC324[rip]
	add	rbp, 1
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	add	QWORD PTR G_PARSEERROR$[rip], 1
	cmp	r13, rbp
	jge	.L3907
	jmp	.L3921
	.p2align 4,,10
	.p2align 3
.L4015:
	mov	esi, 22
	lea	rdi, .LC317[rip]
.L4003:
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	add	QWORD PTR G_PARSEERROR$[rip], 1
	jmp	.L3867
	.p2align 4,,10
	.p2align 3
.L3889:
	cmp	rsi, 12
	jne	.L3891
	mov	QWORD PTR 16[rdx], rbp
	jmp	.L3891
	.p2align 4,,10
	.p2align 3
.L4011:
	mov	QWORD PTR 24[rdx], rbp
	jmp	.L3897
	.p2align 4,,10
	.p2align 3
.L4008:
	mov	esi, 25
	lea	rdi, .LC319[rip]
	jmp	.L4003
	.p2align 4,,10
	.p2align 3
.L3933:
	mov	esi, 24
	lea	rdi, .LC326[rip]
.L4002:
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	add	QWORD PTR G_PARSEERROR$[rip], 1
	jmp	.L3947
	.p2align 4,,10
	.p2align 3
.L3937:
	mov	esi, 30
	lea	rdi, .LC327[rip]
	jmp	.L4002
	.p2align 4,,10
	.p2align 3
.L4014:
	mov	rax, r13
	mov	rdi, r13
	sal	rax, 6
	sal	rdi, 9
	add	rax, rdx
	add	rdi, r12
	mov	rcx, QWORD PTR 143384[rsp+rax*8]
	mov	rax, QWORD PTR 16[rbx]
	mov	rax, QWORD PTR [rax+rcx*8]
	mov	QWORD PTR 792[rax], rbp
	xor	eax, eax
	sub	rdx, 1
	js	.L3944
	.p2align 4,,10
	.p2align 3
.L3942:
	mov	rsi, QWORD PTR [rdi+rax*8]
	mov	rcx, QWORD PTR 16[rbx]
	add	rax, 1
	mov	rcx, QWORD PTR [rcx+rsi*8]
	mov	QWORD PTR 800[rcx], rbp
	cmp	rdx, rax
	jge	.L3942
	jmp	.L3944
	.p2align 4,,10
	.p2align 3
.L3860:
	mov	esi, 18
	lea	rdi, .LC316[rip]
.L3999:
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	add	QWORD PTR G_PARSEERROR$[rip], 1
	jmp	.L3871
	.p2align 4,,10
	.p2align 3
.L3864:
	mov	esi, 15
	lea	rdi, .LC318[rip]
	jmp	.L3999
	.cfi_endproc
.LFE190:
	.size	RESOLVEBLOCKS_, .-RESOLVEBLOCKS_
	.p2align 4
	.globl	FREEEXPR_
	.type	FREEEXPR_, @function
FREEEXPR_:
.LFB191:
	.cfi_startproc
	endbr64
.L4019:
	test	rdi, rdi
	je	.L4018
	push	r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	push	rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	push	rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	mov	rax, QWORD PTR [rdi]
	mov	rbx, rdi
	lea	rdx, -1[rax]
	cmp	rdx, 1
	jbe	.L4036
	cmp	rax, 3
	je	.L4025
	cmp	rax, 4
	je	.L4037
.L4024:
.L4029:
.L4030:
	mov	rdi, rbx
	pop	rbx
	.cfi_restore 3
	.cfi_def_cfa_offset 24
	pop	rbp
	.cfi_restore 6
	.cfi_def_cfa_offset 16
	pop	r12
	.cfi_restore 12
	.cfi_def_cfa_offset 8
	jmp	free@PLT
.L4020:
	.p2align 4,,10
	.p2align 3
.L4018:
	ret
	.p2align 4,,10
	.p2align 3
.L4036:
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	.cfi_offset 6, -24
	.cfi_offset 12, -16
.L4022:
.L4023:
	lea	rdi, 8[rdi]
	xor	r8d, r8d
	mov	ecx, 1
	mov	rsi, -1
	lea	rdx, .LC23[rip]
	call	fb_StrAssign@PLT
	mov	rdi, rbx
	pop	rbx
	.cfi_remember_state
	.cfi_restore 3
	.cfi_def_cfa_offset 24
	pop	rbp
	.cfi_restore 6
	.cfi_def_cfa_offset 16
	pop	r12
	.cfi_restore 12
	.cfi_def_cfa_offset 8
	jmp	free@PLT
	.p2align 4,,10
	.p2align 3
.L4025:
	.cfi_restore_state
	xor	r8d, r8d
	mov	ecx, 1
	lea	rdi, 8[rdi]
	mov	rsi, -1
	lea	rdx, .LC23[rip]
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR 32[rbx]
	call	FREEEXPR_
	mov	rdi, QWORD PTR 40[rbx]
	call	FREEEXPR_
	jmp	.L4030
	.p2align 4,,10
	.p2align 3
.L4037:
.L4027:
	lea	rdi, 8[rdi]
	xor	r8d, r8d
	mov	ecx, 1
	mov	rsi, -1
	lea	rdx, .LC23[rip]
	call	fb_StrAssign@PLT
	mov	r12, QWORD PTR 160[rbx]
	sub	r12, 1
	js	.L4030
	xor	ebp, ebp
.L4028:
	mov	rdi, QWORD PTR 32[rbx+rbp*8]
	add	rbp, 1
	call	FREEEXPR_
	cmp	r12, rbp
	jge	.L4028
	jmp	.L4030
	.cfi_endproc
.LFE191:
	.size	FREEEXPR_, .-FREEEXPR_
	.p2align 4
	.globl	FREESTMT_
	.type	FREESTMT_, @function
FREESTMT_:
.LFB192:
	.cfi_startproc
	endbr64
.L4039:
	test	rdi, rdi
	je	.L4038
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	mov	r12, rdi
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 24
	.cfi_def_cfa_offset 80
	mov	rbx, QWORD PTR [rdi]
	test	rbx, rbx
	je	.L4041
	cmp	rbx, 1
	je	.L4178
	cmp	rbx, 2
	je	.L4179
	cmp	rbx, 3
	je	.L4056
	cmp	rbx, 4
	je	.L4180
	cmp	rbx, 6
	je	.L4056
	cmp	rbx, 7
	je	.L4066
	cmp	rbx, 8
	je	.L4068
	lea	rax, -10[rbx]
	test	rax, -3
	je	.L4066
.L4067:
	cmp	rbx, 19
	je	.L4066
	cmp	rbx, 39
	je	.L4066
	cmp	rbx, 20
	je	.L4069
	cmp	rbx, 21
	je	.L4181
	cmp	rbx, 22
	je	.L4182
	cmp	rbx, 23
	je	.L4183
.L4078:
	mov	rax, rbx
	and	rax, -3
	cmp	rax, 24
	je	.L4066
	cmp	rbx, 25
	je	.L4080
	cmp	rbx, 27
	je	.L4066
.L4081:
	lea	rax, -28[rbx]
	cmp	rax, 1
	jbe	.L4086
	cmp	rbx, 30
	je	.L4184
.L4084:
	cmp	rbx, 43
	jbe	.L4087
	cmp	rbx, 47
	jne	.L4185
.L4089:
	lea	rbx, .LC23[rip]
	lea	rdi, 16[r12]
	xor	r8d, r8d
	or	rsi, -1
	mov	ecx, 1
	mov	rdx, rbx
	call	fb_StrAssign@PLT
	xor	r8d, r8d
	mov	ecx, 1
	mov	rdx, rbx
	or	rsi, -1
	lea	rdi, 40[r12]
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR 64[r12]
	call	FREEEXPR_
	mov	rdi, QWORD PTR 72[r12]
	call	FREEEXPR_
	mov	rdi, QWORD PTR 80[r12]
	call	FREEEXPR_
.L4045:
.L4119:
.L4120:
.L4121:
.L4122:
.L4123:
.L4124:
.L4125:
.L4126:
.L4127:
.L4128:
.L4129:
.L4130:
	add	rsp, 24
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	mov	rdi, r12
	pop	rbx
	.cfi_restore 3
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_restore 6
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_restore 12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_restore 13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_restore 14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_restore 15
	.cfi_def_cfa_offset 8
	jmp	free@PLT
	.p2align 4,,10
	.p2align 3
.L4041:
	.cfi_restore_state
	mov	rdi, QWORD PTR 2080[rdi]
	lea	rbp, 8[r12]
	call	FREEEXPR_
	mov	rdi, QWORD PTR 2072[r12]
	call	FREEEXPR_
	mov	r13, QWORD PTR 2056[r12]
	sub	r13, 1
	js	.L4130
	.p2align 4,,10
	.p2align 3
.L4046:
	mov	rdi, QWORD PTR 0[rbp]
	add	rbx, 1
	add	rbp, 32
	call	FREEEXPR_
	mov	rdi, QWORD PTR -24[rbp]
	call	FREEEXPR_
	cmp	r13, rbx
	jge	.L4046
	jmp	.L4130
	.p2align 4,,10
	.p2align 3
.L4038:
	.cfi_def_cfa_offset 8
	.cfi_restore 3
	.cfi_restore 6
	.cfi_restore 12
	.cfi_restore 13
	.cfi_restore 14
	.cfi_restore 15
	ret
.L4058:
.L4061:
.L4062:
.L4063:
.L4064:
.L4065:
	.p2align 4,,10
	.p2align 3
.L4066:
	.cfi_def_cfa_offset 80
	.cfi_offset 3, -56
	.cfi_offset 6, -48
	.cfi_offset 12, -40
	.cfi_offset 13, -32
	.cfi_offset 14, -24
	.cfi_offset 15, -16
	mov	rdi, QWORD PTR 8[r12]
	call	FREEEXPR_
	jmp	.L4130
.L4052:
.L4055:
	.p2align 4,,10
	.p2align 3
.L4056:
	lea	rdi, 8[r12]
	xor	r8d, r8d
	mov	ecx, 1
	mov	rsi, -1
	lea	rdx, .LC23[rip]
	call	fb_StrAssign@PLT
	jmp	.L4130
	.p2align 4,,10
	.p2align 3
.L4178:
.L4043:
	lea	r13, .LC23[rip]
	lea	rdi, 8[rdi]
	xor	r8d, r8d
	mov	ecx, 1
	mov	rdx, r13
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR 816[r12]
	call	FREEEXPR_
	mov	r14, QWORD PTR 800[r12]
	sub	r14, 1
	js	.L4130
	lea	rbp, 32[r12]
	xor	ebx, ebx
	.p2align 4,,10
	.p2align 3
.L4050:
	mov	rdi, rbp
	xor	r8d, r8d
	mov	ecx, 1
	mov	rdx, r13
	mov	rsi, -1
	add	rbx, 1
	add	rbp, 24
	call	fb_StrAssign@PLT
	cmp	r14, rbx
	jge	.L4050
	jmp	.L4130
	.p2align 4,,10
	.p2align 3
.L4179:
.L4049:
	lea	rbx, .LC23[rip]
	xor	r8d, r8d
	lea	rdi, 8[rdi]
	mov	ecx, 1
	mov	rdx, rbx
	mov	rsi, -1
	call	fb_StrAssign@PLT
	xor	r8d, r8d
	mov	ecx, 1
	mov	rdx, rbx
	mov	rsi, -1
	lea	rdi, 48[r12]
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR 32[r12]
	call	FREEEXPR_
	mov	rdi, QWORD PTR 40[r12]
	call	FREEEXPR_
	mov	rdi, QWORD PTR 72[r12]
	call	FREEEXPR_
	jmp	.L4130
	.p2align 4,,10
	.p2align 3
.L4180:
.L4054:
	xor	r8d, r8d
	mov	ecx, 1
	lea	rdi, 16[rdi]
	mov	rsi, -1
	lea	rdx, .LC23[rip]
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR 8[r12]
	call	FREEEXPR_
	mov	rdi, QWORD PTR 40[r12]
	call	FREESTMT_
	mov	rdi, QWORD PTR 48[r12]
	call	FREESTMT_
	jmp	.L4130
.L4060:
	.p2align 4,,10
	.p2align 3
.L4068:
	xor	r8d, r8d
	mov	ecx, 1
	lea	rdx, .LC23[rip]
	mov	rsi, -1
	lea	rdi, 8[r12]
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR 32[r12]
	call	FREEEXPR_
	mov	rdi, QWORD PTR 40[r12]
	call	FREEEXPR_
	mov	rdi, QWORD PTR 48[r12]
	call	FREEEXPR_
	jmp	.L4130
.L4069:
	mov	rax, QWORD PTR 17416[rdi]
	sub	rax, 1
	mov	QWORD PTR 8[rsp], rax
	js	.L4130
	mov	r15, rdi
	xor	r14d, r14d
	lea	r13, .LC23[rip]
	.p2align 4,,10
	.p2align 3
.L4072:
	xor	r8d, r8d
	mov	ecx, 1
	mov	rdx, r13
	xor	ebx, ebx
	mov	rsi, -1
	lea	rdi, 8[r15]
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR 32[r15]
	call	FREEEXPR_
	mov	rdi, QWORD PTR 40[r15]
	call	FREEEXPR_
	mov	rdi, QWORD PTR 48[r15]
	call	FREEEXPR_
	mov	rdi, QWORD PTR 56[r15]
	call	FREEEXPR_
	mov	rbp, QWORD PTR 1088[r15]
	sub	rbp, 1
	js	.L4074
	.p2align 4,,10
	.p2align 3
.L4073:
	mov	rdi, QWORD PTR 64[r15+rbx*8]
	add	rbx, 1
	call	FREEEXPR_
	cmp	rbp, rbx
	jge	.L4073
.L4074:
	add	r14, 1
	add	r15, 1088
	cmp	QWORD PTR 8[rsp], r14
	jge	.L4072
	jmp	.L4130
.L4181:
.L4071:
	mov	r14, QWORD PTR 392[rdi]
	sub	r14, 1
	js	.L4130
	lea	rbp, 8[rdi]
	xor	ebx, ebx
	lea	r13, .LC23[rip]
	.p2align 4,,10
	.p2align 3
.L4077:
	mov	rdi, rbp
	xor	r8d, r8d
	mov	ecx, 1
	mov	rdx, r13
	mov	rsi, -1
	add	rbx, 1
	add	rbp, 24
	call	fb_StrAssign@PLT
	cmp	r14, rbx
	jge	.L4077
	jmp	.L4130
.L4182:
.L4076:
	lea	rbx, .LC23[rip]
	xor	r8d, r8d
	lea	rdi, 8[rdi]
	mov	ecx, 1
	mov	rdx, rbx
	mov	rsi, -1
	call	fb_StrAssign@PLT
	lea	rdi, 40[r12]
	xor	r8d, r8d
	mov	rdx, rbx
	mov	ecx, 1
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR 32[r12]
	call	FREEEXPR_
	mov	rdi, QWORD PTR 64[r12]
	call	FREEEXPR_
	jmp	.L4130
.L4183:
.L4079:
	lea	rbx, .LC23[rip]
	xor	r8d, r8d
	lea	rdi, 8[rdi]
	mov	ecx, 1
	mov	rdx, rbx
	mov	rsi, -1
	call	fb_StrAssign@PLT
	lea	rdi, 32[r12]
	xor	r8d, r8d
	mov	rdx, rbx
	mov	ecx, 1
	mov	rsi, -1
	call	fb_StrAssign@PLT
	jmp	.L4130
.L4080:
	mov	rbp, QWORD PTR 264[rdi]
	sub	rbp, 1
	js	.L4130
	xor	ebx, ebx
.L4082:
	mov	rdi, QWORD PTR 8[r12+rbx*8]
	add	rbx, 1
	call	FREESTMT_
	cmp	rbp, rbx
	jge	.L4082
	jmp	.L4130
.L4194:
	cmp	rbx, 60
	jne	.L4130
.L4083:
.L4086:
	mov	rdi, QWORD PTR 16[r12]
	call	FREEEXPR_
	jmp	.L4130
.L4087:
	movabs	rax, -12096775389185
	bt	rax, rbx
	jnc	.L4089
	cmp	rbx, 36
	je	.L4068
.L4040:
	cmp	rbx, 37
	jne	.L4130
.L4092:
	lea	rdi, 8[r12]
	xor	r8d, r8d
	mov	ecx, 1
	or	rsi, -1
	lea	rdx, .LC23[rip]
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR 32[r12]
	call	FREEEXPR_
	mov	rdi, QWORD PTR 40[r12]
	call	FREEEXPR_
	jmp	.L4130
.L4185:
	cmp	rbx, 44
	je	.L4066
	cmp	rbx, 45
	je	.L4093
	cmp	rbx, 48
	je	.L4186
	cmp	rbx, 49
	je	.L4187
	cmp	rbx, 50
	je	.L4188
	cmp	rbx, 51
	je	.L4189
	cmp	rbx, 52
	je	.L4190
	cmp	rbx, 53
	je	.L4191
	cmp	rbx, 54
	je	.L4192
	cmp	rbx, 55
	je	.L4056
	cmp	rbx, 56
	je	.L4130
	cmp	rbx, 57
	je	.L4112
	cmp	rbx, 58
	je	.L4193
	cmp	rbx, 59
	jne	.L4194
.L4116:
	mov	rax, QWORD PTR 776[rdi]
	lea	rbp, 8[rdi]
	xor	ebx, ebx
	lea	r14, .LC23[rip]
	lea	r13, -1[rax]
	jmp	.L4118
.L4195:
	mov	rdi, rbp
	xor	r8d, r8d
	mov	ecx, 1
	mov	rdx, r14
	or	rsi, -1
	add	rbx, 1
	add	rbp, 24
	call	fb_StrAssign@PLT
.L4118:
	cmp	rbx, r13
	jle	.L4195
	jmp	.L4130
.L4184:
.L4085:
	xor	r8d, r8d
	mov	ecx, 1
	lea	rdi, 16[rdi]
	or	rsi, -1
	lea	rdx, .LC23[rip]
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR 40[r12]
	call	FREEEXPR_
	mov	rdi, QWORD PTR 48[r12]
	call	FREEEXPR_
	jmp	.L4130
.L4193:
.L4114:
	lea	rdi, 8[rdi]
	xor	r8d, r8d
	mov	ecx, 1
	or	rsi, -1
	lea	rdx, .LC23[rip]
	xor	ebx, ebx
	call	fb_StrAssign@PLT
	mov	rax, QWORD PTR 32[r12]
	lea	rbp, -1[rax]
	jmp	.L4117
.L4196:
	mov	rdi, QWORD PTR 40[r12+rbx*8]
	add	rbx, 1
	call	FREEEXPR_
.L4117:
	cmp	rbx, rbp
	jle	.L4196
	jmp	.L4130
.L4112:
	lea	rdi, 8[rdi]
	xor	r8d, r8d
	mov	ecx, 1
	or	rsi, -1
	lea	rbx, .LC23[rip]
	mov	rdx, rbx
	call	fb_StrAssign@PLT
	lea	rdi, 32[r12]
.L4177:
	xor	r8d, r8d
	mov	ecx, 1
	mov	rdx, rbx
	or	rsi, -1
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR 64[r12]
	call	FREEEXPR_
	mov	rdi, QWORD PTR 72[r12]
	call	FREEEXPR_
	jmp	.L4130
.L4192:
.L4109:
	mov	rax, QWORD PTR 1288[rdi]
	lea	rbp, 8[rdi]
	xor	ebx, ebx
	lea	r14, .LC23[rip]
	lea	r13, -1[rax]
	jmp	.L4111
.L4197:
	xor	r8d, r8d
	mov	ecx, 1
	mov	rdx, r14
	or	rsi, -1
	mov	rdi, rbp
	add	rbp, 24
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR 776[r12+rbx*8]
	call	FREEEXPR_
	mov	rdi, QWORD PTR 1032[r12+rbx*8]
	add	rbx, 1
	call	FREEEXPR_
.L4111:
	cmp	rbx, r13
	jle	.L4197
	jmp	.L4130
.L4191:
.L4107:
	xor	r8d, r8d
	mov	ecx, 1
	lea	rdi, 16[rdi]
	or	rsi, -1
	lea	rdx, .LC23[rip]
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR 40[r12]
	call	FREEEXPR_
	mov	rdi, QWORD PTR 48[r12]
	call	FREEEXPR_
	mov	rdi, QWORD PTR 56[r12]
	call	FREEEXPR_
	jmp	.L4130
.L4190:
.L4104:
	mov	rdi, QWORD PTR 16[rdi]
	call	FREEEXPR_
	mov	rdi, QWORD PTR 24[r12]
	call	FREEEXPR_
	jmp	.L4130
.L4189:
.L4102:
	mov	rax, QWORD PTR 136[rdi]
	xor	ebx, ebx
	lea	rbp, -1[rax]
	jmp	.L4105
.L4198:
	mov	rdi, QWORD PTR 8[r12+rbx*8]
	add	rbx, 1
	call	FREEEXPR_
.L4105:
	cmp	rbx, rbp
	jle	.L4198
	jmp	.L4130
.L4188:
.L4100:
	xor	r8d, r8d
	mov	ecx, 1
	lea	rdi, 16[rdi]
	or	rsi, -1
	lea	rdx, .LC23[rip]
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR 8[r12]
	call	FREEEXPR_
	mov	rdi, QWORD PTR 40[r12]
	call	FREEEXPR_
	jmp	.L4130
.L4187:
.L4098:
	lea	rdi, 16[rdi]
	xor	r8d, r8d
	mov	ecx, 1
	or	rsi, -1
	lea	rbx, .LC23[rip]
	mov	rdx, rbx
	call	fb_StrAssign@PLT
	lea	rdi, 40[r12]
	jmp	.L4177
.L4186:
.L4095:
	lea	rdi, 8[rdi]
	xor	r8d, r8d
	mov	ecx, 1
	or	rsi, -1
	lea	rdx, .LC23[rip]
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR 32[r12]
	call	FREEEXPR_
	jmp	.L4130
.L4093:
	mov	rax, QWORD PTR 776[rdi]
	lea	rbx, 16[rdi]
	xor	ebp, ebp
	lea	r14, .LC23[rip]
	lea	r13, -1[rax]
	jmp	.L4096
.L4199:
	xor	r8d, r8d
	mov	ecx, 1
	mov	rdx, r14
	or	rsi, -1
	mov	rdi, rbx
	add	rbp, 1
	add	rbx, 48
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR -24[rbx]
	call	FREEEXPR_
	mov	rdi, QWORD PTR -16[rbx]
	call	FREEEXPR_
.L4096:
	cmp	rbp, r13
	jle	.L4199
	jmp	.L4130
	.cfi_endproc
.LFE192:
	.size	FREESTMT_, .-FREESTMT_
	.p2align 4
	.globl	PROCRESET_
	.type	PROCRESET_, @function
PROCRESET_:
.LFB168:
	.cfi_startproc
	endbr64
.L4201:
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 40
	.cfi_def_cfa_offset 96
	mov	rax, QWORD PTR G_PROCCNT$[rip]
	sub	rax, 1
	mov	QWORD PTR 24[rsp], rax
	js	.L4203
	xor	r14d, r14d
	lea	r12, G_PROCS$[rip]
	lea	rbp, .LC23[rip]
	.p2align 4,,10
	.p2align 3
.L4202:
	lea	rax, [r14+r14*8]
	mov	rdi, QWORD PTR [r12]
	xor	r8d, r8d
	mov	ecx, 1
	lea	rbx, [r14+rax*4]
	mov	rdx, rbp
	mov	rsi, -1
	xor	r13d, r13d
	sal	rbx, 4
	add	rdi, rbx
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR [r12]
	xor	r8d, r8d
	mov	rdx, rbp
	mov	ecx, 1
	mov	rsi, -1
	add	rdi, rbx
	add	rdi, 24
	call	fb_StrAssign@PLT
	.p2align 4,,10
	.p2align 3
.L4204:
	mov	rax, QWORD PTR [r12]
	xor	r8d, r8d
	mov	ecx, 1
	mov	rdx, rbp
	mov	rsi, -1
	add	rax, rbx
	lea	rdi, 56[r13+rax]
	add	r13, 32
	call	fb_StrAssign@PLT
	cmp	r13, 512
	jne	.L4204
.L4205:
	mov	rdx, QWORD PTR [r12]
	add	rdx, rbx
	mov	r13, QWORD PTR 576[rdx]
	test	r13, r13
	je	.L4213
.L4207:
	mov	rdi, QWORD PTR 16[r13]
	test	rdi, rdi
	je	.L4212
	mov	rax, QWORD PTR 0[r13]
	sub	rax, 1
	mov	QWORD PTR 8[rsp], rax
	js	.L4209
	xor	r15d, r15d
	.p2align 4,,10
	.p2align 3
.L4211:
	mov	rdi, QWORD PTR [rdi+r15*8]
	add	r15, 1
	call	FREESTMT_
	mov	rdi, QWORD PTR 16[r13]
	cmp	QWORD PTR 8[rsp], r15
	jge	.L4211
.L4209:
	call	free@PLT
.L4208:
.L4212:
	mov	rdi, r13
	call	free@PLT
	mov	rax, QWORD PTR [r12]
	mov	QWORD PTR 576[rbx+rax], 0
	mov	rdx, QWORD PTR [r12]
	add	rdx, rbx
.L4206:
.L4213:
	mov	r15, QWORD PTR 584[rdx]
	test	r15, r15
	je	.L4222
.L4215:
	mov	rdi, QWORD PTR [r15]
	test	rdi, rdi
	je	.L4220
	mov	rax, QWORD PTR 8[r15]
	sub	rax, 1
	mov	QWORD PTR 16[rsp], rax
	js	.L4217
	xor	r13d, r13d
	xor	r10d, r10d
	.p2align 4,,10
	.p2align 3
.L4219:
	add	rdi, r13
	xor	r8d, r8d
	mov	ecx, 1
	mov	rdx, rbp
	mov	rsi, -1
	mov	QWORD PTR 8[rsp], r10
	call	fb_StrAssign@PLT
	mov	rax, QWORD PTR [r15]
	xor	r8d, r8d
	mov	ecx, 1
	mov	rdx, rbp
	mov	rsi, -1
	lea	rdi, 24[rax+r13]
	add	r13, 56
	call	fb_StrAssign@PLT
	mov	r10, QWORD PTR 8[rsp]
	mov	rdi, QWORD PTR [r15]
	add	r10, 1
	cmp	QWORD PTR 16[rsp], r10
	jge	.L4219
.L4217:
	call	free@PLT
.L4216:
.L4220:
	mov	rdi, r15
	call	free@PLT
	mov	rax, QWORD PTR [r12]
	mov	QWORD PTR 584[rbx+rax], 0
.L4214:
.L4221:
.L4222:
	add	r14, 1
	cmp	QWORD PTR 24[rsp], r14
	jge	.L4202
.L4203:
	cmp	QWORD PTR G_PROCCAP$[rip], 0
	mov	QWORD PTR G_PROCCNT$[rip], 0
	mov	QWORD PTR G_CALLDEPTH$[rip], 0
	jne	.L4200
	lea	r12, _ZN8PROCDEFTD1Ev[rip]
	lea	rbp, _ZN8PROCDEFTC1Ev[rip]
	lea	rbx, G_PROCS$[rip]
	mov	rdx, r12
	mov	rsi, rbp
	mov	rdi, rbx
	call	fb_ArrayEraseObj@PLT
	sub	rsp, 8
	.cfi_def_cfa_offset 104
	mov	rdx, rbp
	xor	r9d, r9d
	push	31
	.cfi_def_cfa_offset 112
	mov	r8d, 1
	mov	rcx, r12
	mov	esi, 592
	mov	QWORD PTR G_PROCCAP$[rip], 32
	mov	rdi, rbx
	xor	eax, eax
	call	fb_ArrayRedimObj@PLT
	pop	rax
	.cfi_def_cfa_offset 104
	pop	rdx
	.cfi_def_cfa_offset 96
.L4223:
.L4224:
.L4225:
.L4200:
	add	rsp, 40
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE168:
	.size	PROCRESET_, .-PROCRESET_
	.section	.rodata.str1.1
.LC329:
	.string	"Expected type name after TYPE"
.LC330:
	.string	"Unterminated TYPE block: "
.LC331:
	.string	"Expected field name in TYPE "
.LC332:
	.string	"string"
	.section	.rodata.str1.8
	.align 8
.LC333:
	.string	"Expected procedure name after "
	.section	.rodata.str1.1
.LC334:
	.string	"Expected parameter name in "
.LC335:
	.string	"Unterminated "
.LC336:
	.string	": "
	.section	.rodata.str1.8
	.align 8
.LC337:
	.string	"Expected variable name after LOCAL"
	.section	.rodata.str1.1
.LC338:
	.string	"Expected variable in READ"
	.section	.rodata.str1.8
	.align 8
.LC339:
	.string	"Expected field name after '.' in READ"
	.section	.rodata.str1.1
.LC340:
	.string	"using"
.LC341:
	.string	"tab"
.LC342:
	.string	"spc"
.LC343:
	.string	"space"
.LC344:
	.string	"Expected INPUT after LINE"
	.section	.rodata.str1.8
	.align 8
.LC345:
	.string	"Expected ; or , after INPUT prompt"
	.section	.rodata.str1.1
.LC346:
	.string	"Expected variable in INPUT #"
.LC347:
	.string	"Expected variable in INPUT"
	.section	.rodata.str1.8
	.align 8
.LC348:
	.string	"Expected string variable in LINE INPUT"
	.align 8
.LC349:
	.string	"Expected FOR in OPEN statement"
	.align 8
.LC350:
	.string	"Expected INPUT, OUTPUT or APPEND after FOR"
	.section	.rodata.str1.1
.LC351:
	.string	"Expected AS in OPEN statement"
.LC352:
	.string	"Expected AS in NAME statement"
	.section	.rodata.str1.8
	.align 8
.LC353:
	.string	"Expected label or line number after GOTO"
	.align 8
.LC354:
	.string	"Expected label or line number after GOSUB"
	.section	.rodata.str1.1
.LC355:
	.string	"Expected THEN after IF"
.LC356:
	.string	"Expected THEN after ELSEIF"
	.section	.rodata.str1.8
	.align 8
.LC358:
	.string	"Expected relational operator after CASE IS"
	.section	.rodata.str1.1
.LC359:
	.string	"in"
.LC360:
	.string	"Expected variable after FOR"
.LC361:
	.string	"Expected array name after IN"
.LC362:
	.string	"Expected TO"
.LC363:
	.string	"_prim"
.LC364:
	.string	"Expected array name after DIM"
.LC365:
	.string	"Unknown TYPE in DIM: "
	.section	.rodata.str1.8
	.align 8
.LC366:
	.string	"Initializer list {...} only supported for 1D arrays"
	.section	.rodata.str1.1
.LC367:
	.string	"Expected '{' after '=' in DIM"
	.section	.rodata.str1.8
	.align 8
.LC368:
	.string	"Expected array name after REDIM"
	.align 8
.LC369:
	.string	"Expected array name after ERASE"
	.align 8
.LC370:
	.string	"Expected first variable/array in SWAP"
	.section	.rodata.str1.1
.LC371:
	.string	"Expected comma in SWAP"
	.section	.rodata.str1.8
	.align 8
.LC372:
	.string	"Expected second variable/array in SWAP"
	.section	.rodata.str1.1
.LC373:
	.string	"Expected array name"
	.section	.rodata.str1.8
	.align 8
.LC374:
	.string	"Expected variable after INC/DEC"
	.align 8
.LC375:
	.string	"Expected destination string array in SPLIT"
	.align 8
.LC376:
	.string	"Expected dictionary name after DICT"
	.align 8
.LC377:
	.string	"Expected dictionary name after DSET"
	.align 8
.LC378:
	.string	"Expected dictionary name after DDEL"
	.align 8
.LC379:
	.string	"Expected dictionary name after DCLEAR"
	.align 8
.LC380:
	.string	"Expected dictionary name after DKEYS"
	.align 8
.LC381:
	.string	"Expected destination string array in DKEYS"
	.align 8
.LC382:
	.string	"Expected matrix/array name after MAT PRINT"
	.section	.rodata.str1.1
.LC383:
	.string	"left$"
.LC384:
	.string	"mid$"
.LC385:
	.string	"right$"
.LC386:
	.string	"Expected string variable in "
.LC387:
	.string	" assignment"
.LC388:
	.string	"Expected '=' after "
.LC389:
	.string	"(...)"
.LC390:
	.string	"Expected SUB name"
.LC391:
	.string	"Expected variable after LET"
	.section	.rodata.str1.8
	.align 8
.LC392:
	.string	"Cannot use reserved word as variable: "
	.section	.rodata.str1.1
.LC393:
	.string	"Expected field name after '"
.LC394:
	.string	".'"
.LC395:
	.string	"Expected = in assignment"
	.text
	.p2align 4
	.globl	PARSESINGLESTMT
	.type	PARSESINGLESTMT, @function
PARSESINGLESTMT:
.LFB188:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	xor	edx, edx
	mov	r15, rdi
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 296
	.cfi_def_cfa_offset 352
	mov	rax, QWORD PTR 8[rdi]
	mov	rcx, QWORD PTR [rdi]
	test	rax, rax
	mov	rdi, QWORD PTR 16[rcx]
	cmovs	rax, rdx
	mov	rdx, QWORD PTR [rcx]
	cmp	rdx, rax
	jle	.L4244
.L4245:
	sal	rax, 5
	add	rdi, rax
	mov	r14, QWORD PTR 24[rdi]
	test	r14, r14
	jne	.L5049
.L5546:
	call	fb_TRIM@PLT
	xor	esi, esi
	lea	rbx, 64[rsp]
	mov	rdi, rax
	call	fb_StrLcase2@PLT
	xor	r8d, r8d
	mov	rdi, rbx
	mov	QWORD PTR 16[rsp], rbx
	mov	rdx, rax
	mov	rcx, -1
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	ecx, 5
	lea	rdx, .LC297[rip]
	mov	rdi, rbx
	mov	rsi, -1
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L5540
	mov	rax, QWORD PTR 8[r15]
	mov	edx, 0
	add	rax, 1
	cmovns	rdx, rax
	mov	QWORD PTR 8[r15], rax
	mov	rdi, rdx
	mov	rdx, QWORD PTR [r15]
	mov	rax, QWORD PTR [rdx]
	cmp	rax, rdi
	jle	.L4250
	sal	rdi, 5
	add	rdi, QWORD PTR 16[rdx]
.L4251:
	cmp	QWORD PTR 24[rdi], 0
	jne	.L4252
	call	fb_TRIM@PLT
	xor	esi, esi
	mov	rdi, rax
	call	fb_StrLcase2@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rsi, -1
	mov	rdx, rax
	lea	rax, 128[rsp]
	mov	rdi, rax
	mov	QWORD PTR 24[rsp], rax
	call	fb_StrInit@PLT
	mov	r12, QWORD PTR G_TYPEDEFCNT$[rip]
	add	QWORD PTR 8[r15], 1
	mov	rax, QWORD PTR G_TYPEDEFCAP$[rip]
	cmp	r12, rax
	jge	.L5541
.L4253:
.L4256:
	imul	r12, r12, 1824
	mov	rdi, QWORD PTR G_TYPEDEFS$[rip]
	mov	rdx, QWORD PTR 24[rsp]
	xor	r8d, r8d
	mov	rcx, -1
	mov	rsi, -1
	add	rdi, r12
	call	fb_StrAssign@PLT
	mov	rax, QWORD PTR G_TYPEDEFS$[rip]
	mov	QWORD PTR 1816[r12+rax], 0
	jmp	.L4292
	.p2align 4,,10
	.p2align 3
.L5545:
	sal	rax, 5
	mov	rax, QWORD PTR 24[rsi+rax]
	cmp	rax, 10
	je	.L4259
.L4258:
	cmp	rax, 8
	je	.L4260
	mov	rax, QWORD PTR 8[r15]
	xor	edx, edx
	test	rax, rax
	cmovs	rax, rdx
	cmp	rax, rcx
	jge	.L4265
	sal	rax, 5
	lea	rbx, [rsi+rax]
.L4266:
	cmp	QWORD PTR 24[rbx], 12
	je	.L4267
	mov	rdi, rbx
	lea	r14, 192[rsp]
	call	fb_TRIM@PLT
	xor	esi, esi
	mov	rdi, rax
	call	fb_StrLcase2@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, r14
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	ecx, 8
	lea	rdx, .LC298[rip]
	mov	rdi, r14
	mov	rsi, -1
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L5542
	mov	ecx, 4
	lea	rdx, .LC225[rip]
	mov	rsi, -1
	mov	rdi, r14
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L4277
	mov	rax, QWORD PTR 8[r15]
	mov	rcx, QWORD PTR [r15]
	mov	edx, 0
	add	rax, 1
	mov	rdi, QWORD PTR 16[rcx]
	cmovs	rax, rdx
	mov	rdx, QWORD PTR [rcx]
	cmp	rdx, rax
	jle	.L4275
	sal	rax, 5
	add	rdi, rax
.L4276:
	call	fb_TRIM@PLT
	xor	esi, esi
	mov	rdi, rax
	call	fb_StrLcase2@PLT
	mov	ecx, 5
	lea	rdx, .LC297[rip]
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L5543
.L4277:
	cmp	QWORD PTR 24[rbx], 0
	jne	.L5544
	mov	rdi, rbx
	lea	rbx, 224[rsp]
	lea	rbp, 160[rsp]
	call	fb_TRIM@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, rbx
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	add	QWORD PTR 8[r15], 1
	mov	esi, 1
	mov	rdi, rbx
	call	fb_RIGHT@PLT
	mov	ecx, 2
	lea	rdx, .LC47[rip]
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	pxor	xmm0, xmm0
	mov	rdi, rbp
	mov	ecx, 3
	test	eax, eax
	lea	rdx, .LC274[rip]
	mov	rsi, -1
	movaps	XMMWORD PTR 160[rsp], xmm0
	mov	QWORD PTR 176[rsp], 0
	sete	r13b
	xor	r8d, r8d
	call	fb_StrAssign@PLT
	mov	rsi, rbp
	mov	rdi, r15
	call	MATCHWORD
	mov	rdi, rbp
	mov	BYTE PTR 8[rsp], al
	call	fb_StrDelete@PLT
	movzx	eax, BYTE PTR 8[rsp]
	test	al, al
	je	.L4287
	mov	rax, QWORD PTR 8[r15]
	mov	rcx, QWORD PTR [r15]
	xor	edx, edx
	test	rax, rax
	mov	rdi, QWORD PTR 16[rcx]
	cmovs	rax, rdx
	mov	rdx, QWORD PTR [rcx]
	cmp	rdx, rax
	jle	.L4280
	sal	rax, 5
	add	rdi, rax
.L4281:
	call	fb_TRIM@PLT
	xor	esi, esi
	lea	rbp, 256[rsp]
	mov	rdi, rax
	call	fb_StrLcase2@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, rbp
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	add	QWORD PTR 8[r15], 1
	mov	rdi, rbp
	mov	ecx, 7
	lea	rdx, .LC332[rip]
	mov	rsi, -1
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L4286
	mov	esi, 1
	mov	rdi, rbx
	call	fb_RIGHT@PLT
	mov	ecx, 2
	lea	rdx, .LC47[rip]
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L4284
	xor	r8d, r8d
	mov	ecx, 2
	mov	rdi, rbx
	mov	rsi, -1
	lea	rdx, .LC47[rip]
	call	fb_StrConcatAssign@PLT
.L4284:
	mov	r13d, 1
.L4282:
.L4285:
.L4286:
	mov	rdi, rbp
	call	fb_StrDelete@PLT
.L4278:
.L4287:
	mov	rdx, QWORD PTR G_TYPEDEFS$[rip]
	mov	rax, QWORD PTR 1816[r12+rdx]
	cmp	rax, 31
	jg	.L4291
	lea	rcx, 0[0+rax*8]
	xor	r8d, r8d
	mov	rsi, -1
	sub	rcx, rax
	lea	r9, [r12+rcx*8]
	mov	rcx, -1
	lea	rdi, 24[rdx+r9]
	mov	rdx, rbx
	mov	QWORD PTR 8[rsp], r9
	call	fb_StrAssign@PLT
	mov	rax, QWORD PTR G_TYPEDEFS$[rip]
	mov	r9, QWORD PTR 8[rsp]
	mov	BYTE PTR 48[r9+rax], r13b
	test	r13b, r13b
	jne	.L4289
	lea	rbp, 256[rsp]
	xor	r8d, r8d
	mov	ecx, 2
	mov	rsi, -1
	lea	rdx, .LC37[rip]
	mov	rdi, rbp
	call	fb_StrInit@PLT
	mov	r9, QWORD PTR 8[rsp]
.L4290:
	mov	rax, QWORD PTR G_TYPEDEFS$[rip]
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdx, rbp
	mov	rsi, -1
	lea	rdi, 56[r9+rax]
	call	fb_StrAssign@PLT
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	mov	rax, QWORD PTR G_TYPEDEFS$[rip]
	add	rax, r12
	add	QWORD PTR 1816[rax], 1
.L4288:
.L4291:
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	mov	rdi, r14
	call	fb_StrDelete@PLT
.L4292:
	mov	rdi, QWORD PTR [r15]
	mov	rdx, QWORD PTR 8[r15]
	mov	rsi, QWORD PTR 16[rdi]
	mov	rcx, QWORD PTR [rdi]
.L4264:
	xor	eax, eax
	test	rdx, rdx
	cmovns	rax, rdx
	cmp	rcx, rax
	jg	.L5545
	mov	rax, rcx
	sal	rax, 5
	mov	rax, QWORD PTR -8[rsi+rax]
	cmp	rax, 10
	jne	.L4258
.L4259:
	add	rdx, 1
	mov	eax, 0
	mov	QWORD PTR 8[r15], rdx
	cmovns	rax, rdx
	mov	rcx, QWORD PTR [rdi]
	mov	rsi, QWORD PTR 16[rdi]
	cmp	rcx, rax
	jle	.L4262
	sal	rax, 5
	cmp	QWORD PTR 24[rsi+rax], 8
	jne	.L4264
	.p2align 4,,10
	.p2align 3
.L4260:
	add	rdx, 1
	mov	QWORD PTR 8[r15], rdx
	mov	rsi, QWORD PTR 16[rdi]
	mov	rcx, QWORD PTR [rdi]
	jmp	.L4264
	.p2align 4,,10
	.p2align 3
.L4265:
	sal	rcx, 5
	lea	rbx, -32[rsi+rcx]
	jmp	.L4266
	.p2align 4,,10
	.p2align 3
.L4280:
	sal	rdx, 5
	lea	rdi, -32[rdi+rdx]
	jmp	.L4281
	.p2align 4,,10
	.p2align 3
.L4262:
	mov	rax, rcx
	sal	rax, 5
	cmp	QWORD PTR -8[rsi+rax], 8
	jne	.L4264
	jmp	.L4260
	.p2align 4,,10
	.p2align 3
.L4275:
	sal	rdx, 5
	lea	rdi, -32[rdi+rdx]
	jmp	.L4276
	.p2align 4,,10
	.p2align 3
.L4289:
	lea	rbp, 256[rsp]
	xor	r8d, r8d
	mov	ecx, 1
	mov	rsi, -1
	lea	rdx, .LC23[rip]
	mov	rdi, rbp
	mov	QWORD PTR 8[rsp], r9
	call	fb_StrInit@PLT
	mov	r9, QWORD PTR 8[rsp]
	jmp	.L4290
	.p2align 4,,10
	.p2align 3
.L4244:
	sal	rdx, 5
	lea	rdi, -32[rdi+rdx]
	mov	r14, QWORD PTR 24[rdi]
	test	r14, r14
	je	.L5546
.L5049:
	xor	ebx, ebx
.L4243:
	add	rsp, 296
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	mov	rax, rbx
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L4252:
	.cfi_restore_state
	mov	esi, 29
	lea	rdi, .LC329[rip]
.L5514:
	call	fb_StrAllocTempDescZEx@PLT
	xor	edi, edi
	mov	edx, 1
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	rdi, QWORD PTR 16[rsp]
	call	fb_StrDelete@PLT
	jmp	.L5049
	.p2align 4,,10
	.p2align 3
.L4250:
	mov	rdx, QWORD PTR 16[rdx]
	sal	rax, 5
	lea	rdi, -32[rdx+rax]
	jmp	.L4251
	.p2align 4,,10
	.p2align 3
.L5540:
	mov	rbp, QWORD PTR 16[rsp]
	mov	ecx, 4
	lea	rdx, .LC300[rip]
	mov	rsi, -1
	mov	rdi, rbp
	call	fb_StrCompare@PLT
	lea	rdx, .LC302[rip]
	mov	ecx, 9
	mov	rdi, rbp
	mov	rsi, -1
	mov	ebx, eax
	call	fb_StrCompare@PLT
	cmp	ebx, 1
	mov	edx, eax
	sbb	eax, eax
	cmp	edx, 1
	sbb	edx, edx
	or	eax, edx
	je	.L5547
	mov	rdi, QWORD PTR 16[rsp]
	lea	rdx, .LC302[rip]
	mov	ecx, 9
	mov	rsi, -1
	call	fb_StrCompare@PLT
	mov	edx, 0
	mov	DWORD PTR 8[rsp], eax
	mov	rax, QWORD PTR 8[r15]
	add	rax, 1
	cmovns	rdx, rax
	mov	QWORD PTR 8[r15], rax
	mov	rdi, rdx
	mov	rdx, QWORD PTR [r15]
	mov	rax, QWORD PTR [rdx]
	cmp	rdi, rax
	jl	.L5548
	mov	rdx, QWORD PTR 16[rdx]
	sal	rax, 5
	lea	rdi, -32[rdx+rax]
.L4298:
	mov	r13, QWORD PTR 24[rdi]
	test	r13, r13
	jne	.L4299
	call	fb_TRIM@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rsi, -1
	mov	rdx, rax
	lea	rax, 128[rsp]
	mov	rbx, rax
	mov	rdi, rax
	mov	QWORD PTR 24[rsp], rax
	call	fb_StrInit@PLT
	xor	esi, esi
	mov	rdi, rbx
	call	fb_StrLcase2@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rsi, -1
	mov	rdx, rax
	lea	rax, 160[rsp]
	mov	rdi, rax
	mov	QWORD PTR 32[rsp], rax
	call	fb_StrInit@PLT
	mov	rax, QWORD PTR G_PROCCNT$[rip]
	add	QWORD PTR 8[r15], 1
	mov	rdx, QWORD PTR G_PROCCAP$[rip]
	cmp	rax, rdx
	jl	.L4303
	add	rdx, rdx
	sub	rsp, 8
	.cfi_def_cfa_offset 360
	lea	rcx, _ZN8PROCDEFTD1Ev[rip]
	xor	eax, eax
	mov	QWORD PTR G_PROCCAP$[rip], rdx
	sub	rdx, 1
	xor	r9d, r9d
	mov	r8d, 1
	push	rdx
	.cfi_def_cfa_offset 368
	mov	esi, 592
	lea	rdx, _ZN8PROCDEFTC1Ev[rip]
	lea	rdi, G_PROCS$[rip]
	call	fb_ArrayRedimPresvObj@PLT
	mov	rax, QWORD PTR G_PROCCNT$[rip]
	pop	rdx
	.cfi_def_cfa_offset 360
	pop	rcx
	.cfi_def_cfa_offset 352
.L4300:
.L4303:
	lea	rdx, [rax+rax*8]
	mov	rdi, QWORD PTR G_PROCS$[rip]
	xor	r8d, r8d
	mov	rcx, -1
	lea	rax, [rax+rdx*4]
	mov	rdx, QWORD PTR 32[rsp]
	mov	rsi, -1
	sal	rax, 4
	add	rdi, rax
	mov	r14, rax
	mov	QWORD PTR 40[rsp], rax
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR G_PROCS$[rip]
	xor	r8d, r8d
	mov	rdx, QWORD PTR 24[rsp]
	mov	rcx, -1
	mov	rsi, -1
	add	rdi, r14
	add	rdi, 24
	call	fb_StrAssign@PLT
	mov	eax, DWORD PTR 8[rsp]
	mov	esi, 1
	mov	edi, 24
	test	eax, eax
	mov	rax, QWORD PTR G_PROCS$[rip]
	sete	BYTE PTR 48[r14+rax]
	mov	rax, QWORD PTR G_PROCS$[rip]
	mov	QWORD PTR 568[r14+rax], 0
	call	calloc@PLT
	mov	esi, 1
	mov	edi, 3584
	movdqa	xmm0, XMMWORD PTR .LC76[rip]
	mov	rbx, rax
	movups	XMMWORD PTR 8[rax], xmm0
	call	calloc@PLT
	mov	QWORD PTR [rbx], rax
	mov	rax, QWORD PTR G_PROCS$[rip]
	mov	QWORD PTR 584[r14+rax], rbx
	mov	rdx, QWORD PTR 8[r15]
	xor	eax, eax
	mov	rcx, QWORD PTR [r15]
	test	rdx, rdx
	cmovns	rax, rdx
	mov	rsi, QWORD PTR [rcx]
	cmp	rax, rsi
	jge	.L4304
	sal	rax, 5
	add	rax, QWORD PTR 16[rcx]
.L4305:
	cmp	QWORD PTR 24[rax], 4
	je	.L5549
.L4306:
.L4325:
	mov	r14d, DWORD PTR 8[rsp]
	test	r14d, r14d
	je	.L5550
.L4327:
	mov	esi, 1
	mov	edi, 24
	call	calloc@PLT
	mov	rsi, QWORD PTR 40[rsp]
	mov	QWORD PTR 56[rsp], r13
	mov	rbx, rax
	mov	rax, QWORD PTR G_LBLS$[rip]
	mov	QWORD PTR 48[rsp], rax
	mov	rax, QWORD PTR G_PROCS$[rip]
	mov	rax, QWORD PTR 584[rsi+rax]
	mov	QWORD PTR G_LBLS$[rip], rax
	jmp	.L4373
	.p2align 4,,10
	.p2align 3
.L5553:
	sal	rax, 5
	mov	rax, QWORD PTR 24[rbp+rax]
	cmp	rax, 10
	je	.L4330
.L5509:
	cmp	rax, 8
	je	.L4331
	mov	rax, QWORD PTR 8[r15]
	xor	edx, edx
	test	rax, rax
	cmovs	rax, rdx
	cmp	rcx, rax
	jle	.L4336
	sal	rax, 5
	add	rbp, rax
.L4337:
	cmp	QWORD PTR 24[rbp], 12
	je	.L4338
	mov	rdi, rbp
	lea	r14, 192[rsp]
	call	fb_TRIM@PLT
	xor	esi, esi
	mov	rdi, rax
	call	fb_StrLcase2@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, r14
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	r12d, DWORD PTR 8[rsp]
	test	r12d, r12d
	jne	.L5551
	mov	ecx, 12
	lea	rdx, .LC303[rip]
	mov	rsi, -1
	mov	rdi, r14
	call	fb_StrCompare@PLT
	mov	r13d, -1
	cmp	eax, 1
	sbb	rax, rax
.L4346:
	test	rax, rax
	jne	.L4347
	mov	ecx, 4
	lea	rdx, .LC225[rip]
	mov	rsi, -1
	mov	rdi, r14
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L4357
	mov	rax, QWORD PTR 8[r15]
	mov	rcx, QWORD PTR [r15]
	mov	edx, 0
	add	rax, 1
	mov	rdi, QWORD PTR 16[rcx]
	cmovs	rax, rdx
	mov	rdx, QWORD PTR [rcx]
	cmp	rax, rdx
	jge	.L4351
	sal	rax, 5
	add	rdi, rax
.L4352:
	call	fb_TRIM@PLT
	xor	esi, esi
	lea	r12, 256[rsp]
	mov	rdi, rax
	call	fb_StrLcase2@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, r12
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	r11d, DWORD PTR 8[rsp]
	test	r11d, r11d
	jne	.L4353
	test	r13d, r13d
	jne	.L4354
.L4356:
	mov	rdi, r12
	call	fb_StrDelete@PLT
.L4348:
.L4357:
	cmp	QWORD PTR 24[rbp], 11
	je	.L4358
	mov	rdi, r15
	call	PARSESINGLESTMT
	mov	rbp, rax
	test	rax, rax
	je	.L5552
.L4360:
	mov	rsi, QWORD PTR 8[rbx]
	test	rsi, rsi
	jle	.L4365
	mov	rax, QWORD PTR [rbx]
	mov	rdi, QWORD PTR 16[rbx]
	cmp	rsi, rax
	jg	.L4368
	lea	rax, [rsi+rsi]
	sal	rsi, 4
	mov	QWORD PTR 8[rbx], rax
	call	realloc@PLT
	mov	QWORD PTR 16[rbx], rax
	mov	rdi, rax
	mov	rax, QWORD PTR [rbx]
.L4366:
.L4368:
	mov	QWORD PTR [rdi+rax*8], rbp
	add	QWORD PTR [rbx], 1
.L4362:
.L4372:
	mov	rdi, r14
	call	fb_StrDelete@PLT
.L4373:
	mov	rsi, QWORD PTR [r15]
	mov	rdx, QWORD PTR 8[r15]
	mov	rbp, QWORD PTR 16[rsi]
	mov	rcx, QWORD PTR [rsi]
.L4335:
	xor	eax, eax
	test	rdx, rdx
	cmovns	rax, rdx
	cmp	rax, rcx
	jl	.L5553
	mov	rax, rcx
	sal	rax, 5
	mov	rax, QWORD PTR -8[rbp+rax]
	cmp	rax, 10
	jne	.L5509
.L4330:
	add	rdx, 1
	mov	eax, 0
	mov	QWORD PTR 8[r15], rdx
	cmovns	rax, rdx
	mov	rcx, QWORD PTR [rsi]
	mov	rbp, QWORD PTR 16[rsi]
	cmp	rax, rcx
	jge	.L4333
	sal	rax, 5
	cmp	QWORD PTR 24[rbp+rax], 8
	jne	.L4335
	.p2align 4,,10
	.p2align 3
.L4331:
	add	rdx, 1
	mov	QWORD PTR 8[r15], rdx
	mov	rbp, QWORD PTR 16[rsi]
	mov	rcx, QWORD PTR [rsi]
	jmp	.L4335
	.p2align 4,,10
	.p2align 3
.L5541:
	add	rax, rax
	sub	rsp, 8
	.cfi_def_cfa_offset 360
	mov	esi, 1824
	xor	r9d, r9d
	mov	QWORD PTR G_TYPEDEFCAP$[rip], rax
	sub	rax, 1
	lea	rdi, G_TYPEDEFS$[rip]
	mov	r8d, 1
	push	rax
	.cfi_def_cfa_offset 368
	lea	rcx, _ZN8TYPEDEFTD1Ev[rip]
	lea	rdx, _ZN8TYPEDEFTC1Ev[rip]
	xor	eax, eax
	call	fb_ArrayRedimPresvObj@PLT
	pop	rsi
	.cfi_def_cfa_offset 360
	mov	r12, QWORD PTR G_TYPEDEFCNT$[rip]
	pop	rdi
	.cfi_def_cfa_offset 352
	jmp	.L4256
	.p2align 4,,10
	.p2align 3
.L4267:
	mov	esi, 25
	lea	rdi, .LC330[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	rbx, QWORD PTR 24[rsp]
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rbx
	call	fb_PrintString@PLT
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	mov	rdi, QWORD PTR 16[rsp]
	call	fb_StrDelete@PLT
	jmp	.L5049
	.p2align 4,,10
	.p2align 3
.L5542:
	add	QWORD PTR 8[r15], 1
	mov	rdi, r14
	call	fb_StrDelete@PLT
.L4274:
	mov	esi, 1
	mov	edi, 8
	add	QWORD PTR G_TYPEDEFCNT$[rip], 1
	call	calloc@PLT
	mov	rdi, QWORD PTR 24[rsp]
	mov	QWORD PTR [rax], 56
	mov	rbx, rax
	call	fb_StrDelete@PLT
	mov	rdi, QWORD PTR 16[rsp]
	call	fb_StrDelete@PLT
	jmp	.L4243
	.p2align 4,,10
	.p2align 3
.L5544:
	mov	esi, 28
	lea	rdi, .LC331[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	rbx, QWORD PTR 24[rsp]
	xor	edi, edi
	mov	edx, 1
	mov	rsi, rbx
	call	fb_PrintString@PLT
	mov	rdi, r14
.L5515:
	call	fb_StrDelete@PLT
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	mov	rdi, QWORD PTR 16[rsp]
	call	fb_StrDelete@PLT
	jmp	.L5049
	.p2align 4,,10
	.p2align 3
.L5548:
	sal	rdi, 5
	add	rdi, QWORD PTR 16[rdx]
	jmp	.L4298
	.p2align 4,,10
	.p2align 3
.L4336:
	sal	rcx, 5
	lea	rbp, -32[rbp+rcx]
	jmp	.L4337
	.p2align 4,,10
	.p2align 3
.L5551:
	mov	ecx, 7
	lea	rdx, .LC301[rip]
	mov	rsi, -1
	mov	rdi, r14
	call	fb_StrCompare@PLT
	cmp	eax, 1
	sbb	rax, rax
	xor	r13d, r13d
	jmp	.L4346
	.p2align 4,,10
	.p2align 3
.L4351:
	sal	rdx, 5
	lea	rdi, -32[rdi+rdx]
	jmp	.L4352
	.p2align 4,,10
	.p2align 3
.L4358:
	mov	rdi, rbp
	lea	r12, 256[rsp]
	call	fb_TRIM@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, r12
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	esi, 1
	mov	rdi, r12
	call	fb_RIGHT@PLT
	mov	ecx, 2
	lea	rdx, .LC30[rip]
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L4361
	mov	rsi, -1
	mov	rdi, r12
	call	fb_StrLen@PLT
	mov	rdi, r12
	lea	rsi, -1[rax]
	call	fb_LEFT@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, r12
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrAssign@PLT
.L4361:
	mov	rdi, QWORD PTR [rbx]
	pxor	xmm0, xmm0
	mov	QWORD PTR 240[rsp], 0
	lea	rbp, 224[rsp]
	movaps	XMMWORD PTR 224[rsp], xmm0
	call	fb_LongintToStr@PLT
	mov	rdi, rax
	call	fb_TRIM@PLT
	xor	r8d, r8d
	mov	rdi, rbp
	mov	rcx, -1
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR G_LBLS$[rip]
	mov	rdx, rbp
	mov	rsi, r12
	call	MAPPUT_
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	add	QWORD PTR 8[r15], 1
	mov	rdi, r12
	call	fb_StrDelete@PLT
	jmp	.L4372
	.p2align 4,,10
	.p2align 3
.L4333:
	mov	rax, rcx
	sal	rax, 5
	cmp	QWORD PTR -8[rbp+rax], 8
	jne	.L4335
	jmp	.L4331
	.p2align 4,,10
	.p2align 3
.L5547:
	mov	rdi, QWORD PTR 16[rsp]
	mov	ecx, 6
	lea	rdx, .LC304[rip]
	mov	rsi, -1
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L5554
	mov	rax, QWORD PTR 8[r15]
	mov	esi, 1
	mov	edi, 784
	lea	r13, .LC274[rip]
	lea	r12, 1[rax]
	mov	QWORD PTR 8[r15], r12
	call	calloc@PLT
	mov	rdx, QWORD PTR [r15]
	mov	QWORD PTR [rax], 59
	mov	rbx, rax
	mov	QWORD PTR 776[rax], 0
.L4376:
	xor	eax, eax
	test	r12, r12
	mov	rcx, QWORD PTR [rdx]
	mov	rdi, QWORD PTR 16[rdx]
	cmovns	rax, r12
	cmp	rax, rcx
	jge	.L4377
	sal	rax, 5
	add	rdi, rax
.L4378:
	cmp	QWORD PTR 24[rdi], 0
	jne	.L4379
	cmp	QWORD PTR 776[rbx], 31
	jle	.L5555
.L4380:
.L4382:
	add	r12, 1
	pxor	xmm0, xmm0
	xor	r8d, r8d
	mov	ecx, 3
	mov	QWORD PTR 8[r15], r12
	lea	r12, 256[rsp]
	mov	rdx, r13
	mov	rsi, -1
	mov	rdi, r12
	movaps	XMMWORD PTR 256[rsp], xmm0
	mov	QWORD PTR 272[rsp], 0
	call	fb_StrAssign@PLT
	mov	rdi, r15
	mov	rsi, r12
	call	MATCHWORD
	mov	rdi, r12
	mov	ebp, eax
	call	fb_StrDelete@PLT
	test	bpl, bpl
	je	.L5556
	mov	rax, QWORD PTR 8[r15]
	lea	r12, 1[rax]
	mov	QWORD PTR 8[r15], r12
.L4384:
	mov	rdx, QWORD PTR [r15]
	xor	eax, eax
	test	r12, r12
	cmovns	rax, r12
	mov	rcx, QWORD PTR [rdx]
	mov	rsi, QWORD PTR 16[rdx]
	cmp	rax, rcx
	jge	.L4385
	sal	rax, 5
	cmp	QWORD PTR 24[rsi+rax], 6
	je	.L4387
.L5506:
	mov	rdi, QWORD PTR 16[rsp]
	call	fb_StrDelete@PLT
	jmp	.L4243
	.p2align 4,,10
	.p2align 3
.L4299:
	mov	esi, 30
	lea	rdi, .LC333[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edi, edi
	xor	edx, edx
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	rbx, QWORD PTR 16[rsp]
	xor	esi, esi
	mov	rdi, rbx
	call	fb_StrUcase2@PLT
.L5516:
	xor	edi, edi
	mov	rsi, rax
	mov	edx, 1
	call	fb_PrintString@PLT
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	jmp	.L5049
	.p2align 4,,10
	.p2align 3
.L4353:
	mov	ecx, 4
	lea	rdx, .LC300[rip]
.L5482:
.L4355:
	mov	rsi, -1
	mov	rdi, r12
	call	fb_StrCompare@PLT
	cmp	eax, 1
	sbb	rax, rax
	test	rax, rax
	je	.L4356
	add	QWORD PTR 8[r15], 2
	mov	rdi, r12
	call	fb_StrDelete@PLT
	mov	rdi, r14
	call	fb_StrDelete@PLT
.L4350:
	mov	rax, QWORD PTR 48[rsp]
	mov	r14, QWORD PTR 40[rsp]
	mov	rdi, rbx
	mov	QWORD PTR G_LBLS$[rip], rax
	mov	rax, QWORD PTR G_PROCS$[rip]
	mov	rsi, QWORD PTR 584[r14+rax]
	call	RESOLVEBLOCKS_
	mov	esi, 1
	mov	rax, QWORD PTR G_PROCS$[rip]
	mov	edi, 8
	add	QWORD PTR G_PROCCNT$[rip], 1
	mov	QWORD PTR 576[r14+rax], rbx
	call	calloc@PLT
	mov	rdi, QWORD PTR 32[rsp]
	mov	QWORD PTR [rax], 56
	mov	rbx, rax
	call	fb_StrDelete@PLT
	mov	rdi, QWORD PTR 24[rsp]
	call	fb_StrDelete@PLT
	mov	rdi, QWORD PTR 16[rsp]
	call	fb_StrDelete@PLT
	jmp	.L4243
.L4354:
	mov	ecx, 9
	lea	rdx, .LC302[rip]
	jmp	.L5482
.L5543:
	add	QWORD PTR 8[r15], 2
	mov	rdi, r14
	call	fb_StrDelete@PLT
	jmp	.L4274
.L5552:
	mov	rax, QWORD PTR G_PARSEERROR$[rip]
	cmp	rax, 65534
	jg	.L4363
	add	rax, 1
	mov	QWORD PTR G_PARSEERROR$[rip], rax
.L4363:
	mov	rsi, QWORD PTR [r15]
	mov	rdx, QWORD PTR 8[r15]
	jmp	.L4371
	.p2align 4,,10
	.p2align 3
.L5557:
	sal	rax, 5
	mov	rax, QWORD PTR 24[rdi+rax]
	sub	rax, 10
	test	rax, -3
	je	.L4372
.L4370:
	mov	QWORD PTR 8[r15], rdx
.L4371:
	xor	eax, eax
	test	rdx, rdx
	mov	rcx, QWORD PTR [rsi]
	mov	rdi, QWORD PTR 16[rsi]
	cmovns	rax, rdx
	add	rdx, 1
	cmp	rax, rcx
	jl	.L5557
	sal	rcx, 5
	mov	rax, QWORD PTR -8[rdi+rcx]
	sub	rax, 10
	test	rax, -3
	jne	.L4370
	jmp	.L4372
.L4365:
	mov	QWORD PTR 8[rbx], 64
	mov	edi, 512
	mov	esi, 1
	call	calloc@PLT
	mov	QWORD PTR 16[rbx], rax
	mov	rdi, rax
	mov	rax, QWORD PTR [rbx]
	jmp	.L4368
.L4304:
	mov	rax, QWORD PTR 16[rcx]
	sal	rsi, 5
	lea	rax, -32[rax+rsi]
	jmp	.L4305
.L4377:
	sal	rcx, 5
	lea	rdi, -32[rdi+rcx]
	jmp	.L4378
.L4385:
	sal	rcx, 5
	cmp	QWORD PTR -8[rsi+rcx], 6
	jne	.L5506
.L4387:
	add	r12, 1
	mov	QWORD PTR 8[r15], r12
	jmp	.L4376
.L4338:
	mov	esi, 13
	lea	rdi, .LC335[rip]
	mov	r13, QWORD PTR 56[rsp]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	rdi, QWORD PTR 16[rsp]
	xor	esi, esi
	call	fb_StrUcase2@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	esi, 2
	lea	rdi, .LC336[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	rsi, QWORD PTR 24[rsp]
	mov	edx, 1
	xor	edi, edi
	call	fb_PrintString@PLT
	mov	rax, QWORD PTR 48[rsp]
	mov	QWORD PTR G_LBLS$[rip], rax
	test	rbx, rbx
	je	.L4341
	mov	rax, QWORD PTR 16[rbx]
	test	rax, rax
	je	.L4345
	mov	rbp, QWORD PTR [rbx]
	sub	rbp, 1
	jns	.L4344
	jmp	.L4343
	.p2align 4,,10
	.p2align 3
.L5558:
	mov	rax, QWORD PTR 16[rbx]
.L4344:
	mov	rdi, QWORD PTR [rax+r13*8]
	add	r13, 1
	call	FREESTMT_
	cmp	rbp, r13
	jge	.L5558
.L4343:
	mov	rdi, QWORD PTR 16[rbx]
	call	free@PLT
.L4342:
.L4345:
	mov	rdi, rbx
	call	free@PLT
.L4341:
	mov	rdi, QWORD PTR 32[rsp]
	call	fb_StrDelete@PLT
	mov	rdi, QWORD PTR 24[rsp]
	call	fb_StrDelete@PLT
	mov	rdi, QWORD PTR 16[rsp]
	call	fb_StrDelete@PLT
	jmp	.L5049
.L4347:
	add	QWORD PTR 8[r15], 1
	mov	rdi, r14
	call	fb_StrDelete@PLT
	jmp	.L4350
.L5554:
	mov	rdi, QWORD PTR 16[rsp]
	mov	ecx, 5
	lea	rdx, .LC294[rip]
	mov	rsi, -1
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L5559
	mov	rax, QWORD PTR 8[r15]
	lea	rbx, G_DATAEXPRS$[rip]
	add	rax, 1
.L4390:
	mov	QWORD PTR 8[r15], rax
	mov	rdi, r15
	call	EXPRESSION
	mov	rdx, QWORD PTR G_DATAEXPRCAP$[rip]
	mov	rbp, rax
	mov	rax, QWORD PTR G_DATAEXPRCNT$[rip]
	cmp	rax, rdx
	jl	.L4393
	test	rdx, rdx
	je	.L5103
	add	rdx, rdx
	lea	rax, -1[rdx]
.L4392:
	sub	rsp, 8
	.cfi_def_cfa_offset 360
	mov	QWORD PTR G_DATAEXPRCAP$[rip], rdx
	xor	r9d, r9d
	xor	ecx, ecx
	push	rax
	.cfi_def_cfa_offset 368
	mov	r8d, 1
	mov	edx, -1
	mov	rdi, rbx
	mov	esi, 8
	xor	eax, eax
	call	fb_ArrayRedimPresvEx@PLT
	mov	rax, QWORD PTR G_DATAEXPRCNT$[rip]
	pop	r9
	.cfi_def_cfa_offset 360
	pop	r10
	.cfi_def_cfa_offset 352
.L4391:
.L4393:
	mov	rdx, QWORD PTR [rbx]
	mov	QWORD PTR [rdx+rax*8], rbp
	mov	rdx, QWORD PTR 8[r15]
	add	rax, 1
	mov	rsi, QWORD PTR [r15]
	mov	QWORD PTR G_DATAEXPRCNT$[rip], rax
	xor	eax, eax
	test	rdx, rdx
	cmovns	rax, rdx
	mov	rcx, QWORD PTR [rsi]
	cmp	rax, rcx
	jge	.L4394
	mov	rcx, QWORD PTR 16[rsi]
	sal	rax, 5
	cmp	QWORD PTR 24[rcx+rax], 6
	je	.L4396
.L4395:
	mov	esi, 1
	mov	edi, 8
	call	calloc@PLT
	mov	QWORD PTR [rax], 56
	mov	rdi, QWORD PTR 16[rsp]
	mov	rbx, rax
	call	fb_StrDelete@PLT
	jmp	.L4243
.L5549:
	add	rdx, 1
	mov	eax, 0
	mov	QWORD PTR 8[r15], rdx
	cmovs	rdx, rax
	mov	rax, QWORD PTR [rcx]
	cmp	rdx, rax
	jge	.L4307
	mov	rax, QWORD PTR 16[rcx]
	sal	rdx, 5
	add	rax, rdx
.L4308:
	cmp	QWORD PTR 24[rax], 5
	je	.L4324
	mov	QWORD PTR 48[rsp], r13
	lea	r14, 192[rsp]
.L4310:
	pxor	xmm0, xmm0
	xor	r8d, r8d
	mov	ecx, 6
	mov	rdi, r14
	mov	QWORD PTR 16[r14], 0
	lea	rdx, .LC307[rip]
	mov	rsi, -1
	movaps	XMMWORD PTR [r14], xmm0
	call	fb_StrAssign@PLT
	mov	rsi, r14
	mov	rdi, r15
	call	MATCHWORD
	mov	rdi, r14
	mov	ebx, eax
	call	fb_StrDelete@PLT
	test	bl, bl
	pxor	xmm0, xmm0
	je	.L5560
	mov	ebx, 1
.L4311:
	mov	rax, QWORD PTR 8[r15]
	mov	rcx, QWORD PTR [r15]
	xor	edx, edx
	test	rax, rax
	cmovs	rax, rdx
	mov	rdx, QWORD PTR [rcx]
	cmp	rax, rdx
	jge	.L4312
	sal	rax, 5
	add	rax, QWORD PTR 16[rcx]
	mov	rdi, rax
.L4313:
	cmp	QWORD PTR 24[rdi], 0
	jne	.L4314
	call	fb_TRIM@PLT
	lea	rbp, 256[rsp]
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdx, rax
	mov	rsi, -1
	mov	rdi, rbp
	call	fb_StrInit@PLT
	add	QWORD PTR 8[r15], 1
	pxor	xmm0, xmm0
	xor	r8d, r8d
	lea	r12, 224[rsp]
	mov	ecx, 3
	lea	rdx, .LC274[rip]
	mov	rsi, -1
	mov	rdi, r12
	movaps	XMMWORD PTR 224[rsp], xmm0
	mov	QWORD PTR 240[rsp], 0
	call	fb_StrAssign@PLT
	mov	rdi, r15
	mov	rsi, r12
	call	MATCHWORD
	mov	rdi, r12
	mov	r13d, eax
	call	fb_StrDelete@PLT
	test	r13b, r13b
	je	.L4315
	add	QWORD PTR 8[r15], 1
.L4315:
	mov	r13, QWORD PTR 40[rsp]
	mov	rdx, QWORD PTR G_PROCS$[rip]
	add	rdx, r13
	mov	rax, QWORD PTR 568[rdx]
	cmp	rax, 15
	jg	.L4319
	sal	rax, 5
	xor	r8d, r8d
	mov	rcx, -1
	mov	rsi, -1
	mov	r12, rax
	lea	rdi, 56[rdx+rax]
	mov	rdx, rbp
	call	fb_StrAssign@PLT
	lea	rax, 0[r13+r12]
	add	rax, QWORD PTR G_PROCS$[rip]
	mov	BYTE PTR 80[rax], bl
	add	r13, QWORD PTR G_PROCS$[rip]
	add	QWORD PTR 568[r13], 1
.L4318:
.L4319:
	mov	rdx, QWORD PTR 8[r15]
	mov	rsi, QWORD PTR [r15]
	xor	eax, eax
	test	rdx, rdx
	mov	rcx, QWORD PTR [rsi]
	mov	rsi, QWORD PTR 16[rsi]
	cmovns	rax, rdx
	cmp	rax, rcx
	jge	.L4320
	sal	rax, 5
	cmp	QWORD PTR 24[rsi+rax], 6
	je	.L4322
.L4321:
	mov	rdi, rbp
	mov	r13, QWORD PTR 48[rsp]
	call	fb_StrDelete@PLT
.L4309:
.L4323:
.L4324:
	mov	esi, 5
	mov	rdi, r15
	call	CONSUME
	jmp	.L4325
.L5556:
	mov	r12, QWORD PTR 8[r15]
	jmp	.L4384
.L5550:
	lea	rbx, 96[rsp]
	pxor	xmm0, xmm0
	xor	r8d, r8d
	mov	ecx, 3
	lea	rdx, .LC274[rip]
	mov	rsi, -1
	mov	rdi, rbx
	movaps	XMMWORD PTR 96[rsp], xmm0
	mov	QWORD PTR 112[rsp], 0
	call	fb_StrAssign@PLT
	mov	rdi, r15
	mov	rsi, rbx
	call	MATCHWORD
	mov	rdi, rbx
	mov	r12d, eax
	call	fb_StrDelete@PLT
	test	r12b, r12b
	je	.L4327
	add	QWORD PTR 8[r15], 1
	jmp	.L4327
.L5555:
	call	fb_TRIM@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rsi, -1
	mov	rdx, rax
	mov	rax, QWORD PTR 776[rbx]
	lea	rax, [rax+rax*2]
	lea	rdi, 8[rbx+rax*8]
	call	fb_StrAssign@PLT
	add	QWORD PTR 776[rbx], 1
	mov	r12, QWORD PTR 8[r15]
	jmp	.L4382
.L4312:
	mov	rax, QWORD PTR 16[rcx]
	sal	rdx, 5
	lea	rdi, -32[rax+rdx]
	jmp	.L4313
.L4320:
	sal	rcx, 5
	cmp	QWORD PTR -8[rsi+rcx], 6
	jne	.L4321
.L4322:
	add	rdx, 1
	mov	rdi, rbp
	mov	QWORD PTR 8[r15], rdx
	call	fb_StrDelete@PLT
	jmp	.L4310
.L4394:
	mov	rax, QWORD PTR 16[rsi]
	sal	rcx, 5
	cmp	QWORD PTR -8[rax+rcx], 6
	jne	.L4395
.L4396:
	lea	rax, 1[rdx]
	jmp	.L4390
.L4307:
	mov	rdx, QWORD PTR 16[rcx]
	sal	rax, 5
	lea	rax, -32[rdx+rax]
	jmp	.L4308
.L5560:
	lea	r12, 256[rsp]
	xor	r8d, r8d
	mov	ecx, 6
	mov	rsi, -1
	lea	rdx, .LC306[rip]
	mov	rdi, r12
	movaps	XMMWORD PTR 256[rsp], xmm0
	mov	QWORD PTR 272[rsp], 0
	call	fb_StrAssign@PLT
	mov	rdi, r15
	mov	rsi, r12
	call	MATCHWORD
	mov	rdi, r12
	call	fb_StrDelete@PLT
	jmp	.L4311
.L5103:
	mov	eax, 63
	mov	edx, 64
	jmp	.L4392
.L5559:
	mov	rdi, QWORD PTR 16[rsp]
	mov	ecx, 5
	lea	rdx, .LC295[rip]
	mov	rsi, -1
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L5561
	mov	rax, QWORD PTR 8[r15]
	mov	esi, 1
	mov	edi, 1296
	lea	r12, 192[rsp]
	lea	r13, 1[rax]
	mov	QWORD PTR 8[r15], r13
	call	calloc@PLT
	mov	QWORD PTR [rax], 54
	mov	rbx, rax
	mov	QWORD PTR 1288[rax], 0
.L4399:
	mov	rdx, QWORD PTR [r15]
	xor	eax, eax
	test	r13, r13
	cmovs	r13, rax
	mov	rax, QWORD PTR [rdx]
	mov	rdi, QWORD PTR 16[rdx]
	cmp	r13, rax
	jge	.L4400
	sal	r13, 5
	add	rdi, r13
.L4401:
	cmp	QWORD PTR 24[rdi], 0
	jne	.L4402
	call	fb_TRIM@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, r12
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	rdx, QWORD PTR 8[r15]
	mov	rsi, QWORD PTR [r15]
	xor	ecx, ecx
	lea	rax, 1[rdx]
	test	rax, rax
	mov	QWORD PTR 8[r15], rax
	cmovs	rax, rcx
	mov	rcx, QWORD PTR [rsi]
	cmp	rax, rcx
	jge	.L4403
	sal	rax, 5
	add	rax, QWORD PTR 16[rsi]
	mov	rdi, rax
.L5488:
	mov	rax, QWORD PTR 24[rdi]
	xor	ebp, ebp
	xor	r13d, r13d
	cmp	rax, 4
	je	.L5562
.L4413:
	cmp	rax, 3
	je	.L5563
.L4418:
.L4419:
	mov	rax, QWORD PTR 1288[rbx]
	cmp	rax, 31
	jg	.L4421
	lea	rax, [rax+rax*2]
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdx, r12
	lea	rdi, 8[rbx+rax*8]
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	rax, QWORD PTR 1288[rbx]
	mov	QWORD PTR 776[rbx+rax*8], r13
	mov	rax, QWORD PTR 1288[rbx]
	mov	QWORD PTR 1032[rbx+rax*8], rbp
	add	QWORD PTR 1288[rbx], 1
.L4420:
.L4421:
	mov	rdx, QWORD PTR 8[r15]
	mov	rsi, QWORD PTR [r15]
	xor	eax, eax
	test	rdx, rdx
	mov	rcx, QWORD PTR [rsi]
	mov	rsi, QWORD PTR 16[rsi]
	cmovns	rax, rdx
	cmp	rax, rcx
	jge	.L4422
	sal	rax, 5
	cmp	QWORD PTR 24[rsi+rax], 6
	je	.L4424
.L5504:
	mov	rdi, r12
	call	fb_StrDelete@PLT
	jmp	.L5506
.L4403:
	mov	rax, QWORD PTR 16[rsi]
	sal	rcx, 5
	lea	rdi, -32[rax+rcx]
	jmp	.L5488
.L4400:
	sal	rax, 5
	lea	rdi, -32[rdi+rax]
	jmp	.L4401
.L4379:
	mov	esi, 34
	lea	rdi, .LC337[rip]
.L5483:
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
.L5486:
	mov	rdi, rbx
	call	FREESTMT_
.L5518:
	mov	rdi, QWORD PTR 16[rsp]
	call	fb_StrDelete@PLT
	jmp	.L5049
.L4422:
	sal	rcx, 5
	cmp	QWORD PTR -8[rsi+rcx], 6
	jne	.L5504
.L4424:
	add	rdx, 1
	mov	rdi, r12
	mov	QWORD PTR 8[r15], rdx
	call	fb_StrDelete@PLT
	mov	r13, QWORD PTR 8[r15]
	jmp	.L4399
.L5561:
	mov	rdi, QWORD PTR 16[rsp]
	mov	ecx, 8
	lea	rdx, .LC296[rip]
	mov	rsi, -1
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L5564
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC237[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L5565
.L4429:
.L4430:
	mov	rbp, QWORD PTR 16[rsp]
	lea	r13, .LC93[rip]
	or	rsi, -1
	mov	ecx, 6
	mov	rdx, r13
	lea	r12, .LC238[rip]
	mov	rdi, rbp
	call	fb_StrCompare@PLT
	mov	rdx, r12
	or	rsi, -1
	mov	rdi, rbp
	mov	ecx, 5
	mov	ebx, eax
	call	fb_StrCompare@PLT
	cmp	ebx, 1
	mov	edx, eax
	sbb	eax, eax
	cmp	edx, 1
	sbb	edx, edx
	or	eax, edx
	je	.L5566
	mov	rdi, QWORD PTR 16[rsp]
	mov	rdx, r12
	or	rsi, -1
	mov	ecx, 5
	call	fb_StrCompare@PLT
	test	eax, eax
	mov	r12d, eax
	sete	r14b
	add	QWORD PTR 8[r15], 1
	test	eax, eax
	jne	.L4476
	lea	rbx, 256[rsp]
	xor	eax, eax
	mov	rdx, r13
	xor	r8d, r8d
	mov	ecx, 6
	mov	rdi, rbx
	or	rsi, -1
	rep stosd
	mov	ecx, 6
	mov	rdi, rbx
	call	fb_StrAssign@PLT
	mov	rsi, rbx
	mov	rdi, r15
	call	MATCHWORD
	mov	rdi, rbx
	mov	r13d, eax
	call	fb_StrDelete@PLT
	mov	esi, 25
	lea	rdi, .LC344[rip]
	test	r13b, r13b
	je	.L5514
.L4474:
.L4476:
	mov	esi, 1
	mov	edi, 824
	call	calloc@PLT
	mov	rdx, QWORD PTR 8[r15]
	xor	ecx, ecx
	mov	QWORD PTR [rax], 1
	mov	rbx, rax
	mov	BYTE PTR 808[rax], r14b
	test	rdx, rdx
	mov	BYTE PTR 809[rax], 1
	mov	rax, QWORD PTR [r15]
	cmovns	rcx, rdx
	mov	rsi, QWORD PTR [rax]
	cmp	rcx, rsi
	jge	.L4477
	mov	rdi, QWORD PTR 16[rax]
	mov	rsi, rcx
	sal	rsi, 5
	cmp	QWORD PTR 24[rdi+rsi], 17
	je	.L4479
.L4478:
	mov	rsi, rcx
	mov	rdi, QWORD PTR 16[rax]
	xor	ecx, ecx
	sal	rsi, 5
	test	rdx, rdx
	cmovns	rcx, rdx
	cmp	QWORD PTR 24[rdi+rsi], 7
	je	.L4482
.L5097:
	mov	rdx, QWORD PTR 16[rax]
	sal	rcx, 5
	add	rdx, rcx
.L4485:
	cmp	QWORD PTR 24[rdx], 2
	je	.L5567
.L4486:
	test	r12d, r12d
	je	.L4492
.L4500:
	mov	rcx, QWORD PTR 8[r15]
	xor	edx, edx
	mov	rsi, QWORD PTR [rax]
	mov	rdi, QWORD PTR 16[rax]
	test	rcx, rcx
	cmovns	rdx, rcx
	cmp	rdx, rsi
	jl	.L4493
	sal	rsi, 5
	lea	rdi, -32[rdi+rsi]
.L4494:
	cmp	QWORD PTR 24[rdi], 0
	jne	.L4495
	cmp	QWORD PTR 800[rbx], 31
	jle	.L5568
.L4496:
	lea	rdx, 1[rcx]
	xor	esi, esi
	test	rdx, rdx
	mov	QWORD PTR 8[r15], rdx
	cmovs	rdx, rsi
	mov	rsi, QWORD PTR [rax]
	cmp	rsi, rdx
	jg	.L4497
	mov	rdx, QWORD PTR 16[rax]
	sal	rsi, 5
	cmp	QWORD PTR -8[rdx+rsi], 6
	jne	.L5506
.L4499:
	add	rcx, 2
	mov	QWORD PTR 8[r15], rcx
	jmp	.L4500
.L5562:
	add	rdx, 2
	mov	rdi, r15
	mov	QWORD PTR 8[r15], rdx
	call	EXPRESSION
	mov	rdx, QWORD PTR 8[r15]
	mov	rsi, QWORD PTR [r15]
	mov	r13, rax
	xor	eax, eax
	test	rdx, rdx
	mov	rcx, QWORD PTR [rsi]
	cmovns	rax, rdx
	cmp	rax, rcx
	jge	.L5569
	sal	rax, 5
	add	rax, QWORD PTR 16[rsi]
.L4410:
	xor	ebp, ebp
	cmp	QWORD PTR 24[rax], 6
	jne	.L4411
	add	rdx, 1
	mov	rdi, r15
	mov	QWORD PTR 8[r15], rdx
	call	EXPRESSION
	mov	rbp, rax
.L4411:
	mov	esi, 5
	mov	rdi, r15
	call	CONSUME
	mov	rax, QWORD PTR 8[r15]
	mov	rcx, QWORD PTR [r15]
	xor	edx, edx
	test	rax, rax
	cmovs	rax, rdx
	mov	rdx, QWORD PTR [rcx]
	cmp	rax, rdx
	jge	.L4412
	sal	rax, 5
	add	rax, QWORD PTR 16[rcx]
	mov	rdi, rax
	mov	rax, QWORD PTR 24[rax]
	jmp	.L4413
.L4493:
	sal	rdx, 5
	add	rdi, rdx
	jmp	.L4494
.L5569:
	mov	rax, QWORD PTR 16[rsi]
	sal	rcx, 5
	lea	rax, -32[rax+rcx]
	jmp	.L4410
.L5564:
	mov	rax, QWORD PTR 8[r15]
	mov	esi, 1
	mov	edi, 32
	lea	r12, 1[rax]
	mov	QWORD PTR 8[r15], r12
	call	calloc@PLT
	mov	rdx, QWORD PTR [r15]
	mov	QWORD PTR [rax], 55
	mov	rbx, rax
	xor	eax, eax
	test	r12, r12
	cmovs	r12, rax
	mov	rax, QWORD PTR [rdx]
	cmp	r12, rax
	jge	.L4427
	mov	rdi, QWORD PTR 16[rdx]
	sal	r12, 5
	add	rdi, r12
.L4428:
	mov	rax, QWORD PTR 24[rdi]
	cmp	rax, 1
	sbb	edx, edx
	sub	rax, 1
	sete	al
	movzx	eax, al
	neg	eax
	or	edx, eax
	je	.L5506
	call	fb_TRIM@PLT
	xor	esi, esi
	mov	rdi, rax
	call	fb_StrLcase2@PLT
.L5511:
	mov	rdx, rax
	lea	rdi, 8[rbx]
.L5525:
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	call	fb_StrAssign@PLT
.L5521:
	add	QWORD PTR 8[r15], 1
	jmp	.L5506
.L4314:
	mov	esi, 27
	lea	rdi, .LC334[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	rbx, QWORD PTR 24[rsp]
	xor	edi, edi
	mov	edx, 1
	mov	rsi, rbx
	call	fb_PrintString@PLT
	mov	rdi, QWORD PTR 32[rsp]
	jmp	.L5515
.L5563:
	lea	r14, .LC40[rip]
	or	rsi, -1
	mov	ecx, 2
	mov	rdx, r14
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L4419
	mov	rax, QWORD PTR 8[r15]
	mov	rcx, QWORD PTR [r15]
	mov	edx, 0
	add	rax, 1
	mov	QWORD PTR 8[r15], rax
	cmovs	rax, rdx
	mov	rdx, QWORD PTR [rcx]
	cmp	rax, rdx
	jge	.L4415
	sal	rax, 5
	add	rax, QWORD PTR 16[rcx]
	mov	rdi, rax
.L4416:
	cmp	QWORD PTR 24[rdi], 0
	jne	.L4417
	call	fb_TRIM@PLT
	xor	r10d, r10d
	mov	ecx, 6
	mov	rsi, r14
	lea	r9, 224[rsp]
	mov	rdx, rax
	mov	eax, r10d
	or	r8, -1
	mov	rdi, r9
	rep stosd
	mov	rcx, rdx
	mov	rdi, r9
	mov	edx, 2
	call	fb_StrConcat@PLT
	lea	r9, 256[rsp]
	mov	ecx, 6
	mov	rsi, r12
	mov	rdx, rax
	mov	rdi, r9
	xor	eax, eax
	or	r8, -1
	rep stosd
	mov	rcx, rdx
	mov	rdi, r9
	or	rdx, -1
	call	fb_StrConcat@PLT
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdx, rax
	mov	rdi, r12
	call	fb_StrAssign@PLT
	add	QWORD PTR 8[r15], 1
	jmp	.L4419
.L4497:
	mov	rsi, QWORD PTR 16[rax]
	sal	rdx, 5
	cmp	QWORD PTR 24[rsi+rdx], 6
	jne	.L5506
	jmp	.L4499
.L5568:
	call	fb_TRIM@PLT
	or	rcx, -1
	xor	r8d, r8d
	or	rsi, -1
	mov	rdx, rax
	imul	rax, QWORD PTR 800[rbx], 24
	lea	rdi, 32[rbx+rax]
	call	fb_StrAssign@PLT
	add	QWORD PTR 800[rbx], 1
	mov	rcx, QWORD PTR 8[r15]
	mov	rax, QWORD PTR [r15]
	jmp	.L4496
.L4412:
	mov	rax, QWORD PTR 16[rcx]
	sal	rdx, 5
	lea	rdi, -32[rax+rdx]
	mov	rax, QWORD PTR 24[rdi]
	jmp	.L4413
.L5565:
	mov	r13, QWORD PTR 8[r15]
	mov	esi, 1
	mov	edi, 2088
	lea	r12, 1[r13]
	mov	QWORD PTR 8[r15], r12
	call	calloc@PLT
	mov	rdx, QWORD PTR [r15]
	mov	rbx, rax
	xor	eax, eax
	test	r12, r12
	cmovs	r12, rax
	mov	rax, QWORD PTR [rdx]
	cmp	r12, rax
	jge	.L4433
	mov	rax, QWORD PTR 16[rdx]
	sal	r12, 5
	add	rax, r12
.L4434:
	cmp	QWORD PTR 24[rax], 17
	jne	.L4436
	add	r13, 2
	mov	rdi, r15
	mov	QWORD PTR 8[r15], r13
	call	EXPRESSION
	mov	esi, 6
	mov	rdi, r15
	mov	QWORD PTR 2080[rbx], rax
	call	CONSUME
.L4435:
.L4436:
	xor	eax, eax
	mov	ecx, 6
	xor	r8d, r8d
	or	rsi, -1
	lea	r12, 224[rsp]
	lea	rdx, .LC340[rip]
	mov	rdi, r12
	rep stosd
	mov	ecx, 6
	mov	rdi, r12
	call	fb_StrAssign@PLT
	mov	rdi, r15
	mov	rsi, r12
	call	MATCHWORD
	mov	rdi, r12
	mov	r13d, eax
	call	fb_StrDelete@PLT
	test	r13b, r13b
	je	.L4471
	mov	rdi, r15
	call	EXPRESSION
	mov	esi, 7
	mov	rdi, r15
	mov	QWORD PTR 2072[rbx], rax
	call	CONSUME
.L4471:
	mov	rax, QWORD PTR 8[r15]
	mov	rcx, QWORD PTR [r15]
	xor	edx, edx
	test	rax, rax
	mov	r13, QWORD PTR 16[rcx]
	cmovs	rax, rdx
	mov	rdx, QWORD PTR [rcx]
	cmp	rax, rdx
	jge	.L4438
	sal	rax, 5
	add	r13, rax
.L4439:
	xor	esi, esi
	cmp	QWORD PTR 24[r13], 0
	je	.L5570
.L4440:
	mov	rdx, QWORD PTR 24[r13]
	xor	eax, eax
	cmp	rdx, 10
	sete	al
	xor	ecx, ecx
	neg	eax
	cmp	rdx, 8
	sete	cl
	neg	ecx
	or	eax, ecx
	cmp	rdx, 12
	sete	dl
	movzx	edx, dl
	neg	edx
	or	eax, edx
	cdqe
	or	rax, rsi
	jne	.L5506
	mov	rbp, QWORD PTR 2056[rbx]
	cmp	rbp, 63
	jg	.L5506
	mov	rdi, r13
	lea	r12, 256[rsp]
	call	fb_TRIM@PLT
	xor	esi, esi
	mov	rdi, rax
	call	fb_StrLcase2@PLT
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdx, rax
	mov	rdi, r12
	call	fb_StrInit@PLT
	cmp	QWORD PTR 24[r13], 0
	je	.L5571
.L4453:
	mov	rax, QWORD PTR 24[r13]
	sub	rax, 6
	cmp	rax, 1
	jbe	.L4460
	mov	rdi, r15
	sal	rbp, 5
	call	EXPRESSION
	mov	QWORD PTR 8[rbx+rbp], rax
	add	QWORD PTR 2056[rbx], 1
.L4448:
.L4460:
	mov	rax, QWORD PTR 8[r15]
	mov	rcx, QWORD PTR [r15]
	xor	edx, edx
	test	rax, rax
	mov	rsi, QWORD PTR [rcx]
	mov	rcx, QWORD PTR 16[rcx]
	cmovns	rdx, rax
	cmp	rdx, rsi
	jge	.L4461
	sal	rdx, 5
	add	rdx, rcx
.L4462:
	mov	rdx, QWORD PTR 24[rdx]
	cmp	rdx, 7
	je	.L4463
	cmp	rdx, 6
	je	.L5572
	mov	BYTE PTR 2064[rbx], 0
	mov	rdi, r12
	call	fb_StrDelete@PLT
	jmp	.L5506
.L5571:
	or	rsi, -1
	mov	ecx, 4
	lea	rdx, .LC341[rip]
	mov	rdi, r12
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L4443
	mov	rcx, QWORD PTR 8[r15]
	xor	edx, edx
	lea	rax, 1[rcx]
	test	rax, rax
	cmovs	rax, rdx
	mov	rdx, QWORD PTR [r15]
	mov	rsi, QWORD PTR [rdx]
	mov	rdx, QWORD PTR 16[rdx]
	cmp	rax, rsi
	jge	.L4444
	sal	rax, 5
	add	rax, rdx
.L4445:
	cmp	QWORD PTR 24[rax], 4
	je	.L4446
.L4443:
	cmp	QWORD PTR 24[r13], 0
	jne	.L4453
	or	rsi, -1
	mov	ecx, 4
	lea	rdx, .LC342[rip]
	mov	rdi, r12
	call	fb_StrCompare@PLT
	lea	rdx, .LC343[rip]
	or	rsi, -1
	mov	rdi, r12
	mov	ecx, 6
	mov	r14d, eax
	call	fb_StrCompare@PLT
	cmp	r14d, 1
	mov	edx, eax
	sbb	eax, eax
	cmp	edx, 1
	sbb	edx, edx
	or	eax, edx
	je	.L4449
	mov	rcx, QWORD PTR 8[r15]
	xor	edx, edx
	lea	rax, 1[rcx]
	test	rax, rax
	cmovs	rax, rdx
	mov	rdx, QWORD PTR [r15]
	mov	rsi, QWORD PTR [rdx]
	mov	rdx, QWORD PTR 16[rdx]
	cmp	rax, rsi
	jge	.L4450
	sal	rax, 5
	add	rax, rdx
.L4451:
	cmp	QWORD PTR 24[rax], 4
	je	.L4452
.L4449:
	cmp	QWORD PTR 24[r13], 0
	jne	.L4453
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC277[rip]
	mov	rdi, r12
	call	fb_StrCompare@PLT
	lea	rdx, .LC278[rip]
	or	rsi, -1
	mov	rdi, r12
	mov	ecx, 7
	mov	r14d, eax
	call	fb_StrCompare@PLT
	cmp	r14d, 1
	mov	edx, eax
	sbb	eax, eax
	cmp	edx, 1
	sbb	edx, edx
	or	eax, edx
	je	.L4453
	mov	rcx, QWORD PTR 8[r15]
	xor	edx, edx
	lea	rax, 1[rcx]
	test	rax, rax
	cmovs	rax, rdx
	mov	rdx, QWORD PTR [r15]
	mov	rsi, QWORD PTR [rdx]
	mov	rdx, QWORD PTR 16[rdx]
	cmp	rax, rsi
	jge	.L4455
	sal	rax, 5
	add	rax, rdx
.L4456:
	cmp	QWORD PTR 24[rax], 4
	jne	.L4453
	add	rcx, 2
	sal	rbp, 5
	mov	rdi, r15
	mov	QWORD PTR 8[r15], rcx
	mov	BYTE PTR 26[rbx+rbp], 1
	call	EXPRESSION
	mov	rdx, QWORD PTR 8[r15]
	mov	rsi, QWORD PTR [r15]
	mov	QWORD PTR 8[rbx+rbp], rax
	xor	eax, eax
	test	rdx, rdx
	mov	rcx, QWORD PTR [rsi]
	cmovns	rax, rdx
	cmp	rax, rcx
	jge	.L4457
	sal	rax, 5
	add	rax, QWORD PTR 16[rsi]
.L4458:
	cmp	QWORD PTR 24[rax], 6
	jne	.L5490
	add	rdx, 1
	mov	rdi, r15
	mov	QWORD PTR 8[r15], rdx
	call	EXPRESSION
	mov	QWORD PTR 16[rbx+rbp], rax
.L4459:
.L5490:
	mov	esi, 5
	mov	rdi, r15
	call	CONSUME
	add	QWORD PTR 2056[rbx], 1
	jmp	.L4460
.L4463:
	add	rax, 1
	mov	QWORD PTR 8[r15], rax
	mov	rax, QWORD PTR 2056[rbx]
	test	rax, rax
	jle	.L4470
	sal	rax, 5
	mov	QWORD PTR [rbx+rax], 1
.L4466:
.L4468:
.L4470:
	mov	BYTE PTR 2064[rbx], 1
	mov	rdi, r12
	call	fb_StrDelete@PLT
	jmp	.L4471
.L4461:
	sal	rsi, 5
	lea	rdx, -32[rcx+rsi]
	jmp	.L4462
.L5570:
	mov	rdi, r13
	call	fb_TRIM@PLT
	xor	esi, esi
	mov	rdi, rax
	call	fb_StrLcase2@PLT
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC222[rip]
	mov	rdi, rax
	call	fb_StrCompare@PLT
	cmp	eax, 1
	sbb	rsi, rsi
	jmp	.L4440
.L4438:
	sal	rdx, 5
	lea	r13, -32[r13+rdx]
	jmp	.L4439
.L4433:
	mov	rdx, QWORD PTR 16[rdx]
	sal	rax, 5
	lea	rax, -32[rdx+rax]
	jmp	.L4434
.L4427:
	mov	rdx, QWORD PTR 16[rdx]
	sal	rax, 5
	lea	rdi, -32[rdx+rax]
	jmp	.L4428
.L4415:
	mov	rax, QWORD PTR 16[rcx]
	sal	rdx, 5
	lea	rdi, -32[rax+rdx]
	jmp	.L4416
.L4402:
	mov	esi, 25
	lea	rdi, .LC338[rip]
	jmp	.L5483
.L4417:
	mov	esi, 37
	lea	rdi, .LC339[rip]
.L5491:
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	rdi, rbx
	call	FREESTMT_
	mov	rdi, r12
	call	fb_StrDelete@PLT
	mov	rdi, QWORD PTR 16[rsp]
	call	fb_StrDelete@PLT
	jmp	.L5049
.L4495:
	cmp	QWORD PTR 816[rbx], 0
	je	.L5573
.L5100:
	mov	esi, 28
	lea	rdi, .LC346[rip]
	jmp	.L5483
.L4492:
	mov	rcx, QWORD PTR 8[r15]
	xor	edx, edx
	mov	rsi, QWORD PTR [rax]
	mov	rdi, QWORD PTR 16[rax]
	test	rcx, rcx
	cmovns	rdx, rcx
	cmp	rdx, rsi
	jge	.L4501
	sal	rdx, 5
	add	rdi, rdx
.L4502:
	cmp	QWORD PTR 24[rdi], 0
	jne	.L4503
	cmp	QWORD PTR 800[rbx], 31
	jle	.L5574
.L4504:
.L4508:
	lea	rdx, 1[rcx]
	xor	esi, esi
	test	rdx, rdx
	mov	QWORD PTR 8[r15], rdx
	cmovs	rdx, rsi
	mov	rsi, QWORD PTR [rax]
	cmp	rdx, rsi
	jge	.L4509
	sal	rdx, 5
	add	rdx, QWORD PTR 16[rax]
	mov	rax, rdx
.L4510:
	cmp	QWORD PTR 24[rax], 6
	jne	.L5506
	lea	rax, 2[rcx]
	mov	QWORD PTR 8[r15], rax
	jmp	.L5506
.L5573:
	lea	r12, 256[rsp]
	xor	r8d, r8d
	mov	ecx, 27
	or	rsi, -1
	lea	rdx, .LC347[rip]
	mov	rdi, r12
	call	fb_StrInit@PLT
.L4507:
.L4506:
	xor	edi, edi
	mov	edx, 1
	mov	rsi, r12
	call	fb_PrintString@PLT
	mov	rdi, r12
	call	fb_StrDelete@PLT
	jmp	.L5486
.L4509:
	mov	rax, QWORD PTR 16[rax]
	sal	rsi, 5
	lea	rax, -32[rax+rsi]
	jmp	.L4510
.L5574:
	call	fb_TRIM@PLT
	or	rcx, -1
	xor	r8d, r8d
	or	rsi, -1
	mov	rdx, rax
	imul	rax, QWORD PTR 800[rbx], 24
	lea	rdi, 32[rbx+rax]
	call	fb_StrAssign@PLT
	add	QWORD PTR 800[rbx], 1
	mov	rcx, QWORD PTR 8[r15]
	mov	rax, QWORD PTR [r15]
	jmp	.L4508
.L4503:
	cmp	QWORD PTR 816[rbx], 0
	jne	.L5100
	lea	r12, 256[rsp]
	xor	r8d, r8d
	mov	ecx, 39
	or	rsi, -1
	lea	rdx, .LC348[rip]
	mov	rdi, r12
	call	fb_StrInit@PLT
	jmp	.L4507
.L4501:
	sal	rsi, 5
	lea	rdi, -32[rdi+rsi]
	jmp	.L4502
.L5567:
	or	rcx, -1
	or	rsi, -1
	lea	rdi, 8[rbx]
	xor	r8d, r8d
	call	fb_StrAssign@PLT
	mov	rcx, QWORD PTR 8[r15]
	xor	edx, edx
	lea	rax, 1[rcx]
	test	rax, rax
	mov	QWORD PTR 8[r15], rax
	cmovns	rdx, rax
	mov	rax, QWORD PTR [r15]
	mov	rsi, QWORD PTR [rax]
	cmp	rdx, rsi
	jge	.L4487
	sal	rdx, 5
	add	rdx, QWORD PTR 16[rax]
.L4488:
	mov	rdx, QWORD PTR 24[rdx]
	cmp	rdx, 6
	je	.L4489
	mov	esi, 34
	lea	rdi, .LC345[rip]
	cmp	rdx, 7
	jne	.L5483
	add	rcx, 2
	mov	BYTE PTR 809[rbx], 1
	mov	QWORD PTR 8[r15], rcx
	jmp	.L4486
.L4482:
	lea	rcx, 1[rdx]
	xor	edx, edx
	mov	BYTE PTR 810[rbx], 1
	test	rcx, rcx
	mov	QWORD PTR 8[r15], rcx
	cmovs	rcx, rdx
	mov	rdx, QWORD PTR [rax]
	cmp	rcx, rdx
	jl	.L5097
.L4484:
	mov	rcx, QWORD PTR 16[rax]
	sal	rdx, 5
	lea	rdx, -32[rcx+rdx]
	jmp	.L4485
.L4489:
	add	rcx, 2
	mov	BYTE PTR 809[rbx], 0
	mov	QWORD PTR 8[r15], rcx
	jmp	.L4486
.L4487:
	mov	rdx, QWORD PTR 16[rax]
	sal	rsi, 5
	lea	rdx, -32[rdx+rsi]
	jmp	.L4488
.L4477:
	mov	rdi, QWORD PTR 16[rax]
	mov	rcx, rsi
	sal	rcx, 5
	cmp	QWORD PTR -8[rdi+rcx], 17
	jne	.L4480
.L4479:
	add	rdx, 1
	mov	rdi, r15
	mov	QWORD PTR 8[r15], rdx
	call	EXPRESSION
	mov	esi, 6
	mov	rdi, r15
	mov	QWORD PTR 816[rbx], rax
	call	CONSUME
	mov	rdx, QWORD PTR 8[r15]
	mov	rax, QWORD PTR [r15]
	xor	ecx, ecx
	mov	BYTE PTR 809[rbx], 0
	test	rdx, rdx
	mov	rsi, QWORD PTR [rax]
	cmovns	rcx, rdx
	cmp	rcx, rsi
	jl	.L4478
.L4480:
	mov	rcx, QWORD PTR 16[rax]
	sal	rsi, 5
	cmp	QWORD PTR -8[rcx+rsi], 7
	je	.L4482
	mov	rdx, QWORD PTR [rax]
	jmp	.L4484
.L4455:
	sal	rsi, 5
	lea	rax, -32[rdx+rsi]
	jmp	.L4456
.L5572:
	add	rax, 1
	mov	QWORD PTR 8[r15], rax
	mov	rax, QWORD PTR 2056[rbx]
	test	rax, rax
	jle	.L4470
	sal	rax, 5
	mov	QWORD PTR [rbx+rax], 2
	jmp	.L4470
.L4457:
	mov	rax, QWORD PTR 16[rsi]
	sal	rcx, 5
	lea	rax, -32[rax+rcx]
	jmp	.L4458
.L5566:
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC269[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L5575
	add	QWORD PTR 8[r15], 1
	mov	esi, 1
	mov	edi, 48
	lea	r12, 192[rsp]
	call	calloc@PLT
	mov	rdi, r15
	mov	QWORD PTR [rax], 50
	mov	rbx, rax
	call	EXPRESSION
	mov	ecx, 6
	mov	rdi, r12
	xor	r8d, r8d
	mov	QWORD PTR 8[rbx], rax
	xor	eax, eax
	or	rsi, -1
	lea	rdx, .LC227[rip]
	rep stosd
	mov	ecx, 4
	mov	rdi, r12
	call	fb_StrAssign@PLT
	mov	rdi, r15
	mov	rsi, r12
	call	MATCHWORD
	mov	rdi, r12
	mov	r14d, eax
	call	fb_StrDelete@PLT
	test	r14b, r14b
	je	.L4514
	mov	rax, QWORD PTR 8[r15]
	mov	rcx, QWORD PTR [r15]
	xor	edx, edx
	test	rax, rax
	mov	rdi, QWORD PTR 16[rcx]
	cmovs	rax, rdx
	mov	rdx, QWORD PTR [rcx]
	cmp	rax, rdx
	jge	.L4515
	sal	rax, 5
	add	rdi, rax
.L4516:
	call	fb_TRIM@PLT
	xor	esi, esi
	lea	r12, 256[rsp]
	mov	rdi, rax
	call	fb_StrLcase2@PLT
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdx, rax
	mov	rdi, r12
	call	fb_StrInit@PLT
	mov	rdx, r13
	mov	ecx, 6
	mov	rdi, r12
	or	rsi, -1
	call	fb_StrCompare@PLT
	mov	ecx, 7
	or	rsi, -1
	mov	rdi, r12
	lea	rdx, .LC94[rip]
	mov	ebp, eax
	call	fb_StrCompare@PLT
	mov	ecx, 7
	or	rsi, -1
	mov	rdi, r12
	lea	rdx, .LC97[rip]
	mov	r14d, eax
	call	fb_StrCompare@PLT
	mov	ecx, 7
	or	rsi, -1
	mov	rdi, r12
	lea	rdx, .LC99[rip]
	mov	DWORD PTR 8[rsp], eax
	call	fb_StrCompare@PLT
	lea	rdx, .LC102[rip]
	mov	ecx, 7
	mov	rdi, r12
	or	rsi, -1
	mov	r13d, eax
	call	fb_StrCompare@PLT
	mov	r8d, DWORD PTR 8[rsp]
	mov	edx, eax
	xor	eax, eax
	test	r8d, r8d
	je	.L4519
	xor	eax, eax
	test	ebp, ebp
	setne	al
.L4519:
	xor	ecx, ecx
	test	r14d, r14d
	cmove	eax, ecx
	test	edx, edx
	setne	cl
	xor	edx, edx
	test	r13d, r13d
	setne	dl
	and	edx, ecx
	and	eax, edx
	neg	eax
	mov	r13d, eax
	jne	.L5576
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdx, r12
	lea	r14, 224[rsp]
	lea	rdi, 16[rbx]
	call	fb_StrAssign@PLT
	mov	eax, r13d
	mov	ecx, 6
	mov	rdi, r14
	rep stosd
	add	QWORD PTR 8[r15], 1
	xor	r8d, r8d
	or	rsi, -1
	mov	ecx, 3
	lea	rdx, .LC274[rip]
	mov	rdi, r14
	call	fb_StrAssign@PLT
	mov	rdi, r15
	mov	rsi, r14
	call	MATCHWORD
	mov	rdi, r14
	mov	r13d, eax
	call	fb_StrDelete@PLT
	test	r13b, r13b
	je	.L5577
	mov	rdx, QWORD PTR 8[r15]
	mov	rcx, QWORD PTR [r15]
	xor	eax, eax
	test	rdx, rdx
	mov	rsi, QWORD PTR [rcx]
	mov	rcx, QWORD PTR 16[rcx]
	cmovns	rax, rdx
	cmp	rax, rsi
	jge	.L4525
	sal	rax, 5
	add	rax, rcx
.L4526:
	cmp	QWORD PTR 24[rax], 17
	jne	.L4527
	add	rdx, 1
	mov	QWORD PTR 8[r15], rdx
.L4527:
	mov	rdi, r15
	call	EXPRESSION
	mov	rdi, r12
	mov	QWORD PTR 40[rbx], rax
	call	fb_StrDelete@PLT
	mov	rdi, QWORD PTR 16[rsp]
	call	fb_StrDelete@PLT
	jmp	.L4243
.L4525:
	sal	rsi, 5
	lea	rax, -32[rcx+rsi]
	jmp	.L4526
.L5577:
	mov	esi, 29
	lea	rdi, .LC351[rip]
	jmp	.L5491
.L5576:
	mov	esi, 42
	lea	rdi, .LC350[rip]
	jmp	.L5491
.L4515:
	sal	rdx, 5
	lea	rdi, -32[rdi+rdx]
	jmp	.L4516
.L4514:
	mov	esi, 30
	lea	rdi, .LC349[rip]
.L5517:
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	rdi, rbx
	call	FREESTMT_
	mov	rdi, QWORD PTR 16[rsp]
	call	fb_StrDelete@PLT
	jmp	.L5049
.L5575:
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC270[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L5578
	mov	rbx, QWORD PTR 16[rsp]
	lea	r13, .LC271[rip]
	or	rsi, -1
	mov	ecx, 5
	mov	rdx, r13
	lea	r12, .LC272[rip]
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	or	rsi, -1
	mov	rdi, rbx
	mov	rdx, r12
	mov	ecx, 5
	mov	QWORD PTR 16[rsp], rbx
	mov	ebp, eax
	call	fb_StrCompare@PLT
	mov	rdi, QWORD PTR 16[rsp]
	mov	ecx, 5
	lea	rdx, .LC273[rip]
	or	rsi, -1
	mov	ebx, eax
	call	fb_StrCompare@PLT
	cmp	ebp, 1
	mov	edx, eax
	sbb	eax, eax
	cmp	ebx, 1
	sbb	ecx, ecx
	or	eax, ecx
	cmp	edx, 1
	sbb	edx, edx
	or	eax, edx
	je	.L5579
	add	QWORD PTR 8[r15], 1
	mov	esi, 1
	mov	edi, 32
	call	calloc@PLT
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	rdx, r13
	mov	QWORD PTR [rax], 52
	mov	ecx, 5
	mov	rbx, rax
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L5580
	mov	rdx, QWORD PTR 8[r15]
	mov	rsi, QWORD PTR [r15]
	xor	r8d, r8d
	xor	eax, eax
	mov	QWORD PTR 8[rbx], r8
	test	rdx, rdx
	mov	rcx, QWORD PTR [rsi]
	cmovns	rax, rdx
	cmp	rax, rcx
	jge	.L4546
	sal	rax, 5
	add	rax, QWORD PTR 16[rsi]
.L4547:
	cmp	QWORD PTR 24[rax], 17
	jne	.L4548
	add	rdx, 1
	mov	QWORD PTR 8[r15], rdx
.L4548:
	mov	rdi, r15
	call	EXPRESSION
	mov	esi, 6
	mov	rdi, r15
	mov	QWORD PTR 16[rbx], rax
	call	CONSUME
	mov	rdi, r15
	call	EXPRESSION
	mov	QWORD PTR 24[rbx], rax
	jmp	.L5506
.L4546:
	mov	rax, QWORD PTR 16[rsi]
	sal	rcx, 5
	lea	rax, -32[rax+rcx]
	jmp	.L4547
.L5580:
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 5
	mov	rdx, r12
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L4700
	mov	QWORD PTR 8[rbx], 2
	mov	rdi, r15
	lea	r12, 256[rsp]
	call	EXPRESSION
	mov	ecx, 6
	mov	rdi, r12
	xor	r8d, r8d
	mov	QWORD PTR 16[rbx], rax
	xor	eax, eax
	or	rsi, -1
	lea	rdx, .LC274[rip]
	rep stosd
	mov	ecx, 3
	mov	rdi, r12
	call	fb_StrAssign@PLT
	mov	rdi, r15
	mov	rsi, r12
	call	MATCHWORD
	mov	rdi, r12
	mov	r13d, eax
	call	fb_StrDelete@PLT
	test	r13b, r13b
	je	.L5581
	mov	rdi, r15
	call	EXPRESSION
	mov	QWORD PTR 24[rbx], rax
	jmp	.L5506
.L5579:
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC234[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L5582
	mov	rax, QWORD PTR 8[r15]
	mov	rcx, QWORD PTR [r15]
	mov	edx, 0
	add	rax, 1
	mov	QWORD PTR 8[r15], rax
	cmovs	rax, rdx
	mov	rdx, QWORD PTR [rcx]
	cmp	rax, rdx
	jge	.L4554
	sal	rax, 5
	add	rax, QWORD PTR 16[rcx]
	mov	r12, rax
.L4555:
	cmp	QWORD PTR 24[r12], 1
	ja	.L4556
	mov	esi, 1
	mov	edi, 32
	call	calloc@PLT
	mov	QWORD PTR [rax], 3
	mov	rbx, rax
.L5497:
	mov	rdi, r12
	call	fb_TRIM@PLT
	jmp	.L5511
.L5578:
	mov	rax, QWORD PTR 8[r15]
	mov	esi, 1
	mov	edi, 144
	lea	r12, 1[rax]
	mov	QWORD PTR 8[r15], r12
	call	calloc@PLT
	mov	QWORD PTR [rax], 51
	mov	rbx, rax
	xor	eax, eax
	test	r12, r12
	cmovs	r12, rax
	mov	rax, QWORD PTR [r15]
	mov	rdx, QWORD PTR [rax]
	cmp	r12, rdx
	jge	.L4530
	mov	rdx, QWORD PTR 16[rax]
	sal	r12, 5
	add	rdx, r12
.L4531:
	mov	rdx, QWORD PTR 24[rdx]
	mov	rcx, rdx
	and	rcx, -3
	cmp	rcx, 8
	je	.L5506
	cmp	rdx, 12
	je	.L5506
.L4533:
	mov	rcx, QWORD PTR 8[r15]
	xor	edx, edx
	mov	rdi, QWORD PTR [rax]
	mov	rsi, QWORD PTR 16[rax]
	test	rcx, rcx
	cmovns	rdx, rcx
	cmp	rdx, rdi
	jge	.L4534
	sal	rdx, 5
	add	rdx, rsi
.L4535:
	cmp	QWORD PTR 24[rdx], 17
	jne	.L4536
	add	rcx, 1
	mov	QWORD PTR 8[r15], rcx
.L4536:
	cmp	QWORD PTR 136[rbx], 15
	jg	.L4538
	mov	rdi, r15
	call	EXPRESSION
	mov	rdx, QWORD PTR 136[rbx]
	mov	QWORD PTR 8[rbx+rdx*8], rax
	mov	rax, QWORD PTR [r15]
	add	QWORD PTR 136[rbx], 1
.L4537:
.L4538:
	mov	rcx, QWORD PTR 8[r15]
	xor	edx, edx
	mov	rdi, QWORD PTR [rax]
	mov	rsi, QWORD PTR 16[rax]
	test	rcx, rcx
	cmovns	rdx, rcx
	cmp	rdx, rdi
	jge	.L4539
	sal	rdx, 5
	add	rdx, rsi
.L4540:
	cmp	QWORD PTR 24[rdx], 6
	jne	.L5506
	add	rcx, 1
	mov	QWORD PTR 8[r15], rcx
	jmp	.L4533
.L4534:
	sal	rdi, 5
	lea	rdx, -32[rsi+rdi]
	jmp	.L4535
.L4539:
	sal	rdi, 5
	lea	rdx, -32[rsi+rdi]
	jmp	.L4540
.L4530:
	mov	rcx, QWORD PTR 16[rax]
	sal	rdx, 5
	lea	rdx, -32[rcx+rdx]
	jmp	.L4531
.L4556:
	mov	esi, 40
	lea	rdi, .LC353[rip]
	jmp	.L5514
.L4554:
	mov	rax, QWORD PTR 16[rcx]
	sal	rdx, 5
	lea	r12, -32[rax+rdx]
	jmp	.L4555
.L4549:
.L5582:
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC235[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L5583
	mov	rax, QWORD PTR 8[r15]
	mov	rcx, QWORD PTR [r15]
	mov	edx, 0
	add	rax, 1
	mov	QWORD PTR 8[r15], rax
	cmovs	rax, rdx
	mov	rdx, QWORD PTR [rcx]
	cmp	rax, rdx
	jge	.L4559
	sal	rax, 5
	add	rax, QWORD PTR 16[rcx]
	mov	r12, rax
.L4560:
	cmp	QWORD PTR 24[r12], 1
	ja	.L4561
	mov	esi, 1
	mov	edi, 32
	call	calloc@PLT
	mov	QWORD PTR [rax], 6
	mov	rbx, rax
	jmp	.L5497
.L5581:
	mov	esi, 29
	lea	rdi, .LC352[rip]
	jmp	.L5483
.L4700:
	mov	QWORD PTR 8[rbx], 1
	mov	rdi, r15
	call	EXPRESSION
	mov	QWORD PTR 16[rbx], rax
	jmp	.L5506
.L4561:
	mov	esi, 41
	lea	rdi, .LC354[rip]
	jmp	.L5514
.L4559:
	mov	rax, QWORD PTR 16[rcx]
	sal	rdx, 5
	lea	r12, -32[rax+rdx]
	jmp	.L4560
.L5583:
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 7
	lea	rdx, .LC236[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L5584
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC299[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L5585
	mov	rax, QWORD PTR 8[r15]
	mov	rcx, QWORD PTR [r15]
	mov	edx, 0
	add	rax, 1
	mov	rdi, QWORD PTR 16[rcx]
	cmovs	rax, rdx
	mov	rdx, QWORD PTR [rcx]
	cmp	rax, rdx
	jge	.L4570
	sal	rax, 5
	add	rdi, rax
.L4571:
	call	fb_TRIM@PLT
	xor	esi, esi
	lea	r12, 256[rsp]
	mov	rdi, rax
	call	fb_StrLcase2@PLT
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdx, rax
	mov	rdi, r12
	call	fb_StrInit@PLT
	or	rsi, -1
	mov	ecx, 4
	mov	rdi, r12
	lea	rdx, .LC300[rip]
	call	fb_StrCompare@PLT
	lea	rdx, .LC302[rip]
	or	rsi, -1
	mov	rdi, r12
	mov	ecx, 9
	mov	ebx, eax
	call	fb_StrCompare@PLT
	cmp	ebx, 1
	mov	edx, eax
	sbb	eax, eax
	cmp	edx, 1
	sbb	edx, edx
	or	eax, edx
	jne	.L4572
	or	rsi, -1
	mov	ecx, 4
	lea	rdx, .LC227[rip]
	mov	rdi, r12
	call	fb_StrCompare@PLT
	or	rsi, -1
	mov	ecx, 6
	mov	rdi, r12
	lea	rdx, .LC229[rip]
	mov	r13d, eax
	call	fb_StrCompare@PLT
	mov	ecx, 3
	or	rsi, -1
	mov	rdi, r12
	lea	rdx, .LC231[rip]
	mov	ebx, eax
	call	fb_StrCompare@PLT
	cmp	r13d, 1
	mov	edx, eax
	sbb	eax, eax
	cmp	ebx, 1
	sbb	ecx, ecx
	or	eax, ecx
	cmp	edx, 1
	sbb	edx, edx
	or	eax, edx
	je	.L5586
	add	QWORD PTR 8[r15], 2
	mov	esi, 1
	mov	edi, 16
	call	calloc@PLT
	mov	rdi, r12
	mov	QWORD PTR [rax], 24
	mov	rbx, rax
	call	fb_StrDelete@PLT
	mov	rdi, QWORD PTR 16[rsp]
	call	fb_StrDelete@PLT
	jmp	.L4243
.L4446:
	add	rcx, 2
	sal	rbp, 5
	mov	QWORD PTR 8[r15], rcx
	mov	BYTE PTR 24[rbx+rbp], 1
.L5489:
	mov	rdi, r15
	call	EXPRESSION
	mov	QWORD PTR 8[rbx+rbp], rax
	jmp	.L5490
.L4452:
	add	rcx, 2
	sal	rbp, 5
	mov	QWORD PTR 8[r15], rcx
	mov	BYTE PTR 25[rbx+rbp], 1
	jmp	.L5489
.L4450:
	sal	rsi, 5
	lea	rax, -32[rdx+rsi]
	jmp	.L4451
.L4444:
	sal	rsi, 5
	lea	rax, -32[rdx+rsi]
	jmp	.L4445
.L5586:
	mov	rdi, r12
	call	fb_StrDelete@PLT
	jmp	.L5518
.L4572:
	add	QWORD PTR 8[r15], 2
	mov	esi, 1
	mov	edi, 24
	call	calloc@PLT
	or	rsi, -1
	mov	ecx, 9
	mov	rdi, r12
	mov	QWORD PTR [rax], 60
	lea	rdx, .LC302[rip]
	mov	rbx, rax
	call	fb_StrCompare@PLT
	mov	rdi, r12
	test	eax, eax
	sete	BYTE PTR 8[rbx]
	call	fb_StrDelete@PLT
	mov	rdi, QWORD PTR 16[rsp]
	call	fb_StrDelete@PLT
	jmp	.L4243
.L4570:
	sal	rdx, 5
	lea	rdi, -32[rdi+rdx]
	jmp	.L4571
.L4565:
.L4566:
.L4567:
.L5585:
	mov	rdi, QWORD PTR 16[rsp]
	lea	rbx, .LC226[rip]
	mov	ecx, 3
	or	rsi, -1
	mov	rdx, rbx
	call	fb_StrCompare@PLT
	mov	r13d, eax
	test	eax, eax
	jne	.L5587
	add	QWORD PTR 8[r15], 1
	mov	esi, 1
	mov	edi, 72
	lea	r12, 224[rsp]
	call	calloc@PLT
	pcmpeqd	xmm0, xmm0
	mov	rdi, r15
	mov	QWORD PTR [rax], 4
	mov	rbx, rax
	movups	XMMWORD PTR 56[rax], xmm0
	call	EXPRESSION
	mov	ecx, 6
	mov	rdi, r12
	xor	r8d, r8d
	mov	QWORD PTR 8[rbx], rax
	mov	eax, r13d
	or	rsi, -1
	lea	rdx, .LC221[rip]
	rep stosd
	mov	ecx, 5
	mov	rdi, r12
	call	fb_StrAssign@PLT
	mov	rdi, r15
	mov	rsi, r12
	call	MATCHWORD
	mov	rdi, r12
	mov	r13d, eax
	call	fb_StrDelete@PLT
	test	r13b, r13b
	je	.L4579
	mov	rax, QWORD PTR 8[r15]
	mov	rcx, QWORD PTR [r15]
	xor	edx, edx
	test	rax, rax
	mov	r12, QWORD PTR 16[rcx]
	cmovs	rax, rdx
	mov	rdx, QWORD PTR [rcx]
	cmp	rax, rdx
	jge	.L4580
	sal	rax, 5
	add	r12, rax
.L4581:
	mov	rax, QWORD PTR 24[r12]
	xor	edx, edx
	cmp	rax, 10
	sete	dl
	xor	ecx, ecx
	neg	edx
	cmp	rax, 12
	sete	cl
	neg	ecx
	or	edx, ecx
	jne	.L5506
	cmp	rax, 1
	je	.L5588
	test	rax, rax
	je	.L4588
	lea	r13, .LC222[rip]
.L4591:
	mov	esi, 1
	mov	edi, 272
	call	calloc@PLT
	mov	QWORD PTR [rax], 25
	mov	r12, rax
.L4589:
	mov	rdi, r15
	call	PARSESINGLESTMT
	test	rax, rax
	je	.L4596
	mov	rdx, QWORD PTR 264[r12]
	cmp	rdx, 31
	jg	.L4596
	mov	QWORD PTR 8[r12+rdx*8], rax
	add	QWORD PTR 264[r12], 1
.L4595:
.L4596:
	mov	rdx, QWORD PTR 8[r15]
	mov	rcx, QWORD PTR [r15]
	xor	eax, eax
	test	rdx, rdx
	mov	rsi, QWORD PTR [rcx]
	mov	rcx, QWORD PTR 16[rcx]
	cmovns	rax, rdx
	cmp	rax, rsi
	jge	.L4597
	sal	rax, 5
	add	rax, rcx
.L4598:
	cmp	QWORD PTR 24[rax], 8
	je	.L4599
	mov	QWORD PTR 40[rbx], r12
.L4590:
	lea	r12, 256[rsp]
	xor	eax, eax
	xor	r8d, r8d
	mov	rdx, r13
	mov	ecx, 6
	mov	rdi, r12
	or	rsi, -1
	rep stosd
	mov	ecx, 5
	mov	rdi, r12
	call	fb_StrAssign@PLT
	mov	rdi, r15
	mov	rsi, r12
	call	MATCHWORD
	mov	rdi, r12
	mov	r13d, eax
	call	fb_StrDelete@PLT
	test	r13b, r13b
	je	.L5506
	mov	rax, QWORD PTR 8[r15]
	mov	rcx, QWORD PTR [r15]
	xor	edx, edx
	test	rax, rax
	mov	r12, QWORD PTR 16[rcx]
	cmovs	rax, rdx
	mov	rdx, QWORD PTR [rcx]
	cmp	rax, rdx
	jge	.L4601
	sal	rax, 5
	add	r12, rax
.L4602:
	mov	rax, QWORD PTR 24[r12]
	cmp	rax, 1
	je	.L4609
	test	rax, rax
	je	.L4604
.L4606:
	mov	esi, 1
	mov	edi, 272
	call	calloc@PLT
	mov	QWORD PTR [rax], 25
	mov	r12, rax
.L4605:
	mov	rdi, r15
	call	PARSESINGLESTMT
	test	rax, rax
	je	.L4611
	mov	rdx, QWORD PTR 264[r12]
	cmp	rdx, 31
	jg	.L4611
	mov	QWORD PTR 8[r12+rdx*8], rax
	add	QWORD PTR 264[r12], 1
.L4610:
.L4611:
	mov	rdx, QWORD PTR 8[r15]
	mov	rcx, QWORD PTR [r15]
	xor	eax, eax
	test	rdx, rdx
	mov	rsi, QWORD PTR [rcx]
	mov	rcx, QWORD PTR 16[rcx]
	cmovns	rax, rdx
	cmp	rax, rsi
	jge	.L4612
	sal	rax, 5
	add	rax, rcx
.L4613:
	cmp	QWORD PTR 24[rax], 8
	je	.L4614
	mov	QWORD PTR 48[rbx], r12
	jmp	.L5506
.L4604:
	mov	rdi, r12
	call	ISRESERVEDWORD
	test	al, al
	jne	.L4606
	mov	rdi, r12
	call	PROCFIND_
	sar	rax, 63
	test	eax, eax
	je	.L4606
	mov	rax, QWORD PTR 8[r15]
	mov	edx, 0
	add	rax, 1
	cmovs	rax, rdx
	mov	rdx, QWORD PTR [r15]
	mov	rcx, QWORD PTR [rdx]
	mov	rdx, QWORD PTR 16[rdx]
	cmp	rax, rcx
	jge	.L4607
	sal	rax, 5
	add	rax, rdx
.L4608:
	mov	rax, QWORD PTR 24[rax]
	mov	rdx, rax
	and	rdx, -3
	cmp	rdx, 8
	je	.L4609
	cmp	rax, 12
	jne	.L4606
.L4609:
	mov	esi, 1
	mov	edi, 32
	call	calloc@PLT
	mov	rdi, r12
	mov	QWORD PTR [rax], 3
	mov	r13, rax
	call	fb_TRIM@PLT
	lea	rdi, 8[r13]
	xor	r8d, r8d
	or	rcx, -1
	mov	rdx, rax
	or	rsi, -1
	call	fb_StrAssign@PLT
	add	QWORD PTR 8[r15], 1
	mov	QWORD PTR 48[rbx], r13
	jmp	.L5506
.L4607:
	sal	rcx, 5
	lea	rax, -32[rdx+rcx]
	jmp	.L4608
.L4601:
	sal	rdx, 5
	lea	r12, -32[r12+rdx]
	jmp	.L4602
.L4614:
	add	rdx, 1
	mov	QWORD PTR 8[r15], rdx
	jmp	.L4605
.L4612:
	sal	rsi, 5
	lea	rax, -32[rcx+rsi]
	jmp	.L4613
.L4599:
	add	rdx, 1
	mov	QWORD PTR 8[r15], rdx
	jmp	.L4589
.L4597:
	sal	rsi, 5
	lea	rax, -32[rcx+rsi]
	jmp	.L4598
.L4588:
	mov	rdi, r12
	lea	r13, .LC222[rip]
	call	ISRESERVEDWORD
	test	al, al
	jne	.L4591
	mov	rdi, r12
	call	PROCFIND_
	sar	rax, 63
	test	eax, eax
	je	.L4591
	mov	rax, QWORD PTR 8[r15]
	mov	rcx, QWORD PTR [r15]
	mov	edx, 0
	add	rax, 1
	mov	rdi, QWORD PTR 16[rcx]
	cmovs	rax, rdx
	mov	rdx, QWORD PTR [rcx]
	cmp	rax, rdx
	jge	.L4592
	sal	rax, 5
	add	rdi, rax
.L4593:
	mov	rax, QWORD PTR 24[rdi]
	lea	r13, .LC222[rip]
	mov	rdx, rax
	and	rdx, -3
	cmp	rdx, 8
	je	.L4594
	cmp	rax, 12
	je	.L4594
	test	rax, rax
	jne	.L4591
	call	fb_TRIM@PLT
	xor	esi, esi
	mov	rdi, rax
	call	fb_StrLcase2@PLT
	or	rsi, -1
	mov	ecx, 5
	mov	rdx, r13
	mov	rdi, rax
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L4591
.L4594:
	mov	rdi, r12
	call	fb_TRIM@PLT
	lea	rdi, 16[rbx]
	xor	r8d, r8d
	or	rcx, -1
	mov	rdx, rax
	or	rsi, -1
	call	fb_StrAssign@PLT
	add	QWORD PTR 8[r15], 1
	jmp	.L4590
.L4592:
	sal	rdx, 5
	lea	rdi, -32[rdi+rdx]
	jmp	.L4593
.L5588:
	mov	rdi, r12
	lea	r13, .LC222[rip]
	call	fb_TRIM@PLT
	lea	rdi, 16[rbx]
	xor	r8d, r8d
	or	rcx, -1
	mov	rdx, rax
	or	rsi, -1
	call	fb_StrAssign@PLT
	add	QWORD PTR 8[r15], 1
	jmp	.L4590
.L4580:
	sal	rdx, 5
	lea	r12, -32[r12+rdx]
	jmp	.L4581
.L4579:
	mov	esi, 22
	lea	rdi, .LC355[rip]
.L5505:
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	rdi, rbx
	xor	ebx, ebx
	call	FREESTMT_
	mov	rdi, QWORD PTR 16[rsp]
	call	fb_StrDelete@PLT
	jmp	.L4243
.L5587:
	mov	rdi, QWORD PTR 16[rsp]
	mov	ecx, 7
	lea	rdx, .LC223[rip]
	or	rsi, -1
	call	fb_StrCompare@PLT
	mov	r13d, eax
	test	eax, eax
	jne	.L5589
	add	QWORD PTR 8[r15], 1
	mov	esi, 1
	mov	edi, 32
	lea	r12, 256[rsp]
	call	calloc@PLT
	pcmpeqd	xmm0, xmm0
	mov	rdi, r15
	mov	QWORD PTR [rax], 12
	mov	rbx, rax
	movups	XMMWORD PTR 16[rax], xmm0
	call	EXPRESSION
	mov	ecx, 6
	mov	rdi, r12
	xor	r8d, r8d
	mov	QWORD PTR 8[rbx], rax
	mov	eax, r13d
	or	rsi, -1
	lea	rdx, .LC221[rip]
	rep stosd
	mov	ecx, 5
	mov	rdi, r12
	call	fb_StrAssign@PLT
	mov	rdi, r15
	mov	rsi, r12
	call	MATCHWORD
	mov	rdi, r12
	mov	r13d, eax
	call	fb_StrDelete@PLT
	test	r13b, r13b
	jne	.L5506
	mov	esi, 26
	lea	rdi, .LC356[rip]
	jmp	.L5505
.L5584:
	mov	rax, QWORD PTR 8[r15]
	mov	esi, 1
	mov	edi, 16
	lea	r12, 1[rax]
	mov	QWORD PTR 8[r15], r12
	call	calloc@PLT
	mov	QWORD PTR [rax], 7
	mov	rbx, rax
.L5536:
	mov	rdx, QWORD PTR [r15]
	xor	eax, eax
	test	r12, r12
	cmovs	r12, rax
	mov	rax, QWORD PTR [rdx]
	cmp	r12, rax
	jge	.L4706
	mov	rax, QWORD PTR 16[rdx]
	sal	r12, 5
	add	rax, r12
.L4967:
	mov	rax, QWORD PTR 24[rax]
	mov	rdx, rax
	and	rdx, -3
	cmp	rdx, 8
	je	.L5506
	cmp	rax, 12
	je	.L5506
.L5501:
	mov	rdi, r15
	call	EXPRESSION
	mov	QWORD PTR 8[rbx], rax
	jmp	.L5506
.L4600:
.L4615:
.L4616:
.L5589:
	lea	r13, .LC222[rip]
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 5
	mov	rdx, r13
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L5590
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC224[rip]
	lea	r12, .LC225[rip]
	call	fb_StrCompare@PLT
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	rdx, r12
	mov	ecx, 4
	mov	ebp, eax
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L4621
	mov	rax, QWORD PTR 8[r15]
	mov	rcx, QWORD PTR [r15]
	mov	edx, 0
	add	rax, 1
	mov	rdi, QWORD PTR 16[rcx]
	cmovs	rax, rdx
	mov	rdx, QWORD PTR [rcx]
	cmp	rax, rdx
	jge	.L4623
	sal	rax, 5
	add	rdi, rax
.L4624:
	call	fb_TRIM@PLT
	xor	esi, esi
	mov	rdi, rax
	call	fb_StrLcase2@PLT
	or	rsi, -1
	mov	ecx, 3
	mov	rdx, rbx
	mov	rdi, rax
	call	fb_StrCompare@PLT
	cmp	eax, 1
	sbb	r14, r14
.L4621:
	cmp	ebp, 1
	sbb	rbx, rbx
	or	rbx, r14
	jne	.L4625
	lea	r14, .LC250[rip]
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 7
	mov	rdx, r14
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L4626
	lea	rbp, .LC251[rip]
.L4632:
	mov	rdi, QWORD PTR 16[rsp]
	mov	rdx, rbp
	mov	ecx, 5
	or	rsi, -1
	call	fb_StrCompare@PLT
	mov	ebp, eax
	test	eax, eax
	jne	.L5591
	add	QWORD PTR 8[r15], 1
	mov	esi, 1
	mov	edi, 808
	lea	r12, 192[rsp]
	call	calloc@PLT
	mov	ecx, 6
	mov	rdi, r12
	xor	r8d, r8d
	mov	QWORD PTR [rax], 45
	mov	rbx, rax
	mov	eax, ebp
	mov	rdx, r13
	rep stosd
	or	rsi, -1
	mov	ecx, 5
	mov	rdi, r12
	call	fb_StrAssign@PLT
	mov	rdi, r15
	mov	rsi, r12
	call	MATCHWORD
	mov	rdi, r12
	mov	r13d, eax
	call	fb_StrDelete@PLT
	test	r13b, r13b
	jne	.L5592
.L4635:
.L4637:
	mov	r12, QWORD PTR 776[rbx]
	cmp	r12, 15
	jg	.L5506
	xor	r13d, r13d
	mov	ecx, 6
	xor	r8d, r8d
	or	rsi, -1
	lea	rbp, 224[rsp]
	mov	eax, r13d
	lea	rdx, .LC252[rip]
	mov	rdi, rbp
	rep stosd
	mov	ecx, 3
	mov	rdi, rbp
	call	fb_StrAssign@PLT
	mov	rdi, r15
	mov	rsi, rbp
	call	MATCHWORD
	mov	rdi, rbp
	mov	r14d, eax
	call	fb_StrDelete@PLT
	test	r14b, r14b
	je	.L5593
	mov	rax, QWORD PTR 8[r15]
	mov	rcx, QWORD PTR [r15]
	xor	edx, edx
	test	rax, rax
	mov	rbp, QWORD PTR 16[rcx]
	cmovs	rax, rdx
	mov	rdx, QWORD PTR [rcx]
	cmp	rax, rdx
	jge	.L4642
	sal	rax, 5
	add	rbp, rax
.L4643:
	mov	ecx, 2
	lea	rdx, .LC55[rip]
	or	rsi, -1
	mov	rdi, rbp
	call	fb_StrCompare@PLT
	mov	ecx, 3
	or	rsi, -1
	mov	rdi, rbp
	lea	rdx, .LC72[rip]
	mov	DWORD PTR 32[rsp], eax
	call	fb_StrCompare@PLT
	mov	ecx, 2
	or	rsi, -1
	mov	rdi, rbp
	lea	rdx, .LC70[rip]
	mov	r14d, eax
	call	fb_StrCompare@PLT
	mov	ecx, 2
	or	rsi, -1
	mov	rdi, rbp
	lea	rdx, .LC71[rip]
	mov	DWORD PTR 24[rsp], eax
	call	fb_StrCompare@PLT
	mov	ecx, 3
	or	rsi, -1
	mov	rdi, rbp
	lea	rdx, .LC73[rip]
	mov	DWORD PTR 8[rsp], eax
	call	fb_StrCompare@PLT
	lea	rdx, .LC75[rip]
	mov	ecx, 3
	mov	rdi, rbp
	or	rsi, -1
	mov	r13d, eax
	call	fb_StrCompare@PLT
	mov	r10d, DWORD PTR 32[rsp]
	mov	edx, eax
	xor	eax, eax
	test	r10d, r10d
	je	.L4646
	mov	r9d, DWORD PTR 8[rsp]
	test	r9d, r9d
	je	.L4646
	mov	r8d, DWORD PTR 24[rsp]
	xor	eax, eax
	test	r8d, r8d
	setne	al
.L4646:
	xor	ecx, ecx
	test	r14d, r14d
	cmove	eax, ecx
	test	edx, edx
	setne	cl
	xor	edx, edx
	test	r13d, r13d
	setne	dl
	and	edx, ecx
	and	eax, edx
	xor	edx, edx
	neg	eax
	cmp	QWORD PTR 24[rbp], 3
	setne	dl
	neg	edx
	or	eax, edx
	jne	.L4644
	imul	r12, r12, 48
	xor	r8d, r8d
	or	rcx, -1
	mov	rdx, rbp
	or	rsi, -1
	mov	QWORD PTR 8[rbx+r12], 2
	lea	rdi, 16[rbx+r12]
	call	fb_StrAssign@PLT
	add	QWORD PTR 8[r15], 1
	mov	rdi, r15
	call	EXPRESSION
	mov	QWORD PTR 40[rbx+r12], rax
.L4651:
.L4649:
	mov	rdx, QWORD PTR 8[r15]
	mov	rsi, QWORD PTR [r15]
	xor	eax, eax
	add	QWORD PTR 776[rbx], 1
	test	rdx, rdx
	mov	rcx, QWORD PTR [rsi]
	cmovns	rax, rdx
	cmp	rax, rcx
	jge	.L4652
	sal	rax, 5
	add	rax, QWORD PTR 16[rsi]
.L4653:
	cmp	QWORD PTR 24[rax], 6
	jne	.L5506
	add	rdx, 1
	mov	QWORD PTR 8[r15], rdx
	jmp	.L4635
.L4642:
	sal	rdx, 5
	lea	rbp, -32[rbp+rdx]
	jmp	.L4643
.L4652:
	mov	rax, QWORD PTR 16[rsi]
	sal	rcx, 5
	lea	rax, -32[rax+rcx]
	jmp	.L4653
.L4644:
	mov	esi, 42
	lea	rdi, .LC358[rip]
	jmp	.L5505
.L5593:
	mov	rdi, r15
	imul	r12, r12, 48
	lea	rbp, 256[rsp]
	call	EXPRESSION
	mov	ecx, 6
	mov	rdi, rbp
	xor	r8d, r8d
	mov	r14, rax
	mov	eax, r13d
	lea	rdx, .LC219[rip]
	or	rsi, -1
	rep stosd
	mov	ecx, 3
	mov	rdi, rbp
	call	fb_StrAssign@PLT
	mov	rsi, rbp
	mov	rdi, r15
	call	MATCHWORD
	mov	rdi, rbp
	mov	r13d, eax
	call	fb_StrDelete@PLT
	lea	rdx, 8[rbx+r12]
	lea	rax, 40[rbx+r12]
	test	r13b, r13b
	jne	.L5594
	xor	edi, edi
	mov	QWORD PTR [rdx], rdi
	mov	QWORD PTR [rax], r14
	jmp	.L4649
.L5592:
	mov	BYTE PTR 784[rbx], 1
	mov	rdi, QWORD PTR 16[rsp]
	call	fb_StrDelete@PLT
	jmp	.L4243
.L5594:
	mov	QWORD PTR [rdx], 1
	mov	rdi, r15
	mov	QWORD PTR [rax], r14
	call	EXPRESSION
	mov	QWORD PTR 48[rbx+r12], rax
	jmp	.L4649
.L5591:
	mov	r13, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 10
	lea	rdx, .LC253[rip]
	mov	rdi, r13
	call	fb_StrCompare@PLT
	or	rsi, -1
	mov	rdi, r13
	mov	ecx, 7
	lea	rdx, .LC254[rip]
	mov	QWORD PTR 16[rsp], r13
	mov	ebp, eax
	call	fb_StrCompare@PLT
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	rdx, r12
	mov	ecx, 4
	mov	r13d, eax
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L5595
.L4633:
	cmp	ebp, 1
	mov	ecx, 4
	sbb	eax, eax
	cmp	r13d, 1
	sbb	edx, edx
	or	eax, edx
	cdqe
	or	rax, rbx
	mov	QWORD PTR 8[rsp], rax
	jne	.L4656
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	lea	rdx, .LC227[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L5596
	mov	rax, QWORD PTR 8[r15]
	mov	rcx, QWORD PTR [r15]
	mov	edx, 0
	add	rax, 1
	mov	QWORD PTR 8[r15], rax
	cmovs	rax, rdx
	mov	rdx, QWORD PTR [rcx]
	cmp	rax, rdx
	jge	.L4662
	sal	rax, 5
	add	rax, QWORD PTR 16[rcx]
	mov	rdi, rax
.L4663:
	cmp	QWORD PTR 24[rdi], 0
	jne	.L4664
	call	fb_TRIM@PLT
	xor	r14d, r14d
	xor	r8d, r8d
	or	rcx, -1
	lea	r12, 256[rsp]
	lea	rbx, 160[rsp]
	or	rsi, -1
	mov	rdx, rax
	mov	rdi, r12
	call	fb_StrInit@PLT
	mov	eax, r14d
	mov	ecx, 6
	mov	rdi, rbx
	rep stosd
	add	QWORD PTR 8[r15], 1
	xor	r8d, r8d
	or	rsi, -1
	mov	ecx, 3
	lea	rdx, .LC359[rip]
	mov	rdi, rbx
	call	fb_StrAssign@PLT
	mov	rdi, r15
	mov	rsi, rbx
	call	MATCHWORD
	mov	rdi, rbx
	mov	r13d, eax
	call	fb_StrDelete@PLT
	test	r13b, r13b
	je	.L5597
	mov	rax, QWORD PTR 8[r15]
	mov	rcx, QWORD PTR [r15]
	xor	edx, edx
	test	rax, rax
	mov	r13, QWORD PTR 16[rcx]
	cmovs	rax, rdx
	mov	rdx, QWORD PTR [rcx]
	cmp	rax, rdx
	jge	.L4670
	sal	rax, 5
	add	r13, rax
.L4671:
	cmp	QWORD PTR 24[r13], 0
	jne	.L4672
	mov	esi, 1
	mov	edi, 64
	call	calloc@PLT
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	QWORD PTR [rax], 23
	mov	rdx, r12
	lea	rdi, 8[rax]
	mov	rbx, rax
	call	fb_StrAssign@PLT
	mov	rdi, r13
	call	fb_TRIM@PLT
	or	rcx, -1
	or	rsi, -1
	xor	r8d, r8d
	mov	rdx, rax
	lea	rdi, 32[rbx]
	call	fb_StrAssign@PLT
	mov	rdx, QWORD PTR 8[r15]
	mov	rsi, QWORD PTR [r15]
	xor	ecx, ecx
	lea	rax, 1[rdx]
	test	rax, rax
	mov	QWORD PTR 8[r15], rax
	cmovs	rax, rcx
	mov	rcx, QWORD PTR [rsi]
	cmp	rax, rcx
	jge	.L4673
	sal	rax, 5
	add	rax, QWORD PTR 16[rsi]
.L4674:
	cmp	QWORD PTR 24[rax], 4
	jne	.L5504
	add	rdx, 2
	mov	esi, 5
	mov	rdi, r15
	mov	QWORD PTR 8[r15], rdx
	call	CONSUME
	jmp	.L5504
.L4626:
	mov	rax, QWORD PTR 8[r15]
	mov	rcx, QWORD PTR [r15]
	mov	edx, 0
	add	rax, 1
	mov	rdi, QWORD PTR 16[rcx]
	cmovs	rax, rdx
	mov	rdx, QWORD PTR [rcx]
	cmp	rax, rdx
	jge	.L4630
	sal	rax, 5
	add	rdi, rax
.L4631:
	call	fb_TRIM@PLT
	xor	esi, esi
	lea	rbp, .LC251[rip]
	mov	rdi, rax
	call	fb_StrLcase2@PLT
	or	rsi, -1
	mov	ecx, 5
	mov	rdx, rbp
	mov	rdi, rax
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L4632
	add	QWORD PTR 8[r15], 2
	mov	esi, 1
	mov	edi, 32
	call	calloc@PLT
	mov	rdi, r15
	mov	QWORD PTR [rax], 44
	mov	rbx, rax
	call	EXPRESSION
	mov	rdi, QWORD PTR 16[rsp]
	mov	QWORD PTR 8[rbx], rax
	call	fb_StrDelete@PLT
	jmp	.L4243
.L4673:
	mov	rax, QWORD PTR 16[rsi]
	sal	rcx, 5
	lea	rax, -32[rax+rcx]
	jmp	.L4674
.L4630:
	sal	rdx, 5
	lea	rdi, -32[rdi+rdx]
	jmp	.L4631
.L4672:
	mov	esi, 28
	lea	rdi, .LC361[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	rdi, r12
	call	fb_StrDelete@PLT
	mov	rdi, QWORD PTR 16[rsp]
	call	fb_StrDelete@PLT
	jmp	.L5049
.L4670:
	sal	rdx, 5
	lea	r13, -32[r13+rdx]
	jmp	.L4671
.L5597:
	mov	esi, 9
	mov	rdi, r15
	lea	r13, 192[rsp]
	call	CONSUME
	mov	esi, 1
	mov	edi, 64
	call	calloc@PLT
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	QWORD PTR [rax], 8
	mov	rdx, r12
	lea	rdi, 8[rax]
	mov	rbx, rax
	call	fb_StrAssign@PLT
	mov	rdi, r15
	call	EXPRESSION
	mov	ecx, 6
	mov	rdi, r13
	xor	r8d, r8d
	mov	QWORD PTR 32[rbx], rax
	mov	eax, r14d
	or	rsi, -1
	lea	rdx, .LC219[rip]
	rep stosd
	mov	ecx, 3
	mov	rdi, r13
	call	fb_StrAssign@PLT
	mov	rdi, r15
	mov	rsi, r13
	call	MATCHWORD
	mov	rdi, r13
	mov	ebp, eax
	call	fb_StrDelete@PLT
	test	bpl, bpl
	je	.L5598
.L4675:
	mov	rdi, r15
	lea	r13, 224[rsp]
	call	EXPRESSION
	mov	ecx, 6
	mov	rdi, r13
	xor	r8d, r8d
	mov	QWORD PTR 40[rbx], rax
	mov	eax, r14d
	or	rsi, -1
	lea	rdx, .LC220[rip]
	rep stosd
	mov	ecx, 5
	mov	rdi, r13
	call	fb_StrAssign@PLT
	mov	rdi, r15
	mov	rsi, r13
	call	MATCHWORD
	mov	rdi, r13
	mov	r14d, eax
	call	fb_StrDelete@PLT
	test	r14b, r14b
	jne	.L5599
	mov	esi, 1
	mov	edi, 16
	call	calloc@PLT
	mov	rsi, QWORD PTR .LC19[rip]
	mov	QWORD PTR 8[rax], rsi
.L4679:
	mov	QWORD PTR 48[rbx], rax
	jmp	.L5504
.L4664:
	mov	esi, 27
	lea	rdi, .LC360[rip]
	jmp	.L5514
.L5599:
	mov	rdi, r15
	call	EXPRESSION
	jmp	.L4679
.L5598:
	mov	esi, 11
	lea	rdi, .LC362[rip]
	jmp	.L5491
.L4662:
	mov	rax, QWORD PTR 16[rcx]
	sal	rdx, 5
	lea	rdi, -32[rax+rdx]
	jmp	.L4663
.L5596:
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC228[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L5600
	lea	r14, .LC229[rip]
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 6
	mov	rdx, r14
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L5601
.L4685:
.L4687:
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC230[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L5602
	mov	rdi, QWORD PTR 16[rsp]
	mov	ecx, 3
	lea	rdx, .LC231[rip]
	or	rsi, -1
	call	fb_StrCompare@PLT
	mov	r13d, eax
	test	eax, eax
	je	.L5603
	mov	rdi, QWORD PTR 16[rsp]
	mov	ecx, 5
	lea	rdx, .LC232[rip]
	or	rsi, -1
	call	fb_StrCompare@PLT
	mov	r13d, eax
	test	eax, eax
	je	.L5604
.L4695:
.L4697:
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC247[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L5605
	mov	r14, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 9
	lea	rdx, .LC248[rip]
	mov	rdi, r14
	call	fb_StrCompare@PLT
	lea	rdx, .LC249[rip]
	or	rsi, -1
	mov	rdi, r14
	mov	ecx, 6
	mov	ebx, eax
	call	fb_StrCompare@PLT
	cmp	ebx, 1
	mov	edx, eax
	sbb	eax, eax
	cmp	edx, 1
	sbb	edx, edx
	or	eax, edx
	jne	.L5606
.L4708:
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 4
	lea	rdx, .LC240[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L5607
	mov	rdx, QWORD PTR 8[r15]
	xor	ecx, ecx
	lea	rax, 1[rdx]
	test	rax, rax
	mov	QWORD PTR 8[r15], rax
	cmovs	rax, rcx
	mov	rcx, QWORD PTR [r15]
	mov	rsi, QWORD PTR [rcx]
	cmp	rax, rsi
	jge	.L4716
	mov	rcx, QWORD PTR 16[rcx]
	sal	rax, 5
	add	rax, rcx
.L4717:
	cmp	QWORD PTR 24[rax], 0
	je	.L4718
.L4722:
	mov	esi, 1
	mov	edi, 17424
	lea	r13, 192[rsp]
	mov	r14, r15
	call	calloc@PLT
	mov	r15, r13
	mov	QWORD PTR [rax], 20
	mov	rbx, rax
.L4719:
	mov	rax, QWORD PTR 8[r14]
	mov	rcx, QWORD PTR [r14]
	xor	edx, edx
	test	rax, rax
	mov	rdi, QWORD PTR 16[rcx]
	cmovs	rax, rdx
	mov	rdx, QWORD PTR [rcx]
	cmp	rax, rdx
	jge	.L4729
	sal	rax, 5
	add	rdi, rax
.L4730:
	cmp	QWORD PTR 24[rdi], 0
	jne	.L4731
	call	fb_TRIM@PLT
	or	rcx, -1
	xor	r8d, r8d
	or	rsi, -1
	mov	rdx, rax
	mov	rdi, r15
	call	fb_StrInit@PLT
	add	QWORD PTR 8[r14], 1
	mov	esi, 4
	mov	rdi, r14
	call	CONSUME
	mov	rdx, QWORD PTR 8[r14]
	mov	rsi, QWORD PTR [r14]
	xor	eax, eax
	test	rdx, rdx
	mov	rcx, QWORD PTR [rsi]
	cmovns	rax, rdx
	cmp	rax, rcx
	jge	.L4732
	sal	rax, 5
	add	rax, QWORD PTR 16[rsi]
.L4733:
	cmp	QWORD PTR 24[rax], 5
	je	.L4734
	mov	rdi, r14
	lea	rbp, 224[rsp]
	call	EXPRESSION
	mov	ecx, 6
	mov	rdi, rbp
	xor	r8d, r8d
	mov	QWORD PTR 8[rsp], rax
	xor	eax, eax
	lea	rdx, .LC219[rip]
	or	rsi, -1
	rep stosd
	mov	ecx, 3
	mov	rdi, rbp
	call	fb_StrAssign@PLT
	mov	rsi, rbp
	mov	rdi, r14
	call	MATCHWORD
	mov	rdi, rbp
	mov	r12d, eax
	call	fb_StrDelete@PLT
	xor	esi, esi
	mov	QWORD PTR 24[rsp], rsi
	test	r12b, r12b
	je	.L4735
	mov	rdi, r14
	call	EXPRESSION
	mov	rsi, QWORD PTR 8[rsp]
	mov	QWORD PTR 8[rsp], rax
	mov	QWORD PTR 24[rsp], rsi
.L4735:
	mov	rdx, QWORD PTR 8[r14]
	mov	rcx, QWORD PTR [r14]
	xor	eax, eax
	test	rdx, rdx
	mov	rsi, QWORD PTR [rcx]
	mov	rcx, QWORD PTR 16[rcx]
	cmovns	rax, rdx
	cmp	rax, rsi
	jge	.L4739
	sal	rax, 5
	add	rax, rcx
.L4740:
	cmp	QWORD PTR 24[rax], 6
	je	.L5608
	xor	r12d, r12d
	xor	r13d, r13d
.L4741:
.L4743:
	mov	esi, 5
	mov	rdi, r14
	call	CONSUME
.L4737:
.L4744:
	xor	eax, eax
	mov	ecx, 6
	mov	rdi, rbp
	xor	r8d, r8d
	rep stosd
	lea	rdx, .LC274[rip]
	or	rsi, -1
	mov	rdi, rbp
	mov	ecx, 3
	call	fb_StrAssign@PLT
	mov	rsi, rbp
	mov	rdi, r14
	call	MATCHWORD
	mov	rdi, rbp
	mov	BYTE PTR 32[rsp], al
	call	fb_StrDelete@PLT
	movzx	eax, BYTE PTR 32[rsp]
	test	al, al
	jne	.L4745
	or	rcx, -1
	or	rsi, -1
	xor	r8d, r8d
	mov	rdx, r15
	imul	rbp, QWORD PTR 17416[rbx], 1088
	lea	rdi, 8[rbx+rbp]
	call	fb_StrAssign@PLT
	mov	rax, QWORD PTR 24[rsp]
	mov	rdx, QWORD PTR [r14]
	xor	ecx, ecx
	mov	QWORD PTR 48[rbx+rbp], r13
	mov	QWORD PTR 32[rbx+rbp], rax
	mov	rax, QWORD PTR 8[rsp]
	mov	QWORD PTR 56[rbx+rbp], r12
	mov	QWORD PTR 40[rbx+rbp], rax
	mov	rax, QWORD PTR 8[r14]
	mov	rsi, QWORD PTR [rdx]
	test	rax, rax
	cmovns	rcx, rax
	cmp	rcx, rsi
	jge	.L4746
	sal	rcx, 5
	add	rcx, QWORD PTR 16[rdx]
.L4747:
	cmp	QWORD PTR 24[rcx], 9
	je	.L5609
.L4748:
.L4768:
.L4769:
.L4770:
	add	QWORD PTR 17416[rbx], 1
	xor	ecx, ecx
	test	rax, rax
	mov	rsi, QWORD PTR [rdx]
	cmovns	rcx, rax
	cmp	rcx, rsi
	jge	.L4771
	sal	rcx, 5
	add	rcx, QWORD PTR 16[rdx]
	mov	rdx, rcx
.L4772:
	cmp	QWORD PTR 24[rdx], 6
	je	.L4773
	mov	rdi, r15
	call	fb_StrDelete@PLT
	mov	rdi, QWORD PTR 16[rsp]
	call	fb_StrDelete@PLT
	jmp	.L4243
.L4734:
	xor	ecx, ecx
	add	rdx, 1
	xor	r12d, r12d
	xor	r13d, r13d
	mov	QWORD PTR 8[r14], rdx
	lea	rbp, 224[rsp]
	mov	QWORD PTR 8[rsp], rcx
	mov	QWORD PTR 24[rsp], rcx
	jmp	.L4744
.L4731:
	mov	esi, 29
	lea	rdi, .LC364[rip]
	jmp	.L5517
.L4729:
	sal	rdx, 5
	lea	rdi, -32[rdi+rdx]
	jmp	.L4730
.L4732:
	mov	rax, QWORD PTR 16[rsi]
	sal	rcx, 5
	lea	rax, -32[rax+rcx]
	jmp	.L4733
.L4773:
	add	rax, 1
	mov	rdi, r15
	mov	QWORD PTR 8[r14], rax
	call	fb_StrDelete@PLT
	jmp	.L4719
.L4771:
	mov	rdx, QWORD PTR 16[rdx]
	sal	rsi, 5
	lea	rdx, -32[rdx+rsi]
	jmp	.L4772
.L5609:
	lea	rcx, 1[rax]
	mov	QWORD PTR 8[r14], rcx
	test	r12, r12
	jne	.L5610
	xor	esi, esi
	test	rcx, rcx
	mov	rdi, QWORD PTR [rdx]
	cmovs	rcx, rsi
	mov	rsi, QWORD PTR 16[rdx]
	cmp	rcx, rdi
	jge	.L4756
	sal	rcx, 5
	add	rcx, rsi
.L4757:
	cmp	QWORD PTR 24[rcx], 13
	jne	.L5611
	lea	rcx, 2[rax]
	xor	esi, esi
	test	rcx, rcx
	mov	QWORD PTR 8[r14], rcx
	cmovs	rcx, rsi
	mov	rsi, QWORD PTR [rdx]
	cmp	rcx, rsi
	jge	.L4760
	sal	rcx, 5
	add	rcx, QWORD PTR 16[rdx]
.L4761:
	lea	r12, 1088[rbp]
	add	r12, rbx
	cmp	QWORD PTR 24[rcx], 14
	je	.L5612
.L4762:
	mov	r13, QWORD PTR [r12]
	cmp	r13, 255
	jg	.L4764
	mov	rdi, r14
	call	EXPRESSION
	mov	rdx, rax
	lea	rax, [rbx+rbp]
	mov	QWORD PTR 64[rax+r13*8], rdx
	mov	rdx, QWORD PTR [r14]
	add	QWORD PTR [r12], 1
.L4763:
.L4764:
	mov	rcx, QWORD PTR 8[r14]
	xor	eax, eax
	mov	rdi, QWORD PTR [rdx]
	mov	rsi, QWORD PTR 16[rdx]
	test	rcx, rcx
	cmovns	rax, rcx
	cmp	rax, rdi
	jge	.L4765
	sal	rax, 5
	add	rax, rsi
.L4766:
	cmp	QWORD PTR 24[rax], 6
	je	.L4767
	mov	esi, 14
	mov	rdi, r14
	call	CONSUME
	mov	rax, QWORD PTR 8[r14]
	mov	rdx, QWORD PTR [r14]
	jmp	.L4770
.L5612:
	add	rax, 3
	mov	QWORD PTR 8[r14], rax
	jmp	.L4770
.L4767:
	add	rcx, 1
	mov	QWORD PTR 8[r14], rcx
	jmp	.L4762
.L4765:
	sal	rdi, 5
	lea	rax, -32[rsi+rdi]
	jmp	.L4766
.L4760:
	mov	rcx, QWORD PTR 16[rdx]
	sal	rsi, 5
	lea	rcx, -32[rcx+rsi]
	jmp	.L4761
.L5611:
	mov	r13, r15
	mov	esi, 29
	lea	rdi, .LC367[rip]
.L5492:
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	rdi, rbx
	call	FREESTMT_
	mov	rdi, r13
	call	fb_StrDelete@PLT
	mov	rdi, QWORD PTR 16[rsp]
	call	fb_StrDelete@PLT
	jmp	.L5049
.L4756:
	sal	rdi, 5
	lea	rcx, -32[rsi+rdi]
	jmp	.L4757
.L5610:
	mov	r13, r15
	mov	esi, 51
	lea	rdi, .LC366[rip]
	jmp	.L5492
.L4746:
	mov	rcx, QWORD PTR 16[rdx]
	sal	rsi, 5
	lea	rcx, -32[rcx+rsi]
	jmp	.L4747
.L4745:
	mov	rax, QWORD PTR 8[r14]
	mov	rcx, QWORD PTR [r14]
	xor	edx, edx
	mov	r13, r15
	mov	r15, r14
	test	rax, rax
	mov	rdi, QWORD PTR 16[rcx]
	cmovs	rax, rdx
	mov	rdx, QWORD PTR [rcx]
	cmp	rax, rdx
	jge	.L4751
	sal	rax, 5
	add	rdi, rax
.L4752:
	call	fb_TRIM@PLT
	xor	esi, esi
	lea	r12, 256[rsp]
	mov	rdi, rax
	call	fb_StrLcase2@PLT
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdi, r12
	mov	rdx, rax
	call	fb_StrInit@PLT
	add	QWORD PTR 8[r15], 1
	mov	rdi, r12
	call	TYPEFINDDEF_
	test	rax, rax
	js	.L4753
	mov	rdi, rbx
	call	FREESTMT_
	mov	esi, 1
	mov	edi, 80
	call	calloc@PLT
	xor	r8d, r8d
	or	rcx, -1
	mov	rdx, r13
	mov	QWORD PTR [rax], 57
	mov	rbx, rax
	lea	rdi, 8[rax]
	or	rsi, -1
	call	fb_StrAssign@PLT
	lea	rdi, 32[rbx]
	xor	r8d, r8d
	or	rcx, -1
	mov	rdx, r12
	or	rsi, -1
	call	fb_StrAssign@PLT
	mov	rax, QWORD PTR 24[rsp]
	mov	BYTE PTR 56[rbx], 1
	mov	QWORD PTR 64[rbx], rax
	mov	rax, QWORD PTR 8[rsp]
	mov	QWORD PTR 72[rbx], rax
.L5499:
	mov	rdi, r12
	call	fb_StrDelete@PLT
	mov	rdi, r13
	call	fb_StrDelete@PLT
	jmp	.L5506
.L5608:
.L4742:
	add	rdx, 1
	mov	rdi, r14
	lea	r13, 256[rsp]
	mov	QWORD PTR 8[r14], rdx
	call	EXPRESSION
	mov	rdi, r13
	mov	ecx, 6
	xor	r8d, r8d
	mov	r12, rax
	xor	eax, eax
	lea	rdx, .LC219[rip]
	or	rsi, -1
	rep stosd
	mov	ecx, 3
	mov	rdi, r13
	call	fb_StrAssign@PLT
	mov	rsi, r13
	mov	rdi, r14
	call	MATCHWORD
	mov	rdi, r13
	xor	r13d, r13d
	mov	BYTE PTR 32[rsp], al
	call	fb_StrDelete@PLT
	movzx	eax, BYTE PTR 32[rsp]
	test	al, al
	je	.L4743
	mov	rdi, r14
	mov	r13, r12
	call	EXPRESSION
	mov	r12, rax
	jmp	.L4743
.L4739:
	sal	rsi, 5
	lea	rax, -32[rcx+rsi]
	jmp	.L4740
.L4753:
	mov	esi, 21
	lea	rdi, .LC365[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	edx, 1
	mov	rsi, r12
	xor	edi, edi
	call	fb_PrintString@PLT
	mov	rdi, rbx
	call	FREESTMT_
	mov	rdi, r12
	call	fb_StrDelete@PLT
.L5495:
	mov	rdi, r13
	call	fb_StrDelete@PLT
	jmp	.L5518
.L4751:
	sal	rdx, 5
	lea	rdi, -32[rdi+rdx]
	jmp	.L4752
.L4718:
	lea	rax, 2[rdx]
	xor	edx, edx
	test	rax, rax
	cmovs	rax, rdx
	cmp	rsi, rax
	jle	.L4720
	sal	rax, 5
	lea	rdi, [rcx+rax]
.L4721:
	call	fb_TRIM@PLT
	xor	esi, esi
	mov	rdi, rax
	call	fb_StrLcase2@PLT
	or	rsi, -1
	mov	ecx, 3
	lea	rdx, .LC274[rip]
	mov	rdi, rax
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L4722
	mov	rax, QWORD PTR 8[r15]
	mov	rcx, QWORD PTR [r15]
	xor	edx, edx
	test	rax, rax
	mov	rdi, QWORD PTR 16[rcx]
	cmovs	rax, rdx
	mov	rdx, QWORD PTR [rcx]
	cmp	rax, rdx
	jge	.L4723
	sal	rax, 5
	add	rdi, rax
.L4724:
	call	fb_TRIM@PLT
	or	rcx, -1
	xor	r8d, r8d
	or	rsi, -1
	lea	r13, 224[rsp]
	mov	rdx, rax
	mov	rdi, r13
	call	fb_StrInit@PLT
	mov	rax, QWORD PTR 8[r15]
	mov	rcx, QWORD PTR [r15]
	mov	edx, 0
	add	rax, 2
	mov	QWORD PTR 8[r15], rax
	cmovs	rax, rdx
	mov	rdx, QWORD PTR [rcx]
	cmp	rax, rdx
	jge	.L4725
	sal	rax, 5
	add	rax, QWORD PTR 16[rcx]
	mov	rdi, rax
.L4726:
	call	fb_TRIM@PLT
	xor	esi, esi
	lea	r12, 256[rsp]
	mov	rdi, rax
	call	fb_StrLcase2@PLT
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdx, rax
	mov	rdi, r12
	call	fb_StrInit@PLT
	add	QWORD PTR 8[r15], 1
	mov	esi, 1
	mov	edi, 80
	call	calloc@PLT
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	QWORD PTR [rax], 57
	lea	rdi, 8[rax]
	mov	rdx, r13
	mov	rbx, rax
	call	fb_StrAssign@PLT
	mov	rdi, r12
	call	TYPEFINDDEF_
	test	rax, rax
	js	.L5613
	xor	r8d, r8d
	or	rcx, -1
	mov	rdx, r12
	or	rsi, -1
	lea	rax, 160[rsp]
	mov	rdi, rax
	mov	QWORD PTR 32[rsp], rax
	call	fb_StrInit@PLT
.L4728:
	mov	r14, QWORD PTR 32[rsp]
	lea	rdi, 32[rbx]
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdx, r14
	call	fb_StrAssign@PLT
	mov	rdi, r14
	call	fb_StrDelete@PLT
	mov	BYTE PTR 56[rbx], 0
	jmp	.L5499
.L4716:
	mov	rcx, QWORD PTR 16[rcx]
	mov	rax, rsi
	sal	rax, 5
	lea	rax, -32[rcx+rax]
	jmp	.L4717
.L5613:
	xor	eax, eax
	mov	ecx, 6
	or	r8, -1
	mov	edx, 6
	lea	r9, 192[rsp]
	lea	rsi, .LC363[rip]
	mov	rdi, r9
	rep stosd
	mov	rcx, r12
	mov	rdi, r9
	call	fb_StrConcat@PLT
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdx, rax
	lea	rax, 160[rsp]
	mov	rdi, rax
	mov	QWORD PTR 32[rsp], rax
	call	fb_StrInit@PLT
	jmp	.L4728
.L4725:
	mov	rax, QWORD PTR 16[rcx]
	sal	rdx, 5
	lea	rdi, -32[rax+rdx]
	jmp	.L4726
.L4723:
	sal	rdx, 5
	lea	rdi, -32[rdi+rdx]
	jmp	.L4724
.L4720:
	sal	rsi, 5
	lea	rdi, -32[rcx+rsi]
	jmp	.L4721
.L4712:
.L4713:
.L5607:
	mov	rdi, QWORD PTR 16[rsp]
	mov	ecx, 6
	lea	rdx, .LC241[rip]
	or	rsi, -1
	call	fb_StrCompare@PLT
	mov	r13d, eax
	test	eax, eax
	jne	.L5614
	add	QWORD PTR 8[r15], 1
	mov	esi, 1
	mov	edi, 56
	lea	r12, 256[rsp]
	call	calloc@PLT
	mov	ecx, 6
	mov	rdi, r12
	xor	r8d, r8d
	mov	QWORD PTR [rax], 30
	mov	rbx, rax
	mov	eax, r13d
	or	rsi, -1
	rep stosd
	lea	rdx, .LC242[rip]
	mov	ecx, 9
	mov	rdi, r12
	call	fb_StrAssign@PLT
	mov	rsi, r12
	mov	rdi, r15
	call	MATCHWORD
	mov	rdi, r12
	mov	BYTE PTR 8[rbx], al
	call	fb_StrDelete@PLT
	mov	rax, QWORD PTR 8[r15]
	mov	rcx, QWORD PTR [r15]
	xor	edx, edx
	test	rax, rax
	cmovs	rax, rdx
	mov	rdx, QWORD PTR [rcx]
	cmp	rax, rdx
	jge	.L4776
	sal	rax, 5
	add	rax, QWORD PTR 16[rcx]
	mov	rdi, rax
.L4777:
	cmp	QWORD PTR 24[rdi], 0
	jne	.L4778
	call	fb_TRIM@PLT
	or	rcx, -1
	xor	r8d, r8d
	or	rsi, -1
	mov	rdx, rax
	lea	rdi, 16[rbx]
	call	fb_StrAssign@PLT
	add	QWORD PTR 8[r15], 1
	mov	esi, 4
	mov	rdi, r15
	call	CONSUME
	mov	rdi, r15
	call	EXPRESSION
	mov	rdx, QWORD PTR 8[r15]
	mov	rsi, QWORD PTR [r15]
	mov	QWORD PTR 40[rbx], rax
	xor	eax, eax
	test	rdx, rdx
	mov	rcx, QWORD PTR [rsi]
	cmovns	rax, rdx
	cmp	rax, rcx
	jge	.L4779
	sal	rax, 5
	add	rax, QWORD PTR 16[rsi]
.L4780:
	cmp	QWORD PTR 24[rax], 6
	jne	.L4781
	add	rdx, 1
	mov	rdi, r15
	mov	QWORD PTR 8[r15], rdx
	call	EXPRESSION
	mov	QWORD PTR 48[rbx], rax
.L4781:
	mov	rdi, r15
	mov	esi, 5
	call	CONSUME
	mov	rdi, QWORD PTR 16[rsp]
	call	fb_StrDelete@PLT
	jmp	.L4243
.L4779:
	mov	rax, QWORD PTR 16[rsi]
	sal	rcx, 5
	lea	rax, -32[rax+rcx]
	jmp	.L4780
.L4778:
	mov	esi, 31
	lea	rdi, .LC368[rip]
	jmp	.L5505
.L4776:
	mov	rax, QWORD PTR 16[rcx]
	sal	rdx, 5
	lea	rdi, -32[rax+rdx]
	jmp	.L4777
.L5614:
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC243[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L5615
	add	QWORD PTR 8[r15], 1
	mov	esi, 1
	mov	edi, 400
	call	calloc@PLT
	mov	QWORD PTR [rax], 21
	mov	rbx, rax
	mov	rax, QWORD PTR [r15]
.L4785:
	mov	rdx, QWORD PTR 8[r15]
	xor	ecx, ecx
	mov	rdi, QWORD PTR 16[rax]
	test	rdx, rdx
	cmovs	rdx, rcx
	mov	rcx, QWORD PTR [rax]
	cmp	rdx, rcx
	jge	.L4786
	sal	rdx, 5
	add	rdi, rdx
.L4787:
	cmp	QWORD PTR 24[rdi], 0
	jne	.L4788
	call	fb_TRIM@PLT
	or	rcx, -1
	or	rsi, -1
	xor	r8d, r8d
	mov	rdx, rax
	imul	rax, QWORD PTR 392[rbx], 24
	lea	rdi, 8[rbx+rax]
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR 8[r15]
	mov	rax, QWORD PTR [r15]
	xor	edx, edx
	add	QWORD PTR 392[rbx], 1
	lea	rcx, 1[rdi]
	test	rcx, rcx
	mov	QWORD PTR 8[r15], rcx
	mov	rsi, QWORD PTR [rax]
	cmovns	rdx, rcx
	cmp	rdx, rsi
	jge	.L4789
	mov	r8, QWORD PTR 16[rax]
	mov	rsi, rdx
	sal	rsi, 5
	cmp	QWORD PTR 24[r8+rsi], 4
	je	.L4791
.L4790:
	sal	rdx, 5
	add	rdx, QWORD PTR 16[rax]
.L4793:
	cmp	QWORD PTR 24[rdx], 6
	jne	.L5506
	add	rcx, 1
	mov	QWORD PTR 8[r15], rcx
	jmp	.L4785
.L5606:
	mov	rax, QWORD PTR 8[r15]
	mov	esi, 1
	mov	edi, 16
	lea	r12, 1[rax]
	mov	QWORD PTR 8[r15], r12
	call	calloc@PLT
	mov	QWORD PTR [rax], 26
	mov	rbx, rax
	jmp	.L5536
.L4789:
	mov	r8, QWORD PTR 16[rax]
	mov	rdx, rsi
	sal	rdx, 5
	cmp	QWORD PTR -8[r8+rdx], 4
	jne	.L4792
.L4791:
	add	rdi, 2
	mov	esi, 5
	mov	QWORD PTR 8[r15], rdi
	mov	rdi, r15
	call	CONSUME
	mov	rcx, QWORD PTR 8[r15]
	mov	rax, QWORD PTR [r15]
	xor	edx, edx
	test	rcx, rcx
	mov	rsi, QWORD PTR [rax]
	cmovns	rdx, rcx
	cmp	rdx, rsi
	jl	.L4790
.L4792:
	mov	rdx, QWORD PTR 16[rax]
	sal	rsi, 5
	lea	rdx, -32[rdx+rsi]
	jmp	.L4793
.L4788:
	mov	esi, 31
	lea	rdi, .LC369[rip]
	jmp	.L5483
.L4786:
	sal	rcx, 5
	lea	rdi, -32[rdi+rcx]
	jmp	.L4787
.L5615:
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC244[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L5616
	mov	rax, QWORD PTR 8[r15]
	mov	r13, QWORD PTR [r15]
	lea	r12, 1[rax]
	xor	eax, eax
	test	r12, r12
	mov	QWORD PTR 8[r15], r12
	cmovs	r12, rax
	mov	rax, QWORD PTR 0[r13]
	cmp	r12, rax
	jge	.L4797
	mov	rax, r12
	sal	rax, 5
	add	rax, QWORD PTR 16[r13]
.L4798:
	cmp	QWORD PTR 24[rax], 0
	jne	.L4799
	mov	esi, 1
	mov	edi, 72
	call	calloc@PLT
	mov	QWORD PTR [rax], 22
	mov	rbx, rax
	mov	rax, QWORD PTR 0[r13]
	cmp	r12, rax
	jge	.L4800
	mov	rdi, r12
	sal	rdi, 5
	add	rdi, QWORD PTR 16[r13]
.L4801:
	call	fb_TRIM@PLT
	or	rcx, -1
	or	rsi, -1
	xor	r8d, r8d
	mov	rdx, rax
	lea	rdi, 8[rbx]
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR 8[r15]
	mov	rax, QWORD PTR [r15]
	xor	ecx, ecx
	lea	rdx, 1[rdi]
	test	rdx, rdx
	mov	QWORD PTR 8[r15], rdx
	mov	rsi, QWORD PTR [rax]
	cmovns	rcx, rdx
	cmp	rcx, rsi
	jge	.L4802
	mov	r8, QWORD PTR 16[rax]
	mov	rsi, rcx
	sal	rsi, 5
	cmp	QWORD PTR 24[r8+rsi], 4
	je	.L4804
.L4803:
	sal	rcx, 5
	add	rcx, QWORD PTR 16[rax]
.L4813:
	cmp	QWORD PTR 24[rcx], 6
	je	.L4814
	mov	esi, 22
	lea	rdi, .LC371[rip]
	jmp	.L5483
.L5605:
	mov	rax, QWORD PTR 8[r15]
	mov	esi, 1
	mov	edi, 16
	lea	r12, 1[rax]
	mov	QWORD PTR 8[r15], r12
	call	calloc@PLT
	mov	QWORD PTR [rax], 24
	mov	rbx, rax
	jmp	.L5536
.L5603:
	add	QWORD PTR 8[r15], 1
	mov	esi, 1
	mov	edi, 32
	call	calloc@PLT
	mov	QWORD PTR [rax], 28
	mov	rbx, rax
.L5534:
	mov	eax, r13d
	mov	ecx, 6
	xor	r8d, r8d
	mov	rdx, r14
	lea	r12, 224[rsp]
	or	rsi, -1
	mov	rdi, r12
	rep stosd
	mov	ecx, 6
	mov	rdi, r12
	call	fb_StrAssign@PLT
	mov	rdi, r15
	mov	rsi, r12
	call	MATCHWORD
	mov	rdi, r12
	mov	r14d, eax
	call	fb_StrDelete@PLT
	test	r14b, r14b
	jne	.L4700
	mov	eax, r13d
	mov	ecx, 6
	xor	r8d, r8d
	or	rsi, -1
	lea	r12, 256[rsp]
	lea	rdx, .LC233[rip]
	mov	rdi, r12
	rep stosd
	mov	ecx, 6
	mov	rdi, r12
	call	fb_StrAssign@PLT
	mov	rdi, r15
	mov	rsi, r12
	call	MATCHWORD
	mov	rdi, r12
	mov	r13d, eax
	call	fb_StrDelete@PLT
	test	r13b, r13b
	je	.L5506
.L4701:
.L4703:
	mov	QWORD PTR 8[rbx], 2
	mov	rdi, r15
	call	EXPRESSION
	mov	QWORD PTR 16[rbx], rax
	jmp	.L5506
.L5602:
	add	QWORD PTR 8[r15], 1
	mov	esi, 1
	mov	edi, 16
	call	calloc@PLT
	mov	rdi, QWORD PTR 16[rsp]
	mov	QWORD PTR [rax], 11
	mov	rbx, rax
	call	fb_StrDelete@PLT
	jmp	.L4243
.L5604:
	add	QWORD PTR 8[r15], 1
	mov	esi, 1
	mov	edi, 32
	call	calloc@PLT
	mov	QWORD PTR [rax], 29
	mov	rbx, rax
	jmp	.L5534
.L4814:
	add	rdx, 1
	mov	ecx, 0
	mov	QWORD PTR 8[r15], rdx
	cmovs	rdx, rcx
	mov	rcx, QWORD PTR [rax]
	cmp	rdx, rcx
	jge	.L4815
	sal	rdx, 5
	add	rdx, QWORD PTR 16[rax]
	mov	rdi, rdx
.L4816:
	cmp	QWORD PTR 24[rdi], 0
	jne	.L4817
	call	fb_TRIM@PLT
	or	rcx, -1
	or	rsi, -1
	xor	r8d, r8d
	mov	rdx, rax
	lea	rdi, 40[rbx]
	call	fb_StrAssign@PLT
	mov	rcx, QWORD PTR 8[r15]
	xor	edx, edx
	lea	rax, 1[rcx]
	test	rax, rax
	mov	QWORD PTR 8[r15], rax
	cmovs	rax, rdx
	mov	rdx, QWORD PTR [r15]
	mov	rsi, QWORD PTR [rdx]
	cmp	rax, rsi
	jge	.L4818
	sal	rax, 5
	add	rax, QWORD PTR 16[rdx]
.L4819:
	cmp	QWORD PTR 24[rax], 4
	jne	.L5506
	lea	rax, 2[rcx]
	xor	esi, esi
	test	rax, rax
	mov	QWORD PTR 8[r15], rax
	cmovs	rax, rsi
	mov	rsi, QWORD PTR [rdx]
	cmp	rax, rsi
	jge	.L5617
	sal	rax, 5
	add	rax, QWORD PTR 16[rdx]
.L4823:
	cmp	QWORD PTR 24[rax], 5
	je	.L4824
	mov	rdi, r15
	call	EXPRESSION
	mov	esi, 5
	mov	rdi, r15
	mov	QWORD PTR 64[rbx], rax
	call	CONSUME
	jmp	.L5506
.L4802:
	mov	r8, QWORD PTR 16[rax]
	mov	rcx, rsi
	sal	rcx, 5
	cmp	QWORD PTR -8[r8+rcx], 4
	jne	.L4805
.L4804:
	lea	rdx, 2[rdi]
	xor	ecx, ecx
	test	rdx, rdx
	mov	QWORD PTR 8[r15], rdx
	cmovs	rdx, rcx
	mov	rcx, QWORD PTR [rax]
	cmp	rdx, rcx
	jge	.L5618
	sal	rdx, 5
	add	rdx, QWORD PTR 16[rax]
.L4808:
	cmp	QWORD PTR 24[rdx], 5
	je	.L4809
	mov	rdi, r15
	call	EXPRESSION
	mov	esi, 5
	mov	rdi, r15
	mov	QWORD PTR 32[rbx], rax
	call	CONSUME
	mov	rax, QWORD PTR [r15]
.L4810:
.L4811:
.L4812:
	mov	rdx, QWORD PTR 8[r15]
	xor	ecx, ecx
	mov	rsi, QWORD PTR [rax]
	test	rdx, rdx
	cmovns	rcx, rdx
	cmp	rcx, rsi
	jl	.L4803
.L4805:
	mov	rcx, QWORD PTR 16[rax]
	sal	rsi, 5
	lea	rcx, -32[rcx+rsi]
	jmp	.L4813
.L4824:
.L4820:
.L4825:
.L4826:
	lea	rax, 3[rcx]
	mov	QWORD PTR 8[r15], rax
	jmp	.L5506
.L4809:
	add	rdi, 3
	mov	QWORD PTR 8[r15], rdi
	jmp	.L4812
.L5618:
	mov	rdx, QWORD PTR 16[rax]
	sal	rcx, 5
	lea	rdx, -32[rdx+rcx]
	jmp	.L4808
.L5617:
	mov	rax, QWORD PTR 16[rdx]
	sal	rsi, 5
	lea	rax, -32[rax+rsi]
	jmp	.L4823
.L4818:
	mov	rax, QWORD PTR 16[rdx]
	sal	rsi, 5
	lea	rax, -32[rax+rsi]
	jmp	.L4819
.L4817:
	mov	esi, 38
	lea	rdi, .LC372[rip]
	jmp	.L5483
.L4815:
	mov	rax, QWORD PTR 16[rax]
	sal	rcx, 5
	lea	rdi, -32[rax+rcx]
	jmp	.L4816
.L4800:
	mov	rdx, QWORD PTR 16[r13]
	sal	rax, 5
	lea	rdi, -32[rdx+rax]
	jmp	.L4801
.L4799:
	mov	esi, 37
	lea	rdi, .LC370[rip]
	jmp	.L5514
.L4797:
	mov	rdx, QWORD PTR 16[r13]
	sal	rax, 5
	lea	rax, -32[rdx+rax]
	jmp	.L4798
.L5616:
	mov	rbp, QWORD PTR 16[rsp]
	lea	r14, .LC255[rip]
	or	rsi, -1
	mov	ecx, 5
	mov	rdx, r14
	lea	r13, .LC97[rip]
	mov	rdi, rbp
	call	fb_StrCompare@PLT
	or	rsi, -1
	mov	rdi, rbp
	mov	rdx, r13
	mov	ecx, 7
	mov	QWORD PTR 16[rsp], rbp
	mov	ebx, eax
	lea	rbp, .LC256[rip]
	call	fb_StrCompare@PLT
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	rdx, rbp
	mov	ecx, 4
	mov	DWORD PTR 24[rsp], eax
	call	fb_StrCompare@PLT
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 7
	lea	rdx, .LC257[rip]
	mov	DWORD PTR 32[rsp], eax
	call	fb_StrCompare@PLT
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 7
	lea	rdx, .LC258[rip]
	mov	DWORD PTR 40[rsp], eax
	call	fb_StrCompare@PLT
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC259[rip]
	mov	DWORD PTR 48[rsp], eax
	call	fb_StrCompare@PLT
	mov	rdi, QWORD PTR 16[rsp]
	mov	ecx, 8
	lea	rdx, .LC260[rip]
	or	rsi, -1
	mov	DWORD PTR 56[rsp], eax
	call	fb_StrCompare@PLT
	cmp	ebx, 1
	mov	edx, eax
	sbb	eax, eax
	cmp	DWORD PTR 24[rsp], 1
	sbb	ecx, ecx
	or	eax, ecx
	cmp	DWORD PTR 32[rsp], 1
	sbb	ecx, ecx
	or	eax, ecx
	cmp	DWORD PTR 40[rsp], 1
	sbb	ecx, ecx
	or	eax, ecx
	cmp	DWORD PTR 48[rsp], 1
	sbb	ecx, ecx
	or	eax, ecx
	cmp	DWORD PTR 56[rsp], 1
	sbb	ecx, ecx
	or	eax, ecx
	cmp	edx, 1
	sbb	edx, edx
	or	eax, edx
	je	.L5619
	mov	rax, QWORD PTR 8[r15]
	mov	rdx, QWORD PTR [r15]
	lea	r12, 1[rax]
	xor	eax, eax
	test	r12, r12
	mov	QWORD PTR 8[r15], r12
	cmovs	r12, rax
	mov	rax, QWORD PTR [rdx]
	cmp	r12, rax
	jge	.L4829
	mov	rax, r12
	sal	rax, 5
	add	rax, QWORD PTR 16[rdx]
.L4830:
	cmp	QWORD PTR 24[rax], 0
	mov	QWORD PTR 8[rsp], rdx
	jne	.L4831
	mov	esi, 1
	mov	edi, 96
	call	calloc@PLT
	mov	rdx, QWORD PTR 8[rsp]
	mov	QWORD PTR [rax], 31
	mov	rbx, rax
	mov	rax, QWORD PTR [rdx]
	cmp	r12, rax
	jge	.L4832
	mov	rdi, r12
	sal	rdi, 5
	add	rdi, QWORD PTR 16[rdx]
.L4833:
	call	fb_TRIM@PLT
	or	rcx, -1
	or	rsi, -1
	xor	r8d, r8d
	mov	rdx, rax
	lea	rdi, 16[rbx]
	call	fb_StrAssign@PLT
	mov	rdx, QWORD PTR 8[r15]
	mov	rsi, QWORD PTR [r15]
	xor	ecx, ecx
	lea	rax, 1[rdx]
	test	rax, rax
	mov	QWORD PTR 8[r15], rax
	cmovs	rax, rcx
	mov	rcx, QWORD PTR [rsi]
	cmp	rax, rcx
	jge	.L4834
	sal	rax, 5
	add	rax, QWORD PTR 16[rsi]
.L4835:
	cmp	QWORD PTR 24[rax], 4
	jne	.L4836
	add	rdx, 2
	mov	esi, 5
	mov	rdi, r15
	mov	QWORD PTR 8[r15], rdx
	call	CONSUME
.L4836:
	mov	rdx, r14
	mov	r14, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 5
	mov	rdi, r14
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L4837
.L4838:
	or	rsi, -1
	mov	ecx, 7
	mov	rdx, r13
	mov	rdi, r14
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L5620
.L4837:
	xor	edx, edx
	mov	QWORD PTR 8[rbx], rdx
.L5493:
	mov	esi, 6
	mov	rdi, r15
	call	CONSUME
	mov	rdi, r15
	call	EXPRESSION
	mov	QWORD PTR 64[rbx], rax
	jmp	.L5506
.L4834:
	mov	rax, QWORD PTR 16[rsi]
	sal	rcx, 5
	lea	rax, -32[rax+rcx]
	jmp	.L4835
.L5620:
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 4
	mov	rdx, rbp
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L5621
.L4840:
	mov	rax, QWORD PTR 8[r15]
	mov	rcx, QWORD PTR [r15]
	xor	edx, edx
	mov	QWORD PTR 8[rbx], 1
	test	rax, rax
	mov	rsi, QWORD PTR [rcx]
	cmovns	rdx, rax
	cmp	rdx, rsi
	jge	.L4844
	sal	rdx, 5
	add	rdx, QWORD PTR 16[rcx]
.L4845:
	cmp	QWORD PTR 24[rdx], 6
	jne	.L5506
	add	rax, 1
	mov	edx, 0
	mov	QWORD PTR 8[r15], rax
	cmovs	rax, rdx
	mov	rdx, QWORD PTR [rcx]
	cmp	rax, rdx
	jge	.L4847
	sal	rax, 5
	add	rax, QWORD PTR 16[rcx]
	mov	rdi, rax
.L4848:
	call	fb_TRIM@PLT
	lea	rdi, 40[rbx]
	mov	rdx, rax
	jmp	.L5525
.L4832:
	mov	rdx, QWORD PTR 16[rdx]
	sal	rax, 5
	lea	rdi, -32[rdx+rax]
	jmp	.L4833
.L4829:
	mov	rcx, QWORD PTR 16[rdx]
	sal	rax, 5
	lea	rax, -32[rcx+rax]
	jmp	.L4830
.L5619:
	mov	r14, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 4
	lea	rdx, .LC245[rip]
	lea	r13, .LC246[rip]
	mov	rdi, r14
	call	fb_StrCompare@PLT
	mov	rdx, r13
	or	rsi, -1
	mov	rdi, r14
	mov	ecx, 4
	mov	ebx, eax
	call	fb_StrCompare@PLT
	cmp	ebx, 1
	mov	edx, eax
	sbb	eax, eax
	cmp	edx, 1
	sbb	edx, edx
	or	eax, edx
	je	.L5622
	mov	rax, QWORD PTR 8[r15]
	mov	rcx, QWORD PTR [r15]
	mov	edx, 0
	add	rax, 1
	mov	QWORD PTR 8[r15], rax
	cmovs	rax, rdx
	mov	rdx, QWORD PTR [rcx]
	cmp	rax, rdx
	jge	.L4862
	sal	rax, 5
	add	rax, QWORD PTR 16[rcx]
.L4863:
	cmp	QWORD PTR 24[rax], 0
	jne	.L4864
	mov	esi, 1
	mov	edi, 64
	call	calloc@PLT
	mov	rdi, QWORD PTR 16[rsp]
	mov	rdx, r13
	or	rsi, -1
	mov	QWORD PTR [rax], 36
	mov	ecx, 4
	mov	rbx, rax
	call	fb_StrCompare@PLT
	mov	rcx, QWORD PTR [r15]
	test	eax, eax
	mov	rax, QWORD PTR 8[r15]
	sete	BYTE PTR 56[rbx]
	xor	edx, edx
	test	rax, rax
	cmovs	rax, rdx
	mov	rdx, QWORD PTR [rcx]
	cmp	rax, rdx
	jge	.L4865
	sal	rax, 5
	add	rax, QWORD PTR 16[rcx]
	mov	rdi, rax
.L4866:
	call	fb_TRIM@PLT
	or	rcx, -1
	or	rsi, -1
	xor	r8d, r8d
	mov	rdx, rax
	lea	rdi, 8[rbx]
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR 8[r15]
	mov	rcx, QWORD PTR [r15]
	xor	eax, eax
	lea	rsi, 1[rdi]
	test	rsi, rsi
	mov	QWORD PTR 8[r15], rsi
	mov	rdx, QWORD PTR [rcx]
	cmovns	rax, rsi
	cmp	rax, rdx
	jge	.L4867
	mov	r8, QWORD PTR 16[rcx]
	mov	rdx, rax
	sal	rdx, 5
	cmp	QWORD PTR 24[r8+rdx], 4
	je	.L4869
.L4868:
	sal	rax, 5
	add	rax, QWORD PTR 16[rcx]
.L4875:
	cmp	QWORD PTR 24[rax], 6
	jne	.L5506
.L4876:
	lea	rax, 1[rsi]
	mov	rdi, r15
	mov	QWORD PTR 8[r15], rax
	call	EXPRESSION
	mov	QWORD PTR 48[rbx], rax
	jmp	.L5506
.L4831:
	mov	esi, 19
	lea	rdi, .LC373[rip]
	jmp	.L5514
.L4847:
	mov	rax, QWORD PTR 16[rcx]
	sal	rdx, 5
	lea	rdi, -32[rax+rdx]
	jmp	.L4848
.L4844:
	mov	rdx, QWORD PTR 16[rcx]
	sal	rsi, 5
	lea	rdx, -32[rdx+rsi]
	jmp	.L4845
.L5621:
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 7
	lea	rdx, .LC257[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L5623
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 7
	lea	rdx, .LC258[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L5624
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC259[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L5625
.L4852:
	mov	rdx, QWORD PTR 8[r15]
	mov	rsi, QWORD PTR [r15]
	xor	eax, eax
	mov	QWORD PTR 8[rbx], 4
	test	rdx, rdx
	mov	rcx, QWORD PTR [rsi]
	cmovns	rax, rdx
	cmp	rax, rcx
	jge	.L4855
	sal	rax, 5
	add	rax, QWORD PTR 16[rsi]
.L4856:
	cmp	QWORD PTR 24[rax], 6
	jne	.L5506
	add	rdx, 1
	mov	BYTE PTR 88[rbx], 1
	mov	rdi, r15
	mov	QWORD PTR 8[r15], rdx
	call	EXPRESSION
	mov	esi, 6
	mov	rdi, r15
	mov	QWORD PTR 64[rbx], rax
	call	CONSUME
	mov	rdi, r15
	call	EXPRESSION
	mov	rdx, QWORD PTR 8[r15]
	mov	rsi, QWORD PTR [r15]
	mov	QWORD PTR 72[rbx], rax
	xor	eax, eax
	test	rdx, rdx
	mov	rcx, QWORD PTR [rsi]
	cmovns	rax, rdx
	cmp	rax, rcx
	jge	.L4857
	sal	rax, 5
	add	rax, QWORD PTR 16[rsi]
.L4858:
	cmp	QWORD PTR 24[rax], 6
	jne	.L5506
	add	rdx, 1
	mov	rdi, r15
	mov	QWORD PTR 8[r15], rdx
	call	EXPRESSION
	mov	QWORD PTR 80[rbx], rax
	jmp	.L5506
.L4867:
	mov	r8, QWORD PTR 16[rcx]
	mov	rax, rdx
	sal	rax, 5
	cmp	QWORD PTR -8[r8+rax], 4
	jne	.L4870
.L4869:
	add	rdi, 2
	mov	QWORD PTR 8[r15], rdi
	mov	rdi, r15
	call	EXPRESSION
	mov	rdx, QWORD PTR 8[r15]
	mov	rsi, QWORD PTR [r15]
	mov	QWORD PTR 32[rbx], rax
	xor	eax, eax
	test	rdx, rdx
	mov	rcx, QWORD PTR [rsi]
	cmovns	rax, rdx
	cmp	rax, rcx
	jge	.L5626
	sal	rax, 5
	add	rax, QWORD PTR 16[rsi]
.L4873:
	cmp	QWORD PTR 24[rax], 6
	jne	.L4874
	add	rdx, 1
	mov	rdi, r15
	mov	QWORD PTR 8[r15], rdx
	call	EXPRESSION
	mov	QWORD PTR 40[rbx], rax
.L4874:
	mov	esi, 5
	mov	rdi, r15
	call	CONSUME
	mov	rsi, QWORD PTR 8[r15]
	mov	rcx, QWORD PTR [r15]
	xor	eax, eax
	test	rsi, rsi
	mov	rdx, QWORD PTR [rcx]
	cmovns	rax, rsi
	cmp	rax, rdx
	jl	.L4868
.L4870:
	mov	rax, QWORD PTR 16[rcx]
	sal	rdx, 5
	lea	rax, -32[rax+rdx]
	jmp	.L4875
.L5626:
	mov	rax, QWORD PTR 16[rsi]
	sal	rcx, 5
	lea	rax, -32[rax+rcx]
	jmp	.L4873
.L4857:
	mov	rax, QWORD PTR 16[rsi]
	sal	rcx, 5
	lea	rax, -32[rax+rcx]
	jmp	.L4858
.L4855:
	mov	rax, QWORD PTR 16[rsi]
	sal	rcx, 5
	lea	rax, -32[rax+rcx]
	jmp	.L4856
.L5625:
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 8
	lea	rdx, .LC260[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L5506
.L4854:
.L4841:
.L4859:
	mov	QWORD PTR 8[rbx], 5
	jmp	.L5506
.L5624:
.L4850:
	mov	QWORD PTR 8[rbx], 3
	jmp	.L5493
.L5623:
.L4843:
	mov	QWORD PTR 8[rbx], 2
	mov	esi, 6
	mov	rdi, r15
	call	CONSUME
.L4977:
	mov	rdi, r15
	call	EXPRESSION
	mov	esi, 6
	mov	rdi, r15
	mov	QWORD PTR 64[rbx], rax
	call	CONSUME
	mov	rdi, r15
	call	EXPRESSION
	mov	QWORD PTR 72[rbx], rax
	jmp	.L5506
.L4865:
	mov	rax, QWORD PTR 16[rcx]
	sal	rdx, 5
	lea	rdi, -32[rax+rdx]
	jmp	.L4866
.L4864:
	mov	esi, 31
	lea	rdi, .LC374[rip]
	jmp	.L5514
.L4862:
	mov	rax, QWORD PTR 16[rcx]
	sal	rdx, 5
	lea	rax, -32[rax+rdx]
	jmp	.L4863
.L5622:
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC261[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L5627
	mov	r13, QWORD PTR 8[r15]
	mov	esi, 1
	mov	edi, 48
	lea	r12, 1[r13]
	mov	QWORD PTR 8[r15], r12
	call	calloc@PLT
	mov	QWORD PTR [rax], 37
	mov	rbx, rax
	xor	eax, eax
	test	r12, r12
	cmovs	r12, rax
	mov	rax, QWORD PTR [r15]
	mov	rsi, QWORD PTR [rax]
	cmp	r12, rsi
	jge	.L4879
	mov	rcx, QWORD PTR 16[rax]
	sal	r12, 5
	lea	rdi, [rcx+r12]
.L4880:
	cmp	QWORD PTR 24[rdi], 0
	jne	.L4881
	lea	rdx, 2[r13]
	xor	eax, eax
	test	rdx, rdx
	cmovs	rdx, rax
	cmp	rsi, rdx
	jle	.L4882
	sal	rdx, 5
	add	rdx, rcx
.L4883:
	cmp	QWORD PTR 24[rdx], 4
	jne	.L4881
	lea	rax, 3[r13]
	xor	edx, edx
	test	rax, rax
	cmovs	rax, rdx
	cmp	rsi, rax
	jle	.L4884
	sal	rax, 5
	add	rax, rcx
.L4885:
	cmp	QWORD PTR 24[rax], 5
	je	.L4886
.L4881:
	mov	rdi, r15
	call	EXPRESSION
	mov	esi, 6
	mov	rdi, r15
	mov	QWORD PTR 32[rbx], rax
	call	CONSUME
	mov	rdi, r15
	call	EXPRESSION
	mov	esi, 6
	mov	rdi, r15
	mov	QWORD PTR 40[rbx], rax
	call	CONSUME
	mov	rax, QWORD PTR 8[r15]
	mov	rcx, QWORD PTR [r15]
	xor	edx, edx
	test	rax, rax
	cmovs	rax, rdx
	mov	rdx, QWORD PTR [rcx]
	cmp	rax, rdx
	jge	.L4887
	sal	rax, 5
	add	rax, QWORD PTR 16[rcx]
	mov	rdi, rax
.L4888:
	cmp	QWORD PTR 24[rdi], 0
	jne	.L5628
	call	fb_TRIM@PLT
	lea	rdi, 8[rbx]
	mov	rdx, rax
.L5538:
	or	rcx, -1
	or	rsi, -1
	xor	r8d, r8d
	call	fb_StrAssign@PLT
	mov	rdx, QWORD PTR 8[r15]
	mov	rsi, QWORD PTR [r15]
	xor	ecx, ecx
	lea	rax, 1[rdx]
	test	rax, rax
	mov	QWORD PTR 8[r15], rax
	cmovs	rax, rcx
	mov	rcx, QWORD PTR [rsi]
	cmp	rax, rcx
	jge	.L4927
	sal	rax, 5
	add	rax, QWORD PTR 16[rsi]
.L4928:
	cmp	QWORD PTR 24[rax], 4
	jne	.L5506
	add	rdx, 2
	mov	esi, 5
	mov	rdi, r15
	mov	QWORD PTR 8[r15], rdx
	call	CONSUME
	jmp	.L5506
.L4879:
	mov	rcx, QWORD PTR 16[rax]
	mov	rdx, rsi
	sal	rdx, 5
	lea	rdi, -32[rcx+rdx]
	jmp	.L4880
.L4927:
	mov	rax, QWORD PTR 16[rsi]
	sal	rcx, 5
	lea	rax, -32[rax+rcx]
	jmp	.L4928
.L4893:
.L5628:
	mov	esi, 42
	lea	rdi, .LC375[rip]
	jmp	.L5483
.L4887:
	mov	rax, QWORD PTR 16[rcx]
	sal	rdx, 5
	lea	rdi, -32[rax+rdx]
	jmp	.L4888
.L5627:
	mov	r13, QWORD PTR 16[rsp]
	lea	rbp, .LC262[rip]
	or	rsi, -1
	mov	ecx, 5
	mov	rdx, rbp
	lea	r14, .LC263[rip]
	mov	rdi, r13
	call	fb_StrCompare@PLT
	or	rsi, -1
	mov	rdi, r13
	mov	rdx, r14
	mov	ecx, 5
	mov	QWORD PTR 16[rsp], r13
	mov	ebx, eax
	lea	r13, .LC264[rip]
	call	fb_StrCompare@PLT
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	rdx, r13
	mov	ecx, 5
	mov	DWORD PTR 24[rsp], eax
	call	fb_StrCompare@PLT
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 10
	lea	rdx, .LC265[rip]
	mov	DWORD PTR 32[rsp], eax
	call	fb_StrCompare@PLT
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 7
	lea	rdx, .LC266[rip]
	mov	DWORD PTR 40[rsp], eax
	call	fb_StrCompare@PLT
	mov	rdi, QWORD PTR 16[rsp]
	mov	ecx, 6
	lea	rdx, .LC267[rip]
	or	rsi, -1
	mov	DWORD PTR 48[rsp], eax
	call	fb_StrCompare@PLT
	cmp	ebx, 1
	mov	edx, eax
	sbb	eax, eax
	cmp	DWORD PTR 24[rsp], 1
	sbb	ecx, ecx
	or	eax, ecx
	cmp	DWORD PTR 32[rsp], 1
	sbb	ecx, ecx
	or	eax, ecx
	cmp	DWORD PTR 40[rsp], 1
	sbb	ecx, ecx
	or	eax, ecx
	cmp	DWORD PTR 48[rsp], 1
	sbb	ecx, ecx
	or	eax, ecx
	cmp	edx, 1
	sbb	edx, edx
	or	eax, edx
	je	.L5629
	mov	rax, QWORD PTR 8[r15]
	mov	rdx, QWORD PTR [r15]
	lea	r12, 1[rax]
	xor	eax, eax
	test	r12, r12
	mov	QWORD PTR 8[r15], r12
	cmovs	r12, rax
	mov	rax, QWORD PTR [rdx]
	cmp	r12, rax
	jge	.L4898
	mov	rax, r12
	sal	rax, 5
	add	rax, QWORD PTR 16[rdx]
.L4899:
	cmp	QWORD PTR 24[rax], 0
	mov	QWORD PTR 8[rsp], rdx
	jne	.L4900
	mov	esi, 1
	mov	edi, 80
	call	calloc@PLT
	mov	rdx, QWORD PTR 8[rsp]
	mov	QWORD PTR [rax], 49
	mov	rbx, rax
	mov	rax, QWORD PTR [rdx]
	cmp	r12, rax
	jge	.L4901
	mov	rdi, r12
	sal	rdi, 5
	add	rdi, QWORD PTR 16[rdx]
.L4902:
	call	fb_TRIM@PLT
	or	rcx, -1
	or	rsi, -1
	xor	r8d, r8d
	mov	rdx, rax
	lea	rdi, 16[rbx]
	call	fb_StrAssign@PLT
	add	QWORD PTR 8[r15], 1
	mov	rdi, QWORD PTR 16[rsp]
	mov	rdx, rbp
	or	rsi, -1
	mov	ecx, 5
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L5630
.L4904:
	xor	eax, eax
	mov	QWORD PTR 8[rbx], rax
	jmp	.L5506
.L4886:
	call	fb_TRIM@PLT
	xor	r8d, r8d
	or	rcx, -1
	lea	rdi, 8[rbx]
	mov	rdx, rax
	or	rsi, -1
	call	fb_StrAssign@PLT
	add	QWORD PTR 8[r15], 3
	mov	esi, 6
	mov	rdi, r15
	call	CONSUME
	mov	rdi, r15
	call	EXPRESSION
	mov	esi, 6
	mov	rdi, r15
	mov	QWORD PTR 32[rbx], rax
	call	CONSUME
	mov	rdi, r15
	call	EXPRESSION
	mov	QWORD PTR 40[rbx], rax
	jmp	.L5506
.L5630:
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 5
	mov	rdx, r14
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L5631
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 5
	mov	rdx, r13
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L5632
.L4918:
	mov	QWORD PTR 8[rbx], 2
	jmp	.L5493
.L4901:
	mov	rdx, QWORD PTR 16[rdx]
	sal	rax, 5
	lea	rdi, -32[rdx+rax]
	jmp	.L4902
.L4900:
	mov	rbx, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 5
	mov	rdx, rbp
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L4905
	or	rsi, -1
	mov	ecx, 5
	mov	rdx, r14
	mov	rdi, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L5633
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 5
	mov	rdx, r13
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L5634
.L4909:
	mov	esi, 35
	lea	rdi, .LC378[rip]
.L5510:
.L4908:
.L4914:
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	jmp	.L5518
.L5632:
.L4919:
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 10
	lea	rdx, .LC265[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L4918
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 7
	lea	rdx, .LC266[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L5635
.L4921:
	mov	QWORD PTR 8[rbx], 3
	jmp	.L5506
.L5631:
.L4916:
	mov	QWORD PTR 8[rbx], 1
	mov	esi, 6
	mov	rdi, r15
	call	CONSUME
	jmp	.L4977
.L5601:
	add	QWORD PTR 8[r15], 1
	mov	esi, 1
	mov	edi, 24
	call	calloc@PLT
	mov	QWORD PTR [rax], 10
	mov	rbx, rax
	jmp	.L5501
.L5600:
	mov	rax, QWORD PTR 8[r15]
	mov	esi, 1
	mov	edi, 8
	lea	r12, 1[rax]
	mov	QWORD PTR 8[r15], r12
	call	calloc@PLT
	mov	rdx, QWORD PTR [r15]
	mov	QWORD PTR [rax], 9
	mov	rbx, rax
	xor	eax, eax
	test	r12, r12
	cmovs	r12, rax
	mov	rax, QWORD PTR [rdx]
	cmp	r12, rax
	jge	.L4682
	mov	rdi, QWORD PTR 16[rdx]
	sal	r12, 5
	add	rdi, r12
.L4683:
	cmp	QWORD PTR 24[rdi], 0
	jne	.L5506
	call	ISRESERVEDWORD
	test	al, al
	je	.L5521
	jmp	.L5506
.L4656:
.L4659:
	mov	r14, QWORD PTR 16[rsp]
	mov	rdx, r12
	or	rsi, -1
	mov	rdi, r14
	call	fb_StrCompare@PLT
	mov	esi, 1
	mov	edi, 8
	neg	eax
	sbb	rax, rax
	add	rax, 2
	add	QWORD PTR 8[r15], rax
	call	calloc@PLT
	mov	rdi, r14
	mov	QWORD PTR [rax], 46
	mov	rbx, rax
	call	fb_StrDelete@PLT
	jmp	.L4243
.L5595:
	mov	rax, QWORD PTR 8[r15]
	mov	rcx, QWORD PTR [r15]
	mov	edx, 0
	add	rax, 1
	mov	rdi, QWORD PTR 16[rcx]
	cmovs	rax, rdx
	mov	rdx, QWORD PTR [rcx]
	cmp	rax, rdx
	jge	.L4654
	sal	rax, 5
	add	rdi, rax
.L4655:
	call	fb_TRIM@PLT
	xor	esi, esi
	mov	rdi, rax
	call	fb_StrLcase2@PLT
	or	rsi, -1
	mov	ecx, 7
	mov	rdx, r14
	mov	rdi, rax
	call	fb_StrCompare@PLT
	cmp	eax, 1
	sbb	rbx, rbx
	jmp	.L4633
.L4682:
	mov	rdx, QWORD PTR 16[rdx]
	sal	rax, 5
	lea	rdi, -32[rdx+rax]
	jmp	.L4683
.L4654:
	sal	rdx, 5
	lea	rdi, -32[rdi+rdx]
	jmp	.L4655
.L4625:
.L4629:
	mov	r14, QWORD PTR 16[rsp]
	mov	ecx, 6
	lea	rdx, .LC224[rip]
	or	rsi, -1
	mov	rdi, r14
	call	fb_StrCompare@PLT
	mov	esi, 1
	mov	edi, 8
	cmp	eax, 1
	sbb	rax, rax
	add	rax, 2
	add	QWORD PTR 8[r15], rax
	call	calloc@PLT
	mov	rdi, r14
	mov	QWORD PTR [rax], 14
	mov	rbx, rax
	call	fb_StrDelete@PLT
	jmp	.L4243
.L5590:
	add	QWORD PTR 8[r15], 1
	mov	esi, 1
	mov	edi, 16
	call	calloc@PLT
	movdqa	xmm0, XMMWORD PTR .LC357[rip]
	mov	rdi, QWORD PTR 16[rsp]
	mov	rbx, rax
	movups	XMMWORD PTR [rax], xmm0
	call	fb_StrDelete@PLT
	jmp	.L4243
.L4706:
.L4707:
	mov	rdx, QWORD PTR 16[rdx]
	sal	rax, 5
	lea	rax, -32[rdx+rax]
	jmp	.L4967
.L4623:
	sal	rdx, 5
	lea	rdi, -32[rdi+rdx]
	jmp	.L4624
.L4898:
	mov	rcx, QWORD PTR 16[rdx]
	sal	rax, 5
	lea	rax, -32[rcx+rax]
	jmp	.L4899
.L4891:
.L4894:
.L5629:
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 4
	lea	rdx, .LC268[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L4895
.L4933:
	mov	r14, QWORD PTR 16[rsp]
	lea	r13, .LC275[rip]
	or	rsi, -1
	mov	ecx, 4
	mov	rdx, r13
	mov	rdi, r14
	call	fb_StrCompare@PLT
	lea	rdx, .LC276[rip]
	or	rsi, -1
	mov	rdi, r14
	mov	ecx, 6
	mov	ebx, eax
	call	fb_StrCompare@PLT
	cmp	ebx, 1
	mov	edx, eax
	sbb	eax, eax
	cmp	edx, 1
	sbb	edx, edx
	or	eax, edx
	jne	.L5636
	mov	rbp, QWORD PTR 16[rsp]
	lea	r14, .LC281[rip]
	or	rsi, -1
	mov	ecx, 8
	mov	rdx, r14
	lea	r13, .LC282[rip]
	mov	rdi, rbp
	call	fb_StrCompare@PLT
	or	rsi, -1
	mov	rdi, rbp
	mov	rdx, r13
	mov	ecx, 7
	mov	QWORD PTR 16[rsp], rbp
	mov	ebx, eax
	lea	rbp, .LC283[rip]
	call	fb_StrCompare@PLT
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	rdx, rbp
	mov	ecx, 5
	mov	DWORD PTR 24[rsp], eax
	call	fb_StrCompare@PLT
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC284[rip]
	mov	DWORD PTR 32[rsp], eax
	call	fb_StrCompare@PLT
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC292[rip]
	mov	DWORD PTR 40[rsp], eax
	call	fb_StrCompare@PLT
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	rdx, r12
	mov	ecx, 4
	mov	DWORD PTR 48[rsp], eax
	call	fb_StrCompare@PLT
	mov	rdi, QWORD PTR 16[rsp]
	mov	ecx, 4
	lea	rdx, .LC291[rip]
	or	rsi, -1
	mov	DWORD PTR 56[rsp], eax
	call	fb_StrCompare@PLT
	cmp	ebx, 1
	mov	edx, eax
	sbb	eax, eax
	cmp	DWORD PTR 24[rsp], 1
	sbb	ecx, ecx
	or	eax, ecx
	cmp	DWORD PTR 32[rsp], 1
	sbb	ecx, ecx
	or	eax, ecx
	cmp	DWORD PTR 40[rsp], 1
	sbb	ecx, ecx
	or	eax, ecx
	cmp	DWORD PTR 48[rsp], 1
	sbb	ecx, ecx
	or	eax, ecx
	cmp	DWORD PTR 56[rsp], 1
	sbb	ecx, ecx
	or	eax, ecx
	cmp	edx, 1
	sbb	edx, edx
	or	eax, edx
	jne	.L5637
	mov	r14, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC288[rip]
	lea	rbx, .LC285[rip]
	mov	rdi, r14
	call	fb_StrCompare@PLT
	or	rsi, -1
	mov	rdi, r14
	mov	ecx, 5
	lea	rdx, .LC289[rip]
	mov	DWORD PTR 24[rsp], eax
	call	fb_StrCompare@PLT
	or	rsi, -1
	mov	rdi, r14
	mov	ecx, 6
	lea	rdx, .LC290[rip]
	mov	r13d, eax
	call	fb_StrCompare@PLT
	or	rsi, -1
	mov	rdi, r14
	mov	rdx, rbx
	mov	ecx, 6
	mov	QWORD PTR 16[rsp], r14
	mov	r12d, eax
	lea	r14, .LC293[rip]
	call	fb_StrCompare@PLT
	mov	rdi, QWORD PTR 16[rsp]
	mov	rdx, r14
	or	rsi, -1
	mov	ecx, 7
	mov	ebp, eax
	call	fb_StrCompare@PLT
	cmp	DWORD PTR 24[rsp], 1
	mov	edx, eax
	sbb	eax, eax
	cmp	r13d, 1
	sbb	ecx, ecx
	or	eax, ecx
	cmp	r12d, 1
	sbb	ecx, ecx
	or	eax, ecx
	cmp	ebp, 1
	sbb	ecx, ecx
	or	eax, ecx
	cmp	edx, 1
	sbb	edx, edx
	or	eax, edx
	je	.L5638
	add	QWORD PTR 8[r15], 1
	mov	rbp, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	rdx, rbx
	mov	ecx, 6
	mov	rdi, rbp
	call	fb_StrCompare@PLT
	mov	esi, 1
	mov	edi, 16
	test	eax, eax
	je	.L4964
.L4965:
	call	calloc@PLT
	mov	ecx, 7
	mov	rdx, r14
	mov	rdi, rbp
	or	rsi, -1
	mov	rbx, rax
	call	fb_StrCompare@PLT
	mov	rcx, QWORD PTR [r15]
	cmp	eax, 1
	sbb	rax, rax
	xor	edx, edx
	and	eax, 20
	add	rax, 19
	mov	QWORD PTR [rbx], rax
	mov	rax, QWORD PTR 8[r15]
	test	rax, rax
	cmovs	rax, rdx
	mov	rdx, QWORD PTR [rcx]
	cmp	rax, rdx
	jge	.L4966
	sal	rax, 5
	add	rax, QWORD PTR 16[rcx]
	jmp	.L4967
.L4884:
	sal	rsi, 5
	lea	rax, -32[rcx+rsi]
	jmp	.L4885
.L4882:
	mov	rax, rsi
	sal	rax, 5
	lea	rdx, -32[rcx+rax]
	jmp	.L4883
.L4966:
	mov	rax, QWORD PTR 16[rcx]
	sal	rdx, 5
	lea	rax, -32[rax+rdx]
	jmp	.L4967
.L4964:
	call	calloc@PLT
	mov	QWORD PTR [rax], 27
	mov	rbx, rax
	jmp	.L5501
.L5638:
	mov	r12, QWORD PTR 16[rsp]
	lea	rbp, .LC279[rip]
	or	rsi, -1
	mov	ecx, 7
	mov	rdx, rbp
	lea	r14, .LC280[rip]
	lea	r13, .LC277[rip]
	mov	rdi, r12
	call	fb_StrCompare@PLT
	or	rsi, -1
	mov	rdi, r12
	mov	rdx, r14
	mov	ecx, 3
	mov	ebx, eax
	call	fb_StrCompare@PLT
	or	rsi, -1
	mov	rdi, r12
	mov	rdx, r13
	mov	ecx, 6
	mov	DWORD PTR 24[rsp], eax
	call	fb_StrCompare@PLT
	or	rsi, -1
	mov	rdi, r12
	mov	ecx, 7
	lea	rdx, .LC278[rip]
	mov	DWORD PTR 32[rsp], eax
	call	fb_StrCompare@PLT
	or	rsi, -1
	mov	rdi, r12
	mov	ecx, 6
	lea	rdx, .LC286[rip]
	mov	QWORD PTR 16[rsp], r12
	lea	r12, .LC287[rip]
	mov	DWORD PTR 40[rsp], eax
	call	fb_StrCompare@PLT
	mov	rdi, QWORD PTR 16[rsp]
	mov	rdx, r12
	or	rsi, -1
	mov	ecx, 10
	mov	DWORD PTR 48[rsp], eax
	call	fb_StrCompare@PLT
	cmp	ebx, 1
	mov	edx, eax
	sbb	eax, eax
	cmp	DWORD PTR 24[rsp], 1
	sbb	ecx, ecx
	or	eax, ecx
	cmp	DWORD PTR 32[rsp], 1
	sbb	ecx, ecx
	or	eax, ecx
	cmp	DWORD PTR 40[rsp], 1
	sbb	ecx, ecx
	or	eax, ecx
	cmp	DWORD PTR 48[rsp], 1
	sbb	ecx, ecx
	or	eax, ecx
	cmp	edx, 1
	sbb	edx, edx
	or	eax, edx
	jne	.L5639
.L4968:
	mov	rbp, QWORD PTR 16[rsp]
	lea	r13, .LC383[rip]
	or	rsi, -1
	mov	ecx, 6
	mov	rdx, r13
	lea	r12, .LC384[rip]
	mov	rdi, rbp
	call	fb_StrCompare@PLT
	or	rsi, -1
	mov	rdx, r12
	mov	rdi, rbp
	mov	ecx, 5
	mov	r14d, eax
	call	fb_StrCompare@PLT
	mov	ecx, 7
	or	rsi, -1
	mov	rdi, rbp
	lea	rdx, .LC385[rip]
	mov	ebx, eax
	call	fb_StrCompare@PLT
	cmp	r14d, 1
	mov	edx, eax
	sbb	eax, eax
	cmp	ebx, 1
	sbb	ecx, ecx
	or	eax, ecx
	cmp	edx, 1
	sbb	edx, edx
	or	eax, edx
	jne	.L5640
.L4969:
	mov	r14, QWORD PTR 16[rsp]
	lea	r12, .LC305[rip]
	or	rsi, -1
	mov	ecx, 5
	mov	rdx, r12
	mov	rdi, r14
	call	fb_StrCompare@PLT
	mov	rdi, r14
	mov	ebx, eax
	call	ISRESERVEDWORD
	test	al, al
	je	.L4993
.L4994:
	cmp	ebx, 1
	mov	rax, QWORD PTR 8[rsp]
	sbb	r13, r13
	or	r13, rax
	je	.L5641
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 5
	mov	rdx, r12
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L5021
	add	QWORD PTR 8[r15], 1
.L5021:
	mov	rax, QWORD PTR 8[r15]
	mov	rcx, QWORD PTR [r15]
	xor	edx, edx
	test	rax, rax
	mov	rdi, QWORD PTR 16[rcx]
	cmovs	rax, rdx
	mov	rdx, QWORD PTR [rcx]
	cmp	rax, rdx
	jge	.L5022
	sal	rax, 5
	add	rdi, rax
.L5023:
	cmp	QWORD PTR 24[rdi], 0
	jne	.L5024
	call	fb_TRIM@PLT
	xor	esi, esi
	lea	r12, 256[rsp]
	mov	rdi, rax
	call	fb_StrLcase2@PLT
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdx, rax
	mov	rdi, r12
	call	fb_StrInit@PLT
	add	QWORD PTR 8[r15], 1
	mov	esi, 1
	mov	edi, 168
	call	calloc@PLT
	or	rsi, -1
	xor	r8d, r8d
	or	rcx, -1
	mov	QWORD PTR [rax], 58
	lea	rdi, 8[rax]
	mov	rdx, r12
	mov	rbx, rax
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR 8[r15]
	mov	rax, QWORD PTR [r15]
	xor	edx, edx
	test	rdi, rdi
	mov	rsi, QWORD PTR [rax]
	cmovns	rdx, rdi
	cmp	rdx, rsi
	jge	.L5025
	mov	rcx, QWORD PTR 16[rax]
	mov	rsi, rdx
	xor	r13d, r13d
	sal	rsi, 5
	cmp	QWORD PTR 24[rcx+rsi], 4
	je	.L5027
.L5026:
	sal	rdx, 5
	add	rcx, rdx
.L5029:
	mov	rdx, QWORD PTR 24[rcx]
	test	r13b, 1
	jne	.L5642
	mov	rcx, rdx
	and	rcx, -3
	cmp	rcx, 8
	je	.L5504
	cmp	rdx, 12
	je	.L5504
.L5035:
.L5042:
	cmp	QWORD PTR 32[rbx], 15
	jg	.L5038
	mov	rdi, r15
	call	EXPRESSION
	mov	rdx, QWORD PTR 32[rbx]
	mov	QWORD PTR 40[rbx+rdx*8], rax
	mov	rax, QWORD PTR [r15]
	add	QWORD PTR 32[rbx], 1
.L5037:
.L5038:
	mov	rcx, QWORD PTR 8[r15]
	xor	edx, edx
	mov	rdi, QWORD PTR [rax]
	mov	rsi, QWORD PTR 16[rax]
	test	rcx, rcx
	cmovns	rdx, rcx
	cmp	rdx, rdi
	jge	.L5039
	sal	rdx, 5
	add	rdx, rsi
.L5040:
	cmp	QWORD PTR 24[rdx], 6
	je	.L5643
	test	r13b, r13b
	je	.L5504
.L5043:
	mov	esi, 5
	mov	rdi, r15
	call	CONSUME
	jmp	.L5504
.L5642:
	cmp	rdx, 5
	jne	.L5042
	jmp	.L5043
.L5025:
	mov	rcx, QWORD PTR 16[rax]
	mov	rdx, rsi
	xor	r13d, r13d
	sal	rdx, 5
	cmp	QWORD PTR -8[rcx+rdx], 4
	jne	.L5028
.L5027:
	lea	rcx, 1[rdi]
	xor	edx, edx
	mov	r13d, 1
	test	rcx, rcx
	mov	QWORD PTR 8[r15], rcx
	mov	rsi, QWORD PTR [rax]
	cmovns	rdx, rcx
	mov	rcx, QWORD PTR 16[rax]
	cmp	rdx, rsi
	jl	.L5026
.L5028:
	sal	rsi, 5
	lea	rcx, -32[rcx+rsi]
	jmp	.L5029
.L5639:
	add	QWORD PTR 8[r15], 1
	mov	esi, 1
	mov	edi, 96
	call	calloc@PLT
	mov	rdx, rbp
	mov	rbp, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 7
	mov	rbx, rax
	mov	rdi, rbp
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L4971
.L4972:
	or	rsi, -1
	mov	ecx, 3
	mov	rdx, r14
	mov	rdi, rbp
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L5644
.L4971:
	mov	rdx, QWORD PTR 8[r15]
	mov	rsi, QWORD PTR [r15]
	xor	eax, eax
	mov	QWORD PTR [rbx], 40
	test	rdx, rdx
	mov	rcx, QWORD PTR [rsi]
	cmovns	rax, rdx
	cmp	rax, rcx
	jge	.L4975
	sal	rax, 5
	add	rax, QWORD PTR 16[rsi]
.L4976:
	cmp	QWORD PTR 24[rax], 4
	jne	.L4977
	add	rdx, 1
	mov	rdi, r15
	mov	QWORD PTR 8[r15], rdx
	call	EXPRESSION
	mov	esi, 6
	mov	rdi, r15
	mov	QWORD PTR 64[rbx], rax
	call	CONSUME
	mov	rdi, r15
	call	EXPRESSION
	mov	esi, 5
	mov	rdi, r15
	mov	QWORD PTR 72[rbx], rax
	call	CONSUME
	jmp	.L5506
.L5022:
	sal	rdx, 5
	lea	rdi, -32[rdi+rdx]
	jmp	.L5023
.L5633:
.L4907:
	mov	esi, 35
	lea	rdi, .LC377[rip]
	jmp	.L5510
.L4905:
	mov	esi, 35
	lea	rdi, .LC376[rip]
	jmp	.L5510
.L5634:
.L4910:
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 10
	lea	rdx, .LC265[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L4909
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 7
	lea	rdx, .LC266[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L5645
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC267[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L5518
.L4913:
	mov	esi, 36
	lea	rdi, .LC380[rip]
	jmp	.L5510
.L5635:
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC267[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L5506
.L4923:
	mov	QWORD PTR 8[rbx], 4
	mov	esi, 6
	mov	rdi, r15
	call	CONSUME
	mov	rax, QWORD PTR 8[r15]
	mov	rcx, QWORD PTR [r15]
	xor	edx, edx
	test	rax, rax
	cmovs	rax, rdx
	mov	rdx, QWORD PTR [rcx]
	cmp	rax, rdx
	jge	.L4924
	sal	rax, 5
	add	rax, QWORD PTR 16[rcx]
	mov	rdi, rax
.L4925:
	cmp	QWORD PTR 24[rdi], 0
	jne	.L4926
	call	fb_TRIM@PLT
	lea	rdi, 40[rbx]
	mov	rdx, rax
	jmp	.L5538
.L5645:
.L4912:
	mov	esi, 37
	lea	rdi, .LC379[rip]
	jmp	.L5510
.L4926:
	mov	esi, 42
	lea	rdi, .LC381[rip]
	jmp	.L5483
.L4924:
	mov	rax, QWORD PTR 16[rcx]
	sal	rdx, 5
	lea	rdi, -32[rax+rdx]
	jmp	.L4925
.L5636:
.L4947:
	add	QWORD PTR 8[r15], 1
	mov	esi, 1
	mov	edi, 8
	call	calloc@PLT
	mov	r14, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	rdx, r13
	mov	ecx, 4
	mov	rbx, rax
	mov	rdi, r14
	call	fb_StrCompare@PLT
	mov	rdi, r14
	neg	eax
	sbb	rax, rax
	add	rax, 62
	mov	QWORD PTR [rbx], rax
	call	fb_StrDelete@PLT
	jmp	.L4243
.L4917:
.L4929:
.L4930:
.L4895:
	mov	rax, QWORD PTR 8[r15]
	mov	rcx, QWORD PTR [r15]
	mov	edx, 0
	add	rax, 1
	mov	rdi, QWORD PTR 16[rcx]
	cmovs	rax, rdx
	mov	rdx, QWORD PTR [rcx]
	cmp	rax, rdx
	jge	.L4931
	sal	rax, 5
	add	rdi, rax
.L4932:
	call	fb_TRIM@PLT
	xor	esi, esi
	mov	rdi, rax
	call	fb_StrLcase2@PLT
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC237[rip]
	mov	rdi, rax
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L4933
	mov	rax, QWORD PTR 8[r15]
	mov	r13, QWORD PTR [r15]
	lea	r12, 2[rax]
	xor	eax, eax
	test	r12, r12
	mov	QWORD PTR 8[r15], r12
	cmovs	r12, rax
	mov	rax, QWORD PTR 0[r13]
	cmp	r12, rax
	jge	.L4934
	mov	rax, r12
	sal	rax, 5
	add	rax, QWORD PTR 16[r13]
.L4935:
	cmp	QWORD PTR 24[rax], 0
	jne	.L4936
	mov	esi, 1
	mov	edi, 40
	call	calloc@PLT
	mov	QWORD PTR [rax], 48
	mov	rbx, rax
	mov	rax, QWORD PTR 0[r13]
	cmp	r12, rax
	jge	.L4937
	mov	rdi, r12
	sal	rdi, 5
	add	rdi, QWORD PTR 16[r13]
.L4938:
	call	fb_TRIM@PLT
	or	rcx, -1
	or	rsi, -1
	xor	r8d, r8d
	mov	rdx, rax
	lea	rdi, 8[rbx]
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR 8[r15]
	mov	rcx, QWORD PTR [r15]
	xor	eax, eax
	lea	rsi, 1[rdi]
	test	rsi, rsi
	mov	QWORD PTR 8[r15], rsi
	mov	rdx, QWORD PTR [rcx]
	cmovns	rax, rsi
	cmp	rax, rdx
	jge	.L4939
	mov	r8, QWORD PTR 16[rcx]
	mov	rdx, rax
	sal	rdx, 5
	cmp	QWORD PTR 24[r8+rdx], 4
	je	.L4941
.L4940:
	sal	rax, 5
	add	rax, QWORD PTR 16[rcx]
.L4943:
	cmp	QWORD PTR 24[rax], 6
	jne	.L5506
.L4944:
	lea	rax, 1[rsi]
	mov	rdi, r15
	mov	QWORD PTR 8[r15], rax
	call	EXPRESSION
	mov	QWORD PTR 32[rbx], rax
	jmp	.L5506
.L5637:
	add	QWORD PTR 8[r15], 1
	mov	esi, 1
	mov	edi, 8
	call	calloc@PLT
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	rdx, r14
	mov	ecx, 8
	mov	rbx, rax
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L5646
.L4950:
	mov	QWORD PTR [rbx], 17
	jmp	.L5506
.L5644:
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 6
	mov	rdx, r13
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L5647
.L4973:
	mov	QWORD PTR [rbx], 41
.L5532:
	mov	rdi, r15
	call	EXPRESSION
	mov	rdx, QWORD PTR 8[r15]
	mov	rsi, QWORD PTR [r15]
	mov	QWORD PTR 64[rbx], rax
	xor	eax, eax
	test	rdx, rdx
	mov	rcx, QWORD PTR [rsi]
	cmovns	rax, rdx
	cmp	rax, rcx
	jge	.L4986
	sal	rax, 5
	add	rax, QWORD PTR 16[rsi]
.L4987:
	cmp	QWORD PTR 24[rax], 6
	jne	.L5506
.L4978:
.L4988:
.L4989:
	add	rdx, 1
	mov	rdi, r15
	mov	QWORD PTR 8[r15], rdx
	call	EXPRESSION
	mov	QWORD PTR 72[rbx], rax
	jmp	.L5506
.L5646:
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 7
	mov	rdx, r13
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L5648
.L4952:
	mov	QWORD PTR [rbx], 18
	jmp	.L5506
.L4986:
	mov	rax, QWORD PTR 16[rsi]
	sal	rcx, 5
	lea	rax, -32[rax+rcx]
	jmp	.L4987
.L5024:
	mov	esi, 17
	lea	rdi, .LC390[rip]
	xor	ebx, ebx
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	rdi, QWORD PTR 16[rsp]
	call	fb_StrDelete@PLT
	jmp	.L4243
.L5643:
	add	rcx, 1
	mov	QWORD PTR 8[r15], rcx
	jmp	.L5042
.L5039:
	sal	rdi, 5
	lea	rdx, -32[rsi+rdi]
	jmp	.L5040
.L4993:
	mov	rdx, QWORD PTR 8[r15]
	xor	eax, eax
	lea	rcx, 1[rdx]
	test	rcx, rcx
	cmovs	rcx, rax
	mov	rax, QWORD PTR [r15]
	mov	rsi, QWORD PTR [rax]
	mov	rdi, QWORD PTR 16[rax]
	cmp	rcx, rsi
	jge	.L5008
	sal	rcx, 5
	add	rdi, rcx
.L5009:
	mov	rcx, QWORD PTR 24[rdi]
	cmp	rcx, 9
	je	.L4994
	lea	rsi, -15[rcx]
	cmp	rsi, 1
	jbe	.L4994
	cmp	rcx, 3
	je	.L5011
.L5014:
	mov	ecx, 0
	add	rdx, 1
	cmovs	rdx, rcx
	mov	rcx, QWORD PTR [rax]
	mov	rax, QWORD PTR 16[rax]
	cmp	rdx, rcx
	jge	.L5649
	sal	rdx, 5
	add	rax, rdx
.L5015:
	cmp	QWORD PTR 24[rax], 4
	setne	al
	movzx	eax, al
	neg	rax
	mov	QWORD PTR 8[rsp], rax
	jmp	.L4994
.L5640:
	mov	rax, QWORD PTR 8[r15]
	mov	rsi, QWORD PTR [r15]
	xor	ecx, ecx
	lea	rdx, 1[rax]
	mov	rdi, QWORD PTR [rsi]
	test	rdx, rdx
	cmovs	rdx, rcx
	mov	rcx, QWORD PTR 16[rsi]
	cmp	rdx, rdi
	jge	.L4990
	sal	rdx, 5
	add	rdx, rcx
.L4991:
	cmp	QWORD PTR 24[rdx], 4
	jne	.L4969
	add	rax, 2
	mov	edx, 0
	mov	QWORD PTR 8[r15], rax
	cmovs	rax, rdx
	mov	rdx, QWORD PTR [rsi]
	cmp	rax, rdx
	jge	.L4995
	sal	rax, 5
	add	rax, QWORD PTR 16[rsi]
.L4996:
	cmp	QWORD PTR 24[rax], 0
	jne	.L4997
	mov	esi, 1
	mov	edi, 64
	call	calloc@PLT
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	rdx, r13
	mov	QWORD PTR [rax], 53
	mov	ecx, 6
	mov	rbx, rax
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L4998
	mov	eax, 1
.L4999:
	mov	QWORD PTR 8[rbx], rax
	mov	rax, QWORD PTR 8[r15]
	xor	edx, edx
	mov	rcx, QWORD PTR [r15]
	test	rax, rax
	cmovs	rax, rdx
	mov	rdx, QWORD PTR [rcx]
	cmp	rax, rdx
	jge	.L5000
	sal	rax, 5
	add	rax, QWORD PTR 16[rcx]
	mov	rdi, rax
.L5001:
	call	fb_TRIM@PLT
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdx, rax
	lea	rdi, 16[rbx]
	call	fb_StrAssign@PLT
	add	QWORD PTR 8[r15], 1
	mov	esi, 6
	mov	rdi, r15
	call	CONSUME
	mov	rdi, r15
	call	EXPRESSION
	cmp	QWORD PTR 8[rbx], 2
	mov	QWORD PTR 40[rbx], rax
	je	.L5650
.L5002:
	mov	esi, 5
	mov	rdi, r15
	call	CONSUME
	mov	rdx, QWORD PTR 8[r15]
	mov	rsi, QWORD PTR [r15]
	xor	eax, eax
	test	rdx, rdx
	mov	rcx, QWORD PTR [rsi]
	cmovns	rax, rdx
	cmp	rax, rcx
	jge	.L5005
	sal	rax, 5
	add	rax, QWORD PTR 16[rsi]
.L5006:
	cmp	QWORD PTR 24[rax], 9
	je	.L5007
	mov	esi, 19
	lea	rdi, .LC388[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	r14, QWORD PTR 16[rsp]
	xor	esi, esi
	mov	rdi, r14
	call	fb_StrUcase2@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	esi, 5
	lea	rdi, .LC389[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	rdi, rbx
	call	FREESTMT_
	mov	rdi, r14
	call	fb_StrDelete@PLT
	jmp	.L5049
.L5649:
	sal	rcx, 5
	lea	rax, -32[rax+rcx]
	jmp	.L5015
.L5007:
	add	rdx, 1
	mov	rdi, r15
	mov	QWORD PTR 8[r15], rdx
	call	EXPRESSION
	mov	rdi, QWORD PTR 16[rsp]
	mov	QWORD PTR 56[rbx], rax
	call	fb_StrDelete@PLT
	jmp	.L4243
.L5005:
	mov	rax, QWORD PTR 16[rsi]
	sal	rcx, 5
	lea	rax, -32[rax+rcx]
	jmp	.L5006
.L5650:
	mov	rdx, QWORD PTR 8[r15]
	mov	rcx, QWORD PTR [r15]
	xor	eax, eax
	test	rdx, rdx
	mov	rsi, QWORD PTR [rcx]
	mov	rcx, QWORD PTR 16[rcx]
	cmovns	rax, rdx
	cmp	rax, rsi
	jge	.L5003
	sal	rax, 5
	add	rax, rcx
.L5004:
	cmp	QWORD PTR 24[rax], 6
	jne	.L5002
	add	rdx, 1
	mov	rdi, r15
	mov	QWORD PTR 8[r15], rdx
	call	EXPRESSION
	mov	QWORD PTR 48[rbx], rax
	jmp	.L5002
.L5000:
	mov	rax, QWORD PTR 16[rcx]
	sal	rdx, 5
	lea	rdi, -32[rax+rdx]
	jmp	.L5001
.L5003:
	sal	rsi, 5
	lea	rax, -32[rcx+rsi]
	jmp	.L5004
.L4998:
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 5
	mov	rdx, r12
	call	fb_StrCompare@PLT
	cmp	eax, 1
	sbb	rax, rax
	add	rax, 3
	jmp	.L4999
.L4997:
	mov	esi, 28
	lea	rdi, .LC386[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	rbx, QWORD PTR 16[rsp]
	xor	esi, esi
	mov	rdi, rbx
	call	fb_StrUcase2@PLT
	xor	edi, edi
	xor	edx, edx
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	esi, 11
	lea	rdi, .LC387[rip]
	call	fb_StrAllocTempDescZEx@PLT
	jmp	.L5516
.L4995:
	mov	rax, QWORD PTR 16[rsi]
	sal	rdx, 5
	lea	rax, -32[rax+rdx]
	jmp	.L4996
.L4990:
	sal	rdi, 5
	lea	rdx, -32[rcx+rdi]
	jmp	.L4991
.L5011:
	or	rsi, -1
	mov	ecx, 2
	lea	rdx, .LC40[rip]
	call	fb_StrCompare@PLT
	neg	eax
	sbb	eax, eax
	test	eax, eax
	je	.L4994
	mov	rdx, QWORD PTR 8[r15]
	mov	rax, QWORD PTR [r15]
	jmp	.L5014
.L5008:
	sal	rsi, 5
	lea	rdi, -32[rdi+rsi]
	jmp	.L5009
.L5641:
	mov	rdi, QWORD PTR 16[rsp]
	lea	rbx, .LC239[rip]
	mov	ecx, 4
	or	rsi, -1
	mov	rdx, rbx
	call	fb_StrCompare@PLT
	mov	rcx, QWORD PTR [r15]
	mov	edx, 0
	mov	r12d, eax
	mov	rax, QWORD PTR 8[r15]
	add	rax, 1
	cmovs	rax, rdx
	mov	rdx, QWORD PTR [rcx]
	cmp	rax, rdx
	jge	.L5017
	sal	rax, 5
	add	rax, QWORD PTR 16[rcx]
	mov	r14, rax
.L5018:
	cmp	QWORD PTR 24[r14], 3
	jne	.L5019
.L5036:
	or	rsi, -1
	mov	ecx, 2
	lea	rdx, .LC40[rip]
	mov	rdi, r14
	call	fb_StrCompare@PLT
	cmp	eax, 1
	sbb	r13, r13
.L5019:
	mov	rdx, QWORD PTR 24[r14]
	xor	eax, eax
	cmp	rdx, 9
	sete	al
	xor	ecx, ecx
	neg	eax
	cmp	rdx, 15
	sete	cl
	neg	ecx
	or	eax, ecx
	cmp	r12d, 1
	sbb	ecx, ecx
	or	eax, ecx
	xor	ecx, ecx
	cmp	rdx, 16
	sete	cl
	neg	ecx
	or	eax, ecx
	cmp	rdx, 4
	sete	dl
	movzx	edx, dl
	neg	edx
	or	eax, edx
	cdqe
	or	rax, r13
	je	.L5518
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 4
	mov	rdx, rbx
	call	fb_StrCompare@PLT
	test	eax, eax
	mov	rax, QWORD PTR 8[r15]
	jne	.L5051
	mov	rcx, QWORD PTR [r15]
	add	rax, 1
	mov	edx, 0
	mov	QWORD PTR 8[r15], rax
	cmovs	rax, rdx
	mov	rdx, QWORD PTR [rcx]
	cmp	rax, rdx
	jge	.L5045
	mov	rsi, QWORD PTR 16[rcx]
	mov	rdx, rax
	sal	rdx, 5
	cmp	QWORD PTR 24[rsi+rdx], 0
	jne	.L5047
.L5046:
	sal	rax, 5
	add	rax, QWORD PTR 16[rcx]
	mov	rdi, rax
.L5052:
	call	fb_TRIM@PLT
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	lea	r13, 224[rsp]
	mov	rdx, rax
	mov	rdi, r13
	call	fb_StrInit@PLT
	mov	rdi, r13
	call	ISRESERVEDWORD
	mov	ebx, eax
	test	al, al
	jne	.L5053
	mov	rsi, QWORD PTR 8[r15]
	xor	eax, eax
	lea	rdx, 1[rsi]
	test	rdx, rdx
	mov	QWORD PTR 8[r15], rdx
	cmovs	rdx, rax
	mov	rax, QWORD PTR [r15]
	mov	rcx, QWORD PTR [rax]
	cmp	rdx, rcx
	jge	.L5054
	mov	rdi, QWORD PTR 16[rax]
	mov	rcx, rdx
	sal	rcx, 5
	cmp	QWORD PTR 24[rdi+rcx], 4
	je	.L5056
	xor	r12d, r12d
	xor	r14d, r14d
.L5055:
	sal	rdx, 5
	add	rdx, QWORD PTR 16[rax]
	cmp	QWORD PTR 24[rdx], 3
	mov	rdi, rdx
	je	.L5078
.L4576:
.L4294:
	mov	rdx, QWORD PTR 8[r15]
	xor	ecx, ecx
	test	rdx, rdx
	cmovs	rdx, rcx
.L5096:
	sal	rdx, 5
	add	rdx, QWORD PTR 16[rax]
	mov	rdi, rdx
.L5088:
	cmp	QWORD PTR 24[rdi], 16
	je	.L5089
	mov	esi, 1
	mov	edi, 80
	call	calloc@PLT
	or	rcx, -1
	or	rsi, -1
	xor	r8d, r8d
	mov	QWORD PTR [rax], 2
	mov	rdx, r13
	lea	rdi, 8[rax]
	mov	rbx, rax
	call	fb_StrAssign@PLT
	mov	rcx, QWORD PTR 8[r15]
	mov	rsi, QWORD PTR [r15]
	xor	eax, eax
	mov	QWORD PTR 32[rbx], r14
	test	rcx, rcx
	mov	QWORD PTR 40[rbx], r12
	mov	rdx, QWORD PTR [rsi]
	cmovns	rax, rcx
	cmp	rax, rdx
	jge	.L5090
	sal	rax, 5
	add	rax, QWORD PTR 16[rsi]
	mov	rdx, rax
.L5091:
	mov	rax, QWORD PTR 24[rdx]
	cmp	rax, 15
	je	.L5651
	cmp	rax, 9
	je	.L5094
	mov	esi, 24
	lea	rdi, .LC395[rip]
	jmp	.L5492
.L5017:
	mov	rax, QWORD PTR 16[rcx]
	sal	rdx, 5
	lea	r14, -32[rax+rdx]
	jmp	.L5018
.L4975:
	mov	rax, QWORD PTR 16[rsi]
	sal	rcx, 5
	lea	rax, -32[rax+rcx]
	jmp	.L4976
.L5094:
	add	rcx, 1
.L5095:
	mov	QWORD PTR 8[r15], rcx
	mov	rdi, r15
	call	EXPRESSION
	mov	rdi, r13
	mov	QWORD PTR 72[rbx], rax
	call	fb_StrDelete@PLT
	mov	rdi, QWORD PTR 16[rsp]
	call	fb_StrDelete@PLT
	jmp	.L4243
.L5651:
	or	rcx, -1
	lea	rdi, 48[rbx]
	xor	r8d, r8d
	or	rsi, -1
	call	fb_StrAssign@PLT
	mov	rax, QWORD PTR 8[r15]
	lea	rcx, 1[rax]
	jmp	.L5095
.L5090:
	mov	rax, QWORD PTR 16[rsi]
	sal	rdx, 5
	lea	rdx, -32[rax+rdx]
	jmp	.L5091
.L5089:
	mov	ecx, 3
	lea	rdx, .LC59[rip]
	or	rsi, -1
	call	fb_StrCompare@PLT
	add	QWORD PTR 8[r15], 1
	mov	esi, 1
	mov	edi, 64
	mov	ebp, eax
	call	calloc@PLT
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	QWORD PTR [rax], 36
	mov	rbx, rax
	lea	rdi, 8[rax]
	mov	rdx, r13
	call	fb_StrAssign@PLT
	mov	QWORD PTR 32[rbx], r14
	test	ebp, ebp
	mov	rdi, r13
	mov	QWORD PTR 40[rbx], r12
	sete	BYTE PTR 56[rbx]
	call	fb_StrDelete@PLT
	jmp	.L5506
.L5078:
	lea	rbp, .LC40[rip]
	or	rsi, -1
	mov	ecx, 2
	mov	rdx, rbp
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L5086
	mov	rax, QWORD PTR 8[r15]
	mov	rcx, QWORD PTR [r15]
	mov	edx, 0
	add	rax, 1
	mov	QWORD PTR 8[r15], rax
	cmovs	rax, rdx
	mov	rdx, QWORD PTR [rcx]
	cmp	rax, rdx
	jge	.L5081
	sal	rax, 5
	add	rax, QWORD PTR 16[rcx]
	mov	rdi, rax
.L5082:
	cmp	QWORD PTR 24[rdi], 0
	je	.L5652
	test	bl, bl
	jne	.L5084
	mov	esi, 27
	lea	rdi, .LC393[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	rsi, r13
	xor	edi, edi
	xor	edx, edx
	call	fb_PrintString@PLT
	mov	esi, 2
	lea	rdi, .LC394[rip]
.L5513:
.L5085:
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	jmp	.L5495
.L5056:
	add	rsi, 2
	mov	rdi, r13
	mov	QWORD PTR 8[r15], rsi
	call	PROCFIND_
	test	rax, rax
	js	.L5653
	mov	rsi, QWORD PTR 8[r15]
	mov	rcx, QWORD PTR [r15]
	xor	eax, eax
	test	rsi, rsi
	mov	rdx, QWORD PTR [rcx]
	mov	rdi, QWORD PTR 16[rcx]
	cmovns	rax, rsi
	cmp	rax, rdx
	jge	.L5061
	mov	rdx, rax
	sal	rdx, 5
	cmp	QWORD PTR 24[rdi+rdx], 5
	jne	.L5063
.L5062:
	sal	rax, 5
	add	rax, QWORD PTR 16[rcx]
.L5065:
	cmp	QWORD PTR 24[rax], 5
	je	.L5066
	mov	rdi, r15
	call	EXPRESSION
	mov	rdx, QWORD PTR 8[r15]
	mov	rsi, QWORD PTR [r15]
	mov	r14, rax
	xor	eax, eax
	test	rdx, rdx
	mov	rcx, QWORD PTR [rsi]
	cmovns	rax, rdx
	cmp	rax, rcx
	jge	.L5654
	sal	rax, 5
	add	rax, QWORD PTR 16[rsi]
.L5075:
	xor	r12d, r12d
	cmp	QWORD PTR 24[rax], 6
	jne	.L5076
	add	rdx, 1
	mov	rdi, r15
	mov	QWORD PTR 8[r15], rdx
	call	EXPRESSION
	mov	r12, rax
.L5076:
	mov	esi, 5
	mov	rdi, r15
	mov	ebx, 1
	call	CONSUME
	mov	rdx, QWORD PTR 8[r15]
	xor	eax, eax
	test	rdx, rdx
	cmovs	rdx, rax
	mov	rax, QWORD PTR [r15]
	mov	rcx, QWORD PTR [rax]
	cmp	rdx, rcx
	jl	.L5055
.L5057:
	mov	rdx, QWORD PTR 16[rax]
	sal	rcx, 5
	lea	rdi, -32[rdx+rcx]
	cmp	QWORD PTR 24[rdi], 3
	je	.L5078
	mov	rcx, QWORD PTR [rax]
.L5087:
	mov	rax, QWORD PTR 16[rax]
	sal	rcx, 5
	lea	rdi, -32[rax+rcx]
	jmp	.L5088
.L5654:
	mov	rax, QWORD PTR 16[rsi]
	sal	rcx, 5
	lea	rax, -32[rax+rcx]
	jmp	.L5075
.L5066:
	lea	rax, 1[rsi]
	mov	edi, 168
	mov	esi, 1
	mov	QWORD PTR 8[r15], rax
	call	calloc@PLT
	xor	esi, esi
	mov	rdi, r13
	mov	QWORD PTR [rax], 58
	mov	rbx, rax
	call	fb_StrLcase2@PLT
	lea	rdi, 8[rbx]
	xor	r8d, r8d
	or	rcx, -1
	mov	rdx, rax
	or	rsi, -1
	call	fb_StrAssign@PLT
	mov	rdi, r13
	call	fb_StrDelete@PLT
	mov	rdi, QWORD PTR 16[rsp]
	call	fb_StrDelete@PLT
	jmp	.L4243
.L5063:
	mov	esi, 1
	mov	edi, 168
	call	calloc@PLT
	xor	esi, esi
	mov	rdi, r13
	mov	QWORD PTR [rax], 58
	mov	rbx, rax
	call	fb_StrLcase2@PLT
	lea	rdi, 8[rbx]
	xor	r8d, r8d
	or	rcx, -1
	mov	rdx, rax
	or	rsi, -1
	call	fb_StrAssign@PLT
.L5069:
	cmp	QWORD PTR 32[rbx], 15
	jg	.L5071
	mov	rdi, r15
	call	EXPRESSION
	mov	rdx, QWORD PTR 32[rbx]
	mov	QWORD PTR 40[rbx+rdx*8], rax
	add	QWORD PTR 32[rbx], 1
.L5070:
.L5071:
	mov	rdx, QWORD PTR 8[r15]
	mov	rcx, QWORD PTR [r15]
	xor	eax, eax
	test	rdx, rdx
	mov	rsi, QWORD PTR [rcx]
	mov	rcx, QWORD PTR 16[rcx]
	cmovns	rax, rdx
	cmp	rax, rsi
	jge	.L5072
	sal	rax, 5
	add	rax, rcx
.L5073:
	cmp	QWORD PTR 24[rax], 6
	je	.L5074
	mov	rdi, r15
	mov	esi, 5
	call	CONSUME
	mov	rdi, r13
	call	fb_StrDelete@PLT
	jmp	.L5506
.L5061:
	mov	rax, rdx
	sal	rax, 5
	cmp	QWORD PTR -8[rdi+rax], 5
	jne	.L5063
.L5064:
	mov	rax, QWORD PTR 16[rcx]
	sal	rdx, 5
	lea	rax, -32[rax+rdx]
	jmp	.L5065
.L5074:
	add	rdx, 1
	mov	QWORD PTR 8[r15], rdx
	jmp	.L5069
.L5072:
	sal	rsi, 5
	lea	rax, -32[rcx+rsi]
	jmp	.L5073
.L5653:
	mov	rsi, QWORD PTR 8[r15]
	mov	rcx, QWORD PTR [r15]
	xor	eax, eax
	test	rsi, rsi
	mov	rdx, QWORD PTR [rcx]
	cmovns	rax, rsi
	cmp	rax, rdx
	jge	.L5064
	jmp	.L5062
.L5054:
	mov	rdi, QWORD PTR 16[rax]
	mov	rdx, rcx
	sal	rdx, 5
	cmp	QWORD PTR -8[rdi+rdx], 4
	je	.L5056
	xor	r12d, r12d
	xor	r14d, r14d
	jmp	.L5057
.L5084:
	mov	esi, 39
	lea	rdi, .LC310[rip]
	jmp	.L5513
.L5652:
	call	fb_TRIM@PLT
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	lea	rbx, 256[rsp]
	mov	rdx, rax
	mov	rdi, rbx
	call	fb_StrInit@PLT
	add	QWORD PTR 8[r15], 1
	xor	r8d, r8d
	mov	rdx, rbp
	mov	ecx, 2
	or	rsi, -1
	mov	rdi, r13
	call	fb_StrConcatAssign@PLT
	mov	rdi, r13
	xor	r8d, r8d
	or	rcx, -1
	mov	rdx, rbx
	or	rsi, -1
	call	fb_StrConcatAssign@PLT
	mov	rdi, rbx
	call	fb_StrDelete@PLT
.L5080:
.L5086:
	mov	rdx, QWORD PTR 8[r15]
	xor	eax, eax
	test	rdx, rdx
	cmovs	rdx, rax
	mov	rax, QWORD PTR [r15]
	mov	rcx, QWORD PTR [rax]
	cmp	rdx, rcx
	jge	.L5087
	jmp	.L5096
.L5081:
	mov	rax, QWORD PTR 16[rcx]
	sal	rdx, 5
	lea	rdi, -32[rax+rdx]
	jmp	.L5082
.L5053:
	mov	esi, 38
	lea	rdi, .LC392[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	edx, 1
	mov	rsi, r13
	xor	edi, edi
	call	fb_PrintString@PLT
	jmp	.L5495
.L5047:
	mov	esi, 27
	lea	rdi, .LC391[rip]
	jmp	.L5514
.L5045:
	mov	rsi, QWORD PTR 16[rcx]
	mov	rax, rdx
	sal	rax, 5
	cmp	QWORD PTR -8[rsi+rax], 0
	jne	.L5047
.L5048:
	mov	rax, QWORD PTR 16[rcx]
	sal	rdx, 5
	lea	rdi, -32[rax+rdx]
	jmp	.L5052
.L5044:
.L5050:
.L5051:
	mov	rcx, QWORD PTR [r15]
	xor	edx, edx
	test	rax, rax
	cmovs	rax, rdx
	mov	rdx, QWORD PTR [rcx]
	cmp	rax, rdx
	jge	.L5048
	jmp	.L5046
.L4937:
	mov	rdx, QWORD PTR 16[r13]
	sal	rax, 5
	lea	rdi, -32[rdx+rax]
	jmp	.L4938
.L4936:
	mov	esi, 42
	lea	rdi, .LC382[rip]
	jmp	.L5514
.L4934:
	mov	rdx, QWORD PTR 16[r13]
	sal	rax, 5
	lea	rax, -32[rdx+rax]
	jmp	.L4935
.L4931:
	sal	rdx, 5
	lea	rdi, -32[rdi+rdx]
	jmp	.L4932
.L4939:
	mov	r8, QWORD PTR 16[rcx]
	mov	rax, rdx
	sal	rax, 5
	cmp	QWORD PTR -8[r8+rax], 4
	jne	.L4942
.L4941:
	add	rdi, 2
	mov	esi, 5
	mov	QWORD PTR 8[r15], rdi
	mov	rdi, r15
	call	CONSUME
	mov	rsi, QWORD PTR 8[r15]
	mov	rcx, QWORD PTR [r15]
	xor	eax, eax
	test	rsi, rsi
	mov	rdx, QWORD PTR [rcx]
	cmovns	rax, rsi
	cmp	rax, rdx
	jl	.L4940
.L4942:
	mov	rax, QWORD PTR 16[rcx]
	sal	rdx, 5
	lea	rax, -32[rax+rdx]
	jmp	.L4943
.L5647:
.L4974:
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 7
	lea	rdx, .LC278[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L4973
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC286[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L5655
.L4982:
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 10
	mov	rdx, r12
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L5506
.L4985:
	mov	QWORD PTR [rbx], 47
	jmp	.L5532
.L5648:
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 5
	mov	rdx, rbp
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L5656
.L4954:
	mov	QWORD PTR [rbx], 42
	jmp	.L5506
.L5655:
.L4980:
	mov	QWORD PTR [rbx], 43
	jmp	.L4977
.L5656:
.L4955:
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC284[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L4954
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC292[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L5657
.L4957:
	mov	QWORD PTR [rbx], 38
	jmp	.L5506
.L5657:
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 4
	mov	rdx, r12
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L5658
.L4959:
	mov	QWORD PTR [rbx], 5
	jmp	.L5506
.L5658:
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	mov	ecx, 4
	lea	rdx, .LC291[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L5506
.L4960:
.L4953:
.L4961:
	mov	QWORD PTR [rbx], 56
	jmp	.L5506
	.cfi_endproc
.LFE188:
	.size	PARSESINGLESTMT, .-PARSESINGLESTMT
	.section	.rodata.str1.8
	.align 8
.LC397:
	.string	"Syntax error: unexpected token '"
	.section	.rodata.str1.1
.LC398:
	.string	"Syntax error near: '"
	.text
	.p2align 4
	.globl	PARSER
	.type	PARSER, @function
PARSER:
.LFB189:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	mov	esi, 1
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	mov	r12, rdi
	mov	edi, 24
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 152
	.cfi_def_cfa_offset 208
	call	calloc@PLT
	mov	QWORD PTR [rsp], r12
	mov	QWORD PTR 8[rsp], 0
	mov	rbx, rax
	mov	QWORD PTR G_PARSEERROR$[rip], 0
	call	DATARESET_
	call	TYPERESET_
	call	PROCRESET_
	mov	rdx, QWORD PTR 8[rsp]
	mov	r8, QWORD PTR [r12]
	cmp	r8, rdx
	jle	.L5660
	lea	rbp, 112[rsp]
	jmp	.L5661
	.p2align 4,,10
	.p2align 3
.L5730:
	sal	rax, 5
	mov	rax, QWORD PTR 24[rsi+rax]
	cmp	rax, 10
	je	.L5665
.L5664:
	cmp	rax, 8
	je	.L5666
	mov	r13, QWORD PTR 8[rsp]
	cmp	r8, r13
	jle	.L5660
	xor	r14d, r14d
	test	r13, r13
	cmovns	r14, r13
	cmp	rcx, r14
	jle	.L5670
.L5671:
	mov	rcx, r14
	sal	rcx, 5
	lea	r15, [rsi+rcx]
	mov	rax, QWORD PTR 24[r15]
	cmp	rax, 12
	je	.L5660
.L5731:
	cmp	rax, 11
	je	.L5672
	cmp	rax, 1
	je	.L5727
	test	rax, rax
	jne	.L5728
	mov	rdi, rsp
	call	PARSESINGLESTMT
	mov	r15, rax
	test	rax, rax
	je	.L5729
.L5681:
	mov	rsi, QWORD PTR 8[rbx]
	test	rsi, rsi
	jle	.L5686
	mov	r13, QWORD PTR [rbx]
	mov	rdi, QWORD PTR 16[rbx]
	cmp	rsi, r13
	jg	.L5689
	lea	rax, [rsi+rsi]
	sal	rsi, 4
	mov	QWORD PTR 8[rbx], rax
	call	realloc@PLT
	mov	QWORD PTR 16[rbx], rax
	mov	rdi, rax
.L5687:
.L5689:
	mov	QWORD PTR [rdi+r13*8], r15
	add	r13, 1
	mov	rdx, QWORD PTR 8[rsp]
	mov	QWORD PTR [rbx], r13
.L5676:
	mov	r8, QWORD PTR [r12]
	cmp	r8, rdx
	jle	.L5660
.L5661:
	mov	rdi, QWORD PTR [rsp]
	mov	rsi, QWORD PTR 16[rdi]
	mov	rcx, QWORD PTR [rdi]
	.p2align 4,,10
	.p2align 3
.L5662:
	xor	eax, eax
	test	rdx, rdx
	cmovns	rax, rdx
	cmp	rax, rcx
	jl	.L5730
	mov	rax, rcx
	sal	rax, 5
	mov	rax, QWORD PTR -8[rsi+rax]
	cmp	rax, 10
	jne	.L5664
.L5665:
	add	rdx, 1
	mov	eax, 0
	mov	QWORD PTR 8[rsp], rdx
	cmovns	rax, rdx
	mov	rcx, QWORD PTR [rdi]
	cmp	rcx, rax
	jle	.L5668
	sal	rax, 5
	cmp	QWORD PTR 24[rsi+rax], 8
	jne	.L5662
.L5666:
	add	rdx, 1
	mov	QWORD PTR 8[rsp], rdx
	mov	rcx, QWORD PTR [rdi]
	jmp	.L5662
	.p2align 4,,10
	.p2align 3
.L5668:
	mov	rax, rcx
	sal	rax, 5
	cmp	QWORD PTR -8[rsi+rax], 8
	jne	.L5662
	add	rdx, 1
	mov	QWORD PTR 8[rsp], rdx
	mov	rcx, QWORD PTR [rdi]
	jmp	.L5662
	.p2align 4,,10
	.p2align 3
.L5670:
	sal	rcx, 5
	lea	r15, -32[rsi+rcx]
	mov	rax, QWORD PTR 24[r15]
	cmp	rax, 12
	jne	.L5731
.L5660:
	mov	rsi, QWORD PTR G_LBLS$[rip]
	mov	rdi, rbx
	call	RESOLVEBLOCKS_
	add	rsp, 152
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	mov	rax, rbx
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L5672:
	.cfi_restore_state
	mov	rdi, r15
	call	fb_TRIM@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, rbp
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	esi, 1
	mov	rdi, rbp
	call	fb_RIGHT@PLT
	mov	ecx, 2
	lea	rdx, .LC30[rip]
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L5724
	mov	rsi, -1
	mov	rdi, rbp
	call	fb_StrLen@PLT
	mov	rdi, rbp
	lea	rsi, -1[rax]
	call	fb_LEFT@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, rbp
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrAssign@PLT
.L5675:
.L5724:
	mov	rdi, QWORD PTR [rbx]
	pxor	xmm0, xmm0
	lea	r13, 16[rsp]
	mov	QWORD PTR 32[rsp], 0
	movaps	XMMWORD PTR 16[rsp], xmm0
	lea	r14, 80[rsp]
	call	fb_LongintToStr@PLT
	mov	rdi, rax
	call	fb_TRIM@PLT
	xor	r8d, r8d
	mov	rdi, r13
	mov	rcx, -1
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR G_LBLS$[rip]
	mov	rdx, r13
	mov	rsi, rbp
	call	MAPPUT_
	mov	rdi, r13
	lea	r13, 48[rsp]
	call	fb_StrDelete@PLT
	mov	rdi, QWORD PTR G_DATAEXPRCNT$[rip]
	pxor	xmm0, xmm0
	mov	QWORD PTR 96[rsp], 0
	movaps	XMMWORD PTR 80[rsp], xmm0
	call	fb_LongintToStr@PLT
	mov	rdi, rax
	call	fb_TRIM@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, r14
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrAssign@PLT
	pxor	xmm0, xmm0
	xor	esi, esi
	mov	rdi, rbp
	movaps	XMMWORD PTR 48[rsp], xmm0
	mov	QWORD PTR 64[rsp], 0
	call	fb_StrLcase2@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, r13
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR G_DATALABELS$[rip]
	mov	rdx, r14
	mov	rsi, r13
	call	MAPPUT_
	mov	rdi, r14
	call	fb_StrDelete@PLT
	mov	rdi, r13
	call	fb_StrDelete@PLT
	mov	rdi, rbp
	add	QWORD PTR 8[rsp], 1
	call	fb_StrDelete@PLT
	mov	rdx, QWORD PTR 8[rsp]
	jmp	.L5676
	.p2align 4,,10
	.p2align 3
.L5728:
	mov	esi, 32
	lea	rdi, .LC397[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	xor	edx, edx
	mov	rsi, r15
	xor	edi, edi
	call	fb_PrintString@PLT
	mov	esi, 1
	lea	rdi, .LC32[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	rax, QWORD PTR G_PARSEERROR$[rip]
	cmp	rax, 65534
	jg	.L5679
	add	rax, 1
	mov	QWORD PTR G_PARSEERROR$[rip], rax
.L5679:
	mov	rdi, QWORD PTR [rsp]
	mov	rcx, QWORD PTR 8[rsp]
	mov	r8, QWORD PTR 16[rdi]
	jmp	.L5698
	.p2align 4,,10
	.p2align 3
.L5732:
.L5696:
	sal	rax, 5
	add	rax, r8
	mov	rax, QWORD PTR 24[rax]
	cmp	rax, 10
	je	.L5693
.L5733:
	add	rcx, 1
	cmp	rax, 12
	je	.L5676
	mov	QWORD PTR 8[rsp], rcx
.L5698:
	xor	eax, eax
	test	rcx, rcx
	mov	rsi, QWORD PTR [rdi]
	mov	rdx, rcx
	cmovns	rax, rcx
	cmp	rax, rsi
	jl	.L5732
	sal	rsi, 5
	lea	rax, -32[r8+rsi]
	mov	rax, QWORD PTR 24[rax]
	cmp	rax, 10
	jne	.L5733
.L5693:
	lea	rdx, 1[rcx]
	mov	QWORD PTR 8[rsp], rdx
	jmp	.L5676
	.p2align 4,,10
	.p2align 3
.L5727:
	mov	rdi, r15
	call	fb_TRIM@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, rbp
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	jmp	.L5724
	.p2align 4,,10
	.p2align 3
.L5686:
	mov	QWORD PTR 8[rbx], 64
	mov	edi, 512
	mov	esi, 1
	call	calloc@PLT
	mov	r13, QWORD PTR [rbx]
	mov	QWORD PTR 16[rbx], rax
	mov	rdi, rax
	jmp	.L5689
.L5729:
	mov	esi, 20
	lea	rdi, .LC398[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	rdx, QWORD PTR [rsp]
	mov	rax, QWORD PTR [rdx]
	cmp	r14, rax
	jl	.L5734
	mov	rdx, QWORD PTR 16[rdx]
	sal	rax, 5
	lea	rsi, -32[rdx+rax]
.L5683:
	xor	edx, edx
	xor	edi, edi
	call	fb_PrintString@PLT
	mov	esi, 1
	lea	rdi, .LC32[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	rax, QWORD PTR G_PARSEERROR$[rip]
	cmp	rax, 65534
	jg	.L5684
	add	rax, 1
	mov	QWORD PTR G_PARSEERROR$[rip], rax
.L5684:
	mov	rcx, QWORD PTR 8[rsp]
	cmp	rcx, r13
	jne	.L5690
	lea	rcx, 1[r13]
	mov	QWORD PTR 8[rsp], rcx
.L5690:
	mov	rdi, QWORD PTR [rsp]
	mov	r8, QWORD PTR 16[rdi]
	jmp	.L5694
	.p2align 4,,10
	.p2align 3
.L5735:
	sal	rax, 5
	add	rax, r8
.L5692:
	mov	rax, QWORD PTR 24[rax]
	cmp	rax, 10
	je	.L5693
	add	rcx, 1
	cmp	rax, 12
	je	.L5676
	mov	QWORD PTR 8[rsp], rcx
.L5694:
	xor	eax, eax
	test	rcx, rcx
	mov	rsi, QWORD PTR [rdi]
	mov	rdx, rcx
	cmovns	rax, rcx
	cmp	rax, rsi
	jl	.L5735
	sal	rsi, 5
	lea	rax, -32[r8+rsi]
	jmp	.L5692
.L5734:
	mov	rsi, r14
	sal	rsi, 5
	add	rsi, QWORD PTR 16[rdx]
	jmp	.L5683
	.cfi_endproc
.LFE189:
	.size	PARSER, .-PARSER
	.p2align 4
	.globl	FREESTMTLIST_
	.type	FREESTMTLIST_, @function
FREESTMTLIST_:
.LFB193:
	.cfi_startproc
	endbr64
.L5737:
	test	rdi, rdi
	je	.L5736
	push	r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	push	rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	mov	rbp, rdi
	push	rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	mov	rdi, QWORD PTR 16[rdi]
	test	rdi, rdi
	je	.L5743
	mov	r12, QWORD PTR 0[rbp]
	sub	r12, 1
	js	.L5740
	xor	ebx, ebx
	.p2align 4,,10
	.p2align 3
.L5742:
	mov	rdi, QWORD PTR [rdi+rbx*8]
	add	rbx, 1
	call	FREESTMT_
	mov	rdi, QWORD PTR 16[rbp]
	cmp	r12, rbx
	jge	.L5742
.L5740:
	call	free@PLT
.L5739:
.L5743:
	pop	rbx
	.cfi_restore 3
	.cfi_def_cfa_offset 24
	mov	rdi, rbp
	pop	rbp
	.cfi_restore 6
	.cfi_def_cfa_offset 16
	pop	r12
	.cfi_restore 12
	.cfi_def_cfa_offset 8
	jmp	free@PLT
.L5738:
	.p2align 4,,10
	.p2align 3
.L5736:
	ret
	.cfi_endproc
.LFE193:
	.size	FREESTMTLIST_, .-FREESTMTLIST_
	.p2align 4
	.globl	SETWEBCOLOR_
	.type	SETWEBCOLOR_, @function
SETWEBCOLOR_:
.LFB194:
	.cfi_startproc
	endbr64
.L5751:
	mov	edx, 2
	xor	esi, esi
	mov	QWORD PTR G_FGCOLOR$[rip], rdi
	jmp	fb_Color@PLT
	.cfi_endproc
.LFE194:
	.size	SETWEBCOLOR_, .-SETWEBCOLOR_
	.p2align 4
	.globl	FRAMESAVEANDSETVAR_
	.type	FRAMESAVEANDSETVAR_, @function
FRAMESAVEANDSETVAR_:
.LFB195:
	.cfi_startproc
	endbr64
.L5753:
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	lea	r14, G_CALLSTACK$[rip+16]
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	mov	rbx, rdi
	mov	rdi, rsi
	sub	rsp, 136
	.cfi_def_cfa_offset 192
	mov	QWORD PTR 16[rsp], rdx
	lea	rbp, 64[rsp]
	mov	QWORD PTR 8[rsp], rsi
	call	fb_TRIM@PLT
	xor	esi, esi
	mov	rdi, rax
	call	fb_StrLcase2@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, rbp
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	lea	rdx, [rbx+rbx*4]
	lea	rbx, G_CALLSTACK$[rip+8]
	sal	rdx, 3
	add	r14, rdx
	add	rbx, rdx
	mov	rax, QWORD PTR [r14]
	mov	r12, rax
	sub	r12, 1
	js	.L5755
	mov	QWORD PTR 24[rsp], rdx
	xor	r15d, r15d
	xor	r13d, r13d
	jmp	.L5754
	.p2align 4,,10
	.p2align 3
.L5757:
	add	r13, 1
	add	r15, 56
	cmp	r12, r13
	jl	.L5778
.L5754:
	mov	rdi, QWORD PTR [rbx]
	xor	esi, esi
	add	rdi, r15
	call	fb_StrLcase2@PLT
	mov	rcx, -1
	mov	rdx, rbp
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L5757
	mov	rdx, QWORD PTR 16[rsp]
	mov	rsi, QWORD PTR 8[rsp]
	mov	rdi, QWORD PTR G_VARS$[rip]
	call	MAPPUT_
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	jmp	.L5752
	.p2align 4,,10
	.p2align 3
.L5778:
	mov	rdx, QWORD PTR 24[rsp]
	mov	rax, QWORD PTR [r14]
.L5755:
	lea	rcx, G_CALLSTACK$[rip+24]
	add	rcx, rdx
	mov	r12, QWORD PTR [rcx]
	mov	QWORD PTR 24[rsp], rcx
	cmp	r12, rax
	jg	.L5766
	test	r12, r12
	je	.L5760
	mov	rdi, r12
	lea	rax, [r12+r12]
	mov	esi, 1
	sal	rdi, 4
	mov	QWORD PTR 40[rsp], rax
	sub	rdi, rax
	sal	rdi, 3
	call	calloc@PLT
	mov	rdi, QWORD PTR [rbx]
	mov	QWORD PTR 32[rsp], rax
	mov	r13, rax
	test	rdi, rdi
	je	.L5765
	mov	rcx, r12
	sub	rcx, 1
	js	.L5762
	xor	r15d, r15d
	mov	QWORD PTR 56[rsp], rbp
	xor	r12d, r12d
	mov	rdx, rdi
	mov	rbp, r15
	mov	QWORD PTR 48[rsp], r14
	mov	r15, rcx
	jmp	.L5764
	.p2align 4,,10
	.p2align 3
.L5763:
	mov	rdx, QWORD PTR [rbx]
.L5764:
	add	rdx, r12
	mov	rdi, r13
	xor	r8d, r8d
	mov	rcx, -1
	mov	rsi, -1
	lea	r14, 32[r12]
	add	rbp, 1
	call	fb_StrAssign@PLT
	mov	rdx, QWORD PTR [rbx]
	lea	rdi, 32[r13]
	xor	r8d, r8d
	mov	rcx, -1
	mov	rsi, -1
	add	r13, 56
	movzx	eax, BYTE PTR 24[rdx+r12]
	add	rdx, r14
	mov	BYTE PTR -32[r13], al
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR [rbx]
	xor	r8d, r8d
	mov	ecx, 1
	lea	rdx, .LC23[rip]
	mov	rsi, -1
	add	rdi, r12
	add	r12, 56
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR [rbx]
	xor	r8d, r8d
	mov	ecx, 1
	lea	rdx, .LC23[rip]
	mov	rsi, -1
	add	rdi, r14
	call	fb_StrAssign@PLT
	cmp	r15, rbp
	jge	.L5763
	mov	r14, QWORD PTR 48[rsp]
	mov	rbp, QWORD PTR 56[rsp]
	mov	rdi, QWORD PTR [rbx]
.L5762:
	call	free@PLT
	jmp	.L5765
	.p2align 4,,10
	.p2align 3
.L5760:
	mov	edi, 896
	mov	esi, 1
	call	calloc@PLT
	mov	rdi, QWORD PTR [rbx]
	mov	QWORD PTR 40[rsp], 16
	mov	QWORD PTR 32[rsp], rax
	test	rdi, rdi
	jne	.L5762
.L5761:
.L5765:
	mov	rax, QWORD PTR 32[rsp]
	mov	rcx, QWORD PTR 40[rsp]
	mov	QWORD PTR [rbx], rax
	mov	rax, QWORD PTR 24[rsp]
	mov	QWORD PTR [rax], rcx
	mov	rax, QWORD PTR [r14]
.L5759:
.L5766:
	mov	r13, QWORD PTR 8[rsp]
	mov	rdi, QWORD PTR [rbx]
	xor	r8d, r8d
	lea	r12, 96[rsp]
	lea	r15, 0[0+rax*8]
	mov	rcx, -1
	mov	rsi, -1
	sub	r15, rax
	mov	rdx, r13
	sal	r15, 3
	add	rdi, r15
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR G_VARS$[rip]
	mov	rsi, r13
	call	MAPGET_
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, r12
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	rsi, -1
	mov	rdi, r12
	call	fb_StrLen@PLT
	mov	rdx, QWORD PTR [rbx]
	mov	rcx, -1
	mov	rsi, -1
	test	rax, rax
	setg	BYTE PTR 24[rdx+r15]
	mov	rax, QWORD PTR [rbx]
	xor	r8d, r8d
	mov	rdx, r12
	lea	rdi, 32[rax+r15]
	call	fb_StrAssign@PLT
	add	QWORD PTR [r14], 1
	mov	rdx, QWORD PTR 16[rsp]
	mov	rsi, r13
	mov	rdi, QWORD PTR G_VARS$[rip]
	call	MAPPUT_
	mov	rdi, r12
	call	fb_StrDelete@PLT
	mov	rdi, rbp
	call	fb_StrDelete@PLT
.L5756:
.L5752:
	add	rsp, 136
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE195:
	.size	FRAMESAVEANDSETVAR_, .-FRAMESAVEANDSETVAR_
	.p2align 4
	.globl	ENCODEVALUEFORVARS_
	.type	ENCODEVALUEFORVARS_, @function
ENCODEVALUEFORVARS_:
.LFB196:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	pxor	xmm0, xmm0
	push	rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	sub	rsp, 72
	.cfi_def_cfa_offset 96
	mov	QWORD PTR 16[rsp], 0
	mov	rbx, rsp
	movaps	XMMWORD PTR [rsp], xmm0
	test	rdi, rdi
	je	.L5780
	cmp	BYTE PTR 1[rdi], 0
	je	.L5781
	pxor	xmm0, xmm0
	ucomisd	xmm0, QWORD PTR 24[rdi]
	lea	rbp, 32[rsp]
	mov	r8d, 0
	jp	.L5786
	jne	.L5786
	mov	ecx, 6
	lea	rdx, .LC212[rip]
	mov	rsi, -1
	mov	rdi, rbp
	call	fb_StrInit@PLT
.L5788:
.L5783:
	mov	rdx, rbp
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, rbx
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	mov	rdi, rbx
	call	fb_StrAllocTempResult@PLT
	add	rsp, 72
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	pop	rbx
	.cfi_def_cfa_offset 16
	pop	rbp
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L5781:
	.cfi_restore_state
	cmp	BYTE PTR 3[rdi], 0
	jne	.L5801
	cmp	BYTE PTR 2[rdi], 0
	jne	.L5802
	cmp	BYTE PTR [rdi], 0
	lea	rdx, 32[rdi]
	je	.L5800
	movsd	xmm0, QWORD PTR 24[rdi]
	call	fb_DoubleToStr@PLT
	mov	rdi, rax
	call	fb_TRIM@PLT
.L5799:
	mov	rdx, rax
.L5800:
	mov	rdi, rbx
	xor	r8d, r8d
	mov	rcx, -1
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	rdi, rbx
	call	fb_StrAllocTempResult@PLT
	add	rsp, 72
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	pop	rbx
	.cfi_def_cfa_offset 16
	pop	rbp
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L5786:
	.cfi_restore_state
	mov	ecx, 5
	lea	rdx, .LC211[rip]
	mov	rsi, -1
	mov	rdi, rbp
	call	fb_StrInit@PLT
	jmp	.L5788
	.p2align 4,,10
	.p2align 3
.L5802:
	movsd	xmm0, QWORD PTR 24[rdi]
	movsd	xmm1, QWORD PTR 56[rdi]
	call	CENCODE_
	jmp	.L5799
	.p2align 4,,10
	.p2align 3
.L5780:
	mov	rdi, rbx
	xor	r8d, r8d
	mov	ecx, 2
	mov	rsi, -1
	lea	rdx, .LC37[rip]
	call	fb_StrInit@PLT
	mov	rdi, rbx
	call	fb_StrAllocTempResult@PLT
	add	rsp, 72
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	pop	rbx
	.cfi_def_cfa_offset 16
	pop	rbp
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L5801:
	.cfi_restore_state
	mov	rsi, QWORD PTR 16[rdi]
	mov	rdi, QWORD PTR 8[rdi]
	call	RENCODE_
	jmp	.L5799
	.cfi_endproc
.LFE196:
	.size	ENCODEVALUEFORVARS_, .-ENCODEVALUEFORVARS_
	.section	.rodata.str1.1
.LC399:
	.string	"1"
.LC400:
	.string	"test"
.LC401:
	.string	"? "
.LC405:
	.string	"?Redo from start"
	.section	.rodata.str1.8
	.align 8
.LC406:
	.string	"Cannot reassign constant or keyword: "
	.align 8
.LC407:
	.string	"Runtime error: Expected variable of type "
	.section	.rodata.str1.1
.LC408:
	.string	" in assignment"
	.section	.rodata.str1.8
	.align 8
.LC409:
	.string	"Runtime error: Type mismatch in struct assignment ("
	.section	.rodata.str1.1
.LC410:
	.string	" vs "
.LC411:
	.string	"Type mismatch in "
.LC412:
	.string	"Subscript out of range: "
	.section	.rodata.str1.8
	.align 8
.LC413:
	.string	"Subscripted variable not dimensioned: "
	.align 8
.LC414:
	.string	"Wrong number of dimensions for array: "
	.section	.rodata.str1.1
.LC415:
	.string	"Type mismatch: "
	.section	.rodata.str1.8
	.align 8
.LC416:
	.string	"Type mismatch: cannot assign number to string variable "
	.align 8
.LC417:
	.string	"Type mismatch: cannot assign string to numeric variable "
	.section	.rodata.str1.1
.LC418:
	.string	"Unknown label: "
.LC419:
	.string	"RETURN without GOSUB"
	.section	.rodata.str1.8
	.align 8
.LC420:
	.string	"Too many initializer values for array: "
	.align 8
.LC421:
	.string	"Type mismatch in DIM initializer for "
	.section	.rodata.str1.1
.LC422:
	.string	"Type mismatch in SWAP: "
.LC423:
	.string	", "
	.section	.rodata.str1.8
	.align 8
.LC424:
	.string	"Cannot SWAP whole array with scalar variable"
	.align 8
.LC425:
	.string	"Subscript out of range in SWAP: "
	.align 8
.LC426:
	.string	"Array not dimensioned in FOR IN: "
	.align 8
.LC427:
	.string	"FOR IN only supports 1D arrays: "
	.section	.rodata.str1.1
.LC428:
	.string	"Type mismatch in FOR IN: "
.LC429:
	.string	" and "
.LC430:
	.string	"Invalid BREAK level: "
.LC431:
	.string	"BREAK "
.LC432:
	.string	" exceeds active loop depth ("
.LC433:
	.string	"Invalid CONTINUE level: "
.LC434:
	.string	"CONTINUE "
.LC435:
	.string	"[ALERTA] "
.LC436:
	.string	" [!] ALERTA: "
	.section	.rodata.str1.8
	.align 8
.LC437:
	.string	" (Pulsa una tecla para continuar...)"
	.section	.rodata.str1.1
.LC438:
	.string	"Array not found: "
	.section	.rodata.str1.8
	.align 8
.LC439:
	.string	"Operation only supports 1D arrays: "
	.section	.rodata.str1.1
.LC440:
	.string	"Type mismatch in PUSH"
.LC441:
	.string	"Cannot POP from empty array: "
	.section	.rodata.str1.8
	.align 8
.LC442:
	.string	"Subscript out of range in INSERT"
	.section	.rodata.str1.1
.LC443:
	.string	"Type mismatch in INSERT"
	.section	.rodata.str1.8
	.align 8
.LC444:
	.string	"Subscript out of range in SORT: "
	.section	.rodata.str1.1
.LC445:
	.string	"Column out of range in SORT: "
.LC446:
	.string	"Invalid array in INC/DEC"
	.section	.rodata.str1.8
	.align 8
.LC447:
	.string	"Subscript out of range in INC/DEC: "
	.section	.rodata.str1.1
.LC448:
	.string	"Type mismatch in INC/DEC"
	.section	.rodata.str1.8
	.align 8
.LC449:
	.string	"Type mismatch: SPLIT expects string arguments"
	.section	.rodata.str1.1
.LC450:
	.string	"Break (STOP) at statement "
.LC451:
	.string	"sync"
.LC452:
	.string	".mp3"
	.section	.rodata.str1.8
	.align 8
.LC453:
	.string	"pkill -f 'aplay|aucat|paplay|pw-play|mpg123|ffplay' 2>/dev/null"
	.align 8
.LC454:
	.string	"(command -v aplay >/dev/null && aplay -q "
	.align 8
.LC455:
	.string	" || command -v aucat >/dev/null && aucat -i "
	.align 8
.LC456:
	.string	" || command -v paplay >/dev/null && paplay "
	.align 8
.LC457:
	.string	" || ffplay -nodisp -autoexit -loglevel quiet "
	.align 8
.LC458:
	.string	"(command -v mpg123 >/dev/null && mpg123 -q "
	.align 8
.LC459:
	.string	" || command -v ffplay >/dev/null && ffplay -nodisp -autoexit -loglevel quiet "
	.align 8
.LC460:
	.string	" || mpv --no-video --really-quiet "
	.section	.rodata.str1.1
.LC461:
	.string	"async"
.LC462:
	.string	" >/dev/null 2>&1 &"
.LC463:
	.string	" >/dev/null 2>&1"
.LC464:
	.string	"while true; do "
.LC465:
	.string	" >/dev/null 2>&1; done &"
	.section	.rodata.str1.8
	.align 8
.LC466:
	.string	"Dictionary not defined in DSET: "
	.section	.rodata.str1.1
.LC467:
	.string	"Runtime error: Out of DATA"
	.section	.rodata.str1.8
	.align 8
.LC468:
	.string	"Runtime error: Undefined array in READ: "
	.align 8
.LC469:
	.string	"Runtime error: Array is not 2D in READ: "
	.align 8
.LC470:
	.string	"Runtime error: Subscript out of range in READ: "
	.align 8
.LC471:
	.string	"Runtime error: Undefined DATA label in RESTORE: "
	.section	.rodata.str1.1
.LC472:
	.string	"__prim_"
.LC473:
	.string	"Runtime error: Unknown TYPE: "
	.section	.rodata.str1.8
	.align 8
.LC474:
	.string	"Runtime error: Undefined SUB: "
	.align 8
.LC475:
	.string	"Runtime error: LOCAL can only be used inside SUB or FUNCTION"
	.align 8
.LC476:
	.string	"Runtime error: EXIT SUB/FUNCTION outside procedure"
	.text
	.p2align 4
	.globl	EXECUTESINGLESTMT
	.type	EXECUTESINGLESTMT, @function
EXECUTESINGLESTMT:
.LFB198:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	mov	r11, rdi
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 1304
	.cfi_def_cfa_offset 1360
	mov	r12, QWORD PTR [rdi]
	test	r12, r12
	je	.L5805
	xor	ebx, ebx
	mov	r13, rdi
	jmp	.L5804
	.p2align 4,,10
	.p2align 3
.L6045:
.L6046:
	xor	ebp, ebp
	movq	xmm6, rbx
	ucomisd	xmm6, QWORD PTR 24[rax]
	mov	eax, 1
	setp	bpl
	cmovne	ebp, eax
	mov	rax, QWORD PTR 40[r13]
	test	rax, rax
	je	.L6941
.L6047:
	test	bpl, bpl
	je	.L6942
	mov	r13, rax
.L6050:
	mov	r12, QWORD PTR 0[r13]
	test	r12, r12
	je	.L6894
.L5804:
	cmp	r12, 1
	je	.L6943
	cmp	r12, 2
	je	.L6944
	cmp	r12, 3
	je	.L6945
	cmp	r12, 4
	jne	.L6946
.L6040:
	mov	rdi, QWORD PTR 8[r13]
	call	EVALUATE
	cmp	BYTE PTR [rax], 0
	jne	.L6045
	lea	rdi, 32[rax]
	mov	rsi, -1
	call	fb_StrLen@PLT
	test	rax, rax
	mov	rax, QWORD PTR 40[r13]
	setg	bpl
	test	rax, rax
	jne	.L6047
.L6941:
	lea	r12, 16[r13]
	mov	rdi, r12
	call	fb_TRIM@PLT
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrLen@PLT
	test	rax, rax
	jle	.L6947
	test	bpl, bpl
	jne	.L6052
	mov	r13, QWORD PTR 48[r13]
	test	r13, r13
	je	.L5878
	mov	r12, QWORD PTR 0[r13]
	test	r12, r12
	jne	.L5804
	.p2align 4,,10
	.p2align 3
.L6894:
	mov	r11, r13
.L5805:
	lea	rax, .LC23[rip]
	lea	r13, 448[rsp]
	xor	r8d, r8d
	mov	ecx, 1
	mov	rdi, r13
	mov	rdx, rax
	mov	rsi, -1
	mov	QWORD PTR [rsp], r11
	mov	QWORD PTR 32[rsp], rax
	call	fb_StrInit@PLT
	mov	r11, QWORD PTR [rsp]
	mov	rdi, QWORD PTR 2072[r11]
	test	rdi, rdi
	je	.L5808
	call	EVALUATE
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, r13
	lea	rdx, 32[rax]
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	r11, QWORD PTR [rsp]
.L5808:
	mov	rdi, QWORD PTR 2080[r11]
	test	rdi, rdi
	je	.L6948
	mov	QWORD PTR 8[rsp], r11
	call	EVALUATE
	movq	xmm5, QWORD PTR .LC18[rip]
	mov	r11, QWORD PTR 8[rsp]
	movsd	xmm1, QWORD PTR 24[rax]
	movsd	xmm4, QWORD PTR .LC17[rip]
	movapd	xmm2, xmm5
	movapd	xmm0, xmm1
	movsd	QWORD PTR [rsp], xmm4
	andpd	xmm0, xmm5
	ucomisd	xmm4, xmm0
	jbe	.L5812
	cvttsd2si	rax, xmm1
	pxor	xmm0, xmm0
	movsd	xmm4, QWORD PTR .LC19[rip]
	andnpd	xmm2, xmm1
	cvtsi2sd	xmm0, rax
	movapd	xmm3, xmm0
	cmpnlesd	xmm3, xmm1
	andpd	xmm3, xmm4
	subsd	xmm0, xmm3
	andpd	xmm0, xmm5
	movapd	xmm1, xmm0
	orpd	xmm1, xmm2
.L5812:
	cvttsd2si	rdi, xmm1
	mov	edx, 1
	xor	esi, esi
	mov	QWORD PTR 8[rsp], r11
	movaps	XMMWORD PTR 16[rsp], xmm5
	call	FILEGETHANDLE_
	mov	r14, rax
	test	rax, rax
	je	.L5813
	mov	r11, QWORD PTR 8[rsp]
	mov	rax, QWORD PTR 2056[r11]
	sub	rax, 1
	js	.L5814
	movapd	xmm5, XMMWORD PTR 16[rsp]
	mov	QWORD PTR 40[rsp], r11
	mov	ebx, r14d
	xor	ebp, ebp
	mov	QWORD PTR 8[rsp], r13
	lea	r12, 8[r11]
	mov	QWORD PTR 16[rsp], r14
	movq	r15, xmm5
	mov	r14, r12
	mov	r12, rax
	.p2align 4,,10
	.p2align 3
.L5815:
	cmp	BYTE PTR 16[r14], 0
	jne	.L6949
	cmp	BYTE PTR 17[r14], 0
	jne	.L6950
	cmp	BYTE PTR 18[r14], 0
	jne	.L5839
	mov	rdi, QWORD PTR [r14]
	test	rdi, rdi
	je	.L5839
	call	EVALUATE
	mov	rdi, QWORD PTR 8[rsp]
	mov	rsi, -1
	mov	r13, rax
	call	fb_StrLen@PLT
	test	rax, rax
	jle	.L6951
	cmp	BYTE PTR 0[r13], 0
	mov	rdi, QWORD PTR 8[rsp]
	jne	.L5827
	call	fb_PrintUsingInit@PLT
	mov	edi, ebx
	lea	rsi, 32[r13]
	xor	edx, edx
	call	fb_PrintUsingStr@PLT
	mov	edi, ebx
	call	fb_PrintUsingEnd@PLT
.L5820:
.L5837:
.L5838:
	.p2align 4,,10
	.p2align 3
.L5839:
	cmp	QWORD PTR 24[r14], 2
	je	.L6952
.L5840:
.L5841:
	add	rbp, 1
	add	r14, 32
	cmp	r12, rbp
	jge	.L5815
	mov	r14, QWORD PTR 16[rsp]
	mov	r11, QWORD PTR 40[rsp]
	mov	r13, QWORD PTR 8[rsp]
.L5814:
	cmp	BYTE PTR 2064[r11], 0
	je	.L6953
.L5844:
	mov	rdi, r13
	call	fb_StrDelete@PLT
	xor	r10d, r10d
.L5803:
	add	rsp, 1304
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	mov	eax, r10d
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L6942:
	.cfi_restore_state
	mov	r13, QWORD PTR 48[r13]
	test	r13, r13
	jne	.L6050
	jmp	.L5878
	.p2align 4,,10
	.p2align 3
.L6952:
	mov	edi, ebx
	mov	esi, 2
	call	fb_PrintVoid@PLT
	xor	esi, esi
	mov	edi, ebx
	call	fb_PrintVoid@PLT
	jmp	.L5841
	.p2align 4,,10
	.p2align 3
.L6949:
	mov	rdi, QWORD PTR [r14]
	call	EVALUATE
	movsd	xmm3, QWORD PTR [rsp]
	movq	xmm0, r15
	movsd	xmm1, QWORD PTR 24[rax]
	andpd	xmm0, xmm1
	ucomisd	xmm3, xmm0
	jbe	.L5819
	cvttsd2si	rax, xmm1
	pxor	xmm0, xmm0
	movq	xmm5, r15
	movsd	xmm7, QWORD PTR .LC19[rip]
	cvtsi2sd	xmm0, rax
	movapd	xmm2, xmm0
	cmpnlesd	xmm2, xmm1
	andpd	xmm2, xmm7
	subsd	xmm0, xmm2
	movq	xmm2, r15
	andnpd	xmm2, xmm1
	andpd	xmm0, xmm5
	movapd	xmm1, xmm0
	orpd	xmm1, xmm2
.L5819:
	cvttsd2si	rsi, xmm1
	mov	eax, 1
	mov	edi, ebx
	test	rsi, rsi
	cmovle	rsi, rax
	call	fb_PrintTab@PLT
	jmp	.L5839
	.p2align 4,,10
	.p2align 3
.L6943:
.L5807:
	mov	rdi, QWORD PTR 816[r13]
	test	rdi, rdi
	je	.L6954
	mov	QWORD PTR [rsp], r13
	call	EVALUATE
	movsd	xmm2, QWORD PTR .LC20[rip]
	mov	r11, QWORD PTR [rsp]
	movsd	xmm1, QWORD PTR 24[rax]
	movsd	xmm3, QWORD PTR .LC17[rip]
	movapd	xmm0, xmm1
	andpd	xmm0, xmm2
	ucomisd	xmm3, xmm0
	jbe	.L5885
	cvttsd2si	rax, xmm1
	pxor	xmm0, xmm0
	movsd	xmm4, QWORD PTR .LC19[rip]
	cvtsi2sd	xmm0, rax
	movapd	xmm3, xmm0
	cmpnlesd	xmm3, xmm1
	andpd	xmm3, xmm4
	subsd	xmm0, xmm3
	andpd	xmm0, xmm2
	andnpd	xmm2, xmm1
	movapd	xmm1, xmm0
	orpd	xmm1, xmm2
.L5885:
	cvttsd2si	rdi, xmm1
	xor	edx, edx
	mov	esi, 1
	mov	QWORD PTR [rsp], r11
	call	FILEGETHANDLE_
	mov	r12, rax
	test	rax, rax
	je	.L6938
	mov	r11, QWORD PTR [rsp]
	cmp	BYTE PTR 808[r11], 0
	jne	.L6955
	mov	rax, QWORD PTR 800[r11]
	sub	rax, 1
	mov	QWORD PTR [rsp], rax
	js	.L5878
	lea	rbp, .LC47[rip]
	lea	rax, 528[rsp]
	xor	r14d, r14d
	mov	QWORD PTR 8[rsp], rbp
	lea	rbx, 32[r11]
	mov	rbp, rax
	lea	r13, 448[rsp]
	lea	r15, .LC23[rip]
	jmp	.L5891
	.p2align 4,,10
	.p2align 3
.L5898:
	mov	QWORD PTR 416[rsp], 0x000000000
	mov	edi, r12d
	call	fb_FileEof@PLT
	cmp	eax, -1
	je	.L5893
	mov	edi, r12d
	call	fb_FileInput@PLT
	lea	rdi, 416[rsp]
	call	fb_InputDouble@PLT
.L5893:
	pxor	xmm0, xmm0
	mov	QWORD PTR 16[rbp], 0
	movaps	XMMWORD PTR 0[rbp], xmm0
	movsd	xmm0, QWORD PTR 416[rsp]
	call	fb_DoubleToStr@PLT
	mov	rdi, rax
	call	fb_TRIM@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, rbp
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrAssign@PLT
.L6908:
.L5896:
	mov	rdx, rbp
	mov	rsi, r13
	add	r14, 1
	add	rbx, 24
	mov	rdi, QWORD PTR G_VARS$[rip]
	call	MAPPUT_
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	mov	rdi, r13
	call	fb_StrDelete@PLT
	cmp	QWORD PTR [rsp], r14
	jl	.L5878
.L5891:
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdx, rbx
	mov	rdi, r13
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	esi, 1
	mov	rdi, r13
	call	fb_RIGHT@PLT
	mov	rdx, QWORD PTR 8[rsp]
	mov	ecx, 2
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L5898
	xor	r8d, r8d
	mov	rdi, rbp
	mov	ecx, 1
	mov	rdx, r15
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	edi, r12d
	call	fb_FileEof@PLT
	cmp	eax, -1
	je	.L6908
.L5895:
	mov	edi, r12d
	call	fb_FileInput@PLT
	xor	edx, edx
	mov	rsi, -1
	mov	rdi, rbp
	call	fb_InputString@PLT
	jmp	.L6908
	.p2align 4,,10
	.p2align 3
.L6944:
.L5881:
	lea	rdi, 8[r13]
	lea	rbp, 128[rsp]
	mov	QWORD PTR 8[rsp], r13
	call	fb_TRIM@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, rbp
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	rdi, rbp
	call	ISRESERVEDWORD
	test	al, al
	mov	BYTE PTR [rsp], al
	jne	.L5927
	pxor	xmm0, xmm0
	xor	esi, esi
	lea	rbx, 96[rsp]
	mov	rdi, rbp
	movaps	XMMWORD PTR 96[rsp], xmm0
	mov	QWORD PTR 112[rsp], 0
	call	fb_StrLcase2@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, rbx
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR G_VARTYPES$[rip]
	mov	rsi, rbx
	call	MAPGET_
	xor	r8d, r8d
	mov	rcx, -1
	mov	rsi, -1
	mov	rdx, rax
	lea	rax, 160[rsp]
	mov	rdi, rax
	mov	r15, rax
	mov	QWORD PTR 16[rsp], rax
	call	fb_StrInit@PLT
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	mov	rsi, -1
	mov	rdi, r15
	call	fb_StrLen@PLT
	movzx	r10d, BYTE PTR [rsp]
	mov	r11, QWORD PTR 8[rsp]
	pxor	xmm0, xmm0
	test	rax, rax
	jle	.L5928
	cmp	QWORD PTR 32[r11], 0
	jne	.L5928
	mov	rax, QWORD PTR 72[r11]
	test	rax, rax
	je	.L5934
	cmp	QWORD PTR [rax], 2
	je	.L6956
.L5934:
	mov	esi, 41
	lea	rdi, .LC407[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	rbx, QWORD PTR 16[rsp]
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rbx
	call	fb_PrintString@PLT
	mov	esi, 14
	lea	rdi, .LC408[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
.L6428:
	mov	QWORD PTR G_CURRSTMT$[rip], 99999999
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	jmp	.L6935
.L5928:
	mov	rdi, QWORD PTR 72[r11]
	mov	BYTE PTR 40[rsp], r10b
	mov	rbx, -1
	mov	QWORD PTR [rsp], r11
	call	EVALUATE
	mov	esi, 1
	mov	rdi, rbp
	mov	QWORD PTR 32[rsp], rax
	call	fb_RIGHT@PLT
	mov	ecx, 2
	lea	rdx, .LC47[rip]
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	mov	BYTE PTR 8[rsp], 1
	mov	r11, QWORD PTR [rsp]
	test	eax, eax
	movzx	r10d, BYTE PTR 40[rsp]
	jne	.L6957
.L5932:
	lea	rax, 48[r11]
	mov	rsi, -1
	mov	QWORD PTR [rsp], r11
	mov	rdi, rax
	mov	BYTE PTR 64[rsp], r10b
	mov	QWORD PTR 40[rsp], rax
	call	fb_StrLen@PLT
	mov	r11, QWORD PTR [rsp]
	test	rax, rax
	jle	.L6020
	cmp	QWORD PTR 32[r11], 0
	je	.L6958
.L5944:
.L5980:
	lea	r13, 448[rsp]
	xor	r8d, r8d
	mov	ecx, 1
	mov	rsi, -1
	lea	rdx, .LC23[rip]
	mov	rdi, r13
	mov	QWORD PTR [rsp], r11
	call	fb_StrInit@PLT
	mov	r11, QWORD PTR [rsp]
	cmp	QWORD PTR 32[r11], 0
	je	.L6959
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	rsi, rbp
	mov	QWORD PTR [rsp], r11
	call	ARRAYFIND_
	mov	r14, rax
	test	rax, rax
	je	.L5984
	mov	r11, QWORD PTR [rsp]
	mov	rdi, QWORD PTR 32[r11]
	mov	QWORD PTR 64[rsp], r11
	call	EVALUATE
	movq	xmm5, QWORD PTR .LC18[rip]
	mov	r11, QWORD PTR 64[rsp]
	movsd	xmm2, QWORD PTR 24[rax]
	movsd	xmm7, QWORD PTR .LC17[rip]
	movapd	xmm3, xmm5
	movapd	xmm1, xmm2
	movsd	QWORD PTR [rsp], xmm7
	andpd	xmm1, xmm5
	ucomisd	xmm7, xmm1
	jbe	.L5985
	cvttsd2si	rax, xmm2
	pxor	xmm1, xmm1
	movsd	xmm4, QWORD PTR .LC19[rip]
	andnpd	xmm3, xmm2
	cvtsi2sd	xmm1, rax
	movapd	xmm0, xmm1
	cmpnlesd	xmm0, xmm2
	andpd	xmm0, xmm4
	subsd	xmm1, xmm0
	andpd	xmm1, xmm5
	movapd	xmm2, xmm1
	orpd	xmm2, xmm3
.L5985:
	mov	rsi, QWORD PTR 32[r14]
	mov	rdi, QWORD PTR 40[r11]
	cvttsd2si	r15, xmm2
	cmp	rsi, 2
	sete	al
	xor	edx, edx
	test	rdi, rdi
	setne	dl
	test	edx, eax
	jne	.L6960
	mov	rcx, QWORD PTR 56[r14]
	pxor	xmm1, xmm1
	movzx	r8d, al
	cvtsi2sd	xmm1, rcx
.L5989:
	xor	edi, edi
	mov	r10, QWORD PTR 40[r14]
	cvttsd2si	rdx, xmm1
	cmp	QWORD PTR 48[r14], r15
	setl	dil
	xor	eax, eax
	mov	r9, QWORD PTR 64[r14]
	neg	edi
	cmp	r10, r15
	setg	al
	neg	eax
	or	edi, eax
	mov	DWORD PTR [rsp], edi
	xor	edi, edi
	cmp	rdx, rcx
	setl	dil
	xor	eax, eax
	neg	edi
	cmp	r9, rdx
	setl	al
	neg	r8d
	neg	eax
	or	eax, edi
	and	eax, r8d
	or	eax, DWORD PTR [rsp]
	jne	.L5991
	mov	rdi, r15
	sub	rdi, r10
	cmp	rsi, 2
	jne	.L5992
	lea	rax, 1[r9]
	sub	rdx, rcx
	sub	rax, rcx
	imul	rax, rdi
	lea	rdi, [rax+rdx]
.L5992:
	cmp	BYTE PTR 24[r14], 0
	jne	.L5994
	mov	rax, QWORD PTR 72[r14]
	movsd	xmm4, QWORD PTR [rax+rdi*8]
	movsd	QWORD PTR [rsp], xmm4
.L5995:
.L5998:
	mov	rdi, QWORD PTR 40[rsp]
	mov	ecx, 3
	lea	rdx, .LC69[rip]
	mov	rsi, -1
	mov	QWORD PTR 64[rsp], r11
	lea	r15, .LC57[rip]
	call	fb_StrCompare@PLT
	mov	rdi, QWORD PTR 40[rsp]
	mov	rdx, r15
	mov	ecx, 3
	mov	rsi, -1
	mov	r14d, eax
	call	fb_StrCompare@PLT
	mov	ecx, DWORD PTR 8[rsp]
	mov	r11, QWORD PTR 64[rsp]
	test	eax, eax
	sete	al
	movzx	eax, al
	and	eax, ecx
	neg	eax
	cmp	r14d, 1
	sbb	edx, edx
	or	eax, edx
	je	.L6961
.L5997:
	mov	rcx, QWORD PTR 32[rsp]
	test	rbx, rbx
	mov	QWORD PTR [rsp], r11
	sete	al
	or	al, BYTE PTR [rcx]
	jne	.L5996
	lea	rbx, 32[rcx]
	pxor	xmm0, xmm0
	lea	rdi, 528[rsp]
	mov	r8, -1
	mov	rcx, rbx
	mov	rdx, -1
	mov	rsi, r13
	movaps	XMMWORD PTR 528[rsp], xmm0
	mov	QWORD PTR 544[rsp], 0
	call	fb_StrConcat@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, rbx
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	rdi, r13
	call	fb_StrDelete@PLT
	mov	r11, QWORD PTR [rsp]
	cmp	QWORD PTR 32[r11], 0
	je	.L6001
.L6002:
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	rsi, rbp
	mov	QWORD PTR [rsp], r11
	call	ARRAYFIND_
	mov	rbx, rax
	test	rax, rax
	je	.L6021
.L6022:
	mov	r11, QWORD PTR [rsp]
	mov	eax, 1
	mov	esi, 38
	lea	rdi, .LC414[rip]
	cmp	QWORD PTR 40[r11], 0
	cmove	r12, rax
	cmp	QWORD PTR 32[rbx], r12
	je	.L6962
.L6913:
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	edx, 1
	mov	rsi, rbp
	xor	edi, edi
	call	fb_PrintString@PLT
	mov	rdi, QWORD PTR 16[rsp]
	mov	QWORD PTR G_CURRSTMT$[rip], 99999999
	call	fb_StrDelete@PLT
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	jmp	.L6935
	.p2align 4,,10
	.p2align 3
.L6945:
.L5926:
	lea	rdi, 8[r13]
	lea	rbx, 448[rsp]
	call	fb_TRIM@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rsi, -1
	mov	rdx, rax
	mov	rdi, rbx
	lea	rbp, 528[rsp]
	call	fb_StrInit@PLT
	mov	rdi, QWORD PTR G_LBLS$[rip]
	mov	rsi, rbx
	call	MAPGET_
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, rbp
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	ecx, 1
	lea	rdx, .LC23[rip]
	mov	rdi, rbp
	mov	rsi, -1
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L6053
	mov	esi, 15
	lea	rdi, .LC418[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	edx, 1
	mov	rsi, rbx
	xor	edi, edi
	call	fb_PrintString@PLT
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	mov	rdi, rbx
	call	fb_StrDelete@PLT
.L5878:
	xor	r10d, r10d
	jmp	.L5803
	.p2align 4,,10
	.p2align 3
.L6946:
	mov	r11, r13
	cmp	r12, 5
	je	.L6938
	cmp	r12, 6
	je	.L6963
.L6044:
	cmp	r12, 7
	je	.L6964
	cmp	r12, 8
	je	.L6965
	cmp	r12, 9
	je	.L6966
	cmp	r12, 10
	je	.L6967
	cmp	r12, 11
	je	.L6968
	cmp	r12, 12
	je	.L6969
	lea	rax, -13[r12]
	cmp	rax, 1
	jbe	.L5878
	cmp	r12, 61
	je	.L6098
	cmp	r12, 62
	je	.L6970
	cmp	r12, 17
	je	.L6971
	cmp	r12, 18
	je	.L6972
	cmp	r12, 19
	je	.L6973
	cmp	r12, 20
	je	.L6974
	cmp	r12, 21
	je	.L6975
	cmp	r12, 22
	je	.L6976
	cmp	r12, 23
	je	.L6977
	cmp	r12, 24
	je	.L6978
	cmp	r12, 25
	je	.L6979
	cmp	r12, 26
	je	.L6980
	cmp	r12, 27
	je	.L6981
	cmp	r12, 28
	je	.L6982
	cmp	r12, 29
	je	.L6983
	cmp	r12, 30
	je	.L6984
	jle	.L5878
	cmp	r12, 35
	jle	.L6239
	cmp	r12, 36
	je	.L6985
	cmp	r12, 37
	jne	.L6986
.L6299:
	mov	rdi, QWORD PTR 32[r13]
	mov	QWORD PTR [rsp], r13
	call	EVALUATE
	mov	r11, QWORD PTR [rsp]
	mov	rbp, rax
	mov	rdi, QWORD PTR 40[r11]
	call	EVALUATE
	movzx	edx, BYTE PTR 0[rbp]
	or	dl, BYTE PTR [rax]
	jne	.L6314
	mov	r11, QWORD PTR [rsp]
	lea	rsi, 32[rax]
	lea	rdi, 32[rbp]
	lea	rdx, 8[r11]
	call	STRSPLIT_
	test	al, al
	jne	.L5878
	.p2align 4,,10
	.p2align 3
.L6938:
	mov	QWORD PTR G_CURRSTMT$[rip], 99999999
.L6935:
	mov	r10d, 1
	jmp	.L5803
	.p2align 4,,10
	.p2align 3
.L6950:
	mov	rdi, QWORD PTR [r14]
	call	EVALUATE
	movsd	xmm5, QWORD PTR [rsp]
	movq	xmm0, r15
	movsd	xmm1, QWORD PTR 24[rax]
	andpd	xmm0, xmm1
	ucomisd	xmm5, xmm0
	jbe	.L5822
	cvttsd2si	rax, xmm1
	pxor	xmm0, xmm0
	movq	xmm5, r15
	movsd	xmm4, QWORD PTR .LC19[rip]
	cvtsi2sd	xmm0, rax
	movapd	xmm2, xmm0
	cmpnlesd	xmm2, xmm1
	andpd	xmm2, xmm4
	subsd	xmm0, xmm2
	movq	xmm2, r15
	andnpd	xmm2, xmm1
	andpd	xmm0, xmm5
	movapd	xmm1, xmm0
	orpd	xmm1, xmm2
.L5822:
	cvttsd2si	rdi, xmm1
	test	rdi, rdi
	jle	.L5839
	call	fb_SPACE@PLT
	xor	edx, edx
	mov	edi, ebx
	mov	rsi, rax
	call	fb_PrintString@PLT
	jmp	.L5839
	.p2align 4,,10
	.p2align 3
.L6053:
	mov	rdi, rbp
	call	fb_VAL@PLT
	call	nearbyint@PLT
	mov	rdi, rbp
	cvttsd2si	rax, xmm0
	mov	QWORD PTR G_CURRSTMT$[rip], rax
	call	fb_StrDelete@PLT
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	jmp	.L6935
.L5927:
	mov	esi, 37
	lea	rdi, .LC406[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	edx, 1
	mov	rsi, rbp
.L6936:
	xor	edi, edi
	call	fb_PrintString@PLT
.L6932:
	mov	QWORD PTR G_CURRSTMT$[rip], 99999999
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	jmp	.L6935
.L6948:
	mov	rbp, QWORD PTR 2056[r11]
	sub	rbp, 1
	js	.L5810
	mov	QWORD PTR [rsp], r11
	mov	r15, QWORD PTR .LC18[rip]
	lea	r14, 8[r11]
	xor	ebx, ebx
	.p2align 4,,10
	.p2align 3
.L5811:
	cmp	BYTE PTR 16[r14], 0
	mov	rdi, QWORD PTR [r14]
	jne	.L6987
	cmp	BYTE PTR 17[r14], 0
	jne	.L6988
	cmp	BYTE PTR 18[r14], 0
	jne	.L6989
	test	rdi, rdi
	je	.L5872
	call	EVALUATE
	mov	rsi, -1
	mov	rdi, r13
	mov	r12, rax
	call	fb_StrLen@PLT
	test	rax, rax
	jle	.L6990
	cmp	BYTE PTR [r12], 0
	mov	rdi, r13
	jne	.L5859
	call	fb_PrintUsingInit@PLT
	xor	edi, edi
	lea	rsi, 32[r12]
	xor	edx, edx
	call	fb_PrintUsingStr@PLT
	xor	edi, edi
	call	fb_PrintUsingEnd@PLT
.L5860:
.L5871:
	mov	esi, DWORD PTR G_BGCOLOR$[rip]
	mov	edi, DWORD PTR G_FGCOLOR$[rip]
	xor	edx, edx
	call	fb_Color@PLT
.L5848:
.L5872:
	cmp	QWORD PTR 24[r14], 2
	je	.L6991
.L5873:
.L5874:
	add	rbx, 1
	add	r14, 32
	cmp	rbp, rbx
	jge	.L5811
	mov	r11, QWORD PTR [rsp]
.L5810:
	cmp	BYTE PTR 2064[r11], 0
	je	.L6992
.L5877:
	mov	rdi, r13
	call	fb_StrDelete@PLT
	jmp	.L5878
	.p2align 4,,10
	.p2align 3
.L6987:
	call	EVALUATE
	movsd	xmm2, QWORD PTR .LC18[rip]
	movsd	xmm3, QWORD PTR .LC17[rip]
	movsd	xmm1, QWORD PTR 24[rax]
	movapd	xmm0, xmm1
	andpd	xmm0, xmm2
	ucomisd	xmm3, xmm0
	jbe	.L5847
	cvttsd2si	rax, xmm1
	pxor	xmm0, xmm0
	movsd	xmm4, QWORD PTR .LC19[rip]
	cvtsi2sd	xmm0, rax
	movapd	xmm3, xmm0
	cmpnlesd	xmm3, xmm1
	andpd	xmm3, xmm4
	subsd	xmm0, xmm3
	andpd	xmm0, xmm2
	andnpd	xmm2, xmm1
	movapd	xmm1, xmm0
	orpd	xmm1, xmm2
.L5847:
	cvttsd2si	rsi, xmm1
	mov	eax, 1
	test	rsi, rsi
	cmovle	rsi, rax
	xor	edi, edi
	call	fb_PrintTab@PLT
	cmp	QWORD PTR 24[r14], 2
	jne	.L5874
.L6991:
	xor	edi, edi
	mov	esi, 2
	call	fb_PrintVoid@PLT
	xor	esi, esi
	xor	edi, edi
	call	fb_PrintVoid@PLT
	jmp	.L5874
	.p2align 4,,10
	.p2align 3
.L6988:
	call	EVALUATE
	movsd	xmm2, QWORD PTR .LC17[rip]
	movq	xmm0, r15
	movsd	xmm1, QWORD PTR 24[rax]
	andpd	xmm0, xmm1
	ucomisd	xmm2, xmm0
	jbe	.L5851
	cvttsd2si	rax, xmm1
	pxor	xmm0, xmm0
	movq	xmm4, r15
	movsd	xmm3, QWORD PTR .LC19[rip]
	cvtsi2sd	xmm0, rax
	movapd	xmm2, xmm0
	cmpnlesd	xmm2, xmm1
	andpd	xmm2, xmm3
	subsd	xmm0, xmm2
	movq	xmm2, r15
	andnpd	xmm2, xmm1
	andpd	xmm0, xmm4
	movapd	xmm1, xmm0
	orpd	xmm1, xmm2
.L5851:
	cvttsd2si	rdi, xmm1
	test	rdi, rdi
	jle	.L5872
	call	fb_SPACE@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	jmp	.L5872
.L6989:
	call	EVALUATE
	mov	rdi, rax
	call	PARSECOLORVAL_
	mov	rdi, QWORD PTR 8[r14]
	mov	r12, rax
	test	rdi, rdi
	je	.L6993
	call	EVALUATE
	mov	rdi, rax
	call	PARSECOLORVAL_
	xor	edx, edx
	mov	edi, r12d
	mov	esi, eax
	call	fb_Color@PLT
	jmp	.L5872
.L6954:
	cmp	BYTE PTR G_BATCHMODE$[rip], 0
	jne	.L5883
	lea	rax, 528[rsp]
	mov	QWORD PTR 16[rsp], r13
	lea	r14, 320[rsp]
	movq	xmm7, rax
	mov	QWORD PTR 8[rsp], rax
	lea	rax, 8[r13]
	mov	QWORD PTR 64[rsp], rax
	lea	rax, .LC23[rip]
	punpcklqdq	xmm7, xmm7
	mov	QWORD PTR 32[rsp], rax
	movaps	XMMWORD PTR 48[rsp], xmm7
	.p2align 4,,10
	.p2align 3
.L5884:
.L5904:
	mov	rbx, QWORD PTR 64[rsp]
	mov	rsi, -1
	mov	rdi, rbx
	call	fb_StrLen@PLT
	test	rax, rax
	jle	.L5905
	xor	edx, edx
	mov	rsi, rbx
	xor	edi, edi
	call	fb_PrintString@PLT
.L5905:
	mov	rax, QWORD PTR 16[rsp]
	cmp	BYTE PTR 809[rax], 0
	je	.L5906
	mov	esi, 2
	lea	rdi, .LC401[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
.L5906:
	mov	rax, QWORD PTR 16[rsp]
	pxor	xmm0, xmm0
	xor	esi, esi
	mov	rdi, QWORD PTR 32[rsp]
	mov	QWORD PTR 16[r14], 0
	movaps	XMMWORD PTR [r14], xmm0
	cmp	BYTE PTR 810[rax], 0
	jne	.L5907
	call	fb_StrAllocTempDescZEx@PLT
	mov	r9d, -1
	mov	rdi, rax
.L6909:
.L5908:
	xor	r8d, r8d
	xor	ecx, ecx
	mov	rdx, -1
	mov	rsi, r14
	call	fb_LineInput@PLT
	mov	rax, QWORD PTR 16[rsp]
	cmp	QWORD PTR 800[rax], 1
	je	.L5909
.L5912:
	mov	rdi, QWORD PTR 8[rsp]
	xor	eax, eax
	mov	ecx, 96
	xor	r8d, r8d
	movdqa	xmm7, XMMWORD PTR 48[rsp]
	mov	rdx, QWORD PTR 32[rsp]
	mov	rsi, -1
	mov	QWORD PTR 512[rsp], 31
	rep stosq
	mov	ecx, 1
	mov	ebp, 1
	movdqa	xmm4, XMMWORD PTR .LC402[rip]
	movdqa	xmm5, XMMWORD PTR .LC403[rip]
	lea	rax, 352[rsp]
	movaps	XMMWORD PTR 448[rsp], xmm7
	movdqa	xmm7, XMMWORD PTR .LC404[rip]
	mov	rdi, rax
	movaps	XMMWORD PTR 464[rsp], xmm4
	movaps	XMMWORD PTR 480[rsp], xmm5
	movaps	XMMWORD PTR 496[rsp], xmm7
	mov	QWORD PTR [rsp], rax
	call	fb_StrInit@PLT
	mov	rsi, -1
	mov	rdi, r14
	call	fb_StrLen@PLT
	mov	rbx, QWORD PTR 8[rsp]
	mov	r13, rax
	test	rax, rax
	jle	.L5911
	mov	ebx, 1
	xor	r12d, r12d
	xor	r15d, r15d
	lea	rbp, 416[rsp]
	jmp	.L5910
	.p2align 4,,10
	.p2align 3
.L6730:
	xor	r12d, 1
.L5916:
	mov	rdi, rbp
	add	rbx, 1
	call	fb_StrDelete@PLT
	cmp	r13, rbx
	jl	.L6994
.L5910:
	mov	edx, 1
	mov	rsi, rbx
	mov	rdi, r14
	call	fb_StrMid@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, rbp
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	ecx, 2
	lea	rdx, .LC29[rip]
	mov	rdi, rbp
	mov	rsi, -1
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L6730
	lea	rdx, .LC52[rip]
	mov	ecx, 2
	mov	rsi, -1
	mov	rdi, rbp
	call	fb_StrCompare@PLT
	mov	edx, eax
	lea	eax, -1[r12]
	test	edx, edx
	movsx	eax, al
	mov	edx, 0
	cmovne	eax, edx
	test	eax, eax
	jne	.L6995
	mov	rdi, QWORD PTR [rsp]
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdx, rbp
	mov	rsi, -1
	call	fb_StrConcatAssign@PLT
	jmp	.L5916
.L6953:
	mov	rdi, QWORD PTR 32[rsp]
	xor	esi, esi
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	mov	edi, r14d
	mov	rsi, rax
	call	fb_PrintString@PLT
	jmp	.L5844
.L6964:
.L6057:
	mov	rax, QWORD PTR G_CALLDEPTH$[rip]
	test	rax, rax
	jle	.L6996
	lea	rbp, G_CALLSTACK$[rip]
	lea	rdx, -5[rax+rax*4]
	mov	rdx, QWORD PTR 0[rbp+rdx*8]
	lea	rcx, [rdx+rdx*8]
	lea	rsi, [rdx+rcx*4]
	mov	rdx, QWORD PTR G_PROCS$[rip]
	mov	rbx, rsi
	sal	rbx, 4
	cmp	BYTE PTR 48[rbx+rdx], 0
	je	.L6065
	mov	rdi, QWORD PTR 8[r13]
	mov	rcx, rdi
	neg	rcx
	sbb	edx, edx
	test	edx, edx
	je	.L6065
	call	EVALUATE
	pxor	xmm0, xmm0
	lea	r12, 528[rsp]
	mov	QWORD PTR 544[rsp], 0
	mov	rdi, rax
	movaps	XMMWORD PTR 528[rsp], xmm0
	call	ENCODEVALUEFORVARS_
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, r12
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrAssign@PLT
	add	rbx, QWORD PTR G_PROCS$[rip]
	mov	rdi, QWORD PTR G_VARS$[rip]
	mov	rdx, r12
	mov	rsi, rbx
	add	rsi, 24
	call	MAPPUT_
	mov	rdi, r12
	call	fb_StrDelete@PLT
	mov	rax, QWORD PTR G_CALLDEPTH$[rip]
.L6064:
.L6065:
	lea	rax, [rax+rax*4]
	mov	BYTE PTR -8[rbp+rax*8], 1
	jmp	.L5878
.L5827:
	call	fb_PrintUsingInit@PLT
	movsd	xmm0, QWORD PTR 24[r13]
	mov	edi, ebx
	xor	esi, esi
	call	fb_PrintUsingDouble@PLT
	mov	edi, ebx
	call	fb_PrintUsingEnd@PLT
	jmp	.L5839
.L5859:
	call	fb_PrintUsingInit@PLT
	movsd	xmm0, QWORD PTR 24[r12]
	xor	edi, edi
	xor	esi, esi
	call	fb_PrintUsingDouble@PLT
	xor	edi, edi
	call	fb_PrintUsingEnd@PLT
	jmp	.L5871
.L6992:
	mov	esi, 1
	xor	edi, edi
	call	fb_PrintVoid@PLT
	jmp	.L5877
.L5883:
	mov	r14, QWORD PTR 800[r13]
	sub	r14, 1
	js	.L5878
	lea	rbp, .LC47[rip]
	lea	rax, 528[rsp]
	xor	r12d, r12d
	mov	QWORD PTR [rsp], rbp
	lea	rbx, 32[r13]
	lea	r15, .LC400[rip]
	mov	rbp, rax
	lea	r13, 448[rsp]
	.p2align 4,,10
	.p2align 3
.L5900:
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdx, rbx
	mov	rdi, r13
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	esi, 1
	mov	rdi, r13
	call	fb_RIGHT@PLT
	mov	rdx, QWORD PTR [rsp]
	mov	ecx, 2
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L6997
	pxor	xmm7, xmm7
	xor	r8d, r8d
	mov	ecx, 2
	mov	rdi, rbp
	mov	QWORD PTR 16[rbp], 0
	add	r12, 1
	add	rbx, 24
	lea	rdx, .LC399[rip]
	movaps	XMMWORD PTR 0[rbp], xmm7
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR G_VARS$[rip]
	mov	rdx, rbp
	mov	rsi, r13
	call	MAPPUT_
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	mov	rdi, r13
	call	fb_StrDelete@PLT
	cmp	r14, r12
	jge	.L5900
	jmp	.L5878
.L6955:
	lea	rbx, 528[rsp]
	xor	r8d, r8d
	mov	ecx, 1
	mov	rsi, -1
	lea	rdx, .LC23[rip]
	mov	rdi, rbx
	mov	QWORD PTR [rsp], r11
	mov	QWORD PTR 8[rsp], rbx
	call	fb_StrInit@PLT
	mov	edi, r12d
	call	fb_FileEof@PLT
	mov	r11, QWORD PTR [rsp]
	cmp	eax, -1
	je	.L5892
	xor	ecx, ecx
	mov	rdx, -1
	mov	rsi, rbx
	mov	edi, r12d
	call	fb_FileLineInput@PLT
	mov	r11, QWORD PTR [rsp]
.L5892:
	mov	rbx, QWORD PTR 8[rsp]
	mov	rdi, QWORD PTR G_VARS$[rip]
	lea	rsi, 32[r11]
	mov	rdx, rbx
	call	MAPPUT_
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	jmp	.L5878
.L6993:
	mov	edx, 2
	xor	esi, esi
	mov	edi, eax
	call	fb_Color@PLT
	jmp	.L5872
.L6957:
	pxor	xmm0, xmm0
	xor	esi, esi
	mov	rdi, rbp
	mov	QWORD PTR 40[rsp], r11
	mov	BYTE PTR [rsp], r10b
	lea	r13, 384[rsp]
	movaps	XMMWORD PTR 384[rsp], xmm0
	mov	QWORD PTR 400[rsp], 0
	call	fb_StrLcase2@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, r13
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR G_STRVARS$[rip]
	mov	rsi, r13
	call	MAPGET_
	mov	ecx, 2
	lea	rdx, .LC399[rip]
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	mov	rdi, r13
	cmp	eax, 1
	sbb	rbx, rbx
	call	fb_StrDelete@PLT
	test	rbx, rbx
	mov	r11, QWORD PTR 40[rsp]
	movzx	r10d, BYTE PTR [rsp]
	setne	BYTE PTR 8[rsp]
	jmp	.L5932
.L5943:
.L6020:
	cmp	QWORD PTR 32[r11], 0
	jne	.L6002
	test	rbx, rbx
	je	.L6019
.L6001:
	mov	rax, QWORD PTR 32[rsp]
	cmp	BYTE PTR [rax], 0
	jne	.L6037
	add	rax, 32
	mov	rdi, QWORD PTR G_VARS$[rip]
	mov	rsi, rbp
	mov	rdx, rax
	call	MAPPUT_
.L6034:
.L6038:
	mov	rdi, QWORD PTR 16[rsp]
	call	fb_StrDelete@PLT
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	jmp	.L5878
	.p2align 4,,10
	.p2align 3
.L6995:
	mov	rdi, QWORD PTR [rsp]
	lea	rax, 1[r15]
	mov	QWORD PTR 40[rsp], rax
	call	fb_TRIM@PLT
	mov	rcx, QWORD PTR 8[rsp]
	xor	r8d, r8d
	mov	rsi, -1
	mov	rdx, rax
	lea	rax, [r15+r15*2]
	lea	rdi, [rcx+rax*8]
	mov	rcx, -1
	call	fb_StrAssign@PLT
	mov	rdx, QWORD PTR 32[rsp]
	mov	rdi, QWORD PTR [rsp]
	xor	r8d, r8d
	mov	ecx, 1
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	r15, QWORD PTR 40[rsp]
	jmp	.L5916
	.p2align 4,,10
	.p2align 3
.L6994:
	mov	rcx, QWORD PTR 8[rsp]
	lea	rax, [r15+r15*2]
	lea	rbp, 1[r15]
	lea	rbx, [rcx+rax*8]
.L5911:
	mov	rdi, QWORD PTR [rsp]
	call	fb_TRIM@PLT
	mov	rdi, rbx
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	rax, QWORD PTR 16[rsp]
	mov	rbx, QWORD PTR 800[rax]
	cmp	rbx, rbp
	jle	.L6998
	mov	esi, 16
	lea	rdi, .LC405[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	rdi, QWORD PTR [rsp]
	call	fb_StrDelete@PLT
	lea	rdi, 448[rsp]
	call	fb_ArrayDestructStr@PLT
	mov	rdi, r14
	call	fb_StrDelete@PLT
	jmp	.L5884
	.p2align 4,,10
	.p2align 3
.L5907:
	call	fb_StrAllocTempDescZEx@PLT
	xor	r9d, r9d
	mov	rdi, rax
	jmp	.L6909
	.p2align 4,,10
	.p2align 3
.L6997:
	pxor	xmm5, xmm5
	xor	r8d, r8d
	mov	ecx, 5
	mov	rdx, r15
	movaps	XMMWORD PTR 0[rbp], xmm5
	mov	rdi, rbp
	add	r12, 1
	add	rbx, 24
	mov	QWORD PTR 16[rbp], 0
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR G_VARS$[rip]
	mov	rdx, rbp
	mov	rsi, r13
	call	MAPPUT_
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	mov	rdi, r13
	call	fb_StrDelete@PLT
	cmp	r12, r14
	jle	.L5900
	jmp	.L5878
.L5909:
	lea	rbx, 32[rax]
	mov	esi, 1
	mov	rdi, rbx
	call	fb_RIGHT@PLT
	mov	ecx, 2
	lea	rdx, .LC47[rip]
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L5912
	mov	rdi, QWORD PTR G_VARS$[rip]
	mov	rdx, r14
	mov	rsi, rbx
	call	MAPPUT_
	mov	rdi, r14
	call	fb_StrDelete@PLT
	jmp	.L5878
.L6951:
	cmp	BYTE PTR 1[r13], 0
	jne	.L6999
	cmp	BYTE PTR 3[r13], 0
	jne	.L7000
	cmp	BYTE PTR 2[r13], 0
	jne	.L7001
	cmp	BYTE PTR 0[r13], 0
	jne	.L7002
	lea	rsi, 32[r13]
	xor	edx, edx
	mov	edi, ebx
	call	fb_PrintString@PLT
	jmp	.L5839
.L5813:
	mov	QWORD PTR G_CURRSTMT$[rip], 99999999
	mov	rdi, r13
	call	fb_StrDelete@PLT
	mov	r10d, 1
	jmp	.L5803
.L6990:
	cmp	BYTE PTR 1[r12], 0
	jne	.L7003
	cmp	BYTE PTR 3[r12], 0
	jne	.L7004
	cmp	BYTE PTR 2[r12], 0
	jne	.L7005
	cmp	BYTE PTR [r12], 0
	jne	.L7006
.L5869:
	mov	rax, QWORD PTR G_FGCOLOR$[rip]
	xor	edx, edx
	mov	edi, 7
	mov	esi, DWORD PTR G_BGCOLOR$[rip]
	test	rax, rax
	cmovne	rdi, rax
	call	fb_Color@PLT
	lea	rsi, 32[r12]
	xor	edx, edx
	xor	edi, edi
	call	fb_PrintString@PLT
	jmp	.L5871
.L6963:
.L6055:
	mov	rax, QWORD PTR GOSUBTOP$[rip]
	mov	rcx, QWORD PTR G_CURRSTMT$[rip]
	lea	r15, 8[r13]
	pxor	xmm0, xmm0
	mov	rdi, r15
	lea	rbp, 448[rsp]
	lea	r12, 528[rsp]
	add	rax, 1
	lea	rdx, 1[rcx]
	lea	rcx, GOSUBSTACK$[rip]
	mov	QWORD PTR [rcx+rax*8], rdx
	mov	rcx, QWORD PTR FORTOP$[rip]
	lea	rdx, GOSUBFORTOP$[rip]
	mov	QWORD PTR GOSUBTOP$[rip], rax
	mov	QWORD PTR [rdx+rax*8], rcx
	mov	rcx, QWORD PTR LOOPTOP$[rip]
	lea	rdx, GOSUBLOOPTOP$[rip]
	mov	QWORD PTR [rdx+rax*8], rcx
	movaps	XMMWORD PTR 448[rsp], xmm0
	mov	QWORD PTR 464[rsp], 0
	call	fb_TRIM@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, rbp
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR G_LBLS$[rip]
	mov	rsi, rbp
	call	MAPGET_
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, r12
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	mov	ecx, 1
	lea	rdx, .LC23[rip]
	mov	rdi, r12
	mov	rsi, -1
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L6058
	mov	esi, 15
	lea	rdi, .LC418[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	xor	edi, edi
	mov	edx, 1
	mov	rsi, r15
	call	fb_PrintString@PLT
	mov	rdi, r12
	call	fb_StrDelete@PLT
	jmp	.L5878
.L6998:
	sub	rbx, 1
	mov	r11, rax
	mov	QWORD PTR 8[rsp], rbx
	js	.L5920
	lea	r12, 32[rax]
	lea	rax, 496[rsp]
	xor	r13d, r13d
	sub	rax, r11
	lea	rbp, .LC47[rip]
	lea	rbx, 384[rsp]
	mov	QWORD PTR 16[rsp], rax
	jmp	.L5921
	.p2align 4,,10
	.p2align 3
.L5923:
	mov	rdi, rdx
	pxor	xmm0, xmm0
	mov	QWORD PTR 432[rsp], 0
	lea	r15, 416[rsp]
	movaps	XMMWORD PTR 416[rsp], xmm0
	call	fb_VAL@PLT
	call	fb_DoubleToStr@PLT
	mov	rdi, rax
	call	fb_TRIM@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, r15
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR G_VARS$[rip]
	mov	rdx, r15
	mov	rsi, rbx
	call	MAPPUT_
	mov	rdi, r15
	call	fb_StrDelete@PLT
.L6910:
	mov	rdi, rbx
	add	r13, 1
	add	r12, 24
	call	fb_StrDelete@PLT
	cmp	QWORD PTR 8[rsp], r13
	jl	.L5920
.L5921:
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdx, r12
	mov	rdi, rbx
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	esi, 1
	mov	rdi, rbx
	call	fb_RIGHT@PLT
	mov	ecx, 2
	mov	rdx, rbp
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	mov	rcx, QWORD PTR 16[rsp]
	lea	rdx, [rcx+r12]
	test	eax, eax
	jne	.L5923
	mov	rdi, QWORD PTR G_VARS$[rip]
	mov	rsi, rbx
	call	MAPPUT_
	jmp	.L6910
.L5920:
	mov	rdi, QWORD PTR [rsp]
	call	fb_StrDelete@PLT
	lea	rdi, 448[rsp]
	call	fb_ArrayDestructStr@PLT
	mov	rdi, r14
	call	fb_StrDelete@PLT
	jmp	.L5878
.L6999:
	pxor	xmm0, xmm0
	ucomisd	xmm0, QWORD PTR 24[r13]
	mov	r8d, 0
	lea	r13, 528[rsp]
	jp	.L5830
	jne	.L5830
	mov	ecx, 6
	lea	rdx, .LC212[rip]
	mov	rsi, -1
	mov	rdi, r13
	call	fb_StrInit@PLT
.L5832:
	mov	edi, ebx
	xor	edx, edx
	mov	rsi, r13
	call	fb_PrintString@PLT
	mov	rdi, r13
	call	fb_StrDelete@PLT
	jmp	.L5839
.L7003:
	pxor	xmm0, xmm0
	ucomisd	xmm0, QWORD PTR 24[r12]
	mov	edx, 2
	mov	esi, 0
	jp	.L5863
	jne	.L5863
	mov	edi, 12
	call	fb_Color@PLT
	mov	esi, 5
	lea	rdi, .LC212[rip]
.L6907:
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	jmp	.L5871
.L6058:
	mov	rdi, r12
	call	fb_VAL@PLT
	call	nearbyint@PLT
	mov	rdi, r12
	cvttsd2si	rax, xmm0
	mov	QWORD PTR G_CURRSTMT$[rip], rax
	call	fb_StrDelete@PLT
	jmp	.L6935
.L6947:
	test	bpl, bpl
	jne	.L5878
	mov	rax, QWORD PTR 56[r13]
	test	rax, rax
	js	.L5878
.L6926:
	mov	QWORD PTR G_CURRSTMT$[rip], rax
	jmp	.L6935
.L6052:
	mov	rdi, r12
	lea	rbx, 448[rsp]
	lea	rbp, 528[rsp]
	call	fb_TRIM@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, rbx
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	rdi, QWORD PTR G_LBLS$[rip]
	mov	rsi, rbx
	call	MAPGET_
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, rbp
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	ecx, 1
	lea	rdx, .LC23[rip]
	mov	rdi, rbp
	mov	rsi, -1
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L6053
	mov	esi, 15
	lea	rdi, .LC418[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	edx, 1
	mov	rsi, rbx
	xor	edi, edi
	call	fb_PrintString@PLT
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	jmp	.L5878
.L6996:
	mov	rax, QWORD PTR GOSUBTOP$[rip]
	test	rax, rax
	js	.L7007
	lea	rdx, GOSUBFORTOP$[rip]
	mov	rdx, QWORD PTR [rdx+rax*8]
	mov	QWORD PTR FORTOP$[rip], rdx
	lea	rdx, GOSUBLOOPTOP$[rip]
	mov	rdx, QWORD PTR [rdx+rax*8]
	mov	QWORD PTR LOOPTOP$[rip], rdx
	lea	rdx, GOSUBSTACK$[rip]
	mov	rdx, QWORD PTR [rdx+rax*8]
	sub	rax, 1
	mov	QWORD PTR GOSUBTOP$[rip], rax
	mov	QWORD PTR G_CURRSTMT$[rip], rdx
	jmp	.L6935
.L6966:
.L6067:
	mov	rax, QWORD PTR FORTOP$[rip]
	test	rax, rax
	js	.L6070
	lea	rdx, [rax+rax*4]
	lea	rbx, FORSTACK$[rip]
	lea	rdx, [rax+rdx*2]
	lea	rbp, 64[rbx]
	sal	rdx, 3
	cmp	BYTE PTR [rbx+rdx], 0
	je	.L7008
	lea	r12, FORSTACK$[rip+56]
	movsd	xmm2, QWORD PTR .LC20[rip]
	movsd	xmm3, QWORD PTR .LC17[rip]
	lea	rsi, [r12+rdx]
	mov	rcx, QWORD PTR [rsi]
	add	rcx, 1
	mov	QWORD PTR [rsi], rcx
	movsd	xmm1, QWORD PTR 0[rbp+rdx]
	movapd	xmm0, xmm1
	andpd	xmm0, xmm2
	ucomisd	xmm3, xmm0
	jbe	.L6075
	cvttsd2si	rsi, xmm1
	pxor	xmm0, xmm0
	movsd	xmm4, QWORD PTR .LC19[rip]
	cvtsi2sd	xmm0, rsi
	movapd	xmm3, xmm0
	cmpnlesd	xmm3, xmm1
	andpd	xmm3, xmm4
	subsd	xmm0, xmm3
	andpd	xmm0, xmm2
	andnpd	xmm2, xmm1
	movapd	xmm1, xmm0
	orpd	xmm1, xmm2
.L6075:
	pxor	xmm0, xmm0
	cvtsi2sd	xmm0, rcx
	comisd	xmm0, xmm1
	jbe	.L7009
	sub	rax, 1
	mov	QWORD PTR FORTOP$[rip], rax
	mov	rax, QWORD PTR LOOPTOP$[rip]
	test	rax, rax
	js	.L5878
	sub	rax, 1
	mov	QWORD PTR LOOPTOP$[rip], rax
	jmp	.L5878
.L6958:
	mov	rdi, QWORD PTR G_VARS$[rip]
	mov	rsi, rbp
	mov	QWORD PTR 48[rsp], r11
	lea	r14, .LC57[rip]
	call	MAPGET_
	xor	r8d, r8d
	mov	rcx, -1
	mov	rsi, -1
	mov	rdx, rax
	lea	rax, 416[rsp]
	mov	rdi, rax
	mov	QWORD PTR [rsp], rax
	call	fb_StrInit@PLT
	mov	r15, QWORD PTR 40[rsp]
	mov	ecx, 3
	lea	rdx, .LC69[rip]
	mov	rsi, -1
	mov	rdi, r15
	call	fb_StrCompare@PLT
	mov	ecx, 3
	mov	rdx, r14
	mov	rdi, r15
	mov	rsi, -1
	mov	r13d, eax
	call	fb_StrCompare@PLT
	mov	ecx, DWORD PTR 8[rsp]
	test	eax, eax
	sete	al
	movzx	eax, al
	and	eax, ecx
	neg	eax
	cmp	r13d, 1
	sbb	edx, edx
	or	eax, edx
	je	.L7010
	mov	rax, QWORD PTR 32[rsp]
	test	rbx, rbx
	sete	r10b
	or	r10b, BYTE PTR [rax]
	mov	BYTE PTR 8[rsp], r10b
	jne	.L5948
	mov	r15, QWORD PTR [rsp]
	add	rax, 32
	pxor	xmm0, xmm0
	lea	rdi, 448[rsp]
	mov	rcx, rax
	mov	r8, -1
	mov	rdx, -1
	movaps	XMMWORD PTR 528[rsp], xmm0
	mov	rsi, r15
	movaps	XMMWORD PTR 448[rsp], xmm0
	lea	rbx, 528[rsp]
	mov	QWORD PTR 544[rsp], 0
	mov	QWORD PTR 464[rsp], 0
	call	fb_StrConcat@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, rbx
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR G_VARS$[rip]
	mov	rdx, rbx
	mov	rsi, rbp
	call	MAPPUT_
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	mov	rdi, r15
	call	fb_StrDelete@PLT
	mov	rdi, QWORD PTR 16[rsp]
	call	fb_StrDelete@PLT
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	movzx	r10d, BYTE PTR 8[rsp]
	jmp	.L5803
.L5830:
	mov	ecx, 5
	lea	rdx, .LC211[rip]
	mov	rsi, -1
	mov	rdi, r13
	call	fb_StrInit@PLT
	jmp	.L5832
.L5863:
	mov	edi, 10
	call	fb_Color@PLT
	mov	esi, 4
	lea	rdi, .LC211[rip]
	jmp	.L6907
.L7011:
	mov	rsi, rbp
	mov	QWORD PTR [rsp], r11
	call	MAPGET_
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, r13
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	r15, QWORD PTR 40[rsp]
	mov	ecx, 3
	lea	rdx, .LC69[rip]
	mov	rsi, -1
	mov	rdi, r15
	call	fb_StrCompare@PLT
	mov	ecx, 3
	lea	rdx, .LC57[rip]
	mov	rdi, r15
	mov	rsi, -1
	mov	r14d, eax
	call	fb_StrCompare@PLT
	mov	ecx, DWORD PTR 8[rsp]
	mov	r11, QWORD PTR [rsp]
	test	eax, eax
	sete	al
	movzx	eax, al
	and	eax, ecx
	neg	eax
	cmp	r14d, 1
	sbb	edx, edx
	or	eax, edx
	jne	.L5997
.L5996:
	mov	esi, 17
	lea	rdi, .LC411[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	rsi, QWORD PTR 40[rsp]
	xor	edi, edi
	xor	edx, edx
	call	fb_PrintString@PLT
	mov	esi, 2
	lea	rdi, .LC336[rip]
.L6912:
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	edx, 1
	mov	rsi, rbp
	xor	edi, edi
	call	fb_PrintString@PLT
	mov	rdi, r13
	mov	QWORD PTR G_CURRSTMT$[rip], 99999999
	call	fb_StrDelete@PLT
	mov	rdi, QWORD PTR 16[rsp]
	call	fb_StrDelete@PLT
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	jmp	.L6935
.L6959:
	mov	rdi, QWORD PTR G_VARS$[rip]
	test	rbx, rbx
	jne	.L7011
	mov	rsi, rbp
	mov	QWORD PTR 64[rsp], r11
	call	MAPGET_
	mov	rdi, rax
	call	fb_VAL@PLT
	mov	r11, QWORD PTR 64[rsp]
	movsd	QWORD PTR [rsp], xmm0
	jmp	.L5998
.L6956:
	add	rax, 8
	xor	esi, esi
	mov	BYTE PTR [rsp], r10b
	lea	rbx, 192[rsp]
	mov	rdi, rax
	movaps	XMMWORD PTR 192[rsp], xmm0
	mov	QWORD PTR 208[rsp], 0
	mov	QWORD PTR 48[rsp], rax
	call	fb_StrLcase2@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, rbx
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR G_VARTYPES$[rip]
	mov	rsi, rbx
	call	MAPGET_
	xor	r8d, r8d
	mov	rcx, -1
	mov	rsi, -1
	mov	rdx, rax
	lea	rax, 224[rsp]
	mov	rdi, rax
	mov	r15, rax
	mov	QWORD PTR 32[rsp], rax
	call	fb_StrInit@PLT
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	mov	rdx, QWORD PTR 16[rsp]
	mov	rcx, -1
	mov	rdi, r15
	mov	rsi, -1
	call	fb_StrCompare@PLT
	movzx	r10d, BYTE PTR [rsp]
	test	eax, eax
	jne	.L7012
	mov	rdi, QWORD PTR 16[rsp]
	mov	BYTE PTR [rsp], r10b
	call	TYPEFINDDEF_
	movzx	r10d, BYTE PTR [rsp]
	imul	rdx, rax, 1824
	mov	rax, QWORD PTR G_TYPEDEFS$[rip]
	mov	rcx, QWORD PTR 1816[rdx+rax]
	sub	rcx, 1
	mov	QWORD PTR 72[rsp], rcx
	js	.L5939
	lea	rcx, 528[rsp]
	lea	rbx, 352[rsp]
	mov	QWORD PTR 64[rsp], rbp
	xor	r9d, r9d
	lea	rsi, 24[rdx]
	mov	QWORD PTR 8[rsp], rcx
	lea	rcx, 416[rsp]
	mov	QWORD PTR [rsp], rbx
	lea	r13, 448[rsp]
	lea	r14, 320[rsp]
	mov	rbp, rcx
	mov	QWORD PTR 80[rsp], rsi
	lea	rbx, 384[rsp]
	lea	r15, 256[rsp]
	mov	BYTE PTR 95[rsp], r10b
	lea	r12, 288[rsp]
	jmp	.L5941
.L7013:
	mov	rax, QWORD PTR G_TYPEDEFS$[rip]
.L5941:
	lea	rdx, 0[0+r9*8]
	mov	rcx, QWORD PTR 80[rsp]
	mov	rdi, QWORD PTR 8[rsp]
	xor	r8d, r8d
	sub	rdx, r9
	mov	rsi, -1
	mov	QWORD PTR 40[rsp], r9
	lea	rdx, [rcx+rdx*8]
	mov	rcx, -1
	add	rdx, rax
	call	fb_StrInit@PLT
	mov	rax, QWORD PTR [rsp]
	pxor	xmm3, xmm3
	mov	QWORD PTR 16[r13], 0
	mov	rsi, QWORD PTR 48[rsp]
	movaps	XMMWORD PTR 0[r13], xmm3
	mov	r8d, 2
	lea	rcx, .LC40[rip]
	movaps	XMMWORD PTR 0[rbp], xmm3
	mov	rdx, -1
	mov	rdi, rax
	mov	QWORD PTR 16[rbp], 0
	mov	QWORD PTR 16[rax], 0
	movaps	XMMWORD PTR [rax], xmm3
	call	fb_StrConcat@PLT
	mov	QWORD PTR 16[rbx], 0
	pxor	xmm3, xmm3
	mov	rcx, QWORD PTR 8[rsp]
	movaps	XMMWORD PTR [rbx], xmm3
	mov	rsi, rax
	mov	r8, -1
	mov	rdi, rbx
	mov	rdx, -1
	call	fb_StrConcat@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, rbp
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR G_VARS$[rip]
	mov	rsi, rbp
	call	MAPGET_
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, r13
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	QWORD PTR 16[r14], 0
	pxor	xmm3, xmm3
	mov	rdi, r15
	mov	rsi, QWORD PTR 64[rsp]
	movaps	XMMWORD PTR [r14], xmm3
	mov	r8d, 2
	lea	rcx, .LC40[rip]
	mov	QWORD PTR 16[r15], 0
	mov	rdx, -1
	movaps	XMMWORD PTR [r15], xmm3
	call	fb_StrConcat@PLT
	pxor	xmm3, xmm3
	mov	rdi, r12
	mov	QWORD PTR 16[r12], 0
	mov	rcx, QWORD PTR 8[rsp]
	movaps	XMMWORD PTR [r12], xmm3
	mov	rsi, rax
	mov	r8, -1
	mov	rdx, -1
	call	fb_StrConcat@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, r14
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR G_VARS$[rip]
	mov	rdx, r13
	mov	rsi, r14
	call	MAPPUT_
	mov	rdi, r13
	call	fb_StrDelete@PLT
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	mov	rdi, r14
	call	fb_StrDelete@PLT
	mov	rdi, QWORD PTR 8[rsp]
	call	fb_StrDelete@PLT
	mov	r9, QWORD PTR 40[rsp]
	add	r9, 1
	cmp	QWORD PTR 72[rsp], r9
	jge	.L7013
	movzx	r10d, BYTE PTR 95[rsp]
	mov	rbp, QWORD PTR 64[rsp]
.L5939:
	mov	rdi, QWORD PTR 32[rsp]
	mov	BYTE PTR [rsp], r10b
	call	fb_StrDelete@PLT
	mov	rdi, QWORD PTR 16[rsp]
	call	fb_StrDelete@PLT
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	movzx	r10d, BYTE PTR [rsp]
	jmp	.L5803
.L6965:
.L6060:
	mov	rdi, QWORD PTR 32[r13]
	mov	QWORD PTR [rsp], r13
	lea	r14, 528[rsp]
	call	EVALUATE
	mov	r11, QWORD PTR [rsp]
	mov	rbx, rax
	mov	rdi, QWORD PTR 40[r11]
	call	EVALUATE
	mov	r11, QWORD PTR [rsp]
	mov	r12, rax
	mov	rdi, QWORD PTR 48[r11]
	call	EVALUATE
	pxor	xmm1, xmm1
	mov	QWORD PTR 544[rsp], 0
	movaps	XMMWORD PTR 528[rsp], xmm1
	movsd	xmm0, QWORD PTR 24[rbx]
	mov	rbp, rax
	lea	rbx, 448[rsp]
	call	fb_DoubleToStr@PLT
	mov	rdi, rax
	call	fb_TRIM@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, r14
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	r11, QWORD PTR [rsp]
	pxor	xmm1, xmm1
	mov	QWORD PTR 464[rsp], 0
	movaps	XMMWORD PTR 448[rsp], xmm1
	lea	r13, 8[r11]
	mov	rdi, r13
	call	fb_TRIM@PLT
	xor	r8d, r8d
	mov	rdi, rbx
	mov	rcx, -1
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR G_VARS$[rip]
	mov	rsi, rbx
	mov	rdx, r14
	call	MAPPUT_
	mov	rdi, r14
	call	fb_StrDelete@PLT
	mov	rdi, rbx
	lea	rbx, FORSTACK$[rip]
	call	fb_StrDelete@PLT
	mov	rax, QWORD PTR FORTOP$[rip]
	lea	rdi, 8[rbx]
	xor	r8d, r8d
	mov	rcx, -1
	mov	rsi, -1
	add	rax, 1
	lea	rdx, [rax+rax*4]
	mov	QWORD PTR FORTOP$[rip], rax
	lea	rax, [rax+rdx*2]
	mov	rdx, r13
	sal	rax, 3
	mov	BYTE PTR [rax+rbx], 0
	add	rdi, rax
	call	fb_StrAssign@PLT
	mov	rax, QWORD PTR FORTOP$[rip]
	movsd	xmm0, QWORD PTR 24[r12]
	mov	rcx, QWORD PTR G_CURRSTMT$[rip]
	mov	r11, QWORD PTR [rsp]
	lea	rdx, [rax+rax*4]
	lea	rax, [rax+rdx*2]
	lea	rdx, 1[rcx]
	sal	rax, 3
	movsd	QWORD PTR 64[rbx+rax], xmm0
	movsd	xmm0, QWORD PTR 24[rbp]
	mov	QWORD PTR 80[rbx+rax], rdx
	lea	rdx, LOOPSTACK$[rip]
	movsd	QWORD PTR 72[rbx+rax], xmm0
	mov	rax, QWORD PTR LOOPTOP$[rip]
	add	rax, 1
	mov	QWORD PTR LOOPTOP$[rip], rax
	sal	rax, 4
	mov	BYTE PTR [rax+rdx], 1
	mov	rcx, QWORD PTR 56[r11]
	mov	QWORD PTR 8[rax+rdx], rcx
	jmp	.L5878
.L7000:
	mov	rsi, QWORD PTR 16[r13]
	mov	rdi, QWORD PTR 8[r13]
	call	RFORMAT_
	xor	edx, edx
	mov	edi, ebx
	mov	rsi, rax
	call	fb_PrintString@PLT
	jmp	.L5839
.L7004:
	mov	edx, 2
	xor	esi, esi
	mov	edi, 13
	call	fb_Color@PLT
	mov	rsi, QWORD PTR 16[r12]
	mov	rdi, QWORD PTR 8[r12]
	call	RFORMAT_
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	jmp	.L5871
.L5984:
	mov	esi, 23
	lea	rdi, .LC196[rip]
	jmp	.L6912
.L6960:
	mov	QWORD PTR 64[rsp], r11
	movaps	XMMWORD PTR 48[rsp], xmm5
	call	EVALUATE
	movapd	xmm5, XMMWORD PTR 48[rsp]
	mov	r11, QWORD PTR 64[rsp]
	movsd	xmm1, QWORD PTR 24[rax]
	movapd	xmm0, xmm5
	movapd	xmm2, xmm1
	andpd	xmm2, xmm5
	movsd	xmm5, QWORD PTR [rsp]
	ucomisd	xmm5, xmm2
	jbe	.L5990
	cvttsd2si	rax, xmm1
	pxor	xmm2, xmm2
	movsd	xmm4, QWORD PTR .LC19[rip]
	cvtsi2sd	xmm2, rax
	movapd	xmm3, xmm2
	cmpnlesd	xmm3, xmm1
	andpd	xmm3, xmm4
	subsd	xmm2, xmm3
	andpd	xmm2, xmm0
	andnpd	xmm0, xmm1
	orpd	xmm2, xmm0
	movapd	xmm1, xmm2
.L5990:
	mov	rsi, QWORD PTR 32[r14]
	xor	r8d, r8d
	mov	rcx, QWORD PTR 56[r14]
	cmp	rsi, 2
	sete	r8b
	jmp	.L5989
.L6962:
	mov	rdi, QWORD PTR 32[r11]
	mov	QWORD PTR [rsp], r11
	call	EVALUATE
	movsd	xmm2, QWORD PTR .LC20[rip]
	mov	r11, QWORD PTR [rsp]
	movsd	xmm1, QWORD PTR 24[rax]
	movsd	xmm3, QWORD PTR .LC17[rip]
	movapd	xmm0, xmm1
	andpd	xmm0, xmm2
	ucomisd	xmm3, xmm0
	jbe	.L6024
	cvttsd2si	rax, xmm1
	pxor	xmm0, xmm0
	movsd	xmm4, QWORD PTR .LC19[rip]
	cvtsi2sd	xmm0, rax
	movapd	xmm3, xmm0
	cmpnlesd	xmm3, xmm1
	andpd	xmm3, xmm4
	subsd	xmm0, xmm3
	andpd	xmm0, xmm2
	andnpd	xmm2, xmm1
	movapd	xmm1, xmm0
	orpd	xmm1, xmm2
.L6024:
	mov	rdi, QWORD PTR 32[rbx]
	cvttsd2si	r13, xmm1
	cmp	rdi, 2
	je	.L7014
	mov	rcx, QWORD PTR 56[rbx]
	pxor	xmm0, xmm0
	cvtsi2sd	xmm0, rcx
.L6027:
	cvttsd2si	rsi, xmm0
	xor	r8d, r8d
	mov	rax, QWORD PTR 64[rbx]
	mov	r9, QWORD PTR 40[rbx]
	cmp	rsi, rcx
	setl	r8b
	xor	edx, edx
	neg	r8d
	cmp	rax, rsi
	setl	dl
	neg	edx
	or	r8d, edx
	xor	edx, edx
	cmp	rdi, 2
	cmovne	r8d, edx
	xor	edx, edx
	cmp	QWORD PTR 48[rbx], r13
	setl	dl
	xor	r10d, r10d
	neg	edx
	cmp	r9, r13
	setg	r10b
	neg	r10d
	or	edx, r10d
	or	edx, r8d
	jne	.L6028
	sub	r13, r9
	cmp	rdi, 2
	jne	.L6029
	add	rax, 1
	sub	rsi, rcx
	sub	rax, rcx
	imul	rax, r13
	lea	r13, [rax+rsi]
.L6029:
	mov	rax, QWORD PTR 32[rsp]
	cmp	BYTE PTR 24[rbx], 0
	movzx	eax, BYTE PTR [rax]
	je	.L7015
	test	al, al
	jne	.L6033
	mov	rdx, QWORD PTR 32[rsp]
	mov	rax, QWORD PTR 80[rbx]
	lea	rcx, 0[r13+r13*2]
	xor	r8d, r8d
	mov	rsi, -1
	lea	rdi, [rax+rcx*8]
	add	rdx, 32
	mov	rcx, -1
	call	fb_StrAssign@PLT
	jmp	.L6038
.L6961:
	mov	rax, QWORD PTR 32[rsp]
	cmp	BYTE PTR [rax], 0
	je	.L5996
	cmp	BYTE PTR 8[rsp], 0
	jne	.L5996
	mov	BYTE PTR [rax], 1
	mov	rdx, QWORD PTR 40[rsp]
	lea	rax, 528[rsp]
	xor	r8d, r8d
	mov	rbx, rax
	mov	rcx, -1
	mov	rdi, rax
	mov	QWORD PTR 64[rsp], r11
	mov	rsi, -1
	mov	QWORD PTR 8[rsp], rax
	call	fb_StrInit@PLT
	mov	ecx, 3
	mov	rdx, r15
	mov	rdi, rbx
	mov	rsi, -1
	call	fb_StrCompare@PLT
	mov	r11, QWORD PTR 64[rsp]
	test	eax, eax
	jne	.L7016
.L6004:
	mov	rax, QWORD PTR 32[rsp]
	movsd	xmm0, QWORD PTR [rsp]
	addsd	xmm0, QWORD PTR 24[rax]
	movsd	QWORD PTR 24[rax], xmm0
.L6007:
.L6018:
	mov	rdi, QWORD PTR 8[rsp]
	mov	QWORD PTR [rsp], r11
	call	fb_StrDelete@PLT
	mov	rdi, r13
	call	fb_StrDelete@PLT
	mov	r11, QWORD PTR [rsp]
	cmp	QWORD PTR 32[r11], 0
	jne	.L6002
.L6019:
	mov	rax, QWORD PTR 32[rsp]
	cmp	BYTE PTR [rax], 0
	je	.L7017
	pxor	xmm0, xmm0
	mov	rdi, rax
	lea	rbx, 528[rsp]
	mov	QWORD PTR 544[rsp], 0
	movaps	XMMWORD PTR 528[rsp], xmm0
	call	ENCODEVALUEFORVARS_
	xor	r8d, r8d
	mov	rdi, rbx
	mov	rcx, -1
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR G_VARS$[rip]
	mov	rdx, rbx
	mov	rsi, rbp
	call	MAPPUT_
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	jmp	.L6038
.L7005:
	xor	esi, esi
	mov	edx, 2
	mov	edi, 11
	call	fb_Color@PLT
	movsd	xmm0, QWORD PTR 24[r12]
	movsd	xmm1, QWORD PTR 56[r12]
	call	CFORMAT_
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	jmp	.L5871
.L5948:
	mov	esi, 17
	lea	rdi, .LC411[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	rsi, QWORD PTR 40[rsp]
	xor	edx, edx
	xor	edi, edi
	call	fb_PrintString@PLT
	mov	esi, 2
	lea	rdi, .LC336[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	edx, 1
	mov	rsi, rbp
	xor	edi, edi
	call	fb_PrintString@PLT
	mov	rdi, QWORD PTR [rsp]
	mov	QWORD PTR G_CURRSTMT$[rip], 99999999
	call	fb_StrDelete@PLT
	mov	rdi, QWORD PTR 16[rsp]
	call	fb_StrDelete@PLT
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	mov	r10d, 1
	jmp	.L5803
.L5991:
	mov	esi, 24
	lea	rdi, .LC412[rip]
	jmp	.L6912
.L7002:
	movsd	xmm0, QWORD PTR 24[r13]
	call	fb_DoubleToStr@PLT
	mov	rdi, rax
	call	fb_TRIM@PLT
	xor	edx, edx
	mov	edi, ebx
	mov	rsi, rax
	call	fb_PrintString@PLT
	jmp	.L5839
.L7001:
	movsd	xmm0, QWORD PTR 24[r13]
	movsd	xmm1, QWORD PTR 56[r13]
	call	CFORMAT_
	xor	edx, edx
	mov	edi, ebx
	mov	rsi, rax
	call	fb_PrintString@PLT
	jmp	.L5839
.L6967:
.L6069:
	mov	rdi, QWORD PTR 8[r13]
	mov	QWORD PTR [rsp], r13
	call	EVALUATE
	mov	r11, QWORD PTR [rsp]
	cmp	BYTE PTR [rax], 0
	je	.L7018
	pxor	xmm0, xmm0
	ucomisd	xmm0, QWORD PTR 24[rax]
	mov	edx, 1
	setp	al
	movzx	eax, al
	cmovne	eax, edx
.L6088:
	test	al, al
	je	.L7019
	mov	rax, QWORD PTR LOOPTOP$[rip]
	lea	rdx, LOOPSTACK$[rip+8]
	test	rax, rax
	js	.L6089
	mov	rcx, rax
	mov	rbx, QWORD PTR 16[r11]
	sal	rcx, 4
	cmp	QWORD PTR [rdx+rcx], rbx
	je	.L5878
.L6089:
	add	rax, 1
	lea	rcx, LOOPSTACK$[rip]
	mov	QWORD PTR LOOPTOP$[rip], rax
	sal	rax, 4
	mov	BYTE PTR [rax+rcx], 0
	mov	rcx, QWORD PTR 16[r11]
	mov	QWORD PTR [rax+rdx], rcx
	jmp	.L5878
.L6070:
	mov	esi, 16
	lea	rdi, .LC324[rip]
.L6925:
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	jmp	.L6938
.L6968:
.L6086:
	mov	rax, QWORD PTR G_STMTS$[rip]
	mov	rbx, QWORD PTR 8[r13]
	mov	rax, QWORD PTR 16[rax]
	mov	rax, QWORD PTR [rax+rbx*8]
	mov	rdi, QWORD PTR 8[rax]
	call	EVALUATE
	cmp	BYTE PTR [rax], 0
	je	.L7020
	pxor	xmm0, xmm0
	ucomisd	xmm0, QWORD PTR 24[rax]
	mov	edx, 1
	setp	al
	movzx	eax, al
	cmovne	eax, edx
.L6094:
	test	al, al
	jne	.L7021
	mov	rax, QWORD PTR LOOPTOP$[rip]
	test	rax, rax
	js	.L5878
	sub	rax, 1
	mov	QWORD PTR LOOPTOP$[rip], rax
	jmp	.L5878
.L7012:
	mov	esi, 51
	lea	rdi, .LC409[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	r15, QWORD PTR 16[rsp]
	xor	edx, edx
	xor	edi, edi
	mov	rsi, r15
	call	fb_PrintString@PLT
	mov	esi, 4
	lea	rdi, .LC410[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	rbx, QWORD PTR 32[rsp]
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rbx
	call	fb_PrintString@PLT
	mov	esi, 1
	lea	rdi, .LC49[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	rdi, rbx
	mov	QWORD PTR G_CURRSTMT$[rip], 99999999
	call	fb_StrDelete@PLT
	mov	rdi, r15
	call	fb_StrDelete@PLT
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	jmp	.L6935
.L7007:
	mov	esi, 20
	lea	rdi, .LC419[rip]
	jmp	.L6925
.L7019:
	mov	rax, QWORD PTR 16[r11]
	add	rax, 1
	mov	QWORD PTR G_CURRSTMT$[rip], rax
	jmp	.L6935
.L6037:
	mov	esi, 55
	lea	rdi, .LC416[rip]
	jmp	.L6913
.L5994:
	mov	rax, QWORD PTR 80[r14]
	lea	rdx, [rdi+rdi*2]
	xor	r8d, r8d
	mov	rdi, r13
	mov	rcx, -1
	mov	rsi, -1
	mov	QWORD PTR 64[rsp], r11
	lea	rdx, [rax+rdx*8]
	call	fb_StrAssign@PLT
	mov	QWORD PTR [rsp], 0x000000000
	mov	r11, QWORD PTR 64[rsp]
	jmp	.L5998
.L7010:
	mov	rdi, QWORD PTR [rsp]
	lea	rsi, 224[rsp]
	lea	rdx, 256[rsp]
	mov	QWORD PTR 224[rsp], 0
	mov	QWORD PTR 256[rsp], 0
	call	CDECODE_
	mov	rcx, QWORD PTR 32[rsp]
	movzx	r10d, BYTE PTR 64[rsp]
	mov	esi, eax
	mov	r11, QWORD PTR 48[rsp]
	or	sil, BYTE PTR 2[rcx]
	je	.L7022
	test	al, al
	je	.L6738
	lea	rax, 528[rsp]
	lea	r13, 448[rsp]
	mov	QWORD PTR 8[rsp], rax
.L5953:
.L5957:
	mov	rax, QWORD PTR 32[rsp]
	mov	QWORD PTR 32[rsp], 0x000000000
	movsd	xmm5, QWORD PTR 24[rax]
	cmp	BYTE PTR 2[rax], 0
	movsd	QWORD PTR 64[rsp], xmm5
	je	.L5958
	movsd	xmm5, QWORD PTR 56[rax]
	movsd	QWORD PTR 32[rsp], xmm5
.L5958:
	mov	r15, QWORD PTR 8[rsp]
	mov	rdx, QWORD PTR 40[rsp]
	xor	r8d, r8d
	mov	rcx, -1
	mov	rsi, -1
	mov	BYTE PTR 48[rsp], r10b
	lea	rbx, 352[rsp]
	mov	QWORD PTR 352[rsp], 0
	mov	rdi, r15
	mov	QWORD PTR 448[rsp], 0
	call	fb_StrInit@PLT
	mov	ecx, 3
	mov	rdx, r14
	mov	rdi, r15
	mov	rsi, -1
	call	fb_StrCompare@PLT
	movzx	r10d, BYTE PTR 48[rsp]
	test	eax, eax
	jne	.L7023
.L5959:
	movsd	xmm0, QWORD PTR 64[rsp]
	movsd	xmm1, QWORD PTR 32[rsp]
	addsd	xmm0, QWORD PTR 224[rsp]
	addsd	xmm1, QWORD PTR 256[rsp]
.L5962:
.L5966:
	mov	rbx, QWORD PTR 8[rsp]
	mov	BYTE PTR 64[rsp], r10b
	movsd	QWORD PTR 40[rsp], xmm0
	mov	rdi, rbx
	movsd	QWORD PTR 32[rsp], xmm1
	call	fb_StrDelete@PLT
	movsd	xmm1, QWORD PTR 32[rsp]
	movsd	xmm0, QWORD PTR 40[rsp]
	pxor	xmm2, xmm2
	movaps	XMMWORD PTR 528[rsp], xmm2
	mov	QWORD PTR 544[rsp], 0
	call	CENCODE_
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, rbx
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR G_VARS$[rip]
	mov	rdx, rbx
	mov	rsi, rbp
	call	MAPPUT_
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	mov	rdi, QWORD PTR [rsp]
	call	fb_StrDelete@PLT
	mov	rdi, QWORD PTR 16[rsp]
	call	fb_StrDelete@PLT
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	movzx	r10d, BYTE PTR 64[rsp]
	jmp	.L5803
.L7006:
	xor	esi, esi
	mov	edx, 2
	mov	edi, 14
	call	fb_Color@PLT
	movsd	xmm0, QWORD PTR 24[r12]
	call	fb_DoubleToStr@PLT
	mov	rdi, rax
	call	fb_TRIM@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	jmp	.L5871
.L7009:
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	lea	rsi, FORSTACK$[rip+32]
	lea	r13, 448[rsp]
	add	rsi, rdx
	call	ARRAYFIND_
	lea	rdi, FORSTACK$[rip+8]
	mov	rbp, rax
	mov	rax, QWORD PTR FORTOP$[rip]
	lea	rdx, [rax+rax*4]
	lea	rax, [rax+rdx*2]
	sal	rax, 3
	add	rdi, rax
	mov	r12, QWORD PTR [r12+rax]
	call	fb_TRIM@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, r13
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	test	rbp, rbp
	je	.L6081
	cmp	BYTE PTR 24[rbp], 0
	jne	.L6079
	pxor	xmm0, xmm0
	lea	r14, 528[rsp]
	mov	QWORD PTR 544[rsp], 0
	movaps	XMMWORD PTR 528[rsp], xmm0
	mov	rax, QWORD PTR 72[rbp]
	movsd	xmm0, QWORD PTR [rax+r12*8]
	call	fb_DoubleToStr@PLT
	mov	rdi, rax
	call	fb_TRIM@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, r14
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR G_VARS$[rip]
	mov	rdx, r14
	mov	rsi, r13
	call	MAPPUT_
	mov	rdi, r14
	call	fb_StrDelete@PLT
.L6077:
.L6080:
.L6081:
	mov	rax, QWORD PTR FORTOP$[rip]
	mov	rdi, r13
	lea	rdx, [rax+rax*4]
	lea	rax, [rax+rdx*2]
	mov	rax, QWORD PTR 80[rbx+rax*8]
	mov	QWORD PTR G_CURRSTMT$[rip], rax
	call	fb_StrDelete@PLT
	jmp	.L6935
.L6021:
	mov	esi, 38
	lea	rdi, .LC413[rip]
	jmp	.L6913
.L6028:
	mov	esi, 24
	lea	rdi, .LC412[rip]
	jmp	.L6913
.L7008:
	lea	rdi, FORSTACK$[rip+8]
	lea	r15, 528[rsp]
	add	rdi, rdx
	lea	r13, FORSTACK$[rip+72]
	lea	r12, 448[rsp]
	call	fb_TRIM@PLT
	xor	r8d, r8d
	mov	rdi, r15
	mov	QWORD PTR 8[rsp], r15
	mov	rcx, -1
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	rdi, QWORD PTR G_VARS$[rip]
	mov	rsi, r15
	call	MAPGET_
	mov	rdi, rax
	call	fb_VAL@PLT
	mov	rax, QWORD PTR FORTOP$[rip]
	pxor	xmm1, xmm1
	lea	rdx, [rax+rax*4]
	lea	rax, [rax+rdx*2]
	addsd	xmm0, QWORD PTR 0[r13+rax*8]
	movaps	XMMWORD PTR 448[rsp], xmm1
	mov	QWORD PTR 464[rsp], 0
	movsd	QWORD PTR [rsp], xmm0
	call	fb_DoubleToStr@PLT
	mov	rdi, rax
	call	fb_TRIM@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, r12
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR G_VARS$[rip]
	mov	rdx, r12
	mov	rsi, r15
	call	MAPPUT_
	mov	rdi, r12
	call	fb_StrDelete@PLT
	mov	rdx, QWORD PTR FORTOP$[rip]
	pxor	xmm1, xmm1
	movsd	xmm0, QWORD PTR [rsp]
	lea	rax, [rdx+rdx*4]
	lea	rcx, [rdx+rax*2]
	sal	rcx, 3
	movsd	xmm2, QWORD PTR 0[r13+rcx]
	comisd	xmm2, xmm1
	jbe	.L7024
	xor	eax, eax
	comisd	xmm0, QWORD PTR 0[rbp+rcx]
	seta	al
	neg	eax
	cdqe
.L6082:
	test	rax, rax
	je	.L7025
	mov	rax, QWORD PTR LOOPTOP$[rip]
	sub	rdx, 1
	mov	QWORD PTR FORTOP$[rip], rdx
	test	rax, rax
	js	.L6084
	sub	rax, 1
	mov	QWORD PTR LOOPTOP$[rip], rax
.L6084:
	mov	rdi, QWORD PTR 8[rsp]
	call	fb_StrDelete@PLT
	jmp	.L5878
.L6969:
.L6092:
	mov	rdi, QWORD PTR 8[r13]
	mov	QWORD PTR [rsp], r13
	call	EVALUATE
	mov	r11, QWORD PTR [rsp]
	cmp	BYTE PTR [rax], 0
	je	.L7026
	pxor	xmm0, xmm0
	ucomisd	xmm0, QWORD PTR 24[rax]
	mov	edx, 1
	setp	al
	movzx	eax, al
	cmovne	eax, edx
.L6097:
	test	al, al
	jne	.L5878
	mov	rax, QWORD PTR 16[r11]
	test	rax, rax
	jns	.L6926
	jmp	.L5878
.L7018:
	lea	rdi, 32[rax]
	mov	rsi, -1
	call	fb_StrLen@PLT
	mov	r11, QWORD PTR [rsp]
	test	rax, rax
	setg	al
	jmp	.L6088
.L7021:
	add	rbx, 1
	mov	QWORD PTR G_CURRSTMT$[rip], rbx
	jmp	.L6935
.L7020:
	lea	rdi, 32[rax]
	mov	rsi, -1
	call	fb_StrLen@PLT
	test	rax, rax
	setg	al
	jmp	.L6094
.L7024:
	movsd	xmm1, QWORD PTR 0[rbp+rcx]
	xor	eax, eax
	comisd	xmm1, xmm0
	seta	al
	neg	eax
	cdqe
	jmp	.L6082
.L7016:
	mov	rdi, QWORD PTR 8[rsp]
	mov	ecx, 3
	lea	rdx, .LC60[rip]
	mov	rsi, -1
	mov	QWORD PTR 40[rsp], r11
	call	fb_StrCompare@PLT
	mov	r11, QWORD PTR 40[rsp]
	test	eax, eax
	jne	.L7027
.L6006:
	mov	rax, QWORD PTR 32[rsp]
	movsd	xmm0, QWORD PTR [rsp]
	subsd	xmm0, QWORD PTR 24[rax]
	movsd	QWORD PTR 24[rax], xmm0
	jmp	.L6018
.L7026:
	or	rsi, -1
	lea	rdi, 32[rax]
	call	fb_StrLen@PLT
	mov	r11, QWORD PTR [rsp]
	test	rax, rax
	setg	al
	jmp	.L6097
.L7025:
	mov	rax, QWORD PTR 80[rbx+rcx]
	mov	rdi, QWORD PTR 8[rsp]
	mov	QWORD PTR G_CURRSTMT$[rip], rax
	call	fb_StrDelete@PLT
	jmp	.L6935
.L6970:
.L6100:
	cmp	BYTE PTR G_BATCHMODE$[rip], 0
	jne	.L5878
	mov	edi, -65536
	call	fb_Cls@PLT
	jmp	.L5878
.L6033:
	mov	esi, 15
	lea	rdi, .LC415[rip]
	jmp	.L6913
.L7015:
	test	al, al
	je	.L6033
	mov	rax, QWORD PTR 32[rsp]
	movsd	xmm0, QWORD PTR 24[rax]
	mov	rax, QWORD PTR 72[rbx]
	movsd	QWORD PTR [rax+r13*8], xmm0
	jmp	.L6038
.L7017:
	mov	esi, 56
	lea	rdi, .LC417[rip]
	jmp	.L6913
.L7023:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 3
	lea	rdx, .LC60[rip]
	mov	BYTE PTR 40[rsp], r10b
	call	fb_StrCompare@PLT
	movzx	r10d, BYTE PTR 40[rsp]
	test	eax, eax
	jne	.L7028
.L5961:
	movsd	xmm0, QWORD PTR 224[rsp]
	subsd	xmm0, QWORD PTR 64[rsp]
	movsd	xmm1, QWORD PTR 256[rsp]
	subsd	xmm1, QWORD PTR 32[rsp]
	jmp	.L5966
.L6079:
	mov	rax, QWORD PTR 80[rbp]
	lea	rdx, [r12+r12*2]
	mov	rdi, QWORD PTR G_VARS$[rip]
	mov	rsi, r13
	lea	rdx, [rax+rdx*8]
	call	MAPPUT_
	jmp	.L6081
.L6738:
	xor	edi, edi
	lea	rax, 528[rsp]
	mov	BYTE PTR 64[rsp], r10b
	lea	r13, 448[rsp]
	mov	QWORD PTR 448[rsp], rdi
	mov	rdx, rax
	mov	rsi, r13
	mov	QWORD PTR 528[rsp], rdi
	mov	rdi, QWORD PTR [rsp]
	mov	QWORD PTR 8[rsp], rax
	call	RDECODE_
	movzx	r10d, BYTE PTR 64[rsp]
	test	al, al
	je	.L7029
	mov	rax, QWORD PTR 528[rsp]
	pxor	xmm0, xmm0
	test	rax, rax
	je	.L5955
	pxor	xmm0, xmm0
	pxor	xmm1, xmm1
	cvtsi2sd	xmm0, QWORD PTR 448[rsp]
	cvtsi2sd	xmm1, rax
	divsd	xmm0, xmm1
.L5956:
.L5955:
	mov	QWORD PTR 256[rsp], 0x000000000
	movsd	QWORD PTR 224[rsp], xmm0
	jmp	.L5957
.L7022:
	mov	rdi, QWORD PTR [rsp]
	xor	r8d, r8d
	lea	rsi, 288[rsp]
	lea	rdx, 320[rsp]
	mov	QWORD PTR 48[rsp], r11
	mov	BYTE PTR 64[rsp], r10b
	mov	QWORD PTR 288[rsp], r8
	mov	QWORD PTR 320[rsp], r8
	call	RDECODE_
	mov	rcx, QWORD PTR 32[rsp]
	movzx	r10d, BYTE PTR 64[rsp]
	mov	esi, eax
	mov	r11, QWORD PTR 48[rsp]
	or	sil, BYTE PTR 3[rcx]
	je	.L7030
	test	al, al
	jne	.L5968
	mov	rdi, QWORD PTR [rsp]
	mov	BYTE PTR 8[rsp], r10b
	call	fb_VAL@PLT
	call	nearbyint@PLT
	movzx	r10d, BYTE PTR 8[rsp]
	mov	QWORD PTR 320[rsp], 1
	cvttsd2si	rax, xmm0
	mov	QWORD PTR 288[rsp], rax
.L5968:
	mov	rax, QWORD PTR 32[rsp]
	cmp	BYTE PTR 3[rax], 0
	jne	.L5969
	movsd	xmm0, QWORD PTR 24[rax]
	mov	BYTE PTR 8[rsp], r10b
	mov	r12d, 1
	call	nearbyint@PLT
	movzx	r10d, BYTE PTR 8[rsp]
	cvttsd2si	rbx, xmm0
.L5970:
	xor	esi, esi
	mov	rdx, QWORD PTR 40[rsp]
	xor	r8d, r8d
	or	rcx, -1
	lea	r15, 528[rsp]
	mov	QWORD PTR 352[rsp], rsi
	mov	QWORD PTR 448[rsp], rsi
	mov	rdi, r15
	or	rsi, -1
	mov	BYTE PTR 32[rsp], r10b
	mov	QWORD PTR 8[rsp], r15
	call	fb_StrInit@PLT
	or	rsi, -1
	mov	rdx, r14
	mov	rdi, r15
	mov	ecx, 3
	call	fb_StrCompare@PLT
	movzx	r10d, BYTE PTR 32[rsp]
	test	eax, eax
	je	.L5971
	or	rsi, -1
	mov	ecx, 3
	lea	rdx, .LC60[rip]
	mov	rdi, r15
	call	fb_StrCompare@PLT
	movzx	r10d, BYTE PTR 32[rsp]
	test	eax, eax
	je	.L7031
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 3
	lea	rdx, .LC62[rip]
	mov	BYTE PTR 32[rsp], r10b
	call	fb_StrCompare@PLT
	movzx	r10d, BYTE PTR 32[rsp]
	test	eax, eax
	je	.L7032
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 3
	lea	rdx, .LC63[rip]
	mov	BYTE PTR 32[rsp], r10b
	call	fb_StrCompare@PLT
	movzx	r10d, BYTE PTR 32[rsp]
	test	eax, eax
	jne	.L5978
.L5977:
	mov	rsi, QWORD PTR 320[rsp]
	mov	rcx, r12
	mov	rdx, rbx
	mov	rdi, QWORD PTR 288[rsp]
	lea	r9, 448[rsp]
	lea	r8, 352[rsp]
	mov	BYTE PTR 32[rsp], r10b
	call	RDIV_
	movzx	r10d, BYTE PTR 32[rsp]
.L5974:
.L5978:
	mov	rbx, QWORD PTR 8[rsp]
	mov	BYTE PTR 32[rsp], r10b
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	xor	eax, eax
	mov	ecx, 6
	mov	rdi, rbx
	rep stosd
	mov	rsi, QWORD PTR 448[rsp]
	mov	rdi, QWORD PTR 352[rsp]
	call	RENCODE_
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdx, rax
	mov	rdi, rbx
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR G_VARS$[rip]
	mov	rdx, rbx
	mov	rsi, rbp
	call	MAPPUT_
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	mov	rdi, QWORD PTR [rsp]
	call	fb_StrDelete@PLT
	mov	rdi, QWORD PTR 16[rsp]
	call	fb_StrDelete@PLT
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	movzx	r10d, BYTE PTR 32[rsp]
	jmp	.L5803
.L7014:
	mov	rdi, QWORD PTR 40[r11]
	call	EVALUATE
	movsd	xmm0, QWORD PTR 24[rax]
	call	floor@PLT
	mov	rdi, QWORD PTR 32[rbx]
	mov	rcx, QWORD PTR 56[rbx]
	jmp	.L6027
.L7028:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 3
	lea	rdx, .LC62[rip]
	mov	BYTE PTR 40[rsp], r10b
	call	fb_StrCompare@PLT
	movzx	r10d, BYTE PTR 40[rsp]
	test	eax, eax
	jne	.L7033
.L5964:
	movsd	xmm5, QWORD PTR 64[rsp]
	movsd	xmm4, QWORD PTR 32[rsp]
	movsd	xmm2, QWORD PTR 256[rsp]
	movsd	xmm1, QWORD PTR 224[rsp]
	movapd	xmm0, xmm5
	movapd	xmm3, xmm4
	mulsd	xmm0, xmm1
	mulsd	xmm3, xmm2
	mulsd	xmm1, xmm4
	mulsd	xmm2, xmm5
	subsd	xmm0, xmm3
	addsd	xmm1, xmm2
	jmp	.L5966
.L7030:
	mov	rdi, QWORD PTR [rsp]
	mov	QWORD PTR 64[rsp], r11
	call	fb_StrDelete@PLT
	mov	r11, QWORD PTR 64[rsp]
	jmp	.L5980
.L7029:
	mov	rdi, QWORD PTR [rsp]
	call	fb_VAL@PLT
	movzx	r10d, BYTE PTR 64[rsp]
	jmp	.L5955
.L7033:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 3
	lea	rdx, .LC63[rip]
	mov	BYTE PTR 40[rsp], r10b
	call	fb_StrCompare@PLT
	movzx	r10d, BYTE PTR 40[rsp]
	test	eax, eax
	je	.L7034
	pxor	xmm0, xmm0
	movapd	xmm1, xmm0
	jmp	.L5966
.L7032:
.L5976:
	mov	rsi, QWORD PTR 320[rsp]
	mov	rcx, r12
	mov	rdx, rbx
	mov	rdi, QWORD PTR 288[rsp]
	lea	r9, 448[rsp]
	lea	r8, 352[rsp]
	mov	BYTE PTR 32[rsp], r10b
	call	RMUL_
	movzx	r10d, BYTE PTR 32[rsp]
	jmp	.L5978
.L6098:
	mov	rdi, QWORD PTR G_VARS$[rip]
	call	MAPDELETE_
	call	MAPNEW_
	mov	rdi, QWORD PTR G_VARTYPES$[rip]
	mov	QWORD PTR G_VARS$[rip], rax
	call	MAPDELETE_
	call	MAPNEW_
	mov	rdi, QWORD PTR G_STRVARS$[rip]
	mov	QWORD PTR G_VARTYPES$[rip], rax
	call	MAPDELETE_
	call	MAPNEW_
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	QWORD PTR G_STRVARS$[rip], rax
	call	ARRAYLISTDELETE_
	call	ARRAYLISTNEW_
	mov	rdi, QWORD PTR G_DICTS$[rip]
	mov	QWORD PTR G_ARRAYS$[rip], rax
	call	DICTLISTDELETE_
	call	DICTLISTNEW_
	mov	QWORD PTR G_DICTS$[rip], rax
	call	FILECLOSEALL_
	jmp	.L5878
.L6971:
.L6102:
	cmp	BYTE PTR G_BATCHMODE$[rip], 0
	jne	.L5878
	xor	edx, edx
	mov	esi, 7
	xor	edi, edi
	call	fb_Color@PLT
	jmp	.L5878
.L6314:
	mov	esi, 45
	lea	rdi, .LC449[rip]
	jmp	.L6925
.L7027:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 3
	lea	rdx, .LC62[rip]
	mov	QWORD PTR 40[rsp], r11
	call	fb_StrCompare@PLT
	mov	r11, QWORD PTR 40[rsp]
	test	eax, eax
	jne	.L7035
.L6009:
	mov	rax, QWORD PTR 32[rsp]
	movsd	xmm0, QWORD PTR [rsp]
	mulsd	xmm0, QWORD PTR 24[rax]
	movsd	QWORD PTR 24[rax], xmm0
	jmp	.L6018
.L5971:
	mov	rsi, QWORD PTR 320[rsp]
	mov	rcx, r12
	mov	rdx, rbx
	mov	rdi, QWORD PTR 288[rsp]
	lea	r9, 448[rsp]
	lea	r8, 352[rsp]
	mov	BYTE PTR 32[rsp], r10b
	call	RADD_
	movzx	r10d, BYTE PTR 32[rsp]
	jmp	.L5978
.L7031:
.L5973:
	mov	rsi, QWORD PTR 320[rsp]
	mov	rcx, r12
	mov	rdx, rbx
	mov	rdi, QWORD PTR 288[rsp]
	lea	r9, 448[rsp]
	lea	r8, 352[rsp]
	mov	BYTE PTR 32[rsp], r10b
	call	RSUB_
	movzx	r10d, BYTE PTR 32[rsp]
	jmp	.L5978
.L7034:
.L5965:
	movsd	xmm1, QWORD PTR 256[rsp]
	movsd	xmm3, QWORD PTR 32[rsp]
	mov	rsi, r13
	mov	rdi, rbx
	movsd	xmm0, QWORD PTR 224[rsp]
	movsd	xmm2, QWORD PTR 64[rsp]
	mov	BYTE PTR 40[rsp], r10b
	call	CDIV_
	movzx	r10d, BYTE PTR 40[rsp]
	movsd	xmm1, QWORD PTR 448[rsp]
	movsd	xmm0, QWORD PTR 352[rsp]
	jmp	.L5966
.L5969:
	mov	rax, QWORD PTR 32[rsp]
	mov	rbx, QWORD PTR 8[rax]
	mov	r12, QWORD PTR 16[rax]
	jmp	.L5970
.L7035:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 3
	lea	rdx, .LC63[rip]
	mov	QWORD PTR 40[rsp], r11
	call	fb_StrCompare@PLT
	mov	r11, QWORD PTR 40[rsp]
	test	eax, eax
	jne	.L7036
.L6011:
	mov	rax, QWORD PTR 32[rsp]
	pxor	xmm0, xmm0
	movsd	xmm1, QWORD PTR 24[rax]
	ucomisd	xmm1, xmm0
	jp	.L6549
	je	.L6911
.L6549:
	movsd	xmm0, QWORD PTR [rsp]
	divsd	xmm0, xmm1
.L6014:
.L6911:
	mov	rax, QWORD PTR 32[rsp]
	movsd	QWORD PTR 24[rax], xmm0
	jmp	.L6018
.L7036:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 2
	lea	rdx, .LC55[rip]
	mov	QWORD PTR 40[rsp], r11
	call	fb_StrCompare@PLT
	mov	r11, QWORD PTR 40[rsp]
	test	eax, eax
	jne	.L7037
.L6013:
	mov	rax, QWORD PTR 32[rsp]
	mov	QWORD PTR 40[rsp], r11
	movsd	xmm0, QWORD PTR 24[rax]
	call	nearbyint@PLT
	xor	eax, eax
	mov	r11, QWORD PTR 40[rsp]
	cvttsd2si	ebx, xmm0
	test	ebx, ebx
	je	.L6017
	movsd	xmm0, QWORD PTR [rsp]
	call	nearbyint@PLT
	mov	r11, QWORD PTR 40[rsp]
	cvttsd2si	eax, xmm0
	cdq
	idiv	ebx
	cdqe
.L6017:
	pxor	xmm0, xmm0
	cvtsi2sd	xmm0, rax
	jmp	.L6911
.L7037:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 3
	lea	rdx, .LC67[rip]
	mov	QWORD PTR 40[rsp], r11
	call	fb_StrCompare@PLT
	mov	r11, QWORD PTR 40[rsp]
	test	eax, eax
	jne	.L6018
.L6016:
	mov	rbx, QWORD PTR 32[rsp]
	movsd	xmm0, QWORD PTR [rsp]
	mov	QWORD PTR 40[rsp], r11
	movsd	xmm1, QWORD PTR 24[rbx]
	call	pow@PLT
	mov	r11, QWORD PTR 40[rsp]
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L6018
.L6979:
.L6190:
	mov	rax, QWORD PTR 264[r13]
	xor	ebx, ebx
	mov	r12, r13
	lea	rbp, -1[rax]
	jmp	.L6200
.L7038:
	mov	rdi, QWORD PTR 8[r12+rbx*8]
	test	rdi, rdi
	je	.L6201
	call	EXECUTESINGLESTMT
	test	al, al
	jne	.L6935
.L6201:
	add	rbx, 1
.L6200:
	cmp	rbx, rbp
	jle	.L7038
	jmp	.L5878
.L6978:
.L6178:
	mov	rdi, QWORD PTR 8[r13]
	test	rdi, rdi
	je	.L6534
	call	EVALUATE
	movsd	xmm0, QWORD PTR 24[rax]
	call	floor@PLT
	cvttsd2si	rbx, xmm0
	test	rbx, rbx
	jle	.L7039
.L6191:
	mov	rcx, QWORD PTR LOOPTOP$[rip]
	lea	rax, 1[rcx]
	cmp	rax, rbx
	jl	.L6193
	mov	rax, QWORD PTR FORTOP$[rip]
	lea	rdx, -1[rcx]
	xor	edi, edi
	lea	r9, LOOPSTACK$[rip+16]
	jmp	.L6194
.L6535:
	mov	rdx, rsi
.L6194:
	mov	r8, rdx
	sal	r8, 4
	cmp	BYTE PTR [r9+r8], 0
	je	.L6195
	mov	rsi, rax
	not	rsi
	sar	rsi, 63
	test	esi, esi
	je	.L6195
	sub	rax, 1
	mov	edi, 1
.L6195:
	lea	rsi, -1[rdx]
	mov	r10, rcx
	sub	r10, rsi
	cmp	rbx, r10
	jge	.L6535
.L6196:
	lea	rcx, LOOPSTACK$[rip+24]
	mov	QWORD PTR LOOPTOP$[rip], rdx
	mov	rcx, QWORD PTR [rcx+r8]
	test	dil, dil
	je	.L6197
	mov	QWORD PTR FORTOP$[rip], rax
.L6197:
	lea	rax, 1[rcx]
	mov	QWORD PTR G_CURRSTMT$[rip], rax
	jmp	.L6935
.L6193:
	mov	esi, 6
	lea	rdi, .LC431[rip]
.L6937:
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	xor	edx, edx
	mov	rsi, rbx
	xor	edi, edi
	call	fb_PrintLongint@PLT
	mov	esi, 28
	lea	rdi, .LC432[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	rax, QWORD PTR LOOPTOP$[rip]
	xor	edi, edi
	xor	edx, edx
	lea	rsi, 1[rax]
	call	fb_PrintLongint@PLT
	mov	esi, 1
	lea	rdi, .LC49[rip]
	jmp	.L6925
.L7039:
	mov	esi, 21
	lea	rdi, .LC430[rip]
.L6934:
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	edx, 1
	mov	rsi, rbx
	xor	edi, edi
	call	fb_PrintLongint@PLT
	mov	QWORD PTR G_CURRSTMT$[rip], 99999999
	jmp	.L6935
.L6534:
	mov	ebx, 1
	jmp	.L6191
.L6977:
.L6140:
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	lea	rbp, 32[r13]
	mov	QWORD PTR [rsp], r13
	mov	rsi, rbp
	call	ARRAYFIND_
	mov	rbx, rax
	test	rax, rax
	je	.L6179
	cmp	QWORD PTR 32[rax], 1
	mov	r11, QWORD PTR [rsp]
	mov	esi, 32
	lea	rdi, .LC427[rip]
	je	.L7040
.L6933:
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	edx, 1
	mov	rsi, rbp
	xor	edi, edi
	call	fb_PrintString@PLT
	mov	QWORD PTR G_CURRSTMT$[rip], 99999999
	jmp	.L6935
.L6976:
.L6136:
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	QWORD PTR [rsp], r13
	lea	rbx, 384[rsp]
	lea	rdx, 8[r13]
	mov	rdi, rbx
	lea	r12, .LC47[rip]
	call	fb_StrInit@PLT
	mov	r11, QWORD PTR [rsp]
	xor	r8d, r8d
	or	rcx, -1
	lea	rax, 416[rsp]
	or	rsi, -1
	lea	rdx, 40[r11]
	mov	rdi, rax
	mov	QWORD PTR 8[rsp], r11
	mov	QWORD PTR [rsp], rax
	call	fb_StrInit@PLT
	mov	esi, 1
	mov	rdi, rbx
	call	fb_RIGHT@PLT
	or	rsi, -1
	mov	ecx, 2
	mov	rdx, r12
	mov	rdi, rax
	call	fb_StrCompare@PLT
	mov	r11, QWORD PTR 8[rsp]
	test	eax, eax
	jne	.L7041
	mov	rdi, QWORD PTR [rsp]
	mov	esi, 1
	mov	QWORD PTR 8[rsp], r11
	or	rbp, -1
	mov	r14d, 1
	lea	r15, .LC399[rip]
	call	fb_RIGHT@PLT
	or	rsi, -1
	mov	ecx, 2
	mov	rdx, r12
	mov	rdi, rax
	call	fb_StrCompare@PLT
	mov	r11, QWORD PTR 8[rsp]
	test	eax, eax
	jne	.L6515
.L6514:
	cmp	QWORD PTR 32[r11], 0
	je	.L7042
	mov	r13, QWORD PTR 64[r11]
	xor	r12d, r12d
	test	r13, r13
	je	.L6517
.L6513:
	test	rbp, rbp
	je	.L7043
	xor	eax, eax
	mov	ecx, 6
	mov	QWORD PTR 16[rsp], r11
	mov	rsi, rbx
	lea	r13, 448[rsp]
	mov	rdi, r13
	rep stosd
	lea	rdi, 528[rsp]
	mov	ecx, 6
	mov	QWORD PTR 8[rsp], rdi
	rep stosd
	mov	r12, QWORD PTR 32[r11]
	test	r12, r12
	je	.L7044
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	call	ARRAYFIND_
	mov	r11, QWORD PTR 16[rsp]
	mov	r12, rax
	mov	rdi, QWORD PTR 32[r11]
	call	EVALUATE
	movsd	xmm0, QWORD PTR 24[rax]
	call	floor@PLT
	xor	eax, eax
	cvttsd2si	r15, xmm0
	cmp	QWORD PTR 48[r12], r15
	setl	al
	neg	eax
	mov	rcx, r15
	sar	rcx, 63
	or	eax, ecx
	cmp	r12, 1
	sbb	edx, edx
	or	eax, edx
	jne	.L6157
	imul	rdx, r15, 24
	xor	r8d, r8d
	add	rdx, QWORD PTR 80[r12]
	or	rcx, -1
	or	rsi, -1
	mov	rdi, r13
	call	fb_StrAssign@PLT
	mov	r11, QWORD PTR 16[rsp]
.L6156:
	mov	rbp, QWORD PTR 64[r11]
	test	rbp, rbp
	je	.L7045
	mov	rsi, QWORD PTR [rsp]
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	QWORD PTR 16[rsp], r11
	call	ARRAYFIND_
	mov	r11, QWORD PTR 16[rsp]
	mov	rbp, rax
	mov	rdi, QWORD PTR 64[r11]
	call	EVALUATE
	movsd	xmm0, QWORD PTR 24[rax]
	call	floor@PLT
	xor	eax, eax
	cvttsd2si	r14, xmm0
	cmp	QWORD PTR 48[rbp], r14
	setl	al
	neg	eax
	mov	rcx, r14
	sar	rcx, 63
	or	eax, ecx
	cmp	rbp, 1
	sbb	edx, edx
	or	eax, edx
	jne	.L6161
	mov	rdi, QWORD PTR 8[rsp]
	imul	rdx, r14, 24
	xor	r8d, r8d
	add	rdx, QWORD PTR 80[rbp]
	or	rcx, -1
	or	rsi, -1
	call	fb_StrAssign@PLT
.L6160:
	test	r12, r12
	je	.L7046
	mov	rdx, QWORD PTR 8[rsp]
	imul	rdi, r15, 24
	xor	r8d, r8d
	or	rcx, -1
	add	rdi, QWORD PTR 80[r12]
	or	rsi, -1
	call	fb_StrAssign@PLT
.L6163:
	test	rbp, rbp
	je	.L7047
	imul	rdi, r14, 24
	xor	r8d, r8d
	add	rdi, QWORD PTR 80[rbp]
	or	rcx, -1
	mov	rdx, r13
	or	rsi, -1
	call	fb_StrAssign@PLT
.L6165:
	mov	rdi, QWORD PTR 8[rsp]
	call	fb_StrDelete@PLT
	mov	rdi, r13
	call	fb_StrDelete@PLT
.L6166:
	mov	rdi, QWORD PTR [rsp]
	call	fb_StrDelete@PLT
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	jmp	.L5878
.L7040:
	lea	r12, 8[r11]
	mov	QWORD PTR [rsp], r11
	mov	rdi, r12
	call	fb_TRIM@PLT
	mov	esi, 1
	mov	rdi, rax
	call	fb_RIGHT@PLT
	lea	rdx, .LC47[rip]
	or	rsi, -1
	mov	ecx, 2
	mov	rdi, rax
	call	fb_StrCompare@PLT
	mov	r11, QWORD PTR [rsp]
	mov	edx, eax
	movzx	eax, BYTE PTR 24[rbx]
	test	edx, edx
	sete	dl
	cmp	al, dl
	jne	.L7048
	mov	rcx, QWORD PTR 40[rbx]
	cmp	QWORD PTR 48[rbx], rcx
	jl	.L7049
	test	al, al
	jne	.L7050
	lea	r14, 528[rsp]
	xor	r15d, r15d
	mov	ecx, 6
	mov	QWORD PTR [rsp], r11
	mov	eax, r15d
	mov	rdi, r14
	lea	r13, 448[rsp]
	rep stosd
	mov	rax, QWORD PTR 72[rbx]
	movsd	xmm0, QWORD PTR [rax]
	call	fb_DoubleToStr@PLT
	mov	rdi, rax
	call	fb_TRIM@PLT
	xor	r8d, r8d
	or	rsi, -1
	or	rcx, -1
	mov	rdx, rax
	mov	rdi, r14
	call	fb_StrAssign@PLT
	mov	eax, r15d
	mov	ecx, 6
	mov	rdi, r13
	rep stosd
	mov	rdi, r12
	call	fb_TRIM@PLT
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdx, rax
	mov	rdi, r13
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR G_VARS$[rip]
	mov	rdx, r14
	mov	rsi, r13
	call	MAPPUT_
	mov	rdi, r14
	call	fb_StrDelete@PLT
	mov	rdi, r13
	call	fb_StrDelete@PLT
	mov	r11, QWORD PTR [rsp]
.L6188:
	xor	r8d, r8d
	or	rcx, -1
	mov	rdx, r12
	or	rsi, -1
	mov	rax, QWORD PTR FORTOP$[rip]
	lea	r13, FORSTACK$[rip]
	mov	QWORD PTR [rsp], r11
	lea	rdi, 8[r13]
	add	rax, 1
	mov	QWORD PTR FORTOP$[rip], rax
	imul	rax, rax, 88
	mov	BYTE PTR [rax+r13], 1
	add	rdi, rax
	call	fb_StrAssign@PLT
	lea	rax, 32[r13]
	or	rcx, -1
	mov	rdx, rbp
	imul	rdi, QWORD PTR FORTOP$[rip], 88
	xor	r8d, r8d
	or	rsi, -1
	add	rdi, rax
	call	fb_StrAssign@PLT
	xor	r9d, r9d
	pxor	xmm0, xmm0
	mov	r11, QWORD PTR [rsp]
	imul	rax, QWORD PTR FORTOP$[rip], 88
	mov	rcx, QWORD PTR G_CURRSTMT$[rip]
	mov	QWORD PTR 56[r13+rax], r9
	mov	rdx, QWORD PTR 48[rbx]
	sub	rdx, QWORD PTR 40[rbx]
	cvtsi2sd	xmm0, rdx
	lea	rdx, 1[rcx]
	mov	QWORD PTR 80[r13+rax], rdx
	lea	rdx, LOOPSTACK$[rip]
	movsd	QWORD PTR 64[r13+rax], xmm0
	mov	rax, QWORD PTR LOOPTOP$[rip]
	add	rax, 1
	mov	QWORD PTR LOOPTOP$[rip], rax
	sal	rax, 4
	mov	BYTE PTR [rax+rdx], 1
	mov	rcx, QWORD PTR 56[r11]
	mov	QWORD PTR 8[rax+rdx], rcx
	jmp	.L5878
.L6179:
	mov	esi, 33
	lea	rdi, .LC426[rip]
	jmp	.L6933
.L7046:
	mov	rdx, QWORD PTR 8[rsp]
	mov	rdi, QWORD PTR G_VARS$[rip]
	mov	rsi, rbx
	call	MAPPUT_
	jmp	.L6163
.L6161:
	mov	esi, 32
	lea	rdi, .LC425[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	r15, QWORD PTR [rsp]
	mov	edx, 1
	xor	edi, edi
	mov	rsi, r15
	call	fb_PrintString@PLT
	mov	rdi, QWORD PTR 8[rsp]
	mov	QWORD PTR G_CURRSTMT$[rip], 99999999
	call	fb_StrDelete@PLT
	mov	rdi, r13
	call	fb_StrDelete@PLT
	mov	rdi, r15
	call	fb_StrDelete@PLT
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	jmp	.L6935
.L7045:
	mov	rsi, QWORD PTR [rsp]
	mov	rdi, QWORD PTR G_VARS$[rip]
	xor	r14d, r14d
	call	MAPGET_
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdi, QWORD PTR 8[rsp]
	mov	rdx, rax
	call	fb_StrAssign@PLT
	jmp	.L6160
.L6157:
	mov	esi, 32
	lea	rdi, .LC425[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	edx, 1
	mov	rsi, rbx
	xor	edi, edi
	call	fb_PrintString@PLT
	mov	rdi, QWORD PTR 8[rsp]
	mov	QWORD PTR G_CURRSTMT$[rip], 99999999
	call	fb_StrDelete@PLT
	mov	rdi, r13
	call	fb_StrDelete@PLT
	mov	rdi, QWORD PTR [rsp]
	call	fb_StrDelete@PLT
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	jmp	.L6935
.L7044:
	mov	rdi, QWORD PTR G_VARS$[rip]
	xor	r15d, r15d
	call	MAPGET_
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdx, rax
	mov	rdi, r13
	call	fb_StrAssign@PLT
	mov	r11, QWORD PTR 16[rsp]
	jmp	.L6156
.L7043:
	xor	r10d, r10d
	mov	QWORD PTR 288[rsp], r10
	mov	QWORD PTR 448[rsp], r10
	mov	r12, QWORD PTR 32[r11]
	test	r12, r12
	je	.L7051
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	rsi, rbx
	mov	QWORD PTR 8[rsp], r11
	call	ARRAYFIND_
	mov	r11, QWORD PTR 8[rsp]
	mov	r12, rax
	mov	rdi, QWORD PTR 32[r11]
	call	EVALUATE
	movsd	xmm0, QWORD PTR 24[rax]
	call	floor@PLT
	xor	eax, eax
	cvttsd2si	r14, xmm0
	cmp	QWORD PTR 48[r12], r14
	setl	al
	neg	eax
	mov	rcx, r14
	sar	rcx, 63
	or	eax, ecx
	cmp	r12, 1
	sbb	edx, edx
	or	eax, edx
	jne	.L6168
	mov	rax, QWORD PTR 72[r12]
	mov	r11, QWORD PTR 8[rsp]
	mov	r15, QWORD PTR [rax+r14*8]
.L6167:
	mov	QWORD PTR 288[rsp], r15
	mov	r13, QWORD PTR 64[r11]
	test	r13, r13
	je	.L7052
	mov	rsi, QWORD PTR [rsp]
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	QWORD PTR 8[rsp], r11
	call	ARRAYFIND_
	mov	r11, QWORD PTR 8[rsp]
	mov	r13, rax
	mov	rdi, QWORD PTR 64[r11]
	call	EVALUATE
	movsd	xmm0, QWORD PTR 24[rax]
	call	floor@PLT
	xor	eax, eax
	cvttsd2si	rbp, xmm0
	cmp	QWORD PTR 48[r13], rbp
	setl	al
	neg	eax
	mov	rcx, rbp
	sar	rcx, 63
	or	eax, ecx
	cmp	r13, 1
	sbb	edx, edx
	or	eax, edx
	jne	.L6172
	mov	rax, QWORD PTR 72[r13]
	movsd	xmm0, QWORD PTR [rax+rbp*8]
.L6171:
	movsd	QWORD PTR 448[rsp], xmm0
	test	r12, r12
	je	.L7053
	mov	rax, QWORD PTR 72[r12]
	movsd	QWORD PTR [rax+r14*8], xmm0
.L6174:
	test	r13, r13
	je	.L7054
.L6176:
	mov	rax, QWORD PTR 72[r13]
	mov	QWORD PTR [rax+rbp*8], r15
	jmp	.L6166
.L7047:
	mov	rsi, QWORD PTR [rsp]
	mov	rdi, QWORD PTR G_VARS$[rip]
	mov	rdx, r13
	call	MAPPUT_
	jmp	.L6165
.L7050:
	lea	r13, 528[rsp]
	xor	eax, eax
	mov	ecx, 6
	mov	QWORD PTR [rsp], r11
	mov	rdi, r13
	rep stosd
	mov	rdi, r12
	call	fb_TRIM@PLT
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdx, rax
	mov	rdi, r13
	call	fb_StrAssign@PLT
	mov	rdx, QWORD PTR 80[rbx]
	mov	rdi, QWORD PTR G_VARS$[rip]
	mov	rsi, r13
	call	MAPPUT_
	mov	rdi, r13
	call	fb_StrDelete@PLT
	mov	r11, QWORD PTR [rsp]
	jmp	.L6188
.L7049:
	mov	rax, QWORD PTR 56[r11]
	add	rax, 1
	mov	QWORD PTR G_CURRSTMT$[rip], rax
	jmp	.L6935
.L7048:
	mov	esi, 25
	lea	rdi, .LC428[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	rsi, r12
	xor	edi, edi
	xor	edx, edx
	call	fb_PrintString@PLT
	mov	esi, 5
	lea	rdi, .LC429[rip]
	jmp	.L6933
.L7054:
	lea	rbp, 528[rsp]
	xor	eax, eax
	mov	ecx, 6
	mov	rdi, rbp
	movq	xmm0, r15
	rep stosd
	call	fb_DoubleToStr@PLT
	mov	rdi, rax
	call	fb_TRIM@PLT
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdi, rbp
	mov	rdx, rax
	call	fb_StrAssign@PLT
	mov	rsi, QWORD PTR [rsp]
	mov	rdi, QWORD PTR G_VARS$[rip]
	mov	rdx, rbp
	call	MAPPUT_
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	jmp	.L6166
.L7053:
	lea	r12, 528[rsp]
	xor	eax, eax
	mov	ecx, 6
	mov	rdi, r12
	rep stosd
	call	fb_DoubleToStr@PLT
	mov	rdi, rax
	call	fb_TRIM@PLT
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdi, r12
	mov	rdx, rax
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR G_VARS$[rip]
	mov	rdx, r12
	mov	rsi, rbx
	call	MAPPUT_
	mov	rdi, r12
	call	fb_StrDelete@PLT
	jmp	.L6174
.L6172:
	mov	esi, 32
	lea	rdi, .LC425[rip]
.L6914:
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	r15, QWORD PTR [rsp]
	mov	edx, 1
	xor	edi, edi
	mov	rsi, r15
	call	fb_PrintString@PLT
	mov	rdi, r15
	mov	QWORD PTR G_CURRSTMT$[rip], 99999999
	call	fb_StrDelete@PLT
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	jmp	.L6935
.L7052:
	mov	rsi, QWORD PTR [rsp]
	mov	rdi, QWORD PTR G_VARS$[rip]
	call	MAPGET_
	mov	rdi, rax
	call	fb_VAL@PLT
	jmp	.L6171
.L6168:
	mov	esi, 32
	lea	rdi, .LC425[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	edx, 1
	mov	rsi, rbx
.L6915:
	xor	edi, edi
	call	fb_PrintString@PLT
	mov	rdi, QWORD PTR [rsp]
	mov	QWORD PTR G_CURRSTMT$[rip], 99999999
	call	fb_StrDelete@PLT
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	jmp	.L6935
.L7051:
	mov	rdi, QWORD PTR G_VARS$[rip]
	mov	rsi, rbx
	mov	QWORD PTR 8[rsp], r11
	xor	r14d, r14d
	call	MAPGET_
	mov	rdi, rax
	call	fb_VAL@PLT
	mov	r11, QWORD PTR 8[rsp]
	movq	r15, xmm0
	jmp	.L6167
.L6517:
	mov	rsi, QWORD PTR [rsp]
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	QWORD PTR 8[rsp], r11
	call	ARRAYFIND_
	mov	r11, QWORD PTR 8[rsp]
	mov	rcx, rax
	neg	rcx
	sbb	edx, edx
	or	edx, r12d
	je	.L6513
	cmp	r13, 1
	sbb	edx, edx
	cmp	rax, 1
	sbb	ecx, ecx
	or	edx, ecx
	jne	.L6151
	mov	rcx, QWORD PTR 48[rax]
	mov	rdx, QWORD PTR 48[r13]
	mov	rdi, QWORD PTR [rsp]
	mov	QWORD PTR 48[r13], rcx
	mov	rcx, QWORD PTR 72[rax]
	mov	QWORD PTR 48[rax], rdx
	mov	rdx, QWORD PTR 72[r13]
	mov	QWORD PTR 72[r13], rcx
	mov	rcx, QWORD PTR 80[rax]
	mov	QWORD PTR 72[rax], rdx
	mov	rdx, QWORD PTR 80[r13]
	mov	QWORD PTR 80[r13], rcx
	mov	QWORD PTR 80[rax], rdx
	call	fb_StrDelete@PLT
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	xor	r10d, r10d
	jmp	.L5803
.L7042:
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	rsi, rbx
	mov	QWORD PTR 8[rsp], r11
	call	ARRAYFIND_
	mov	r11, QWORD PTR 8[rsp]
	mov	r13, rax
	neg	rax
	sbb	r12d, r12d
	cmp	QWORD PTR 64[r11], 0
	je	.L6517
	test	r12d, r12d
	je	.L6513
.L6151:
	mov	esi, 44
	lea	rdi, .LC424[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	mov	rsi, rax
	jmp	.L6915
.L7041:
	xor	eax, eax
	mov	ecx, 6
	lea	r15, .LC399[rip]
	xor	esi, esi
	lea	r14, 320[rsp]
	mov	rdi, r14
	rep stosd
	mov	rdi, rbx
	call	fb_StrLcase2@PLT
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdx, rax
	mov	rdi, r14
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR G_STRVARS$[rip]
	mov	rsi, r14
	call	MAPGET_
	mov	ecx, 2
	mov	rdx, r15
	or	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	mov	rdi, r14
	cmp	eax, 1
	sbb	rbp, rbp
	call	fb_StrDelete@PLT
	mov	rdi, QWORD PTR [rsp]
	test	rbp, rbp
	mov	esi, 1
	setne	r14b
	or	r13, -1
	call	fb_RIGHT@PLT
	or	rsi, -1
	mov	ecx, 2
	mov	rdx, r12
	mov	rdi, rax
	call	fb_StrCompare@PLT
	mov	r11, QWORD PTR 8[rsp]
	test	eax, eax
	je	.L6142
.L6515:
	xor	eax, eax
	mov	ecx, 6
	xor	esi, esi
	mov	QWORD PTR 8[rsp], r11
	lea	r12, 352[rsp]
	mov	rdi, r12
	rep stosd
	mov	rdi, QWORD PTR [rsp]
	call	fb_StrLcase2@PLT
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdx, rax
	mov	rdi, r12
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR G_STRVARS$[rip]
	mov	rsi, r12
	call	MAPGET_
	or	rsi, -1
	mov	ecx, 2
	mov	rdx, r15
	mov	rdi, rax
	call	fb_StrCompare@PLT
	mov	rdi, r12
	cmp	eax, 1
	sbb	r13, r13
	call	fb_StrDelete@PLT
	mov	r11, QWORD PTR 8[rsp]
.L6142:
	test	r13, r13
	setne	al
	cmp	al, r14b
	je	.L6514
	mov	esi, 23
	lea	rdi, .LC422[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	rsi, rbx
	xor	edi, edi
	xor	edx, edx
	call	fb_PrintString@PLT
	mov	esi, 2
	lea	rdi, .LC423[rip]
	jmp	.L6914
.L6975:
.L6112:
	mov	rax, QWORD PTR 392[r13]
	lea	r15, 8[r13]
	xor	ebp, ebp
	lea	r12, -1[rax]
	jmp	.L6137
.L7055:
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	test	rdi, rdi
	je	.L6138
	mov	rsi, r15
	call	ARRAYERASE_.part.0
.L6138:
	add	rbp, 1
	add	r15, 24
.L6137:
	cmp	rbp, r12
	jle	.L7055
	jmp	.L5878
.L6974:
.L6108:
	mov	rax, QWORD PTR 17416[r13]
	sub	rax, 1
	mov	QWORD PTR [rsp], rax
	js	.L5878
	lea	rax, 528[rsp]
	lea	rbx, 8[r13]
	xor	r13d, r13d
	mov	QWORD PTR 8[rsp], rax
	jmp	.L6113
.L6115:
	call	EVALUATE
	movsd	xmm0, QWORD PTR 24[rax]
	call	floor@PLT
	mov	rdi, QWORD PTR 40[rbx]
	pxor	xmm1, xmm1
	cvttsd2si	r12, xmm0
	test	rdi, rdi
	je	.L6118
	call	EVALUATE
	movsd	xmm0, QWORD PTR 24[rax]
	call	floor@PLT
	movapd	xmm1, xmm0
.L6118:
	mov	rdi, QWORD PTR 48[rbx]
	movsd	QWORD PTR 16[rsp], xmm1
	call	EVALUATE
	movsd	xmm0, QWORD PTR 24[rax]
	call	floor@PLT
	push	r15
	.cfi_def_cfa_offset 1368
	mov	rcx, r14
	mov	edx, 2
	cvttsd2si	rax, xmm0
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	r8, r12
	push	rax
	.cfi_def_cfa_offset 1376
	movsd	xmm1, QWORD PTR 32[rsp]
	mov	r15, QWORD PTR 24[rsp]
	cvttsd2si	r9, xmm1
	mov	rsi, r15
	call	ARRAYCREATE_
	pop	rdx
	.cfi_def_cfa_offset 1368
	pop	rcx
	.cfi_def_cfa_offset 1360
	test	al, al
	je	.L6119
	mov	rdi, r15
	call	fb_StrDelete@PLT
.L6120:
	add	r13, 1
	add	rbx, 1088
	cmp	QWORD PTR [rsp], r13
	jl	.L5878
.L6113:
	mov	rdi, QWORD PTR 8[rsp]
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdx, rbx
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	rdi, QWORD PTR 24[rbx]
	mov	r12, QWORD PTR 1080[rbx]
	pxor	xmm0, xmm0
	test	rdi, rdi
	je	.L6114
	call	EVALUATE
	movsd	xmm0, QWORD PTR 24[rax]
	call	floor@PLT
.L6114:
	cmp	QWORD PTR 48[rbx], 0
	cvttsd2si	r14, xmm0
	mov	rdi, QWORD PTR 32[rbx]
	jne	.L6115
	test	rdi, rdi
	je	.L7056
	call	EVALUATE
	movsd	xmm0, QWORD PTR 24[rax]
	call	floor@PLT
	cvttsd2si	r8, xmm0
	lea	rax, 1[r8]
	cmp	rax, r12
	jl	.L7057
.L6122:
.L6124:
	push	r11
	.cfi_def_cfa_offset 1368
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	rcx, r14
	xor	r9d, r9d
	push	0
	.cfi_def_cfa_offset 1376
	mov	rsi, QWORD PTR 24[rsp]
	mov	edx, 1
	call	ARRAYCREATE_
	pop	rbp
	.cfi_def_cfa_offset 1368
	pop	r14
	.cfi_def_cfa_offset 1360
	test	al, al
	je	.L6119
	test	r12, r12
	jg	.L7058
.L6125:
	mov	rdi, QWORD PTR 8[rsp]
	call	fb_StrDelete@PLT
	jmp	.L6120
.L6119:
	mov	QWORD PTR G_CURRSTMT$[rip], 99999999
	mov	rdi, QWORD PTR 8[rsp]
	call	fb_StrDelete@PLT
	jmp	.L6935
.L7058:
	mov	rsi, QWORD PTR 8[rsp]
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	xor	r15d, r15d
	lea	r14, -8[rbx]
	call	ARRAYFIND_
	mov	rbp, rax
	jmp	.L6126
.L6785:
	cmp	BYTE PTR [rax], 0
	jne	.L6129
	imul	rdi, r15, 24
	lea	rdx, 32[rax]
	add	rdi, QWORD PTR 80[rbp]
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	call	fb_StrAssign@PLT
.L6130:
.L6131:
	add	r15, 1
	cmp	r12, r15
	je	.L6125
.L6126:
	mov	rdi, QWORD PTR 64[r14+r15*8]
	call	EVALUATE
	cmp	BYTE PTR 24[rbp], 0
	jne	.L6785
	cmp	BYTE PTR [rax], 0
	je	.L6129
	movsd	xmm0, QWORD PTR 24[rax]
	mov	rax, QWORD PTR 72[rbp]
	movsd	QWORD PTR [rax+r15*8], xmm0
	jmp	.L6131
.L7057:
	mov	esi, 39
	lea	rdi, .LC420[rip]
.L6929:
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	rbx, QWORD PTR 8[rsp]
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rbx
	call	fb_PrintString@PLT
.L6930:
	mov	QWORD PTR G_CURRSTMT$[rip], 99999999
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	jmp	.L6935
.L7056:
	lea	r8, -1[r12]
	jmp	.L6124
.L6973:
.L6106:
	mov	rdi, QWORD PTR 8[r13]
	test	rdi, rdi
	je	.L6109
	call	EVALUATE
	pxor	xmm1, xmm1
	movsd	xmm0, QWORD PTR 24[rax]
	comisd	xmm0, xmm1
	jbe	.L5878
	cmp	BYTE PTR G_BATCHMODE$[rip], 0
	jne	.L5878
	call	floor@PLT
	mov	esi, 1
	cvttsd2si	edi, xmm0
	call	fb_SleepEx@PLT
	jmp	.L5878
.L6972:
.L6104:
	cmp	BYTE PTR G_BATCHMODE$[rip], 0
	jne	.L5878
	xor	edx, edx
	xor	esi, esi
	mov	edi, 7
	call	fb_Color@PLT
	jmp	.L5878
.L6109:
	cmp	BYTE PTR G_BATCHMODE$[rip], 0
	jne	.L5878
	or	edi, -1
	call	fb_Sleep@PLT
	jmp	.L5878
.L6129:
	mov	esi, 37
	lea	rdi, .LC421[rip]
	jmp	.L6929
.L6986:
	cmp	r12, 38
	je	.L7059
	cmp	r12, 39
	je	.L7060
	cmp	r12, 40
	je	.L7061
	cmp	r12, 41
	je	.L7062
	cmp	r12, 42
	je	.L7063
	cmp	r12, 43
	je	.L7064
	cmp	r12, 44
	je	.L7065
	cmp	r12, 45
	je	.L7066
	cmp	r12, 46
	je	.L7067
	cmp	r12, 47
	je	.L7068
	cmp	r12, 48
	jne	.L6382
.L6383:
	mov	rdi, QWORD PTR 32[r13]
	mov	QWORD PTR [rsp], r13
	test	rdi, rdi
	je	.L7069
	call	EVALUATE
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	lea	r13, 448[rsp]
	lea	rdx, 32[rax]
	mov	rdi, r13
	call	fb_StrInit@PLT
	mov	r11, QWORD PTR [rsp]
.L6398:
	xor	r8d, r8d
	or	rcx, -1
	mov	rdx, r13
	or	rsi, -1
	lea	rbp, 528[rsp]
	mov	QWORD PTR [rsp], r11
	mov	rdi, rbp
	call	fb_StrInit@PLT
	mov	rdi, r13
	call	fb_StrDelete@PLT
	mov	r11, QWORD PTR [rsp]
	mov	rsi, rbp
	lea	rdi, 8[r11]
	call	MXPRINT_
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	jmp	.L5878
.L6985:
.L6241:
	mov	rdi, QWORD PTR 48[r13]
	test	rdi, rdi
	je	.L6543
	mov	QWORD PTR 8[rsp], r13
	call	EVALUATE
	mov	r11, QWORD PTR 8[rsp]
	movsd	xmm5, QWORD PTR 24[rax]
	movsd	QWORD PTR [rsp], xmm5
.L6300:
	cmp	BYTE PTR 56[r11], 0
	je	.L6301
	movsd	xmm5, QWORD PTR [rsp]
	xorpd	xmm5, XMMWORD PTR .LC142[rip]
	movsd	QWORD PTR [rsp], xmm5
.L6301:
	cmp	QWORD PTR 32[r11], 0
	lea	rbx, 8[r11]
	je	.L7070
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	rsi, rbx
	mov	QWORD PTR 8[rsp], r11
	call	ARRAYFIND_
	cmp	rax, 1
	mov	rbp, rax
	movsx	eax, BYTE PTR 24[rax]
	sbb	edx, edx
	neg	eax
	or	edx, eax
	jne	.L6305
	mov	r11, QWORD PTR 8[rsp]
	mov	rdi, QWORD PTR 32[r11]
	call	EVALUATE
	movsd	xmm0, QWORD PTR 24[rax]
	call	floor@PLT
	mov	r11, QWORD PTR 8[rsp]
	cmp	QWORD PTR 32[rbp], 2
	sete	al
	cvttsd2si	r12, xmm0
	xor	edx, edx
	mov	rdi, QWORD PTR 40[r11]
	test	rdi, rdi
	setne	dl
	test	edx, eax
	jne	.L7071
	pxor	xmm0, xmm0
	cvtsi2sd	xmm0, QWORD PTR 56[rbp]
.L6308:
	cvttsd2si	rcx, xmm0
	mov	rsi, QWORD PTR 56[rbp]
	xor	edx, edx
	mov	rax, QWORD PTR 64[rbp]
	mov	r8, QWORD PTR 32[rbp]
	mov	r9, QWORD PTR 40[rbp]
	cmp	rsi, rcx
	setg	dl
	xor	edi, edi
	neg	edx
	cmp	rax, rcx
	setl	dil
	neg	edi
	or	edx, edi
	xor	edi, edi
	cmp	r8, 2
	cmovne	edx, edi
	xor	edi, edi
	cmp	QWORD PTR 48[rbp], r12
	setl	dil
	xor	r10d, r10d
	neg	edi
	cmp	r9, r12
	setg	r10b
	neg	r10d
	or	edi, r10d
	or	edx, edi
	jne	.L6309
	sub	r12, r9
	cmp	r8, 2
	je	.L7072
.L6310:
	mov	rax, QWORD PTR 72[rbp]
	movsd	xmm0, QWORD PTR [rsp]
	lea	rax, [rax+r12*8]
	addsd	xmm0, QWORD PTR [rax]
	movsd	QWORD PTR [rax], xmm0
	jmp	.L5878
.L6543:
	movsd	xmm4, QWORD PTR .LC19[rip]
	movsd	QWORD PTR [rsp], xmm4
	jmp	.L6300
.L7072:
	add	rax, 1
	sub	rax, rsi
	imul	rax, r12
	sub	rax, rsi
	lea	r12, [rax+rcx]
	jmp	.L6310
.L6309:
	mov	esi, 35
	lea	rdi, .LC447[rip]
.L6939:
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	edx, 1
	mov	rsi, rbx
	xor	edi, edi
	call	fb_PrintString@PLT
	jmp	.L6938
.L7071:
	call	EVALUATE
	movsd	xmm0, QWORD PTR 24[rax]
	call	floor@PLT
	jmp	.L6308
.L6305:
	mov	esi, 24
	lea	rdi, .LC446[rip]
	jmp	.L6925
.L7070:
	mov	esi, 1
	mov	rdi, rbx
	call	fb_RIGHT@PLT
	or	rsi, -1
	mov	ecx, 2
	lea	rdx, .LC47[rip]
	mov	rdi, rax
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L7073
.L6303:
	mov	esi, 24
	lea	rdi, .LC448[rip]
	jmp	.L6925
.L7069:
	lea	r13, 448[rsp]
	xor	r8d, r8d
	mov	ecx, 1
	or	rsi, -1
	lea	rdx, .LC23[rip]
	mov	rdi, r13
	call	fb_StrInit@PLT
	mov	r11, QWORD PTR [rsp]
	jmp	.L6398
.L6382:
	cmp	r12, 49
	je	.L7074
	cmp	r12, 50
	je	.L7075
	cmp	r12, 51
	je	.L7076
	cmp	r12, 52
	je	.L7077
	cmp	r12, 53
	je	.L7078
	cmp	r12, 54
	je	.L7079
	cmp	r12, 55
	je	.L7080
	cmp	r12, 56
	je	.L5878
	cmp	r12, 57
	je	.L6481
	cmp	r12, 58
	je	.L7081
	cmp	r12, 59
	je	.L7082
	cmp	r12, 60
	jne	.L5878
.L6506:
	mov	rax, QWORD PTR G_CALLDEPTH$[rip]
	test	rax, rax
	jle	.L6512
	imul	rax, rax, 40
	lea	rdx, G_CALLSTACK$[rip-8]
	mov	BYTE PTR [rdx+rax], 1
	jmp	.L5878
.L7073:
	lea	rbp, 448[rsp]
	xor	eax, eax
	mov	ecx, 6
	xor	esi, esi
	mov	rdi, rbp
	rep stosd
	mov	rdi, rbx
	call	fb_StrLcase2@PLT
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdx, rax
	mov	rdi, rbp
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR G_STRVARS$[rip]
	mov	rsi, rbp
	call	MAPGET_
	or	rsi, -1
	mov	ecx, 2
	lea	rdx, .LC399[rip]
	mov	rdi, rax
	call	fb_StrCompare@PLT
	mov	rdi, rbp
	mov	r12d, eax
	call	fb_StrDelete@PLT
	cmp	r12d, 1
	sbb	r12d, r12d
	test	r12d, r12d
	jne	.L6303
	mov	rdi, QWORD PTR G_VARS$[rip]
	mov	rsi, rbx
	lea	rbp, 528[rsp]
	call	MAPGET_
	mov	rdi, rax
	call	fb_VAL@PLT
	mov	eax, r12d
	mov	rdi, rbp
	mov	ecx, 6
	rep stosd
	addsd	xmm0, QWORD PTR [rsp]
	call	fb_DoubleToStr@PLT
	mov	rdi, rax
	call	fb_TRIM@PLT
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdi, rbp
	mov	rdx, rax
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR G_VARS$[rip]
	mov	rdx, rbp
	mov	rsi, rbx
	call	MAPPUT_
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	jmp	.L5878
.L6512:
	mov	esi, 50
	lea	rdi, .LC476[rip]
	jmp	.L6925
.L7082:
.L6497:
	mov	rax, QWORD PTR G_CALLDEPTH$[rip]
	test	rax, rax
	jle	.L6507
	sub	rax, 1
	lea	rbx, 8[r13]
	lea	r12, 448[rsp]
	mov	QWORD PTR [rsp], rax
	mov	rax, QWORD PTR 776[r13]
	xor	r13d, r13d
	lea	r14, -1[rax]
.L6508:
	cmp	r13, r14
	jg	.L5878
	or	rcx, -1
	xor	r8d, r8d
	mov	rdx, rbx
	or	rsi, -1
	mov	rdi, r12
	call	fb_StrInit@PLT
	mov	esi, 1
	mov	rdi, r12
	call	fb_RIGHT@PLT
	or	rsi, -1
	mov	ecx, 2
	lea	rdx, .LC47[rip]
	mov	rdi, rax
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L7083
	lea	rbp, 416[rsp]
	xor	r8d, r8d
	mov	ecx, 2
	or	rsi, -1
	lea	rdx, .LC37[rip]
	mov	rdi, rbp
	call	fb_StrInit@PLT
.L6509:
	xor	r8d, r8d
	or	rcx, -1
	mov	rdx, rbp
	or	rsi, -1
	lea	r15, 528[rsp]
	add	r13, 1
	add	rbx, 24
	mov	rdi, r15
	call	fb_StrInit@PLT
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	mov	rdi, QWORD PTR [rsp]
	mov	rdx, r15
	mov	rsi, r12
	call	FRAMESAVEANDSETVAR_
	mov	rdi, r15
	call	fb_StrDelete@PLT
	mov	rdi, r12
	call	fb_StrDelete@PLT
	jmp	.L6508
.L7081:
.L6483:
	lea	rbx, 8[r13]
	mov	QWORD PTR [rsp], r13
	mov	rdi, rbx
	call	PROCFIND_
	mov	r14, rax
	test	rax, rax
	js	.L6498
	mov	r11, QWORD PTR [rsp]
	mov	edi, 1
	mov	esi, 1
	mov	rbp, QWORD PTR 32[r11]
	mov	QWORD PTR 16[rsp], r11
	test	rbp, rbp
	lea	r15, -1[rbp]
	cmovg	rdi, rbp
	xor	r12d, r12d
	sal	rdi, 6
	call	calloc@PLT
	lea	rdi, 528[rsp]
	mov	ecx, 32
	mov	rbx, rax
	xor	eax, eax
	mov	QWORD PTR 8[rsp], rdi
	rep stosd
	mov	QWORD PTR [rsp], rbx
	mov	r13, rbx
	mov	rbx, QWORD PTR 16[rsp]
.L6499:
	cmp	r12, r15
	jg	.L6502
	mov	rdi, QWORD PTR 40[rbx+r12*8]
	call	EVALUATE
	test	rax, rax
	je	.L6552
	movzx	edx, BYTE PTR [rax]
	lea	rdi, 32[r13]
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	BYTE PTR 0[r13], dl
	movzx	edx, BYTE PTR 1[rax]
	mov	BYTE PTR 1[r13], dl
	movzx	edx, BYTE PTR 2[rax]
	mov	BYTE PTR 2[r13], dl
	movzx	edx, BYTE PTR 3[rax]
	mov	BYTE PTR 3[r13], dl
	movsd	xmm0, QWORD PTR 24[rax]
	movsd	QWORD PTR 24[r13], xmm0
	movsd	xmm0, QWORD PTR 56[rax]
	movsd	QWORD PTR 56[r13], xmm0
	mov	rdx, QWORD PTR 8[rax]
	mov	QWORD PTR 8[r13], rdx
	mov	rdx, QWORD PTR 16[rax]
	mov	QWORD PTR 16[r13], rdx
	lea	rdx, 32[rax]
	call	fb_StrAssign@PLT
.L6500:
.L6552:
.L6501:
	mov	rax, QWORD PTR 8[rsp]
	mov	QWORD PTR [rax+r12*8], r13
	add	r12, 1
	add	r13, 64
	jmp	.L6499
.L6502:
	mov	rbx, QWORD PTR [rsp]
	mov	rsi, QWORD PTR 8[rsp]
	mov	rdx, rbp
	mov	rdi, r14
	xor	ebp, ebp
	lea	r14, .LC23[rip]
	call	CALLUSERPROC_
	lea	r13, 32[rbx]
.L6504:
	cmp	rbp, r15
	jg	.L6505
	mov	rdi, r13
	xor	r8d, r8d
	mov	ecx, 1
	mov	rdx, r14
	or	rsi, -1
	add	rbp, 1
	add	r13, 64
	call	fb_StrAssign@PLT
	jmp	.L6504
.L6498:
	mov	esi, 30
	lea	rdi, .LC474[rip]
	jmp	.L6939
.L6505:
	mov	rdi, rbx
	call	free@PLT
	jmp	.L5878
.L7083:
	lea	rbp, 416[rsp]
	xor	r8d, r8d
	mov	ecx, 1
	or	rsi, -1
	lea	rdx, .LC23[rip]
	mov	rdi, rbp
	call	fb_StrInit@PLT
	jmp	.L6509
.L6507:
	mov	esi, 60
	lea	rdi, .LC475[rip]
	jmp	.L6925
.L6481:
	lea	rbx, 32[r13]
	mov	esi, 7
	mov	QWORD PTR [rsp], r13
	mov	rdi, rbx
	call	fb_LEFT@PLT
	or	rsi, -1
	mov	ecx, 8
	lea	rdx, .LC472[rip]
	mov	rdi, rax
	call	fb_StrCompare@PLT
	mov	r11, QWORD PTR [rsp]
	test	eax, eax
	mov	r13d, eax
	je	.L6484
	mov	rdi, rbx
	call	TYPEFINDDEF_
	mov	r11, QWORD PTR [rsp]
	test	rax, rax
	mov	rbp, rax
	js	.L7084
	lea	r13, 384[rsp]
	xor	eax, eax
	lea	r12, 8[r11]
	xor	esi, esi
	mov	ecx, 6
	mov	rdi, r13
	mov	QWORD PTR [rsp], r11
	rep stosd
	mov	rdi, r12
	imul	rbp, rbp, 1824
	call	fb_StrLcase2@PLT
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdx, rax
	mov	rdi, r13
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR G_VARTYPES$[rip]
	mov	rdx, rbx
	mov	rsi, r13
	call	MAPPUT_
	mov	rdi, r13
	call	fb_StrDelete@PLT
	mov	r11, QWORD PTR [rsp]
	cmp	BYTE PTR 56[r11], 0
	jne	.L7085
	mov	rax, QWORD PTR G_TYPEDEFS$[rip]
	xor	ebx, ebx
	lea	r15, .LC40[rip]
	mov	r13, QWORD PTR 1816[rbp+rax]
	sub	r13, 1
.L6492:
	cmp	rbx, r13
	jg	.L5878
	xor	r14d, r14d
	mov	ecx, 6
	or	rdx, -1
	mov	rsi, r12
	lea	r9, 416[rsp]
	mov	eax, r14d
	mov	r8d, 2
	add	rbx, 1
	mov	rdi, r9
	rep stosd
	mov	rdi, r9
	mov	rcx, r15
	call	fb_StrConcat@PLT
	mov	ecx, 6
	or	r8, -1
	lea	r9, 448[rsp]
	mov	rdi, r9
	mov	rsi, rax
	mov	eax, r14d
	or	rdx, -1
	rep stosd
	mov	rax, QWORD PTR G_TYPEDEFS$[rip]
	mov	rdi, r9
	lea	r14, 528[rsp]
	lea	rcx, 24[rbp+rax]
	call	fb_StrConcat@PLT
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdx, rax
	mov	rdi, r14
	call	fb_StrInit@PLT
	mov	rax, QWORD PTR G_TYPEDEFS$[rip]
	mov	rdi, QWORD PTR G_VARS$[rip]
	mov	rsi, r14
	lea	rdx, 56[rbp+rax]
	add	rbp, 56
	call	MAPPUT_
	mov	rdi, r14
	call	fb_StrDelete@PLT
	jmp	.L6492
.L7080:
.L6447:
	lea	r15, 8[r13]
	or	rsi, -1
	mov	rdi, r15
	call	fb_StrLen@PLT
	test	rax, rax
	jne	.L7086
	xor	esi, esi
	mov	QWORD PTR G_DATAPTR$[rip], rsi
	jmp	.L5878
.L7085:
	mov	rdi, QWORD PTR 64[r11]
	pxor	xmm0, xmm0
	test	rdi, rdi
	je	.L6493
	mov	QWORD PTR [rsp], r11
	call	EVALUATE
	movsd	xmm0, QWORD PTR 24[rax]
	call	floor@PLT
	mov	r11, QWORD PTR [rsp]
.L6493:
	cvttsd2si	rax, xmm0
	mov	rdi, QWORD PTR 72[r11]
	xor	r14d, r14d
	lea	r15, .LC40[rip]
	mov	QWORD PTR [rsp], rax
	call	EVALUATE
	movsd	xmm0, QWORD PTR 24[rax]
	call	floor@PLT
	cvttsd2si	rax, xmm0
	mov	QWORD PTR 8[rsp], rax
	mov	rax, QWORD PTR G_TYPEDEFS$[rip]
	mov	rbx, QWORD PTR 1816[rbp+rax]
	sub	rbx, 1
.L6494:
	cmp	r14, rbx
	jg	.L5878
	xor	r13d, r13d
	mov	ecx, 6
	or	rdx, -1
	mov	rsi, r12
	lea	r9, 416[rsp]
	mov	eax, r13d
	mov	r8d, 2
	mov	rdi, r9
	rep stosd
	mov	rdi, r9
	mov	rcx, r15
	call	fb_StrConcat@PLT
	mov	ecx, 6
	or	r8, -1
	lea	r9, 448[rsp]
	mov	rdi, r9
	mov	rsi, rax
	mov	eax, r13d
	or	rdx, -1
	rep stosd
	mov	rax, QWORD PTR G_TYPEDEFS$[rip]
	mov	rdi, r9
	lea	r13, 528[rsp]
	lea	rcx, 24[rbp+rax]
	imul	rax, r14, 56
	add	r14, 1
	add	rcx, rax
	call	fb_StrConcat@PLT
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdx, rax
	mov	rdi, r13
	call	fb_StrInit@PLT
	mov	edx, 1
	xor	r9d, r9d
	mov	rsi, r13
	push	rax
	.cfi_def_cfa_offset 1368
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	push	0
	.cfi_def_cfa_offset 1376
	mov	r8, QWORD PTR 24[rsp]
	mov	rcx, QWORD PTR 16[rsp]
	call	ARRAYCREATE_
	mov	rdi, r13
	call	fb_StrDelete@PLT
	pop	rdx
	.cfi_def_cfa_offset 1368
	pop	rcx
	.cfi_def_cfa_offset 1360
	jmp	.L6494
.L7086:
	mov	rdi, QWORD PTR G_DATALABELS$[rip]
	mov	rsi, r15
	lea	rbp, 528[rsp]
	call	MAPGET_
	or	rsi, -1
	xor	r8d, r8d
	or	rcx, -1
	mov	rdi, rbp
	mov	rdx, rax
	call	fb_StrInit@PLT
	or	rsi, -1
	mov	rdi, rbp
	call	fb_StrLen@PLT
	test	rax, rax
	jle	.L7087
	mov	rdi, rbp
	call	fb_VAL@PLT
	call	nearbyint@PLT
	mov	rdi, rbp
	cvttsd2si	rax, xmm0
	mov	QWORD PTR G_DATAPTR$[rip], rax
	call	fb_StrDelete@PLT
	jmp	.L5878
.L7084:
	mov	esi, 29
	lea	rdi, .LC473[rip]
	jmp	.L6939
.L7077:
.L6414:
	mov	rax, QWORD PTR 8[r13]
	test	rax, rax
	je	.L6423
	cmp	rax, 1
	je	.L7088
	cmp	rax, 2
	jne	.L5878
.L6426:
	mov	rdi, QWORD PTR 16[r13]
	lea	rbp, 448[rsp]
	mov	QWORD PTR [rsp], r13
	lea	rbx, 528[rsp]
	call	EVALUATE
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	lea	rdx, 32[rax]
	mov	rdi, rbp
	call	fb_StrInit@PLT
	mov	r11, QWORD PTR [rsp]
	mov	rdi, QWORD PTR 24[r11]
	call	EVALUATE
	or	rsi, -1
	xor	r8d, r8d
	or	rcx, -1
	mov	rdi, rbx
	lea	rdx, 32[rax]
	call	fb_StrInit@PLT
	mov	rsi, rbx
	mov	rdi, rbp
	call	FILERENAME_
	test	al, al
	je	.L6428
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	jmp	.L5878
.L7076:
.L6411:
	mov	rax, QWORD PTR 136[r13]
	test	rax, rax
	je	.L6415
	lea	rbp, -1[rax]
	xor	ebx, ebx
	mov	r12, r13
.L6416:
	cmp	rbx, rbp
	jg	.L5878
	mov	rdi, QWORD PTR 8[r12+rbx*8]
	test	rdi, rdi
	je	.L6550
	call	EVALUATE
	movsd	xmm0, QWORD PTR 24[rax]
	call	floor@PLT
	cvttsd2si	rdi, xmm0
	call	FILECLOSE_
.L6417:
.L6418:
.L6550:
.L6419:
	add	rbx, 1
	jmp	.L6416
.L6415:
	call	FILECLOSEALL_
	jmp	.L5878
.L7088:
.L6425:
	mov	rdi, QWORD PTR 16[r13]
	lea	rbx, 528[rsp]
	call	EVALUATE
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdi, rbx
	lea	rdx, 32[rax]
	call	fb_StrInit@PLT
	mov	rdi, rbx
	call	FILEKILL_
	test	al, al
	je	.L6930
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	jmp	.L5878
.L6423:
	mov	rdi, QWORD PTR 16[r13]
	mov	QWORD PTR [rsp], r13
	call	EVALUATE
	movsd	xmm0, QWORD PTR 24[rax]
	call	floor@PLT
	mov	r11, QWORD PTR [rsp]
	movq	rbx, xmm0
	mov	rdi, QWORD PTR 24[r11]
	call	EVALUATE
	movsd	xmm0, QWORD PTR 24[rax]
	call	nearbyint@PLT
	movq	xmm5, rbx
	cvttsd2si	rsi, xmm0
	cvttsd2si	rdi, xmm5
	call	FILESEEK_
	test	al, al
	jne	.L5878
	jmp	.L6938
.L7075:
.L6400:
	mov	rdi, QWORD PTR 8[r13]
	lea	rbp, 528[rsp]
	mov	QWORD PTR [rsp], r13
	call	EVALUATE
	or	rsi, -1
	xor	r8d, r8d
	or	rcx, -1
	lea	rdx, 32[rax]
	mov	rdi, rbp
	call	fb_StrInit@PLT
	mov	r11, QWORD PTR [rsp]
	mov	rdi, QWORD PTR 40[r11]
	call	EVALUATE
	movsd	xmm0, QWORD PTR 24[rax]
	call	floor@PLT
	mov	r11, QWORD PTR [rsp]
	mov	rdi, rbp
	cvttsd2si	rdx, xmm0
	lea	rsi, 16[r11]
	call	FILEOPEN_
	test	al, al
	je	.L6932
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	jmp	.L5878
.L7074:
.L6396:
	mov	rax, QWORD PTR 8[r13]
	test	rax, rax
	je	.L6401
	cmp	rax, 1
	je	.L7089
	cmp	rax, 2
	je	.L7090
	cmp	rax, 3
	je	.L7091
	cmp	rax, 4
	jne	.L5878
.L6409:
	mov	rdi, QWORD PTR G_DICTS$[rip]
	lea	rdx, 40[r13]
	lea	rsi, 16[r13]
	call	DICTKEYSTOARRAY_
	test	al, al
	jne	.L5878
	jmp	.L6938
.L7079:
.L6430:
	mov	rax, QWORD PTR 1288[r13]
	lea	rbp, 8[r13]
	xor	r12d, r12d
	lea	rbx, 568[rsp]
	mov	r15, r13
	lea	r14, -1[rax]
	mov	QWORD PTR [rsp], r14
.L6448:
	mov	rax, QWORD PTR [rsp]
	cmp	r12, rax
	jg	.L5878
	mov	rax, QWORD PTR G_DATAPTR$[rip]
	cmp	rax, QWORD PTR G_DATACNT$[rip]
	jge	.L7092
	xor	edi, edi
	sal	rax, 6
	add	rax, QWORD PTR G_DATAITEMS$[rip]
	xor	r8d, r8d
	mov	QWORD PTR 536[rsp], rdi
	mov	rdx, rax
	mov	ecx, 6
	xor	eax, eax
	mov	QWORD PTR 544[rsp], rdi
	add	rdx, 40
	or	rsi, -1
	lea	r14, 416[rsp]
	mov	QWORD PTR 552[rsp], rdi
	mov	QWORD PTR 560[rsp], rdi
	mov	rdi, rbx
	mov	BYTE PTR 528[rsp], 0
	mov	BYTE PTR 529[rsp], 0
	mov	BYTE PTR 530[rsp], 0
	mov	BYTE PTR 531[rsp], 0
	rep stosd
	or	rcx, -1
	mov	rdi, rbx
	movzx	eax, BYTE PTR -40[rdx]
	mov	BYTE PTR 528[rsp], al
	movzx	eax, BYTE PTR -39[rdx]
	mov	BYTE PTR 529[rsp], al
	movzx	eax, BYTE PTR -38[rdx]
	mov	BYTE PTR 530[rsp], al
	movzx	eax, BYTE PTR -37[rdx]
	mov	BYTE PTR 531[rsp], al
	mov	rax, QWORD PTR -32[rdx]
	mov	QWORD PTR 536[rsp], rax
	mov	rax, QWORD PTR -24[rdx]
	mov	QWORD PTR 544[rsp], rax
	movsd	xmm0, QWORD PTR -16[rdx]
	movsd	QWORD PTR 552[rsp], xmm0
	movsd	xmm0, QWORD PTR -8[rdx]
	movsd	QWORD PTR 560[rsp], xmm0
	call	fb_StrAssign@PLT
	xor	r8d, r8d
	or	rsi, -1
	mov	rdi, r14
	mov	ecx, 1
	lea	rdx, .LC23[rip]
	add	QWORD PTR G_DATAPTR$[rip], 1
	call	fb_StrInit@PLT
	cmp	BYTE PTR 529[rsp], 0
	jne	.L7093
	cmp	BYTE PTR 531[rsp], 0
	jne	.L7094
	cmp	BYTE PTR 530[rsp], 0
	jne	.L7095
	cmp	BYTE PTR 528[rsp], 0
	jne	.L7096
	xor	r8d, r8d
	or	rcx, -1
	mov	rdx, rbx
	or	rsi, -1
	mov	rdi, r14
	call	fb_StrAssign@PLT
.L6457:
	cmp	QWORD PTR 776[r15+r12*8], 0
	je	.L7097
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	rsi, rbp
	call	ARRAYFIND_
	test	rax, rax
	mov	QWORD PTR 8[rsp], rax
	je	.L6464
	mov	rdi, QWORD PTR 776[r15+r12*8]
	call	EVALUATE
	movsd	xmm0, QWORD PTR 24[rax]
	call	floor@PLT
	mov	rdi, QWORD PTR 1032[r15+r12*8]
	mov	rdx, QWORD PTR 8[rsp]
	cvttsd2si	r13, xmm0
	test	rdi, rdi
	je	.L7098
	cmp	QWORD PTR 32[rdx], 1
	mov	QWORD PTR 8[rsp], rdx
	jle	.L6469
	call	EVALUATE
	movsd	xmm0, QWORD PTR 24[rax]
	call	floor@PLT
	mov	rdx, QWORD PTR 8[rsp]
	xor	edi, edi
	cvttsd2si	rcx, xmm0
	cmp	QWORD PTR 48[rdx], r13
	mov	r8, QWORD PTR 40[rdx]
	setl	dil
	xor	r9d, r9d
	mov	rsi, QWORD PTR 56[rdx]
	mov	rax, QWORD PTR 64[rdx]
	neg	edi
	cmp	r8, r13
	setg	r9b
	neg	r9d
	or	edi, r9d
	xor	r9d, r9d
	cmp	rsi, rcx
	setg	r9b
	neg	r9d
	or	edi, r9d
	xor	r9d, r9d
	cmp	rax, rcx
	setl	r9b
	neg	r9d
	or	edi, r9d
	jne	.L6927
	add	rax, 1
	sub	r13, r8
	sub	rax, rsi
	imul	rax, r13
	sub	rax, rsi
	lea	r13, [rax+rcx]
.L6472:
	cmp	BYTE PTR 24[rdx], 0
	jne	.L6473
	movsd	xmm0, QWORD PTR 552[rsp]
	mov	rax, QWORD PTR 72[rdx]
	movsd	QWORD PTR [rax+r13*8], xmm0
	mov	rax, QWORD PTR 80[rdx]
	test	rax, rax
	je	.L6463
	imul	r13, r13, 24
	lea	rdi, [rax+r13]
.L6922:
	xor	r8d, r8d
	or	rcx, -1
	mov	rdx, r14
	or	rsi, -1
	call	fb_StrAssign@PLT
.L6463:
	mov	rdi, r14
	add	r12, 1
	add	rbp, 24
	call	fb_StrDelete@PLT
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	jmp	.L6448
.L6473:
	imul	r13, r13, 24
	mov	rdi, QWORD PTR 80[rdx]
	add	rdi, r13
	jmp	.L6922
.L6927:
	mov	esi, 47
	lea	rdi, .LC470[rip]
	mov	QWORD PTR [rsp], r14
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	edx, 1
	mov	rsi, rbp
	jmp	.L6915
.L6469:
	mov	esi, 40
	lea	rdi, .LC469[rip]
.L6928:
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	edx, 1
	mov	rsi, rbp
	xor	edi, edi
	call	fb_PrintString@PLT
	mov	rdi, r14
	mov	QWORD PTR G_CURRSTMT$[rip], 99999999
	call	fb_StrDelete@PLT
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	jmp	.L6935
.L7098:
	xor	eax, eax
	mov	rsi, QWORD PTR 40[rdx]
	cmp	QWORD PTR 48[rdx], r13
	setl	al
	xor	ecx, ecx
	neg	eax
	cmp	rsi, r13
	setg	cl
	neg	ecx
	or	eax, ecx
	jne	.L6927
	sub	r13, rsi
	jmp	.L6472
.L6464:
	mov	esi, 40
	lea	rdi, .LC468[rip]
	jmp	.L6928
.L7097:
	mov	rdi, QWORD PTR G_VARS$[rip]
	mov	rdx, r14
	mov	rsi, rbp
	call	MAPPUT_
	jmp	.L6463
.L7096:
	movsd	xmm0, QWORD PTR 552[rsp]
	call	fb_DoubleToStr@PLT
	mov	rdi, rax
	call	fb_TRIM@PLT
.L6921:
	mov	rdx, rax
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdi, r14
	call	fb_StrAssign@PLT
	jmp	.L6457
.L7095:
	movsd	xmm1, QWORD PTR 560[rsp]
	movsd	xmm0, QWORD PTR 552[rsp]
	call	CENCODE_
	jmp	.L6921
.L7094:
	mov	rsi, QWORD PTR 544[rsp]
	mov	rdi, QWORD PTR 536[rsp]
	call	RENCODE_
	jmp	.L6921
.L7093:
	pxor	xmm0, xmm0
	lea	r13, 448[rsp]
	mov	r8d, 0
	ucomisd	xmm0, QWORD PTR 552[rsp]
	jp	.L6454
	jne	.L6454
	mov	ecx, 6
	lea	rdx, .LC212[rip]
	or	rsi, -1
	mov	rdi, r13
	call	fb_StrInit@PLT
.L6456:
	mov	rdi, r14
	xor	r8d, r8d
	or	rcx, -1
	mov	rdx, r13
	or	rsi, -1
	call	fb_StrAssign@PLT
	mov	rdi, r13
	call	fb_StrDelete@PLT
	jmp	.L6457
.L7092:
	mov	esi, 26
	lea	rdi, .LC467[rip]
	jmp	.L6925
.L7091:
.L6408:
	mov	rdi, QWORD PTR G_DICTS$[rip]
	lea	rsi, 16[r13]
	call	DICTCLEAR_
	jmp	.L5878
.L7090:
.L6405:
	mov	rdi, QWORD PTR 64[r13]
	mov	QWORD PTR [rsp], r13
	call	EVALUATE
	mov	r11, QWORD PTR [rsp]
	mov	rdi, QWORD PTR G_DICTS$[rip]
	lea	rdx, 32[rax]
	lea	rsi, 16[r11]
	call	DICTDELKEY_
	jmp	.L5878
.L7089:
.L6403:
	mov	rdi, QWORD PTR G_DICTS$[rip]
	lea	rbx, 16[r13]
	mov	QWORD PTR [rsp], r13
	mov	rsi, rbx
	call	DICTFIND_
	mov	rbp, rax
	test	rax, rax
	je	.L6406
	mov	r11, QWORD PTR [rsp]
	lea	r12, 528[rsp]
	lea	rbx, 448[rsp]
	mov	rdi, QWORD PTR 64[r11]
	call	EVALUATE
	xor	r8d, r8d
	or	rsi, -1
	or	rcx, -1
	lea	rdx, 32[rax]
	mov	rdi, r12
	call	fb_StrInit@PLT
	mov	r11, QWORD PTR [rsp]
	mov	rdi, QWORD PTR 72[r11]
	call	EVALUATE
	mov	rdi, rbx
	mov	ecx, 6
	mov	rdx, rax
	xor	eax, eax
	rep stosd
	mov	rdi, rdx
	call	ENCODEVALUEFORVARS_
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdi, rbx
	mov	rdx, rax
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR 24[rbp]
	mov	rdx, rbx
	mov	rsi, r12
	call	MAPPUT_
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	mov	rdi, r12
	call	fb_StrDelete@PLT
	jmp	.L5878
.L6401:
	mov	rdi, QWORD PTR G_DICTS$[rip]
	lea	rsi, 16[r13]
	test	rdi, rdi
	je	.L5878
	call	DICTCREATE_.part.0
	jmp	.L5878
.L6406:
	mov	esi, 32
	lea	rdi, .LC466[rip]
	jmp	.L6939
.L6484:
	mov	rdi, rbx
	or	rdx, -1
	mov	esi, 8
	mov	QWORD PTR [rsp], r11
	call	fb_StrMid@PLT
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	lea	rbx, 384[rsp]
	mov	rdx, rax
	mov	rdi, rbx
	call	fb_StrInit@PLT
	mov	ecx, 7
	or	rsi, -1
	mov	rdi, rbx
	lea	rdx, .LC332[rip]
	call	fb_StrCompare@PLT
	mov	r11, QWORD PTR [rsp]
	mov	r12d, eax
	lea	r14, 8[r11]
	test	eax, eax
	je	.L6487
	lea	rbp, 528[rsp]
	mov	ecx, 6
	mov	eax, r13d
	xor	r8d, r8d
	mov	rdi, rbp
	lea	rdx, .LC37[rip]
	rep stosd
	mov	ecx, 2
.L6923:
.L6488:
	or	rsi, -1
	mov	rdi, rbp
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR G_VARS$[rip]
	mov	rdx, rbp
	mov	rsi, r14
	call	MAPPUT_
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	xor	r10d, r10d
	jmp	.L5803
.L7087:
	mov	esi, 48
	lea	rdi, .LC471[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	edx, 1
	mov	rsi, r15
	jmp	.L6936
.L6487:
	lea	r13, 448[rsp]
	mov	ecx, 6
	xor	r8d, r8d
	or	rsi, -1
	mov	rdi, r13
	lea	rbp, 416[rsp]
	lea	rdx, .LC399[rip]
	rep stosd
	mov	ecx, 2
	mov	rdi, r13
	call	fb_StrAssign@PLT
	mov	rdi, rbp
	mov	eax, r12d
	mov	ecx, 6
	rep stosd
	xor	esi, esi
	mov	rdi, r14
	call	fb_StrLcase2@PLT
	xor	r8d, r8d
	or	rcx, -1
	mov	rdi, rbp
	mov	rdx, rax
	or	rsi, -1
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR G_STRVARS$[rip]
	mov	rdx, r13
	mov	rsi, rbp
	call	MAPPUT_
	mov	rdi, r13
	call	fb_StrDelete@PLT
	mov	rdi, rbp
	lea	rbp, 528[rsp]
	call	fb_StrDelete@PLT
	mov	ecx, 6
	mov	rdi, rbp
	mov	eax, r12d
	rep stosd
	xor	r8d, r8d
	mov	ecx, 1
	lea	rdx, .LC23[rip]
	jmp	.L6923
.L7078:
.L6422:
	mov	rdi, QWORD PTR G_VARS$[rip]
	lea	rbp, 16[r13]
	mov	QWORD PTR [rsp], r13
	lea	r13, 448[rsp]
	mov	rsi, rbp
	call	MAPGET_
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdx, rax
	mov	rdi, r13
	call	fb_StrInit@PLT
	mov	r11, QWORD PTR [rsp]
	mov	rdi, QWORD PTR 56[r11]
	call	EVALUATE
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	lea	rdx, 32[rax]
	lea	rax, 528[rsp]
	mov	rdi, rax
	mov	QWORD PTR 8[rsp], rax
	call	fb_StrInit@PLT
	mov	r11, QWORD PTR [rsp]
	mov	rdi, QWORD PTR 40[r11]
	call	EVALUATE
	movsd	xmm0, QWORD PTR 24[rax]
	call	floor@PLT
	mov	r11, QWORD PTR [rsp]
	cvttsd2si	rbx, xmm0
	mov	rax, QWORD PTR 8[r11]
	cmp	rax, 1
	je	.L6431
	cmp	rax, 2
	je	.L7099
.L6432:
	test	rbx, rbx
	jle	.L6445
	cmp	rax, 3
	je	.L7100
.L6435:
.L6443:
.L6444:
.L6445:
	mov	rdi, QWORD PTR 8[rsp]
	call	fb_StrDelete@PLT
	mov	rdi, r13
	call	fb_StrDelete@PLT
	jmp	.L5878
.L7099:
.L6433:
	mov	QWORD PTR [rsp], r11
	test	rbx, rbx
	jle	.L6445
	or	rsi, -1
	mov	rdi, r13
	call	fb_StrLen@PLT
	cmp	rbx, rax
	jg	.L6445
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	call	fb_StrLen@PLT
	test	rax, rax
	jle	.L6445
	mov	r11, QWORD PTR [rsp]
	mov	rdi, QWORD PTR 48[r11]
	test	rdi, rdi
	je	.L7101
	call	EVALUATE
	movsd	xmm0, QWORD PTR 24[rax]
	call	floor@PLT
	cvttsd2si	rdx, xmm0
	test	rdx, rdx
	jle	.L6920
	mov	rcx, QWORD PTR 8[rsp]
	mov	rsi, rbx
	mov	rdi, r13
	call	fb_StrAssignMid@PLT
.L6440:
.L6920:
	mov	rdi, QWORD PTR G_VARS$[rip]
	mov	rdx, r13
	mov	rsi, rbp
	call	MAPPUT_
	jmp	.L6445
.L7101:
	mov	rcx, QWORD PTR 8[rsp]
	or	rdx, -1
	mov	rsi, rbx
	mov	rdi, r13
	call	fb_StrAssignMid@PLT
	jmp	.L6920
.L6431:
	test	rbx, rbx
	jle	.L6445
	or	rsi, -1
	mov	rdi, r13
	call	fb_StrLen@PLT
	test	rax, rax
	jle	.L6445
	or	rsi, -1
	mov	rdi, r13
	call	fb_StrLen@PLT
	cmp	rbx, rax
	jle	.L6437
	or	rsi, -1
	mov	rdi, r13
	call	fb_StrLen@PLT
	mov	rbx, rax
.L6437:
	mov	r15, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	rdi, r15
	call	fb_StrLen@PLT
	cmp	rbx, rax
	jle	.L6438
	or	rsi, -1
	mov	rdi, r15
	call	fb_StrLen@PLT
	mov	rbx, rax
.L6438:
	mov	rdi, QWORD PTR 8[rsp]
	mov	rsi, rbx
	call	fb_LEFT@PLT
	mov	rdx, rbx
	mov	esi, 1
	mov	rcx, rax
.L6919:
	mov	rdi, r13
	call	fb_StrAssignMid@PLT
	jmp	.L6920
.L6454:
	mov	ecx, 5
	lea	rdx, .LC211[rip]
	or	rsi, -1
	mov	rdi, r13
	call	fb_StrInit@PLT
	jmp	.L6456
.L7100:
	or	rsi, -1
	mov	rdi, r13
	call	fb_StrLen@PLT
	test	rax, rax
	jle	.L6445
	or	rsi, -1
	mov	rdi, r13
	call	fb_StrLen@PLT
	cmp	rbx, rax
	jle	.L6441
	or	rsi, -1
	mov	rdi, r13
	call	fb_StrLen@PLT
	mov	rbx, rax
.L6441:
	mov	r15, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	rdi, r15
	call	fb_StrLen@PLT
	cmp	rbx, rax
	jle	.L6442
	or	rsi, -1
	mov	rdi, r15
	call	fb_StrLen@PLT
	mov	rbx, rax
.L6442:
	mov	rdi, QWORD PTR 8[rsp]
	mov	rsi, rbx
	call	fb_LEFT@PLT
	or	rsi, -1
	mov	rdi, r13
	mov	r12, rax
	call	fb_StrLen@PLT
	mov	rcx, r12
	mov	rdx, rbx
	lea	rsi, 1[rax]
	sub	rsi, rbx
	jmp	.L6919
.L7068:
.L6381:
	mov	rdi, QWORD PTR 64[r13]
	mov	QWORD PTR [rsp], r13
	call	EVALUATE
	lea	rdi, 32[rax]
	call	fb_TRIM@PLT
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdx, rax
	lea	rax, 224[rsp]
	mov	rdi, rax
	mov	QWORD PTR 32[rsp], rax
	call	fb_StrInit@PLT
	mov	r11, QWORD PTR [rsp]
	mov	rdi, QWORD PTR 72[r11]
	test	rdi, rdi
	je	.L7102
	call	EVALUATE
	lea	rbp, 192[rsp]
	lea	rdi, 32[rax]
	call	fb_TRIM@PLT
	xor	esi, esi
	mov	rdi, rax
	call	fb_StrLcase2@PLT
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdx, rax
	mov	rdi, rbp
	call	fb_StrInit@PLT
.L6385:
	xor	r8d, r8d
	or	rcx, -1
	mov	rdx, rbp
	or	rsi, -1
	lea	r15, 256[rsp]
	lea	r12, 288[rsp]
	mov	rdi, r15
	call	fb_StrInit@PLT
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	mov	rbx, QWORD PTR 32[rsp]
	mov	esi, 4
	mov	rdi, rbx
	call	fb_RIGHT@PLT
	xor	esi, esi
	mov	rdi, rax
	call	fb_StrLcase2@PLT
	or	rsi, -1
	xor	r8d, r8d
	or	rcx, -1
	mov	rdi, r12
	mov	rdx, rax
	call	fb_StrInit@PLT
	or	rsi, -1
	mov	rdi, rbx
	call	fb_StrLen@PLT
	test	rax, rax
	je	.L6386
	xor	ebp, ebp
	mov	ecx, 6
	or	r8, -1
	mov	edx, 2
	lea	r9, 320[rsp]
	mov	eax, ebp
	lea	r14, .LC29[rip]
	mov	rdi, r9
	mov	rsi, r14
	rep stosd
	mov	rcx, rbx
	mov	rdi, r9
	lea	rbx, 384[rsp]
	call	fb_StrConcat@PLT
	mov	ecx, 6
	or	rdx, -1
	lea	r9, 352[rsp]
	mov	rsi, rax
	mov	rdi, r9
	mov	eax, ebp
	mov	r8d, 2
	rep stosd
	mov	rdi, r9
	mov	rcx, r14
	call	fb_StrConcat@PLT
	or	rcx, -1
	or	rsi, -1
	xor	r8d, r8d
	mov	rdx, rax
	mov	rdi, rbx
	call	fb_StrInit@PLT
	mov	ecx, 6
	mov	eax, ebp
	or	rsi, -1
	lea	rdi, 416[rsp]
	lea	rdx, .LC452[rip]
	mov	QWORD PTR [rsp], rdi
	rep stosd
	mov	ecx, 5
	mov	rdi, r12
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L7103
	mov	r14, QWORD PTR [rsp]
	xor	r8d, r8d
	mov	ecx, 42
	or	rsi, -1
	lea	rdx, .LC454[rip]
	mov	rdi, r14
	call	fb_StrAssign@PLT
	xor	r8d, r8d
	or	rcx, -1
	mov	rdx, rbx
	or	rsi, -1
	mov	rdi, r14
	call	fb_StrConcatAssign@PLT
	xor	r8d, r8d
	mov	ecx, 45
	mov	rdi, r14
	lea	rdx, .LC455[rip]
	or	rsi, -1
	call	fb_StrConcatAssign@PLT
	xor	r8d, r8d
	or	rcx, -1
	mov	rdx, rbx
	or	rsi, -1
	mov	rdi, r14
	call	fb_StrConcatAssign@PLT
	xor	r8d, r8d
	mov	ecx, 44
	mov	rdi, r14
	lea	rdx, .LC456[rip]
	or	rsi, -1
	call	fb_StrConcatAssign@PLT
	xor	r8d, r8d
	or	rcx, -1
	mov	rdx, rbx
	or	rsi, -1
	mov	rdi, r14
	call	fb_StrConcatAssign@PLT
	xor	r8d, r8d
	mov	ecx, 46
	lea	rdx, .LC457[rip]
.L6917:
.L6390:
	or	rsi, -1
	mov	rdi, r14
	call	fb_StrConcatAssign@PLT
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdx, rbx
	mov	rdi, r14
	call	fb_StrConcatAssign@PLT
	or	rsi, -1
	xor	r8d, r8d
	mov	rdi, r14
	mov	ecx, 2
	lea	rdx, .LC49[rip]
	call	fb_StrConcatAssign@PLT
	or	rsi, -1
	mov	ecx, 6
	mov	rdi, r15
	lea	rdx, .LC461[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L6391
	mov	ecx, 5
	lea	rdx, .LC232[rip]
	or	rsi, -1
	mov	rdi, r15
	call	fb_StrCompare@PLT
	mov	ebp, eax
	test	eax, eax
	je	.L7104
	lea	r9, 528[rsp]
	mov	ecx, 6
	xor	eax, eax
	mov	r8d, 17
	mov	rdi, r9
	rep stosd
	lea	rcx, .LC463[rip]
.L6918:
	mov	rsi, QWORD PTR [rsp]
	mov	rdi, r9
	or	rdx, -1
	call	fb_StrConcat@PLT
	mov	rdi, rax
	call	fb_Shell@PLT
.L6394:
	mov	rdi, QWORD PTR [rsp]
	call	fb_StrDelete@PLT
	mov	rdi, rbx
	call	fb_StrDelete@PLT
.L6389:
	mov	rdi, r12
	call	fb_StrDelete@PLT
	mov	rdi, r15
	call	fb_StrDelete@PLT
	mov	rdi, QWORD PTR 32[rsp]
	call	fb_StrDelete@PLT
	jmp	.L5878
.L7067:
.L6332:
	mov	rax, QWORD PTR SELEXECTOP$[rip]
	test	rax, rax
	js	.L5878
	sub	rax, 1
	mov	QWORD PTR SELEXECTOP$[rip], rax
	jmp	.L5878
.L7104:
	mov	ecx, 6
	or	r8, -1
	lea	r9, 448[rsp]
	mov	edx, 16
	mov	rdi, r9
	lea	rsi, .LC464[rip]
	rep stosd
	mov	rcx, QWORD PTR [rsp]
	mov	rdi, r9
	call	fb_StrConcat@PLT
	mov	ecx, 6
	mov	r8d, 25
	lea	r9, 528[rsp]
	mov	rsi, rax
	mov	rdi, r9
	mov	eax, ebp
	or	rdx, -1
	rep stosd
	mov	rdi, r9
	lea	rcx, .LC465[rip]
	call	fb_StrConcat@PLT
	mov	rdi, rax
	call	fb_Shell@PLT
	jmp	.L6394
.L6391:
	lea	r9, 528[rsp]
	mov	ecx, 6
	mov	r8d, 19
	mov	rdi, r9
	rep stosd
	lea	rcx, .LC462[rip]
	jmp	.L6918
.L7103:
	mov	r14, QWORD PTR [rsp]
	xor	r8d, r8d
	mov	ecx, 44
	or	rsi, -1
	lea	rdx, .LC458[rip]
	mov	rdi, r14
	call	fb_StrAssign@PLT
	xor	r8d, r8d
	or	rcx, -1
	mov	rdx, rbx
	or	rsi, -1
	mov	rdi, r14
	call	fb_StrConcatAssign@PLT
	xor	r8d, r8d
	mov	ecx, 78
	mov	rdi, r14
	lea	rdx, .LC459[rip]
	or	rsi, -1
	call	fb_StrConcatAssign@PLT
	xor	r8d, r8d
	or	rcx, -1
	mov	rdx, rbx
	or	rsi, -1
	mov	rdi, r14
	call	fb_StrConcatAssign@PLT
	xor	r8d, r8d
	mov	ecx, 35
	lea	rdx, .LC460[rip]
	jmp	.L6917
.L6386:
	mov	esi, 63
	lea	rdi, .LC453[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	rdi, rax
	call	fb_Shell@PLT
	jmp	.L6389
.L7102:
	lea	rbp, 192[rsp]
	xor	r8d, r8d
	mov	ecx, 5
	or	rsi, -1
	lea	rdx, .LC451[rip]
	mov	rdi, rbp
	call	fb_StrInit@PLT
	jmp	.L6385
.L7066:
.L6330:
	mov	rax, QWORD PTR SELEXECTOP$[rip]
	test	rax, rax
	js	.L6333
	lea	r15, SELMATCHED$[rip]
	cmp	BYTE PTR [r15+rax], 0
	jne	.L7105
	cmp	BYTE PTR 784[r13], 0
	je	.L7106
.L6337:
	mov	BYTE PTR [r15+rax], 1
	jmp	.L5878
.L7065:
.L6328:
	mov	rdi, QWORD PTR 8[r13]
	mov	QWORD PTR [rsp], r13
	call	EVALUATE
	lea	rdx, SELACTIVEVAL$[rip]
	mov	rsi, rax
	mov	rax, QWORD PTR SELEXECTOP$[rip]
	add	rax, 1
	mov	QWORD PTR SELEXECTOP$[rip], rax
	sal	rax, 6
	lea	rdi, [rax+rdx]
	call	_ZN6VALUETaSERKS_
	mov	rax, QWORD PTR SELEXECTOP$[rip]
	mov	r11, QWORD PTR [rsp]
	lea	rdx, SELMATCHED$[rip]
	mov	BYTE PTR [rdx+rax], 0
	mov	rax, QWORD PTR 16[r11]
	mov	QWORD PTR G_CURRSTMT$[rip], rax
	jmp	.L6935
.L7106:
	sal	rax, 6
	mov	ecx, 6
	xor	r8d, r8d
	or	rsi, -1
	lea	rdx, SELACTIVEVAL$[rip]
	lea	r12, 560[rsp]
	mov	QWORD PTR [rsp], r13
	xor	r14d, r14d
	lea	rbx, [rax+rdx]
	mov	rdi, r12
	xor	eax, eax
	rep stosd
	lea	rdx, 32[rbx]
	or	rcx, -1
	mov	rdi, r12
	mov	QWORD PTR 584[rsp], r8
	xor	r8d, r8d
	lea	rbp, 448[rsp]
	movzx	eax, BYTE PTR [rbx]
	mov	BYTE PTR 528[rsp], al
	movzx	eax, BYTE PTR 1[rbx]
	mov	BYTE PTR 529[rsp], al
	movzx	eax, BYTE PTR 2[rbx]
	mov	BYTE PTR 530[rsp], al
	movzx	eax, BYTE PTR 3[rbx]
	mov	BYTE PTR 531[rsp], al
	mov	rax, QWORD PTR 8[rbx]
	mov	QWORD PTR 536[rsp], rax
	mov	rax, QWORD PTR 16[rbx]
	mov	QWORD PTR 544[rsp], rax
	movsd	xmm0, QWORD PTR 24[rbx]
	movsd	QWORD PTR 552[rsp], xmm0
	call	fb_StrAssign@PLT
	mov	r11, QWORD PTR [rsp]
	movsd	xmm0, QWORD PTR 56[rbx]
	movsd	QWORD PTR 584[rsp], xmm0
	mov	rax, QWORD PTR 776[r11]
	lea	r13, 16[r11]
	mov	QWORD PTR 8[rsp], r11
	sub	rax, 1
	mov	QWORD PTR [rsp], rax
	jmp	.L6338
.L6853:
	movzx	eax, BYTE PTR 528[rsp]
	movzx	edx, BYTE PTR [rbx]
	test	al, dl
	je	.L7107
	movsd	xmm0, QWORD PTR 552[rsp]
	ucomisd	xmm0, QWORD PTR 24[rbx]
	jp	.L6343
	je	.L6346
.L6343:
	add	r14, 1
	add	r13, 48
.L6338:
	mov	rax, QWORD PTR [rsp]
	cmp	r14, rax
	jg	.L6377
	mov	rdx, QWORD PTR -8[r13]
	mov	rdi, QWORD PTR 24[r13]
	mov	QWORD PTR 16[rsp], rdx
	call	EVALUATE
	mov	rdx, QWORD PTR 16[rsp]
	mov	rbx, rax
	test	rdx, rdx
	je	.L6853
	cmp	rdx, 1
	je	.L7108
	cmp	rdx, 2
	jne	.L6343
	mov	rdx, r13
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdi, rbp
	call	fb_StrInit@PLT
	movzx	eax, BYTE PTR 528[rsp]
	movzx	edx, BYTE PTR [rbx]
	test	al, dl
	jne	.L6350
	or	al, dl
	jne	.L6351
	or	rsi, -1
	mov	ecx, 2
	lea	rdx, .LC55[rip]
	mov	rdi, rbp
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L6364
	or	rsi, -1
	mov	ecx, 3
	lea	rdx, .LC72[rip]
	mov	rdi, rbp
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L7109
	or	rsi, -1
	mov	ecx, 2
	lea	rdx, .LC70[rip]
	mov	rdi, rbp
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L7110
	or	rsi, -1
	mov	ecx, 3
	lea	rdx, .LC73[rip]
	mov	rdi, rbp
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L7111
	or	rsi, -1
	mov	ecx, 2
	lea	rdx, .LC71[rip]
	mov	rdi, rbp
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L7112
	or	rsi, -1
	mov	ecx, 3
	lea	rdx, .LC75[rip]
	mov	rdi, rbp
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L6351
.L6373:
	lea	rdx, 32[rbx]
	or	rcx, -1
	or	rsi, -1
	mov	rdi, r12
	call	fb_StrCompare@PLT
	not	eax
	mov	ebx, eax
	shr	ebx, 31
.L6356:
.L6374:
.L6375:
.L6376:
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	test	bl, bl
	jne	.L6346
	jmp	.L6343
.L7107:
	or	al, dl
	jne	.L6343
	or	rcx, -1
	or	rsi, -1
	lea	rdx, 32[rbx]
	mov	rdi, r12
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L6343
.L6346:
	mov	rdi, r12
	call	fb_StrDelete@PLT
	mov	rax, QWORD PTR SELEXECTOP$[rip]
	jmp	.L6337
.L6377:
	mov	r11, QWORD PTR 8[rsp]
	mov	rdi, r12
	mov	QWORD PTR [rsp], r11
	call	fb_StrDelete@PLT
	mov	r11, QWORD PTR [rsp]
	mov	rax, QWORD PTR 792[r11]
	jmp	.L6926
.L7105:
	mov	rax, QWORD PTR 800[r13]
	mov	QWORD PTR G_CURRSTMT$[rip], rax
	jmp	.L6935
.L6333:
	mov	esi, 24
	lea	rdi, .LC326[rip]
	jmp	.L6925
.L7064:
.L6326:
	mov	rdi, QWORD PTR 64[r13]
	mov	QWORD PTR [rsp], r13
	call	EVALUATE
	mov	r11, QWORD PTR [rsp]
	mov	rdi, QWORD PTR 72[r11]
	call	EVALUATE
	movsd	xmm0, QWORD PTR 24[rax]
	call	floor@PLT
	cvttsd2si	rbx, xmm0
	test	rbx, rbx
	jle	.L5878
	call	fb_Beep@PLT
	mov	esi, 1
	mov	edi, ebx
	call	fb_SleepEx@PLT
	jmp	.L5878
.L7063:
.L6323:
	call	fb_Beep@PLT
	jmp	.L5878
.L7062:
.L6321:
	mov	rdi, QWORD PTR 64[r13]
	mov	QWORD PTR [rsp], r13
	call	EVALUATE
	mov	rdi, rax
	call	PARSECOLORVAL_
	mov	r11, QWORD PTR [rsp]
	mov	QWORD PTR G_FGCOLOR$[rip], rax
	mov	rdi, QWORD PTR 72[r11]
	test	rdi, rdi
	je	.L7113
	call	EVALUATE
	mov	rdi, rax
	call	PARSECOLORVAL_
	mov	edi, DWORD PTR G_FGCOLOR$[rip]
	xor	edx, edx
	mov	esi, eax
	mov	QWORD PTR G_BGCOLOR$[rip], rax
	call	fb_Color@PLT
	jmp	.L5878
.L7061:
.L6318:
	mov	rdi, QWORD PTR 64[r13]
	mov	QWORD PTR [rsp], r13
	call	EVALUATE
	movsd	xmm0, QWORD PTR 24[rax]
	call	floor@PLT
	mov	r11, QWORD PTR [rsp]
	movq	rbx, xmm0
	mov	rdi, QWORD PTR 72[r11]
	call	EVALUATE
	movsd	xmm0, QWORD PTR 24[rax]
	call	floor@PLT
	movq	xmm4, rbx
	xor	r8d, r8d
	xor	ecx, ecx
	cvttsd2si	rsi, xmm0
	or	edx, -1
	mov	edi, 1
	cvttsd2si	rax, xmm4
	test	rsi, rsi
	cmovle	rsi, rdi
	test	rax, rax
	cmovg	rdi, rax
	call	fb_Locate@PLT
	jmp	.L5878
.L7113:
	mov	edx, 2
	xor	esi, esi
	mov	edi, eax
	call	fb_Color@PLT
	jmp	.L5878
.L7060:
.L6316:
	mov	rdi, QWORD PTR 8[r13]
	test	rdi, rdi
	je	.L6544
	call	EVALUATE
	movsd	xmm0, QWORD PTR 24[rax]
	call	floor@PLT
	cvttsd2si	rbx, xmm0
.L6319:
	mov	rdi, QWORD PTR G_STMTS$[rip]
	call	FREESTMTLIST_
	call	FILECLOSEALL_
	mov	edi, ebx
	call	fb_End@PLT
	jmp	.L5878
.L7059:
.L6313:
	mov	edx, 2
	xor	esi, esi
	mov	edi, 12
	call	fb_Color@PLT
	mov	esi, 26
	lea	rdi, .LC450[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	rsi, QWORD PTR G_CURRSTMT$[rip]
	mov	edx, 1
	xor	edi, edi
	call	fb_PrintLongint@PLT
	mov	edx, 2
	xor	esi, esi
	mov	edi, 7
	call	fb_Color@PLT
	mov	QWORD PTR G_CURRSTMT$[rip], 99999999
	jmp	.L6935
.L6544:
	xor	ebx, ebx
	jmp	.L6319
.L6239:
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	lea	rbx, 16[r13]
	mov	QWORD PTR [rsp], r13
	mov	rsi, rbx
	call	ARRAYFIND_
	mov	rbp, rax
	test	rax, rax
	je	.L6242
	mov	r11, QWORD PTR [rsp]
	cmp	QWORD PTR 32[rax], 1
	setne	cl
	xor	eax, eax
	mov	rdx, QWORD PTR 8[r11]
	cmp	rdx, 4
	setne	al
	and	eax, ecx
	neg	eax
	mov	r13d, eax
	jne	.L7114
	test	rdx, rdx
	je	.L7115
	cmp	rdx, 1
	je	.L7116
	cmp	rdx, 2
	je	.L7117
	cmp	rdx, 3
	je	.L7118
	cmp	rdx, 4
	je	.L7119
	cmp	rdx, 5
	jne	.L5878
.L6266:
	mov	rbx, QWORD PTR 48[rbp]
	xor	r12d, r12d
.L6295:
	cmp	r12, rbx
	jge	.L5878
	cmp	BYTE PTR 24[rbp], 0
	jne	.L6296
	mov	rdx, QWORD PTR 72[rbp]
	movsd	xmm1, QWORD PTR [rdx+rbx*8]
	lea	rax, [rdx+r12*8]
	movsd	xmm0, QWORD PTR [rax]
	movsd	QWORD PTR [rax], xmm1
	mov	rax, QWORD PTR 72[rbp]
	movsd	QWORD PTR [rax+rbx*8], xmm0
.L6297:
	add	r12, 1
	sub	rbx, 1
	jmp	.L6295
.L6984:
.L6231:
	mov	rdi, QWORD PTR 40[r13]
	mov	QWORD PTR [rsp], r13
	call	EVALUATE
	movsd	xmm0, QWORD PTR 24[rax]
	call	floor@PLT
	mov	r11, QWORD PTR [rsp]
	cvttsd2si	rbp, xmm0
	mov	rdi, QWORD PTR 48[r11]
	test	rdi, rdi
	je	.L6539
	call	EVALUATE
	movsd	xmm0, QWORD PTR 24[rax]
	call	floor@PLT
	mov	r11, QWORD PTR [rsp]
	mov	ecx, 2
.L6238:
	cvttsd2si	r9, xmm0
	movsx	edx, BYTE PTR 8[r11]
	lea	rsi, 16[r11]
	mov	r8, rbp
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	call	ARRAYREDIM_
	test	al, al
	jne	.L5878
	jmp	.L6938
.L6296:
	imul	rdx, r12, 24
	mov	rax, QWORD PTR 80[rbp]
	xor	r9d, r9d
	or	r8, -1
	imul	rcx, rbx, 24
	or	rsi, -1
	lea	rdi, [rax+rdx]
	xor	edx, edx
	add	rcx, rax
	call	fb_StrSwap@PLT
	jmp	.L6297
.L7118:
.L6259:
	mov	rdi, QWORD PTR 64[r11]
	call	EVALUATE
	movsd	xmm0, QWORD PTR 24[rax]
	call	floor@PLT
	xor	eax, eax
	cvttsd2si	rsi, xmm0
	cmp	QWORD PTR 48[rbp], rsi
	setl	al
	neg	eax
	mov	rcx, rsi
	sar	rcx, 63
	or	eax, ecx
	jne	.L6265
	mov	rdi, rbp
	call	ARRAYDELETEAT_
	jmp	.L5878
.L7117:
.L6251:
	mov	rdi, QWORD PTR 64[r11]
	mov	QWORD PTR [rsp], r11
	call	EVALUATE
	movsd	xmm0, QWORD PTR 24[rax]
	call	floor@PLT
	mov	r11, QWORD PTR [rsp]
	cvttsd2si	rbx, xmm0
	mov	rdi, QWORD PTR 72[r11]
	call	EVALUATE
	mov	rcx, QWORD PTR 48[rbp]
	lea	rdx, 1[rcx]
	mov	rcx, rbx
	cmp	rdx, rbx
	setl	dl
	sar	rcx, 63
	movzx	edx, dl
	neg	edx
	or	edx, ecx
	jne	.L6260
	movzx	ecx, BYTE PTR [rax]
	cmp	BYTE PTR 24[rbp], cl
	je	.L7120
	movsd	xmm0, QWORD PTR 24[rax]
	lea	rdx, 32[rax]
	mov	rsi, rbx
	mov	rdi, rbp
	call	ARRAYINSERTAT_
	jmp	.L5878
.L6265:
	mov	esi, 32
	lea	rdi, .LC84[rip]
	jmp	.L6925
.L7120:
	mov	esi, 23
	lea	rdi, .LC443[rip]
	jmp	.L6925
.L6260:
	mov	esi, 32
	lea	rdi, .LC442[rip]
	jmp	.L6925
.L7119:
.L6264:
	mov	r12, QWORD PTR 48[rbp]
	mov	r13, QWORD PTR 40[rbp]
	cmp	r12, r13
	jl	.L5878
	mov	rcx, QWORD PTR 56[rbp]
	movzx	eax, BYTE PTR 88[r11]
	mov	r14, rcx
	test	al, al
	je	.L6267
	mov	rdi, QWORD PTR 64[r11]
	mov	QWORD PTR [rsp], r11
	call	EVALUATE
	movsd	xmm0, QWORD PTR 24[rax]
	call	floor@PLT
	mov	r11, QWORD PTR [rsp]
	cvttsd2si	r13, xmm0
	mov	rdi, QWORD PTR 72[r11]
	call	EVALUATE
	movsd	xmm0, QWORD PTR 24[rax]
	call	floor@PLT
	mov	r11, QWORD PTR [rsp]
	cvttsd2si	r12, xmm0
	mov	rdi, QWORD PTR 80[r11]
	test	rdi, rdi
	je	.L6268
	call	EVALUATE
	movsd	xmm0, QWORD PTR 24[rax]
	call	floor@PLT
	cvttsd2si	r14, xmm0
.L6268:
	cmp	r13, r12
	jle	.L6540
	xchg	r12, r13
	mov	eax, 1
.L6269:
.L6270:
.L6271:
	xor	edx, edx
	cmp	QWORD PTR 40[rbp], r13
	setg	dl
	xor	ecx, ecx
	neg	edx
	cmp	QWORD PTR 48[rbp], r12
	setl	cl
	neg	ecx
	or	edx, ecx
	jne	.L6272
	mov	rcx, QWORD PTR 56[rbp]
.L6267:
	xor	edx, edx
	mov	rdi, QWORD PTR 64[rbp]
	cmp	rcx, r14
	mov	r8, QWORD PTR 32[rbp]
	setg	dl
	xor	esi, esi
	neg	edx
	cmp	rdi, r14
	setl	sil
	neg	esi
	or	edx, esi
	xor	esi, esi
	cmp	r8, 2
	cmovne	edx, esi
	test	edx, edx
	jne	.L7121
	mov	r15d, 1
	cmp	r8, 2
	jne	.L6275
	lea	rdx, 1[rdi]
	sub	rdx, rcx
	mov	r15, rdx
.L6275:
	lea	rbx, -1[r15]
	sub	r12, 1
	sub	r14, rcx
	mov	QWORD PTR 16[rsp], rbx
	mov	rcx, r12
	mov	rsi, r12
	mov	r12, rbp
	mov	QWORD PTR 8[rsp], r14
	mov	rbp, r13
	mov	r14, r15
	mov	r15, rcx
	mov	ecx, eax
.L6277:
	cmp	rbp, rsi
	jg	.L5878
	mov	QWORD PTR 32[rsp], r13
	mov	ebx, ecx
	mov	QWORD PTR 40[rsp], rbp
	mov	QWORD PTR 64[rsp], rsi
	mov	QWORD PTR [rsp], r15
	mov	r15, r12
	mov	r12, r13
.L6290:
	mov	rax, QWORD PTR [rsp]
	cmp	r12, rax
	jg	.L6294
	mov	rbp, r12
	sub	rbp, QWORD PTR 40[r15]
	mov	rax, QWORD PTR 8[rsp]
	imul	rbp, r14
	lea	r13, 0[rbp+r14]
	lea	rcx, 0[rbp+rax]
	add	rax, r13
	cmp	BYTE PTR 24[r15], 0
	jne	.L7122
	mov	rdx, QWORD PTR 72[r15]
	movsd	xmm0, QWORD PTR [rdx+rcx*8]
	movsd	xmm1, QWORD PTR [rdx+rax*8]
	test	bl, bl
	jne	.L7123
	xor	eax, eax
	comisd	xmm0, xmm1
	seta	al
	neg	eax
	cdqe
.L6283:
	test	rax, rax
	setne	al
	test	al, al
	jne	.L7124
.L6287:
	add	r12, 1
	jmp	.L6290
.L7121:
	mov	esi, 29
	lea	rdi, .LC445[rip]
	jmp	.L6939
.L6539:
	mov	ecx, 1
	pxor	xmm0, xmm0
	jmp	.L6238
.L6272:
	mov	esi, 32
	lea	rdi, .LC444[rip]
	jmp	.L6939
.L6540:
	xor	eax, eax
	jmp	.L6271
.L7124:
	mov	QWORD PTR 48[rsp], r12
	xor	eax, eax
	mov	r12d, ebx
	sal	rbp, 3
	sal	r13, 3
	mov	rbx, rax
	jmp	.L6284
.L6288:
	mov	rcx, QWORD PTR 72[r15]
	movsd	xmm1, QWORD PTR [rcx+r13]
	lea	rdx, [rcx+rbp]
	movsd	xmm0, QWORD PTR [rdx]
	movsd	QWORD PTR [rdx], xmm1
	mov	rdx, QWORD PTR 72[r15]
	movsd	QWORD PTR [rdx+r13], xmm0
.L6285:
.L6286:
	add	rbx, 1
	add	rbp, 8
	add	r13, 8
.L6284:
	mov	rax, QWORD PTR 16[rsp]
	cmp	rbx, rax
	jg	.L6899
	cmp	BYTE PTR 24[r15], 0
	je	.L6288
	mov	rdx, QWORD PTR 80[r15]
	lea	rsi, 0[rbp+rbp*2]
	xor	r9d, r9d
	or	r8, -1
	lea	rcx, 0[r13+r13*2]
	lea	rdi, [rdx+rsi]
	add	rcx, rdx
	or	rsi, -1
	xor	edx, edx
	call	fb_StrSwap@PLT
	jmp	.L6286
.L7123:
	xor	eax, eax
	comisd	xmm1, xmm0
	seta	al
	neg	eax
	cdqe
	jmp	.L6283
.L6899:
	mov	ebx, r12d
	mov	r12, QWORD PTR 48[rsp]
	jmp	.L6287
.L7122:
	imul	rcx, rcx, 24
	mov	rdi, QWORD PTR 80[r15]
	or	rsi, -1
	imul	rax, rax, 24
	lea	rdx, [rdi+rax]
	add	rdi, rcx
	or	rcx, -1
	test	bl, bl
	jne	.L6280
	call	fb_StrCompare@PLT
	test	eax, eax
	setg	al
	movzx	eax, al
	neg	eax
	cdqe
	jmp	.L6283
.L6291:
.L6294:
	mov	rbp, QWORD PTR 40[rsp]
	mov	r12, r15
	mov	r15, QWORD PTR [rsp]
	mov	ecx, ebx
	mov	r13, QWORD PTR 32[rsp]
	mov	rsi, QWORD PTR 64[rsp]
	add	rbp, 1
	sub	r15, 1
	jmp	.L6277
.L6280:
.L6281:
	call	fb_StrCompare@PLT
	sar	eax, 31
	cdqe
	jmp	.L6283
.L7116:
.L6248:
	mov	r14, QWORD PTR 48[rbp]
	test	r14, r14
	js	.L6252
	lea	r15, 40[r11]
	or	rsi, -1
	mov	rdi, r15
	call	fb_StrLen@PLT
	test	rax, rax
	jle	.L6257
	cmp	BYTE PTR 24[rbp], 0
	jne	.L6255
	lea	r12, 528[rsp]
	mov	eax, r13d
	mov	ecx, 6
	mov	rdi, r12
	rep stosd
	mov	rax, QWORD PTR 72[rbp]
	movsd	xmm0, QWORD PTR [rax+r14*8]
	call	fb_DoubleToStr@PLT
	mov	rdi, rax
	call	fb_TRIM@PLT
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdx, rax
	mov	rdi, r12
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR G_VARS$[rip]
	mov	rdx, r12
	mov	rsi, r15
	call	MAPPUT_
	mov	rdi, r12
	call	fb_StrDelete@PLT
.L6253:
.L6256:
.L6257:
	mov	rsi, r14
	mov	rdi, rbp
	call	ARRAYDELETEAT_
	jmp	.L5878
.L6252:
	mov	esi, 29
	lea	rdi, .LC441[rip]
	jmp	.L6939
.L7112:
.L6372:
	lea	rdx, 32[rbx]
	or	rcx, -1
	or	rsi, -1
	mov	rdi, r12
	call	fb_StrCompare@PLT
	test	eax, eax
	setg	bl
	jmp	.L6376
.L7111:
.L6370:
	lea	rdx, 32[rbx]
	or	rcx, -1
	or	rsi, -1
	mov	rdi, r12
	call	fb_StrCompare@PLT
	test	eax, eax
	setle	bl
	jmp	.L6376
.L7110:
.L6368:
	lea	rdx, 32[rbx]
	or	rcx, -1
	or	rsi, -1
	mov	rdi, r12
	call	fb_StrCompare@PLT
	shr	eax, 31
	mov	ebx, eax
	jmp	.L6376
.L7109:
.L6366:
	lea	rdx, 32[rbx]
	or	rcx, -1
	or	rsi, -1
	mov	rdi, r12
	call	fb_StrCompare@PLT
	test	eax, eax
	setne	bl
	jmp	.L6376
.L6364:
	lea	rdx, 32[rbx]
	or	rcx, -1
	or	rsi, -1
	mov	rdi, r12
	call	fb_StrCompare@PLT
	test	eax, eax
	sete	bl
	jmp	.L6376
.L5879:
.L6351:
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	jmp	.L6343
.L6350:
	or	rsi, -1
	mov	ecx, 2
	lea	rdx, .LC55[rip]
	mov	rdi, rbp
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L7125
.L6353:
	movsd	xmm0, QWORD PTR 552[rsp]
	xor	edx, edx
	ucomisd	xmm0, QWORD PTR 24[rbx]
	setnp	dl
	cmove	eax, edx
	test	eax, eax
	setne	bl
	jmp	.L6376
.L7108:
	mov	rdi, QWORD PTR 32[r13]
	call	EVALUATE
	movzx	ecx, BYTE PTR [rbx]
	mov	r8, rax
	movzx	eax, BYTE PTR 528[rsp]
	movzx	edx, BYTE PTR [r8]
	mov	esi, eax
	and	esi, ecx
	test	sil, dl
	je	.L7126
	movsd	xmm0, QWORD PTR 552[rsp]
	comisd	xmm0, QWORD PTR 24[rbx]
	movsd	xmm1, QWORD PTR 24[r8]
	setnb	al
	xor	edx, edx
	comisd	xmm1, xmm0
	setnb	dl
	test	edx, eax
	je	.L6343
	jmp	.L6346
.L7125:
	or	rsi, -1
	mov	ecx, 3
	lea	rdx, .LC72[rip]
	mov	rdi, rbp
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L7127
.L6355:
	movsd	xmm0, QWORD PTR 552[rsp]
	ucomisd	xmm0, QWORD PTR 24[rbx]
	mov	eax, 1
	setp	bl
	movzx	ebx, bl
	cmovne	ebx, eax
	jmp	.L6376
.L7126:
	or	eax, ecx
	or	al, dl
	jne	.L6343
	lea	rdx, 32[rbx]
	or	rcx, -1
	or	rsi, -1
	mov	rdi, r12
	mov	QWORD PTR 16[rsp], r8
	call	fb_StrCompare@PLT
	or	rcx, -1
	or	rsi, -1
	mov	rdi, r12
	mov	r8, QWORD PTR 16[rsp]
	mov	ebx, eax
	lea	rdx, 32[r8]
	call	fb_StrCompare@PLT
	mov	edx, eax
	mov	eax, ebx
	not	eax
	shr	eax, 31
	test	edx, edx
	setle	dl
	test	eax, edx
	je	.L6343
	jmp	.L6346
.L7127:
	or	rsi, -1
	mov	ecx, 2
	lea	rdx, .LC70[rip]
	mov	rdi, rbp
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L7128
.L6358:
	movsd	xmm0, QWORD PTR 24[rbx]
	comisd	xmm0, QWORD PTR 552[rsp]
	seta	bl
	jmp	.L6376
.L6983:
.L6222:
	mov	rax, QWORD PTR 8[r13]
	cmp	rax, 1
	je	.L6232
	cmp	rax, 2
	je	.L7129
.L6233:
	mov	rax, QWORD PTR 24[r11]
	mov	QWORD PTR G_CURRSTMT$[rip], rax
	jmp	.L6935
.L7114:
	mov	esi, 35
	lea	rdi, .LC439[rip]
	jmp	.L6939
.L6242:
	mov	esi, 17
	lea	rdi, .LC438[rip]
	jmp	.L6939
.L6981:
.L6204:
	mov	rdi, QWORD PTR 8[r13]
	call	EVALUATE
	cmp	BYTE PTR [rax], 0
	lea	rdx, 32[rax]
	je	.L6916
	movsd	xmm0, QWORD PTR 24[rax]
	call	fb_DoubleToStr@PLT
	mov	rdi, rax
	call	fb_TRIM@PLT
	mov	rdx, rax
.L6916:
.L6218:
	lea	rbx, 384[rsp]
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdi, rbx
	lea	r15, 416[rsp]
	call	fb_StrInit@PLT
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdx, rbx
	mov	rdi, r15
	mov	QWORD PTR [rsp], r15
	call	fb_StrInit@PLT
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	cmp	BYTE PTR G_BATCHMODE$[rip], 0
	je	.L6219
	xor	eax, eax
	mov	ecx, 6
	mov	edx, 10
	or	r8, -1
	lea	r9, 528[rsp]
	lea	rsi, .LC435[rip]
	mov	rdi, r9
	rep stosd
	mov	rdi, r9
	mov	rcx, r15
	call	fb_StrConcat@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
.L6220:
	mov	rdi, QWORD PTR [rsp]
	call	fb_StrDelete@PLT
	jmp	.L5878
.L6980:
.L6199:
	mov	rdi, QWORD PTR 8[r13]
	test	rdi, rdi
	je	.L6536
	call	EVALUATE
	movsd	xmm0, QWORD PTR 24[rax]
	call	floor@PLT
	cvttsd2si	rbx, xmm0
	test	rbx, rbx
	jg	.L6205
	mov	esi, 24
	lea	rdi, .LC433[rip]
	jmp	.L6934
.L6219:
	call	fb_Beep@PLT
	xor	edi, edi
	mov	esi, 1
	xor	ebx, ebx
	call	fb_PrintVoid@PLT
	xor	edx, edx
	mov	esi, 4
	mov	edi, 7
	call	fb_Color@PLT
	mov	eax, ebx
	mov	ecx, 6
	or	r8, -1
	lea	r9, 448[rsp]
	mov	edx, 14
	lea	rsi, .LC436[rip]
	mov	rdi, r9
	rep stosd
	mov	rcx, QWORD PTR [rsp]
	mov	rdi, r9
	call	fb_StrConcat@PLT
	mov	ecx, 6
	mov	r8d, 2
	lea	r9, 528[rsp]
	mov	rdi, r9
	mov	rsi, rax
	mov	eax, ebx
	or	rdx, -1
	rep stosd
	mov	rdi, r9
	lea	rcx, .LC27[rip]
	call	fb_StrConcat@PLT
	xor	edi, edi
	mov	edx, 1
	mov	rsi, rax
	call	fb_PrintString@PLT
	xor	edx, edx
	xor	esi, esi
	mov	edi, 7
	call	fb_Color@PLT
	mov	esi, 36
	lea	rdi, .LC437[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edi, edi
	mov	edx, 1
	mov	rsi, rax
	call	fb_PrintString@PLT
	or	edi, -1
	call	fb_Sleep@PLT
	jmp	.L6220
.L6536:
	mov	ebx, 1
.L6205:
	mov	rax, QWORD PTR LOOPTOP$[rip]
	lea	r8, 1[rax]
	cmp	r8, rbx
	jl	.L7130
	mov	rcx, QWORD PTR FORTOP$[rip]
	sub	rbx, 1
	mov	rdx, rax
	xor	esi, esi
	xor	edi, edi
	lea	r9, LOOPSTACK$[rip]
	jmp	.L6209
.L7131:
	mov	rsi, rdx
	sal	rsi, 4
	cmp	BYTE PTR [r9+rsi], 0
	je	.L6210
	mov	rsi, rcx
	not	rsi
	sar	rsi, 63
	test	esi, esi
	je	.L6210
	sub	rcx, 1
	mov	edi, 1
.L6210:
	sub	rdx, 1
	mov	esi, 1
.L6209:
	mov	r10, r8
	sub	r10, rdx
	cmp	rbx, r10
	jge	.L7131
.L6211:
	test	sil, sil
	je	.L6213
	mov	QWORD PTR LOOPTOP$[rip], rdx
	mov	rax, rdx
.L6213:
	test	dil, dil
	je	.L6214
	mov	QWORD PTR FORTOP$[rip], rcx
.L6214:
	sal	rax, 4
	lea	rdx, LOOPSTACK$[rip+8]
	mov	rax, QWORD PTR [rdx+rax]
	mov	QWORD PTR G_CURRSTMT$[rip], rax
	jmp	.L6935
.L7130:
	mov	esi, 9
	lea	rdi, .LC434[rip]
	jmp	.L6937
.L6982:
.L6216:
	mov	rax, QWORD PTR LOOPTOP$[rip]
	xor	ebx, ebx
	test	rax, rax
	js	.L6223
	sal	rax, 4
	lea	rdx, LOOPSTACK$[rip]
	cmp	BYTE PTR [rdx+rax], 0
	jne	.L6223
	xor	ebx, ebx
	mov	rcx, QWORD PTR 24[r13]
	cmp	QWORD PTR 8[rdx+rax], rcx
	sete	bl
	neg	rbx
.L6223:
	mov	rax, QWORD PTR 8[r11]
	cmp	rax, 1
	je	.L6224
	cmp	rax, 2
	je	.L6225
.L6227:
	test	rbx, rbx
	jne	.L5878
	mov	rax, QWORD PTR LOOPTOP$[rip]
	lea	rdx, LOOPSTACK$[rip]
	add	rax, 1
	mov	QWORD PTR LOOPTOP$[rip], rax
	sal	rax, 4
	mov	BYTE PTR [rax+rdx], 0
	mov	rcx, QWORD PTR 24[r11]
	mov	QWORD PTR 8[rax+rdx], rcx
	jmp	.L5878
.L7128:
	or	rsi, -1
	mov	ecx, 3
	lea	rdx, .LC73[rip]
	mov	rdi, rbp
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L7132
.L6360:
	movsd	xmm0, QWORD PTR 24[rbx]
	comisd	xmm0, QWORD PTR 552[rsp]
	setnb	bl
	jmp	.L6376
.L6225:
	mov	rdi, QWORD PTR 16[r11]
	mov	QWORD PTR [rsp], r11
	call	EVALCONDITION
	mov	r11, QWORD PTR [rsp]
	test	al, al
	je	.L6227
.L6228:
	test	rbx, rbx
	je	.L6229
	sub	QWORD PTR LOOPTOP$[rip], 1
.L6229:
	mov	rax, QWORD PTR 24[r11]
	add	rax, 1
	mov	QWORD PTR G_CURRSTMT$[rip], rax
	jmp	.L6935
.L6224:
	mov	rdi, QWORD PTR 16[r11]
	mov	QWORD PTR [rsp], r11
	call	EVALCONDITION
	mov	r11, QWORD PTR [rsp]
	test	al, al
	jne	.L6227
	jmp	.L6228
.L7132:
	or	rsi, -1
	mov	ecx, 2
	lea	rdx, .LC71[rip]
	mov	rdi, rbp
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L7133
.L6362:
	movsd	xmm0, QWORD PTR 552[rsp]
	comisd	xmm0, QWORD PTR 24[rbx]
	seta	bl
	jmp	.L6376
.L7115:
.L6246:
	mov	rdi, QWORD PTR 64[r11]
	call	EVALUATE
	movzx	ecx, BYTE PTR [rax]
	cmp	BYTE PTR 24[rbp], cl
	je	.L6249
	movsd	xmm0, QWORD PTR 24[rax]
	lea	rdx, 32[rax]
	mov	rax, QWORD PTR 48[rbp]
	mov	rdi, rbp
	lea	rsi, 1[rax]
	call	ARRAYINSERTAT_
	jmp	.L5878
.L7129:
	mov	rdi, QWORD PTR 16[r13]
	mov	QWORD PTR [rsp], r13
	call	EVALCONDITION
	mov	r11, QWORD PTR [rsp]
	test	al, al
	je	.L6233
.L6236:
	mov	rax, QWORD PTR LOOPTOP$[rip]
	test	rax, rax
	js	.L5878
	sub	rax, 1
	mov	QWORD PTR LOOPTOP$[rip], rax
	jmp	.L5878
.L6255:
	mov	rdi, QWORD PTR G_VARS$[rip]
	imul	rdx, r14, 24
	mov	rsi, r15
	add	rdx, QWORD PTR 80[rbp]
	call	MAPPUT_
	jmp	.L6257
.L7133:
	or	rsi, -1
	mov	ecx, 3
	lea	rdx, .LC75[rip]
	mov	rdi, rbp
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L6351
.L6363:
	movsd	xmm0, QWORD PTR 552[rsp]
	comisd	xmm0, QWORD PTR 24[rbx]
	setnb	bl
	jmp	.L6376
.L6232:
	mov	rdi, QWORD PTR 16[r13]
	mov	QWORD PTR [rsp], r13
	call	EVALCONDITION
	mov	r11, QWORD PTR [rsp]
	test	al, al
	jne	.L6233
	jmp	.L6236
.L6249:
	mov	esi, 21
	lea	rdi, .LC440[rip]
	jmp	.L6925
	.cfi_endproc
.LFE198:
	.size	EXECUTESINGLESTMT, .-EXECUTESINGLESTMT
	.section	.rodata.str1.8
	.align 8
.LC477:
	.string	"Runtime error: Stack overflow (max recursion depth 255)"
	.text
	.p2align 4
	.globl	CALLUSERPROC_
	.type	CALLUSERPROC_, @function
CALLUSERPROC_:
.LFB197:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	mov	rbx, rdi
	mov	edi, 64
	sub	rsp, 632
	.cfi_def_cfa_offset 688
	mov	QWORD PTR 40[rsp], rsi
	mov	esi, 1
	mov	QWORD PTR 24[rsp], rdx
	call	calloc@PLT
	mov	r9, QWORD PTR G_CALLDEPTH$[rip]
	mov	QWORD PTR 56[rsp], rax
	mov	BYTE PTR [rax], 1
	mov	QWORD PTR 24[rax], 0x000000000
	cmp	r9, 254
	jg	.L7135
	lea	rax, 1[r9]
	lea	rdx, G_CALLSTACK$[rip]
	pxor	xmm0, xmm0
	mov	QWORD PTR G_CALLDEPTH$[rip], rax
	lea	rax, [r9+r9*4]
	sal	rax, 3
	mov	QWORD PTR [rax+rdx], rbx
	add	rdx, 16
	lea	rcx, [rdx+rax]
	sub	rdx, 8
	movups	XMMWORD PTR [rcx], xmm0
	mov	QWORD PTR 96[rsp], rcx
	lea	rcx, [rdx+rax]
	add	rdx, 24
	lea	r13, [rdx+rax]
	lea	rax, [rbx+rbx*8]
	mov	QWORD PTR 72[rsp], rcx
	mov	QWORD PTR [rcx], 0
	lea	rax, [rbx+rax*4]
	mov	BYTE PTR 0[r13], 0
	mov	rdi, QWORD PTR G_PROCS$[rip]
	sal	rax, 4
	mov	QWORD PTR 8[rsp], rax
	add	rdi, rax
	cmp	BYTE PTR 48[rdi], 0
	mov	rsi, rdi
	jne	.L7218
.L7136:
.L7141:
	mov	rax, QWORD PTR 568[rdi]
	sub	rax, 1
	mov	QWORD PTR 32[rsp], rax
	js	.L7143
	lea	r15, .LC23[rip]
	lea	rax, 592[rsp]
	mov	QWORD PTR 104[rsp], r13
	xor	r12d, r12d
	mov	r13, r15
	mov	QWORD PTR 16[rsp], r9
	mov	r15, rax
	lea	r14, 176[rsp]
	lea	rbx, 208[rsp]
	jmp	.L7142
	.p2align 4,,10
	.p2align 3
.L7145:
	xor	r8d, r8d
	mov	ecx, 2
	mov	rdi, r15
	mov	rsi, -1
	lea	rdx, .LC37[rip]
	call	fb_StrInit@PLT
.L7152:
	mov	rdi, rbx
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdx, r15
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	rdi, r15
	call	fb_StrDelete@PLT
.L7147:
	mov	rdi, QWORD PTR 16[rsp]
	mov	rdx, rbx
	mov	rsi, r14
	add	r12, 1
	call	FRAMESAVEANDSETVAR_
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	mov	rdi, r14
	call	fb_StrDelete@PLT
	cmp	QWORD PTR 32[rsp], r12
	jl	.L7219
	mov	rdi, QWORD PTR 8[rsp]
	add	rdi, QWORD PTR G_PROCS$[rip]
.L7142:
	mov	rax, r12
	xor	r8d, r8d
	mov	rcx, -1
	mov	rsi, -1
	sal	rax, 5
	lea	rdx, 56[rax+rdi]
	mov	rdi, r14
	call	fb_StrInit@PLT
	xor	r8d, r8d
	mov	ecx, 1
	mov	rdx, r13
	mov	rsi, -1
	mov	rdi, rbx
	call	fb_StrInit@PLT
	cmp	QWORD PTR 24[rsp], r12
	jle	.L7154
	mov	rax, QWORD PTR 40[rsp]
	mov	rdi, QWORD PTR [rax+r12*8]
	mov	rax, rdi
	neg	rax
	sbb	eax, eax
	test	eax, eax
	jne	.L7144
.L7154:
	mov	esi, 1
	mov	rdi, r14
	call	fb_RIGHT@PLT
	mov	ecx, 2
	lea	rdx, .LC47[rip]
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L7145
	xor	r8d, r8d
	mov	ecx, 1
	mov	rdx, r13
	mov	rdi, r15
	mov	rsi, -1
	call	fb_StrInit@PLT
	jmp	.L7152
	.p2align 4,,10
	.p2align 3
.L7144:
	call	ENCODEVALUEFORVARS_
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, rbx
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	rax, QWORD PTR 40[rsp]
	mov	rdx, QWORD PTR [rax+r12*8]
	cmp	BYTE PTR [rdx], 0
	jne	.L7147
	lea	rax, 272[rsp]
	add	rdx, 32
	xor	r8d, r8d
	mov	rcx, -1
	mov	rsi, -1
	mov	rdi, rax
	mov	QWORD PTR 64[rsp], rax
	lea	rbp, 240[rsp]
	call	fb_StrInit@PLT
	mov	rdi, QWORD PTR 64[rsp]
	pxor	xmm4, xmm4
	xor	esi, esi
	movaps	XMMWORD PTR 240[rsp], xmm4
	mov	QWORD PTR 256[rsp], 0
	call	fb_StrLcase2@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, rbp
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR G_VARTYPES$[rip]
	mov	rsi, rbp
	call	MAPGET_
	xor	r8d, r8d
	mov	rsi, -1
	mov	rcx, -1
	mov	rdx, rax
	lea	rax, 304[rsp]
	mov	rdi, rax
	mov	QWORD PTR 80[rsp], rax
	call	fb_StrInit@PLT
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	mov	rdi, QWORD PTR 80[rsp]
	mov	rsi, -1
	call	fb_StrLen@PLT
	test	rax, rax
	jg	.L7220
.L7151:
	mov	rdi, QWORD PTR 80[rsp]
	call	fb_StrDelete@PLT
	mov	rdi, QWORD PTR 64[rsp]
	call	fb_StrDelete@PLT
	jmp	.L7147
	.p2align 4,,10
	.p2align 3
.L7219:
	mov	r13, QWORD PTR 104[rsp]
	mov	rsi, QWORD PTR 8[rsp]
	add	rsi, QWORD PTR G_PROCS$[rip]
.L7143:
	mov	rax, QWORD PTR G_LBLS$[rip]
	mov	r12, QWORD PTR 576[rsi]
	mov	rbx, QWORD PTR G_STMTS$[rip]
	mov	rbp, QWORD PTR G_CURRSTMT$[rip]
	mov	QWORD PTR G_CURRSTMT$[rip], 0
	mov	QWORD PTR 16[rsp], rax
	mov	rdx, QWORD PTR [r12]
	mov	rax, QWORD PTR 584[rsi]
	mov	QWORD PTR G_STMTS$[rip], r12
	mov	QWORD PTR G_LBLS$[rip], rax
	test	rdx, rdx
	jle	.L7156
	xor	eax, eax
	.p2align 4,,10
	.p2align 3
.L7157:
	cmp	BYTE PTR 0[r13], 0
	jne	.L7215
	mov	rcx, QWORD PTR 16[r12]
	mov	rdi, QWORD PTR [rcx+rax*8]
	test	rdi, rdi
	je	.L7160
	call	EXECUTESINGLESTMT
	test	al, al
	jne	.L7221
	mov	rax, QWORD PTR G_CURRSTMT$[rip]
	mov	rdx, QWORD PTR [r12]
	add	rax, 1
	mov	rcx, rax
	mov	QWORD PTR G_CURRSTMT$[rip], rax
	not	rcx
	shr	rcx, 63
	cmp	rax, rdx
	setl	sil
	test	esi, ecx
	je	.L7163
	mov	rcx, QWORD PTR 16[r12]
	mov	rcx, QWORD PTR [rcx+rax*8]
	test	rcx, rcx
	je	.L7157
	mov	rdi, QWORD PTR 24[rcx]
	mov	r8, QWORD PTR [rcx]
	mov	rsi, rdi
	cmp	r8, 12
	not	rsi
	sete	r9b
	shr	rsi, 63
	test	r9d, esi
	jne	.L7165
	mov	rsi, QWORD PTR 8[rcx]
	cmp	r8, 13
	sete	dil
	mov	rcx, rsi
	not	rcx
	shr	rcx, 63
	test	edi, ecx
	je	.L7163
	mov	QWORD PTR G_CURRSTMT$[rip], rsi
	mov	rax, rsi
.L7163:
	cmp	rdx, rax
	jg	.L7157
	.p2align 4,,10
	.p2align 3
.L7215:
	mov	rsi, QWORD PTR 8[rsp]
	add	rsi, QWORD PTR G_PROCS$[rip]
.L7156:
	cmp	BYTE PTR 48[rsi], 0
	mov	QWORD PTR G_STMTS$[rip], rbx
	jne	.L7222
.L7167:
.L7177:
	mov	rax, QWORD PTR 96[rsp]
	mov	rbx, QWORD PTR [rax]
	sub	rbx, 1
	js	.L7178
	lea	r9, 0[0+rbx*8]
	lea	r13, 592[rsp]
	mov	QWORD PTR 24[rsp], rbp
	sub	r9, rbx
	lea	r12, 560[rsp]
	lea	r15, .LC23[rip]
	lea	r14, 0[0+r9*8]
	mov	rbp, r14
	mov	r14, r13
	mov	r13, rbx
	mov	rbx, QWORD PTR 72[rsp]
	jmp	.L7179
	.p2align 4,,10
	.p2align 3
.L7181:
	pxor	xmm0, xmm0
	xor	r8d, r8d
	mov	ecx, 1
	mov	rdx, r15
	movaps	XMMWORD PTR [r14], xmm0
	mov	rsi, -1
	mov	rdi, r14
	mov	QWORD PTR 16[r14], 0
	mov	QWORD PTR 8[rsp], r10
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR G_VARS$[rip]
	mov	rdx, r14
	mov	rsi, r12
	call	MAPPUT_
	mov	rdi, r14
	call	fb_StrDelete@PLT
.L7217:
	mov	rdi, QWORD PTR [rbx]
	xor	r8d, r8d
	mov	ecx, 1
	mov	rdx, r15
	mov	rsi, -1
	sub	r13, 1
	add	rdi, rbp
	sub	rbp, 56
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR 8[rsp]
	xor	r8d, r8d
	add	rdi, QWORD PTR [rbx]
	mov	ecx, 1
	mov	rdx, r15
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	rdi, r12
	call	fb_StrDelete@PLT
	cmp	r13, -1
	je	.L7213
.L7179:
	mov	rdx, QWORD PTR [rbx]
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, r12
	mov	rsi, -1
	add	rdx, rbp
	call	fb_StrInit@PLT
	mov	rdx, QWORD PTR [rbx]
	lea	r10, 32[rbp]
	cmp	BYTE PTR 24[rdx+rbp], 0
	je	.L7181
	mov	rdi, QWORD PTR G_VARS$[rip]
	add	rdx, r10
	mov	rsi, r12
	mov	QWORD PTR 8[rsp], r10
	call	MAPPUT_
	jmp	.L7217
	.p2align 4,,10
	.p2align 3
.L7160:
	add	rax, 1
	mov	QWORD PTR G_CURRSTMT$[rip], rax
	cmp	rdx, rax
	jg	.L7157
	jmp	.L7215
	.p2align 4,,10
	.p2align 3
.L7221:
	mov	rdx, QWORD PTR [r12]
	mov	rax, QWORD PTR G_CURRSTMT$[rip]
	cmp	rdx, rax
	jg	.L7157
	jmp	.L7215
	.p2align 4,,10
	.p2align 3
.L7213:
	mov	rbp, QWORD PTR 24[rsp]
.L7178:
	mov	rbx, QWORD PTR 72[rsp]
	mov	rdi, QWORD PTR [rbx]
	test	rdi, rdi
	je	.L7184
	call	free@PLT
	mov	QWORD PTR [rbx], 0
.L7183:
.L7184:
	mov	rax, QWORD PTR 16[rsp]
	sub	QWORD PTR G_CALLDEPTH$[rip], 1
	mov	QWORD PTR G_CURRSTMT$[rip], rbp
	mov	QWORD PTR G_LBLS$[rip], rax
.L7138:
.L7134:
	mov	rax, QWORD PTR 56[rsp]
	add	rsp, 632
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L7165:
	.cfi_restore_state
	mov	rax, rdi
	mov	QWORD PTR G_CURRSTMT$[rip], rdi
	cmp	rdx, rax
	jg	.L7157
	jmp	.L7215
	.p2align 4,,10
	.p2align 3
.L7222:
	mov	rdi, QWORD PTR G_VARS$[rip]
	add	rsi, 24
	lea	rbx, 592[rsp]
	call	MAPGET_
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, rbx
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	rdi, QWORD PTR 8[rsp]
	mov	esi, 1
	add	rdi, QWORD PTR G_PROCS$[rip]
	add	rdi, 24
	call	fb_RIGHT@PLT
	mov	ecx, 2
	lea	rdx, .LC47[rip]
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L7168
	xor	esi, esi
	mov	rdi, rbx
	lea	r13, .LC211[rip]
	call	fb_StrLcase2@PLT
	mov	ecx, 5
	mov	rdx, r13
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	xor	esi, esi
	mov	rdi, rbx
	mov	r12d, eax
	call	fb_StrLcase2@PLT
	lea	rdx, .LC212[rip]
	mov	ecx, 6
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	cmp	r12d, 1
	mov	edx, eax
	sbb	eax, eax
	cmp	edx, 1
	sbb	edx, edx
	or	eax, edx
	jne	.L7223
	mov	rax, QWORD PTR 56[rsp]
	mov	rdi, rbx
	lea	rdx, 16[rax]
	lea	rsi, 8[rax]
	call	RDECODE_
	test	al, al
	je	.L7224
	mov	rcx, QWORD PTR 56[rsp]
	pxor	xmm0, xmm0
	mov	rax, QWORD PTR 16[rcx]
	mov	BYTE PTR [rcx], 1
	mov	BYTE PTR 3[rcx], 1
	test	rax, rax
	jne	.L7225
.L7176:
	mov	rax, QWORD PTR 56[rsp]
	movsd	QWORD PTR 24[rax], xmm0
	jmp	.L7171
	.p2align 4,,10
	.p2align 3
.L7218:
	add	rdi, 24
	mov	esi, 1
	mov	QWORD PTR 16[rsp], r9
	call	fb_RIGHT@PLT
	mov	ecx, 2
	lea	rdx, .LC47[rip]
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	mov	r9, QWORD PTR 16[rsp]
	test	eax, eax
	jne	.L7226
	lea	r12, 560[rsp]
	lea	r15, .LC23[rip]
	xor	r8d, r8d
	mov	ecx, 1
	mov	rdx, r15
	mov	rsi, -1
	mov	rdi, r12
	mov	QWORD PTR 16[rsp], r9
	call	fb_StrInit@PLT
	mov	r9, QWORD PTR 16[rsp]
.L7140:
	lea	rbx, 592[rsp]
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdx, r12
	mov	rsi, -1
	mov	rdi, rbx
	mov	QWORD PTR 16[rsp], r9
	call	fb_StrInit@PLT
	mov	rdi, r12
	call	fb_StrDelete@PLT
	mov	r15, QWORD PTR 8[rsp]
	mov	rdi, QWORD PTR 16[rsp]
	mov	rdx, rbx
	mov	rsi, QWORD PTR G_PROCS$[rip]
	add	rsi, r15
	add	rsi, 24
	call	FRAMESAVEANDSETVAR_
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	mov	rdi, QWORD PTR G_PROCS$[rip]
	mov	r9, QWORD PTR 16[rsp]
	add	rdi, r15
	mov	rsi, rdi
	jmp	.L7141
	.p2align 4,,10
	.p2align 3
.L7135:
	mov	esi, 55
	lea	rdi, .LC477[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	QWORD PTR G_CURRSTMT$[rip], 99999999
	jmp	.L7134
	.p2align 4,,10
	.p2align 3
.L7226:
	lea	r12, 560[rsp]
	xor	r8d, r8d
	mov	ecx, 2
	mov	rsi, -1
	lea	rdx, .LC37[rip]
	mov	rdi, r12
	call	fb_StrInit@PLT
	mov	r9, QWORD PTR 16[rsp]
	jmp	.L7140
	.p2align 4,,10
	.p2align 3
.L7168:
	mov	rax, QWORD PTR 56[rsp]
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdx, rbx
	mov	rsi, -1
	mov	BYTE PTR [rax], 0
	lea	rdi, 32[rax]
	call	fb_StrAssign@PLT
.L7171:
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	jmp	.L7177
	.p2align 4,,10
	.p2align 3
.L7220:
	mov	rdi, QWORD PTR 80[rsp]
	lea	rbp, 336[rsp]
	call	TYPEFINDDEF_
	pxor	xmm5, xmm5
	xor	esi, esi
	mov	rdi, r14
	movaps	XMMWORD PTR 336[rsp], xmm5
	mov	QWORD PTR 48[rsp], rax
	mov	QWORD PTR 352[rsp], 0
	call	fb_StrLcase2@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, rbp
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	rdx, QWORD PTR 80[rsp]
	mov	rdi, QWORD PTR G_VARTYPES$[rip]
	mov	rsi, rbp
	call	MAPPUT_
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	mov	rax, QWORD PTR G_TYPEDEFS$[rip]
	imul	rdx, QWORD PTR 48[rsp], 1824
	mov	rcx, QWORD PTR 1816[rdx+rax]
	sub	rcx, 1
	mov	QWORD PTR 120[rsp], rcx
	js	.L7151
	lea	rsi, 592[rsp]
	lea	r11, 368[rsp]
	mov	QWORD PTR 144[rsp], r12
	xor	r9d, r9d
	mov	QWORD PTR 48[rsp], rsi
	lea	rsi, 24[rdx]
	lea	rcx, 560[rsp]
	mov	QWORD PTR 136[rsp], rsi
	lea	rdx, 464[rsp]
	lea	rsi, 528[rsp]
	lea	rdi, 496[rsp]
	mov	QWORD PTR 128[rsp], r11
	mov	r12, rsi
	lea	r11, 400[rsp]
	mov	QWORD PTR 152[rsp], r13
	lea	rbp, 432[rsp]
	mov	r13, r11
	mov	QWORD PTR 112[rsp], r14
	mov	r14, rdx
	mov	QWORD PTR 160[rsp], rbx
	mov	rbx, rcx
	mov	QWORD PTR 168[rsp], r15
	mov	r15, rdi
	jmp	.L7150
	.p2align 4,,10
	.p2align 3
.L7227:
	lea	rax, G_TYPEDEFS$[rip]
	mov	rax, QWORD PTR [rax]
.L7150:
	lea	rdx, 0[0+r9*8]
	mov	rdi, QWORD PTR 48[rsp]
	xor	r8d, r8d
	mov	QWORD PTR 88[rsp], r9
	mov	rcx, QWORD PTR 136[rsp]
	sub	rdx, r9
	mov	rsi, -1
	lea	rdx, [rcx+rdx*8]
	mov	rcx, -1
	add	rdx, rax
	call	fb_StrInit@PLT
	mov	QWORD PTR 16[rbx], 0
	pxor	xmm3, xmm3
	mov	rsi, QWORD PTR 64[rsp]
	movaps	XMMWORD PTR [rbx], xmm3
	mov	r8d, 2
	mov	rdi, r14
	lea	rcx, .LC40[rip]
	mov	rdx, -1
	movaps	XMMWORD PTR [r12], xmm3
	movaps	XMMWORD PTR [r14], xmm3
	mov	QWORD PTR 16[r12], 0
	mov	QWORD PTR 16[r14], 0
	call	fb_StrConcat@PLT
	mov	rcx, QWORD PTR 48[rsp]
	pxor	xmm3, xmm3
	mov	r8, -1
	mov	rsi, rax
	mov	rdx, -1
	mov	rdi, r15
	movaps	XMMWORD PTR [r15], xmm3
	mov	QWORD PTR 16[r15], 0
	call	fb_StrConcat@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, r12
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR G_VARS$[rip]
	mov	rsi, r12
	call	MAPGET_
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, rbx
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	rsi, QWORD PTR 112[rsp]
	pxor	xmm2, xmm2
	mov	rax, QWORD PTR 128[rsp]
	mov	r8d, 2
	lea	rcx, .LC40[rip]
	movaps	XMMWORD PTR 0[rbp], xmm2
	mov	rdx, -1
	mov	rdi, rax
	movaps	XMMWORD PTR [rax], xmm2
	mov	QWORD PTR 16[rbp], 0
	mov	QWORD PTR 16[rax], 0
	call	fb_StrConcat@PLT
	mov	rcx, QWORD PTR 48[rsp]
	pxor	xmm2, xmm2
	mov	r8, -1
	mov	rsi, rax
	mov	rdx, -1
	mov	rdi, r13
	movaps	XMMWORD PTR 0[r13], xmm2
	mov	QWORD PTR 16[r13], 0
	call	fb_StrConcat@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, rbp
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR 16[rsp]
	mov	rdx, rbx
	mov	rsi, rbp
	call	FRAMESAVEANDSETVAR_
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	mov	rdi, r12
	call	fb_StrDelete@PLT
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	mov	rdi, QWORD PTR 48[rsp]
	call	fb_StrDelete@PLT
	mov	r9, QWORD PTR 88[rsp]
	add	r9, 1
	cmp	QWORD PTR 120[rsp], r9
	jge	.L7227
.L7148:
	mov	r12, QWORD PTR 144[rsp]
	mov	r13, QWORD PTR 152[rsp]
	mov	r14, QWORD PTR 112[rsp]
	mov	rbx, QWORD PTR 160[rsp]
	mov	r15, QWORD PTR 168[rsp]
	jmp	.L7151
	.p2align 4,,10
	.p2align 3
.L7223:
	mov	r15, QWORD PTR 56[rsp]
	mov	eax, 257
	xor	esi, esi
	mov	rdi, rbx
	mov	WORD PTR [r15], ax
	call	fb_StrLcase2@PLT
	mov	ecx, 5
	mov	rdx, r13
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	pxor	xmm0, xmm0
	test	eax, eax
	sete	al
	movzx	eax, al
	cvtsi2sd	xmm0, rax
	movsd	QWORD PTR 24[r15], xmm0
	jmp	.L7171
.L7225:
	pxor	xmm0, xmm0
	pxor	xmm1, xmm1
	cvtsi2sd	xmm0, QWORD PTR 8[rcx]
	cvtsi2sd	xmm1, rax
	divsd	xmm0, xmm1
	jmp	.L7176
.L7224:
	mov	rax, QWORD PTR 56[rsp]
	mov	rdi, rbx
	lea	rdx, 56[rax]
	lea	rsi, 24[rax]
	call	CDECODE_
	test	al, al
	je	.L7228
	mov	rax, QWORD PTR 56[rsp]
	mov	BYTE PTR [rax], 1
	mov	BYTE PTR 2[rax], 1
	jmp	.L7171
.L7228:
	mov	r15, QWORD PTR 56[rsp]
	mov	rdi, rbx
	mov	BYTE PTR [r15], 1
	call	fb_VAL@PLT
	movsd	QWORD PTR 24[r15], xmm0
	jmp	.L7171
	.cfi_endproc
.LFE197:
	.size	CALLUSERPROC_, .-CALLUSERPROC_
	.section	.rodata.str1.1
.LC485:
	.string	"date$"
.LC486:
	.string	"time$"
.LC487:
	.string	"timer"
.LC488:
	.string	"rnd"
	.section	.rodata.str1.8
	.align 8
.LC490:
	.string	"Type mismatch: '&' operator requires string operands"
	.align 8
.LC491:
	.string	"Type mismatch: cannot mix number and string with '+'"
	.section	.rodata.str1.1
.LC492:
	.string	"Division by zero in \\"
.LC493:
	.string	"Division by zero in MOD"
.LC494:
	.string	"len"
.LC495:
	.string	"slice$"
.LC496:
	.string	"replace$"
.LC497:
	.string	"word$"
.LC498:
	.string	"token$"
.LC499:
	.string	"join$"
.LC500:
	.string	"format$"
.LC501:
	.string	"instr"
.LC502:
	.string	"rinstr"
.LC503:
	.string	"instrrev"
.LC504:
	.string	"ucase$"
.LC505:
	.string	"lcase$"
.LC506:
	.string	"trim$"
.LC507:
	.string	"ltrim$"
.LC508:
	.string	"rtrim$"
.LC509:
	.string	"chr$"
.LC510:
	.string	"asc"
	.section	.rodata.str1.8
	.align 8
.LC511:
	.string	"Illegal function call in CHR$ (0..255)"
	.section	.rodata.str1.1
.LC512:
	.string	"val"
	.section	.rodata.str1.8
	.align 8
.LC513:
	.string	"Illegal function call in ASC (empty string)"
	.section	.rodata.str1.1
.LC514:
	.string	"cnum"
.LC515:
	.string	"str$"
.LC516:
	.string	"string$"
.LC517:
	.string	"space$"
.LC518:
	.string	"spc$"
.LC519:
	.string	"bin$"
.LC520:
	.string	"bin"
.LC521:
	.string	"hex$"
.LC522:
	.string	"hex"
.LC523:
	.string	"oct$"
.LC524:
	.string	"oct"
.LC525:
	.string	"base$"
.LC526:
	.string	"abs"
.LC527:
	.string	"sgn"
.LC528:
	.string	"sqr"
.LC529:
	.string	"sqrt"
.LC530:
	.string	"int"
.LC531:
	.string	"floor"
.LC532:
	.string	"ceil"
.LC533:
	.string	"fix"
.LC534:
	.string	"frac"
.LC535:
	.string	"remainder"
.LC536:
	.string	"round"
.LC537:
	.string	"min"
.LC538:
	.string	"max"
.LC539:
	.string	"sin"
.LC540:
	.string	"cos"
.LC541:
	.string	"tan"
.LC542:
	.string	"asin"
.LC543:
	.string	"acos"
.LC544:
	.string	"atn"
.LC545:
	.string	"atan"
.LC546:
	.string	"atan2"
.LC547:
	.string	"exp"
.LC548:
	.string	"log10"
.LC549:
	.string	"log"
.LC550:
	.string	"ln"
.LC551:
	.string	"sinh"
.LC552:
	.string	"cosh"
.LC553:
	.string	"tanh"
.LC554:
	.string	"isnan"
.LC555:
	.string	"isinf"
.LC556:
	.string	"ubound"
.LC557:
	.string	"lbound"
.LC558:
	.string	"Array not found in UBOUND: "
.LC559:
	.string	"Invalid dimension in UBOUND: "
.LC560:
	.string	"sum"
.LC561:
	.string	"Array not found in LBOUND: "
.LC562:
	.string	"Invalid dimension in LBOUND: "
.LC563:
	.string	"avg"
.LC564:
	.string	"empty"
.LC565:
	.string	"find"
.LC566:
	.string	"iif"
.LC567:
	.string	"eof"
	.section	.rodata.str1.8
	.align 8
.LC568:
	.string	"IIF requires 3 arguments: iif(condition, true_part, false_part)"
	.section	.rodata.str1.1
.LC569:
	.string	"lof"
.LC570:
	.string	"tell"
.LC571:
	.string	"loc"
.LC572:
	.string	"freefile"
.LC573:
	.string	"fileexists"
.LC574:
	.string	"inkey$"
.LC575:
	.string	"inkey"
.LC576:
	.string	"dlen"
.LC577:
	.string	"enter"
.LC578:
	.string	"\377"
.LC579:
	.string	"up"
.LC580:
	.string	"down"
.LC581:
	.string	"left"
.LC582:
	.string	"right"
.LC583:
	.string	"home"
.LC584:
	.string	"pgup"
.LC585:
	.string	"pgdn"
.LC586:
	.string	"del"
.LC587:
	.string	"ins"
.LC588:
	.string	"esc"
.LC589:
	.string	"backspace"
.LC590:
	.string	"dhas"
.LC591:
	.string	"keyexists"
.LC592:
	.string	"dget$"
.LC593:
	.string	"dget"
.LC594:
	.string	"mxdim"
.LC595:
	.string	"mxones"
.LC596:
	.string	"mxid"
.LC597:
	.string	"mxrnd"
.LC598:
	.string	"mxtrans"
.LC599:
	.string	"mxprod"
.LC600:
	.string	"mxtrace"
.LC601:
	.string	"mxdet"
.LC602:
	.string	"mxinv"
.LC603:
	.string	"mxrows"
.LC604:
	.string	"mxcolumns"
.LC605:
	.string	"mxcols"
.LC606:
	.string	"mxorder"
.LC607:
	.string	"mxisum"
.LC608:
	.string	"mxiprod"
.LC609:
	.string	"mxadd"
.LC610:
	.string	"mxsub"
.LC611:
	.string	"mxscale"
.LC612:
	.string	"mxnorm"
.LC613:
	.string	"mxdiag"
.LC614:
	.string	"mxsolve"
.LC615:
	.string	"mxcopy"
.LC616:
	.string	"mxequal"
.LC617:
	.string	"mxdot"
.LC618:
	.string	"mxcross"
.LC619:
	.string	"mxrow"
.LC620:
	.string	"mxcol"
.LC621:
	.string	"mxhadamard"
.LC622:
	.string	"mxdivel"
.LC623:
	.string	"mxpowel"
.LC624:
	.string	"mxmin"
.LC625:
	.string	"mxmax"
.LC626:
	.string	"mxmean"
.LC627:
	.string	"mxrank"
.LC628:
	.string	"mxlu"
.LC629:
	.string	"mxqr"
.LC630:
	.string	"rat"
.LC631:
	.string	"num"
.LC632:
	.string	"den"
.LC633:
	.string	"rinv"
.LC634:
	.string	"rabs"
.LC635:
	.string	"complex"
.LC636:
	.string	"real"
.LC637:
	.string	"imag"
.LC638:
	.string	"cabs"
.LC639:
	.string	"carg"
.LC640:
	.string	"conj"
.LC641:
	.string	"rect"
.LC642:
	.string	"cexp"
.LC643:
	.string	"clog"
.LC644:
	.string	"clog10"
.LC645:
	.string	"csqrt"
.LC646:
	.string	"csin"
.LC647:
	.string	"ccos"
.LC648:
	.string	"ctan"
.LC649:
	.string	"csinh"
.LC650:
	.string	"ccosh"
.LC651:
	.string	"ctanh"
.LC652:
	.string	"casin"
.LC653:
	.string	"cacos"
.LC654:
	.string	"catan"
.LC655:
	.string	"Unknown function or array: "
	.text
	.p2align 4
	.globl	EVALUATE
	.type	EVALUATE, @function
EVALUATE:
.LFB162:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	mov	r15, rdi
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	lea	rbp, tmp$885[rip]
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 344
	.cfi_def_cfa_offset 400
	cmp	QWORD PTR LABEL$2148$1.1[rip], 0
	jne	.L7230
	mov	QWORD PTR LABEL$2148$1.1[rip], 1
	mov	rax, rbp
	lea	rdx, 32768[rbp]
	.p2align 4,,10
	.p2align 3
.L7231:
	mov	rdi, rax
	add	rax, 64
	call	_ZN6VALUETC1Ev
	cmp	rax, rdx
	jne	.L7231
	lea	rdi, LABEL$2147[rip]
	call	atexit@PLT
.L7230:
	mov	rax, QWORD PTR IDX$1.0[rip]
	movdqa	xmm4, XMMWORD PTR .LC308[rip]
	xor	r8d, r8d
	mov	ecx, 1
	lea	rdx, .LC23[rip]
	mov	rsi, -1
	add	rax, 1
	and	eax, 511
	mov	QWORD PTR IDX$1.0[rip], rax
	sal	rax, 6
	lea	rbx, 0[rbp+rax]
	mov	DWORD PTR 0[rbp+rax], 1
	mov	QWORD PTR 24[rbx], 0x000000000
	lea	rax, 32[rbx]
	movups	XMMWORD PTR 8[rbx], xmm4
	mov	rdi, rax
	mov	QWORD PTR 16[rsp], rax
	call	fb_StrAssign@PLT
	mov	QWORD PTR 56[rbx], 0x000000000
	test	r15, r15
	je	.L7229
	mov	rax, QWORD PTR [r15]
	test	rax, rax
	je	.L7233
	cmp	rax, 1
	je	.L8913
	cmp	rax, 5
	je	.L8914
	cmp	rax, 6
	je	.L8915
	cmp	rax, 7
	je	.L8916
	cmp	rax, 2
	je	.L8917
	lea	rcx, 8[rbx]
	mov	QWORD PTR 24[rsp], rcx
	cmp	rax, 3
	je	.L8918
	cmp	rax, 4
	jne	.L7229
.L7284:
	lea	rax, 80[rsp]
	xor	r8d, r8d
	lea	rdx, 8[r15]
	xor	ebp, ebp
	mov	rcx, -1
	mov	rsi, -1
	mov	rdi, rax
	mov	QWORD PTR 8[rsp], rax
	call	fb_StrInit@PLT
	cmp	QWORD PTR 160[r15], 0
	jg	.L8919
.L7232:
.L7403:
	xor	r12d, r12d
	xor	r14d, r14d
.L7404:
	mov	rdi, QWORD PTR 8[rsp]
	mov	ecx, 4
	lea	rdx, .LC494[rip]
	mov	rsi, -1
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L8920
.L7405:
	test	rbp, rbp
	je	.L7897
	lea	rdi, 32[rbp]
	mov	rsi, -1
	call	fb_StrLen@PLT
	pxor	xmm0, xmm0
	cvtsi2sd	xmm0, rax
	movsd	QWORD PTR 24[rbx], xmm0
.L7409:
.L7896:
.L7897:
	mov	rdi, QWORD PTR 8[rsp]
	call	fb_StrDelete@PLT
.L7229:
	add	rsp, 344
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	mov	rax, rbx
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
.L7233:
	.cfi_restore_state
	mov	BYTE PTR [rbx], 1
	movsd	xmm0, QWORD PTR 8[r15]
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7229
.L8914:
.L7237:
	movzx	eax, BYTE PTR 8[r15]
	pxor	xmm0, xmm0
	mov	edx, 257
	mov	WORD PTR [rbx], dx
	test	al, al
	setne	al
	movzx	eax, al
	cvtsi2sd	xmm0, rax
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7229
.L8913:
.L7235:
	mov	BYTE PTR [rbx], 0
	mov	rdi, QWORD PTR 16[rsp]
	lea	rdx, 8[r15]
	xor	r8d, r8d
	mov	rcx, -1
	mov	rsi, -1
	call	fb_StrAssign@PLT
	jmp	.L7229
.L8915:
.L7239:
	mov	BYTE PTR [rbx], 1
	mov	BYTE PTR 2[rbx], 1
	movsd	xmm0, QWORD PTR 8[r15]
	movsd	QWORD PTR 24[rbx], xmm0
	movsd	xmm0, QWORD PTR 16[r15]
	movsd	QWORD PTR 56[rbx], xmm0
	jmp	.L7229
.L8918:
.L7245:
	lea	rdi, 8[r15]
	lea	r13, 176[rsp]
	call	fb_TRIM@PLT
	xor	esi, esi
	mov	rdi, rax
	call	fb_StrLcase2@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, r13
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	ecx, 4
	lea	rdx, .LC216[rip]
	mov	rdi, r13
	mov	rsi, -1
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L7285
	mov	rdi, QWORD PTR 32[r15]
	call	EVALUATE
	mov	rdi, QWORD PTR 40[r15]
	mov	rbp, rax
	call	EVALUATE
	mov	r12, rax
	movzx	eax, BYTE PTR 3[rbp]
	test	al, al
	jne	.L7286
	cmp	BYTE PTR 3[r12], 0
	je	.L7331
.L7286:
	cmp	BYTE PTR 2[rbp], 0
	jne	.L7295
	cmp	BYTE PTR 2[r12], 0
	jne	.L7295
	mov	QWORD PTR 80[rsp], 0
	mov	QWORD PTR 112[rsp], 0
	mov	QWORD PTR 144[rsp], 0
	mov	QWORD PTR 208[rsp], 0
	test	al, al
	jne	.L7296
	movsd	xmm0, QWORD PTR 24[rbp]
	pxor	xmm1, xmm1
	ucomisd	xmm0, xmm1
	jp	.L7929
	je	.L7297
.L7929:
	lea	rsi, 112[rsp]
	lea	rdi, 80[rsp]
	call	RFROMDOUBLE_.part.0
.L7299:
	cmp	BYTE PTR 3[r12], 0
	jne	.L7300
	movsd	xmm0, QWORD PTR 24[r12]
	pxor	xmm1, xmm1
	ucomisd	xmm0, xmm1
	jp	.L7930
	je	.L7301
.L7930:
	lea	rsi, 208[rsp]
	lea	rdi, 144[rsp]
	call	RFROMDOUBLE_.part.0
.L7303:
	mov	ecx, 2
	lea	rdx, .LC42[rip]
	mov	rsi, -1
	mov	rdi, r13
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L7304
	or	rsi, -1
	mov	ecx, 2
	lea	rdx, .LC43[rip]
	mov	rdi, r13
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L8921
	or	rsi, -1
	mov	ecx, 2
	lea	rdx, .LC58[rip]
	mov	rdi, r13
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L8922
	or	rsi, -1
	mov	ecx, 2
	lea	rdx, .LC21[rip]
	mov	rdi, r13
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L8923
	or	rsi, -1
	mov	ecx, 2
	lea	rdx, .LC64[rip]
	mov	rdi, r13
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L8924
.L7313:
	movsd	xmm0, QWORD PTR 24[r12]
	call	fb_FIXDouble@PLT
	ucomisd	xmm0, QWORD PTR 24[r12]
	jp	.L7331
	jne	.L7331
	mov	BYTE PTR [rbx], 1
	mov	BYTE PTR 3[rbx], 1
	movsd	xmm0, QWORD PTR 24[r12]
	call	nearbyint@PLT
	mov	rsi, QWORD PTR 112[rsp]
	mov	rdi, QWORD PTR 80[rsp]
	cvttsd2si	rdx, xmm0
	test	rdx, rdx
	je	.L7318
	mov	rcx, QWORD PTR 24[rsp]
	lea	r8, 16[rbx]
	call	RPOW_.part.0
.L7319:
	pxor	xmm0, xmm0
	pxor	xmm1, xmm1
	mov	rdi, r13
	cvtsi2sd	xmm0, QWORD PTR 8[rbx]
	cvtsi2sd	xmm1, QWORD PTR 16[rbx]
	divsd	xmm0, xmm1
	movsd	QWORD PTR 24[rbx], xmm0
	call	fb_StrDelete@PLT
	jmp	.L7229
	.p2align 4,,10
	.p2align 3
.L8916:
.L7241:
	mov	BYTE PTR [rbx], 1
	pxor	xmm0, xmm0
	pxor	xmm1, xmm1
	mov	BYTE PTR 3[rbx], 1
	mov	rax, QWORD PTR 8[r15]
	mov	QWORD PTR 8[rbx], rax
	mov	rax, QWORD PTR 16[r15]
	mov	QWORD PTR 16[rbx], rax
	cvtsi2sd	xmm1, rax
	cvtsi2sd	xmm0, QWORD PTR 8[r15]
	divsd	xmm0, xmm1
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7229
.L8917:
.L7243:
	lea	rdi, 8[r15]
	lea	rbp, 144[rsp]
	call	fb_TRIM@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rsi, -1
	mov	rdx, rax
	mov	rdi, rbp
	lea	r13, 176[rsp]
	call	fb_StrInit@PLT
	xor	esi, esi
	mov	rdi, rbp
	call	fb_StrLcase2@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, r13
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	ecx, 3
	lea	rdx, .LC204[rip]
	mov	rdi, r13
	mov	rsi, -1
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L7246
	mov	ecx, 4
	lea	rdx, .LC205[rip]
	mov	rsi, -1
	mov	rdi, r13
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L8925
	mov	ecx, 6
	lea	rdx, .LC206[rip]
	mov	rsi, -1
	mov	rdi, r13
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L8926
	mov	ecx, 8
	lea	rdx, .LC207[rip]
	mov	rsi, -1
	mov	rdi, r13
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L8927
	mov	ecx, 5
	lea	rdx, .LC208[rip]
	mov	rsi, -1
	mov	rdi, r13
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L8928
	or	rsi, -1
	mov	ecx, 4
	lea	rdx, .LC209[rip]
	mov	rdi, r13
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L8929
	or	rsi, -1
	mov	ecx, 4
	lea	rdx, .LC210[rip]
	mov	rdi, r13
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L8930
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC485[rip]
	mov	rdi, r13
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L8931
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC486[rip]
	mov	rdi, r13
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L8932
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC487[rip]
	mov	rdi, r13
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L8933
	or	rsi, -1
	mov	ecx, 4
	lea	rdx, .LC488[rip]
	mov	rdi, r13
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L8934
	mov	rdi, QWORD PTR G_VARTYPES$[rip]
	test	rdi, rdi
	je	.L7271
	mov	rsi, r13
	call	MAPGET_
	or	rsi, -1
	mov	rdi, rax
	call	fb_StrLen@PLT
	test	rax, rax
	jg	.L8935
.L7271:
	mov	rdi, QWORD PTR G_VARS$[rip]
	mov	rsi, rbp
	lea	r14, 208[rsp]
	call	MAPGET_
	or	rcx, -1
	xor	r8d, r8d
	or	rsi, -1
	mov	rdx, rax
	mov	rdi, r14
	call	fb_StrInit@PLT
	mov	esi, 1
	mov	rdi, rbp
	call	fb_RIGHT@PLT
	or	rsi, -1
	mov	ecx, 2
	lea	rdx, .LC47[rip]
	mov	rdi, rax
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L7269
	cmp	QWORD PTR G_STRVARS$[rip], 0
	je	.L7275
	lea	r12, 112[rsp]
	xor	eax, eax
	mov	ecx, 6
	xor	esi, esi
	mov	rdi, r12
	rep stosd
	mov	rdi, rbp
	call	fb_StrLcase2@PLT
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdx, rax
	mov	rdi, r12
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR G_STRVARS$[rip]
	mov	rsi, r12
	call	MAPGET_
	or	rsi, -1
	mov	ecx, 2
	lea	rdx, .LC399[rip]
	mov	rdi, rax
	call	fb_StrCompare@PLT
	mov	rdi, r12
	mov	r15d, eax
	call	fb_StrDelete@PLT
	test	r15d, r15d
	jne	.L7275
.L7269:
	mov	BYTE PTR [rbx], 0
	mov	rdi, QWORD PTR G_VARS$[rip]
	mov	rsi, rbp
	call	MAPGET_
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdi, QWORD PTR 16[rsp]
	mov	rdx, rax
	call	fb_StrAssign@PLT
.L7279:
.L7276:
	mov	rdi, r14
	call	fb_StrDelete@PLT
	mov	rdi, r13
	call	fb_StrDelete@PLT
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	jmp	.L7229
	.p2align 4,,10
	.p2align 3
.L7246:
	mov	BYTE PTR [rbx], 1
	mov	rax, QWORD PTR .LC481[rip]
.L8905:
	mov	QWORD PTR 24[rbx], rax
	mov	rdi, r13
	call	fb_StrDelete@PLT
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	jmp	.L7229
.L8925:
.L7248:
	mov	BYTE PTR [rbx], 1
	mov	rax, QWORD PTR .LC482[rip]
	jmp	.L8905
.L8926:
.L7251:
	mov	BYTE PTR [rbx], 1
	mov	rax, QWORD PTR .LC483[rip]
	jmp	.L8905
.L8920:
	mov	rdi, QWORD PTR 8[rsp]
	mov	ecx, 6
	lea	rdx, .LC383[rip]
	mov	rsi, -1
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L8936
.L7407:
	mov	BYTE PTR [rbx], 0
	test	rbp, rbp
	je	.L7897
	mov	rax, r12
	neg	rax
	sbb	eax, eax
	test	eax, eax
	je	.L7897
	movsd	xmm0, QWORD PTR 24[r12]
	call	floor@PLT
	lea	rdi, 32[rbp]
	cvttsd2si	rsi, xmm0
	call	STRLEFT_
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdi, QWORD PTR 16[rsp]
	mov	rdx, rax
	call	fb_StrAssign@PLT
	jmp	.L7897
.L7291:
.L7331:
	cmp	BYTE PTR 2[rbp], 0
	jne	.L7295
	cmp	BYTE PTR 2[r12], 0
	je	.L7332
.L7295:
	movsd	xmm5, QWORD PTR 24[rbp]
	movsd	xmm6, QWORD PTR 56[rbp]
	mov	rdi, r13
	mov	ecx, 2
	movsd	xmm7, QWORD PTR 24[r12]
	lea	rdx, .LC42[rip]
	mov	rsi, -1
	movsd	QWORD PTR 8[rsp], xmm5
	movsd	xmm5, QWORD PTR 56[r12]
	movsd	QWORD PTR 24[rsp], xmm6
	movsd	QWORD PTR 32[rsp], xmm7
	movsd	QWORD PTR 40[rsp], xmm5
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L8937
	mov	ecx, 2
	lea	rdx, .LC43[rip]
	mov	rsi, -1
	mov	rdi, r13
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L8938
	mov	ecx, 2
	lea	rdx, .LC58[rip]
	mov	rsi, -1
	mov	rdi, r13
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L8939
	or	rsi, -1
	mov	ecx, 2
	lea	rdx, .LC21[rip]
	mov	rdi, r13
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L8940
	or	rsi, -1
	mov	ecx, 2
	lea	rdx, .LC64[rip]
	mov	rdi, r13
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L8941
	or	rsi, -1
	mov	ecx, 2
	lea	rdx, .LC55[rip]
	mov	rdi, r13
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L8942
.L7342:
.L7344:
	movsd	xmm0, QWORD PTR 8[rsp]
	subsd	xmm0, QWORD PTR 32[rsp]
	xor	eax, eax
	mov	BYTE PTR 1[rbx], 1
	movq	xmm2, QWORD PTR .LC18[rip]
	movsd	xmm1, QWORD PTR .LC179[rip]
	andpd	xmm0, xmm2
	comisd	xmm1, xmm0
	jbe	.L7346
	movsd	xmm0, QWORD PTR 24[rsp]
	subsd	xmm0, QWORD PTR 40[rsp]
	xor	eax, eax
	andpd	xmm0, xmm2
	comisd	xmm1, xmm0
	seta	al
.L7346:
	pxor	xmm0, xmm0
	mov	rdi, r13
	cvtsi2sd	xmm0, rax
	movsd	QWORD PTR 24[rbx], xmm0
	call	fb_StrDelete@PLT
	jmp	.L7229
	.p2align 4,,10
	.p2align 3
.L8919:
	mov	rdi, QWORD PTR 32[r15]
	call	EVALUATE
	cmp	QWORD PTR 160[r15], 1
	mov	rbp, rax
	jle	.L7403
	mov	rdi, QWORD PTR 40[r15]
	call	EVALUATE
	cmp	QWORD PTR 160[r15], 2
	mov	r12, rax
	jle	.L7904
	mov	rdi, QWORD PTR 48[r15]
	call	EVALUATE
	mov	r14, rax
	jmp	.L7404
.L7285:
	mov	rdi, QWORD PTR 40[r15]
	call	EVALUATE
	cmp	BYTE PTR [rax], 0
	je	.L8943
	pxor	xmm0, xmm0
	ucomisd	xmm0, QWORD PTR 24[rax]
	mov	edx, 1
	setp	al
	movzx	eax, al
	cmovne	eax, edx
	neg	eax
	cdqe
.L7289:
	add	rax, 1
	pxor	xmm0, xmm0
	mov	r9d, 257
	mov	rdi, r13
	cvtsi2sd	xmm0, rax
	mov	WORD PTR [rbx], r9w
	movsd	QWORD PTR 24[rbx], xmm0
	call	fb_StrDelete@PLT
	jmp	.L7229
.L8935:
	mov	BYTE PTR [rbx], 0
	xor	r8d, r8d
	or	rcx, -1
	mov	rdx, rbp
.L8908:
	mov	rdi, QWORD PTR 16[rsp]
	or	rsi, -1
	call	fb_StrAssign@PLT
	mov	rdi, r13
	call	fb_StrDelete@PLT
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	jmp	.L7229
.L8943:
	lea	rdi, 32[rax]
	call	fb_TRIM@PLT
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrLen@PLT
	test	rax, rax
	setg	al
	movzx	eax, al
	neg	eax
	cdqe
	jmp	.L7289
.L8940:
.L7338:
	mov	BYTE PTR 2[rbx], 1
	movsd	xmm3, QWORD PTR 40[rsp]
	lea	rdi, 24[rbx]
	lea	rsi, 56[rbx]
	movsd	xmm2, QWORD PTR 32[rsp]
	movsd	xmm1, QWORD PTR 24[rsp]
	movsd	xmm0, QWORD PTR 8[rsp]
	call	CDIV_
	mov	rdi, r13
	call	fb_StrDelete@PLT
	jmp	.L7229
.L8939:
.L7336:
	movsd	xmm5, QWORD PTR 8[rsp]
	movsd	xmm6, QWORD PTR 24[rsp]
	mov	BYTE PTR 2[rbx], 1
	mov	rdi, r13
	movsd	xmm7, QWORD PTR 32[rsp]
	movsd	xmm3, QWORD PTR 40[rsp]
	movapd	xmm0, xmm5
	movapd	xmm1, xmm6
	mulsd	xmm0, xmm7
	mulsd	xmm1, xmm3
	mulsd	xmm6, xmm7
	mulsd	xmm5, xmm3
	subsd	xmm0, xmm1
	movsd	QWORD PTR 24[rbx], xmm0
	movapd	xmm0, xmm6
	addsd	xmm0, xmm5
	movsd	QWORD PTR 56[rbx], xmm0
	call	fb_StrDelete@PLT
	jmp	.L7229
.L8938:
.L7334:
	movsd	xmm0, QWORD PTR 8[rsp]
	subsd	xmm0, QWORD PTR 32[rsp]
	mov	BYTE PTR 2[rbx], 1
	mov	rdi, r13
	movsd	QWORD PTR 24[rbx], xmm0
	movsd	xmm0, QWORD PTR 24[rsp]
	subsd	xmm0, QWORD PTR 40[rsp]
	movsd	QWORD PTR 56[rbx], xmm0
	call	fb_StrDelete@PLT
	jmp	.L7229
.L8937:
.L7294:
	movsd	xmm0, QWORD PTR 8[rsp]
	addsd	xmm0, QWORD PTR 32[rsp]
	mov	BYTE PTR 2[rbx], 1
	mov	rdi, r13
	movsd	QWORD PTR 24[rbx], xmm0
	movsd	xmm0, QWORD PTR 24[rsp]
	addsd	xmm0, QWORD PTR 40[rsp]
	movsd	QWORD PTR 56[rbx], xmm0
	call	fb_StrDelete@PLT
	jmp	.L7229
.L8933:
.L7265:
	mov	BYTE PTR [rbx], 1
	call	fb_Timer@PLT
.L8909:
	mov	rdi, r13
	movsd	QWORD PTR 24[rbx], xmm0
	call	fb_StrDelete@PLT
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	jmp	.L7229
.L8932:
.L7263:
	mov	BYTE PTR [rbx], 0
	call	fb_Time@PLT
.L8910:
	mov	rdx, rax
	xor	r8d, r8d
	or	rcx, -1
	jmp	.L8908
.L8934:
.L7267:
	mov	BYTE PTR [rbx], 1
	movss	xmm0, DWORD PTR .LC152[rip]
	call	fb_Rnd@PLT
	jmp	.L8909
.L7275:
	xor	r10d, r10d
	xor	r11d, r11d
	xor	eax, eax
	mov	rdi, r14
	lea	rdx, 64[rsp]
	lea	rsi, 56[rsp]
	mov	QWORD PTR 56[rsp], r10
	mov	QWORD PTR 64[rsp], r10
	lea	r12, 72[rsp]
	lea	r15, 80[rsp]
	mov	QWORD PTR 72[rsp], r11
	mov	QWORD PTR 80[rsp], rax
	call	RDECODE_
	test	al, al
	je	.L8944
	movq	xmm0, QWORD PTR 56[rsp]
	pxor	xmm1, xmm1
	mov	BYTE PTR [rbx], 1
	cvtsi2sd	xmm1, QWORD PTR 64[rsp]
	mov	BYTE PTR 3[rbx], 1
	movhps	xmm0, QWORD PTR 64[rsp]
	movups	XMMWORD PTR 8[rbx], xmm0
	pxor	xmm0, xmm0
	cvtsi2sd	xmm0, QWORD PTR 56[rsp]
	divsd	xmm0, xmm1
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7276
.L8931:
.L7261:
	mov	BYTE PTR [rbx], 0
	call	fb_Date@PLT
	jmp	.L8910
.L8929:
.L7257:
	movsd	xmm0, QWORD PTR .LC19[rip]
	pxor	xmm1, xmm1
	mov	BYTE PTR [rbx], 1
	divsd	xmm0, xmm1
	jmp	.L8909
.L8928:
.L7255:
	mov	BYTE PTR [rbx], 1
	xor	r8d, r8d
	mov	ecx, 1
	lea	rdx, .LC23[rip]
	mov	QWORD PTR 24[rbx], 0x000000000
	jmp	.L8908
.L8930:
.L7259:
	pxor	xmm0, xmm0
	mov	BYTE PTR [rbx], 1
	divsd	xmm0, xmm0
	jmp	.L8909
.L8944:
	mov	rdx, r15
	mov	rsi, r12
	mov	rdi, r14
	call	CDECODE_
	test	al, al
	je	.L8945
	movsd	xmm0, QWORD PTR 72[rsp]
	mov	BYTE PTR [rbx], 1
	mov	BYTE PTR 2[rbx], 1
	movsd	QWORD PTR 24[rbx], xmm0
	movsd	xmm0, QWORD PTR 80[rsp]
	movsd	QWORD PTR 56[rbx], xmm0
	jmp	.L7276
.L8942:
	or	rsi, -1
	mov	ecx, 3
	lea	rdx, .LC72[rip]
	mov	rdi, r13
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L7332
.L7343:
	movsd	xmm0, QWORD PTR 8[rsp]
	subsd	xmm0, QWORD PTR 32[rsp]
	mov	BYTE PTR 1[rbx], 1
	mov	eax, 1
	movq	xmm1, QWORD PTR .LC18[rip]
	andpd	xmm0, xmm1
	comisd	xmm0, QWORD PTR .LC179[rip]
	jnb	.L7346
	movsd	xmm0, QWORD PTR 24[rsp]
	subsd	xmm0, QWORD PTR 40[rsp]
	andpd	xmm0, xmm1
	comisd	xmm0, QWORD PTR .LC179[rip]
.L8911:
	setnb	al
.L8912:
	movzx	eax, al
	jmp	.L7346
	.p2align 4,,10
	.p2align 3
.L8927:
.L7253:
	mov	BYTE PTR [rbx], 1
	mov	rax, QWORD PTR .LC484[rip]
	jmp	.L8905
.L8923:
.L7311:
	mov	BYTE PTR [rbx], 1
	mov	r8, QWORD PTR 24[rsp]
	lea	r9, 16[rbx]
	mov	BYTE PTR 3[rbx], 1
	mov	rcx, QWORD PTR 208[rsp]
	mov	rdx, QWORD PTR 144[rsp]
	mov	rsi, QWORD PTR 112[rsp]
	mov	rdi, QWORD PTR 80[rsp]
	call	RDIV_
	jmp	.L7319
.L8922:
.L7309:
	mov	BYTE PTR [rbx], 1
	mov	r8, QWORD PTR 24[rsp]
	lea	r9, 16[rbx]
	mov	BYTE PTR 3[rbx], 1
	mov	rcx, QWORD PTR 208[rsp]
	mov	rdx, QWORD PTR 144[rsp]
	mov	rsi, QWORD PTR 112[rsp]
	mov	rdi, QWORD PTR 80[rsp]
	call	RMUL_
	jmp	.L7319
.L8921:
.L7306:
	mov	BYTE PTR [rbx], 1
	mov	r8, QWORD PTR 24[rsp]
	lea	r9, 16[rbx]
	mov	BYTE PTR 3[rbx], 1
	mov	rcx, QWORD PTR 208[rsp]
	mov	rdx, QWORD PTR 144[rsp]
	mov	rsi, QWORD PTR 112[rsp]
	mov	rdi, QWORD PTR 80[rsp]
	call	RSUB_
	jmp	.L7319
.L7304:
	mov	BYTE PTR [rbx], 1
	mov	r8, QWORD PTR 24[rsp]
	lea	r9, 16[rbx]
	mov	BYTE PTR 3[rbx], 1
	mov	rcx, QWORD PTR 208[rsp]
	mov	rdx, QWORD PTR 144[rsp]
	mov	rsi, QWORD PTR 112[rsp]
	mov	rdi, QWORD PTR 80[rsp]
	call	RADD_
	jmp	.L7319
.L7318:
	movdqa	xmm0, XMMWORD PTR .LC489[rip]
	movups	XMMWORD PTR 8[rbx], xmm0
	jmp	.L7319
.L8924:
	or	rsi, -1
	mov	ecx, 2
	lea	rdx, .LC55[rip]
	mov	rdi, r13
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L8946
.L7315:
	mov	WORD PTR [rbx], 257
	xor	eax, eax
	mov	rcx, QWORD PTR 144[rsp]
	cmp	QWORD PTR 80[rsp], rcx
	jne	.L7346
.L7322:
	mov	rax, QWORD PTR 208[rsp]
	cmp	QWORD PTR 112[rsp], rax
	sete	al
	movzx	eax, al
	jmp	.L7346
.L8941:
.L7340:
	mov	BYTE PTR 2[rbx], 1
	movsd	xmm3, QWORD PTR 40[rsp]
	lea	rdi, 24[rbx]
	lea	rsi, 56[rbx]
	movsd	xmm2, QWORD PTR 32[rsp]
	movsd	xmm1, QWORD PTR 24[rsp]
	movsd	xmm0, QWORD PTR 8[rsp]
	call	CPOW_
	mov	rdi, r13
	call	fb_StrDelete@PLT
	jmp	.L7229
.L8945:
	xor	esi, esi
	mov	rdi, r14
	lea	r12, .LC211[rip]
	call	fb_StrLcase2@PLT
	mov	ecx, 5
	mov	rdx, r12
	or	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	xor	esi, esi
	mov	rdi, r14
	mov	r15d, eax
	call	fb_StrLcase2@PLT
	lea	rdx, .LC212[rip]
	or	rsi, -1
	mov	ecx, 6
	mov	rdi, rax
	call	fb_StrCompare@PLT
	cmp	r15d, 1
	mov	edx, eax
	sbb	eax, eax
	cmp	edx, 1
	sbb	edx, edx
	or	eax, edx
	jne	.L8947
	mov	BYTE PTR [rbx], 1
	or	rsi, -1
	mov	rdi, r14
	call	fb_StrLen@PLT
	test	rax, rax
	jne	.L7282
	pxor	xmm0, xmm0
.L7283:
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7276
.L8946:
	or	rsi, -1
	mov	ecx, 3
	lea	rdx, .LC72[rip]
	mov	rdi, r13
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L8948
.L7321:
	mov	WORD PTR [rbx], 257
	mov	eax, 1
	mov	rcx, QWORD PTR 144[rsp]
	cmp	QWORD PTR 80[rsp], rcx
	jne	.L7346
.L7325:
	mov	rax, QWORD PTR 208[rsp]
	cmp	QWORD PTR 112[rsp], rax
	setne	al
	movzx	eax, al
	jmp	.L7346
.L7282:
	mov	rdi, r14
	call	fb_VAL@PLT
	jmp	.L7283
.L8947:
	mov	WORD PTR [rbx], 257
	xor	esi, esi
	mov	rdi, r14
	call	fb_StrLcase2@PLT
	or	rsi, -1
	mov	ecx, 5
	mov	rdx, r12
	mov	rdi, rax
	call	fb_StrCompare@PLT
	pxor	xmm0, xmm0
	test	eax, eax
	sete	al
	movzx	eax, al
	cvtsi2sd	xmm0, rax
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7276
.L8948:
	or	rsi, -1
	mov	ecx, 2
	lea	rdx, .LC70[rip]
	mov	rdi, r13
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L8949
.L7324:
	mov	WORD PTR [rbx], 257
	pxor	xmm0, xmm0
	pxor	xmm1, xmm1
	pxor	xmm2, xmm2
	cvtsi2sd	xmm1, QWORD PTR 208[rsp]
	cvtsi2sd	xmm0, QWORD PTR 80[rsp]
	cvtsi2sd	xmm2, QWORD PTR 112[rsp]
	mulsd	xmm0, xmm1
	pxor	xmm1, xmm1
	cvtsi2sd	xmm1, QWORD PTR 144[rsp]
	mulsd	xmm1, xmm2
	comisd	xmm1, xmm0
	seta	al
	jmp	.L8912
.L7297:
	mov	QWORD PTR 112[rsp], 1
	jmp	.L7299
.L7296:
	mov	rax, QWORD PTR 8[rbp]
	mov	QWORD PTR 80[rsp], rax
	mov	rax, QWORD PTR 16[rbp]
	mov	QWORD PTR 112[rsp], rax
	jmp	.L7299
.L7301:
	mov	QWORD PTR 208[rsp], 1
	jmp	.L7303
.L7300:
	mov	rax, QWORD PTR 8[r12]
	mov	QWORD PTR 144[rsp], rax
	mov	rax, QWORD PTR 16[r12]
	mov	QWORD PTR 208[rsp], rax
	jmp	.L7303
.L7332:
	mov	ecx, 2
	lea	rdx, .LC66[rip]
	mov	rsi, -1
	mov	rdi, r13
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L8950
.L7347:
	movzx	edx, BYTE PTR 0[rbp]
	or	dl, BYTE PTR [r12]
	jne	.L7350
	mov	BYTE PTR [rbx], 0
.L8704:
	lea	r9, 208[rsp]
	lea	rsi, 32[rbp]
	or	r8, -1
	or	rdx, -1
	mov	rdi, r9
	mov	ecx, 6
	rep stosd
	lea	rcx, 32[r12]
	mov	rdi, r9
	call	fb_StrConcat@PLT
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdi, QWORD PTR 16[rsp]
	mov	rdx, rax
	call	fb_StrAssign@PLT
.L8907:
	mov	rdi, r13
	call	fb_StrDelete@PLT
	jmp	.L7229
.L7904:
	xor	r14d, r14d
	jmp	.L7404
.L8936:
	mov	rdi, QWORD PTR 8[rsp]
	mov	ecx, 7
	lea	rdx, .LC385[rip]
	mov	rsi, -1
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L8951
.L7411:
	mov	BYTE PTR [rbx], 0
	test	rbp, rbp
	je	.L7897
	mov	rax, r12
	neg	rax
	sbb	eax, eax
	test	eax, eax
	je	.L7897
	movsd	xmm0, QWORD PTR 24[r12]
	call	floor@PLT
	lea	rdi, 32[rbp]
	cvttsd2si	rsi, xmm0
	call	STRRIGHT_
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdi, QWORD PTR 16[rsp]
	mov	rdx, rax
	call	fb_StrAssign@PLT
	jmp	.L7897
.L8949:
	or	rsi, -1
	mov	ecx, 2
	lea	rdx, .LC71[rip]
	mov	rdi, r13
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L8952
.L7327:
	mov	WORD PTR [rbx], 257
	pxor	xmm0, xmm0
	pxor	xmm1, xmm1
	pxor	xmm2, xmm2
	cvtsi2sd	xmm0, QWORD PTR 80[rsp]
	cvtsi2sd	xmm1, QWORD PTR 208[rsp]
	cvtsi2sd	xmm2, QWORD PTR 112[rsp]
	mulsd	xmm1, xmm0
	pxor	xmm0, xmm0
	cvtsi2sd	xmm0, QWORD PTR 144[rsp]
	mulsd	xmm0, xmm2
	comisd	xmm1, xmm0
	seta	al
	jmp	.L8912
.L8951:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC384[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L8953
.L7414:
	mov	BYTE PTR [rbx], 0
	test	rbp, rbp
	je	.L7897
	mov	rax, r12
	neg	rax
	sbb	eax, eax
	test	eax, eax
	je	.L7897
	test	r14, r14
	je	.L7905
	movsd	xmm0, QWORD PTR 24[r14]
	call	floor@PLT
	movapd	xmm1, xmm0
.L7417:
	movsd	xmm0, QWORD PTR 24[r12]
	movsd	QWORD PTR 24[rsp], xmm1
	call	floor@PLT
	movsd	xmm1, QWORD PTR 24[rsp]
	lea	rdi, 32[rbp]
	cvttsd2si	rsi, xmm0
	cvttsd2si	rdx, xmm1
	call	STRMID_
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdi, QWORD PTR 16[rsp]
	mov	rdx, rax
	call	fb_StrAssign@PLT
	jmp	.L7897
.L8952:
	or	rsi, -1
	mov	ecx, 3
	lea	rdx, .LC73[rip]
	mov	rdi, r13
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L8954
.L7329:
	mov	WORD PTR [rbx], 257
	pxor	xmm0, xmm0
	pxor	xmm1, xmm1
	pxor	xmm2, xmm2
	cvtsi2sd	xmm1, QWORD PTR 208[rsp]
	cvtsi2sd	xmm0, QWORD PTR 80[rsp]
	cvtsi2sd	xmm2, QWORD PTR 112[rsp]
	mulsd	xmm0, xmm1
	pxor	xmm1, xmm1
	cvtsi2sd	xmm1, QWORD PTR 144[rsp]
	mulsd	xmm1, xmm2
	comisd	xmm1, xmm0
	jmp	.L8911
.L7905:
	movsd	xmm1, QWORD PTR .LC120[rip]
	jmp	.L7417
.L7350:
	mov	esi, 52
	lea	rdi, .LC490[rip]
.L8906:
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	QWORD PTR G_CURRSTMT$[rip], 99999999
	jmp	.L8907
.L8950:
	or	rsi, -1
	mov	ecx, 2
	lea	rdx, .LC42[rip]
	mov	rdi, r13
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L8955
.L7349:
	movzx	edx, BYTE PTR 0[rbp]
	movzx	ecx, BYTE PTR [r12]
	test	dl, cl
	jne	.L7354
	or	dl, cl
	je	.L8704
	mov	esi, 52
	lea	rdi, .LC491[rip]
	jmp	.L8906
.L8953:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 7
	lea	rdx, .LC495[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L8956
.L7416:
	mov	BYTE PTR [rbx], 0
	test	rbp, rbp
	je	.L7897
	mov	rax, r12
	neg	rax
	sbb	eax, eax
	test	eax, eax
	je	.L7897
	movsd	xmm0, QWORD PTR 24[r12]
	call	floor@PLT
	cvttsd2si	r13, xmm0
	test	r13, r13
	jle	.L7420
	sub	r13, 1
.L7420:
	add	rbp, 32
	test	r14, r14
	je	.L8957
	movsd	xmm0, QWORD PTR 24[r14]
	call	floor@PLT
	cvttsd2si	r12, xmm0
	test	r12, r12
	js	.L8958
.L7422:
	mov	rdx, r12
	mov	rsi, r13
	mov	rdi, rbp
	mov	ecx, 1
	call	STRSLICE_
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdi, QWORD PTR 16[rsp]
	mov	rdx, rax
	call	fb_StrAssign@PLT
	jmp	.L7897
.L8956:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 9
	lea	rdx, .LC496[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L8959
.L7419:
	mov	BYTE PTR [rbx], 0
	test	rbp, rbp
	je	.L7897
	mov	rax, r12
	neg	rax
	sbb	eax, eax
	test	eax, eax
	je	.L7897
	mov	rax, r14
	neg	rax
	sbb	eax, eax
	test	eax, eax
	je	.L7897
	lea	rdx, 32[r14]
	lea	rsi, 32[r12]
	lea	rdi, 32[rbp]
	call	STRREPLACE_
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdi, QWORD PTR 16[rsp]
	mov	rdx, rax
	call	fb_StrAssign@PLT
	jmp	.L7897
.L8954:
	or	rsi, -1
	mov	ecx, 3
	lea	rdx, .LC75[rip]
	mov	rdi, r13
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L7331
.L7330:
	mov	WORD PTR [rbx], 257
	pxor	xmm0, xmm0
	pxor	xmm1, xmm1
	pxor	xmm2, xmm2
	cvtsi2sd	xmm0, QWORD PTR 80[rsp]
	cvtsi2sd	xmm1, QWORD PTR 208[rsp]
	cvtsi2sd	xmm2, QWORD PTR 112[rsp]
	mulsd	xmm1, xmm0
	pxor	xmm0, xmm0
	cvtsi2sd	xmm0, QWORD PTR 144[rsp]
	mulsd	xmm0, xmm2
	comisd	xmm1, xmm0
	jmp	.L8911
.L8959:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC497[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L7423
.L7424:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 7
	lea	rdx, .LC498[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L8960
.L7423:
	mov	BYTE PTR [rbx], 0
	test	rbp, rbp
	je	.L7897
	mov	rax, r12
	neg	rax
	sbb	eax, eax
	test	eax, eax
	je	.L7897
	lea	r13, 176[rsp]
	test	r14, r14
	je	.L7429
	add	r14, 32
	or	rsi, -1
	mov	rdi, r14
	call	fb_StrLen@PLT
	test	rax, rax
	jg	.L8961
.L7429:
	xor	r8d, r8d
	mov	ecx, 2
	or	rsi, -1
	mov	rdi, r13
	lea	rdx, .LC27[rip]
	call	fb_StrInit@PLT
.L7428:
	xor	r8d, r8d
	or	rcx, -1
	mov	rdx, r13
	or	rsi, -1
	lea	r14, 208[rsp]
	mov	rdi, r14
	call	fb_StrInit@PLT
	mov	rdi, r13
	call	fb_StrDelete@PLT
	movsd	xmm0, QWORD PTR 24[r12]
	call	floor@PLT
	lea	rdi, 32[rbp]
	mov	rdx, r14
	cvttsd2si	rsi, xmm0
	call	STRWORD_
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdi, QWORD PTR 16[rsp]
	mov	rdx, rax
	call	fb_StrAssign@PLT
	mov	rdi, r14
	call	fb_StrDelete@PLT
	jmp	.L7897
.L8960:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC499[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L8962
.L7426:
	mov	BYTE PTR [rbx], 0
	cmp	QWORD PTR 160[r15], 0
	jle	.L7897
	mov	rax, rbp
	neg	rax
	sbb	eax, eax
	test	eax, eax
	je	.L7897
	mov	rax, QWORD PTR 32[r15]
	cmp	QWORD PTR [rax], 2
	je	.L7432
	lea	rdx, 32[rbp]
.L8892:
.L7433:
	lea	r14, 112[rsp]
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdi, r14
	lea	r13, 176[rsp]
	call	fb_StrInit@PLT
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdi, r13
	mov	rdx, r14
	call	fb_StrInit@PLT
	mov	rdi, r14
	call	fb_StrDelete@PLT
	test	r12, r12
	je	.L8963
	lea	rdx, 32[r12]
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	lea	rbp, 144[rsp]
	mov	rdi, rbp
	call	fb_StrInit@PLT
.L7435:
	xor	r8d, r8d
	or	rcx, -1
	mov	rdx, rbp
	or	rsi, -1
	lea	r12, 208[rsp]
	mov	rdi, r12
	call	fb_StrInit@PLT
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	mov	rsi, r12
	mov	rdi, r13
	call	STRJOIN_
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdi, QWORD PTR 16[rsp]
	mov	rdx, rax
	call	fb_StrAssign@PLT
	mov	rdi, r12
	call	fb_StrDelete@PLT
	mov	rdi, r13
	call	fb_StrDelete@PLT
	jmp	.L7897
.L8961:
	xor	r8d, r8d
	or	rcx, -1
	mov	rdx, r14
	or	rsi, -1
	mov	rdi, r13
	call	fb_StrInit@PLT
	jmp	.L7428
.L8963:
	lea	rbp, 144[rsp]
	xor	r8d, r8d
	mov	ecx, 1
	or	rsi, -1
	lea	rdx, .LC23[rip]
	mov	rdi, rbp
	call	fb_StrInit@PLT
	jmp	.L7435
.L7432:
	lea	rdx, 8[rax]
	jmp	.L8892
.L8962:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 8
	lea	rdx, .LC500[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L8964
.L7431:
	mov	BYTE PTR [rbx], 0
	test	rbp, rbp
	je	.L7897
	mov	rax, r12
	neg	rax
	sbb	eax, eax
	test	eax, eax
	je	.L7897
	cmp	BYTE PTR 0[rbp], 0
	lea	rdx, 32[rbp]
	je	.L8893
	movsd	xmm0, QWORD PTR 24[rbp]
	lea	rdi, 32[r12]
	call	STRFORMAT_
	mov	rdx, rax
.L8893:
.L7439:
	lea	r14, 208[rsp]
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdi, r14
	call	fb_StrInit@PLT
	mov	rdi, QWORD PTR 16[rsp]
	xor	r8d, r8d
	mov	rdx, r14
	or	rcx, -1
	or	rsi, -1
	call	fb_StrAssign@PLT
	mov	rdi, r14
	call	fb_StrDelete@PLT
	jmp	.L7897
.L8964:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC501[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L8965
.L7437:
	mov	BYTE PTR [rbx], 1
	cmp	QWORD PTR 160[r15], 2
	jle	.L7442
	mov	rax, rbp
	neg	rax
	sbb	eax, eax
	test	eax, eax
	je	.L7897
	mov	rax, r12
	neg	rax
	sbb	eax, eax
	test	eax, eax
	je	.L7897
	mov	rax, r14
	neg	rax
	sbb	eax, eax
	test	eax, eax
	je	.L7443
	movsd	xmm0, QWORD PTR 24[rbp]
	call	floor@PLT
	xor	eax, eax
	cvttsd2si	rdi, xmm0
	test	rdi, rdi
	jle	.L7446
	lea	rdx, 32[r14]
	lea	rsi, 32[r12]
	call	fb_StrInstr@PLT
.L7446:
	pxor	xmm0, xmm0
	cvtsi2sd	xmm0, rax
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L7442:
	test	rbp, rbp
	je	.L7897
	mov	rax, r12
	neg	rax
	sbb	eax, eax
	test	eax, eax
	je	.L7897
.L7443:
	lea	rdx, 32[r12]
	lea	rsi, 32[rbp]
	mov	edi, 1
	call	fb_StrInstr@PLT
	pxor	xmm0, xmm0
	cvtsi2sd	xmm0, rax
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L8965:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 7
	lea	rdx, .LC502[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L7440
.L7441:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 9
	lea	rdx, .LC503[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L8966
.L7440:
	test	rbp, rbp
	je	.L7897
	mov	rax, r12
	neg	rax
	sbb	eax, eax
	test	eax, eax
	je	.L7897
	test	r14, r14
	je	.L7907
	movsd	xmm0, QWORD PTR 24[r14]
	call	floor@PLT
.L7449:
	cvttsd2si	rdx, xmm0
	lea	rsi, 32[r12]
	lea	rdi, 32[rbp]
	call	STRRINSTR_
	pxor	xmm0, xmm0
	cvtsi2sd	xmm0, rax
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L8966:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 7
	lea	rdx, .LC504[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L8967
.L7448:
	mov	BYTE PTR [rbx], 0
	test	rbp, rbp
	je	.L7897
	lea	rdi, 32[rbp]
	xor	esi, esi
	call	fb_StrUcase2@PLT
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdi, QWORD PTR 16[rsp]
	mov	rdx, rax
	call	fb_StrAssign@PLT
	jmp	.L7897
.L7907:
	pxor	xmm0, xmm0
	jmp	.L7449
.L8967:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 7
	lea	rdx, .LC505[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L8968
.L7451:
	mov	BYTE PTR [rbx], 0
	test	rbp, rbp
	je	.L7897
	lea	rdi, 32[rbp]
	xor	esi, esi
	call	fb_StrLcase2@PLT
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdi, QWORD PTR 16[rsp]
	mov	rdx, rax
	call	fb_StrAssign@PLT
	jmp	.L7897
.L7354:
	movsd	xmm0, QWORD PTR 24[rbp]
	addsd	xmm0, QWORD PTR 24[r12]
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L8907
.L8958:
	or	rsi, -1
	mov	rdi, rbp
	call	fb_StrLen@PLT
	lea	r12, 1[r12+rax]
	jmp	.L7422
.L8957:
	xor	ecx, ecx
	xor	edx, edx
	mov	rsi, r13
	mov	rdi, rbp
	call	STRSLICE_
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdi, QWORD PTR 16[rsp]
	mov	rdx, rax
	call	fb_StrAssign@PLT
	jmp	.L7897
.L8955:
	or	rsi, -1
	mov	ecx, 2
	lea	rdx, .LC43[rip]
	mov	rdi, r13
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L8969
.L7353:
	movsd	xmm0, QWORD PTR 24[rbp]
	subsd	xmm0, QWORD PTR 24[r12]
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L8907
.L8968:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC506[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L8970
.L7453:
	mov	BYTE PTR [rbx], 0
	test	rbp, rbp
	je	.L7897
	lea	rdi, 32[rbp]
	call	fb_TRIM@PLT
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdi, QWORD PTR 16[rsp]
	mov	rdx, rax
	call	fb_StrAssign@PLT
	jmp	.L7897
.L8969:
	or	rsi, -1
	mov	ecx, 2
	lea	rdx, .LC58[rip]
	mov	rdi, r13
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L8971
.L7358:
	movsd	xmm0, QWORD PTR 24[rbp]
	mulsd	xmm0, QWORD PTR 24[r12]
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L8907
.L8970:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 7
	lea	rdx, .LC507[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L8972
.L7455:
	mov	BYTE PTR [rbx], 0
	test	rbp, rbp
	je	.L7897
	lea	rdi, 32[rbp]
	call	fb_LTRIM@PLT
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdi, QWORD PTR 16[rsp]
	mov	rdx, rax
	call	fb_StrAssign@PLT
	jmp	.L7897
.L8971:
	or	rsi, -1
	mov	ecx, 2
	lea	rdx, .LC21[rip]
	mov	rdi, r13
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L8973
.L7360:
	movsd	xmm1, QWORD PTR 24[r12]
	pxor	xmm0, xmm0
	ucomisd	xmm1, xmm0
	jp	.L7933
	je	.L8890
.L7933:
	movsd	xmm0, QWORD PTR 24[rbp]
	divsd	xmm0, xmm1
.L7363:
.L8890:
.L7351:
.L7402:
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L8907
.L8972:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 7
	lea	rdx, .LC508[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L8974
.L7457:
	mov	BYTE PTR [rbx], 0
	test	rbp, rbp
	je	.L7897
	lea	rdi, 32[rbp]
	call	fb_RTRIM@PLT
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdi, QWORD PTR 16[rsp]
	mov	rdx, rax
	call	fb_StrAssign@PLT
	jmp	.L7897
.L8973:
	or	rsi, -1
	mov	ecx, 2
	lea	rdx, .LC64[rip]
	mov	rdi, r13
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L8975
.L7362:
	movsd	xmm0, QWORD PTR 24[rbp]
	movsd	xmm1, QWORD PTR 24[r12]
	call	pow@PLT
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L8907
.L8974:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC509[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L8976
.L7459:
	mov	BYTE PTR [rbx], 0
	test	rbp, rbp
	je	.L7897
	movsd	xmm0, QWORD PTR 24[rbp]
	call	floor@PLT
	cvttsd2si	rsi, xmm0
	mov	rax, rsi
	sar	rax, 63
	mov	rdx, rax
	xor	eax, eax
	cmp	rsi, 255
	setg	al
	neg	eax
	or	edx, eax
	jne	.L7462
	mov	edi, 1
	xor	eax, eax
	call	fb_CHR@PLT
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdi, QWORD PTR 16[rsp]
	mov	rdx, rax
	call	fb_StrAssign@PLT
	jmp	.L7897
.L8975:
	or	rsi, -1
	mov	ecx, 2
	lea	rdx, .LC22[rip]
	mov	rdi, r13
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L8977
.L7366:
	movsd	xmm0, QWORD PTR 24[r12]
	call	nearbyint@PLT
	cvttsd2si	r12d, xmm0
	test	r12d, r12d
	je	.L7369
	movsd	xmm0, QWORD PTR 24[rbp]
	call	nearbyint@PLT
	cvttsd2si	eax, xmm0
	pxor	xmm0, xmm0
	cdq
	idiv	r12d
	cvtsi2sd	xmm0, eax
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L8907
.L7462:
	mov	esi, 38
	lea	rdi, .LC511[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	jmp	.L7897
.L8976:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 4
	lea	rdx, .LC510[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L8978
.L7461:
	test	rbp, rbp
	je	.L7897
	add	rbp, 32
	or	rsi, -1
	mov	rdi, rbp
	call	fb_StrLen@PLT
	test	rax, rax
	je	.L7465
	mov	esi, 1
	mov	rdi, rbp
	call	fb_ASC@PLT
	pxor	xmm0, xmm0
	mov	eax, eax
	cvtsi2sd	xmm0, rax
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L7369:
	mov	esi, 21
	lea	rdi, .LC492[rip]
.L8891:
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	QWORD PTR 24[rbx], 0x000000000
	jmp	.L8907
.L8977:
	or	rsi, -1
	mov	ecx, 4
	lea	rdx, .LC217[rip]
	mov	rdi, r13
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L8979
.L7368:
	movsd	xmm0, QWORD PTR 24[r12]
	call	nearbyint@PLT
	cvttsd2si	r12d, xmm0
	test	r12d, r12d
	je	.L7372
	movsd	xmm0, QWORD PTR 24[rbp]
	call	nearbyint@PLT
	cvttsd2si	eax, xmm0
	pxor	xmm0, xmm0
	cdq
	idiv	r12d
	cvtsi2sd	xmm0, edx
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L8907
.L7465:
	mov	esi, 43
	lea	rdi, .LC513[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	jmp	.L7897
.L8978:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 4
	lea	rdx, .LC512[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L8980
.L7463:
	test	rbp, rbp
	je	.L7897
	cmp	BYTE PTR 0[rbp], 0
	je	.L8981
	movsd	xmm0, QWORD PTR 24[rbp]
.L7471:
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L7372:
	mov	esi, 23
	lea	rdi, .LC493[rip]
	jmp	.L8891
.L8979:
	or	rsi, -1
	mov	ecx, 2
	lea	rdx, .LC70[rip]
	mov	rdi, r13
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L8982
.L7371:
	mov	BYTE PTR 1[rbx], 1
	xor	eax, eax
	movsd	xmm0, QWORD PTR 24[r12]
	comisd	xmm0, QWORD PTR 24[rbp]
	pxor	xmm0, xmm0
	seta	al
	cvtsi2sd	xmm0, rax
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L8907
.L8981:
	lea	rdi, 32[rbp]
	call	fb_VAL@PLT
	jmp	.L7471
.L8980:
.L7464:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC514[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L7463
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC515[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L8983
.L7469:
	mov	BYTE PTR [rbx], 0
	test	rbp, rbp
	je	.L7897
	movsd	xmm0, QWORD PTR 24[rbp]
	call	fb_DoubleToStr@PLT
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdi, QWORD PTR 16[rsp]
	mov	rdx, rax
	call	fb_StrAssign@PLT
	jmp	.L7897
.L8982:
	or	rsi, -1
	mov	ecx, 2
	lea	rdx, .LC71[rip]
	mov	rdi, r13
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L8984
.L7374:
	mov	BYTE PTR 1[rbx], 1
	xor	eax, eax
	movsd	xmm0, QWORD PTR 24[rbp]
	comisd	xmm0, QWORD PTR 24[r12]
	pxor	xmm0, xmm0
	seta	al
	cvtsi2sd	xmm0, rax
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L8907
.L8983:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 8
	lea	rdx, .LC516[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L8985
.L7473:
	mov	BYTE PTR [rbx], 0
	test	rbp, rbp
	je	.L7897
	mov	rcx, r12
	neg	rcx
	sbb	edx, edx
	test	edx, edx
	je	.L7897
	lea	r13, 176[rsp]
	mov	ecx, 6
	mov	rdi, r13
	rep stosd
	cmp	BYTE PTR [r12], 0
	je	.L8986
	movsd	xmm0, QWORD PTR 24[r12]
	call	floor@PLT
	cvttsd2si	rsi, xmm0
	cmp	rsi, 255
	jbe	.L7478
	lea	r14, 208[rsp]
	xor	r8d, r8d
	mov	ecx, 1
	or	rsi, -1
	lea	rdx, .LC23[rip]
	mov	rdi, r14
	call	fb_StrInit@PLT
.L7479:
	mov	rdi, r13
	xor	r8d, r8d
	or	rcx, -1
	mov	rdx, r14
	or	rsi, -1
	call	fb_StrAssign@PLT
	mov	rdi, r14
	call	fb_StrDelete@PLT
.L7477:
	movsd	xmm0, QWORD PTR 24[rbp]
	call	floor@PLT
	mov	rsi, r13
	cvttsd2si	rdi, xmm0
	call	STRREPEAT_
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdi, QWORD PTR 16[rsp]
	mov	rdx, rax
	call	fb_StrAssign@PLT
	mov	rdi, r13
	call	fb_StrDelete@PLT
	jmp	.L7897
.L8984:
	or	rsi, -1
	mov	ecx, 3
	lea	rdx, .LC73[rip]
	mov	rdi, r13
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L8987
.L7376:
	mov	BYTE PTR 1[rbx], 1
	xor	eax, eax
	movsd	xmm0, QWORD PTR 24[r12]
	comisd	xmm0, QWORD PTR 24[rbp]
	pxor	xmm0, xmm0
	setnb	al
	cvtsi2sd	xmm0, rax
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L8907
.L7478:
	mov	edi, 1
	xor	eax, eax
	lea	r14, 208[rsp]
	call	fb_CHR@PLT
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdx, rax
	mov	rdi, r14
	call	fb_StrInit@PLT
	jmp	.L7479
.L8987:
	or	rsi, -1
	mov	ecx, 3
	lea	rdx, .LC75[rip]
	mov	rdi, r13
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L8988
.L7378:
	mov	BYTE PTR 1[rbx], 1
	xor	eax, eax
	movsd	xmm0, QWORD PTR 24[rbp]
	comisd	xmm0, QWORD PTR 24[r12]
	pxor	xmm0, xmm0
	setnb	al
	cvtsi2sd	xmm0, rax
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L8907
.L8986:
	lea	rdx, 32[r12]
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdi, r13
	call	fb_StrAssign@PLT
	jmp	.L7477
.L8985:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 7
	lea	rdx, .LC517[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L8989
.L7474:
	mov	BYTE PTR [rbx], 0
	test	rbp, rbp
	je	.L7897
	movsd	xmm0, QWORD PTR 24[rbp]
	call	floor@PLT
	cvttsd2si	rdi, xmm0
	test	rdi, rdi
	jle	.L8990
	call	fb_SPACE@PLT
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	lea	r14, 208[rsp]
	mov	rdx, rax
	mov	rdi, r14
	call	fb_StrInit@PLT
.L7483:
	mov	rdi, QWORD PTR 16[rsp]
	xor	r8d, r8d
	or	rcx, -1
	mov	rdx, r14
	or	rsi, -1
	call	fb_StrAssign@PLT
	mov	rdi, r14
	call	fb_StrDelete@PLT
	jmp	.L7897
.L8988:
	or	rsi, -1
	mov	ecx, 3
	lea	rdx, .LC72[rip]
	mov	rdi, r13
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L8991
.L7380:
	mov	BYTE PTR 1[rbx], 1
	movzx	eax, BYTE PTR 0[rbp]
	and	al, BYTE PTR [r12]
	je	.L8992
	movsd	xmm0, QWORD PTR 24[rbp]
	xor	eax, eax
	ucomisd	xmm0, QWORD PTR 24[r12]
	pxor	xmm0, xmm0
	mov	edx, 1
	setp	al
	cmovne	rax, rdx
	cvtsi2sd	xmm0, rax
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L8907
.L8990:
	lea	r14, 208[rsp]
	xor	r8d, r8d
	mov	ecx, 1
	or	rsi, -1
	lea	rdx, .LC23[rip]
	mov	rdi, r14
	call	fb_StrInit@PLT
	jmp	.L7483
.L8989:
.L7475:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC518[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L7474
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC519[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L8993
.L7480:
	mov	BYTE PTR [rbx], 0
	test	rbp, rbp
	je	.L7897
	movsd	xmm0, QWORD PTR 24[rbp]
	call	nearbyint@PLT
	cvttsd2si	rbp, xmm0
	test	r12, r12
	je	.L7486
	movsd	xmm0, QWORD PTR 24[r12]
	call	floor@PLT
	pxor	xmm1, xmm1
	comisd	xmm0, xmm1
	ja	.L7487
.L7486:
	mov	rdi, rbp
	call	fb_BIN_l@PLT
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdi, QWORD PTR 16[rsp]
	mov	rdx, rax
	call	fb_StrAssign@PLT
	jmp	.L7897
.L8993:
.L7481:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 4
	lea	rdx, .LC520[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L7480
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC521[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L8994
.L7484:
	mov	BYTE PTR [rbx], 0
	test	rbp, rbp
	je	.L7897
	movsd	xmm0, QWORD PTR 24[rbp]
	call	nearbyint@PLT
	cvttsd2si	rbp, xmm0
	test	r12, r12
	je	.L7490
	movsd	xmm0, QWORD PTR 24[r12]
	call	floor@PLT
	pxor	xmm1, xmm1
	comisd	xmm0, xmm1
	ja	.L7491
.L7490:
	mov	rdi, rbp
	call	fb_HEX_l@PLT
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdi, QWORD PTR 16[rsp]
	mov	rdx, rax
	call	fb_StrAssign@PLT
	jmp	.L7897
.L8994:
.L7485:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 4
	lea	rdx, .LC522[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L7484
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC523[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L8995
.L7488:
	mov	BYTE PTR [rbx], 0
	test	rbp, rbp
	je	.L7897
	movsd	xmm0, QWORD PTR 24[rbp]
	call	nearbyint@PLT
	cvttsd2si	rbp, xmm0
	test	r12, r12
	je	.L7494
	movsd	xmm0, QWORD PTR 24[r12]
	call	floor@PLT
	pxor	xmm1, xmm1
	comisd	xmm0, xmm1
	ja	.L7495
.L7494:
	mov	rdi, rbp
	call	fb_OCT_l@PLT
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdi, QWORD PTR 16[rsp]
	mov	rdx, rax
	call	fb_StrAssign@PLT
	jmp	.L7897
.L8995:
.L7489:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 4
	lea	rdx, .LC524[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L7488
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC525[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L8996
.L7493:
	mov	BYTE PTR [rbx], 0
	test	rbp, rbp
	je	.L7897
	mov	rax, r12
	neg	rax
	sbb	eax, eax
	test	eax, eax
	je	.L7897
	test	r14, r14
	je	.L7908
	movsd	xmm0, QWORD PTR 24[r14]
	call	floor@PLT
	movapd	xmm1, xmm0
.L7498:
	movsd	xmm0, QWORD PTR 24[r12]
	movsd	QWORD PTR 24[rsp], xmm1
	call	floor@PLT
	movsd	xmm1, QWORD PTR 24[rsp]
	cvttsd2si	rdi, xmm0
	movsd	xmm0, QWORD PTR 24[rbp]
	cvttsd2si	rsi, xmm1
	call	STRTOBASE_
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdi, QWORD PTR 16[rsp]
	mov	rdx, rax
	call	fb_StrAssign@PLT
	jmp	.L7897
.L7495:
	cvttsd2si	esi, xmm0
	mov	rdi, rbp
	call	fb_OCTEx_l@PLT
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdi, QWORD PTR 16[rsp]
	mov	rdx, rax
	call	fb_StrAssign@PLT
	jmp	.L7897
.L7908:
	pxor	xmm1, xmm1
	jmp	.L7498
.L8996:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 4
	lea	rdx, .LC488[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L8997
.L7497:
	test	rbp, rbp
	je	.L7501
	movsd	xmm0, QWORD PTR 24[rbp]
	pxor	xmm1, xmm1
	comisd	xmm1, xmm0
	jbe	.L7501
	xor	edi, edi
	call	fb_Randomize@PLT
.L7501:
	movss	xmm0, DWORD PTR .LC152[rip]
	call	fb_Rnd@PLT
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L8997:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 4
	lea	rdx, .LC526[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L8998
.L7500:
	test	rbp, rbp
	je	.L7897
	movsd	xmm0, QWORD PTR 24[rbp]
	andpd	xmm0, XMMWORD PTR .LC18[rip]
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L8992:
	or	rcx, -1
	or	rsi, -1
	lea	rdx, 32[r12]
	lea	rdi, 32[rbp]
	call	fb_StrCompare@PLT
	pxor	xmm0, xmm0
	test	eax, eax
	setne	al
	movzx	eax, al
	cvtsi2sd	xmm0, rax
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L8907
.L7487:
	cvttsd2si	esi, xmm0
	mov	rdi, rbp
	call	fb_BINEx_l@PLT
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdi, QWORD PTR 16[rsp]
	mov	rdx, rax
	call	fb_StrAssign@PLT
	jmp	.L7897
.L7491:
	cvttsd2si	esi, xmm0
	mov	rdi, rbp
	call	fb_HEXEx_l@PLT
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdi, QWORD PTR 16[rsp]
	mov	rdx, rax
	call	fb_StrAssign@PLT
	jmp	.L7897
.L8991:
	or	rsi, -1
	mov	ecx, 2
	lea	rdx, .LC55[rip]
	mov	rdi, r13
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L8999
.L7382:
	mov	BYTE PTR 1[rbx], 1
	movzx	eax, BYTE PTR 0[rbp]
	and	al, BYTE PTR [r12]
	je	.L9000
	movsd	xmm0, QWORD PTR 24[rbp]
	xor	eax, eax
	ucomisd	xmm0, QWORD PTR 24[r12]
	pxor	xmm0, xmm0
	mov	edx, 0
	setnp	al
	cmovne	rax, rdx
	cvtsi2sd	xmm0, rax
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L8907
.L8998:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 4
	lea	rdx, .LC527[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9001
.L7503:
	test	rbp, rbp
	je	.L7897
	movsd	xmm0, QWORD PTR 24[rbp]
	call	fb_SGNDouble@PLT
	pxor	xmm0, xmm0
	cvtsi2sd	xmm0, eax
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9000:
	or	rcx, -1
	or	rsi, -1
	lea	rdx, 32[r12]
	lea	rdi, 32[rbp]
	call	fb_StrCompare@PLT
	pxor	xmm0, xmm0
	test	eax, eax
	sete	al
	movzx	eax, al
	cvtsi2sd	xmm0, rax
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L8907
.L8999:
	or	rsi, -1
	mov	ecx, 4
	lea	rdx, .LC213[rip]
	mov	rdi, r13
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9002
.L7385:
	cmp	BYTE PTR 0[rbp], 0
	je	.L9003
	xor	eax, eax
	pxor	xmm0, xmm0
	mov	edx, 1
	ucomisd	xmm0, QWORD PTR 24[rbp]
	setp	al
	cmovne	eax, edx
	neg	eax
	movsx	rbp, eax
.L7390:
	cmp	BYTE PTR [r12], 0
	je	.L9004
	xor	eax, eax
	pxor	xmm0, xmm0
	mov	edx, 1
	ucomisd	xmm0, QWORD PTR 24[r12]
	setp	al
	cmovne	eax, edx
	neg	eax
	cdqe
.L7392:
	test	rax, rax
	pxor	xmm0, xmm0
	mov	BYTE PTR 1[rbx], 1
	sete	al
	test	rbp, rbp
	sete	dl
	or	eax, edx
	xor	eax, 1
	movzx	eax, al
	cvtsi2sd	xmm0, rax
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L8907
.L9001:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 4
	lea	rdx, .LC528[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9005
.L7504:
	test	rbp, rbp
	je	.L7897
	movsd	xmm0, QWORD PTR 24[rbp]
	call	MATHSQRT_
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9004:
	lea	rdi, 32[r12]
	call	fb_TRIM@PLT
	or	rsi, -1
	mov	rdi, rax
	call	fb_StrLen@PLT
	test	rax, rax
	setg	al
	movzx	eax, al
	neg	eax
	cdqe
	jmp	.L7392
.L9005:
.L7505:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC529[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L7504
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 4
	lea	rdx, .LC530[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9006
.L7506:
	test	rbp, rbp
	je	.L7897
	movsd	xmm0, QWORD PTR 24[rbp]
	call	floor@PLT
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9003:
	lea	rdi, 32[rbp]
	call	fb_TRIM@PLT
	or	rsi, -1
	mov	rdi, rax
	call	fb_StrLen@PLT
	test	rax, rax
	setg	al
	movzx	eax, al
	neg	eax
	movsx	rbp, eax
	jmp	.L7390
.L9002:
	or	rsi, -1
	mov	ecx, 3
	lea	rdx, .LC214[rip]
	mov	rdi, r13
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9007
.L7388:
	cmp	BYTE PTR 0[rbp], 0
	je	.L9008
	pxor	xmm0, xmm0
	ucomisd	xmm0, QWORD PTR 24[rbp]
	mov	eax, 1
	setp	bpl
	movzx	ebp, bpl
	cmovne	ebp, eax
	neg	ebp
	movsx	rbp, ebp
.L7395:
	cmp	BYTE PTR [r12], 0
	je	.L9009
	xor	eax, eax
	pxor	xmm0, xmm0
	mov	edx, 1
	ucomisd	xmm0, QWORD PTR 24[r12]
	setp	al
	cmovne	eax, edx
	neg	eax
	cdqe
.L7397:
	or	rax, rbp
	pxor	xmm0, xmm0
	mov	BYTE PTR 1[rbx], 1
	setne	al
	movzx	eax, al
	cvtsi2sd	xmm0, rax
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L8907
.L9006:
.L7507:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC531[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L7506
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC532[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9010
.L7509:
	test	rbp, rbp
	je	.L7897
	movsd	xmm1, QWORD PTR 24[rbp]
	movapd	xmm0, xmm1
	movsd	QWORD PTR 16[rsp], xmm1
	call	floor@PLT
	movsd	xmm1, QWORD PTR 16[rsp]
	comisd	xmm1, xmm0
	jbe	.L7512
	addsd	xmm0, QWORD PTR .LC19[rip]
.L7512:
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9010:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 4
	lea	rdx, .LC533[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9011
.L7511:
	test	rbp, rbp
	je	.L7897
	movsd	xmm0, QWORD PTR 24[rbp]
	call	fb_FIXDouble@PLT
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9009:
	lea	rdi, 32[r12]
	call	fb_TRIM@PLT
	or	rsi, -1
	mov	rdi, rax
	call	fb_StrLen@PLT
	test	rax, rax
	setg	al
	movzx	eax, al
	neg	eax
	cdqe
	jmp	.L7397
.L9011:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC534[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9012
.L7515:
	test	rbp, rbp
	je	.L7897
	movsd	xmm1, QWORD PTR 24[rbp]
	movapd	xmm0, xmm1
	movsd	QWORD PTR 16[rsp], xmm1
	call	fb_FIXDouble@PLT
	movsd	xmm1, QWORD PTR 16[rsp]
	subsd	xmm1, xmm0
	movsd	QWORD PTR 24[rbx], xmm1
	jmp	.L7897
.L9008:
	lea	rdi, 32[rbp]
	xor	ebp, ebp
	call	fb_TRIM@PLT
	or	rsi, -1
	mov	rdi, rax
	call	fb_StrLen@PLT
	test	rax, rax
	setg	bpl
	neg	ebp
	movsx	rbp, ebp
	jmp	.L7395
.L9007:
	or	rsi, -1
	mov	ecx, 4
	lea	rdx, .LC215[rip]
	mov	rdi, r13
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L8907
.L7393:
	cmp	BYTE PTR 0[rbp], 0
	je	.L9013
	xor	eax, eax
	pxor	xmm0, xmm0
	mov	edx, 1
	ucomisd	xmm0, QWORD PTR 24[rbp]
	setp	al
	cmovne	eax, edx
	neg	eax
	cdqe
.L7399:
	test	rax, rax
	setne	bpl
	cmp	BYTE PTR [r12], 0
	je	.L9014
	xor	eax, eax
	pxor	xmm0, xmm0
	mov	edx, 1
	ucomisd	xmm0, QWORD PTR 24[r12]
	setp	al
	cmovne	eax, edx
	neg	eax
	cdqe
.L7401:
	test	rax, rax
	pxor	xmm0, xmm0
	mov	BYTE PTR 1[rbx], 1
	setne	al
	xor	eax, ebp
	movzx	eax, al
	cvtsi2sd	xmm0, rax
	jmp	.L8890
.L9012:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 10
	lea	rdx, .LC535[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9015
.L7517:
	test	rbp, rbp
	je	.L7897
	mov	rax, r12
	neg	rax
	sbb	eax, eax
	test	eax, eax
	je	.L7897
	movsd	xmm0, QWORD PTR 24[rbp]
	movsd	xmm1, QWORD PTR 24[r12]
	call	MATHREMAINDER_
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9014:
	or	rsi, -1
	lea	rdi, 32[r12]
	call	fb_StrLen@PLT
	test	rax, rax
	setg	al
	movzx	eax, al
	neg	eax
	cdqe
	jmp	.L7401
.L9013:
	or	rsi, -1
	lea	rdi, 32[rbp]
	call	fb_StrLen@PLT
	test	rax, rax
	setg	al
	movzx	eax, al
	neg	eax
	cdqe
	jmp	.L7399
.L9015:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC536[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9016
.L7519:
	test	rbp, rbp
	je	.L7897
	test	r12, r12
	je	.L7909
	movsd	xmm0, QWORD PTR 24[r12]
	call	floor@PLT
.L7522:
	cvttsd2si	rdi, xmm0
	movsd	xmm0, QWORD PTR 24[rbp]
	call	MATHROUND_
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9016:
	lea	r13, .LC537[rip]
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 4
	mov	rdx, r13
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9017
.L7520:
	mov	r14, QWORD PTR 160[r15]
	cmp	r14, 1
	je	.L9018
	test	r14, r14
	jg	.L7526
.L7528:
	pxor	xmm0, xmm0
.L7536:
.L7547:
.L7548:
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L7909:
	pxor	xmm0, xmm0
	jmp	.L7522
.L7526:
	mov	rdi, QWORD PTR 32[r15]
	mov	ebp, 1
	call	EVALUATE
	movsd	xmm0, QWORD PTR 24[rax]
	mov	rax, QWORD PTR 160[r15]
	lea	r12, -1[rax]
.L7539:
	cmp	rbp, r12
	jg	.L7548
	mov	rdi, QWORD PTR 32[r15+rbp*8]
	movsd	QWORD PTR 24[rsp], xmm0
	call	EVALUATE
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	rdx, r13
	movsd	xmm1, QWORD PTR 24[rax]
	mov	ecx, 4
	movsd	QWORD PTR 16[rsp], xmm1
	call	fb_StrCompare@PLT
	movsd	xmm1, QWORD PTR 16[rsp]
	movsd	xmm0, QWORD PTR 24[rsp]
	test	eax, eax
	je	.L9019
	maxsd	xmm1, xmm0
	movapd	xmm0, xmm1
.L7540:
.L7543:
.L7544:
	add	rbp, 1
	jmp	.L7539
.L9018:
	cmp	BYTE PTR 0[rbp], 0
	sete	al
	xor	edx, edx
	test	rbp, rbp
	setne	dl
	test	edx, eax
	je	.L7526
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	lea	rsi, 32[rbp]
	call	ARRAYFIND_
	mov	rbp, rax
	mov	rax, QWORD PTR 48[rax]
	mov	rdx, QWORD PTR 40[rbp]
	cmp	BYTE PTR 24[rbp], 0
	sete	cl
	xor	esi, esi
	cmp	rax, rdx
	setge	sil
	test	esi, ecx
	je	.L7528
	add	rax, 1
	mov	r12d, 1
	sub	rax, rdx
	cmp	QWORD PTR 32[rbp], 2
	jne	.L7529
	mov	rcx, QWORD PTR 64[rbp]
	lea	r12, 1[rcx]
	sub	r12, QWORD PTR 56[rbp]
.L7529:
	imul	r12, rax
	test	r12, r12
	jle	.L7528
	mov	rax, QWORD PTR 72[rbp]
	movsd	xmm0, QWORD PTR [rax]
.L7530:
	cmp	r14, r12
	je	.L7548
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 4
	mov	rdx, r13
	movsd	QWORD PTR 16[rsp], xmm0
	call	fb_StrCompare@PLT
	movsd	xmm0, QWORD PTR 16[rsp]
	test	eax, eax
	je	.L9020
	mov	rax, QWORD PTR 72[rbp]
	movsd	xmm1, QWORD PTR [rax+r14*8]
	maxsd	xmm1, xmm0
	movapd	xmm0, xmm1
.L7531:
.L7534:
.L7535:
	add	r14, 1
	jmp	.L7530
.L9017:
.L7521:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 4
	lea	rdx, .LC538[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L7520
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 4
	lea	rdx, .LC539[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9021
.L7524:
	test	rbp, rbp
	je	.L7897
	movsd	xmm0, QWORD PTR 24[rbp]
	call	sin@PLT
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9019:
	minsd	xmm1, xmm0
	movapd	xmm0, xmm1
	jmp	.L7544
.L9020:
	mov	rax, QWORD PTR 72[rbp]
	movsd	xmm1, QWORD PTR [rax+r14*8]
	minsd	xmm1, xmm0
	movapd	xmm0, xmm1
	jmp	.L7535
.L9021:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 4
	lea	rdx, .LC540[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9022
.L7550:
	test	rbp, rbp
	je	.L7897
	movsd	xmm0, QWORD PTR 24[rbp]
	call	cos@PLT
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9022:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 4
	lea	rdx, .LC541[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9023
.L7552:
	test	rbp, rbp
	je	.L7897
	movsd	xmm0, QWORD PTR 24[rbp]
	call	tan@PLT
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9023:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC542[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9024
.L7554:
	test	rbp, rbp
	je	.L7897
	movsd	xmm0, QWORD PTR 24[rbp]
	call	MATHASIN_
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9024:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC543[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9025
.L7556:
	test	rbp, rbp
	je	.L7897
	movsd	xmm0, QWORD PTR 24[rbp]
	call	MATHACOS_
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9025:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 4
	lea	rdx, .LC544[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9026
.L7557:
	test	rbp, rbp
	je	.L7897
	movsd	xmm0, QWORD PTR 24[rbp]
	call	atan@PLT
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9026:
.L7558:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC545[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L7557
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC546[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9027
.L7560:
	test	rbp, rbp
	je	.L7897
	mov	rax, r12
	neg	rax
	sbb	eax, eax
	test	eax, eax
	je	.L7897
	movsd	xmm0, QWORD PTR 24[rbp]
	movsd	xmm1, QWORD PTR 24[r12]
	call	atan2@PLT
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9027:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 4
	lea	rdx, .LC547[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9028
.L7562:
	test	rbp, rbp
	je	.L7897
	movsd	xmm0, QWORD PTR 24[rbp]
	call	exp@PLT
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9028:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC548[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9029
.L7564:
	test	rbp, rbp
	je	.L7897
	movsd	xmm0, QWORD PTR 24[rbp]
	call	MATHLOG10_
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9029:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 4
	lea	rdx, .LC549[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9030
.L7565:
	test	rbp, rbp
	je	.L7897
	movsd	xmm0, QWORD PTR 24[rbp]
	test	r12, r12
	je	.L9031
	movsd	xmm1, QWORD PTR 24[r12]
	mov	edi, 1
	call	MATHLOG_
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9030:
.L7566:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 3
	lea	rdx, .LC550[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L7565
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC551[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9032
.L7568:
	test	rbp, rbp
	je	.L7897
	movsd	xmm1, QWORD PTR 24[rbp]
	movapd	xmm0, xmm1
	movsd	QWORD PTR 16[rsp], xmm1
	call	exp@PLT
	movsd	xmm1, QWORD PTR 16[rsp]
	xorpd	xmm1, XMMWORD PTR .LC142[rip]
	movq	rbp, xmm0
	movapd	xmm0, xmm1
	call	exp@PLT
	movapd	xmm1, xmm0
	movq	xmm0, rbp
	subsd	xmm0, xmm1
	mulsd	xmm0, QWORD PTR .LC114[rip]
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9031:
	xor	edi, edi
	pxor	xmm1, xmm1
	call	MATHLOG_
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9032:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC552[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9033
.L7571:
	test	rbp, rbp
	je	.L7897
	movsd	xmm1, QWORD PTR 24[rbp]
	movapd	xmm0, xmm1
	movsd	QWORD PTR 24[rsp], xmm1
	call	exp@PLT
	movsd	xmm1, QWORD PTR 24[rsp]
	xorpd	xmm1, XMMWORD PTR .LC142[rip]
	movsd	QWORD PTR 16[rsp], xmm0
	movapd	xmm0, xmm1
	call	exp@PLT
	addsd	xmm0, QWORD PTR 16[rsp]
	mulsd	xmm0, QWORD PTR .LC114[rip]
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9033:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC553[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9034
.L7573:
	test	rbp, rbp
	je	.L7897
	movsd	xmm0, QWORD PTR 24[rbp]
	comisd	xmm0, QWORD PTR .LC127[rip]
	ja	.L7911
	movsd	xmm1, QWORD PTR .LC128[rip]
	comisd	xmm1, xmm0
	ja	.L7912
	addsd	xmm0, xmm0
	call	exp@PLT
	movsd	xmm2, QWORD PTR .LC19[rip]
	movapd	xmm1, xmm0
	subsd	xmm1, xmm2
	addsd	xmm0, xmm2
	divsd	xmm1, xmm0
.L7576:
	movsd	QWORD PTR 24[rbx], xmm1
	jmp	.L7897
.L9034:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC554[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9035
.L7575:
	test	rbp, rbp
	je	.L7897
.L7579:
	movsd	xmm0, QWORD PTR 24[rbp]
	mov	eax, 0x000000000
	ucomisd	xmm0, xmm0
	cmovp	rax, QWORD PTR .LC19[rip]
	mov	QWORD PTR 24[rbx], rax
	jmp	.L7897
.L7912:
	movsd	xmm1, QWORD PTR .LC120[rip]
	jmp	.L7576
.L7911:
	movsd	xmm1, QWORD PTR .LC19[rip]
	jmp	.L7576
.L9035:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC555[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9036
.L7578:
	test	rbp, rbp
	je	.L7897
	movsd	xmm0, QWORD PTR 24[rbp]
	call	MATHISINF_
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9036:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC485[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L9037
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC486[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L9038
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC487[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L9039
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 7
	lea	rdx, .LC556[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9040
.L7588:
	cmp	QWORD PTR 160[r15], 0
	jle	.L7897
	mov	rax, rbp
	neg	rax
	sbb	eax, eax
	test	eax, eax
	je	.L7897
	mov	rax, QWORD PTR 32[r15]
	cmp	QWORD PTR [rax], 2
	je	.L7591
	lea	rdx, 32[rbp]
.L8894:
.L7592:
	lea	r13, 176[rsp]
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdi, r13
	lea	r14, 208[rsp]
	call	fb_StrInit@PLT
	xor	r8d, r8d
	or	rcx, -1
	mov	rdx, r13
	or	rsi, -1
	mov	rdi, r14
	call	fb_StrInit@PLT
	mov	rdi, r13
	call	fb_StrDelete@PLT
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	rsi, r14
	call	ARRAYFIND_
	mov	rbp, rax
	test	rax, rax
	je	.L9041
	test	r12, r12
	je	.L7595
	movsd	xmm0, QWORD PTR 24[r12]
	call	floor@PLT
	cvttsd2si	r12, xmm0
	cmp	r12, 1
	je	.L7595
	cmp	QWORD PTR 32[rbp], 2
	sete	al
	xor	edx, edx
	cmp	r12, 2
	sete	dl
	test	edx, eax
	je	.L9042
	pxor	xmm0, xmm0
	cvtsi2sd	xmm0, QWORD PTR 64[rbp]
	movsd	QWORD PTR 24[rbx], xmm0
.L7594:
	mov	rdi, r14
	call	fb_StrDelete@PLT
	jmp	.L7897
.L9037:
.L7582:
	mov	BYTE PTR [rbx], 0
	call	fb_Date@PLT
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdi, QWORD PTR 16[rsp]
	mov	rdx, rax
	call	fb_StrAssign@PLT
	jmp	.L7897
.L9042:
	mov	esi, 29
	lea	rdi, .LC559[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	edx, 1
	mov	rsi, r12
	xor	edi, edi
	call	fb_PrintLongint@PLT
	jmp	.L7594
.L7595:
	pxor	xmm0, xmm0
	cvtsi2sd	xmm0, QWORD PTR 48[rbp]
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7594
.L9041:
	mov	esi, 27
	lea	rdi, .LC558[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	edx, 1
	mov	rsi, r14
	xor	edi, edi
	call	fb_PrintString@PLT
	jmp	.L7594
.L7591:
	lea	rdx, 8[rax]
	jmp	.L8894
.L9040:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 7
	lea	rdx, .LC557[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9043
.L7590:
	cmp	QWORD PTR 160[r15], 0
	jle	.L7897
	mov	rax, rbp
	neg	rax
	sbb	eax, eax
	test	eax, eax
	je	.L7897
	mov	rax, QWORD PTR 32[r15]
	cmp	QWORD PTR [rax], 2
	je	.L7600
	lea	rdx, 32[rbp]
.L8895:
.L7601:
	lea	r13, 176[rsp]
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdi, r13
	lea	r14, 208[rsp]
	call	fb_StrInit@PLT
	xor	r8d, r8d
	or	rcx, -1
	mov	rdx, r13
	or	rsi, -1
	mov	rdi, r14
	call	fb_StrInit@PLT
	mov	rdi, r13
	call	fb_StrDelete@PLT
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	rsi, r14
	call	ARRAYFIND_
	mov	rbp, rax
	test	rax, rax
	je	.L9044
	test	r12, r12
	je	.L7604
	movsd	xmm0, QWORD PTR 24[r12]
	call	floor@PLT
	cvttsd2si	r12, xmm0
	cmp	r12, 1
	je	.L7604
	cmp	QWORD PTR 32[rbp], 2
	sete	al
	xor	edx, edx
	cmp	r12, 2
	sete	dl
	test	edx, eax
	je	.L9045
	pxor	xmm0, xmm0
	cvtsi2sd	xmm0, QWORD PTR 56[rbp]
	movsd	QWORD PTR 24[rbx], xmm0
.L7603:
	mov	rdi, r14
	call	fb_StrDelete@PLT
	jmp	.L7897
.L9039:
.L7586:
	call	fb_Timer@PLT
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9038:
.L7584:
	mov	BYTE PTR [rbx], 0
	call	fb_Time@PLT
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdi, QWORD PTR 16[rsp]
	mov	rdx, rax
	call	fb_StrAssign@PLT
	jmp	.L7897
.L9045:
	mov	esi, 29
	lea	rdi, .LC562[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	edx, 1
	mov	rsi, r12
	xor	edi, edi
	call	fb_PrintLongint@PLT
	jmp	.L7603
.L7604:
	pxor	xmm0, xmm0
	cvtsi2sd	xmm0, QWORD PTR 40[rbp]
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7603
.L9044:
	mov	esi, 27
	lea	rdi, .LC561[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	edx, 1
	mov	rsi, r14
	xor	edi, edi
	call	fb_PrintString@PLT
	jmp	.L7603
.L7600:
	lea	rdx, 8[rax]
	jmp	.L8895
.L9043:
	mov	rdi, QWORD PTR 8[rsp]
	mov	ecx, 4
	or	rsi, -1
	lea	rdx, .LC560[rip]
	lea	r13, .LC563[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9046
.L7598:
	mov	r12, QWORD PTR 160[r15]
	cmp	r12, 1
	je	.L9047
.L7609:
	lea	r14, -1[r12]
	xor	ebp, ebp
	pxor	xmm0, xmm0
.L7611:
	cmp	rbp, r14
	jg	.L7615
	mov	rdi, QWORD PTR 32[r15+rbp*8]
	movsd	QWORD PTR 16[rsp], xmm0
	add	rbp, 1
	call	EVALUATE
	movsd	xmm0, QWORD PTR 16[rsp]
	addsd	xmm0, QWORD PTR 24[rax]
	jmp	.L7611
.L9046:
.L7599:
	lea	r13, .LC563[rip]
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 4
	mov	rdx, r13
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L7598
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC564[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9048
.L7608:
	mov	BYTE PTR 1[rbx], 1
	cmp	QWORD PTR 160[r15], 0
	jle	.L7619
	mov	rax, rbp
	neg	rax
	sbb	eax, eax
	test	eax, eax
	jne	.L7620
.L7619:
	mov	rax, QWORD PTR .LC19[rip]
	mov	QWORD PTR 24[rbx], rax
	jmp	.L7897
.L9048:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC565[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9049
.L7618:
	mov	rax, QWORD PTR .LC120[rip]
	mov	QWORD PTR 24[rbx], rax
	cmp	QWORD PTR 160[r15], 1
	jle	.L7897
	mov	rax, rbp
	neg	rax
	sbb	eax, eax
	test	eax, eax
	je	.L7897
	mov	rax, r12
	neg	rax
	sbb	eax, eax
	test	eax, eax
	je	.L7897
	mov	rax, QWORD PTR 32[r15]
	cmp	QWORD PTR [rax], 2
	je	.L7629
	lea	rdx, 32[rbp]
.L8897:
.L7630:
	lea	r13, 176[rsp]
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdi, r13
	lea	r14, 208[rsp]
	call	fb_StrInit@PLT
	or	rcx, -1
	xor	r8d, r8d
	mov	rdx, r13
	or	rsi, -1
	mov	rdi, r14
	call	fb_StrInit@PLT
	mov	rdi, r13
	call	fb_StrDelete@PLT
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	rsi, r14
	call	ARRAYFIND_
	mov	rbp, QWORD PTR 48[rax]
	mov	r15, rax
	mov	rax, QWORD PTR 40[rax]
	cmp	QWORD PTR 32[r15], 1
	sete	dl
	xor	ecx, ecx
	cmp	rbp, rax
	setge	cl
	test	ecx, edx
	je	.L7639
	sub	rbp, rax
	xor	r13d, r13d
	lea	rdx, 32[r12]
.L7632:
	cmp	r13, rbp
	jg	.L7639
	cmp	BYTE PTR 24[r15], 0
	je	.L9050
	mov	rax, QWORD PTR 80[r15]
	test	rax, rax
	je	.L7633
	imul	rcx, r13, 24
	or	rsi, -1
	mov	QWORD PTR 16[rsp], rdx
	lea	rdi, [rax+rcx]
	or	rcx, -1
	call	fb_StrCompare@PLT
	mov	rdx, QWORD PTR 16[rsp]
	test	eax, eax
	je	.L8898
.L7633:
	add	r13, 1
	jmp	.L7632
.L9050:
	mov	rax, QWORD PTR 72[r15]
	test	rax, rax
	je	.L7633
	movsd	xmm0, QWORD PTR [rax+r13*8]
	xor	eax, eax
	ucomisd	xmm0, QWORD PTR 24[r12]
	mov	ecx, 0
	setnp	al
	cmovne	eax, ecx
	test	eax, eax
	je	.L7633
.L8898:
	mov	rax, QWORD PTR 40[r15]
	pxor	xmm0, xmm0
	add	rax, r13
	cvtsi2sd	xmm0, rax
	movsd	QWORD PTR 24[rbx], xmm0
.L7635:
.L7638:
.L7639:
	mov	rdi, r14
	call	fb_StrDelete@PLT
	jmp	.L7897
.L7629:
	lea	rdx, 8[rax]
	jmp	.L8897
.L9049:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 4
	lea	rdx, .LC566[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9051
.L7628:
	cmp	QWORD PTR 160[r15], 2
	jg	.L7642
	mov	esi, 63
	lea	rdi, .LC568[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	jmp	.L7897
.L7914:
	xor	r12d, r12d
	pxor	xmm0, xmm0
.L7612:
.L7615:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 4
	mov	rdx, r13
	movsd	QWORD PTR 16[rsp], xmm0
	call	fb_StrCompare@PLT
	movsd	xmm0, QWORD PTR 16[rsp]
	test	eax, eax
	jne	.L7616
	test	r12, r12
	jle	.L7915
	pxor	xmm1, xmm1
	cvtsi2sd	xmm1, r12
	divsd	xmm0, xmm1
.L7616:
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L7915:
	pxor	xmm0, xmm0
	jmp	.L7616
.L7620:
	mov	rax, QWORD PTR 32[r15]
	cmp	QWORD PTR [rax], 2
	je	.L7621
	lea	rdx, 32[rbp]
.L8896:
.L7622:
	lea	r13, 176[rsp]
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdi, r13
	lea	r14, 208[rsp]
	call	fb_StrInit@PLT
	or	rsi, -1
	xor	r8d, r8d
	or	rcx, -1
	mov	rdx, r13
	mov	rdi, r14
	call	fb_StrInit@PLT
	mov	rdi, r13
	call	fb_StrDelete@PLT
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	mov	rsi, r14
	call	ARRAYFIND_
	test	rax, rax
	je	.L9052
	mov	rcx, QWORD PTR 40[rax]
	cmp	QWORD PTR 48[rax], rcx
	pxor	xmm0, xmm0
	setl	al
	movzx	eax, al
	cvtsi2sd	xmm0, rax
.L7626:
	movsd	QWORD PTR 24[rbx], xmm0
	mov	rdi, r14
	call	fb_StrDelete@PLT
	jmp	.L7897
.L9047:
	cmp	BYTE PTR 0[rbp], 0
	sete	al
	xor	edx, edx
	test	rbp, rbp
	setne	dl
	test	edx, eax
	je	.L7609
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	lea	rsi, 32[rbp]
	call	ARRAYFIND_
	mov	rdi, rax
	mov	rax, QWORD PTR 48[rax]
	mov	rdx, QWORD PTR 40[rdi]
	cmp	BYTE PTR 24[rdi], 0
	sete	cl
	xor	esi, esi
	cmp	rax, rdx
	setge	sil
	test	esi, ecx
	je	.L7914
	add	rax, 1
	sub	rax, rdx
	cmp	QWORD PTR 32[rdi], 2
	jne	.L7613
	mov	rcx, QWORD PTR 64[rdi]
	lea	r12, 1[rcx]
	sub	r12, QWORD PTR 56[rdi]
.L7613:
	imul	r12, rax
	pxor	xmm0, xmm0
	xor	eax, eax
	lea	rdx, -1[r12]
.L7614:
	cmp	rax, rdx
	jg	.L7615
	mov	rcx, QWORD PTR 72[rdi]
	addsd	xmm0, QWORD PTR [rcx+rax*8]
	add	rax, 1
	jmp	.L7614
.L9052:
	cmp	BYTE PTR 0[rbp], 0
	je	.L9053
	pxor	xmm0, xmm0
	xor	edx, edx
	ucomisd	xmm0, QWORD PTR 24[rbp]
	pxor	xmm0, xmm0
	setnp	dl
	cmove	rax, rdx
	cvtsi2sd	xmm0, rax
	jmp	.L7626
.L7621:
	lea	rdx, 8[rax]
	jmp	.L8896
.L9053:
	or	rsi, -1
	lea	rdi, 32[rbp]
	call	fb_StrLen@PLT
	pxor	xmm0, xmm0
	test	rax, rax
	sete	al
	movzx	eax, al
	cvtsi2sd	xmm0, rax
	jmp	.L7626
.L7642:
	mov	rdi, QWORD PTR 32[r15]
	call	EVALCONDITION
	test	al, al
	jne	.L7643
	mov	rdi, QWORD PTR 48[r15]
.L7644:
	call	EVALUATE
	mov	rdi, rbx
	mov	rsi, rax
	call	_ZN6VALUETaSERKS_
	jmp	.L7897
.L9051:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 4
	lea	rdx, .LC567[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9054
.L7641:
	mov	BYTE PTR 1[rbx], 1
	xor	eax, eax
	test	rbp, rbp
	je	.L7647
	movsd	xmm0, QWORD PTR 24[rbp]
	call	floor@PLT
	cvttsd2si	rdi, xmm0
	call	FILEISEOF_
	neg	al
	sbb	eax, eax
	cdqe
	neg	rax
.L7647:
	pxor	xmm0, xmm0
	cvtsi2sd	xmm0, rax
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9054:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 4
	lea	rdx, .LC569[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9055
.L7646:
	test	rbp, rbp
	je	.L7897
	movsd	xmm0, QWORD PTR 24[rbp]
	call	floor@PLT
	cvttsd2si	rdi, xmm0
	call	FILELOF_
	pxor	xmm0, xmm0
	cvtsi2sd	xmm0, rax
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L7643:
	mov	rdi, QWORD PTR 40[r15]
	jmp	.L7644
.L9055:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC570[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9056
.L7648:
	test	rbp, rbp
	je	.L7897
	movsd	xmm0, QWORD PTR 24[rbp]
	call	floor@PLT
	cvttsd2si	rdi, xmm0
	call	FILETELL_
	pxor	xmm0, xmm0
	cvtsi2sd	xmm0, rax
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9056:
.L7649:
	mov	r13, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 4
	lea	rdx, .LC571[rip]
	mov	rdi, r13
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L7648
.L7650:
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC271[rip]
	mov	rdi, r13
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L7648
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 9
	lea	rdx, .LC572[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L9057
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 11
	lea	rdx, .LC573[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9058
.L7654:
	mov	BYTE PTR 1[rbx], 1
	xor	eax, eax
	test	rbp, rbp
	je	.L7657
	lea	rdi, 32[rbp]
	call	FILEEXISTS_
	neg	al
	sbb	eax, eax
	cdqe
	neg	rax
.L7657:
	pxor	xmm0, xmm0
	cvtsi2sd	xmm0, rax
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9058:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 7
	lea	rdx, .LC574[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9059
.L7655:
	cmp	BYTE PTR G_BATCHMODE$[rip], 0
	mov	BYTE PTR [rbx], 0
	jne	.L7660
	call	fb_Inkey@PLT
	or	rcx, -1
	or	rsi, -1
	xor	r8d, r8d
	lea	r14, 208[rsp]
	mov	rdx, rax
	mov	rdi, r14
	call	fb_StrInit@PLT
	or	rsi, -1
	mov	ecx, 1
	mov	rdi, r14
	lea	rdx, .LC23[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L9060
.L7661:
	or	rsi, -1
	mov	rdi, r14
	call	fb_StrLen@PLT
	test	rax, rax
	je	.L7665
	or	rsi, -1
	mov	rdi, r14
	call	fb_StrLen@PLT
	cmp	rax, 2
	je	.L7666
.L7670:
	mov	esi, 1
	mov	rdi, r14
	call	fb_ASC@PLT
	cmp	eax, 27
	je	.L9061
	cmp	eax, 13
	je	.L9062
	cmp	eax, 8
	je	.L9063
	cmp	eax, 9
	je	.L9064
.L7694:
	mov	rdi, QWORD PTR 16[rsp]
	xor	r8d, r8d
	or	rcx, -1
	mov	rdx, r14
	or	rsi, -1
	call	fb_StrAssign@PLT
.L7669:
.L7696:
.L7697:
	mov	rdi, r14
	call	fb_StrDelete@PLT
	jmp	.L7897
.L9057:
.L7652:
	call	FILEFREECHANNEL_
	pxor	xmm0, xmm0
	cvtsi2sd	xmm0, rax
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9064:
.L7695:
	mov	rdi, QWORD PTR 16[rsp]
	xor	r8d, r8d
	mov	ecx, 4
	lea	rdx, .LC341[rip]
	or	rsi, -1
	call	fb_StrAssign@PLT
	jmp	.L7697
.L9063:
.L7693:
	mov	rdi, QWORD PTR 16[rsp]
	xor	r8d, r8d
	mov	ecx, 10
	lea	rdx, .LC589[rip]
	or	rsi, -1
	call	fb_StrAssign@PLT
	jmp	.L7697
.L9062:
.L7691:
	mov	rdi, QWORD PTR 16[rsp]
	xor	r8d, r8d
	mov	ecx, 6
	lea	rdx, .LC577[rip]
	or	rsi, -1
	call	fb_StrAssign@PLT
	jmp	.L7697
.L9061:
.L7668:
	mov	rdi, QWORD PTR 16[rsp]
	xor	r8d, r8d
	mov	ecx, 4
	lea	rdx, .LC588[rip]
	or	rsi, -1
	call	fb_StrAssign@PLT
	jmp	.L7697
.L7666:
	mov	esi, 1
	mov	rdi, r14
	call	fb_LEFT@PLT
	mov	ecx, 2
	lea	rdx, .LC578[rip]
	or	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	xor	esi, esi
	mov	edi, 1
	mov	ebp, eax
	xor	eax, eax
	call	fb_CHR@PLT
	mov	esi, 1
	mov	rdi, r14
	mov	r12, rax
	call	fb_LEFT@PLT
	or	rcx, -1
	mov	rdx, r12
	or	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	cmp	ebp, 1
	mov	edx, eax
	sbb	eax, eax
	cmp	edx, 1
	sbb	edx, edx
	or	eax, edx
	je	.L7670
	mov	esi, 2
	mov	rdi, r14
	mov	edx, 1
	call	fb_StrMid@PLT
	mov	esi, 1
	mov	rdi, rax
	call	fb_ASC@PLT
	cmp	eax, 72
	je	.L7671
	cmp	eax, 80
	je	.L9065
	cmp	eax, 75
	je	.L9066
	cmp	eax, 77
	je	.L9067
	cmp	eax, 71
	je	.L9068
	cmp	eax, 79
	je	.L9069
	cmp	eax, 73
	je	.L9070
	cmp	eax, 81
	je	.L9071
	cmp	eax, 83
	je	.L9072
	cmp	eax, 82
	jne	.L7694
.L7689:
	mov	rdi, QWORD PTR 16[rsp]
	xor	r8d, r8d
	mov	ecx, 4
	lea	rdx, .LC587[rip]
	or	rsi, -1
	call	fb_StrAssign@PLT
	jmp	.L7697
.L7665:
	mov	rdi, QWORD PTR 16[rsp]
	xor	r8d, r8d
	mov	ecx, 1
	lea	rdx, .LC23[rip]
	or	rsi, -1
	call	fb_StrAssign@PLT
	jmp	.L7697
.L7660:
	mov	rdi, QWORD PTR 16[rsp]
	xor	r8d, r8d
	mov	ecx, 6
	lea	rdx, .LC577[rip]
	or	rsi, -1
	call	fb_StrAssign@PLT
	jmp	.L7897
.L9059:
.L7656:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC575[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L7655
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC576[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9073
.L7659:
	cmp	QWORD PTR 160[r15], 0
	jle	.L7897
	mov	rax, QWORD PTR 32[r15]
	cmp	QWORD PTR [rax], 2
	je	.L7700
	lea	rdx, 32[rbp]
.L8899:
.L7701:
	lea	r13, 176[rsp]
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	lea	rbp, 208[rsp]
	mov	rdi, r13
	call	fb_StrInit@PLT
	xor	r8d, r8d
	or	rcx, -1
	mov	rdx, r13
	or	rsi, -1
	mov	rdi, rbp
	call	fb_StrInit@PLT
	mov	rdi, r13
	call	fb_StrDelete@PLT
	mov	rdi, QWORD PTR G_DICTS$[rip]
	mov	rsi, rbp
	call	DICTLEN_
	pxor	xmm0, xmm0
	mov	rdi, rbp
	cvtsi2sd	xmm0, rax
	movsd	QWORD PTR 24[rbx], xmm0
	call	fb_StrDelete@PLT
	jmp	.L7897
.L9060:
	mov	rax, rbp
	neg	rax
	sbb	eax, eax
	test	eax, eax
	je	.L7661
	movsd	xmm1, QWORD PTR 24[rbp]
	pxor	xmm0, xmm0
	comisd	xmm1, xmm0
	jbe	.L7661
	call	fb_Timer@PLT
	addsd	xmm0, QWORD PTR 24[rbp]
	movq	rbp, xmm0
.L7663:
	call	fb_Timer@PLT
	movq	xmm3, rbp
	comisd	xmm3, xmm0
	jbe	.L7661
	call	fb_Inkey@PLT
	or	rcx, -1
	or	rsi, -1
	xor	r8d, r8d
	mov	rdx, rax
	mov	rdi, r14
	call	fb_StrAssign@PLT
	or	rsi, -1
	mov	ecx, 1
	mov	rdi, r14
	lea	rdx, .LC23[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L7661
	mov	esi, 1
	mov	edi, 1
	call	fb_SleepEx@PLT
	jmp	.L7663
.L9072:
.L7687:
	mov	rdi, QWORD PTR 16[rsp]
	xor	r8d, r8d
	mov	ecx, 4
	lea	rdx, .LC586[rip]
	or	rsi, -1
	call	fb_StrAssign@PLT
	jmp	.L7697
.L7700:
	lea	rdx, 8[rax]
	jmp	.L8899
.L9073:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC590[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9074
.L7698:
	mov	BYTE PTR 1[rbx], 1
	cmp	QWORD PTR 160[r15], 1
	jle	.L7897
	mov	rax, r12
	neg	rax
	sbb	eax, eax
	test	eax, eax
	je	.L7897
	mov	rax, QWORD PTR 32[r15]
	cmp	QWORD PTR [rax], 2
	je	.L7704
	lea	rdx, 32[rbp]
.L8900:
.L7705:
	lea	r13, 176[rsp]
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	lea	rbp, 208[rsp]
	mov	rdi, r13
	call	fb_StrInit@PLT
	xor	r8d, r8d
	or	rcx, -1
	mov	rdx, r13
	or	rsi, -1
	mov	rdi, rbp
	call	fb_StrInit@PLT
	mov	rdi, r13
	call	fb_StrDelete@PLT
	mov	rdi, QWORD PTR G_DICTS$[rip]
	lea	rdx, 32[r12]
	mov	rsi, rbp
	call	DICTHASKEY_
	pxor	xmm0, xmm0
	mov	rdi, rbp
	test	al, al
	setne	al
	movzx	eax, al
	cvtsi2sd	xmm0, rax
	movsd	QWORD PTR 24[rbx], xmm0
	call	fb_StrDelete@PLT
	jmp	.L7897
.L9071:
.L7685:
	mov	rdi, QWORD PTR 16[rsp]
	xor	r8d, r8d
	mov	ecx, 5
	lea	rdx, .LC585[rip]
	or	rsi, -1
	call	fb_StrAssign@PLT
	jmp	.L7697
.L9070:
.L7683:
	mov	rdi, QWORD PTR 16[rsp]
	xor	r8d, r8d
	mov	ecx, 5
	lea	rdx, .LC584[rip]
	or	rsi, -1
	call	fb_StrAssign@PLT
	jmp	.L7697
.L9067:
.L7677:
	mov	rdi, QWORD PTR 16[rsp]
	xor	r8d, r8d
	mov	ecx, 6
	lea	rdx, .LC582[rip]
	or	rsi, -1
	call	fb_StrAssign@PLT
	jmp	.L7697
.L9066:
.L7675:
	mov	rdi, QWORD PTR 16[rsp]
	xor	r8d, r8d
	mov	ecx, 5
	lea	rdx, .LC581[rip]
	or	rsi, -1
	call	fb_StrAssign@PLT
	jmp	.L7697
.L9065:
.L7673:
	mov	rdi, QWORD PTR 16[rsp]
	xor	r8d, r8d
	mov	ecx, 5
	lea	rdx, .LC580[rip]
	or	rsi, -1
	call	fb_StrAssign@PLT
	jmp	.L7697
.L7671:
	mov	rdi, QWORD PTR 16[rsp]
	xor	r8d, r8d
	mov	ecx, 3
	lea	rdx, .LC579[rip]
	or	rsi, -1
	call	fb_StrAssign@PLT
	jmp	.L7697
.L9069:
.L7681:
	mov	rdi, QWORD PTR 16[rsp]
	xor	r8d, r8d
	mov	ecx, 4
	lea	rdx, .LC225[rip]
	or	rsi, -1
	call	fb_StrAssign@PLT
	jmp	.L7697
.L9068:
.L7679:
	mov	rdi, QWORD PTR 16[rsp]
	xor	r8d, r8d
	mov	ecx, 5
	lea	rdx, .LC583[rip]
	or	rsi, -1
	call	fb_StrAssign@PLT
	jmp	.L7697
.L7704:
	lea	rdx, 8[rax]
	jmp	.L8900
.L9074:
.L7699:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 10
	lea	rdx, .LC591[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L7698
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC592[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9075
.L7703:
	mov	BYTE PTR [rbx], 0
	cmp	QWORD PTR 160[r15], 1
	jle	.L7897
	mov	rax, r12
	neg	rax
	sbb	eax, eax
	test	eax, eax
	je	.L7897
	mov	rax, QWORD PTR 32[r15]
	cmp	QWORD PTR [rax], 2
	je	.L7708
	lea	rdx, 32[rbp]
.L8901:
.L7709:
	lea	rbp, 144[rsp]
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdi, rbp
	lea	r13, 176[rsp]
	call	fb_StrInit@PLT
	mov	rdx, rbp
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdi, r13
	call	fb_StrInit@PLT
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	mov	rdi, QWORD PTR G_DICTS$[rip]
	mov	rsi, r13
	call	DICTFIND_
	mov	rbp, rax
	test	rax, rax
	je	.L7713
	add	r12, 32
	mov	rdi, QWORD PTR G_DICTS$[rip]
	mov	rsi, r13
	mov	rdx, r12
	call	DICTHASKEY_
	neg	al
	sbb	eax, eax
	test	eax, eax
	jne	.L9076
.L7713:
	test	r14, r14
	je	.L7718
	mov	rdi, QWORD PTR 16[rsp]
	lea	rdx, 32[r14]
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	call	fb_StrAssign@PLT
.L7711:
.L7718:
	mov	rdi, r13
	call	fb_StrDelete@PLT
	jmp	.L7897
.L7708:
	lea	rdx, 8[rax]
	jmp	.L8901
.L9075:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC593[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9077
.L7707:
	cmp	QWORD PTR 160[r15], 1
	jle	.L7897
	mov	rax, r12
	neg	rax
	sbb	eax, eax
	test	eax, eax
	je	.L7897
	mov	rax, QWORD PTR 32[r15]
	cmp	QWORD PTR [rax], 2
	je	.L7721
	lea	rdx, 32[rbp]
.L8903:
.L7722:
	lea	rbp, 144[rsp]
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdi, rbp
	lea	r13, 176[rsp]
	call	fb_StrInit@PLT
	mov	rdx, rbp
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	rdi, r13
	call	fb_StrInit@PLT
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	mov	rdi, QWORD PTR G_DICTS$[rip]
	mov	rsi, r13
	call	DICTFIND_
	mov	rbp, rax
	test	rax, rax
	je	.L7726
	add	r12, 32
	mov	rdi, QWORD PTR G_DICTS$[rip]
	mov	rsi, r13
	mov	rdx, r12
	call	DICTHASKEY_
	neg	al
	sbb	eax, eax
	test	eax, eax
	jne	.L9078
.L7726:
	test	r14, r14
	je	.L7731
	movsd	xmm0, QWORD PTR 24[r14]
	movsd	QWORD PTR 24[rbx], xmm0
.L7724:
.L7731:
	mov	rdi, r13
	call	fb_StrDelete@PLT
	jmp	.L7897
.L7721:
	lea	rdx, 8[rax]
	jmp	.L8903
.L9077:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC594[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9079
.L7720:
	test	rbp, rbp
	je	.L7897
	mov	rax, r12
	neg	rax
	sbb	eax, eax
	test	eax, eax
	je	.L7897
	mov	rax, r14
	neg	rax
	sbb	eax, eax
	test	eax, eax
	je	.L7897
	movsd	xmm0, QWORD PTR 24[r14]
	call	floor@PLT
	movq	r13, xmm0
	movsd	xmm0, QWORD PTR 24[r12]
	call	floor@PLT
	movq	xmm7, r13
	lea	rdi, 32[rbp]
	cvttsd2si	rdx, xmm7
	cvttsd2si	rsi, xmm0
	call	MXDIM_
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9076:
	mov	rdi, QWORD PTR 24[rbp]
	mov	rsi, r12
	lea	rbp, 112[rsp]
	lea	r14, 208[rsp]
	lea	r12, 72[rsp]
	call	MAPGET_
	xor	r8d, r8d
	or	rsi, -1
	or	rcx, -1
	mov	rdx, rax
	mov	rdi, r14
	call	fb_StrInit@PLT
	xor	esi, esi
	xor	edi, edi
	xor	r8d, r8d
	mov	QWORD PTR 56[rsp], rsi
	lea	rdx, 64[rsp]
	mov	QWORD PTR 64[rsp], rsi
	lea	rsi, 56[rsp]
	mov	QWORD PTR 72[rsp], rdi
	mov	rdi, r14
	mov	QWORD PTR 112[rsp], r8
	call	RDECODE_
	test	al, al
	jne	.L7714
	mov	rdx, rbp
	mov	rsi, r12
	mov	rdi, r14
	call	CDECODE_
	test	al, al
	jne	.L9080
	mov	rdi, QWORD PTR 16[rsp]
	xor	r8d, r8d
	or	rcx, -1
	mov	rdx, r14
	or	rsi, -1
	call	fb_StrAssign@PLT
.L7717:
	mov	rdi, r14
	call	fb_StrDelete@PLT
	jmp	.L7718
.L9078:
	mov	rdi, QWORD PTR 24[rbp]
	mov	rsi, r12
	lea	rbp, 72[rsp]
	lea	r14, 208[rsp]
	lea	r12, 112[rsp]
	call	MAPGET_
	or	rcx, -1
	or	rsi, -1
	xor	r8d, r8d
	mov	rdx, rax
	mov	rdi, r14
	call	fb_StrInit@PLT
	xor	edx, edx
	xor	eax, eax
	xor	ecx, ecx
	mov	QWORD PTR 72[rsp], rdx
	lea	rsi, 56[rsp]
	lea	rdx, 64[rsp]
	mov	rdi, r14
	mov	QWORD PTR 56[rsp], rax
	mov	QWORD PTR 64[rsp], rax
	mov	QWORD PTR 112[rsp], rcx
	call	RDECODE_
	test	al, al
	je	.L9081
	movq	xmm0, QWORD PTR 56[rsp]
	pxor	xmm1, xmm1
	mov	BYTE PTR 3[rbx], 1
	cvtsi2sd	xmm1, QWORD PTR 64[rsp]
	movhps	xmm0, QWORD PTR 64[rsp]
	movups	XMMWORD PTR 8[rbx], xmm0
	pxor	xmm0, xmm0
	cvtsi2sd	xmm0, QWORD PTR 56[rsp]
	divsd	xmm0, xmm1
	movsd	QWORD PTR 24[rbx], xmm0
.L7730:
	mov	rdi, r14
	call	fb_StrDelete@PLT
	jmp	.L7731
.L9079:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 7
	lea	rdx, .LC595[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9082
.L7733:
	test	rbp, rbp
	je	.L7897
	test	r12, r12
	je	.L7918
	movsd	xmm0, QWORD PTR 24[r12]
	call	floor@PLT
.L7736:
	cvttsd2si	r12, xmm0
	test	r14, r14
	je	.L7919
	movsd	xmm0, QWORD PTR 24[r14]
	call	floor@PLT
.L7737:
	cvttsd2si	rdx, xmm0
	lea	rdi, 32[rbp]
	mov	rsi, r12
	call	MXONES_
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9081:
	mov	rdx, r12
	mov	rsi, rbp
	mov	rdi, r14
	call	CDECODE_
	test	al, al
	je	.L9083
	movsd	xmm0, QWORD PTR 72[rsp]
	mov	BYTE PTR 2[rbx], 1
	movsd	QWORD PTR 24[rbx], xmm0
	movsd	xmm0, QWORD PTR 112[rsp]
	movsd	QWORD PTR 56[rbx], xmm0
	jmp	.L7730
.L7919:
	movsd	xmm0, QWORD PTR .LC120[rip]
	jmp	.L7737
.L9083:
	mov	rdi, r14
	call	fb_VAL@PLT
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7730
.L7918:
	movsd	xmm0, QWORD PTR .LC120[rip]
	jmp	.L7736
.L9082:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC596[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9084
.L7735:
	test	rbp, rbp
	je	.L7897
	test	r12, r12
	je	.L7920
	movsd	xmm0, QWORD PTR 24[r12]
	call	floor@PLT
.L7740:
	cvttsd2si	rsi, xmm0
	lea	rdi, 32[rbp]
	call	MXID_
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9080:
	movsd	xmm1, QWORD PTR 112[rsp]
	movsd	xmm0, QWORD PTR 72[rsp]
	call	CFORMAT_
.L8902:
	mov	rdi, QWORD PTR 16[rsp]
	mov	rdx, rax
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	call	fb_StrAssign@PLT
	jmp	.L7717
.L7714:
	mov	rsi, QWORD PTR 64[rsp]
	mov	rdi, QWORD PTR 56[rsp]
	call	RFORMAT_
	jmp	.L8902
.L7920:
	movsd	xmm0, QWORD PTR .LC120[rip]
	jmp	.L7740
.L9084:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC597[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9085
.L7739:
	test	rbp, rbp
	je	.L7897
	test	r12, r12
	je	.L7921
	movsd	xmm0, QWORD PTR 24[r12]
	call	floor@PLT
.L7743:
	cvttsd2si	r12, xmm0
	test	r14, r14
	je	.L7922
	movsd	xmm0, QWORD PTR 24[r14]
	call	floor@PLT
.L7744:
	cvttsd2si	rdx, xmm0
	lea	rdi, 32[rbp]
	mov	rsi, r12
	call	MXRND_
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9085:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 8
	lea	rdx, .LC598[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9086
.L7742:
	test	rbp, rbp
	je	.L7897
	mov	rax, r12
	neg	rax
	sbb	eax, eax
	test	eax, eax
	je	.L7897
	lea	rsi, 32[r12]
	lea	rdi, 32[rbp]
	call	MXTRANS_
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L7922:
	movsd	xmm0, QWORD PTR .LC120[rip]
	jmp	.L7744
.L7921:
	movsd	xmm0, QWORD PTR .LC120[rip]
	jmp	.L7743
.L9086:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 7
	lea	rdx, .LC599[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9087
.L7746:
	test	rbp, rbp
	je	.L7897
	mov	rax, r12
	neg	rax
	sbb	eax, eax
	test	eax, eax
	je	.L7897
	mov	rax, r14
	neg	rax
	sbb	eax, eax
	test	eax, eax
	je	.L7897
	lea	rdx, 32[r14]
	lea	rsi, 32[r12]
	lea	rdi, 32[rbp]
	call	MXPROD_
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9087:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 8
	lea	rdx, .LC600[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9088
.L7748:
	test	rbp, rbp
	je	.L7897
	lea	rdi, 32[rbp]
	call	MXTRACE_
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9088:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC601[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9089
.L7750:
	test	rbp, rbp
	je	.L7897
	lea	rdi, 32[rbp]
	call	MXDET_
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9089:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC602[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9090
.L7752:
	test	rbp, rbp
	je	.L7897
	mov	rax, r12
	neg	rax
	sbb	eax, eax
	test	eax, eax
	je	.L7897
	lea	rsi, 32[r12]
	lea	rdi, 32[rbp]
	call	MXINV_
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9090:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 7
	lea	rdx, .LC603[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9091
.L7754:
	test	rbp, rbp
	je	.L7897
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	lea	rsi, 32[rbp]
	call	ARRAYFIND_
	mov	rdx, rax
	test	rax, rax
	je	.L7923
	mov	rax, QWORD PTR 48[rax]
	add	rax, 1
	sub	rax, QWORD PTR 40[rdx]
.L7757:
	pxor	xmm0, xmm0
	cvtsi2sd	xmm0, rax
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9091:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 10
	lea	rdx, .LC604[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9092
.L7755:
	test	rbp, rbp
	je	.L7897
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	lea	rsi, 32[rbp]
	call	ARRAYFIND_
	mov	rdx, rax
	test	rax, rax
	je	.L7924
	mov	rax, QWORD PTR 32[rax]
	cmp	rax, 1
	je	.L7760
	mov	rax, QWORD PTR 64[rdx]
	add	rax, 1
	sub	rax, QWORD PTR 56[rdx]
.L7760:
	pxor	xmm0, xmm0
	cvtsi2sd	xmm0, rax
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L7924:
	xor	eax, eax
	jmp	.L7760
.L9092:
.L7756:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 7
	lea	rdx, .LC605[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	je	.L7755
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 8
	lea	rdx, .LC606[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9093
.L7759:
	test	rbp, rbp
	je	.L7897
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	lea	rsi, 32[rbp]
	call	ARRAYFIND_
	mov	rdx, rax
	test	rax, rax
	je	.L7926
	mov	rax, QWORD PTR 48[rax]
	mov	rcx, QWORD PTR 32[rdx]
	add	rax, 1
	sub	rax, QWORD PTR 40[rdx]
	cmp	rcx, 1
	je	.L7764
	mov	rcx, QWORD PTR 64[rdx]
	add	rcx, 1
	sub	rcx, QWORD PTR 56[rdx]
.L7764:
	cmp	rcx, rax
	je	.L7763
.L7926:
	xor	eax, eax
.L7763:
	pxor	xmm0, xmm0
	cvtsi2sd	xmm0, rax
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9093:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 7
	lea	rdx, .LC607[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9094
.L7762:
	test	rbp, rbp
	je	.L7897
	lea	rdi, 32[rbp]
	xor	esi, esi
	call	MXINNEROP_
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L7923:
	xor	eax, eax
	jmp	.L7757
.L9094:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 8
	lea	rdx, .LC608[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9095
.L7766:
	test	rbp, rbp
	je	.L7897
	lea	rdi, 32[rbp]
	mov	esi, 1
	call	MXINNEROP_
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9095:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC609[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9096
.L7768:
	test	rbp, rbp
	je	.L7897
	mov	rax, r12
	neg	rax
	sbb	eax, eax
	test	eax, eax
	je	.L7897
	mov	rax, r14
	neg	rax
	sbb	eax, eax
	test	eax, eax
	je	.L7897
	lea	rdx, 32[r14]
	lea	rsi, 32[r12]
	mov	ecx, 1
	lea	rdi, 32[rbp]
	call	MXADDSUB_
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9096:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC610[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9097
.L7770:
	test	rbp, rbp
	je	.L7897
	mov	rax, r12
	neg	rax
	sbb	eax, eax
	test	eax, eax
	je	.L7897
	mov	rax, r14
	neg	rax
	sbb	eax, eax
	test	eax, eax
	je	.L7897
	lea	rdx, 32[r14]
	lea	rsi, 32[r12]
	or	rcx, -1
	lea	rdi, 32[rbp]
	call	MXADDSUB_
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9097:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 8
	lea	rdx, .LC611[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9098
.L7772:
	test	rbp, rbp
	je	.L7897
	mov	rax, r12
	neg	rax
	sbb	eax, eax
	test	eax, eax
	je	.L7897
	mov	rax, r14
	neg	rax
	sbb	eax, eax
	test	eax, eax
	je	.L7897
	movsd	xmm0, QWORD PTR 24[r12]
	lea	rsi, 32[r14]
	lea	rdi, 32[rbp]
	call	MXSCALE_
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9098:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 7
	lea	rdx, .LC612[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9099
.L7774:
	test	rbp, rbp
	je	.L7897
	lea	rdi, 32[rbp]
	call	MXNORM_
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9099:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 7
	lea	rdx, .LC613[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9100
.L7776:
	test	rbp, rbp
	je	.L7897
	mov	rax, r12
	neg	rax
	sbb	eax, eax
	test	eax, eax
	je	.L7897
	lea	rsi, 32[r12]
	lea	rdi, 32[rbp]
	call	MXDIAG_
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9100:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 8
	lea	rdx, .LC614[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9101
.L7778:
	test	rbp, rbp
	je	.L7897
	mov	rax, r12
	neg	rax
	sbb	eax, eax
	test	eax, eax
	je	.L7897
	mov	rax, r14
	neg	rax
	sbb	eax, eax
	test	eax, eax
	je	.L7897
	lea	rdx, 32[r14]
	lea	rsi, 32[r12]
	lea	rdi, 32[rbp]
	call	MXSOLVE_
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9101:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 7
	lea	rdx, .LC615[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9102
.L7780:
	test	rbp, rbp
	je	.L7897
	mov	rax, r12
	neg	rax
	sbb	eax, eax
	test	eax, eax
	je	.L7897
	lea	rsi, 32[r12]
	lea	rdi, 32[rbp]
	call	MXCOPY_
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9102:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 8
	lea	rdx, .LC616[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9103
.L7782:
	test	rbp, rbp
	je	.L7897
	mov	rax, r12
	neg	rax
	sbb	eax, eax
	test	eax, eax
	je	.L7897
	test	r14, r14
	je	.L7927
	movsd	xmm0, QWORD PTR 24[r14]
.L7785:
	lea	rsi, 32[r12]
	lea	rdi, 32[rbp]
	call	MXEQUAL_
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9103:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC617[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9104
.L7784:
	test	rbp, rbp
	je	.L7897
	mov	rax, r12
	neg	rax
	sbb	eax, eax
	test	eax, eax
	je	.L7897
	lea	rsi, 32[r12]
	lea	rdi, 32[rbp]
	call	MXDOT_
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L7927:
	movsd	xmm0, QWORD PTR .LC479[rip]
	jmp	.L7785
.L9104:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 8
	lea	rdx, .LC618[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9105
.L7787:
	test	rbp, rbp
	je	.L7897
	mov	rax, r12
	neg	rax
	sbb	eax, eax
	test	eax, eax
	je	.L7897
	mov	rax, r14
	neg	rax
	sbb	eax, eax
	test	eax, eax
	je	.L7897
	lea	rdx, 32[r14]
	lea	rsi, 32[r12]
	lea	rdi, 32[rbp]
	call	MXCROSS_
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9105:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC619[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9106
.L7789:
	test	rbp, rbp
	je	.L7897
	mov	rax, r12
	neg	rax
	sbb	eax, eax
	test	eax, eax
	je	.L7897
	mov	rax, r14
	neg	rax
	sbb	eax, eax
	test	eax, eax
	je	.L7897
	movsd	xmm0, QWORD PTR 24[r12]
	call	floor@PLT
	lea	rdx, 32[r14]
	lea	rdi, 32[rbp]
	cvttsd2si	rsi, xmm0
	call	MXROW_
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9106:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC620[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9107
.L7791:
	test	rbp, rbp
	je	.L7897
	mov	rax, r12
	neg	rax
	sbb	eax, eax
	test	eax, eax
	je	.L7897
	mov	rax, r14
	neg	rax
	sbb	eax, eax
	test	eax, eax
	je	.L7897
	movsd	xmm0, QWORD PTR 24[r12]
	call	floor@PLT
	lea	rdx, 32[r14]
	lea	rdi, 32[rbp]
	cvttsd2si	rsi, xmm0
	call	MXCOL_
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9107:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 11
	lea	rdx, .LC621[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9108
.L7793:
	test	rbp, rbp
	je	.L7897
	mov	rax, r12
	neg	rax
	sbb	eax, eax
	test	eax, eax
	je	.L7897
	mov	rax, r14
	neg	rax
	sbb	eax, eax
	test	eax, eax
	je	.L7897
	lea	rdx, 32[r14]
	lea	rsi, 32[r12]
	xor	ecx, ecx
	lea	rdi, 32[rbp]
	call	MXELEMOP_
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9108:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 8
	lea	rdx, .LC622[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9109
.L7795:
	test	rbp, rbp
	je	.L7897
	mov	rax, r12
	neg	rax
	sbb	eax, eax
	test	eax, eax
	je	.L7897
	mov	rax, r14
	neg	rax
	sbb	eax, eax
	test	eax, eax
	je	.L7897
	lea	rdx, 32[r14]
	lea	rsi, 32[r12]
	mov	ecx, 1
	lea	rdi, 32[rbp]
	call	MXELEMOP_
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9109:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 8
	lea	rdx, .LC623[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9110
.L7797:
	test	rbp, rbp
	je	.L7897
	mov	rax, r12
	neg	rax
	sbb	eax, eax
	test	eax, eax
	je	.L7897
	mov	rax, r14
	neg	rax
	sbb	eax, eax
	test	eax, eax
	je	.L7897
	movsd	xmm0, QWORD PTR 24[r12]
	lea	rsi, 32[r14]
	lea	rdi, 32[rbp]
	call	MXPOWEL_
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9110:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC624[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9111
.L7799:
	test	rbp, rbp
	je	.L7897
	lea	rdi, 32[rbp]
	call	MXMIN_
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9111:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC625[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9112
.L7801:
	test	rbp, rbp
	je	.L7897
	lea	rdi, 32[rbp]
	call	MXMAX_
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9112:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 7
	lea	rdx, .LC626[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9113
.L7803:
	test	rbp, rbp
	je	.L7897
	lea	rdi, 32[rbp]
	call	MXMEAN_
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9113:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 7
	lea	rdx, .LC627[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9114
.L7805:
	test	rbp, rbp
	je	.L7897
	lea	rdi, 32[rbp]
	call	MXRANK_
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9114:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC628[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9115
.L7807:
	test	rbp, rbp
	je	.L7897
	mov	rax, r12
	neg	rax
	sbb	eax, eax
	test	eax, eax
	je	.L7897
	mov	rax, r14
	neg	rax
	sbb	eax, eax
	test	eax, eax
	je	.L7897
	lea	rdx, 32[r14]
	lea	rsi, 32[r12]
	lea	rdi, 32[rbp]
	call	MXLU_
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9115:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC629[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9116
.L7809:
	test	rbp, rbp
	je	.L7897
	mov	rax, r12
	neg	rax
	sbb	eax, eax
	test	eax, eax
	je	.L7897
	mov	rax, r14
	neg	rax
	sbb	eax, eax
	test	eax, eax
	je	.L7897
	lea	rdx, 32[r14]
	lea	rsi, 32[r12]
	lea	rdi, 32[rbp]
	call	MXQR_
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9116:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 4
	lea	rdx, .LC630[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9117
.L7811:
	mov	BYTE PTR 3[rbx], 1
	test	rbp, rbp
	je	.L7897
	movsd	xmm0, QWORD PTR 24[rbp]
	lea	r13, 16[rbx]
	test	r12, r12
	je	.L9118
	call	nearbyint@PLT
	cvttsd2si	rax, xmm0
	mov	QWORD PTR 8[rbx], rax
	movsd	xmm0, QWORD PTR 24[r12]
	call	nearbyint@PLT
	mov	rdi, QWORD PTR 24[rsp]
	mov	rsi, r13
	cvttsd2si	rax, xmm0
	mov	QWORD PTR 16[rbx], rax
	call	RNORMALIZE_
.L7817:
	pxor	xmm0, xmm0
	pxor	xmm1, xmm1
	cvtsi2sd	xmm0, QWORD PTR 8[rbx]
	cvtsi2sd	xmm1, QWORD PTR 16[rbx]
	divsd	xmm0, xmm1
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9117:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 4
	lea	rdx, .LC631[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9119
.L7813:
	test	rbp, rbp
	je	.L7897
	cmp	BYTE PTR 3[rbp], 0
	je	.L9120
	pxor	xmm0, xmm0
	cvtsi2sd	xmm0, QWORD PTR 8[rbp]
.L7821:
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9118:
	pxor	xmm1, xmm1
	ucomisd	xmm0, xmm1
	jp	.L7941
	je	.L7815
.L7941:
	mov	rdi, QWORD PTR 24[rsp]
	mov	rsi, r13
	call	RFROMDOUBLE_.part.0
	jmp	.L7817
.L7815:
	movdqa	xmm5, XMMWORD PTR .LC308[rip]
	movups	XMMWORD PTR 8[rbx], xmm5
	jmp	.L7817
.L9120:
	movsd	xmm0, QWORD PTR 24[rbp]
	call	fb_FIXDouble@PLT
	jmp	.L7821
.L9119:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 4
	lea	rdx, .LC632[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9121
.L7819:
	test	rbp, rbp
	je	.L7897
	cmp	BYTE PTR 3[rbp], 0
	mov	eax, 1
	je	.L7824
	mov	rax, QWORD PTR 16[rbp]
.L7824:
	pxor	xmm0, xmm0
	cvtsi2sd	xmm0, rax
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9121:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC633[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9122
.L7823:
	mov	BYTE PTR 3[rbx], 1
	test	rbp, rbp
	je	.L7897
	cmp	BYTE PTR 3[rbp], 0
	lea	r12, 16[rbx]
	jne	.L7827
	movsd	xmm0, QWORD PTR 24[rbp]
	pxor	xmm1, xmm1
	ucomisd	xmm0, xmm1
	jp	.L7942
	je	.L7828
.L7942:
	mov	rsi, QWORD PTR 24[rsp]
	mov	rdi, r12
	call	RFROMDOUBLE_.part.0
.L7830:
	mov	rdi, QWORD PTR 24[rsp]
	mov	rsi, r12
	call	RNORMALIZE_
	pxor	xmm0, xmm0
	pxor	xmm1, xmm1
	cvtsi2sd	xmm0, QWORD PTR 8[rbx]
	cvtsi2sd	xmm1, QWORD PTR 16[rbx]
	divsd	xmm0, xmm1
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L7827:
	mov	rax, QWORD PTR 16[rbp]
	mov	QWORD PTR 8[rbx], rax
	mov	rax, QWORD PTR 8[rbp]
	mov	QWORD PTR 16[rbx], rax
	jmp	.L7830
.L9122:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC634[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9123
.L7826:
	test	rbp, rbp
	je	.L7897
	cmp	BYTE PTR 3[rbp], 0
	jne	.L7833
	movsd	xmm0, QWORD PTR 24[rbp]
	andpd	xmm0, XMMWORD PTR .LC18[rip]
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L7828:
	movdqa	xmm0, XMMWORD PTR .LC147[rip]
	movups	XMMWORD PTR 8[rbx], xmm0
	jmp	.L7830
.L7833:
	mov	BYTE PTR 3[rbx], 1
	mov	rdx, QWORD PTR 8[rbp]
	pxor	xmm0, xmm0
	pxor	xmm1, xmm1
	mov	rax, rdx
	neg	rax
	cmovs	rax, rdx
	mov	QWORD PTR 8[rbx], rax
	mov	rdx, QWORD PTR 16[rbp]
	cvtsi2sd	xmm0, rax
	cvtsi2sd	xmm1, rdx
	mov	QWORD PTR 16[rbx], rdx
	divsd	xmm0, xmm1
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9123:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 8
	lea	rdx, .LC635[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9124
.L7832:
	mov	BYTE PTR 2[rbx], 1
	test	rbp, rbp
	je	.L7836
	movsd	xmm0, QWORD PTR 24[rbp]
	movsd	QWORD PTR 24[rbx], xmm0
.L7836:
	test	r12, r12
	je	.L7897
	movsd	xmm0, QWORD PTR 24[r12]
	movsd	QWORD PTR 56[rbx], xmm0
	jmp	.L7897
.L9124:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC636[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9125
.L7835:
	test	rbp, rbp
	je	.L7897
	movsd	xmm0, QWORD PTR 24[rbp]
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9125:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC637[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9126
.L7838:
	test	rbp, rbp
	je	.L7897
	movsd	xmm0, QWORD PTR 56[rbp]
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9126:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC638[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9127
.L7840:
	test	rbp, rbp
	je	.L7897
	movsd	xmm0, QWORD PTR 24[rbp]
	movsd	xmm1, QWORD PTR 56[rbp]
	call	CABS_
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9127:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC639[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9128
.L7842:
	test	rbp, rbp
	je	.L7897
	movsd	xmm0, QWORD PTR 56[rbp]
	movsd	xmm1, QWORD PTR 24[rbp]
	call	atan2@PLT
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L9128:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC640[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9129
.L7844:
	mov	BYTE PTR 2[rbx], 1
	test	rbp, rbp
	je	.L7897
	movsd	xmm0, QWORD PTR 24[rbp]
	movsd	QWORD PTR 24[rbx], xmm0
	movsd	xmm0, QWORD PTR 56[rbp]
	xorpd	xmm0, XMMWORD PTR .LC142[rip]
	movsd	QWORD PTR 56[rbx], xmm0
	jmp	.L7897
.L9129:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC641[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9130
.L7846:
	mov	BYTE PTR 2[rbx], 1
	test	rbp, rbp
	je	.L7897
	mov	rax, r12
	neg	rax
	sbb	eax, eax
	test	eax, eax
	je	.L7897
	movsd	xmm0, QWORD PTR 24[r12]
	call	cos@PLT
	mulsd	xmm0, QWORD PTR 24[rbp]
	movsd	QWORD PTR 24[rbx], xmm0
	movsd	xmm0, QWORD PTR 24[r12]
	call	sin@PLT
	mulsd	xmm0, QWORD PTR 24[rbp]
	movsd	QWORD PTR 56[rbx], xmm0
	jmp	.L7897
.L9130:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC642[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9131
.L7848:
	mov	BYTE PTR 2[rbx], 1
	test	rbp, rbp
	je	.L7897
	movsd	xmm0, QWORD PTR 24[rbp]
	movsd	xmm1, QWORD PTR 56[rbp]
	lea	rsi, 56[rbx]
	lea	rdi, 24[rbx]
	call	CEXP_
	jmp	.L7897
.L9131:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC643[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9132
.L7850:
	mov	BYTE PTR 2[rbx], 1
	test	rbp, rbp
	je	.L7897
	movsd	xmm0, QWORD PTR 24[rbp]
	movsd	xmm1, QWORD PTR 56[rbp]
	lea	rsi, 56[rbx]
	lea	rdi, 24[rbx]
	call	CLOG_
	jmp	.L7897
.L9132:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 7
	lea	rdx, .LC644[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9133
.L7852:
	mov	BYTE PTR 2[rbx], 1
	test	rbp, rbp
	je	.L7897
	movsd	xmm0, QWORD PTR 24[rbp]
	movsd	xmm1, QWORD PTR 56[rbp]
	lea	rsi, 56[rbx]
	lea	rdi, 24[rbx]
	call	CLOG10_
	jmp	.L7897
.L9133:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC645[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9134
.L7854:
	mov	BYTE PTR 2[rbx], 1
	test	rbp, rbp
	je	.L7897
	movsd	xmm0, QWORD PTR 24[rbp]
	movsd	xmm1, QWORD PTR 56[rbp]
	lea	rsi, 56[rbx]
	lea	rdi, 24[rbx]
	call	CSQRT_
	jmp	.L7897
.L9134:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC646[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9135
.L7856:
	mov	BYTE PTR 2[rbx], 1
	test	rbp, rbp
	je	.L7897
	movsd	xmm0, QWORD PTR 24[rbp]
	movsd	xmm1, QWORD PTR 56[rbp]
	lea	rsi, 56[rbx]
	lea	rdi, 24[rbx]
	call	CSIN_
	jmp	.L7897
.L9135:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC647[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9136
.L7858:
	mov	BYTE PTR 2[rbx], 1
	test	rbp, rbp
	je	.L7897
	movsd	xmm0, QWORD PTR 24[rbp]
	movsd	xmm1, QWORD PTR 56[rbp]
	lea	rsi, 56[rbx]
	lea	rdi, 24[rbx]
	call	CCOS_
	jmp	.L7897
.L9136:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 5
	lea	rdx, .LC648[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9137
.L7860:
	mov	BYTE PTR 2[rbx], 1
	test	rbp, rbp
	je	.L7897
	movsd	xmm0, QWORD PTR 24[rbp]
	movsd	xmm1, QWORD PTR 56[rbp]
	lea	rsi, 56[rbx]
	lea	rdi, 24[rbx]
	call	CTAN_
	jmp	.L7897
.L9137:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC649[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9138
.L7862:
	mov	BYTE PTR 2[rbx], 1
	test	rbp, rbp
	je	.L7897
	movsd	xmm0, QWORD PTR 24[rbp]
	movsd	xmm1, QWORD PTR 56[rbp]
	lea	rsi, 56[rbx]
	lea	rdi, 24[rbx]
	call	CSINH_
	jmp	.L7897
.L9138:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC650[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9139
.L7864:
	mov	BYTE PTR 2[rbx], 1
	test	rbp, rbp
	je	.L7897
	movsd	xmm0, QWORD PTR 24[rbp]
	movsd	xmm1, QWORD PTR 56[rbp]
	lea	rsi, 56[rbx]
	lea	rdi, 24[rbx]
	call	CCOSH_
	jmp	.L7897
.L9139:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC651[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9140
.L7866:
	mov	BYTE PTR 2[rbx], 1
	test	rbp, rbp
	je	.L7897
	movsd	xmm0, QWORD PTR 24[rbp]
	movsd	xmm1, QWORD PTR 56[rbp]
	lea	rsi, 56[rbx]
	lea	rdi, 24[rbx]
	call	CTANH_
	jmp	.L7897
.L9140:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC652[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9141
.L7868:
	mov	BYTE PTR 2[rbx], 1
	test	rbp, rbp
	je	.L7897
	movsd	xmm0, QWORD PTR 24[rbp]
	movsd	xmm1, QWORD PTR 56[rbp]
	lea	rsi, 56[rbx]
	lea	rdi, 24[rbx]
	call	CASIN_
	jmp	.L7897
.L9141:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC653[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9142
.L7870:
	mov	BYTE PTR 2[rbx], 1
	test	rbp, rbp
	je	.L7897
	movsd	xmm0, QWORD PTR 24[rbp]
	movsd	xmm1, QWORD PTR 56[rbp]
	lea	rsi, 208[rsp]
	lea	rdi, 176[rsp]
	call	CASIN_
	movsd	xmm0, QWORD PTR .LC143[rip]
	subsd	xmm0, QWORD PTR 176[rsp]
	movsd	QWORD PTR 24[rbx], xmm0
	movsd	xmm0, QWORD PTR 208[rsp]
	xorpd	xmm0, XMMWORD PTR .LC142[rip]
	movsd	QWORD PTR 56[rbx], xmm0
	jmp	.L7897
.L9142:
	mov	rdi, QWORD PTR 8[rsp]
	or	rsi, -1
	mov	ecx, 6
	lea	rdx, .LC654[rip]
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9143
.L7872:
	mov	BYTE PTR 2[rbx], 1
	test	rbp, rbp
	je	.L7897
	movsd	xmm0, QWORD PTR 24[rbp]
	movsd	xmm1, QWORD PTR 56[rbp]
	lea	rsi, 56[rbx]
	lea	rdi, 24[rbx]
	call	CATAN_
	jmp	.L7897
.L9143:
	mov	rdi, QWORD PTR 8[rsp]
	call	PROCFIND_
	mov	QWORD PTR 24[rsp], rax
	test	rax, rax
	js	.L7873
	imul	rax, QWORD PTR 24[rsp], 592
	add	rax, QWORD PTR G_PROCS$[rip]
	movzx	eax, BYTE PTR 48[rax]
	neg	al
	sbb	eax, eax
	test	eax, eax
	jne	.L7875
.L7873:
	mov	rsi, QWORD PTR 8[rsp]
	mov	rdi, QWORD PTR G_ARRAYS$[rip]
	call	ARRAYFIND_
	mov	r14, rax
	test	rax, rax
	je	.L9144
	mov	r13, QWORD PTR 32[rax]
	xor	eax, eax
	cmp	QWORD PTR 160[r15], r13
	setne	al
	neg	eax
	cmp	rbp, 1
	sbb	edx, edx
	or	eax, edx
	jne	.L7888
	movsd	xmm0, QWORD PTR 24[rbp]
	call	floor@PLT
	cmp	r13, 2
	mov	r15, QWORD PTR 56[r14]
	sete	r8b
	cvttsd2si	rbp, xmm0
	xor	eax, eax
	test	r12, r12
	setne	al
	test	eax, r8d
	jne	.L9145
	pxor	xmm0, xmm0
	cvtsi2sd	xmm0, r15
.L7891:
	xor	r9d, r9d
	mov	rdi, QWORD PTR 40[r14]
	cvttsd2si	rcx, xmm0
	cmp	QWORD PTR 48[r14], rbp
	setl	r9b
	xor	eax, eax
	mov	rsi, QWORD PTR 64[r14]
	neg	r9d
	cmp	rdi, rbp
	setg	al
	neg	eax
	or	r9d, eax
	xor	eax, eax
	cmp	rcx, r15
	setl	al
	xor	r10d, r10d
	neg	eax
	cmp	rsi, rcx
	setl	r10b
	neg	r10d
	or	eax, r10d
	test	r8b, r8b
	mov	r8d, 0
	cmove	eax, r8d
	or	eax, r9d
	jne	.L7892
	mov	rax, rbp
	add	rsi, 1
	sub	rax, rdi
	sub	rsi, r15
	cmp	r13, 2
	jne	.L7893
	imul	rax, rsi
	sub	rax, r15
	add	rax, rcx
.L7893:
	cmp	BYTE PTR 24[r14], 0
	jne	.L7895
	mov	BYTE PTR [rbx], 1
	mov	rdx, QWORD PTR 72[r14]
	movsd	xmm0, QWORD PTR [rdx+rax*8]
	movsd	QWORD PTR 24[rbx], xmm0
	jmp	.L7897
.L7892:
	mov	esi, 24
	lea	rdi, .LC412[rip]
.L8904:
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	r15, QWORD PTR 8[rsp]
	xor	edi, edi
	mov	edx, 1
	mov	rsi, r15
	call	fb_PrintString@PLT
	mov	rdi, r15
	call	fb_StrDelete@PLT
	jmp	.L7229
.L7895:
	mov	BYTE PTR [rbx], 0
	imul	rax, rax, 24
	mov	rdi, QWORD PTR 16[rsp]
	xor	r8d, r8d
	add	rax, QWORD PTR 80[r14]
	or	rcx, -1
	or	rsi, -1
	mov	rdx, rax
	call	fb_StrAssign@PLT
	jmp	.L7897
.L9145:
	movsd	xmm0, QWORD PTR 24[r12]
	mov	BYTE PTR 24[rsp], r8b
	call	floor@PLT
	movzx	r8d, BYTE PTR 24[rsp]
	jmp	.L7891
.L7888:
	mov	esi, 38
	lea	rdi, .LC414[rip]
	jmp	.L8904
.L9144:
	mov	esi, 27
	lea	rdi, .LC655[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	rsi, QWORD PTR 8[rsp]
	mov	edx, 1
	xor	edi, edi
	call	fb_PrintString@PLT
	jmp	.L7897
.L7875:
	mov	r12, QWORD PTR 160[r15]
	mov	edi, 1
	mov	esi, 1
	lea	r14, 208[rsp]
	test	r12, r12
	cmovg	rdi, r12
	xor	ebp, ebp
	sal	rdi, 6
	call	calloc@PLT
	mov	ecx, 32
	mov	rdi, r14
	mov	QWORD PTR 16[rsp], rax
	mov	r13, rax
	xor	eax, eax
	rep stosd
	lea	rax, -1[r12]
	mov	QWORD PTR 32[rsp], rax
.L7878:
	mov	rax, QWORD PTR 32[rsp]
	cmp	rbp, rax
	jg	.L7881
	mov	rdi, QWORD PTR 32[r15+rbp*8]
	call	EVALUATE
	test	rax, rax
	je	.L7943
	movzx	edx, BYTE PTR [rax]
	lea	rdi, 32[r13]
	xor	r8d, r8d
	or	rcx, -1
	or	rsi, -1
	mov	BYTE PTR 0[r13], dl
	movzx	edx, BYTE PTR 1[rax]
	mov	BYTE PTR 1[r13], dl
	movzx	edx, BYTE PTR 2[rax]
	mov	BYTE PTR 2[r13], dl
	movzx	edx, BYTE PTR 3[rax]
	mov	BYTE PTR 3[r13], dl
	movsd	xmm0, QWORD PTR 24[rax]
	movsd	QWORD PTR 24[r13], xmm0
	movsd	xmm0, QWORD PTR 56[rax]
	movsd	QWORD PTR 56[r13], xmm0
	mov	rdx, QWORD PTR 8[rax]
	mov	QWORD PTR 8[r13], rdx
	mov	rdx, QWORD PTR 16[rax]
	mov	QWORD PTR 16[r13], rdx
	lea	rdx, 32[rax]
	call	fb_StrAssign@PLT
.L7879:
.L7943:
.L7880:
	mov	QWORD PTR [r14+rbp*8], r13
	add	rbp, 1
	add	r13, 64
	jmp	.L7878
.L7881:
	mov	rdi, QWORD PTR 24[rsp]
	mov	rsi, r14
	mov	rdx, r12
	xor	r14d, r14d
	call	CALLUSERPROC_
	mov	r13, rax
	mov	rax, QWORD PTR 16[rsp]
	lea	r15, 32[rax]
.L7883:
	mov	rax, QWORD PTR 32[rsp]
	cmp	r14, rax
	jg	.L7884
	mov	rdi, r15
	xor	r8d, r8d
	mov	ecx, 1
	or	rsi, -1
	lea	rdx, .LC23[rip]
	add	r14, 1
	add	r15, 64
	call	fb_StrAssign@PLT
	jmp	.L7883
.L7884:
	mov	rdi, QWORD PTR 16[rsp]
	call	free@PLT
	test	r13, r13
	je	.L7897
.L7885:
.L7886:
	mov	rdi, rbx
	mov	rsi, r13
	call	_ZN6VALUETaSERKS_
	mov	rdi, r13
	call	free@PLT
	jmp	.L7897
	.cfi_endproc
.LFE162:
	.size	EVALUATE, .-EVALUATE
	.p2align 4
	.globl	EVALCONDITION
	.type	EVALCONDITION, @function
EVALCONDITION:
.LFB160:
	.cfi_startproc
	endbr64
	sub	rsp, 8
	.cfi_def_cfa_offset 16
	call	EVALUATE
	cmp	BYTE PTR [rax], 0
	je	.L9150
.L9148:
	pxor	xmm0, xmm0
	ucomisd	xmm0, QWORD PTR 24[rax]
	mov	edx, 1
	setp	al
	movzx	eax, al
	cmovne	eax, edx
	add	rsp, 8
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L9150:
	.cfi_restore_state
	lea	rdi, 32[rax]
	mov	rsi, -1
	call	fb_StrLen@PLT
	test	rax, rax
	setg	al
	add	rsp, 8
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE160:
	.size	EVALCONDITION, .-EVALCONDITION
	.p2align 4
	.globl	EXECUTESTMTS
	.type	EXECUTESTMTS, @function
EXECUTESTMTS:
.LFB199:
	.cfi_startproc
	endbr64
.L9152:
	mov	rsi, QWORD PTR [rdi]
	mov	QWORD PTR G_STMTS$[rip], rdi
	mov	QWORD PTR G_CURRSTMT$[rip], 0
	mov	QWORD PTR FORTOP$[rip], -1
	mov	QWORD PTR LOOPTOP$[rip], -1
	mov	QWORD PTR GOSUBTOP$[rip], -1
	test	rsi, rsi
	jle	.L9177
	push	rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	xor	eax, eax
	mov	rdx, QWORD PTR 16[rdi]
	mov	rbx, rdi
	xor	ecx, ecx
	jmp	.L9153
	.p2align 4,,10
	.p2align 3
.L9179:
	call	EXECUTESINGLESTMT
	test	al, al
	jne	.L9178
	mov	rax, QWORD PTR G_CURRSTMT$[rip]
	mov	rsi, QWORD PTR [rbx]
	add	rax, 1
	mov	rdx, rax
	mov	QWORD PTR G_CURRSTMT$[rip], rax
	not	rdx
	shr	rdx, 63
	cmp	rax, rsi
	setl	cl
	test	ecx, edx
	je	.L9158
	mov	rdx, QWORD PTR 16[rbx]
	lea	rcx, 0[0+rax*8]
	mov	rdi, QWORD PTR [rdx+rax*8]
	test	rdi, rdi
	je	.L9153
	mov	rcx, QWORD PTR 24[rdi]
	mov	r8, QWORD PTR [rdi]
	mov	rdx, rcx
	cmp	r8, 12
	not	rdx
	sete	r9b
	shr	rdx, 63
	test	r9d, edx
	jne	.L9173
	mov	rcx, QWORD PTR 8[rdi]
	cmp	r8, 13
	sete	dil
	mov	rdx, rcx
	not	rdx
	shr	rdx, 63
	test	edi, edx
	je	.L9158
.L9173:
	mov	QWORD PTR G_CURRSTMT$[rip], rcx
	mov	rax, rcx
.L9158:
	cmp	rsi, rax
	jle	.L9151
.L9180:
	mov	rdx, QWORD PTR 16[rbx]
	lea	rcx, 0[0+rax*8]
.L9153:
	mov	rdi, QWORD PTR [rdx+rcx]
	test	rdi, rdi
	jne	.L9179
	add	rax, 1
	mov	QWORD PTR G_CURRSTMT$[rip], rax
	cmp	rsi, rax
	jg	.L9180
.L9151:
	pop	rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L9178:
	.cfi_restore_state
	mov	rsi, QWORD PTR [rbx]
	mov	rax, QWORD PTR G_CURRSTMT$[rip]
	jmp	.L9158
	.p2align 4,,10
	.p2align 3
.L9177:
	.cfi_def_cfa_offset 8
	.cfi_restore 3
	ret
	.cfi_endproc
.LFE199:
	.size	EXECUTESTMTS, .-EXECUTESTMTS
	.section	.rodata.str1.1
.LC656:
	.string	"Execution aborted due to "
.LC657:
	.string	" syntax error(s)."
	.text
	.p2align 4
	.globl	INTERPRET_
	.type	INTERPRET_, @function
INTERPRET_:
.LFB200:
	.cfi_startproc
	endbr64
.L9182:
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	xor	edx, edx
	xor	esi, esi
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	mov	rbx, rdi
	mov	edi, 7
	sub	rsp, 40
	.cfi_def_cfa_offset 96
	mov	QWORD PTR G_FGCOLOR$[rip], 7
	mov	QWORD PTR G_BGCOLOR$[rip], 0
	mov	r12, rsp
	call	fb_Color@PLT
	mov	edi, 1
	call	fb_Command@PLT
	mov	rdi, rax
	call	fb_TRIM@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, r12
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	call	fb_Timer@PLT
	xor	edi, edi
	call	fb_Randomize@PLT
	mov	rdi, rbx
	call	TOKENIZE_
	mov	esi, 1
	mov	edi, 24
	mov	rbp, rax
	call	calloc@PLT
	mov	esi, 1
	mov	edi, 3584
	movdqa	xmm1, XMMWORD PTR .LC76[rip]
	mov	rbx, rax
	movups	XMMWORD PTR 8[rax], xmm1
	call	calloc@PLT
	mov	esi, 1
	mov	edi, 24
	mov	QWORD PTR G_VARS$[rip], rbx
	mov	QWORD PTR [rbx], rax
	call	calloc@PLT
	mov	esi, 1
	mov	edi, 3584
	movdqa	xmm2, XMMWORD PTR .LC76[rip]
	mov	rbx, rax
	movups	XMMWORD PTR 8[rax], xmm2
	call	calloc@PLT
	mov	esi, 1
	mov	edi, 24
	mov	QWORD PTR G_LBLS$[rip], rbx
	mov	QWORD PTR [rbx], rax
	call	calloc@PLT
	mov	esi, 1
	mov	edi, 3584
	movdqa	xmm3, XMMWORD PTR .LC76[rip]
	mov	rbx, rax
	movups	XMMWORD PTR 8[rax], xmm3
	call	calloc@PLT
	mov	esi, 1
	mov	edi, 24
	mov	QWORD PTR G_VARTYPES$[rip], rbx
	mov	QWORD PTR [rbx], rax
	call	calloc@PLT
	mov	esi, 1
	mov	edi, 3584
	movdqa	xmm4, XMMWORD PTR .LC76[rip]
	mov	rbx, rax
	movups	XMMWORD PTR 8[rax], xmm4
	call	calloc@PLT
	mov	esi, 1
	mov	edi, 24
	mov	QWORD PTR G_STRVARS$[rip], rbx
	mov	QWORD PTR [rbx], rax
	call	calloc@PLT
	mov	esi, 1
	mov	edi, 22528
	mov	QWORD PTR 8[rax], 256
	mov	rbx, rax
	call	calloc@PLT
	mov	esi, 1
	mov	edi, 24
	mov	QWORD PTR G_ARRAYS$[rip], rbx
	mov	QWORD PTR 16[rbx], rax
	call	calloc@PLT
	mov	esi, 1
	mov	edi, 512
	mov	QWORD PTR 8[rax], 16
	mov	rbx, rax
	call	calloc@PLT
	pxor	xmm0, xmm0
	mov	rdi, rbp
	mov	QWORD PTR G_DICTS$[rip], rbx
	mov	QWORD PTR 16[rbx], rax
	movaps	XMMWORD PTR G_FILEHANDLES$[rip], xmm0
	movaps	XMMWORD PTR G_FILEMODES$[rip], xmm0
	movaps	XMMWORD PTR G_FILEHANDLES$[rip+16], xmm0
	movaps	XMMWORD PTR G_FILEMODES$[rip+16], xmm0
	movaps	XMMWORD PTR G_FILEHANDLES$[rip+32], xmm0
	movaps	XMMWORD PTR G_FILEMODES$[rip+32], xmm0
	movaps	XMMWORD PTR G_FILEHANDLES$[rip+48], xmm0
	movaps	XMMWORD PTR G_FILEMODES$[rip+48], xmm0
	movaps	XMMWORD PTR G_FILEHANDLES$[rip+64], xmm0
	movaps	XMMWORD PTR G_FILEMODES$[rip+64], xmm0
	movaps	XMMWORD PTR G_FILEHANDLES$[rip+80], xmm0
	movaps	XMMWORD PTR G_FILEMODES$[rip+80], xmm0
	movaps	XMMWORD PTR G_FILEHANDLES$[rip+96], xmm0
	movaps	XMMWORD PTR G_FILEMODES$[rip+96], xmm0
	movaps	XMMWORD PTR G_FILEHANDLES$[rip+112], xmm0
	movaps	XMMWORD PTR G_FILEMODES$[rip+112], xmm0
	movaps	XMMWORD PTR G_FILEHANDLES$[rip+128], xmm0
	movaps	XMMWORD PTR G_FILEMODES$[rip+128], xmm0
	movaps	XMMWORD PTR G_FILEHANDLES$[rip+144], xmm0
	movaps	XMMWORD PTR G_FILEMODES$[rip+144], xmm0
	movaps	XMMWORD PTR G_FILEHANDLES$[rip+160], xmm0
	movaps	XMMWORD PTR G_FILEMODES$[rip+160], xmm0
	movaps	XMMWORD PTR G_FILEHANDLES$[rip+176], xmm0
	movaps	XMMWORD PTR G_FILEMODES$[rip+176], xmm0
	movaps	XMMWORD PTR G_FILEHANDLES$[rip+192], xmm0
	movaps	XMMWORD PTR G_FILEMODES$[rip+192], xmm0
	movaps	XMMWORD PTR G_FILEHANDLES$[rip+208], xmm0
	movaps	XMMWORD PTR G_FILEMODES$[rip+208], xmm0
	movaps	XMMWORD PTR G_FILEHANDLES$[rip+224], xmm0
	movaps	XMMWORD PTR G_FILEMODES$[rip+224], xmm0
	movaps	XMMWORD PTR G_FILEHANDLES$[rip+240], xmm0
	movaps	XMMWORD PTR G_FILEMODES$[rip+240], xmm0
	call	PARSER
	mov	rbx, QWORD PTR G_PARSEERROR$[rip]
	mov	r14, rax
	test	rbx, rbx
	je	.L9183
	mov	r15, QWORD PTR G_DATAEXPRCNT$[rip]
	xor	ebx, ebx
	lea	r13, G_DATAEXPRS$[rip]
	sub	r15, 1
	js	.L9185
	.p2align 4,,10
	.p2align 3
.L9184:
	mov	rax, QWORD PTR 0[r13]
	mov	rdi, QWORD PTR [rax+rbx*8]
	test	rdi, rdi
	je	.L9193
	call	FREEEXPR_
	mov	rax, QWORD PTR 0[r13]
	mov	QWORD PTR [rax+rbx*8], 0
.L9193:
.L9194:
.L9195:
	add	rbx, 1
	cmp	r15, rbx
	jge	.L9184
.L9185:
	mov	edx, 2
	xor	esi, esi
	mov	edi, 12
	mov	QWORD PTR G_FGCOLOR$[rip], 12
	call	fb_Color@PLT
	mov	esi, 25
	lea	rdi, .LC656[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	rsi, QWORD PTR G_PARSEERROR$[rip]
	xor	edx, edx
	xor	edi, edi
	call	fb_PrintLongint@PLT
	mov	esi, 17
	lea	rdi, .LC657[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	edx, 2
	xor	esi, esi
	mov	edi, 7
	mov	QWORD PTR G_FGCOLOR$[rip], 7
	call	fb_Color@PLT
.L9192:
	test	r14, r14
	je	.L9197
	mov	rdi, QWORD PTR 16[r14]
	test	rdi, rdi
	je	.L9202
	mov	r13, QWORD PTR [r14]
	sub	r13, 1
	js	.L9199
	xor	ebx, ebx
	.p2align 4,,10
	.p2align 3
.L9201:
	mov	rdi, QWORD PTR [rdi+rbx*8]
	add	rbx, 1
	call	FREESTMT_
	mov	rdi, QWORD PTR 16[r14]
	cmp	r13, rbx
	jge	.L9201
.L9199:
	call	free@PLT
.L9198:
.L9202:
	mov	rdi, r14
	call	free@PLT
.L9197:
	test	rbp, rbp
	je	.L9203
	mov	rdi, QWORD PTR 16[rbp]
	test	rdi, rdi
	je	.L9208
	mov	r13, QWORD PTR 0[rbp]
	sub	r13, 1
	js	.L9205
	xor	r14d, r14d
	lea	rbx, .LC23[rip]
	.p2align 4,,10
	.p2align 3
.L9207:
	mov	rax, r14
	xor	r8d, r8d
	mov	ecx, 1
	mov	rdx, rbx
	sal	rax, 5
	mov	rsi, -1
	add	r14, 1
	add	rdi, rax
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR 16[rbp]
	cmp	r13, r14
	jge	.L9207
.L9205:
	call	free@PLT
.L9204:
.L9208:
	mov	rdi, rbp
	call	free@PLT
.L9203:
	mov	r13, QWORD PTR G_VARS$[rip]
	test	r13, r13
	je	.L9209
	mov	rdi, QWORD PTR 0[r13]
	test	rdi, rdi
	je	.L9214
	mov	r14, QWORD PTR 8[r13]
	sub	r14, 1
	js	.L9211
	xor	ebp, ebp
	xor	r15d, r15d
	lea	rbx, .LC23[rip]
	.p2align 4,,10
	.p2align 3
.L9213:
	add	rdi, rbp
	xor	r8d, r8d
	mov	ecx, 1
	mov	rdx, rbx
	mov	rsi, -1
	add	r15, 1
	call	fb_StrAssign@PLT
	mov	rax, QWORD PTR 0[r13]
	xor	r8d, r8d
	mov	rdx, rbx
	mov	ecx, 1
	mov	rsi, -1
	lea	rdi, 24[rax+rbp]
	add	rbp, 56
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR 0[r13]
	cmp	r14, r15
	jge	.L9213
.L9211:
	call	free@PLT
.L9210:
.L9214:
	mov	rdi, r13
	call	free@PLT
.L9209:
	mov	r13, QWORD PTR G_LBLS$[rip]
	test	r13, r13
	je	.L9215
	mov	rdi, QWORD PTR 0[r13]
	test	rdi, rdi
	je	.L9220
	mov	r14, QWORD PTR 8[r13]
	sub	r14, 1
	js	.L9217
	xor	ebp, ebp
	xor	r15d, r15d
	lea	rbx, .LC23[rip]
	.p2align 4,,10
	.p2align 3
.L9219:
	add	rdi, rbp
	xor	r8d, r8d
	mov	ecx, 1
	mov	rdx, rbx
	mov	rsi, -1
	add	r15, 1
	call	fb_StrAssign@PLT
	mov	rax, QWORD PTR 0[r13]
	xor	r8d, r8d
	mov	rdx, rbx
	mov	ecx, 1
	mov	rsi, -1
	lea	rdi, 24[rax+rbp]
	add	rbp, 56
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR 0[r13]
	cmp	r14, r15
	jge	.L9219
.L9217:
	call	free@PLT
.L9216:
.L9220:
	mov	rdi, r13
	call	free@PLT
.L9215:
	mov	r13, QWORD PTR G_VARTYPES$[rip]
	test	r13, r13
	je	.L9221
	mov	rdi, QWORD PTR 0[r13]
	test	rdi, rdi
	je	.L9226
	mov	r14, QWORD PTR 8[r13]
	sub	r14, 1
	js	.L9223
	xor	ebp, ebp
	xor	r15d, r15d
	lea	rbx, .LC23[rip]
	.p2align 4,,10
	.p2align 3
.L9225:
	add	rdi, rbp
	xor	r8d, r8d
	mov	ecx, 1
	mov	rdx, rbx
	mov	rsi, -1
	add	r15, 1
	call	fb_StrAssign@PLT
	mov	rax, QWORD PTR 0[r13]
	xor	r8d, r8d
	mov	rdx, rbx
	mov	ecx, 1
	mov	rsi, -1
	lea	rdi, 24[rax+rbp]
	add	rbp, 56
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR 0[r13]
	cmp	r14, r15
	jge	.L9225
.L9223:
	call	free@PLT
.L9222:
.L9226:
	mov	rdi, r13
	call	free@PLT
.L9221:
	mov	r13, QWORD PTR G_STRVARS$[rip]
	test	r13, r13
	je	.L9227
	mov	rdi, QWORD PTR 0[r13]
	test	rdi, rdi
	je	.L9232
	mov	r14, QWORD PTR 8[r13]
	sub	r14, 1
	js	.L9229
	xor	ebp, ebp
	xor	r15d, r15d
	lea	rbx, .LC23[rip]
	.p2align 4,,10
	.p2align 3
.L9231:
	add	rdi, rbp
	xor	r8d, r8d
	mov	ecx, 1
	mov	rdx, rbx
	mov	rsi, -1
	add	r15, 1
	call	fb_StrAssign@PLT
	mov	rax, QWORD PTR 0[r13]
	xor	r8d, r8d
	mov	rdx, rbx
	mov	ecx, 1
	mov	rsi, -1
	lea	rdi, 24[rax+rbp]
	add	rbp, 56
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR 0[r13]
	cmp	r14, r15
	jge	.L9231
.L9229:
	call	free@PLT
.L9228:
.L9232:
	mov	rdi, r13
	call	free@PLT
.L9227:
	mov	r13, QWORD PTR G_ARRAYS$[rip]
	test	r13, r13
	je	.L9233
	mov	rdi, QWORD PTR 16[r13]
	test	rdi, rdi
	je	.L9238
	mov	r14, QWORD PTR 0[r13]
	sub	r14, 1
	js	.L9235
	xor	ebp, ebp
	xor	r15d, r15d
	lea	rbx, .LC23[rip]
	.p2align 4,,10
	.p2align 3
.L9237:
	add	rdi, rbp
	add	r15, 1
	call	ARRAYFREEDATA_
	mov	rdi, QWORD PTR 16[r13]
	xor	r8d, r8d
	mov	rdx, rbx
	mov	ecx, 1
	mov	rsi, -1
	add	rdi, rbp
	add	rbp, 88
	call	fb_StrAssign@PLT
	mov	rdi, QWORD PTR 16[r13]
	cmp	r14, r15
	jge	.L9237
.L9235:
	call	free@PLT
.L9234:
.L9238:
	mov	rdi, r13
	call	free@PLT
.L9233:
	mov	rdi, QWORD PTR G_DICTS$[rip]
	lea	rbx, G_FILEHANDLES$[rip]
	lea	rbp, G_FILEMODES$[rip]
	lea	r13, 256[rbx]
	call	DICTLISTDELETE_
	.p2align 4,,10
	.p2align 3
.L9239:
.L9240:
	mov	rdi, QWORD PTR [rbx]
	test	rdi, rdi
	je	.L9243
	call	fb_FileClose@PLT
	mov	QWORD PTR [rbx], 0
	mov	QWORD PTR 0[rbp], 0
.L9241:
.L9242:
.L9243:
	add	rbx, 8
	add	rbp, 8
	cmp	rbx, r13
	jne	.L9239
.L9244:
.L9245:
	mov	rdi, r12
	call	fb_StrDelete@PLT
	add	rsp, 40
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L9183:
	.cfi_restore_state
	mov	r15, QWORD PTR G_DATAEXPRCNT$[rip]
	lea	r13, G_DATAEXPRS$[rip]
	sub	r15, 1
	js	.L9187
	.p2align 4,,10
	.p2align 3
.L9186:
	mov	rax, QWORD PTR 0[r13]
	mov	rdi, QWORD PTR [rax+rbx*8]
	test	rdi, rdi
	je	.L9247
	call	EVALUATE
	mov	rdi, rax
	call	DATAADDVALUE_
	mov	rax, QWORD PTR 0[r13]
	mov	rdi, QWORD PTR [rax+rbx*8]
	call	FREEEXPR_
	mov	rax, QWORD PTR 0[r13]
	mov	QWORD PTR [rax+rbx*8], 0
.L9188:
.L9189:
.L9247:
.L9190:
	add	rbx, 1
	cmp	r15, rbx
	jge	.L9186
.L9187:
	mov	rdi, r14
	call	EXECUTESTMTS
	jmp	.L9192
	.cfi_endproc
.LFE200:
	.size	INTERPRET_, .-INTERPRET_
	.section	.rodata.str1.1
.LC658:
	.string	"--batch"
.LC659:
	.string	"-b"
	.section	.rodata.str1.8
	.align 8
.LC660:
	.string	"Usage: esBASIC [--batch] <script>"
	.align 8
.LC661:
	.string	"Where <script> is a relative path to a .ebs script to run."
	.section	.rodata.str1.1
.LC662:
	.string	"Could not read file: "
.LC663:
	.string	"es>BASIC v0.8.4"
.LC664:
	.string	"Educative & Scientific BASIC"
.LC665:
	.string	"\nLoading "
.LC666:
	.string	"...\n"
.LC669:
	.string	"\nExecution complete."
	.text
	.p2align 4
	.globl	MAIN
	.type	MAIN, @function
MAIN:
.LFB201:
	.cfi_startproc
	endbr64
.L9307:
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	xor	r8d, r8d
	mov	ecx, 1
	lea	rdx, .LC23[rip]
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	mov	rsi, -1
	lea	r15, .LC658[rip]
	lea	r14, .LC659[rip]
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	mov	r12d, 1
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 3304
	.cfi_def_cfa_offset 3360
	lea	r13, 16[rsp]
	lea	rbx, 224[rsp]
	mov	rdi, r13
	call	fb_StrInit@PLT
	jmp	.L9308
	.p2align 4,,10
	.p2align 3
.L9312:
	mov	BYTE PTR G_BATCHMODE$[rip], 1
.L9313:
.L9315:
	mov	rdi, rbx
	add	r12, 1
	call	fb_StrDelete@PLT
.L9308:
	mov	edi, r12d
	call	fb_Command@PLT
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrLen@PLT
	test	rax, rax
	jle	.L9334
	mov	edi, r12d
	call	fb_Command@PLT
	mov	rdi, rax
	call	fb_TRIM@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, rbx
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	xor	esi, esi
	mov	rdi, rbx
	call	fb_StrLcase2@PLT
	mov	ecx, 8
	mov	rdx, r15
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	xor	esi, esi
	mov	rdi, rbx
	mov	ebp, eax
	call	fb_StrLcase2@PLT
	mov	rdx, r14
	mov	ecx, 3
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	cmp	ebp, 1
	mov	edx, eax
	sbb	eax, eax
	cmp	edx, 1
	sbb	edx, edx
	or	eax, edx
	jne	.L9312
	mov	esi, 1
	mov	rdi, rbx
	call	fb_LEFT@PLT
	lea	rdx, .LC43[rip]
	mov	ecx, 2
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	mov	rsi, -1
	mov	rdi, r13
	mov	ebp, eax
	call	fb_StrLen@PLT
	test	ebp, ebp
	mov	rdx, rax
	setne	al
	test	rdx, rdx
	sete	dl
	movzx	edx, dl
	test	edx, eax
	je	.L9315
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdx, rbx
	mov	rdi, r13
	mov	rsi, -1
	call	fb_StrAssign@PLT
	jmp	.L9315
	.p2align 4,,10
	.p2align 3
.L9334:
	mov	rsi, -1
	mov	rdi, r13
	call	fb_StrLen@PLT
	test	rax, rax
	je	.L9335
	mov	rdi, r13
	lea	rbx, 48[rsp]
	call	READFILE_
	xor	r8d, r8d
	mov	rdi, rbx
	mov	rsi, -1
	mov	rdx, rax
	mov	rcx, -1
	call	fb_StrInit@PLT
	mov	rsi, -1
	mov	rdi, rbx
	call	fb_StrLen@PLT
	test	rax, rax
	je	.L9336
	cmp	BYTE PTR G_BATCHMODE$[rip], 0
	je	.L9337
.L9319:
.L9321:
	xor	eax, eax
	mov	ecx, 384
	lea	r12, 112[rsp]
	xor	esi, esi
	lea	rbp, 224[rsp]
	lea	r14, 144[rsp]
	mov	QWORD PTR 208[rsp], 127
	movq	xmm0, rbp
	mov	rdi, rbp
	rep stosq
	punpcklqdq	xmm0, xmm0
	mov	rdi, r13
	movaps	XMMWORD PTR 144[rsp], xmm0
	movdqa	xmm0, XMMWORD PTR .LC667[rip]
	movaps	XMMWORD PTR 160[rsp], xmm0
	movdqa	xmm0, XMMWORD PTR .LC403[rip]
	movaps	XMMWORD PTR 176[rsp], xmm0
	movdqa	xmm0, XMMWORD PTR .LC668[rip]
	movaps	XMMWORD PTR 192[rsp], xmm0
	call	fb_StrLcase2@PLT
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, rbp
	mov	rdx, rax
	mov	rsi, -1
	lea	rbp, 80[rsp]
	call	fb_StrAssign@PLT
	mov	rdi, r13
	mov	QWORD PTR 8[rsp], 1
	call	GETDIRPATH_
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, rbp
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	lea	rcx, 8[rsp]
	mov	rdx, r14
	mov	rsi, rbp
	mov	rdi, rbx
	call	PREPROCESSINCLUDES_
	xor	r8d, r8d
	mov	rcx, -1
	mov	rdi, r12
	mov	rdx, rax
	mov	rsi, -1
	call	fb_StrInit@PLT
	mov	rdi, r12
	call	INTERPRET_
	cmp	BYTE PTR G_BATCHMODE$[rip], 0
	jne	.L9325
	cmp	QWORD PTR G_PARSEERROR$[rip], 0
	je	.L9338
.L9323:
	mov	edx, 2
	xor	esi, esi
	mov	edi, 7
	mov	QWORD PTR G_FGCOLOR$[rip], 7
	call	fb_Color@PLT
.L9322:
.L9325:
	mov	rdi, r12
	call	fb_StrDelete@PLT
	mov	rdi, rbp
	call	fb_StrDelete@PLT
	mov	rdi, r14
	call	fb_ArrayDestructStr@PLT
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	mov	rdi, r13
	call	fb_StrDelete@PLT
	jmp	.L9306
	.p2align 4,,10
	.p2align 3
.L9335:
	mov	edx, 2
	xor	esi, esi
	mov	edi, 11
	call	fb_Color@PLT
	mov	esi, 33
	lea	rdi, .LC660[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	esi, 58
	lea	rdi, .LC661[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edi, edi
	mov	edx, 1
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	rdi, r13
	call	fb_StrDelete@PLT
.L9318:
.L9306:
	add	rsp, 3304
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L9336:
	.cfi_restore_state
.L9317:
	mov	edx, 2
	xor	esi, esi
	mov	edi, 12
	mov	QWORD PTR G_FGCOLOR$[rip], 12
	call	fb_Color@PLT
	mov	esi, 21
	lea	rdi, .LC662[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	edx, 1
	mov	rsi, r13
	xor	edi, edi
	call	fb_PrintString@PLT
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	mov	rdi, r13
	call	fb_StrDelete@PLT
	jmp	.L9306
	.p2align 4,,10
	.p2align 3
.L9337:
.L9320:
	mov	edx, 2
	xor	esi, esi
	mov	edi, 11
	mov	QWORD PTR G_FGCOLOR$[rip], 11
	call	fb_Color@PLT
	mov	esi, 15
	lea	rdi, .LC663[rip]
	lea	rbp, .LC29[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	esi, 28
	lea	rdi, .LC664[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edi, edi
	mov	edx, 1
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	edx, 2
	xor	esi, esi
	mov	edi, 3
	mov	QWORD PTR G_FGCOLOR$[rip], 3
	call	fb_Color@PLT
	mov	esi, 9
	lea	rdi, .LC665[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	rdi, rbp
	mov	esi, 1
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	xor	edx, edx
	mov	rsi, r13
	xor	edi, edi
	call	fb_PrintString@PLT
	mov	rdi, rbp
	mov	esi, 1
	call	fb_StrAllocTempDescZEx@PLT
	xor	edx, edx
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	esi, 4
	lea	rdi, .LC666[rip]
	call	fb_StrAllocTempDescZEx@PLT
	xor	edi, edi
	mov	edx, 1
	mov	rsi, rax
	call	fb_PrintString@PLT
	mov	edx, 2
	xor	esi, esi
	mov	edi, 7
	mov	QWORD PTR G_FGCOLOR$[rip], 7
	call	fb_Color@PLT
	jmp	.L9321
	.p2align 4,,10
	.p2align 3
.L9338:
.L9324:
	mov	edx, 2
	xor	esi, esi
	mov	edi, 10
	mov	QWORD PTR G_FGCOLOR$[rip], 10
	call	fb_Color@PLT
	mov	esi, 20
	lea	rdi, .LC669[rip]
	call	fb_StrAllocTempDescZEx@PLT
	mov	edx, 1
	xor	edi, edi
	mov	rsi, rax
	call	fb_PrintString@PLT
	jmp	.L9323
	.cfi_endproc
.LFE201:
	.size	MAIN, .-MAIN
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB202:
	.cfi_startproc
	endbr64
	push	rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	xor	edx, edx
	call	fb_Init@PLT
	call	MAIN
	mov	edi, 1
	call	fb_Command@PLT
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrLen@PLT
	test	rax, rax
	jle	.L9343
	cmp	BYTE PTR G_BATCHMODE$[rip], 0
	jne	.L9343
	lea	rbx, .LC23[rip]
	.p2align 4,,10
	.p2align 3
.L9341:
	call	fb_Inkey@PLT
	mov	ecx, 1
	mov	rdx, rbx
	mov	rsi, -1
	mov	rdi, rax
	call	fb_StrCompare@PLT
	test	eax, eax
	jne	.L9341
	or	edi, -1
	call	fb_Sleep@PLT
.L9340:
.L9342:
.L9343:
	xor	edi, edi
	call	fb_End@PLT
	xor	eax, eax
	pop	rbx
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE202:
	.size	main, .-main
	.p2align 4
	.type	_GLOBAL__I, @function
_GLOBAL__I:
.LFB265:
	.cfi_startproc
	endbr64
.L9350:
	lea	rax, FORSTACK$[rip]
	pxor	xmm0, xmm0
	lea	rdx, 22528[rax]
	.p2align 4,,10
	.p2align 3
.L9351:
	mov	BYTE PTR [rax], 0
	add	rax, 88
	movups	XMMWORD PTR -80[rax], xmm0
	mov	QWORD PTR -64[rax], 0
	movups	XMMWORD PTR -56[rax], xmm0
	mov	QWORD PTR -40[rax], 0
	mov	QWORD PTR -32[rax], 0
	mov	QWORD PTR -24[rax], 0
	mov	QWORD PTR -16[rax], 0
	mov	QWORD PTR -8[rax], 0
	cmp	rax, rdx
	jne	.L9351
	lea	rax, SELACTIVEVAL$[rip]
	lea	rdx, 4096[rax]
	.p2align 4,,10
	.p2align 3
.L9352:
	mov	rdi, rax
	add	rax, 64
	call	_ZN6VALUETC1Ev
	cmp	rax, rdx
	jne	.L9352
	ret
.L9353:
	.cfi_endproc
.LFE265:
	.size	_GLOBAL__I, .-_GLOBAL__I
	.section	.init_array,"aw"
	.align 8
	.quad	_GLOBAL__I
	.section	.text.exit,"ax",@progbits
	.p2align 4
	.type	_GLOBAL__D, @function
_GLOBAL__D:
.LFB266:
	.cfi_startproc
	endbr64
.L9357:
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	push	rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	lea	rbx, SELACTIVEVAL$[rip+4064]
	lea	rbp, -4096[rbx]
	sub	rsp, 8
	.cfi_def_cfa_offset 32
	.p2align 4,,10
	.p2align 3
.L9358:
	mov	rdi, rbx
	sub	rbx, 64
	call	fb_StrDelete@PLT
	cmp	rbx, rbp
	jne	.L9358
	lea	rbx, FORSTACK$[rip+22472]
	lea	rbp, -22528[rbx]
	.p2align 4,,10
	.p2align 3
.L9359:
	mov	rdi, rbx
	call	fb_StrDelete@PLT
	lea	rdi, -24[rbx]
	sub	rbx, 88
	call	fb_StrDelete@PLT
	cmp	rbx, rbp
	jne	.L9359
	lea	rdx, _ZN8PROCDEFTD1Ev[rip]
	lea	rsi, _ZN8PROCDEFTC1Ev[rip]
	lea	rdi, G_PROCS$[rip]
	call	fb_ArrayEraseObj@PLT
	lea	rdx, _ZN8TYPEDEFTD1Ev[rip]
	lea	rsi, _ZN8TYPEDEFTC1Ev[rip]
	lea	rdi, G_TYPEDEFS$[rip]
	call	fb_ArrayEraseObj@PLT
	add	rsp, 8
	.cfi_def_cfa_offset 24
	lea	rdx, _ZN9DATAITEMTD1Ev[rip]
	lea	rsi, _ZN9DATAITEMTC1Ev[rip]
	pop	rbx
	.cfi_def_cfa_offset 16
	lea	rdi, G_DATAITEMS$[rip]
	pop	rbp
	.cfi_def_cfa_offset 8
	jmp	fb_ArrayEraseObj@PLT
	.cfi_endproc
.LFE266:
	.size	_GLOBAL__D, .-_GLOBAL__D
	.section	.fini_array,"aw"
	.align 8
	.quad	_GLOBAL__D
	.local	IDX$1.0
	.comm	IDX$1.0,8,8
	.local	LABEL$2148$1.1
	.comm	LABEL$2148$1.1,8,8
	.local	G_FILEMODES$
	.comm	G_FILEMODES$,256,32
	.local	G_FILEHANDLES$
	.comm	G_FILEHANDLES$,256,32
	.local	G_BGCOLOR$
	.comm	G_BGCOLOR$,8,8
	.data
	.align 8
	.type	G_FGCOLOR$, @object
	.size	G_FGCOLOR$, 8
G_FGCOLOR$:
	.quad	7
	.align 8
	.type	SELEXECTOP$, @object
	.size	SELEXECTOP$, 8
SELEXECTOP$:
	.quad	-1
	.local	SELMATCHED$
	.comm	SELMATCHED$,64,32
	.local	SELACTIVEVAL$
	.comm	SELACTIVEVAL$,4096,32
	.local	GOSUBTOP$
	.comm	GOSUBTOP$,8,8
	.local	GOSUBLOOPTOP$
	.comm	GOSUBLOOPTOP$,2048,32
	.local	GOSUBFORTOP$
	.comm	GOSUBFORTOP$,2048,32
	.local	GOSUBSTACK$
	.comm	GOSUBSTACK$,2048,32
	.local	LOOPTOP$
	.comm	LOOPTOP$,8,8
	.local	LOOPSTACK$
	.comm	LOOPSTACK$,4096,32
	.local	FORTOP$
	.comm	FORTOP$,8,8
	.local	FORSTACK$
	.comm	FORSTACK$,22528,32
	.local	G_PARSEERROR$
	.comm	G_PARSEERROR$,8,8
	.local	G_CURRSTMT$
	.comm	G_CURRSTMT$,8,8
	.local	G_STMTS$
	.comm	G_STMTS$,8,8
	.local	G_DICTS$
	.comm	G_DICTS$,8,8
	.local	G_ARRAYS$
	.comm	G_ARRAYS$,8,8
	.local	G_LBLS$
	.comm	G_LBLS$,8,8
	.local	G_VARS$
	.comm	G_VARS$,8,8
	.local	G_CALLDEPTH$
	.comm	G_CALLDEPTH$,8,8
	.local	G_CALLSTACK$
	.comm	G_CALLSTACK$,10240,32
	.local	G_PROCCAP$
	.comm	G_PROCCAP$,8,8
	.local	G_PROCCNT$
	.comm	G_PROCCNT$,8,8
	.align 32
	.type	G_PROCS$, @object
	.size	G_PROCS$, 240
G_PROCS$:
	.quad	0
	.quad	0
	.quad	0
	.quad	592
	.quad	0
	.quad	8
	.zero	192
	.local	G_STRVARS$
	.comm	G_STRVARS$,8,8
	.local	G_VARTYPES$
	.comm	G_VARTYPES$,8,8
	.local	G_TYPEDEFCAP$
	.comm	G_TYPEDEFCAP$,8,8
	.local	G_TYPEDEFCNT$
	.comm	G_TYPEDEFCNT$,8,8
	.align 32
	.type	G_TYPEDEFS$, @object
	.size	G_TYPEDEFS$, 240
G_TYPEDEFS$:
	.quad	0
	.quad	0
	.quad	0
	.quad	1824
	.quad	0
	.quad	8
	.zero	192
	.local	G_DATALABELS$
	.comm	G_DATALABELS$,8,8
	.local	G_DATAPTR$
	.comm	G_DATAPTR$,8,8
	.local	G_DATACAP$
	.comm	G_DATACAP$,8,8
	.local	G_DATACNT$
	.comm	G_DATACNT$,8,8
	.align 32
	.type	G_DATAITEMS$, @object
	.size	G_DATAITEMS$, 240
G_DATAITEMS$:
	.quad	0
	.quad	0
	.quad	0
	.quad	64
	.quad	0
	.quad	8
	.zero	192
	.local	G_DATAEXPRCAP$
	.comm	G_DATAEXPRCAP$,8,8
	.local	G_DATAEXPRCNT$
	.comm	G_DATAEXPRCNT$,8,8
	.align 32
	.type	G_DATAEXPRS$, @object
	.size	G_DATAEXPRS$, 240
G_DATAEXPRS$:
	.quad	0
	.quad	0
	.quad	0
	.quad	8
	.quad	0
	.quad	8
	.zero	192
	.local	G_BATCHMODE$
	.comm	G_BATCHMODE$,1,1
	.local	tmp$885
	.comm	tmp$885,32768,32
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC17:
	.long	0
	.long	1127219200
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC18:
	.long	-1
	.long	2147483647
	.long	0
	.long	0
	.section	.rodata.cst8
	.align 8
.LC19:
	.long	0
	.long	1072693248
	.set	.LC20,.LC18
	.section	.rodata.cst16
	.align 16
.LC76:
	.quad	64
	.quad	0
	.section	.rodata.cst8
	.align 8
.LC114:
	.long	0
	.long	1071644672
	.align 8
.LC115:
	.long	0
	.long	1076101120
	.align 8
.LC120:
	.long	0
	.long	-1074790400
	.align 8
.LC125:
	.long	354870542
	.long	1071369083
	.align 8
.LC127:
	.long	0
	.long	1077149696
	.align 8
.LC128:
	.long	0
	.long	-1070333952
	.align 8
.LC129:
	.long	-1
	.long	2146435071
	.align 8
.LC136:
	.long	-1629006314
	.long	1020396463
	.section	.rodata.cst16
	.align 16
.LC142:
	.long	0
	.long	-2147483648
	.long	0
	.long	0
	.section	.rodata.cst8
	.align 8
.LC143:
	.long	1413754136
	.long	1073291771
	.align 8
.LC144:
	.long	0
	.long	-1075838976
	.section	.rodata.cst16
	.align 16
.LC145:
	.quad	2
	.quad	0
	.align 16
.LC147:
	.quad	1
	.quad	0
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC152:
	.long	1065353216
	.section	.rodata.cst16
	.align 16
.LC162:
	.quad	0
	.quad	8
	.align 16
.LC163:
	.quad	1
	.quad	17
	.section	.rodata.cst8
	.align 8
.LC179:
	.long	-2127697391
	.long	1030854553
	.section	.rodata.cst16
	.align 16
.LC308:
	.quad	0
	.quad	1
	.align 16
.LC357:
	.quad	13
	.quad	-1
	.align 16
.LC402:
	.quad	768
	.quad	24
	.align 16
.LC403:
	.quad	1
	.quad	49
	.align 16
.LC404:
	.quad	32
	.quad	0
	.section	.rodata.cst8
	.align 8
.LC479:
	.long	-400107883
	.long	1041313291
	.align 8
.LC481:
	.long	1413754136
	.long	1074340347
	.align 8
.LC482:
	.long	1413754136
	.long	1075388923
	.align 8
.LC483:
	.long	-1961601175
	.long	1074118410
	.align 8
.LC484:
	.long	0
	.long	1018167296
	.section	.rodata.cst16
	.align 16
.LC489:
	.quad	1
	.quad	1
	.align 16
.LC667:
	.quad	3072
	.quad	24
	.align 16
.LC668:
	.quad	128
	.quad	0
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.1) 13.3.0"
	.section	.note.GNU-stack,"",@progbits
	.section	.note.gnu.property,"a"
	.align 8
	.long	1f - 0f
	.long	4f - 1f
	.long	5
0:
	.string	"GNU"
1:
	.align 8
	.long	0xc0000002
	.long	3f - 2f
2:
	.long	0x3
3:
	.align 8
4:
