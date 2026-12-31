
v34_text_exec.elf:	file format elf64-littleaarch64

Disassembly of section PT_LOAD#0:

fffffff008b40000 <PT_LOAD#0>:
fffffff00c2b06b0: d503237f     	pacibsp
fffffff00c2b06b4: d10183ff     	sub	sp, sp, #0x60
fffffff00c2b06b8: a90357f6     	stp	x22, x21, [sp, #0x30]
fffffff00c2b06bc: a9044ff4     	stp	x20, x19, [sp, #0x40]
fffffff00c2b06c0: a9057bfd     	stp	x29, x30, [sp, #0x50]
fffffff00c2b06c4: 910143fd     	add	x29, sp, #0x50
fffffff00c2b06c8: b81dc3bf     	stur	wzr, [x29, #-0x24]
fffffff00c2b06cc: b0fd8280     	adrp	x0, 0xfffffff007301000
fffffff00c2b06d0: 913c5800     	add	x0, x0, #0xf16
fffffff00c2b06d4: d10093a1     	sub	x1, x29, #0x24
fffffff00c2b06d8: 52800082     	mov	w2, #0x4        // =4
fffffff00c2b06dc: 97fe6057     	bl	0xfffffff00c248838 <PT_LOAD#0+0x3708838>
fffffff00c2b06e0: b85dc3a8     	ldur	w8, [x29, #-0x24]
fffffff00c2b06e4: 7100001f     	cmp	w0, #0x0
fffffff00c2b06e8: 7a411900     	ccmp	w8, #0x1, #0x0, ne
fffffff00c2b06ec: 540022e1     	b.ne	0xfffffff00c2b0b48 <PT_LOAD#0+0x3770b48>
fffffff00c2b06f0: 90003968     	adrp	x8, 0xfffffff00c9dc000 <PT_LOAD#0+0x3e9c000>
fffffff00c2b06f4: 91336108     	add	x8, x8, #0xcd8
fffffff00c2b06f8: 52800029     	mov	w9, #0x1        // =1
fffffff00c2b06fc: b8e98108     	swpal	w9, w8, [x8]
fffffff00c2b0700: 35002248     	cbnz	w8, 0xfffffff00c2b0b48 <PT_LOAD#0+0x3770b48>
fffffff00c2b0704: b0fd8280     	adrp	x0, 0xfffffff007301000
fffffff00c2b0708: 913cb000     	add	x0, x0, #0xf2c
fffffff00c2b070c: 97dbdf46     	bl	0xfffffff00b9a8424 <PT_LOAD#0+0x2e68424>
fffffff00c2b0710: b0fd8280     	adrp	x0, 0xfffffff007301000
fffffff00c2b0714: 913d4000     	add	x0, x0, #0xf50
fffffff00c2b0718: 97dbdf43     	bl	0xfffffff00b9a8424 <PT_LOAD#0+0x2e68424>
fffffff00c2b071c: b0fd8280     	adrp	x0, 0xfffffff007301000
fffffff00c2b0720: 913df400     	add	x0, x0, #0xf7d
fffffff00c2b0724: 97f9129b     	bl	0xfffffff00c0f5190 <PT_LOAD#0+0x35b5190>
fffffff00c2b0728: 35002280     	cbnz	w0, 0xfffffff00c2b0b78 <PT_LOAD#0+0x3770b78>
fffffff00c2b072c: b0fd8280     	adrp	x0, 0xfffffff007301000
fffffff00c2b0730: 913f6800     	add	x0, x0, #0xfda
fffffff00c2b0734: 97dbdf3c     	bl	0xfffffff00b9a8424 <PT_LOAD#0+0x2e68424>
fffffff00c2b0738: d0fd8280     	adrp	x0, 0xfffffff007302000
fffffff00c2b073c: 91001800     	add	x0, x0, #0x6
fffffff00c2b0740: 97dbdf39     	bl	0xfffffff00b9a8424 <PT_LOAD#0+0x2e68424>
fffffff00c2b0744: d0fd8280     	adrp	x0, 0xfffffff007302000
fffffff00c2b0748: 9100d800     	add	x0, x0, #0x36
fffffff00c2b074c: 97f8eb1f     	bl	0xfffffff00c0eb3c8 <PT_LOAD#0+0x35ab3c8>
fffffff00c2b0750: 90003974     	adrp	x20, 0xfffffff00c9dc000 <PT_LOAD#0+0x3e9c000>
fffffff00c2b0754: b4002220     	cbz	x0, 0xfffffff00c2b0b98 <PT_LOAD#0+0x3770b98>
fffffff00c2b0758: aa0003f3     	mov	x19, x0
fffffff00c2b075c: 97f7f98b     	bl	0xfffffff00c0aed88 <PT_LOAD#0+0x356ed88>
fffffff00c2b0760: f9066a80     	str	x0, [x20, #0xcd0]
fffffff00c2b0764: f9400270     	ldr	x16, [x19]
fffffff00c2b0768: aa1303f1     	mov	x17, x19
fffffff00c2b076c: f2f9b431     	movk	x17, #0xcda1, lsl #48
fffffff00c2b0770: dac11a30     	autda	x16, x17
fffffff00c2b0774: aa1003f1     	mov	x17, x16
fffffff00c2b0778: dac147f1     	xpacd	x17
fffffff00c2b077c: eb11021f     	cmp	x16, x17
fffffff00c2b0780: 54000040     	b.eq	0xfffffff00c2b0788 <PT_LOAD#0+0x3770788>
fffffff00c2b0784: d4388e40     	brk	#0xc472
fffffff00c2b0788: f8428e08     	ldr	x8, [x16, #0x28]!
fffffff00c2b078c: aa1303e0     	mov	x0, x19
fffffff00c2b0790: f2e750f0     	movk	x16, #0x3a87, lsl #48
fffffff00c2b0794: d73f0910     	blraa	x8, x16
fffffff00c2b0798: f9466a80     	ldr	x0, [x20, #0xcd0]
fffffff00c2b079c: b4002000     	cbz	x0, 0xfffffff00c2b0b9c <PT_LOAD#0+0x3770b9c>
fffffff00c2b07a0: 97f7f54e     	bl	0xfffffff00c0adcd8 <PT_LOAD#0+0x356dcd8>
fffffff00c2b07a4: 7102401f     	cmp	w0, #0x90
fffffff00c2b07a8: 54001fa1     	b.ne	0xfffffff00c2b0b9c <PT_LOAD#0+0x3770b9c>
fffffff00c2b07ac: d0fd8280     	adrp	x0, 0xfffffff007302000
fffffff00c2b07b0: 91023800     	add	x0, x0, #0x8e
fffffff00c2b07b4: 97dbdf1c     	bl	0xfffffff00b9a8424 <PT_LOAD#0+0x2e68424>
fffffff00c2b07b8: d0fd8280     	adrp	x0, 0xfffffff007302000
fffffff00c2b07bc: 9102f400     	add	x0, x0, #0xbd
fffffff00c2b07c0: 97dbdf19     	bl	0xfffffff00b9a8424 <PT_LOAD#0+0x2e68424>
fffffff00c2b07c4: 94000137     	bl	0xfffffff00c2b0ca0 <PT_LOAD#0+0x3770ca0>
fffffff00c2b07c8: 36002020     	tbz	w0, #0x0, 0xfffffff00c2b0bcc <PT_LOAD#0+0x3770bcc>
fffffff00c2b07cc: d0fd8280     	adrp	x0, 0xfffffff007302000
fffffff00c2b07d0: 9104bc00     	add	x0, x0, #0x12f
fffffff00c2b07d4: 97dbdf14     	bl	0xfffffff00b9a8424 <PT_LOAD#0+0x2e68424>
fffffff00c2b07d8: d0fd8280     	adrp	x0, 0xfffffff007302000
fffffff00c2b07dc: 91056000     	add	x0, x0, #0x158
fffffff00c2b07e0: 97dbdf11     	bl	0xfffffff00b9a8424 <PT_LOAD#0+0x2e68424>
fffffff00c2b07e4: f0fd7ec0     	adrp	x0, 0xfffffff00728b000
fffffff00c2b07e8: 9123b000     	add	x0, x0, #0x8ec
fffffff00c2b07ec: 97f91269     	bl	0xfffffff00c0f5190 <PT_LOAD#0+0x35b5190>
fffffff00c2b07f0: 35001fc0     	cbnz	w0, 0xfffffff00c2b0be8 <PT_LOAD#0+0x3770be8>
fffffff00c2b07f4: d0fd8280     	adrp	x0, 0xfffffff007302000
fffffff00c2b07f8: 9106c800     	add	x0, x0, #0x1b2
fffffff00c2b07fc: 97dbdf0a     	bl	0xfffffff00b9a8424 <PT_LOAD#0+0x2e68424>
fffffff00c2b0800: d0fd8280     	adrp	x0, 0xfffffff007302000
fffffff00c2b0804: 91076400     	add	x0, x0, #0x1d9
fffffff00c2b0808: 97dbdf07     	bl	0xfffffff00b9a8424 <PT_LOAD#0+0x2e68424>
fffffff00c2b080c: 90002fc8     	adrp	x8, 0xfffffff00c8a8000 <PT_LOAD#0+0x3d68000>
fffffff00c2b0810: 9119e108     	add	x8, x8, #0x678
fffffff00c2b0814: 91004100     	add	x0, x8, #0x10
fffffff00c2b0818: 97f7f532     	bl	0xfffffff00c0adce0 <PT_LOAD#0+0x356dce0>
fffffff00c2b081c: b4001f60     	cbz	x0, 0xfffffff00c2b0c08 <PT_LOAD#0+0x3770c08>
fffffff00c2b0820: aa0003f3     	mov	x19, x0
fffffff00c2b0824: d0fd8280     	adrp	x0, 0xfffffff007302000
fffffff00c2b0828: 91090000     	add	x0, x0, #0x240
fffffff00c2b082c: 97dbdefe     	bl	0xfffffff00b9a8424 <PT_LOAD#0+0x2e68424>
fffffff00c2b0830: d0fd8280     	adrp	x0, 0xfffffff007302000
fffffff00c2b0834: 9109a000     	add	x0, x0, #0x268
fffffff00c2b0838: 97dbdefb     	bl	0xfffffff00b9a8424 <PT_LOAD#0+0x2e68424>
fffffff00c2b083c: 97ffeb32     	bl	0xfffffff00c2ab504 <PT_LOAD#0+0x376b504>
fffffff00c2b0840: d0fd8280     	adrp	x0, 0xfffffff007302000
fffffff00c2b0844: 910a5400     	add	x0, x0, #0x295
fffffff00c2b0848: 97dbdef7     	bl	0xfffffff00b9a8424 <PT_LOAD#0+0x2e68424>
fffffff00c2b084c: d0fd8280     	adrp	x0, 0xfffffff007302000
fffffff00c2b0850: 910b0400     	add	x0, x0, #0x2c1
fffffff00c2b0854: 97dbdef4     	bl	0xfffffff00b9a8424 <PT_LOAD#0+0x2e68424>
fffffff00c2b0858: 97ffff73     	bl	0xfffffff00c2b0624 <PT_LOAD#0+0x3770624>
fffffff00c2b085c: d0fd8280     	adrp	x0, 0xfffffff007302000
fffffff00c2b0860: 910bb400     	add	x0, x0, #0x2ed
fffffff00c2b0864: 97dbdef0     	bl	0xfffffff00b9a8424 <PT_LOAD#0+0x2e68424>
fffffff00c2b0868: d0fd8280     	adrp	x0, 0xfffffff007302000
fffffff00c2b086c: 910c6000     	add	x0, x0, #0x318
fffffff00c2b0870: 97dbdeed     	bl	0xfffffff00b9a8424 <PT_LOAD#0+0x2e68424>
fffffff00c2b0874: aa1303e0     	mov	x0, x19
fffffff00c2b0878: 97f7f565     	bl	0xfffffff00c0ade0c <PT_LOAD#0+0x356de0c>
fffffff00c2b087c: 35001d40     	cbnz	w0, 0xfffffff00c2b0c24 <PT_LOAD#0+0x3770c24>
fffffff00c2b0880: d0fd8280     	adrp	x0, 0xfffffff007302000
fffffff00c2b0884: 910df400     	add	x0, x0, #0x37d
fffffff00c2b0888: 97dbdee7     	bl	0xfffffff00b9a8424 <PT_LOAD#0+0x2e68424>
fffffff00c2b088c: d0fd8280     	adrp	x0, 0xfffffff007302000
fffffff00c2b0890: 910e9800     	add	x0, x0, #0x3a6
fffffff00c2b0894: 97dbdee4     	bl	0xfffffff00b9a8424 <PT_LOAD#0+0x2e68424>
fffffff00c2b0898: f0fd81c0     	adrp	x0, 0xfffffff0072eb000
fffffff00c2b089c: 910af000     	add	x0, x0, #0x2bc
fffffff00c2b08a0: d2800001     	mov	x1, #0x0        // =0
fffffff00c2b08a4: 97fa81e0     	bl	0xfffffff00c151024 <PT_LOAD#0+0x3611024>
fffffff00c2b08a8: b40015a0     	cbz	x0, 0xfffffff00c2b0b5c <PT_LOAD#0+0x3770b5c>
fffffff00c2b08ac: d29e4001     	mov	x1, #0xf200     // =61952
fffffff00c2b08b0: f2a540a1     	movk	x1, #0x2a05, lsl #16
fffffff00c2b08b4: f2c00021     	movk	x1, #0x1, lsl #32
fffffff00c2b08b8: aa0003f4     	mov	x20, x0
fffffff00c2b08bc: 97fa8152     	bl	0xfffffff00c150e04 <PT_LOAD#0+0x3610e04>
fffffff00c2b08c0: aa0003f3     	mov	x19, x0
fffffff00c2b08c4: f9400290     	ldr	x16, [x20]
fffffff00c2b08c8: aa1403f1     	mov	x17, x20
fffffff00c2b08cc: f2f9b431     	movk	x17, #0xcda1, lsl #48
fffffff00c2b08d0: dac11a30     	autda	x16, x17
fffffff00c2b08d4: aa1003f1     	mov	x17, x16
fffffff00c2b08d8: dac147f1     	xpacd	x17
fffffff00c2b08dc: eb11021f     	cmp	x16, x17
fffffff00c2b08e0: 54000040     	b.eq	0xfffffff00c2b08e8 <PT_LOAD#0+0x37708e8>
fffffff00c2b08e4: d4388e40     	brk	#0xc472
fffffff00c2b08e8: f8428e08     	ldr	x8, [x16, #0x28]!
fffffff00c2b08ec: aa1403e0     	mov	x0, x20
fffffff00c2b08f0: f2e750f0     	movk	x16, #0x3a87, lsl #48
fffffff00c2b08f4: d73f0910     	blraa	x8, x16
fffffff00c2b08f8: b4001333     	cbz	x19, 0xfffffff00c2b0b5c <PT_LOAD#0+0x3770b5c>
fffffff00c2b08fc: d0fd8280     	adrp	x0, 0xfffffff007302000
fffffff00c2b0900: 91102800     	add	x0, x0, #0x40a
fffffff00c2b0904: 97dbdec8     	bl	0xfffffff00b9a8424 <PT_LOAD#0+0x2e68424>
fffffff00c2b0908: b00036a8     	adrp	x8, 0xfffffff00c985000 <PT_LOAD#0+0x3e45000>
fffffff00c2b090c: 9130c108     	add	x8, x8, #0xc30
fffffff00c2b0910: f9400101     	ldr	x1, [x8]
fffffff00c2b0914: 90fd81a0     	adrp	x0, 0xfffffff0072e4000
fffffff00c2b0918: 9103b800     	add	x0, x0, #0xee
fffffff00c2b091c: d2800002     	mov	x2, #0x0        // =0
fffffff00c2b0920: d2800003     	mov	x3, #0x0        // =0
fffffff00c2b0924: d2800004     	mov	x4, #0x0        // =0
fffffff00c2b0928: 97fa0c22     	bl	0xfffffff00c1339b0 <PT_LOAD#0+0x35f39b0>
fffffff00c2b092c: b4000ee0     	cbz	x0, 0xfffffff00c2b0b08 <PT_LOAD#0+0x3770b08>
fffffff00c2b0930: aa0003f4     	mov	x20, x0
fffffff00c2b0934: f9400010     	ldr	x16, [x0]
fffffff00c2b0938: aa0003f1     	mov	x17, x0
fffffff00c2b093c: f2f9b431     	movk	x17, #0xcda1, lsl #48
fffffff00c2b0940: dac11a30     	autda	x16, x17
fffffff00c2b0944: aa1003f1     	mov	x17, x16
fffffff00c2b0948: dac147f1     	xpacd	x17
fffffff00c2b094c: eb11021f     	cmp	x16, x17
fffffff00c2b0950: 54000040     	b.eq	0xfffffff00c2b0958 <PT_LOAD#0+0x3770958>
fffffff00c2b0954: d4388e40     	brk	#0xc472
fffffff00c2b0958: 910b6208     	add	x8, x16, #0x2d8
fffffff00c2b095c: f9416e09     	ldr	x9, [x16, #0x2d8]
fffffff00c2b0960: b0fd8281     	adrp	x1, 0xfffffff007301000
fffffff00c2b0964: 9134b821     	add	x1, x1, #0xd2e
fffffff00c2b0968: aa0803f1     	mov	x17, x8
fffffff00c2b096c: f2e6f4b1     	movk	x17, #0x37a5, lsl #48
fffffff00c2b0970: d73f0931     	blraa	x9, x17
fffffff00c2b0974: f9400290     	ldr	x16, [x20]
fffffff00c2b0978: aa1403f1     	mov	x17, x20
fffffff00c2b097c: f2f9b431     	movk	x17, #0xcda1, lsl #48
fffffff00c2b0980: dac11a30     	autda	x16, x17
fffffff00c2b0984: aa1003f1     	mov	x17, x16
fffffff00c2b0988: dac147f1     	xpacd	x17
fffffff00c2b098c: eb11021f     	cmp	x16, x17
fffffff00c2b0990: 54000040     	b.eq	0xfffffff00c2b0998 <PT_LOAD#0+0x3770998>
fffffff00c2b0994: d4388e40     	brk	#0xc472
fffffff00c2b0998: b40000c0     	cbz	x0, 0xfffffff00c2b09b0 <PT_LOAD#0+0x37709b0>
fffffff00c2b099c: f8428e08     	ldr	x8, [x16, #0x28]!
fffffff00c2b09a0: aa1403e0     	mov	x0, x20
fffffff00c2b09a4: f2e750f0     	movk	x16, #0x3a87, lsl #48
fffffff00c2b09a8: d73f0910     	blraa	x8, x16
fffffff00c2b09ac: 14000018     	b	0xfffffff00c2b0a0c <PT_LOAD#0+0x3770a0c>
fffffff00c2b09b0: aa1403f6     	mov	x22, x20
fffffff00c2b09b4: f2f9b436     	movk	x22, #0xcda1, lsl #48
fffffff00c2b09b8: 910b6208     	add	x8, x16, #0x2d8
fffffff00c2b09bc: f9416e09     	ldr	x9, [x16, #0x2d8]
fffffff00c2b09c0: 90fd8221     	adrp	x1, 0xfffffff0072f4000
fffffff00c2b09c4: 913a5021     	add	x1, x1, #0xe94
fffffff00c2b09c8: aa1403e0     	mov	x0, x20
fffffff00c2b09cc: aa0803f1     	mov	x17, x8
fffffff00c2b09d0: f2e6f4b1     	movk	x17, #0x37a5, lsl #48
fffffff00c2b09d4: d73f0931     	blraa	x9, x17
fffffff00c2b09d8: aa0003f5     	mov	x21, x0
fffffff00c2b09dc: f9400290     	ldr	x16, [x20]
fffffff00c2b09e0: dac11ad0     	autda	x16, x22
fffffff00c2b09e4: aa1003f1     	mov	x17, x16
fffffff00c2b09e8: dac147f1     	xpacd	x17
fffffff00c2b09ec: eb11021f     	cmp	x16, x17
fffffff00c2b09f0: 54000040     	b.eq	0xfffffff00c2b09f8 <PT_LOAD#0+0x37709f8>
fffffff00c2b09f4: d4388e40     	brk	#0xc472
fffffff00c2b09f8: f8428e08     	ldr	x8, [x16, #0x28]!
fffffff00c2b09fc: aa1403e0     	mov	x0, x20
fffffff00c2b0a00: f2e750f0     	movk	x16, #0x3a87, lsl #48
fffffff00c2b0a04: d73f0910     	blraa	x8, x16
fffffff00c2b0a08: b4000815     	cbz	x21, 0xfffffff00c2b0b08 <PT_LOAD#0+0x3770b08>
fffffff00c2b0a0c: d0fd8280     	adrp	x0, 0xfffffff007302000
fffffff00c2b0a10: 9110d400     	add	x0, x0, #0x435
fffffff00c2b0a14: 97dbde84     	bl	0xfffffff00b9a8424 <PT_LOAD#0+0x2e68424>
fffffff00c2b0a18: b0fd8280     	adrp	x0, 0xfffffff007301000
fffffff00c2b0a1c: 91326800     	add	x0, x0, #0xc9a
fffffff00c2b0a20: 97f7f97d     	bl	0xfffffff00c0af014 <PT_LOAD#0+0x356f014>
fffffff00c2b0a24: f0fddc08     	adrp	x8, 0xfffffff007e33000
fffffff00c2b0a28: 91282108     	add	x8, x8, #0xa08
fffffff00c2b0a2c: f9400101     	ldr	x1, [x8]
fffffff00c2b0a30: 97f7f137     	bl	0xfffffff00c0acf0c <PT_LOAD#0+0x356cf0c>
fffffff00c2b0a34: b4001080     	cbz	x0, 0xfffffff00c2b0c44 <PT_LOAD#0+0x3770c44>
fffffff00c2b0a38: aa0003f4     	mov	x20, x0
fffffff00c2b0a3c: f9400010     	ldr	x16, [x0]
fffffff00c2b0a40: aa0003f1     	mov	x17, x0
fffffff00c2b0a44: f2f9b431     	movk	x17, #0xcda1, lsl #48
fffffff00c2b0a48: dac11a30     	autda	x16, x17
fffffff00c2b0a4c: aa1003f1     	mov	x17, x16
fffffff00c2b0a50: dac147f1     	xpacd	x17
fffffff00c2b0a54: eb11021f     	cmp	x16, x17
fffffff00c2b0a58: 54000040     	b.eq	0xfffffff00c2b0a60 <PT_LOAD#0+0x3770a60>
fffffff00c2b0a5c: d4388e40     	brk	#0xc472
fffffff00c2b0a60: 9109a208     	add	x8, x16, #0x268
fffffff00c2b0a64: f9413609     	ldr	x9, [x16, #0x268]
fffffff00c2b0a68: d2800001     	mov	x1, #0x0        // =0
fffffff00c2b0a6c: aa0803f1     	mov	x17, x8
fffffff00c2b0a70: f2e87551     	movk	x17, #0x43aa, lsl #48
fffffff00c2b0a74: d73f0931     	blraa	x9, x17
fffffff00c2b0a78: 34000f40     	cbz	w0, 0xfffffff00c2b0c60 <PT_LOAD#0+0x3770c60>
fffffff00c2b0a7c: aa1403f5     	mov	x21, x20
fffffff00c2b0a80: f2f9b435     	movk	x21, #0xcda1, lsl #48
fffffff00c2b0a84: f9400290     	ldr	x16, [x20]
fffffff00c2b0a88: dac11ab0     	autda	x16, x21
fffffff00c2b0a8c: aa1003f1     	mov	x17, x16
fffffff00c2b0a90: dac147f1     	xpacd	x17
fffffff00c2b0a94: eb11021f     	cmp	x16, x17
fffffff00c2b0a98: 54000040     	b.eq	0xfffffff00c2b0aa0 <PT_LOAD#0+0x3770aa0>
fffffff00c2b0a9c: d4388e40     	brk	#0xc472
fffffff00c2b0aa0: 911a8208     	add	x8, x16, #0x6a0
fffffff00c2b0aa4: f9435209     	ldr	x9, [x16, #0x6a0]
fffffff00c2b0aa8: aa1403e0     	mov	x0, x20
fffffff00c2b0aac: aa1303e1     	mov	x1, x19
fffffff00c2b0ab0: aa0803f1     	mov	x17, x8
fffffff00c2b0ab4: f2f37d31     	movk	x17, #0x9be9, lsl #48
fffffff00c2b0ab8: d73f0931     	blraa	x9, x17
fffffff00c2b0abc: 34000d80     	cbz	w0, 0xfffffff00c2b0c6c <PT_LOAD#0+0x3770c6c>
fffffff00c2b0ac0: f9400290     	ldr	x16, [x20]
fffffff00c2b0ac4: dac11ab0     	autda	x16, x21
fffffff00c2b0ac8: aa1003f1     	mov	x17, x16
fffffff00c2b0acc: dac147f1     	xpacd	x17
fffffff00c2b0ad0: eb11021f     	cmp	x16, x17
fffffff00c2b0ad4: 54000040     	b.eq	0xfffffff00c2b0adc <PT_LOAD#0+0x3770adc>
fffffff00c2b0ad8: d4388e40     	brk	#0xc472
fffffff00c2b0adc: 9117c208     	add	x8, x16, #0x5f0
fffffff00c2b0ae0: f942fa09     	ldr	x9, [x16, #0x5f0]
fffffff00c2b0ae4: aa1403e0     	mov	x0, x20
fffffff00c2b0ae8: aa1303e1     	mov	x1, x19
fffffff00c2b0aec: aa0803f1     	mov	x17, x8
fffffff00c2b0af0: f2e78d11     	movk	x17, #0x3c68, lsl #48
fffffff00c2b0af4: d73f0931     	blraa	x9, x17
fffffff00c2b0af8: 36000c00     	tbz	w0, #0x0, 0xfffffff00c2b0c78 <PT_LOAD#0+0x3770c78>
fffffff00c2b0afc: d0fd8280     	adrp	x0, 0xfffffff007302000
fffffff00c2b0b00: 91137000     	add	x0, x0, #0x4dc
fffffff00c2b0b04: 97dbde48     	bl	0xfffffff00b9a8424 <PT_LOAD#0+0x2e68424>
fffffff00c2b0b08: f9400270     	ldr	x16, [x19]
fffffff00c2b0b0c: aa1303f1     	mov	x17, x19
fffffff00c2b0b10: f2f9b431     	movk	x17, #0xcda1, lsl #48
fffffff00c2b0b14: dac11a30     	autda	x16, x17
fffffff00c2b0b18: aa1003f1     	mov	x17, x16
fffffff00c2b0b1c: dac147f1     	xpacd	x17
fffffff00c2b0b20: eb11021f     	cmp	x16, x17
fffffff00c2b0b24: 54000040     	b.eq	0xfffffff00c2b0b2c <PT_LOAD#0+0x3770b2c>
fffffff00c2b0b28: d4388e40     	brk	#0xc472
fffffff00c2b0b2c: f8428e08     	ldr	x8, [x16, #0x28]!
fffffff00c2b0b30: aa1303e0     	mov	x0, x19
fffffff00c2b0b34: f2e750f0     	movk	x16, #0x3a87, lsl #48
fffffff00c2b0b38: d73f0910     	blraa	x8, x16
fffffff00c2b0b3c: d0fd8280     	adrp	x0, 0xfffffff007302000
fffffff00c2b0b40: 91141c00     	add	x0, x0, #0x507
fffffff00c2b0b44: 97dbde38     	bl	0xfffffff00b9a8424 <PT_LOAD#0+0x2e68424>
fffffff00c2b0b48: a9457bfd     	ldp	x29, x30, [sp, #0x50]
fffffff00c2b0b4c: a9444ff4     	ldp	x20, x19, [sp, #0x40]
fffffff00c2b0b50: a94357f6     	ldp	x22, x21, [sp, #0x30]
fffffff00c2b0b54: 910183ff     	add	sp, sp, #0x60
fffffff00c2b0b58: d65f0fff     	retab
fffffff00c2b0b5c: b0fd8288     	adrp	x8, 0xfffffff007301000
fffffff00c2b0b60: 913c1108     	add	x8, x8, #0xf04
fffffff00c2b0b64: 528010c9     	mov	w9, #0x86       // =134
fffffff00c2b0b68: a90027e8     	stp	x8, x9, [sp]
fffffff00c2b0b6c: d0fd8280     	adrp	x0, 0xfffffff007302000
fffffff00c2b0b70: 910f4800     	add	x0, x0, #0x3d2
fffffff00c2b0b74: 940012f9     	bl	0xfffffff00c2b5758 <PT_LOAD#0+0x3775758>
fffffff00c2b0b78: 528008c8     	mov	w8, #0x46       // =70
fffffff00c2b0b7c: b0fd8289     	adrp	x9, 0xfffffff007301000
fffffff00c2b0b80: 913c1129     	add	x9, x9, #0xf04
fffffff00c2b0b84: a900a3e9     	stp	x9, x8, [sp, #0x8]
fffffff00c2b0b88: f90003e0     	str	x0, [sp]
fffffff00c2b0b8c: b0fd8280     	adrp	x0, 0xfffffff007301000
fffffff00c2b0b90: 913e7400     	add	x0, x0, #0xf9d
fffffff00c2b0b94: 940012f1     	bl	0xfffffff00c2b5758 <PT_LOAD#0+0x3775758>
fffffff00c2b0b98: f9066a9f     	str	xzr, [x20, #0xcd0]
fffffff00c2b0b9c: f9466a80     	ldr	x0, [x20, #0xcd0]
fffffff00c2b0ba0: b4000040     	cbz	x0, 0xfffffff00c2b0ba8 <PT_LOAD#0+0x3770ba8>
fffffff00c2b0ba4: 97f7f44d     	bl	0xfffffff00c0adcd8 <PT_LOAD#0+0x356dcd8>
fffffff00c2b0ba8: 52800a08     	mov	w8, #0x50       // =80
fffffff00c2b0bac: b0fd8289     	adrp	x9, 0xfffffff007301000
fffffff00c2b0bb0: 913c1129     	add	x9, x9, #0xf04
fffffff00c2b0bb4: a90123e9     	stp	x9, x8, [sp, #0x10]
fffffff00c2b0bb8: 52801208     	mov	w8, #0x90       // =144
fffffff00c2b0bbc: a90023e0     	stp	x0, x8, [sp]
fffffff00c2b0bc0: d0fd8280     	adrp	x0, 0xfffffff007302000
fffffff00c2b0bc4: 91012c00     	add	x0, x0, #0x4b
fffffff00c2b0bc8: 940012e4     	bl	0xfffffff00c2b5758 <PT_LOAD#0+0x3775758>
fffffff00c2b0bcc: b0fd8288     	adrp	x8, 0xfffffff007301000
fffffff00c2b0bd0: 913c1108     	add	x8, x8, #0xf04
fffffff00c2b0bd4: 52800c49     	mov	w9, #0x62       // =98
fffffff00c2b0bd8: a90027e8     	stp	x8, x9, [sp]
fffffff00c2b0bdc: d0fd8280     	adrp	x0, 0xfffffff007302000
fffffff00c2b0be0: 91039c00     	add	x0, x0, #0xe7
fffffff00c2b0be4: 940012dd     	bl	0xfffffff00c2b5758 <PT_LOAD#0+0x3775758>
fffffff00c2b0be8: 52800d08     	mov	w8, #0x68       // =104
fffffff00c2b0bec: b0fd8289     	adrp	x9, 0xfffffff007301000
fffffff00c2b0bf0: 913c1129     	add	x9, x9, #0xf04
fffffff00c2b0bf4: a900a3e9     	stp	x9, x8, [sp, #0x8]
fffffff00c2b0bf8: f90003e0     	str	x0, [sp]
fffffff00c2b0bfc: d0fd8280     	adrp	x0, 0xfffffff007302000
fffffff00c2b0c00: 91060000     	add	x0, x0, #0x180
fffffff00c2b0c04: 940012d5     	bl	0xfffffff00c2b5758 <PT_LOAD#0+0x3775758>
fffffff00c2b0c08: b0fd8288     	adrp	x8, 0xfffffff007301000
fffffff00c2b0c0c: 913c1108     	add	x8, x8, #0xf04
fffffff00c2b0c10: 52800da9     	mov	w9, #0x6d       // =109
fffffff00c2b0c14: a90027e8     	stp	x8, x9, [sp]
fffffff00c2b0c18: d0fd8280     	adrp	x0, 0xfffffff007302000
fffffff00c2b0c1c: 91080800     	add	x0, x0, #0x202
fffffff00c2b0c20: 940012ce     	bl	0xfffffff00c2b5758 <PT_LOAD#0+0x3775758>
fffffff00c2b0c24: 52800fc8     	mov	w8, #0x7e       // =126
fffffff00c2b0c28: b0fd8289     	adrp	x9, 0xfffffff007301000
fffffff00c2b0c2c: 913c1129     	add	x9, x9, #0xf04
fffffff00c2b0c30: a900a3e9     	stp	x9, x8, [sp, #0x8]
fffffff00c2b0c34: f90003e0     	str	x0, [sp]
fffffff00c2b0c38: d0fd8280     	adrp	x0, 0xfffffff007302000
fffffff00c2b0c3c: 910d0800     	add	x0, x0, #0x342
fffffff00c2b0c40: 940012c6     	bl	0xfffffff00c2b5758 <PT_LOAD#0+0x3775758>
fffffff00c2b0c44: b0fd8288     	adrp	x8, 0xfffffff007301000
fffffff00c2b0c48: 913c1108     	add	x8, x8, #0xf04
fffffff00c2b0c4c: 52801669     	mov	w9, #0xb3       // =179
fffffff00c2b0c50: a90027e8     	stp	x8, x9, [sp]
fffffff00c2b0c54: d0fd8280     	adrp	x0, 0xfffffff007302000
fffffff00c2b0c58: 91118400     	add	x0, x0, #0x461
fffffff00c2b0c5c: 940012bf     	bl	0xfffffff00c2b5758 <PT_LOAD#0+0x3775758>
fffffff00c2b0c60: f0fd7ec8     	adrp	x8, 0xfffffff00728b000
fffffff00c2b0c64: 91220508     	add	x8, x8, #0x881
fffffff00c2b0c68: 14000006     	b	0xfffffff00c2b0c80 <PT_LOAD#0+0x3770c80>
fffffff00c2b0c6c: d0fd8288     	adrp	x8, 0xfffffff007302000
fffffff00c2b0c70: 91127908     	add	x8, x8, #0x49e
fffffff00c2b0c74: 14000003     	b	0xfffffff00c2b0c80 <PT_LOAD#0+0x3770c80>
fffffff00c2b0c78: b0fd7c48     	adrp	x8, 0xfffffff007239000
fffffff00c2b0c7c: 91374508     	add	x8, x8, #0xdd1
fffffff00c2b0c80: 528016c9     	mov	w9, #0xb6       // =182
fffffff00c2b0c84: b0fd828a     	adrp	x10, 0xfffffff007301000
fffffff00c2b0c88: 913c114a     	add	x10, x10, #0xf04
fffffff00c2b0c8c: a900a7ea     	stp	x10, x9, [sp, #0x8]
fffffff00c2b0c90: f90003e8     	str	x8, [sp]
fffffff00c2b0c94: d0fd8280     	adrp	x0, 0xfffffff007302000
fffffff00c2b0c98: 91129400     	add	x0, x0, #0x4a5
fffffff00c2b0c9c: 940012af     	bl	0xfffffff00c2b5758 <PT_LOAD#0+0x3775758>
