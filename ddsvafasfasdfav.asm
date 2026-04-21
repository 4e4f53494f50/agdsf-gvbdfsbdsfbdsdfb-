lea		r8, [rsp + 200h]
lea		r9, [rsp + 220h]
mov		rcx, 30h

mov				rax, 5050505050505050h
movq			xmm0, rax
movlhps			xmm0, xmm0	
vbroadcastss	ymm0, xmm0
vbroadcastss	ymm2, xmm0
vpxor			ymm4, ymm4, ymm4
vpxor			ymm5, ymm5, ymm5

mov			rax, QWORD PTR[rsp + 110h]

atestLoop:

	vmovups		ymm1, YMMWORD PTR[r8]
	vmovups		ymm3, YMMWORD PTR[r9]
	
	vpcmpeqb	ymm4, ymm1, ymm0
	vpcmpeqb	ymm5, ymm3, ymm2
	
	vpmovmskb	ecx, ymm4
	test		ecx, ecx
	jnz			foundPInr8
	
	vpmovmskb	ecx, ymm5
	test		ecx, ecx
	jnz			foundPInr9
	
	add			r8, 40h
	add			r9, 40h
	sub			rax, 40h
	test		rax, rax
	jz			notFound
	jmp			atestLoop
	
		foundPInr8:
			
			mov		rdx, 00004550h
			xor		r13, r13
			bsr		r13, rcx
			add		r8, r13
			mov		r13d, DWORD PTR[r8]
			cmp		r13, rdx
			mov		r12, 1
			je		foundPESig
			lea		rdx, aTestLoop
			add		rdx, 26
			jmp		rdx
			
			foundPInr9:
			
			mov		rdx, 00004550h
			xor		r13, r13
			bsr		r13, rcx
			add		r9, r13
			mov		r13d, DWORD PTR[r9]
			cmp		r13, rdx
			xor		r12, r12
			je		foundPESig
			lea		rdx, atestLoop
			add		rdx, 34
			jmp		rdx
		
		
		
	foundPESig:
		
		test	r12, r12
		cmove	rdx, r8
		cmovne	rdx, r9
