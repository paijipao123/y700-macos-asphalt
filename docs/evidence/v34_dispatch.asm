
v34_text_exec.elf:	file format elf64-littleaarch64

Disassembly of section PT_LOAD#0:

fffffff008b40000 <PT_LOAD#0>:
fffffff00c110644: d503237f     	pacibsp
fffffff00c110648: d104c3ff     	sub	sp, sp, #0x130
fffffff00c11064c: a90e67fa     	stp	x26, x25, [sp, #0xe0]
fffffff00c110650: a90f5ff8     	stp	x24, x23, [sp, #0xf0]
fffffff00c110654: a91057f6     	stp	x22, x21, [sp, #0x100]
fffffff00c110658: a9114ff4     	stp	x20, x19, [sp, #0x110]
fffffff00c11065c: a9127bfd     	stp	x29, x30, [sp, #0x120]
fffffff00c110660: 910483fd     	add	x29, sp, #0x120
fffffff00c110664: aa0003f3     	mov	x19, x0
fffffff00c110668: f9400c35     	ldr	x21, [x1, #0x18]
fffffff00c11066c: f94002a8     	ldr	x8, [x21]
fffffff00c110670: d286d5c9     	mov	x9, #0x36ae     // =13998
fffffff00c110674: f2a5fea9     	movk	x9, #0x2ff5, lsl #16
fffffff00c110678: f2c50ca9     	movk	x9, #0x2865, lsl #32
fffffff00c11067c: f2f84249     	movk	x9, #0xc212, lsl #48
fffffff00c110680: eb09011f     	cmp	x8, x9
fffffff00c110684: 5400078c     	b.gt	0xfffffff00c110774 <PT_LOAD#0+0x35d0774>
fffffff00c110688: d295f429     	mov	x9, #0xafa1     // =44961
fffffff00c11068c: f2a4a909     	movk	x9, #0x2548, lsl #16
fffffff00c110690: f2dca449     	movk	x9, #0xe522, lsl #32
fffffff00c110694: f2f465c9     	movk	x9, #0xa32e, lsl #48
fffffff00c110698: eb09011f     	cmp	x8, x9
fffffff00c11069c: 54000e2d     	b.le	0xfffffff00c110860 <PT_LOAD#0+0x35d0860>
fffffff00c1106a0: d29b98e9     	mov	x9, #0xdcc7     // =56519
fffffff00c1106a4: f2b29909     	movk	x9, #0x94c8, lsl #16
fffffff00c1106a8: f2c39b69     	movk	x9, #0x1cdb, lsl #32
fffffff00c1106ac: f2f5aea9     	movk	x9, #0xad75, lsl #48
fffffff00c1106b0: eb09011f     	cmp	x8, x9
fffffff00c1106b4: 5400266d     	b.le	0xfffffff00c110b80 <PT_LOAD#0+0x35d0b80>
fffffff00c1106b8: d2971209     	mov	x9, #0xb890     // =47248
fffffff00c1106bc: f2a4d6a9     	movk	x9, #0x26b5, lsl #16
fffffff00c1106c0: f2d91f49     	movk	x9, #0xc8fa, lsl #32
fffffff00c1106c4: f2f66309     	movk	x9, #0xb318, lsl #48
fffffff00c1106c8: eb09011f     	cmp	x8, x9
fffffff00c1106cc: 5400316c     	b.gt	0xfffffff00c110cf8 <PT_LOAD#0+0x35d0cf8>
fffffff00c1106d0: d29b9909     	mov	x9, #0xdcc8     // =56520
fffffff00c1106d4: f2b29909     	movk	x9, #0x94c8, lsl #16
fffffff00c1106d8: f2c39b69     	movk	x9, #0x1cdb, lsl #32
fffffff00c1106dc: f2f5aea9     	movk	x9, #0xad75, lsl #48
fffffff00c1106e0: eb09011f     	cmp	x8, x9
fffffff00c1106e4: 540071e0     	b.eq	0xfffffff00c111520 <PT_LOAD#0+0x35d1520>
fffffff00c1106e8: d28cada9     	mov	x9, #0x656d     // =25965
fffffff00c1106ec: f2b76bc9     	movk	x9, #0xbb5e, lsl #16
fffffff00c1106f0: f2cc3ac9     	movk	x9, #0x61d6, lsl #32
fffffff00c1106f4: f2f5b089     	movk	x9, #0xad84, lsl #48
fffffff00c1106f8: eb09011f     	cmp	x8, x9
fffffff00c1106fc: 54008de0     	b.eq	0xfffffff00c1118b8 <PT_LOAD#0+0x35d18b8>
fffffff00c110700: d2827b89     	mov	x9, #0x13dc     // =5084
fffffff00c110704: f2a77789     	movk	x9, #0x3bbc, lsl #16
fffffff00c110708: f2caca09     	movk	x9, #0x5650, lsl #32
fffffff00c11070c: f2f65869     	movk	x9, #0xb2c3, lsl #48
fffffff00c110710: eb09011f     	cmp	x8, x9
fffffff00c110714: 54009e61     	b.ne	0xfffffff00c111ae0 <PT_LOAD#0+0x35d1ae0>
fffffff00c110718: a9405038     	ldp	x24, x20, [x1]
fffffff00c11071c: 29425c36     	ldp	w22, w23, [x1, #0x10]
fffffff00c110720: d00007d0     	adrp	x16, 0xfffffff00c20a000 <PT_LOAD#0+0x36ca000>
fffffff00c110724: 91069210     	add	x16, x16, #0x1a4
fffffff00c110728: d29507b1     	mov	x17, #0xa83d    // =43069
fffffff00c11072c: dac10230     	pacia	x16, x17
fffffff00c110730: aa1003e1     	mov	x1, x16
fffffff00c110734: aa1303e0     	mov	x0, x19
fffffff00c110738: d2800002     	mov	x2, #0x0        // =0
fffffff00c11073c: 97fe71e5     	bl	0xfffffff00c0aced0 <PT_LOAD#0+0x356ced0>
fffffff00c110740: b400ed60     	cbz	x0, 0xfffffff00c1124ec <PT_LOAD#0+0x35d24ec>
fffffff00c110744: aa0003f0     	mov	x16, x0
fffffff00c110748: d28944f1     	mov	x17, #0x4a27    // =18983
fffffff00c11074c: dac11230     	autia	x16, x17
fffffff00c110750: aa1003f1     	mov	x17, x16
fffffff00c110754: dac143f1     	xpaci	x17
fffffff00c110758: eb11021f     	cmp	x16, x17
fffffff00c11075c: 54000040     	b.eq	0xfffffff00c110764 <PT_LOAD#0+0x35d0764>
fffffff00c110760: d4388e00     	brk	#0xc470
fffffff00c110764: d28a18f1     	mov	x17, #0x50c7    // =20679
fffffff00c110768: dac10230     	pacia	x16, x17
fffffff00c11076c: aa1003e8     	mov	x8, x16
fffffff00c110770: 14000760     	b	0xfffffff00c1124f0 <PT_LOAD#0+0x35d24f0>
fffffff00c110774: d28f84e9     	mov	x9, #0x7c27     // =31783
fffffff00c110778: f2b62689     	movk	x9, #0xb134, lsl #16
fffffff00c11077c: f2c58569     	movk	x9, #0x2c2b, lsl #32
fffffff00c110780: f2fd2e49     	movk	x9, #0xe972, lsl #48
fffffff00c110784: eb09011f     	cmp	x8, x9
fffffff00c110788: 54000d6d     	b.le	0xfffffff00c110934 <PT_LOAD#0+0x35d0934>
fffffff00c11078c: d2849449     	mov	x9, #0x24a2     // =9378
fffffff00c110790: f2af3909     	movk	x9, #0x79c8, lsl #16
fffffff00c110794: f2db1a89     	movk	x9, #0xd8d4, lsl #32
fffffff00c110798: f2fec109     	movk	x9, #0xf608, lsl #48
fffffff00c11079c: eb09011f     	cmp	x8, x9
fffffff00c1107a0: 540024ed     	b.le	0xfffffff00c110c3c <PT_LOAD#0+0x35d0c3c>
fffffff00c1107a4: d28218e9     	mov	x9, #0x10c7     // =4295
fffffff00c1107a8: f2b24f09     	movk	x9, #0x9278, lsl #16
fffffff00c1107ac: f2d2bb29     	movk	x9, #0x95d9, lsl #32
fffffff00c1107b0: f2fef4a9     	movk	x9, #0xf7a5, lsl #48
fffffff00c1107b4: eb09011f     	cmp	x8, x9
fffffff00c1107b8: 54002f2c     	b.gt	0xfffffff00c110d9c <PT_LOAD#0+0x35d0d9c>
fffffff00c1107bc: d2849469     	mov	x9, #0x24a3     // =9379
fffffff00c1107c0: f2af3909     	movk	x9, #0x79c8, lsl #16
fffffff00c1107c4: f2db1a89     	movk	x9, #0xd8d4, lsl #32
fffffff00c1107c8: f2fec109     	movk	x9, #0xf608, lsl #48
fffffff00c1107cc: eb09011f     	cmp	x8, x9
fffffff00c1107d0: 54006d60     	b.eq	0xfffffff00c11157c <PT_LOAD#0+0x35d157c>
fffffff00c1107d4: d296ed29     	mov	x9, #0xb769     // =46953
fffffff00c1107d8: f2beb3a9     	movk	x9, #0xf59d, lsl #16
fffffff00c1107dc: f2dd87a9     	movk	x9, #0xec3d, lsl #32
fffffff00c1107e0: f2fec589     	movk	x9, #0xf62c, lsl #48
fffffff00c1107e4: eb09011f     	cmp	x8, x9
fffffff00c1107e8: 54008960     	b.eq	0xfffffff00c111914 <PT_LOAD#0+0x35d1914>
fffffff00c1107ec: d29db389     	mov	x9, #0xed9c     // =60828
fffffff00c1107f0: f2b97129     	movk	x9, #0xcb89, lsl #16
fffffff00c1107f4: f2ddffe9     	movk	x9, #0xefff, lsl #32
fffffff00c1107f8: f2fecd29     	movk	x9, #0xf669, lsl #48
fffffff00c1107fc: eb09011f     	cmp	x8, x9
fffffff00c110800: 54009701     	b.ne	0xfffffff00c111ae0 <PT_LOAD#0+0x35d1ae0>
fffffff00c110804: a9405038     	ldp	x24, x20, [x1]
fffffff00c110808: 29425c36     	ldp	w22, w23, [x1, #0x10]
fffffff00c11080c: b00007d0     	adrp	x16, 0xfffffff00c209000 <PT_LOAD#0+0x36c9000>
fffffff00c110810: 911d2210     	add	x16, x16, #0x748
fffffff00c110814: d29507b1     	mov	x17, #0xa83d    // =43069
fffffff00c110818: dac10230     	pacia	x16, x17
fffffff00c11081c: aa1003e1     	mov	x1, x16
fffffff00c110820: aa1303e0     	mov	x0, x19
fffffff00c110824: d2800002     	mov	x2, #0x0        // =0
fffffff00c110828: 97fe71aa     	bl	0xfffffff00c0aced0 <PT_LOAD#0+0x356ced0>
fffffff00c11082c: b400e8a0     	cbz	x0, 0xfffffff00c112540 <PT_LOAD#0+0x35d2540>
fffffff00c110830: aa0003f0     	mov	x16, x0
fffffff00c110834: d28944f1     	mov	x17, #0x4a27    // =18983
fffffff00c110838: dac11230     	autia	x16, x17
fffffff00c11083c: aa1003f1     	mov	x17, x16
fffffff00c110840: dac143f1     	xpaci	x17
fffffff00c110844: eb11021f     	cmp	x16, x17
fffffff00c110848: 54000040     	b.eq	0xfffffff00c110850 <PT_LOAD#0+0x35d0850>
fffffff00c11084c: d4388e00     	brk	#0xc470
fffffff00c110850: d28725d1     	mov	x17, #0x392e    // =14638
fffffff00c110854: dac10230     	pacia	x16, x17
fffffff00c110858: aa1003e8     	mov	x8, x16
fffffff00c11085c: 1400073a     	b	0xfffffff00c112544 <PT_LOAD#0+0x35d2544>
fffffff00c110860: d28057a9     	mov	x9, #0x2bd      // =701
fffffff00c110864: f2b3c7e9     	movk	x9, #0x9e3f, lsl #16
fffffff00c110868: f2dbdea9     	movk	x9, #0xdef5, lsl #32
fffffff00c11086c: f2f0bb29     	movk	x9, #0x85d9, lsl #48
fffffff00c110870: eb09011f     	cmp	x8, x9
fffffff00c110874: 54000cac     	b.gt	0xfffffff00c110a08 <PT_LOAD#0+0x35d0a08>
fffffff00c110878: d28a6c29     	mov	x9, #0x5361     // =21345
fffffff00c11087c: f2a5f169     	movk	x9, #0x2f8b, lsl #16
fffffff00c110880: f2d91f29     	movk	x9, #0xc8f9, lsl #32
fffffff00c110884: f2f067c9     	movk	x9, #0x833e, lsl #48
fffffff00c110888: eb09011f     	cmp	x8, x9
fffffff00c11088c: 54002dad     	b.le	0xfffffff00c110e40 <PT_LOAD#0+0x35d0e40>
fffffff00c110890: d28a6c49     	mov	x9, #0x5362     // =21346
fffffff00c110894: f2a5f169     	movk	x9, #0x2f8b, lsl #16
fffffff00c110898: f2d91f29     	movk	x9, #0xc8f9, lsl #32
fffffff00c11089c: f2f067c9     	movk	x9, #0x833e, lsl #48
fffffff00c1108a0: eb09011f     	cmp	x8, x9
fffffff00c1108a4: 54004720     	b.eq	0xfffffff00c111188 <PT_LOAD#0+0x35d1188>
fffffff00c1108a8: d28a60a9     	mov	x9, #0x5305     // =21253
fffffff00c1108ac: f2bcdee9     	movk	x9, #0xe6f7, lsl #16
fffffff00c1108b0: f2c31be9     	movk	x9, #0x18df, lsl #32
fffffff00c1108b4: f2f08b89     	movk	x9, #0x845c, lsl #48
fffffff00c1108b8: eb09011f     	cmp	x8, x9
fffffff00c1108bc: 540057a0     	b.eq	0xfffffff00c1113b0 <PT_LOAD#0+0x35d13b0>
fffffff00c1108c0: d29fe349     	mov	x9, #0xff1a     // =65306
fffffff00c1108c4: f2b0d8e9     	movk	x9, #0x86c7, lsl #16
fffffff00c1108c8: f2dddae9     	movk	x9, #0xeed7, lsl #32
fffffff00c1108cc: f2f0a129     	movk	x9, #0x8509, lsl #48
fffffff00c1108d0: eb09011f     	cmp	x8, x9
fffffff00c1108d4: 54009061     	b.ne	0xfffffff00c111ae0 <PT_LOAD#0+0x35d1ae0>
fffffff00c1108d8: ad400420     	ldp	q0, q1, [x1]
fffffff00c1108dc: ad0307e0     	stp	q0, q1, [sp, #0x60]
fffffff00c1108e0: d0000750     	adrp	x16, 0xfffffff00c1fa000 <PT_LOAD#0+0x36ba000>
fffffff00c1108e4: 9133f210     	add	x16, x16, #0xcfc
fffffff00c1108e8: d29507b1     	mov	x17, #0xa83d    // =43069
fffffff00c1108ec: dac10230     	pacia	x16, x17
fffffff00c1108f0: aa1003e1     	mov	x1, x16
fffffff00c1108f4: aa1303e0     	mov	x0, x19
fffffff00c1108f8: d2800002     	mov	x2, #0x0        // =0
fffffff00c1108fc: 97fe7175     	bl	0xfffffff00c0aced0 <PT_LOAD#0+0x356ced0>
fffffff00c110900: b4009a00     	cbz	x0, 0xfffffff00c111c40 <PT_LOAD#0+0x35d1c40>
fffffff00c110904: aa0003f0     	mov	x16, x0
fffffff00c110908: d28944f1     	mov	x17, #0x4a27    // =18983
fffffff00c11090c: dac11230     	autia	x16, x17
fffffff00c110910: aa1003f1     	mov	x17, x16
fffffff00c110914: dac143f1     	xpaci	x17
fffffff00c110918: eb11021f     	cmp	x16, x17
fffffff00c11091c: 54000040     	b.eq	0xfffffff00c110924 <PT_LOAD#0+0x35d0924>
fffffff00c110920: d4388e00     	brk	#0xc470
fffffff00c110924: d292d4f1     	mov	x17, #0x96a7    // =38567
fffffff00c110928: dac10230     	pacia	x16, x17
fffffff00c11092c: aa1003e2     	mov	x2, x16
fffffff00c110930: 140004c5     	b	0xfffffff00c111c44 <PT_LOAD#0+0x35d1c44>
fffffff00c110934: d29093e9     	mov	x9, #0x849f     // =33951
fffffff00c110938: f2a72a89     	movk	x9, #0x3954, lsl #16
fffffff00c11093c: f2d9f869     	movk	x9, #0xcfc3, lsl #32
fffffff00c110940: f2fb6ea9     	movk	x9, #0xdb75, lsl #48
fffffff00c110944: eb09011f     	cmp	x8, x9
fffffff00c110948: 54000bec     	b.gt	0xfffffff00c110ac4 <PT_LOAD#0+0x35d0ac4>
fffffff00c11094c: d29994a9     	mov	x9, #0xcca5     // =52389
fffffff00c110950: f2baafc9     	movk	x9, #0xd57e, lsl #16
fffffff00c110954: f2dfbce9     	movk	x9, #0xfde7, lsl #32
fffffff00c110958: f2fa4009     	movk	x9, #0xd200, lsl #48
fffffff00c11095c: eb09011f     	cmp	x8, x9
fffffff00c110960: 54002b6d     	b.le	0xfffffff00c110ecc <PT_LOAD#0+0x35d0ecc>
fffffff00c110964: d29994c9     	mov	x9, #0xcca6     // =52390
fffffff00c110968: f2baafc9     	movk	x9, #0xd57e, lsl #16
fffffff00c11096c: f2dfbce9     	movk	x9, #0xfde7, lsl #32
fffffff00c110970: f2fa4009     	movk	x9, #0xd200, lsl #48
fffffff00c110974: eb09011f     	cmp	x8, x9
fffffff00c110978: 54004360     	b.eq	0xfffffff00c1111e4 <PT_LOAD#0+0x35d11e4>
fffffff00c11097c: d2922c49     	mov	x9, #0x9162     // =37218
fffffff00c110980: f2a2ade9     	movk	x9, #0x156f, lsl #16
fffffff00c110984: f2ca7d49     	movk	x9, #0x53ea, lsl #32
fffffff00c110988: f2fb14e9     	movk	x9, #0xd8a7, lsl #48
fffffff00c11098c: eb09011f     	cmp	x8, x9
fffffff00c110990: 540053e0     	b.eq	0xfffffff00c11140c <PT_LOAD#0+0x35d140c>
fffffff00c110994: d2843609     	mov	x9, #0x21b0     // =8624
fffffff00c110998: f2a33a69     	movk	x9, #0x19d3, lsl #16
fffffff00c11099c: f2d60c89     	movk	x9, #0xb064, lsl #32
fffffff00c1109a0: f2fb5bc9     	movk	x9, #0xdade, lsl #48
fffffff00c1109a4: eb09011f     	cmp	x8, x9
fffffff00c1109a8: 540089c1     	b.ne	0xfffffff00c111ae0 <PT_LOAD#0+0x35d1ae0>
fffffff00c1109ac: a9405039     	ldp	x25, x20, [x1]
fffffff00c1109b0: 29426037     	ldp	w23, w24, [x1, #0x10]
fffffff00c1109b4: f0000750     	adrp	x16, 0xfffffff00c1fb000 <PT_LOAD#0+0x36bb000>
fffffff00c1109b8: 91315210     	add	x16, x16, #0xc54
fffffff00c1109bc: d29507b1     	mov	x17, #0xa83d    // =43069
fffffff00c1109c0: dac10230     	pacia	x16, x17
fffffff00c1109c4: aa1003e1     	mov	x1, x16
fffffff00c1109c8: aa1303e0     	mov	x0, x19
fffffff00c1109cc: d2800002     	mov	x2, #0x0        // =0
fffffff00c1109d0: 97fe7140     	bl	0xfffffff00c0aced0 <PT_LOAD#0+0x356ced0>
fffffff00c1109d4: b4009400     	cbz	x0, 0xfffffff00c111c54 <PT_LOAD#0+0x35d1c54>
fffffff00c1109d8: aa0003f0     	mov	x16, x0
fffffff00c1109dc: d28944f1     	mov	x17, #0x4a27    // =18983
fffffff00c1109e0: dac11230     	autia	x16, x17
fffffff00c1109e4: aa1003f1     	mov	x17, x16
fffffff00c1109e8: dac143f1     	xpaci	x17
fffffff00c1109ec: eb11021f     	cmp	x16, x17
fffffff00c1109f0: 54000040     	b.eq	0xfffffff00c1109f8 <PT_LOAD#0+0x35d09f8>
fffffff00c1109f4: d4388e00     	brk	#0xc470
fffffff00c1109f8: d29c9fd1     	mov	x17, #0xe4fe    // =58622
fffffff00c1109fc: dac10230     	pacia	x16, x17
fffffff00c110a00: aa1003f6     	mov	x22, x16
fffffff00c110a04: 14000495     	b	0xfffffff00c111c58 <PT_LOAD#0+0x35d1c58>
fffffff00c110a08: d2994b29     	mov	x9, #0xca59     // =51801
fffffff00c110a0c: f2bd3649     	movk	x9, #0xe9b2, lsl #16
fffffff00c110a10: f2da3f89     	movk	x9, #0xd1fc, lsl #32
fffffff00c110a14: f2f22ca9     	movk	x9, #0x9165, lsl #48
fffffff00c110a18: eb09011f     	cmp	x8, x9
fffffff00c110a1c: 540029ed     	b.le	0xfffffff00c110f58 <PT_LOAD#0+0x35d0f58>
fffffff00c110a20: d2994b49     	mov	x9, #0xca5a     // =51802
fffffff00c110a24: f2bd3649     	movk	x9, #0xe9b2, lsl #16
fffffff00c110a28: f2da3f89     	movk	x9, #0xd1fc, lsl #32
fffffff00c110a2c: f2f22ca9     	movk	x9, #0x9165, lsl #48
fffffff00c110a30: eb09011f     	cmp	x8, x9
fffffff00c110a34: 54004060     	b.eq	0xfffffff00c111240 <PT_LOAD#0+0x35d1240>
fffffff00c110a38: d29ef929     	mov	x9, #0xf7c9     // =63433
fffffff00c110a3c: f2bfa529     	movk	x9, #0xfd29, lsl #16
fffffff00c110a40: f2cb6909     	movk	x9, #0x5b48, lsl #32
fffffff00c110a44: f2f2a229     	movk	x9, #0x9511, lsl #48
fffffff00c110a48: eb09011f     	cmp	x8, x9
fffffff00c110a4c: 540050e0     	b.eq	0xfffffff00c111468 <PT_LOAD#0+0x35d1468>
fffffff00c110a50: d293f4a9     	mov	x9, #0x9fa5     // =40869
fffffff00c110a54: f2a388a9     	movk	x9, #0x1c45, lsl #16
fffffff00c110a58: f2c2a089     	movk	x9, #0x1504, lsl #32
fffffff00c110a5c: f2f31ce9     	movk	x9, #0x98e7, lsl #48
fffffff00c110a60: eb09011f     	cmp	x8, x9
fffffff00c110a64: 540083e1     	b.ne	0xfffffff00c111ae0 <PT_LOAD#0+0x35d1ae0>
fffffff00c110a68: a9405039     	ldp	x25, x20, [x1]
fffffff00c110a6c: 29426037     	ldp	w23, w24, [x1, #0x10]
fffffff00c110a70: 900007f0     	adrp	x16, 0xfffffff00c20c000 <PT_LOAD#0+0x36cc000>
fffffff00c110a74: 9115c210     	add	x16, x16, #0x570
fffffff00c110a78: d29507b1     	mov	x17, #0xa83d    // =43069
fffffff00c110a7c: dac10230     	pacia	x16, x17
fffffff00c110a80: aa1003e1     	mov	x1, x16
fffffff00c110a84: aa1303e0     	mov	x0, x19
fffffff00c110a88: d2800002     	mov	x2, #0x0        // =0
fffffff00c110a8c: 97fe7111     	bl	0xfffffff00c0aced0 <PT_LOAD#0+0x356ced0>
fffffff00c110a90: b40090e0     	cbz	x0, 0xfffffff00c111cac <PT_LOAD#0+0x35d1cac>
fffffff00c110a94: aa0003f0     	mov	x16, x0
fffffff00c110a98: d28944f1     	mov	x17, #0x4a27    // =18983
fffffff00c110a9c: dac11230     	autia	x16, x17
fffffff00c110aa0: aa1003f1     	mov	x17, x16
fffffff00c110aa4: dac143f1     	xpaci	x17
fffffff00c110aa8: eb11021f     	cmp	x16, x17
fffffff00c110aac: 54000040     	b.eq	0xfffffff00c110ab4 <PT_LOAD#0+0x35d0ab4>
fffffff00c110ab0: d4388e00     	brk	#0xc470
fffffff00c110ab4: d29c9fd1     	mov	x17, #0xe4fe    // =58622
fffffff00c110ab8: dac10230     	pacia	x16, x17
fffffff00c110abc: aa1003f6     	mov	x22, x16
fffffff00c110ac0: 1400047c     	b	0xfffffff00c111cb0 <PT_LOAD#0+0x35d1cb0>
fffffff00c110ac4: d28b1d49     	mov	x9, #0x58ea     // =22762
fffffff00c110ac8: f2b992e9     	movk	x9, #0xcc97, lsl #16
fffffff00c110acc: f2cb5709     	movk	x9, #0x5ab8, lsl #32
fffffff00c110ad0: f2fbd3e9     	movk	x9, #0xde9f, lsl #48
fffffff00c110ad4: eb09011f     	cmp	x8, x9
fffffff00c110ad8: 5400286d     	b.le	0xfffffff00c110fe4 <PT_LOAD#0+0x35d0fe4>
fffffff00c110adc: d28b1d69     	mov	x9, #0x58eb     // =22763
fffffff00c110ae0: f2b992e9     	movk	x9, #0xcc97, lsl #16
fffffff00c110ae4: f2cb5709     	movk	x9, #0x5ab8, lsl #32
fffffff00c110ae8: f2fbd3e9     	movk	x9, #0xde9f, lsl #48
fffffff00c110aec: eb09011f     	cmp	x8, x9
fffffff00c110af0: 54003d60     	b.eq	0xfffffff00c11129c <PT_LOAD#0+0x35d129c>
fffffff00c110af4: d29c1389     	mov	x9, #0xe09c     // =57500
fffffff00c110af8: f2ad1769     	movk	x9, #0x68bb, lsl #16
fffffff00c110afc: f2cdb7a9     	movk	x9, #0x6dbd, lsl #32
fffffff00c110b00: f2fc3489     	movk	x9, #0xe1a4, lsl #48
fffffff00c110b04: eb09011f     	cmp	x8, x9
fffffff00c110b08: 54004de0     	b.eq	0xfffffff00c1114c4 <PT_LOAD#0+0x35d14c4>
fffffff00c110b0c: d29c3789     	mov	x9, #0xe1bc     // =57788
fffffff00c110b10: f2ae7b49     	movk	x9, #0x73da, lsl #16
fffffff00c110b14: f2d5d049     	movk	x9, #0xae82, lsl #32
fffffff00c110b18: f2fcc109     	movk	x9, #0xe608, lsl #48
fffffff00c110b1c: eb09011f     	cmp	x8, x9
fffffff00c110b20: 54007e01     	b.ne	0xfffffff00c111ae0 <PT_LOAD#0+0x35d1ae0>
fffffff00c110b24: ad400420     	ldp	q0, q1, [x1]
fffffff00c110b28: ad3d07a0     	stp	q0, q1, [x29, #-0x60]
fffffff00c110b2c: f0000750     	adrp	x16, 0xfffffff00c1fb000 <PT_LOAD#0+0x36bb000>
fffffff00c110b30: 9118e210     	add	x16, x16, #0x638
fffffff00c110b34: d29507b1     	mov	x17, #0xa83d    // =43069
fffffff00c110b38: dac10230     	pacia	x16, x17
fffffff00c110b3c: aa1003e1     	mov	x1, x16
fffffff00c110b40: aa1303e0     	mov	x0, x19
fffffff00c110b44: d2800002     	mov	x2, #0x0        // =0
fffffff00c110b48: 97fe70e2     	bl	0xfffffff00c0aced0 <PT_LOAD#0+0x356ced0>
fffffff00c110b4c: b4008e60     	cbz	x0, 0xfffffff00c111d18 <PT_LOAD#0+0x35d1d18>
fffffff00c110b50: aa0003f0     	mov	x16, x0
fffffff00c110b54: d28944f1     	mov	x17, #0x4a27    // =18983
fffffff00c110b58: dac11230     	autia	x16, x17
fffffff00c110b5c: aa1003f1     	mov	x17, x16
fffffff00c110b60: dac143f1     	xpaci	x17
fffffff00c110b64: eb11021f     	cmp	x16, x17
fffffff00c110b68: 54000040     	b.eq	0xfffffff00c110b70 <PT_LOAD#0+0x35d0b70>
fffffff00c110b6c: d4388e00     	brk	#0xc470
fffffff00c110b70: d29795b1     	mov	x17, #0xbcad    // =48301
fffffff00c110b74: dac10230     	pacia	x16, x17
fffffff00c110b78: aa1003e2     	mov	x2, x16
fffffff00c110b7c: 14000468     	b	0xfffffff00c111d1c <PT_LOAD#0+0x35d1d1c>
fffffff00c110b80: d2927e29     	mov	x9, #0x93f1     // =37873
fffffff00c110b84: f2bcdac9     	movk	x9, #0xe6d6, lsl #16
fffffff00c110b88: f2cedba9     	movk	x9, #0x76dd, lsl #32
fffffff00c110b8c: f2f56de9     	movk	x9, #0xab6f, lsl #48
fffffff00c110b90: eb09011f     	cmp	x8, x9
fffffff00c110b94: 540026ed     	b.le	0xfffffff00c111070 <PT_LOAD#0+0x35d1070>
fffffff00c110b98: d2927e49     	mov	x9, #0x93f2     // =37874
fffffff00c110b9c: f2bcdac9     	movk	x9, #0xe6d6, lsl #16
fffffff00c110ba0: f2cedba9     	movk	x9, #0x76dd, lsl #32
fffffff00c110ba4: f2f56de9     	movk	x9, #0xab6f, lsl #48
fffffff00c110ba8: eb09011f     	cmp	x8, x9
fffffff00c110bac: 54003a60     	b.eq	0xfffffff00c1112f8 <PT_LOAD#0+0x35d12f8>
fffffff00c110bb0: d2934389     	mov	x9, #0x9a1c     // =39452
fffffff00c110bb4: f2a76c29     	movk	x9, #0x3b61, lsl #16
fffffff00c110bb8: f2c29a09     	movk	x9, #0x14d0, lsl #32
fffffff00c110bbc: f2f57909     	movk	x9, #0xabc8, lsl #48
fffffff00c110bc0: eb09011f     	cmp	x8, x9
fffffff00c110bc4: 540061e0     	b.eq	0xfffffff00c111800 <PT_LOAD#0+0x35d1800>
fffffff00c110bc8: d296c2a9     	mov	x9, #0xb615     // =46613
fffffff00c110bcc: f2bfbc89     	movk	x9, #0xfde4, lsl #16
fffffff00c110bd0: f2cc8089     	movk	x9, #0x6404, lsl #32
fffffff00c110bd4: f2f5a5c9     	movk	x9, #0xad2e, lsl #48
fffffff00c110bd8: eb09011f     	cmp	x8, x9
fffffff00c110bdc: 54007821     	b.ne	0xfffffff00c111ae0 <PT_LOAD#0+0x35d1ae0>
fffffff00c110be0: a9405039     	ldp	x25, x20, [x1]
fffffff00c110be4: 29426037     	ldp	w23, w24, [x1, #0x10]
fffffff00c110be8: b0000810     	adrp	x16, 0xfffffff00c211000 <PT_LOAD#0+0x36d1000>
fffffff00c110bec: 91099210     	add	x16, x16, #0x264
fffffff00c110bf0: d29507b1     	mov	x17, #0xa83d    // =43069
fffffff00c110bf4: dac10230     	pacia	x16, x17
fffffff00c110bf8: aa1003e1     	mov	x1, x16
fffffff00c110bfc: aa1303e0     	mov	x0, x19
fffffff00c110c00: d2800002     	mov	x2, #0x0        // =0
fffffff00c110c04: 97fe70b3     	bl	0xfffffff00c0aced0 <PT_LOAD#0+0x356ced0>
fffffff00c110c08: b400b180     	cbz	x0, 0xfffffff00c112238 <PT_LOAD#0+0x35d2238>
fffffff00c110c0c: aa0003f0     	mov	x16, x0
fffffff00c110c10: d28944f1     	mov	x17, #0x4a27    // =18983
fffffff00c110c14: dac11230     	autia	x16, x17
fffffff00c110c18: aa1003f1     	mov	x17, x16
fffffff00c110c1c: dac143f1     	xpaci	x17
fffffff00c110c20: eb11021f     	cmp	x16, x17
fffffff00c110c24: 54000040     	b.eq	0xfffffff00c110c2c <PT_LOAD#0+0x35d0c2c>
fffffff00c110c28: d4388e00     	brk	#0xc470
fffffff00c110c2c: d29795b1     	mov	x17, #0xbcad    // =48301
fffffff00c110c30: dac10230     	pacia	x16, x17
fffffff00c110c34: aa1003f6     	mov	x22, x16
fffffff00c110c38: 14000581     	b	0xfffffff00c11223c <PT_LOAD#0+0x35d223c>
fffffff00c110c3c: d29dffc9     	mov	x9, #0xeffe     // =61438
fffffff00c110c40: f2ace6a9     	movk	x9, #0x6735, lsl #16
fffffff00c110c44: f2c8ca49     	movk	x9, #0x4652, lsl #32
fffffff00c110c48: f2fe4d89     	movk	x9, #0xf26c, lsl #48
fffffff00c110c4c: eb09011f     	cmp	x8, x9
fffffff00c110c50: 5400256d     	b.le	0xfffffff00c1110fc <PT_LOAD#0+0x35d10fc>
fffffff00c110c54: d29dffe9     	mov	x9, #0xefff     // =61439
fffffff00c110c58: f2ace6a9     	movk	x9, #0x6735, lsl #16
fffffff00c110c5c: f2c8ca49     	movk	x9, #0x4652, lsl #32
fffffff00c110c60: f2fe4d89     	movk	x9, #0xf26c, lsl #48
fffffff00c110c64: eb09011f     	cmp	x8, x9
fffffff00c110c68: 54003760     	b.eq	0xfffffff00c111354 <PT_LOAD#0+0x35d1354>
fffffff00c110c6c: d29cce49     	mov	x9, #0xe672     // =58994
fffffff00c110c70: f2b926a9     	movk	x9, #0xc935, lsl #16
fffffff00c110c74: f2c38c69     	movk	x9, #0x1c63, lsl #32
fffffff00c110c78: f2fe4de9     	movk	x9, #0xf26f, lsl #48
fffffff00c110c7c: eb09011f     	cmp	x8, x9
fffffff00c110c80: 54005ee0     	b.eq	0xfffffff00c11185c <PT_LOAD#0+0x35d185c>
fffffff00c110c84: d29bdca9     	mov	x9, #0xdee5     // =57061
fffffff00c110c88: f2ab0c29     	movk	x9, #0x5861, lsl #16
fffffff00c110c8c: f2cf6d09     	movk	x9, #0x7b68, lsl #32
fffffff00c110c90: f2febc89     	movk	x9, #0xf5e4, lsl #48
fffffff00c110c94: eb09011f     	cmp	x8, x9
fffffff00c110c98: 54007241     	b.ne	0xfffffff00c111ae0 <PT_LOAD#0+0x35d1ae0>
fffffff00c110c9c: a9405038     	ldp	x24, x20, [x1]
fffffff00c110ca0: 29425c36     	ldp	w22, w23, [x1, #0x10]
fffffff00c110ca4: d00007d0     	adrp	x16, 0xfffffff00c20a000 <PT_LOAD#0+0x36ca000>
fffffff00c110ca8: 91043210     	add	x16, x16, #0x10c
fffffff00c110cac: d29507b1     	mov	x17, #0xa83d    // =43069
fffffff00c110cb0: dac10230     	pacia	x16, x17
fffffff00c110cb4: aa1003e1     	mov	x1, x16
fffffff00c110cb8: aa1303e0     	mov	x0, x19
fffffff00c110cbc: d2800002     	mov	x2, #0x0        // =0
fffffff00c110cc0: 97fe7084     	bl	0xfffffff00c0aced0 <PT_LOAD#0+0x356ced0>
fffffff00c110cc4: b400ae60     	cbz	x0, 0xfffffff00c112290 <PT_LOAD#0+0x35d2290>
fffffff00c110cc8: aa0003f0     	mov	x16, x0
fffffff00c110ccc: d28944f1     	mov	x17, #0x4a27    // =18983
fffffff00c110cd0: dac11230     	autia	x16, x17
fffffff00c110cd4: aa1003f1     	mov	x17, x16
fffffff00c110cd8: dac143f1     	xpaci	x17
fffffff00c110cdc: eb11021f     	cmp	x16, x17
fffffff00c110ce0: 54000040     	b.eq	0xfffffff00c110ce8 <PT_LOAD#0+0x35d0ce8>
fffffff00c110ce4: d4388e00     	brk	#0xc470
fffffff00c110ce8: d29c9fd1     	mov	x17, #0xe4fe    // =58622
fffffff00c110cec: dac10230     	pacia	x16, x17
fffffff00c110cf0: aa1003e8     	mov	x8, x16
fffffff00c110cf4: 14000568     	b	0xfffffff00c112294 <PT_LOAD#0+0x35d2294>
fffffff00c110cf8: d2971229     	mov	x9, #0xb891     // =47249
fffffff00c110cfc: f2a4d6a9     	movk	x9, #0x26b5, lsl #16
fffffff00c110d00: f2d91f49     	movk	x9, #0xc8fa, lsl #32
fffffff00c110d04: f2f66309     	movk	x9, #0xb318, lsl #48
fffffff00c110d08: eb09011f     	cmp	x8, x9
fffffff00c110d0c: 54004660     	b.eq	0xfffffff00c1115d8 <PT_LOAD#0+0x35d15d8>
fffffff00c110d10: d289d3c9     	mov	x9, #0x4e9e     // =20126
fffffff00c110d14: f2b566a9     	movk	x9, #0xab35, lsl #16
fffffff00c110d18: f2c8f7a9     	movk	x9, #0x47bd, lsl #32
fffffff00c110d1c: f2f66b29     	movk	x9, #0xb359, lsl #48
fffffff00c110d20: eb09011f     	cmp	x8, x9
fffffff00c110d24: 54006260     	b.eq	0xfffffff00c111970 <PT_LOAD#0+0x35d1970>
fffffff00c110d28: d29df0a9     	mov	x9, #0xef85     // =61317
fffffff00c110d2c: f2af8c09     	movk	x9, #0x7c60, lsl #16
fffffff00c110d30: f2de8509     	movk	x9, #0xf428, lsl #32
fffffff00c110d34: f2f7ecc9     	movk	x9, #0xbf66, lsl #48
fffffff00c110d38: eb09011f     	cmp	x8, x9
fffffff00c110d3c: 54006d21     	b.ne	0xfffffff00c111ae0 <PT_LOAD#0+0x35d1ae0>
fffffff00c110d40: ad400420     	ldp	q0, q1, [x1]
fffffff00c110d44: ad0107e0     	stp	q0, q1, [sp, #0x20]
fffffff00c110d48: d00007d0     	adrp	x16, 0xfffffff00c20a000 <PT_LOAD#0+0x36ca000>
fffffff00c110d4c: 91074210     	add	x16, x16, #0x1d0
fffffff00c110d50: d29507b1     	mov	x17, #0xa83d    // =43069
fffffff00c110d54: dac10230     	pacia	x16, x17
fffffff00c110d58: aa1003e1     	mov	x1, x16
fffffff00c110d5c: aa1303e0     	mov	x0, x19
fffffff00c110d60: d2800002     	mov	x2, #0x0        // =0
fffffff00c110d64: 97fe705b     	bl	0xfffffff00c0aced0 <PT_LOAD#0+0x356ced0>
fffffff00c110d68: b400c180     	cbz	x0, 0xfffffff00c112598 <PT_LOAD#0+0x35d2598>
fffffff00c110d6c: aa0003f0     	mov	x16, x0
fffffff00c110d70: d28944f1     	mov	x17, #0x4a27    // =18983
fffffff00c110d74: dac11230     	autia	x16, x17
fffffff00c110d78: aa1003f1     	mov	x17, x16
fffffff00c110d7c: dac143f1     	xpaci	x17
fffffff00c110d80: eb11021f     	cmp	x16, x17
fffffff00c110d84: 54000040     	b.eq	0xfffffff00c110d8c <PT_LOAD#0+0x35d0d8c>
fffffff00c110d88: d4388e00     	brk	#0xc470
fffffff00c110d8c: d2815811     	mov	x17, #0xac0     // =2752
fffffff00c110d90: dac10230     	pacia	x16, x17
fffffff00c110d94: aa1003e2     	mov	x2, x16
fffffff00c110d98: 14000601     	b	0xfffffff00c11259c <PT_LOAD#0+0x35d259c>
fffffff00c110d9c: d2821909     	mov	x9, #0x10c8     // =4296
fffffff00c110da0: f2b24f09     	movk	x9, #0x9278, lsl #16
fffffff00c110da4: f2d2bb29     	movk	x9, #0x95d9, lsl #32
fffffff00c110da8: f2fef4a9     	movk	x9, #0xf7a5, lsl #48
fffffff00c110dac: eb09011f     	cmp	x8, x9
fffffff00c110db0: 54004420     	b.eq	0xfffffff00c111634 <PT_LOAD#0+0x35d1634>
fffffff00c110db4: d2859889     	mov	x9, #0x2cc4     // =11460
fffffff00c110db8: f2b78b69     	movk	x9, #0xbc5b, lsl #16
fffffff00c110dbc: f2c2ffc9     	movk	x9, #0x17fe, lsl #32
fffffff00c110dc0: f2ffc0c9     	movk	x9, #0xfe06, lsl #48
fffffff00c110dc4: eb09011f     	cmp	x8, x9
fffffff00c110dc8: 54006020     	b.eq	0xfffffff00c1119cc <PT_LOAD#0+0x35d19cc>
fffffff00c110dcc: d29d73e9     	mov	x9, #0xeb9f     // =60319
fffffff00c110dd0: f2aec2a9     	movk	x9, #0x7615, lsl #16
fffffff00c110dd4: f2d1baa9     	movk	x9, #0x8dd5, lsl #32
fffffff00c110dd8: f2ffe6e9     	movk	x9, #0xff37, lsl #48
fffffff00c110ddc: eb09011f     	cmp	x8, x9
fffffff00c110de0: 54006801     	b.ne	0xfffffff00c111ae0 <PT_LOAD#0+0x35d1ae0>
fffffff00c110de4: a9405039     	ldp	x25, x20, [x1]
fffffff00c110de8: 29426036     	ldp	w22, w24, [x1, #0x10]
fffffff00c110dec: d0000750     	adrp	x16, 0xfffffff00c1fa000 <PT_LOAD#0+0x36ba000>
fffffff00c110df0: 9130c210     	add	x16, x16, #0xc30
fffffff00c110df4: d29507b1     	mov	x17, #0xa83d    // =43069
fffffff00c110df8: dac10230     	pacia	x16, x17
fffffff00c110dfc: aa1003e1     	mov	x1, x16
fffffff00c110e00: aa1303e0     	mov	x0, x19
fffffff00c110e04: d2800002     	mov	x2, #0x0        // =0
fffffff00c110e08: 97fe7032     	bl	0xfffffff00c0aced0 <PT_LOAD#0+0x356ced0>
fffffff00c110e0c: b400bd00     	cbz	x0, 0xfffffff00c1125ac <PT_LOAD#0+0x35d25ac>
fffffff00c110e10: aa0003f0     	mov	x16, x0
fffffff00c110e14: d28944f1     	mov	x17, #0x4a27    // =18983
fffffff00c110e18: dac11230     	autia	x16, x17
fffffff00c110e1c: aa1003f1     	mov	x17, x16
fffffff00c110e20: dac143f1     	xpaci	x17
fffffff00c110e24: eb11021f     	cmp	x16, x17
fffffff00c110e28: 54000040     	b.eq	0xfffffff00c110e30 <PT_LOAD#0+0x35d0e30>
fffffff00c110e2c: d4388e00     	brk	#0xc470
fffffff00c110e30: d29c9fd1     	mov	x17, #0xe4fe    // =58622
fffffff00c110e34: dac10230     	pacia	x16, x17
fffffff00c110e38: aa1003f7     	mov	x23, x16
fffffff00c110e3c: 140005dd     	b	0xfffffff00c1125b0 <PT_LOAD#0+0x35d25b0>
fffffff00c110e40: d289dee9     	mov	x9, #0x4ef7     // =20215
fffffff00c110e44: f2be1689     	movk	x9, #0xf0b4, lsl #16
fffffff00c110e48: f2d68a49     	movk	x9, #0xb452, lsl #32
fffffff00c110e4c: f2f00b69     	movk	x9, #0x805b, lsl #48
fffffff00c110e50: eb09011f     	cmp	x8, x9
fffffff00c110e54: 540041e0     	b.eq	0xfffffff00c111690 <PT_LOAD#0+0x35d1690>
fffffff00c110e58: d29576c9     	mov	x9, #0xabb6     // =43958
fffffff00c110e5c: f2a1dc69     	movk	x9, #0xee3, lsl #16
fffffff00c110e60: f2c5bac9     	movk	x9, #0x2dd6, lsl #32
fffffff00c110e64: f2f01649     	movk	x9, #0x80b2, lsl #48
fffffff00c110e68: eb09011f     	cmp	x8, x9
fffffff00c110e6c: 540063a1     	b.ne	0xfffffff00c111ae0 <PT_LOAD#0+0x35d1ae0>
fffffff00c110e70: a9405039     	ldp	x25, x20, [x1]
fffffff00c110e74: 29426037     	ldp	w23, w24, [x1, #0x10]
fffffff00c110e78: b00007d0     	adrp	x16, 0xfffffff00c209000 <PT_LOAD#0+0x36c9000>
fffffff00c110e7c: 911d5210     	add	x16, x16, #0x754
fffffff00c110e80: d29507b1     	mov	x17, #0xa83d    // =43069
fffffff00c110e84: dac10230     	pacia	x16, x17
fffffff00c110e88: aa1003e1     	mov	x1, x16
fffffff00c110e8c: aa1303e0     	mov	x0, x19
fffffff00c110e90: d2800002     	mov	x2, #0x0        // =0
fffffff00c110e94: 97fe700f     	bl	0xfffffff00c0aced0 <PT_LOAD#0+0x356ced0>
fffffff00c110e98: b4008440     	cbz	x0, 0xfffffff00c111f20 <PT_LOAD#0+0x35d1f20>
fffffff00c110e9c: aa0003f0     	mov	x16, x0
fffffff00c110ea0: d28944f1     	mov	x17, #0x4a27    // =18983
fffffff00c110ea4: dac11230     	autia	x16, x17
fffffff00c110ea8: aa1003f1     	mov	x17, x16
fffffff00c110eac: dac143f1     	xpaci	x17
fffffff00c110eb0: eb11021f     	cmp	x16, x17
fffffff00c110eb4: 54000040     	b.eq	0xfffffff00c110ebc <PT_LOAD#0+0x35d0ebc>
fffffff00c110eb8: d4388e00     	brk	#0xc470
fffffff00c110ebc: d2941531     	mov	x17, #0xa0a9    // =41129
fffffff00c110ec0: dac10230     	pacia	x16, x17
fffffff00c110ec4: aa1003f6     	mov	x22, x16
fffffff00c110ec8: 14000417     	b	0xfffffff00c111f24 <PT_LOAD#0+0x35d1f24>
fffffff00c110ecc: d286d5e9     	mov	x9, #0x36af     // =13999
fffffff00c110ed0: f2a5fea9     	movk	x9, #0x2ff5, lsl #16
fffffff00c110ed4: f2c50ca9     	movk	x9, #0x2865, lsl #32
fffffff00c110ed8: f2f84249     	movk	x9, #0xc212, lsl #48
fffffff00c110edc: eb09011f     	cmp	x8, x9
fffffff00c110ee0: 54004060     	b.eq	0xfffffff00c1116ec <PT_LOAD#0+0x35d16ec>
fffffff00c110ee4: d2991ce9     	mov	x9, #0xc8e7     // =51431
fffffff00c110ee8: f2b20049     	movk	x9, #0x9002, lsl #16
fffffff00c110eec: f2ca92a9     	movk	x9, #0x5495, lsl #32
fffffff00c110ef0: f2f854a9     	movk	x9, #0xc2a5, lsl #48
fffffff00c110ef4: eb09011f     	cmp	x8, x9
fffffff00c110ef8: 54005f41     	b.ne	0xfffffff00c111ae0 <PT_LOAD#0+0x35d1ae0>
fffffff00c110efc: a9405039     	ldp	x25, x20, [x1]
fffffff00c110f00: 29426037     	ldp	w23, w24, [x1, #0x10]
fffffff00c110f04: b00007d0     	adrp	x16, 0xfffffff00c209000 <PT_LOAD#0+0x36c9000>
fffffff00c110f08: 912c3210     	add	x16, x16, #0xb0c
fffffff00c110f0c: d29507b1     	mov	x17, #0xa83d    // =43069
fffffff00c110f10: dac10230     	pacia	x16, x17
fffffff00c110f14: aa1003e1     	mov	x1, x16
fffffff00c110f18: aa1303e0     	mov	x0, x19
fffffff00c110f1c: d2800002     	mov	x2, #0x0        // =0
fffffff00c110f20: 97fe6fec     	bl	0xfffffff00c0aced0 <PT_LOAD#0+0x356ced0>
fffffff00c110f24: b40082a0     	cbz	x0, 0xfffffff00c111f78 <PT_LOAD#0+0x35d1f78>
fffffff00c110f28: aa0003f0     	mov	x16, x0
fffffff00c110f2c: d28944f1     	mov	x17, #0x4a27    // =18983
fffffff00c110f30: dac11230     	autia	x16, x17
fffffff00c110f34: aa1003f1     	mov	x17, x16
fffffff00c110f38: dac143f1     	xpaci	x17
fffffff00c110f3c: eb11021f     	cmp	x16, x17
fffffff00c110f40: 54000040     	b.eq	0xfffffff00c110f48 <PT_LOAD#0+0x35d0f48>
fffffff00c110f44: d4388e00     	brk	#0xc470
fffffff00c110f48: d29795b1     	mov	x17, #0xbcad    // =48301
fffffff00c110f4c: dac10230     	pacia	x16, x17
fffffff00c110f50: aa1003f6     	mov	x22, x16
fffffff00c110f54: 1400040a     	b	0xfffffff00c111f7c <PT_LOAD#0+0x35d1f7c>
fffffff00c110f58: d28057c9     	mov	x9, #0x2be      // =702
fffffff00c110f5c: f2b3c7e9     	movk	x9, #0x9e3f, lsl #16
fffffff00c110f60: f2dbdea9     	movk	x9, #0xdef5, lsl #32
fffffff00c110f64: f2f0bb29     	movk	x9, #0x85d9, lsl #48
fffffff00c110f68: eb09011f     	cmp	x8, x9
fffffff00c110f6c: 54003ee0     	b.eq	0xfffffff00c111748 <PT_LOAD#0+0x35d1748>
fffffff00c110f70: d2941ae9     	mov	x9, #0xa0d7     // =41175
fffffff00c110f74: f2a71289     	movk	x9, #0x3894, lsl #16
fffffff00c110f78: f2ca45e9     	movk	x9, #0x522f, lsl #32
fffffff00c110f7c: f2f14de9     	movk	x9, #0x8a6f, lsl #48
fffffff00c110f80: eb09011f     	cmp	x8, x9
fffffff00c110f84: 54005ae1     	b.ne	0xfffffff00c111ae0 <PT_LOAD#0+0x35d1ae0>
fffffff00c110f88: a9405038     	ldp	x24, x20, [x1]
fffffff00c110f8c: 29425c36     	ldp	w22, w23, [x1, #0x10]
fffffff00c110f90: d0000750     	adrp	x16, 0xfffffff00c1fa000 <PT_LOAD#0+0x36ba000>
fffffff00c110f94: 91301210     	add	x16, x16, #0xc04
fffffff00c110f98: d29507b1     	mov	x17, #0xa83d    // =43069
fffffff00c110f9c: dac10230     	pacia	x16, x17
fffffff00c110fa0: aa1003e1     	mov	x1, x16
fffffff00c110fa4: aa1303e0     	mov	x0, x19
fffffff00c110fa8: d2800002     	mov	x2, #0x0        // =0
fffffff00c110fac: 97fe6fc9     	bl	0xfffffff00c0aced0 <PT_LOAD#0+0x356ced0>
fffffff00c110fb0: b4008100     	cbz	x0, 0xfffffff00c111fd0 <PT_LOAD#0+0x35d1fd0>
fffffff00c110fb4: aa0003f0     	mov	x16, x0
fffffff00c110fb8: d28944f1     	mov	x17, #0x4a27    // =18983
fffffff00c110fbc: dac11230     	autia	x16, x17
fffffff00c110fc0: aa1003f1     	mov	x17, x16
fffffff00c110fc4: dac143f1     	xpaci	x17
fffffff00c110fc8: eb11021f     	cmp	x16, x17
fffffff00c110fcc: 54000040     	b.eq	0xfffffff00c110fd4 <PT_LOAD#0+0x35d0fd4>
fffffff00c110fd0: d4388e00     	brk	#0xc470
fffffff00c110fd4: d29c9fd1     	mov	x17, #0xe4fe    // =58622
fffffff00c110fd8: dac10230     	pacia	x16, x17
fffffff00c110fdc: aa1003e8     	mov	x8, x16
fffffff00c110fe0: 140003fd     	b	0xfffffff00c111fd4 <PT_LOAD#0+0x35d1fd4>
fffffff00c110fe4: d2909409     	mov	x9, #0x84a0     // =33952
fffffff00c110fe8: f2a72a89     	movk	x9, #0x3954, lsl #16
fffffff00c110fec: f2d9f869     	movk	x9, #0xcfc3, lsl #32
fffffff00c110ff0: f2fb6ea9     	movk	x9, #0xdb75, lsl #48
fffffff00c110ff4: eb09011f     	cmp	x8, x9
fffffff00c110ff8: 54003d60     	b.eq	0xfffffff00c1117a4 <PT_LOAD#0+0x35d17a4>
fffffff00c110ffc: d295c9e9     	mov	x9, #0xae4f     // =44623
fffffff00c111000: f2b1e0e9     	movk	x9, #0x8f07, lsl #16
fffffff00c111004: f2ceae29     	movk	x9, #0x7571, lsl #32
fffffff00c111008: f2fb94e9     	movk	x9, #0xdca7, lsl #48
fffffff00c11100c: eb09011f     	cmp	x8, x9
fffffff00c111010: 54005681     	b.ne	0xfffffff00c111ae0 <PT_LOAD#0+0x35d1ae0>
fffffff00c111014: a9405038     	ldp	x24, x20, [x1]
fffffff00c111018: 29425c36     	ldp	w22, w23, [x1, #0x10]
fffffff00c11101c: 900007d0     	adrp	x16, 0xfffffff00c209000 <PT_LOAD#0+0x36c9000>
fffffff00c111020: 9101f210     	add	x16, x16, #0x7c
fffffff00c111024: d29507b1     	mov	x17, #0xa83d    // =43069
fffffff00c111028: dac10230     	pacia	x16, x17
fffffff00c11102c: aa1003e1     	mov	x1, x16
fffffff00c111030: aa1303e0     	mov	x0, x19
fffffff00c111034: d2800002     	mov	x2, #0x0        // =0
fffffff00c111038: 97fe6fa6     	bl	0xfffffff00c0aced0 <PT_LOAD#0+0x356ced0>
fffffff00c11103c: b4007f40     	cbz	x0, 0xfffffff00c112024 <PT_LOAD#0+0x35d2024>
fffffff00c111040: aa0003f0     	mov	x16, x0
fffffff00c111044: d28944f1     	mov	x17, #0x4a27    // =18983
fffffff00c111048: dac11230     	autia	x16, x17
fffffff00c11104c: aa1003f1     	mov	x17, x16
fffffff00c111050: dac143f1     	xpaci	x17
fffffff00c111054: eb11021f     	cmp	x16, x17
fffffff00c111058: 54000040     	b.eq	0xfffffff00c111060 <PT_LOAD#0+0x35d1060>
fffffff00c11105c: d4388e00     	brk	#0xc470
fffffff00c111060: d28a18f1     	mov	x17, #0x50c7    // =20679
fffffff00c111064: dac10230     	pacia	x16, x17
fffffff00c111068: aa1003e8     	mov	x8, x16
fffffff00c11106c: 140003ef     	b	0xfffffff00c112028 <PT_LOAD#0+0x35d2028>
fffffff00c111070: d295f449     	mov	x9, #0xafa2     // =44962
fffffff00c111074: f2a4a909     	movk	x9, #0x2548, lsl #16
fffffff00c111078: f2dca449     	movk	x9, #0xe522, lsl #32
fffffff00c11107c: f2f465c9     	movk	x9, #0xa32e, lsl #48
fffffff00c111080: eb09011f     	cmp	x8, x9
fffffff00c111084: 54004d20     	b.eq	0xfffffff00c111a28 <PT_LOAD#0+0x35d1a28>
fffffff00c111088: d282d449     	mov	x9, #0x16a2     // =5794
fffffff00c11108c: f2ae2549     	movk	x9, #0x712a, lsl #16
fffffff00c111090: f2c626e9     	movk	x9, #0x3137, lsl #32
fffffff00c111094: f2f51929     	movk	x9, #0xa8c9, lsl #48
fffffff00c111098: eb09011f     	cmp	x8, x9
fffffff00c11109c: 54005221     	b.ne	0xfffffff00c111ae0 <PT_LOAD#0+0x35d1ae0>
fffffff00c1110a0: a9405c39     	ldp	x25, x23, [x1]
fffffff00c1110a4: 29425838     	ldp	w24, w22, [x1, #0x10]
fffffff00c1110a8: f00007d0     	adrp	x16, 0xfffffff00c20c000 <PT_LOAD#0+0x36cc000>
fffffff00c1110ac: 91163210     	add	x16, x16, #0x58c
fffffff00c1110b0: d29507b1     	mov	x17, #0xa83d    // =43069
fffffff00c1110b4: dac10230     	pacia	x16, x17
fffffff00c1110b8: aa1003e1     	mov	x1, x16
fffffff00c1110bc: aa1303e0     	mov	x0, x19
fffffff00c1110c0: d2800002     	mov	x2, #0x0        // =0
fffffff00c1110c4: 97fe6f83     	bl	0xfffffff00c0aced0 <PT_LOAD#0+0x356ced0>
fffffff00c1110c8: b400aa60     	cbz	x0, 0xfffffff00c112614 <PT_LOAD#0+0x35d2614>
fffffff00c1110cc: aa0003f0     	mov	x16, x0
fffffff00c1110d0: d28944f1     	mov	x17, #0x4a27    // =18983
fffffff00c1110d4: dac11230     	autia	x16, x17
fffffff00c1110d8: aa1003f1     	mov	x17, x16
fffffff00c1110dc: dac143f1     	xpaci	x17
fffffff00c1110e0: eb11021f     	cmp	x16, x17
fffffff00c1110e4: 54000040     	b.eq	0xfffffff00c1110ec <PT_LOAD#0+0x35d10ec>
fffffff00c1110e8: d4388e00     	brk	#0xc470
fffffff00c1110ec: d28e7b11     	mov	x17, #0x73d8    // =29656
fffffff00c1110f0: dac10230     	pacia	x16, x17
fffffff00c1110f4: aa1003f4     	mov	x20, x16
fffffff00c1110f8: 14000548     	b	0xfffffff00c112618 <PT_LOAD#0+0x35d2618>
fffffff00c1110fc: d28f8509     	mov	x9, #0x7c28     // =31784
fffffff00c111100: f2b62689     	movk	x9, #0xb134, lsl #16
fffffff00c111104: f2c58569     	movk	x9, #0x2c2b, lsl #32
fffffff00c111108: f2fd2e49     	movk	x9, #0xe972, lsl #48
fffffff00c11110c: eb09011f     	cmp	x8, x9
fffffff00c111110: 54004ba0     	b.eq	0xfffffff00c111a84 <PT_LOAD#0+0x35d1a84>
fffffff00c111114: d2863949     	mov	x9, #0x31ca     // =12746
fffffff00c111118: f2b721a9     	movk	x9, #0xb90d, lsl #16
fffffff00c11111c: f2c88229     	movk	x9, #0x4411, lsl #32
fffffff00c111120: f2fdbec9     	movk	x9, #0xedf6, lsl #48
fffffff00c111124: eb09011f     	cmp	x8, x9
fffffff00c111128: 54004dc1     	b.ne	0xfffffff00c111ae0 <PT_LOAD#0+0x35d1ae0>
fffffff00c11112c: ad400420     	ldp	q0, q1, [x1]
fffffff00c111130: ad0407e0     	stp	q0, q1, [sp, #0x80]
fffffff00c111134: d0000750     	adrp	x16, 0xfffffff00c1fb000 <PT_LOAD#0+0x36bb000>
fffffff00c111138: 91182210     	add	x16, x16, #0x608
fffffff00c11113c: d29507b1     	mov	x17, #0xa83d    // =43069
fffffff00c111140: dac10230     	pacia	x16, x17
fffffff00c111144: aa1003e1     	mov	x1, x16
fffffff00c111148: aa1303e0     	mov	x0, x19
fffffff00c11114c: d2800002     	mov	x2, #0x0        // =0
fffffff00c111150: 97fe6f60     	bl	0xfffffff00c0aced0 <PT_LOAD#0+0x356ced0>
fffffff00c111154: b400a940     	cbz	x0, 0xfffffff00c11267c <PT_LOAD#0+0x35d267c>
fffffff00c111158: aa0003f0     	mov	x16, x0
fffffff00c11115c: d28944f1     	mov	x17, #0x4a27    // =18983
fffffff00c111160: dac11230     	autia	x16, x17
fffffff00c111164: aa1003f1     	mov	x17, x16
fffffff00c111168: dac143f1     	xpaci	x17
fffffff00c11116c: eb11021f     	cmp	x16, x17
fffffff00c111170: 54000040     	b.eq	0xfffffff00c111178 <PT_LOAD#0+0x35d1178>
fffffff00c111174: d4388e00     	brk	#0xc470
fffffff00c111178: d2941531     	mov	x17, #0xa0a9    // =41129
fffffff00c11117c: dac10230     	pacia	x16, x17
fffffff00c111180: aa1003e2     	mov	x2, x16
fffffff00c111184: 1400053f     	b	0xfffffff00c112680 <PT_LOAD#0+0x35d2680>
fffffff00c111188: a9405038     	ldp	x24, x20, [x1]
fffffff00c11118c: 29425c36     	ldp	w22, w23, [x1, #0x10]
fffffff00c111190: f0000750     	adrp	x16, 0xfffffff00c1fc000 <PT_LOAD#0+0x36bc000>
fffffff00c111194: 91010210     	add	x16, x16, #0x40
fffffff00c111198: d29507b1     	mov	x17, #0xa83d    // =43069
fffffff00c11119c: dac10230     	pacia	x16, x17
fffffff00c1111a0: aa1003e1     	mov	x1, x16
fffffff00c1111a4: aa1303e0     	mov	x0, x19
fffffff00c1111a8: d2800002     	mov	x2, #0x0        // =0
fffffff00c1111ac: 97fe6f49     	bl	0xfffffff00c0aced0 <PT_LOAD#0+0x356ced0>
fffffff00c1111b0: b4004a40     	cbz	x0, 0xfffffff00c111af8 <PT_LOAD#0+0x35d1af8>
fffffff00c1111b4: aa0003f0     	mov	x16, x0
fffffff00c1111b8: d28944f1     	mov	x17, #0x4a27    // =18983
fffffff00c1111bc: dac11230     	autia	x16, x17
fffffff00c1111c0: aa1003f1     	mov	x17, x16
fffffff00c1111c4: dac143f1     	xpaci	x17
fffffff00c1111c8: eb11021f     	cmp	x16, x17
fffffff00c1111cc: 54000040     	b.eq	0xfffffff00c1111d4 <PT_LOAD#0+0x35d11d4>
fffffff00c1111d0: d4388e00     	brk	#0xc470
fffffff00c1111d4: d29c9fd1     	mov	x17, #0xe4fe    // =58622
fffffff00c1111d8: dac10230     	pacia	x16, x17
fffffff00c1111dc: aa1003e8     	mov	x8, x16
fffffff00c1111e0: 14000247     	b	0xfffffff00c111afc <PT_LOAD#0+0x35d1afc>
fffffff00c1111e4: a9405038     	ldp	x24, x20, [x1]
fffffff00c1111e8: 29425c36     	ldp	w22, w23, [x1, #0x10]
fffffff00c1111ec: f00007b0     	adrp	x16, 0xfffffff00c208000 <PT_LOAD#0+0x36c8000>
fffffff00c1111f0: 913bd210     	add	x16, x16, #0xef4
fffffff00c1111f4: d29507b1     	mov	x17, #0xa83d    // =43069
fffffff00c1111f8: dac10230     	pacia	x16, x17
fffffff00c1111fc: aa1003e1     	mov	x1, x16
fffffff00c111200: aa1303e0     	mov	x0, x19
fffffff00c111204: d2800002     	mov	x2, #0x0        // =0
fffffff00c111208: 97fe6f32     	bl	0xfffffff00c0aced0 <PT_LOAD#0+0x356ced0>
fffffff00c11120c: b40049e0     	cbz	x0, 0xfffffff00c111b48 <PT_LOAD#0+0x35d1b48>
fffffff00c111210: aa0003f0     	mov	x16, x0
fffffff00c111214: d28944f1     	mov	x17, #0x4a27    // =18983
fffffff00c111218: dac11230     	autia	x16, x17
fffffff00c11121c: aa1003f1     	mov	x17, x16
fffffff00c111220: dac143f1     	xpaci	x17
fffffff00c111224: eb11021f     	cmp	x16, x17
fffffff00c111228: 54000040     	b.eq	0xfffffff00c111230 <PT_LOAD#0+0x35d1230>
fffffff00c11122c: d4388e00     	brk	#0xc470
fffffff00c111230: d28a18f1     	mov	x17, #0x50c7    // =20679
fffffff00c111234: dac10230     	pacia	x16, x17
fffffff00c111238: aa1003e8     	mov	x8, x16
fffffff00c11123c: 14000244     	b	0xfffffff00c111b4c <PT_LOAD#0+0x35d1b4c>
fffffff00c111240: a9405038     	ldp	x24, x20, [x1]
fffffff00c111244: 29425c36     	ldp	w22, w23, [x1, #0x10]
fffffff00c111248: f00007f0     	adrp	x16, 0xfffffff00c210000 <PT_LOAD#0+0x36d0000>
fffffff00c11124c: 91366210     	add	x16, x16, #0xd98
fffffff00c111250: d29507b1     	mov	x17, #0xa83d    // =43069
fffffff00c111254: dac10230     	pacia	x16, x17
fffffff00c111258: aa1003e1     	mov	x1, x16
fffffff00c11125c: aa1303e0     	mov	x0, x19
fffffff00c111260: d2800002     	mov	x2, #0x0        // =0
fffffff00c111264: 97fe6f1b     	bl	0xfffffff00c0aced0 <PT_LOAD#0+0x356ced0>
fffffff00c111268: b40049a0     	cbz	x0, 0xfffffff00c111b9c <PT_LOAD#0+0x35d1b9c>
fffffff00c11126c: aa0003f0     	mov	x16, x0
fffffff00c111270: d28944f1     	mov	x17, #0x4a27    // =18983
fffffff00c111274: dac11230     	autia	x16, x17
fffffff00c111278: aa1003f1     	mov	x17, x16
fffffff00c11127c: dac143f1     	xpaci	x17
fffffff00c111280: eb11021f     	cmp	x16, x17
fffffff00c111284: 54000040     	b.eq	0xfffffff00c11128c <PT_LOAD#0+0x35d128c>
fffffff00c111288: d4388e00     	brk	#0xc470
fffffff00c11128c: d29c9fd1     	mov	x17, #0xe4fe    // =58622
fffffff00c111290: dac10230     	pacia	x16, x17
fffffff00c111294: aa1003e8     	mov	x8, x16
fffffff00c111298: 14000242     	b	0xfffffff00c111ba0 <PT_LOAD#0+0x35d1ba0>
fffffff00c11129c: a9405038     	ldp	x24, x20, [x1]
fffffff00c1112a0: 29425c36     	ldp	w22, w23, [x1, #0x10]
fffffff00c1112a4: b00007d0     	adrp	x16, 0xfffffff00c20a000 <PT_LOAD#0+0x36ca000>
fffffff00c1112a8: 9102f210     	add	x16, x16, #0xbc
fffffff00c1112ac: d29507b1     	mov	x17, #0xa83d    // =43069
fffffff00c1112b0: dac10230     	pacia	x16, x17
fffffff00c1112b4: aa1003e1     	mov	x1, x16
fffffff00c1112b8: aa1303e0     	mov	x0, x19
fffffff00c1112bc: d2800002     	mov	x2, #0x0        // =0
fffffff00c1112c0: 97fe6f04     	bl	0xfffffff00c0aced0 <PT_LOAD#0+0x356ced0>
fffffff00c1112c4: b4004940     	cbz	x0, 0xfffffff00c111bec <PT_LOAD#0+0x35d1bec>
fffffff00c1112c8: aa0003f0     	mov	x16, x0
fffffff00c1112cc: d28944f1     	mov	x17, #0x4a27    // =18983
fffffff00c1112d0: dac11230     	autia	x16, x17
fffffff00c1112d4: aa1003f1     	mov	x17, x16
fffffff00c1112d8: dac143f1     	xpaci	x17
fffffff00c1112dc: eb11021f     	cmp	x16, x17
fffffff00c1112e0: 54000040     	b.eq	0xfffffff00c1112e8 <PT_LOAD#0+0x35d12e8>
fffffff00c1112e4: d4388e00     	brk	#0xc470
fffffff00c1112e8: d28a18f1     	mov	x17, #0x50c7    // =20679
fffffff00c1112ec: dac10230     	pacia	x16, x17
fffffff00c1112f0: aa1003e8     	mov	x8, x16
fffffff00c1112f4: 1400023f     	b	0xfffffff00c111bf0 <PT_LOAD#0+0x35d1bf0>
fffffff00c1112f8: a9405039     	ldp	x25, x20, [x1]
fffffff00c1112fc: 29426037     	ldp	w23, w24, [x1, #0x10]
fffffff00c111300: b0000750     	adrp	x16, 0xfffffff00c1fa000 <PT_LOAD#0+0x36ba000>
fffffff00c111304: 9133d210     	add	x16, x16, #0xcf4
fffffff00c111308: d29507b1     	mov	x17, #0xa83d    // =43069
fffffff00c11130c: dac10230     	pacia	x16, x17
fffffff00c111310: aa1003e1     	mov	x1, x16
fffffff00c111314: aa1303e0     	mov	x0, x19
fffffff00c111318: d2800002     	mov	x2, #0x0        // =0
fffffff00c11131c: 97fe6eed     	bl	0xfffffff00c0aced0 <PT_LOAD#0+0x356ced0>
fffffff00c111320: b4005060     	cbz	x0, 0xfffffff00c111d2c <PT_LOAD#0+0x35d1d2c>
fffffff00c111324: aa0003f0     	mov	x16, x0
fffffff00c111328: d28944f1     	mov	x17, #0x4a27    // =18983
fffffff00c11132c: dac11230     	autia	x16, x17
fffffff00c111330: aa1003f1     	mov	x17, x16
fffffff00c111334: dac143f1     	xpaci	x17
fffffff00c111338: eb11021f     	cmp	x16, x17
fffffff00c11133c: 54000040     	b.eq	0xfffffff00c111344 <PT_LOAD#0+0x35d1344>
fffffff00c111340: d4388e00     	brk	#0xc470
fffffff00c111344: d29c9fd1     	mov	x17, #0xe4fe    // =58622
fffffff00c111348: dac10230     	pacia	x16, x17
fffffff00c11134c: aa1003f6     	mov	x22, x16
fffffff00c111350: 14000278     	b	0xfffffff00c111d30 <PT_LOAD#0+0x35d1d30>
fffffff00c111354: a9405038     	ldp	x24, x20, [x1]
fffffff00c111358: 29425c36     	ldp	w22, w23, [x1, #0x10]
fffffff00c11135c: f00007b0     	adrp	x16, 0xfffffff00c208000 <PT_LOAD#0+0x36c8000>
fffffff00c111360: 913ac210     	add	x16, x16, #0xeb0
fffffff00c111364: d29507b1     	mov	x17, #0xa83d    // =43069
fffffff00c111368: dac10230     	pacia	x16, x17
fffffff00c11136c: aa1003e1     	mov	x1, x16
fffffff00c111370: aa1303e0     	mov	x0, x19
fffffff00c111374: d2800002     	mov	x2, #0x0        // =0
fffffff00c111378: 97fe6ed6     	bl	0xfffffff00c0aced0 <PT_LOAD#0+0x356ced0>
fffffff00c11137c: b40050e0     	cbz	x0, 0xfffffff00c111d98 <PT_LOAD#0+0x35d1d98>
fffffff00c111380: aa0003f0     	mov	x16, x0
fffffff00c111384: d28944f1     	mov	x17, #0x4a27    // =18983
fffffff00c111388: dac11230     	autia	x16, x17
fffffff00c11138c: aa1003f1     	mov	x17, x16
fffffff00c111390: dac143f1     	xpaci	x17
fffffff00c111394: eb11021f     	cmp	x16, x17
fffffff00c111398: 54000040     	b.eq	0xfffffff00c1113a0 <PT_LOAD#0+0x35d13a0>
fffffff00c11139c: d4388e00     	brk	#0xc470
fffffff00c1113a0: d2860f51     	mov	x17, #0x307a    // =12410
fffffff00c1113a4: dac10230     	pacia	x16, x17
fffffff00c1113a8: aa1003e8     	mov	x8, x16
fffffff00c1113ac: 1400027c     	b	0xfffffff00c111d9c <PT_LOAD#0+0x35d1d9c>
fffffff00c1113b0: ad400420     	ldp	q0, q1, [x1]
fffffff00c1113b4: ad0207e0     	stp	q0, q1, [sp, #0x40]
fffffff00c1113b8: 900007d0     	adrp	x16, 0xfffffff00c209000 <PT_LOAD#0+0x36c9000>
fffffff00c1113bc: 9102c210     	add	x16, x16, #0xb0
fffffff00c1113c0: d29507b1     	mov	x17, #0xa83d    // =43069
fffffff00c1113c4: dac10230     	pacia	x16, x17
fffffff00c1113c8: aa1003e1     	mov	x1, x16
fffffff00c1113cc: aa1303e0     	mov	x0, x19
fffffff00c1113d0: d2800002     	mov	x2, #0x0        // =0
fffffff00c1113d4: 97fe6ebf     	bl	0xfffffff00c0aced0 <PT_LOAD#0+0x356ced0>
fffffff00c1113d8: b4005080     	cbz	x0, 0xfffffff00c111de8 <PT_LOAD#0+0x35d1de8>
fffffff00c1113dc: aa0003f0     	mov	x16, x0
fffffff00c1113e0: d28944f1     	mov	x17, #0x4a27    // =18983
fffffff00c1113e4: dac11230     	autia	x16, x17
fffffff00c1113e8: aa1003f1     	mov	x17, x16
fffffff00c1113ec: dac143f1     	xpaci	x17
fffffff00c1113f0: eb11021f     	cmp	x16, x17
fffffff00c1113f4: 54000040     	b.eq	0xfffffff00c1113fc <PT_LOAD#0+0x35d13fc>
fffffff00c1113f8: d4388e00     	brk	#0xc470
fffffff00c1113fc: d2815811     	mov	x17, #0xac0     // =2752
fffffff00c111400: dac10230     	pacia	x16, x17
fffffff00c111404: aa1003e2     	mov	x2, x16
fffffff00c111408: 14000279     	b	0xfffffff00c111dec <PT_LOAD#0+0x35d1dec>
fffffff00c11140c: a9405039     	ldp	x25, x20, [x1]
fffffff00c111410: 29426037     	ldp	w23, w24, [x1, #0x10]
fffffff00c111414: d0000750     	adrp	x16, 0xfffffff00c1fb000 <PT_LOAD#0+0x36bb000>
fffffff00c111418: 91216210     	add	x16, x16, #0x858
fffffff00c11141c: d29507b1     	mov	x17, #0xa83d    // =43069
fffffff00c111420: dac10230     	pacia	x16, x17
fffffff00c111424: aa1003e1     	mov	x1, x16
fffffff00c111428: aa1303e0     	mov	x0, x19
fffffff00c11142c: d2800002     	mov	x2, #0x0        // =0
fffffff00c111430: 97fe6ea8     	bl	0xfffffff00c0aced0 <PT_LOAD#0+0x356ced0>
fffffff00c111434: b4004e40     	cbz	x0, 0xfffffff00c111dfc <PT_LOAD#0+0x35d1dfc>
fffffff00c111438: aa0003f0     	mov	x16, x0
fffffff00c11143c: d28944f1     	mov	x17, #0x4a27    // =18983
fffffff00c111440: dac11230     	autia	x16, x17
fffffff00c111444: aa1003f1     	mov	x17, x16
fffffff00c111448: dac143f1     	xpaci	x17
fffffff00c11144c: eb11021f     	cmp	x16, x17
fffffff00c111450: 54000040     	b.eq	0xfffffff00c111458 <PT_LOAD#0+0x35d1458>
fffffff00c111454: d4388e00     	brk	#0xc470
fffffff00c111458: d29c9fd1     	mov	x17, #0xe4fe    // =58622
fffffff00c11145c: dac10230     	pacia	x16, x17
fffffff00c111460: aa1003f6     	mov	x22, x16
fffffff00c111464: 14000267     	b	0xfffffff00c111e00 <PT_LOAD#0+0x35d1e00>
fffffff00c111468: ad400420     	ldp	q0, q1, [x1]
fffffff00c11146c: ad3c07a0     	stp	q0, q1, [x29, #-0x80]
fffffff00c111470: d0000750     	adrp	x16, 0xfffffff00c1fb000 <PT_LOAD#0+0x36bb000>
fffffff00c111474: 910a9210     	add	x16, x16, #0x2a4
fffffff00c111478: d29507b1     	mov	x17, #0xa83d    // =43069
fffffff00c11147c: dac10230     	pacia	x16, x17
fffffff00c111480: aa1003e1     	mov	x1, x16
fffffff00c111484: aa1303e0     	mov	x0, x19
fffffff00c111488: d2800002     	mov	x2, #0x0        // =0
fffffff00c11148c: 97fe6e91     	bl	0xfffffff00c0aced0 <PT_LOAD#0+0x356ced0>
fffffff00c111490: b4004e20     	cbz	x0, 0xfffffff00c111e54 <PT_LOAD#0+0x35d1e54>
fffffff00c111494: aa0003f0     	mov	x16, x0
fffffff00c111498: d28944f1     	mov	x17, #0x4a27    // =18983
fffffff00c11149c: dac11230     	autia	x16, x17
fffffff00c1114a0: aa1003f1     	mov	x17, x16
fffffff00c1114a4: dac143f1     	xpaci	x17
fffffff00c1114a8: eb11021f     	cmp	x16, x17
fffffff00c1114ac: 54000040     	b.eq	0xfffffff00c1114b4 <PT_LOAD#0+0x35d14b4>
fffffff00c1114b0: d4388e00     	brk	#0xc470
fffffff00c1114b4: d29795b1     	mov	x17, #0xbcad    // =48301
fffffff00c1114b8: dac10230     	pacia	x16, x17
fffffff00c1114bc: aa1003e2     	mov	x2, x16
fffffff00c1114c0: 14000266     	b	0xfffffff00c111e58 <PT_LOAD#0+0x35d1e58>
fffffff00c1114c4: a9405839     	ldp	x25, x22, [x1]
fffffff00c1114c8: 29426034     	ldp	w20, w24, [x1, #0x10]
fffffff00c1114cc: 900007d0     	adrp	x16, 0xfffffff00c209000 <PT_LOAD#0+0x36c9000>
fffffff00c1114d0: 9104a210     	add	x16, x16, #0x128
fffffff00c1114d4: d29507b1     	mov	x17, #0xa83d    // =43069
fffffff00c1114d8: dac10230     	pacia	x16, x17
fffffff00c1114dc: aa1003e1     	mov	x1, x16
fffffff00c1114e0: aa1303e0     	mov	x0, x19
fffffff00c1114e4: d2800002     	mov	x2, #0x0        // =0
fffffff00c1114e8: 97fe6e7a     	bl	0xfffffff00c0aced0 <PT_LOAD#0+0x356ced0>
fffffff00c1114ec: b4004be0     	cbz	x0, 0xfffffff00c111e68 <PT_LOAD#0+0x35d1e68>
fffffff00c1114f0: aa0003f0     	mov	x16, x0
fffffff00c1114f4: d28944f1     	mov	x17, #0x4a27    // =18983
fffffff00c1114f8: dac11230     	autia	x16, x17
fffffff00c1114fc: aa1003f1     	mov	x17, x16
fffffff00c111500: dac143f1     	xpaci	x17
fffffff00c111504: eb11021f     	cmp	x16, x17
fffffff00c111508: 54000040     	b.eq	0xfffffff00c111510 <PT_LOAD#0+0x35d1510>
fffffff00c11150c: d4388e00     	brk	#0xc470
fffffff00c111510: d28c3bd1     	mov	x17, #0x61de    // =25054
fffffff00c111514: dac10230     	pacia	x16, x17
fffffff00c111518: aa1003f7     	mov	x23, x16
fffffff00c11151c: 14000254     	b	0xfffffff00c111e6c <PT_LOAD#0+0x35d1e6c>
fffffff00c111520: a9405039     	ldp	x25, x20, [x1]
fffffff00c111524: 29426037     	ldp	w23, w24, [x1, #0x10]
fffffff00c111528: 900007d0     	adrp	x16, 0xfffffff00c209000 <PT_LOAD#0+0x36c9000>
fffffff00c11152c: 911d8210     	add	x16, x16, #0x760
fffffff00c111530: d29507b1     	mov	x17, #0xa83d    // =43069
fffffff00c111534: dac10230     	pacia	x16, x17
fffffff00c111538: aa1003e1     	mov	x1, x16
fffffff00c11153c: aa1303e0     	mov	x0, x19
fffffff00c111540: d2800002     	mov	x2, #0x0        // =0
fffffff00c111544: 97fe6e63     	bl	0xfffffff00c0aced0 <PT_LOAD#0+0x356ced0>
fffffff00c111548: b40059a0     	cbz	x0, 0xfffffff00c11207c <PT_LOAD#0+0x35d207c>
fffffff00c11154c: aa0003f0     	mov	x16, x0
fffffff00c111550: d28944f1     	mov	x17, #0x4a27    // =18983
fffffff00c111554: dac11230     	autia	x16, x17
fffffff00c111558: aa1003f1     	mov	x17, x16
fffffff00c11155c: dac143f1     	xpaci	x17
fffffff00c111560: eb11021f     	cmp	x16, x17
fffffff00c111564: 54000040     	b.eq	0xfffffff00c11156c <PT_LOAD#0+0x35d156c>
fffffff00c111568: d4388e00     	brk	#0xc470
fffffff00c11156c: d2970851     	mov	x17, #0xb842    // =47170
fffffff00c111570: dac10230     	pacia	x16, x17
fffffff00c111574: aa1003f6     	mov	x22, x16
fffffff00c111578: 140002c2     	b	0xfffffff00c112080 <PT_LOAD#0+0x35d2080>
fffffff00c11157c: a9405039     	ldp	x25, x20, [x1]
fffffff00c111580: 29426037     	ldp	w23, w24, [x1, #0x10]
fffffff00c111584: f00007d0     	adrp	x16, 0xfffffff00c20c000 <PT_LOAD#0+0x36cc000>
fffffff00c111588: 91159210     	add	x16, x16, #0x564
fffffff00c11158c: d29507b1     	mov	x17, #0xa83d    // =43069
fffffff00c111590: dac10230     	pacia	x16, x17
fffffff00c111594: aa1003e1     	mov	x1, x16
fffffff00c111598: aa1303e0     	mov	x0, x19
fffffff00c11159c: d2800002     	mov	x2, #0x0        // =0
fffffff00c1115a0: 97fe6e4c     	bl	0xfffffff00c0aced0 <PT_LOAD#0+0x356ced0>
fffffff00c1115a4: b4005a80     	cbz	x0, 0xfffffff00c1120f4 <PT_LOAD#0+0x35d20f4>
fffffff00c1115a8: aa0003f0     	mov	x16, x0
fffffff00c1115ac: d28944f1     	mov	x17, #0x4a27    // =18983
fffffff00c1115b0: dac11230     	autia	x16, x17
fffffff00c1115b4: aa1003f1     	mov	x17, x16
fffffff00c1115b8: dac143f1     	xpaci	x17
fffffff00c1115bc: eb11021f     	cmp	x16, x17
fffffff00c1115c0: 54000040     	b.eq	0xfffffff00c1115c8 <PT_LOAD#0+0x35d15c8>
fffffff00c1115c4: d4388e00     	brk	#0xc470
fffffff00c1115c8: d28d04f1     	mov	x17, #0x6827    // =26663
fffffff00c1115cc: dac10230     	pacia	x16, x17
fffffff00c1115d0: aa1003f6     	mov	x22, x16
fffffff00c1115d4: 140002c9     	b	0xfffffff00c1120f8 <PT_LOAD#0+0x35d20f8>
fffffff00c1115d8: a9405039     	ldp	x25, x20, [x1]
fffffff00c1115dc: 29426037     	ldp	w23, w24, [x1, #0x10]
fffffff00c1115e0: 90000810     	adrp	x16, 0xfffffff00c211000 <PT_LOAD#0+0x36d1000>
fffffff00c1115e4: 91014210     	add	x16, x16, #0x50
fffffff00c1115e8: d29507b1     	mov	x17, #0xa83d    // =43069
fffffff00c1115ec: dac10230     	pacia	x16, x17
fffffff00c1115f0: aa1003e1     	mov	x1, x16
fffffff00c1115f4: aa1303e0     	mov	x0, x19
fffffff00c1115f8: d2800002     	mov	x2, #0x0        // =0
fffffff00c1115fc: 97fe6e35     	bl	0xfffffff00c0aced0 <PT_LOAD#0+0x356ced0>
fffffff00c111600: b4005b20     	cbz	x0, 0xfffffff00c112164 <PT_LOAD#0+0x35d2164>
fffffff00c111604: aa0003f0     	mov	x16, x0
fffffff00c111608: d28944f1     	mov	x17, #0x4a27    // =18983
fffffff00c11160c: dac11230     	autia	x16, x17
fffffff00c111610: aa1003f1     	mov	x17, x16
fffffff00c111614: dac143f1     	xpaci	x17
fffffff00c111618: eb11021f     	cmp	x16, x17
fffffff00c11161c: 54000040     	b.eq	0xfffffff00c111624 <PT_LOAD#0+0x35d1624>
fffffff00c111620: d4388e00     	brk	#0xc470
fffffff00c111624: d29795b1     	mov	x17, #0xbcad    // =48301
fffffff00c111628: dac10230     	pacia	x16, x17
fffffff00c11162c: aa1003f6     	mov	x22, x16
fffffff00c111630: 140002ce     	b	0xfffffff00c112168 <PT_LOAD#0+0x35d2168>
fffffff00c111634: a9405038     	ldp	x24, x20, [x1]
fffffff00c111638: 29425c36     	ldp	w22, w23, [x1, #0x10]
fffffff00c11163c: 900007d0     	adrp	x16, 0xfffffff00c209000 <PT_LOAD#0+0x36c9000>
fffffff00c111640: 911a9210     	add	x16, x16, #0x6a4
fffffff00c111644: d29507b1     	mov	x17, #0xa83d    // =43069
fffffff00c111648: dac10230     	pacia	x16, x17
fffffff00c11164c: aa1003e1     	mov	x1, x16
fffffff00c111650: aa1303e0     	mov	x0, x19
fffffff00c111654: d2800002     	mov	x2, #0x0        // =0
fffffff00c111658: 97fe6e1e     	bl	0xfffffff00c0aced0 <PT_LOAD#0+0x356ced0>
fffffff00c11165c: b4005c40     	cbz	x0, 0xfffffff00c1121e4 <PT_LOAD#0+0x35d21e4>
fffffff00c111660: aa0003f0     	mov	x16, x0
fffffff00c111664: d28944f1     	mov	x17, #0x4a27    // =18983
fffffff00c111668: dac11230     	autia	x16, x17
fffffff00c11166c: aa1003f1     	mov	x17, x16
fffffff00c111670: dac143f1     	xpaci	x17
fffffff00c111674: eb11021f     	cmp	x16, x17
fffffff00c111678: 54000040     	b.eq	0xfffffff00c111680 <PT_LOAD#0+0x35d1680>
fffffff00c11167c: d4388e00     	brk	#0xc470
fffffff00c111680: d28a18f1     	mov	x17, #0x50c7    // =20679
fffffff00c111684: dac10230     	pacia	x16, x17
fffffff00c111688: aa1003e8     	mov	x8, x16
fffffff00c11168c: 140002d7     	b	0xfffffff00c1121e8 <PT_LOAD#0+0x35d21e8>
fffffff00c111690: a9405038     	ldp	x24, x20, [x1]
fffffff00c111694: 29425c36     	ldp	w22, w23, [x1, #0x10]
fffffff00c111698: d0000750     	adrp	x16, 0xfffffff00c1fb000 <PT_LOAD#0+0x36bb000>
fffffff00c11169c: 9117f210     	add	x16, x16, #0x5fc
fffffff00c1116a0: d29507b1     	mov	x17, #0xa83d    // =43069
fffffff00c1116a4: dac10230     	pacia	x16, x17
fffffff00c1116a8: aa1003e1     	mov	x1, x16
fffffff00c1116ac: aa1303e0     	mov	x0, x19
fffffff00c1116b0: d2800002     	mov	x2, #0x0        // =0
fffffff00c1116b4: 97fe6e07     	bl	0xfffffff00c0aced0 <PT_LOAD#0+0x356ced0>
fffffff00c1116b8: b4006160     	cbz	x0, 0xfffffff00c1122e4 <PT_LOAD#0+0x35d22e4>
fffffff00c1116bc: aa0003f0     	mov	x16, x0
fffffff00c1116c0: d28944f1     	mov	x17, #0x4a27    // =18983
fffffff00c1116c4: dac11230     	autia	x16, x17
fffffff00c1116c8: aa1003f1     	mov	x17, x16
fffffff00c1116cc: dac143f1     	xpaci	x17
fffffff00c1116d0: eb11021f     	cmp	x16, x17
fffffff00c1116d4: 54000040     	b.eq	0xfffffff00c1116dc <PT_LOAD#0+0x35d16dc>
fffffff00c1116d8: d4388e00     	brk	#0xc470
fffffff00c1116dc: d29c9fd1     	mov	x17, #0xe4fe    // =58622
fffffff00c1116e0: dac10230     	pacia	x16, x17
fffffff00c1116e4: aa1003e8     	mov	x8, x16
fffffff00c1116e8: 14000300     	b	0xfffffff00c1122e8 <PT_LOAD#0+0x35d22e8>
fffffff00c1116ec: a9405038     	ldp	x24, x20, [x1]
fffffff00c1116f0: 29425c36     	ldp	w22, w23, [x1, #0x10]
fffffff00c1116f4: f0000750     	adrp	x16, 0xfffffff00c1fc000 <PT_LOAD#0+0x36bc000>
fffffff00c1116f8: 9105f210     	add	x16, x16, #0x17c
fffffff00c1116fc: d29507b1     	mov	x17, #0xa83d    // =43069
fffffff00c111700: dac10230     	pacia	x16, x17
fffffff00c111704: aa1003e1     	mov	x1, x16
fffffff00c111708: aa1303e0     	mov	x0, x19
fffffff00c11170c: d2800002     	mov	x2, #0x0        // =0
fffffff00c111710: 97fe6df0     	bl	0xfffffff00c0aced0 <PT_LOAD#0+0x356ced0>
fffffff00c111714: b4006100     	cbz	x0, 0xfffffff00c112334 <PT_LOAD#0+0x35d2334>
fffffff00c111718: aa0003f0     	mov	x16, x0
fffffff00c11171c: d28944f1     	mov	x17, #0x4a27    // =18983
fffffff00c111720: dac11230     	autia	x16, x17
fffffff00c111724: aa1003f1     	mov	x17, x16
fffffff00c111728: dac143f1     	xpaci	x17
fffffff00c11172c: eb11021f     	cmp	x16, x17
fffffff00c111730: 54000040     	b.eq	0xfffffff00c111738 <PT_LOAD#0+0x35d1738>
fffffff00c111734: d4388e00     	brk	#0xc470
fffffff00c111738: d28a18f1     	mov	x17, #0x50c7    // =20679
fffffff00c11173c: dac10230     	pacia	x16, x17
fffffff00c111740: aa1003e8     	mov	x8, x16
fffffff00c111744: 140002fd     	b	0xfffffff00c112338 <PT_LOAD#0+0x35d2338>
fffffff00c111748: a9405039     	ldp	x25, x20, [x1]
fffffff00c11174c: 29426037     	ldp	w23, w24, [x1, #0x10]
fffffff00c111750: b0000750     	adrp	x16, 0xfffffff00c1fa000 <PT_LOAD#0+0x36ba000>
fffffff00c111754: 91342210     	add	x16, x16, #0xd08
fffffff00c111758: d29507b1     	mov	x17, #0xa83d    // =43069
fffffff00c11175c: dac10230     	pacia	x16, x17
fffffff00c111760: aa1003e1     	mov	x1, x16
fffffff00c111764: aa1303e0     	mov	x0, x19
fffffff00c111768: d2800002     	mov	x2, #0x0        // =0
fffffff00c11176c: 97fe6dd9     	bl	0xfffffff00c0aced0 <PT_LOAD#0+0x356ced0>
fffffff00c111770: b40060c0     	cbz	x0, 0xfffffff00c112388 <PT_LOAD#0+0x35d2388>
fffffff00c111774: aa0003f0     	mov	x16, x0
fffffff00c111778: d28944f1     	mov	x17, #0x4a27    // =18983
fffffff00c11177c: dac11230     	autia	x16, x17
fffffff00c111780: aa1003f1     	mov	x17, x16
fffffff00c111784: dac143f1     	xpaci	x17
fffffff00c111788: eb11021f     	cmp	x16, x17
fffffff00c11178c: 54000040     	b.eq	0xfffffff00c111794 <PT_LOAD#0+0x35d1794>
fffffff00c111790: d4388e00     	brk	#0xc470
fffffff00c111794: d281c5d1     	mov	x17, #0xe2e     // =3630
fffffff00c111798: dac10230     	pacia	x16, x17
fffffff00c11179c: aa1003f6     	mov	x22, x16
fffffff00c1117a0: 140002fb     	b	0xfffffff00c11238c <PT_LOAD#0+0x35d238c>
fffffff00c1117a4: a9405038     	ldp	x24, x20, [x1]
fffffff00c1117a8: 29425c36     	ldp	w22, w23, [x1, #0x10]
fffffff00c1117ac: 900007d0     	adrp	x16, 0xfffffff00c209000 <PT_LOAD#0+0x36c9000>
fffffff00c1117b0: 9100b210     	add	x16, x16, #0x2c
fffffff00c1117b4: d29507b1     	mov	x17, #0xa83d    // =43069
fffffff00c1117b8: dac10230     	pacia	x16, x17
fffffff00c1117bc: aa1003e1     	mov	x1, x16
fffffff00c1117c0: aa1303e0     	mov	x0, x19
fffffff00c1117c4: d2800002     	mov	x2, #0x0        // =0
fffffff00c1117c8: 97fe6dc2     	bl	0xfffffff00c0aced0 <PT_LOAD#0+0x356ced0>
fffffff00c1117cc: b40060a0     	cbz	x0, 0xfffffff00c1123e0 <PT_LOAD#0+0x35d23e0>
fffffff00c1117d0: aa0003f0     	mov	x16, x0
fffffff00c1117d4: d28944f1     	mov	x17, #0x4a27    // =18983
fffffff00c1117d8: dac11230     	autia	x16, x17
fffffff00c1117dc: aa1003f1     	mov	x17, x16
fffffff00c1117e0: dac143f1     	xpaci	x17
fffffff00c1117e4: eb11021f     	cmp	x16, x17
fffffff00c1117e8: 54000040     	b.eq	0xfffffff00c1117f0 <PT_LOAD#0+0x35d17f0>
fffffff00c1117ec: d4388e00     	brk	#0xc470
fffffff00c1117f0: d28a18f1     	mov	x17, #0x50c7    // =20679
fffffff00c1117f4: dac10230     	pacia	x16, x17
fffffff00c1117f8: aa1003e8     	mov	x8, x16
fffffff00c1117fc: 140002fa     	b	0xfffffff00c1123e4 <PT_LOAD#0+0x35d23e4>
fffffff00c111800: a9405038     	ldp	x24, x20, [x1]
fffffff00c111804: 29425c36     	ldp	w22, w23, [x1, #0x10]
fffffff00c111808: b00007d0     	adrp	x16, 0xfffffff00c20a000 <PT_LOAD#0+0x36ca000>
fffffff00c11180c: 9105b210     	add	x16, x16, #0x16c
fffffff00c111810: d29507b1     	mov	x17, #0xa83d    // =43069
fffffff00c111814: dac10230     	pacia	x16, x17
fffffff00c111818: aa1003e1     	mov	x1, x16
fffffff00c11181c: aa1303e0     	mov	x0, x19
fffffff00c111820: d2800002     	mov	x2, #0x0        // =0
fffffff00c111824: 97fe6dab     	bl	0xfffffff00c0aced0 <PT_LOAD#0+0x356ced0>
fffffff00c111828: b4006060     	cbz	x0, 0xfffffff00c112434 <PT_LOAD#0+0x35d2434>
fffffff00c11182c: aa0003f0     	mov	x16, x0
fffffff00c111830: d28944f1     	mov	x17, #0x4a27    // =18983
fffffff00c111834: dac11230     	autia	x16, x17
fffffff00c111838: aa1003f1     	mov	x17, x16
fffffff00c11183c: dac143f1     	xpaci	x17
fffffff00c111840: eb11021f     	cmp	x16, x17
fffffff00c111844: 54000040     	b.eq	0xfffffff00c11184c <PT_LOAD#0+0x35d184c>
fffffff00c111848: d4388e00     	brk	#0xc470
fffffff00c11184c: d28c5351     	mov	x17, #0x629a    // =25242
fffffff00c111850: dac10230     	pacia	x16, x17
fffffff00c111854: aa1003e8     	mov	x8, x16
fffffff00c111858: 140002f8     	b	0xfffffff00c112438 <PT_LOAD#0+0x35d2438>
fffffff00c11185c: a9405038     	ldp	x24, x20, [x1]
fffffff00c111860: 29425c36     	ldp	w22, w23, [x1, #0x10]
fffffff00c111864: f0000750     	adrp	x16, 0xfffffff00c1fc000 <PT_LOAD#0+0x36bc000>
fffffff00c111868: 91068210     	add	x16, x16, #0x1a0
fffffff00c11186c: d29507b1     	mov	x17, #0xa83d    // =43069
fffffff00c111870: dac10230     	pacia	x16, x17
fffffff00c111874: aa1003e1     	mov	x1, x16
fffffff00c111878: aa1303e0     	mov	x0, x19
fffffff00c11187c: d2800002     	mov	x2, #0x0        // =0
fffffff00c111880: 97fe6d94     	bl	0xfffffff00c0aced0 <PT_LOAD#0+0x356ced0>
fffffff00c111884: b40060c0     	cbz	x0, 0xfffffff00c11249c <PT_LOAD#0+0x35d249c>
fffffff00c111888: aa0003f0     	mov	x16, x0
fffffff00c11188c: d28944f1     	mov	x17, #0x4a27    // =18983
fffffff00c111890: dac11230     	autia	x16, x17
fffffff00c111894: aa1003f1     	mov	x17, x16
fffffff00c111898: dac143f1     	xpaci	x17
fffffff00c11189c: eb11021f     	cmp	x16, x17
fffffff00c1118a0: 54000040     	b.eq	0xfffffff00c1118a8 <PT_LOAD#0+0x35d18a8>
fffffff00c1118a4: d4388e00     	brk	#0xc470
fffffff00c1118a8: d2860f51     	mov	x17, #0x307a    // =12410
fffffff00c1118ac: dac10230     	pacia	x16, x17
fffffff00c1118b0: aa1003e8     	mov	x8, x16
fffffff00c1118b4: 140002fb     	b	0xfffffff00c1124a0 <PT_LOAD#0+0x35d24a0>
fffffff00c1118b8: a9405039     	ldp	x25, x20, [x1]
fffffff00c1118bc: 29426037     	ldp	w23, w24, [x1, #0x10]
fffffff00c1118c0: f0000750     	adrp	x16, 0xfffffff00c1fc000 <PT_LOAD#0+0x36bc000>
fffffff00c1118c4: 91065210     	add	x16, x16, #0x194
fffffff00c1118c8: d29507b1     	mov	x17, #0xa83d    // =43069
fffffff00c1118cc: dac10230     	pacia	x16, x17
fffffff00c1118d0: aa1003e1     	mov	x1, x16
fffffff00c1118d4: aa1303e0     	mov	x0, x19
fffffff00c1118d8: d2800002     	mov	x2, #0x0        // =0
fffffff00c1118dc: 97fe6d7d     	bl	0xfffffff00c0aced0 <PT_LOAD#0+0x356ced0>
fffffff00c1118e0: b4006d80     	cbz	x0, 0xfffffff00c112690 <PT_LOAD#0+0x35d2690>
fffffff00c1118e4: aa0003f0     	mov	x16, x0
fffffff00c1118e8: d28944f1     	mov	x17, #0x4a27    // =18983
fffffff00c1118ec: dac11230     	autia	x16, x17
fffffff00c1118f0: aa1003f1     	mov	x17, x16
fffffff00c1118f4: dac143f1     	xpaci	x17
fffffff00c1118f8: eb11021f     	cmp	x16, x17
fffffff00c1118fc: 54000040     	b.eq	0xfffffff00c111904 <PT_LOAD#0+0x35d1904>
fffffff00c111900: d4388e00     	brk	#0xc470
fffffff00c111904: d29c9fd1     	mov	x17, #0xe4fe    // =58622
fffffff00c111908: dac10230     	pacia	x16, x17
fffffff00c11190c: aa1003f6     	mov	x22, x16
fffffff00c111910: 14000361     	b	0xfffffff00c112694 <PT_LOAD#0+0x35d2694>
fffffff00c111914: a9405038     	ldp	x24, x20, [x1]
fffffff00c111918: 29425c36     	ldp	w22, w23, [x1, #0x10]
fffffff00c11191c: 900007d0     	adrp	x16, 0xfffffff00c209000 <PT_LOAD#0+0x36c9000>
fffffff00c111920: 91299210     	add	x16, x16, #0xa64
fffffff00c111924: d29507b1     	mov	x17, #0xa83d    // =43069
fffffff00c111928: dac10230     	pacia	x16, x17
fffffff00c11192c: aa1003e1     	mov	x1, x16
fffffff00c111930: aa1303e0     	mov	x0, x19
fffffff00c111934: d2800002     	mov	x2, #0x0        // =0
fffffff00c111938: 97fe6d66     	bl	0xfffffff00c0aced0 <PT_LOAD#0+0x356ced0>
fffffff00c11193c: b4006d60     	cbz	x0, 0xfffffff00c1126e8 <PT_LOAD#0+0x35d26e8>
fffffff00c111940: aa0003f0     	mov	x16, x0
fffffff00c111944: d28944f1     	mov	x17, #0x4a27    // =18983
fffffff00c111948: dac11230     	autia	x16, x17
fffffff00c11194c: aa1003f1     	mov	x17, x16
fffffff00c111950: dac143f1     	xpaci	x17
fffffff00c111954: eb11021f     	cmp	x16, x17
fffffff00c111958: 54000040     	b.eq	0xfffffff00c111960 <PT_LOAD#0+0x35d1960>
fffffff00c11195c: d4388e00     	brk	#0xc470
fffffff00c111960: d28725d1     	mov	x17, #0x392e    // =14638
fffffff00c111964: dac10230     	pacia	x16, x17
fffffff00c111968: aa1003e8     	mov	x8, x16
fffffff00c11196c: 14000360     	b	0xfffffff00c1126ec <PT_LOAD#0+0x35d26ec>
fffffff00c111970: a9405039     	ldp	x25, x20, [x1]
fffffff00c111974: 29426037     	ldp	w23, w24, [x1, #0x10]
fffffff00c111978: f00007f0     	adrp	x16, 0xfffffff00c210000 <PT_LOAD#0+0x36d0000>
fffffff00c11197c: 913fd210     	add	x16, x16, #0xff4
fffffff00c111980: d29507b1     	mov	x17, #0xa83d    // =43069
fffffff00c111984: dac10230     	pacia	x16, x17
fffffff00c111988: aa1003e1     	mov	x1, x16
fffffff00c11198c: aa1303e0     	mov	x0, x19
fffffff00c111990: d2800002     	mov	x2, #0x0        // =0
fffffff00c111994: 97fe6d4f     	bl	0xfffffff00c0aced0 <PT_LOAD#0+0x356ced0>
fffffff00c111998: b4006d40     	cbz	x0, 0xfffffff00c112740 <PT_LOAD#0+0x35d2740>
fffffff00c11199c: aa0003f0     	mov	x16, x0
fffffff00c1119a0: d28944f1     	mov	x17, #0x4a27    // =18983
fffffff00c1119a4: dac11230     	autia	x16, x17
fffffff00c1119a8: aa1003f1     	mov	x17, x16
fffffff00c1119ac: dac143f1     	xpaci	x17
fffffff00c1119b0: eb11021f     	cmp	x16, x17
fffffff00c1119b4: 54000040     	b.eq	0xfffffff00c1119bc <PT_LOAD#0+0x35d19bc>
fffffff00c1119b8: d4388e00     	brk	#0xc470
fffffff00c1119bc: d29795b1     	mov	x17, #0xbcad    // =48301
fffffff00c1119c0: dac10230     	pacia	x16, x17
fffffff00c1119c4: aa1003f6     	mov	x22, x16
fffffff00c1119c8: 1400035f     	b	0xfffffff00c112744 <PT_LOAD#0+0x35d2744>
fffffff00c1119cc: a9405038     	ldp	x24, x20, [x1]
fffffff00c1119d0: 29425c36     	ldp	w22, w23, [x1, #0x10]
fffffff00c1119d4: b0000750     	adrp	x16, 0xfffffff00c1fa000 <PT_LOAD#0+0x36ba000>
fffffff00c1119d8: 91321210     	add	x16, x16, #0xc84
fffffff00c1119dc: d29507b1     	mov	x17, #0xa83d    // =43069
fffffff00c1119e0: dac10230     	pacia	x16, x17
fffffff00c1119e4: aa1003e1     	mov	x1, x16
fffffff00c1119e8: aa1303e0     	mov	x0, x19
fffffff00c1119ec: d2800002     	mov	x2, #0x0        // =0
fffffff00c1119f0: 97fe6d38     	bl	0xfffffff00c0aced0 <PT_LOAD#0+0x356ced0>
fffffff00c1119f4: b4006e60     	cbz	x0, 0xfffffff00c1127c0 <PT_LOAD#0+0x35d27c0>
fffffff00c1119f8: aa0003f0     	mov	x16, x0
fffffff00c1119fc: d28944f1     	mov	x17, #0x4a27    // =18983
fffffff00c111a00: dac11230     	autia	x16, x17
fffffff00c111a04: aa1003f1     	mov	x17, x16
fffffff00c111a08: dac143f1     	xpaci	x17
fffffff00c111a0c: eb11021f     	cmp	x16, x17
fffffff00c111a10: 54000040     	b.eq	0xfffffff00c111a18 <PT_LOAD#0+0x35d1a18>
fffffff00c111a14: d4388e00     	brk	#0xc470
fffffff00c111a18: d29c9fd1     	mov	x17, #0xe4fe    // =58622
fffffff00c111a1c: dac10230     	pacia	x16, x17
fffffff00c111a20: aa1003e8     	mov	x8, x16
fffffff00c111a24: 14000368     	b	0xfffffff00c1127c4 <PT_LOAD#0+0x35d27c4>
fffffff00c111a28: a9405039     	ldp	x25, x20, [x1]
fffffff00c111a2c: 29426037     	ldp	w23, w24, [x1, #0x10]
fffffff00c111a30: d0000750     	adrp	x16, 0xfffffff00c1fb000 <PT_LOAD#0+0x36bb000>
fffffff00c111a34: 9103b210     	add	x16, x16, #0xec
fffffff00c111a38: d29507b1     	mov	x17, #0xa83d    // =43069
fffffff00c111a3c: dac10230     	pacia	x16, x17
fffffff00c111a40: aa1003e1     	mov	x1, x16
fffffff00c111a44: aa1303e0     	mov	x0, x19
fffffff00c111a48: d2800002     	mov	x2, #0x0        // =0
fffffff00c111a4c: 97fe6d21     	bl	0xfffffff00c0aced0 <PT_LOAD#0+0x356ced0>
fffffff00c111a50: b4006e00     	cbz	x0, 0xfffffff00c112810 <PT_LOAD#0+0x35d2810>
fffffff00c111a54: aa0003f0     	mov	x16, x0
fffffff00c111a58: d28944f1     	mov	x17, #0x4a27    // =18983
fffffff00c111a5c: dac11230     	autia	x16, x17
fffffff00c111a60: aa1003f1     	mov	x17, x16
fffffff00c111a64: dac143f1     	xpaci	x17
fffffff00c111a68: eb11021f     	cmp	x16, x17
fffffff00c111a6c: 54000040     	b.eq	0xfffffff00c111a74 <PT_LOAD#0+0x35d1a74>
fffffff00c111a70: d4388e00     	brk	#0xc470
fffffff00c111a74: d28d04f1     	mov	x17, #0x6827    // =26663
fffffff00c111a78: dac10230     	pacia	x16, x17
fffffff00c111a7c: aa1003f6     	mov	x22, x16
fffffff00c111a80: 14000365     	b	0xfffffff00c112814 <PT_LOAD#0+0x35d2814>
fffffff00c111a84: a9405038     	ldp	x24, x20, [x1]
fffffff00c111a88: 29425c36     	ldp	w22, w23, [x1, #0x10]
fffffff00c111a8c: d0000750     	adrp	x16, 0xfffffff00c1fb000 <PT_LOAD#0+0x36bb000>
fffffff00c111a90: 9106f210     	add	x16, x16, #0x1bc
fffffff00c111a94: d29507b1     	mov	x17, #0xa83d    // =43069
fffffff00c111a98: dac10230     	pacia	x16, x17
fffffff00c111a9c: aa1003e1     	mov	x1, x16
fffffff00c111aa0: aa1303e0     	mov	x0, x19
fffffff00c111aa4: d2800002     	mov	x2, #0x0        // =0
fffffff00c111aa8: 97fe6d0a     	bl	0xfffffff00c0aced0 <PT_LOAD#0+0x356ced0>
fffffff00c111aac: b4006de0     	cbz	x0, 0xfffffff00c112868 <PT_LOAD#0+0x35d2868>
fffffff00c111ab0: aa0003f0     	mov	x16, x0
fffffff00c111ab4: d28944f1     	mov	x17, #0x4a27    // =18983
fffffff00c111ab8: dac11230     	autia	x16, x17
fffffff00c111abc: aa1003f1     	mov	x17, x16
fffffff00c111ac0: dac143f1     	xpaci	x17
fffffff00c111ac4: eb11021f     	cmp	x16, x17
fffffff00c111ac8: 54000040     	b.eq	0xfffffff00c111ad0 <PT_LOAD#0+0x35d1ad0>
fffffff00c111acc: d4388e00     	brk	#0xc470
fffffff00c111ad0: d2860f51     	mov	x17, #0x307a    // =12410
fffffff00c111ad4: dac10230     	pacia	x16, x17
fffffff00c111ad8: aa1003e8     	mov	x8, x16
fffffff00c111adc: 14000364     	b	0xfffffff00c11286c <PT_LOAD#0+0x35d286c>
fffffff00c111ae0: ad400420     	ldp	q0, q1, [x1]
fffffff00c111ae4: ad0007e0     	stp	q0, q1, [sp]
fffffff00c111ae8: 910003e1     	mov	x1, sp
fffffff00c111aec: aa1303e0     	mov	x0, x19
fffffff00c111af0: 97fff681     	bl	0xfffffff00c10f4f4 <PT_LOAD#0+0x35cf4f4>
fffffff00c111af4: 1400040d     	b	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c111af8: d2800008     	mov	x8, #0x0        // =0
fffffff00c111afc: 528057e0     	mov	w0, #0x2bf      // =703
fffffff00c111b00: 72bc0000     	movk	w0, #0xe000, lsl #16
fffffff00c111b04: b9402309     	ldr	w9, [x24, #0x20]
fffffff00c111b08: 7100053f     	cmp	w9, #0x1
fffffff00c111b0c: 540080e1     	b.ne	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c111b10: f9400aa9     	ldr	x9, [x21, #0x10]
fffffff00c111b14: f100053f     	cmp	x9, #0x1
fffffff00c111b18: 52800a89     	mov	w9, #0x54       // =84
fffffff00c111b1c: 7a4902e0     	ccmp	w23, w9, #0x0, eq
fffffff00c111b20: 7a4922c0     	ccmp	w22, w9, #0x0, hs
fffffff00c111b24: 54008023     	b.lo	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c111b28: 91013281     	add	x1, x20, #0x4c
fffffff00c111b2c: aa1303e0     	mov	x0, x19
fffffff00c111b30: d29c9fd1     	mov	x17, #0xe4fe    // =58622
fffffff00c111b34: d73f0911     	blraa	x8, x17
fffffff00c111b38: 35007f80     	cbnz	w0, 0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c111b3c: b0fd85c8     	adrp	x8, 0xfffffff0071ca000
fffffff00c111b40: 3dc06500     	ldr	q0, [x8, #0x190]
fffffff00c111b44: 140003e1     	b	0xfffffff00c112ac8 <PT_LOAD#0+0x35d2ac8>
fffffff00c111b48: d2800008     	mov	x8, #0x0        // =0
fffffff00c111b4c: 528057e0     	mov	w0, #0x2bf      // =703
fffffff00c111b50: 72bc0000     	movk	w0, #0xe000, lsl #16
fffffff00c111b54: b9402309     	ldr	w9, [x24, #0x20]
fffffff00c111b58: 7100053f     	cmp	w9, #0x1
fffffff00c111b5c: 54007e61     	b.ne	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c111b60: f9400aa9     	ldr	x9, [x21, #0x10]
fffffff00c111b64: f100053f     	cmp	x9, #0x1
fffffff00c111b68: 52800789     	mov	w9, #0x3c       // =60
fffffff00c111b6c: 7a4902e0     	ccmp	w23, w9, #0x0, eq
fffffff00c111b70: 52800b89     	mov	w9, #0x5c       // =92
fffffff00c111b74: 7a4922c0     	ccmp	w22, w9, #0x0, hs
fffffff00c111b78: 54007d83     	b.lo	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c111b7c: b94022a1     	ldr	w1, [x21, #0x20]
fffffff00c111b80: aa1303e0     	mov	x0, x19
fffffff00c111b84: d28a18f1     	mov	x17, #0x50c7    // =20679
fffffff00c111b88: d73f0911     	blraa	x8, x17
fffffff00c111b8c: 35007ce0     	cbnz	w0, 0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c111b90: b0fd85c8     	adrp	x8, 0xfffffff0071ca000
fffffff00c111b94: 3dc05500     	ldr	q0, [x8, #0x150]
fffffff00c111b98: 140003ba     	b	0xfffffff00c112a80 <PT_LOAD#0+0x35d2a80>
fffffff00c111b9c: d2800008     	mov	x8, #0x0        // =0
fffffff00c111ba0: 528057e0     	mov	w0, #0x2bf      // =703
fffffff00c111ba4: 72bc0000     	movk	w0, #0xe000, lsl #16
fffffff00c111ba8: b9402309     	ldr	w9, [x24, #0x20]
fffffff00c111bac: 7100053f     	cmp	w9, #0x1
fffffff00c111bb0: 54007bc1     	b.ne	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c111bb4: f9400aa9     	ldr	x9, [x21, #0x10]
fffffff00c111bb8: f100053f     	cmp	x9, #0x1
fffffff00c111bbc: 52800a89     	mov	w9, #0x54       // =84
fffffff00c111bc0: 7a4902e0     	ccmp	w23, w9, #0x0, eq
fffffff00c111bc4: 7a4922c0     	ccmp	w22, w9, #0x0, hs
fffffff00c111bc8: 54007b03     	b.lo	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c111bcc: 91013281     	add	x1, x20, #0x4c
fffffff00c111bd0: aa1303e0     	mov	x0, x19
fffffff00c111bd4: d29c9fd1     	mov	x17, #0xe4fe    // =58622
fffffff00c111bd8: d73f0911     	blraa	x8, x17
fffffff00c111bdc: 35007a60     	cbnz	w0, 0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c111be0: b0fd85c8     	adrp	x8, 0xfffffff0071ca000
fffffff00c111be4: 3dc01100     	ldr	q0, [x8, #0x40]
fffffff00c111be8: 14000356     	b	0xfffffff00c112940 <PT_LOAD#0+0x35d2940>
fffffff00c111bec: d2800008     	mov	x8, #0x0        // =0
fffffff00c111bf0: 528057e0     	mov	w0, #0x2bf      // =703
fffffff00c111bf4: 72bc0000     	movk	w0, #0xe000, lsl #16
fffffff00c111bf8: b9402309     	ldr	w9, [x24, #0x20]
fffffff00c111bfc: 7100053f     	cmp	w9, #0x1
fffffff00c111c00: 54007941     	b.ne	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c111c04: f9400aa9     	ldr	x9, [x21, #0x10]
fffffff00c111c08: f100053f     	cmp	x9, #0x1
fffffff00c111c0c: 52800789     	mov	w9, #0x3c       // =60
fffffff00c111c10: 7a4902e0     	ccmp	w23, w9, #0x0, eq
fffffff00c111c14: 52800b89     	mov	w9, #0x5c       // =92
fffffff00c111c18: 7a4922c0     	ccmp	w22, w9, #0x0, hs
fffffff00c111c1c: 54007863     	b.lo	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c111c20: b94022a1     	ldr	w1, [x21, #0x20]
fffffff00c111c24: aa1303e0     	mov	x0, x19
fffffff00c111c28: d28a18f1     	mov	x17, #0x50c7    // =20679
fffffff00c111c2c: d73f0911     	blraa	x8, x17
fffffff00c111c30: 350077c0     	cbnz	w0, 0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c111c34: b0fd85c8     	adrp	x8, 0xfffffff0071ca000
fffffff00c111c38: 3dc03500     	ldr	q0, [x8, #0xd0]
fffffff00c111c3c: 14000391     	b	0xfffffff00c112a80 <PT_LOAD#0+0x35d2a80>
fffffff00c111c40: d2800002     	mov	x2, #0x0        // =0
fffffff00c111c44: 910183e0     	add	x0, sp, #0x60
fffffff00c111c48: aa1303e1     	mov	x1, x19
fffffff00c111c4c: 940007f0     	bl	0xfffffff00c113c0c <PT_LOAD#0+0x35d3c0c>
fffffff00c111c50: 140003b6     	b	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c111c54: d2800016     	mov	x22, #0x0       // =0
fffffff00c111c58: 528057e0     	mov	w0, #0x2bf      // =703
fffffff00c111c5c: 72bc0000     	movk	w0, #0xe000, lsl #16
fffffff00c111c60: b9402328     	ldr	w8, [x25, #0x20]
fffffff00c111c64: 7100091f     	cmp	w8, #0x2
fffffff00c111c68: 54007601     	b.ne	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c111c6c: f9400aa8     	ldr	x8, [x21, #0x10]
fffffff00c111c70: f100091f     	cmp	x8, #0x2
fffffff00c111c74: 52800788     	mov	w8, #0x3c       // =60
fffffff00c111c78: 7a480300     	ccmp	w24, w8, #0x0, eq
fffffff00c111c7c: 52800d88     	mov	w8, #0x6c       // =108
fffffff00c111c80: 7a4822e0     	ccmp	w23, w8, #0x0, hs
fffffff00c111c84: 54007523     	b.lo	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c111c88: f94012a0     	ldr	x0, [x21, #0x20]
fffffff00c111c8c: b4006160     	cbz	x0, 0xfffffff00c1128b8 <PT_LOAD#0+0x35d28b8>
fffffff00c111c90: f0fde8e8     	adrp	x8, 0xfffffff007e30000
fffffff00c111c94: 91188108     	add	x8, x8, #0x620
fffffff00c111c98: f9400101     	ldr	x1, [x8]
fffffff00c111c9c: 97fe6c9c     	bl	0xfffffff00c0acf0c <PT_LOAD#0+0x356cf0c>
fffffff00c111ca0: b40073e0     	cbz	x0, 0xfffffff00c112b1c <PT_LOAD#0+0x35d2b1c>
fffffff00c111ca4: f94012a1     	ldr	x1, [x21, #0x20]
fffffff00c111ca8: 14000305     	b	0xfffffff00c1128bc <PT_LOAD#0+0x35d28bc>
fffffff00c111cac: d2800016     	mov	x22, #0x0       // =0
fffffff00c111cb0: 528057e0     	mov	w0, #0x2bf      // =703
fffffff00c111cb4: 72bc0000     	movk	w0, #0xe000, lsl #16
fffffff00c111cb8: b9402328     	ldr	w8, [x25, #0x20]
fffffff00c111cbc: 7100091f     	cmp	w8, #0x2
fffffff00c111cc0: 54007341     	b.ne	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c111cc4: f9400aa8     	ldr	x8, [x21, #0x10]
fffffff00c111cc8: f100091f     	cmp	x8, #0x2
fffffff00c111ccc: 52800788     	mov	w8, #0x3c       // =60
fffffff00c111cd0: 7a480300     	ccmp	w24, w8, #0x0, eq
fffffff00c111cd4: 52800d88     	mov	w8, #0x6c       // =108
fffffff00c111cd8: 7a4822e0     	ccmp	w23, w8, #0x0, hs
fffffff00c111cdc: 54007263     	b.lo	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c111ce0: f94012a0     	ldr	x0, [x21, #0x20]
fffffff00c111ce4: d0fde908     	adrp	x8, 0xfffffff007e33000
fffffff00c111ce8: 91282108     	add	x8, x8, #0xa08
fffffff00c111cec: f9400101     	ldr	x1, [x8]
fffffff00c111cf0: 97fe6c87     	bl	0xfffffff00c0acf0c <PT_LOAD#0+0x356cf0c>
fffffff00c111cf4: aa0003e1     	mov	x1, x0
fffffff00c111cf8: b4005f00     	cbz	x0, 0xfffffff00c1128d8 <PT_LOAD#0+0x35d28d8>
fffffff00c111cfc: aa1303e0     	mov	x0, x19
fffffff00c111d00: d29c9fd1     	mov	x17, #0xe4fe    // =58622
fffffff00c111d04: d73f0ad1     	blraa	x22, x17
fffffff00c111d08: 35007100     	cbnz	w0, 0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c111d0c: b0fd85c8     	adrp	x8, 0xfffffff0071ca000
fffffff00c111d10: 3dc07d00     	ldr	q0, [x8, #0x1f0]
fffffff00c111d14: 1400035b     	b	0xfffffff00c112a80 <PT_LOAD#0+0x35d2a80>
fffffff00c111d18: d2800002     	mov	x2, #0x0        // =0
fffffff00c111d1c: d10183a0     	sub	x0, x29, #0x60
fffffff00c111d20: aa1303e1     	mov	x1, x19
fffffff00c111d24: 97fff6e0     	bl	0xfffffff00c10f8a4 <PT_LOAD#0+0x35cf8a4>
fffffff00c111d28: 14000380     	b	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c111d2c: d2800016     	mov	x22, #0x0       // =0
fffffff00c111d30: 528057e0     	mov	w0, #0x2bf      // =703
fffffff00c111d34: 72bc0000     	movk	w0, #0xe000, lsl #16
fffffff00c111d38: b9402328     	ldr	w8, [x25, #0x20]
fffffff00c111d3c: 7100091f     	cmp	w8, #0x2
fffffff00c111d40: 54006f41     	b.ne	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c111d44: f9400aa8     	ldr	x8, [x21, #0x10]
fffffff00c111d48: f100091f     	cmp	x8, #0x2
fffffff00c111d4c: 52800788     	mov	w8, #0x3c       // =60
fffffff00c111d50: 7a480300     	ccmp	w24, w8, #0x0, eq
fffffff00c111d54: 52800d88     	mov	w8, #0x6c       // =108
fffffff00c111d58: 7a4822e0     	ccmp	w23, w8, #0x0, hs
fffffff00c111d5c: 54006e63     	b.lo	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c111d60: f94012a0     	ldr	x0, [x21, #0x20]
fffffff00c111d64: d0fde908     	adrp	x8, 0xfffffff007e33000
fffffff00c111d68: 91282108     	add	x8, x8, #0xa08
fffffff00c111d6c: f9400101     	ldr	x1, [x8]
fffffff00c111d70: 97fe6c67     	bl	0xfffffff00c0acf0c <PT_LOAD#0+0x356cf0c>
fffffff00c111d74: aa0003e1     	mov	x1, x0
fffffff00c111d78: b4005b60     	cbz	x0, 0xfffffff00c1128e4 <PT_LOAD#0+0x35d28e4>
fffffff00c111d7c: aa1303e0     	mov	x0, x19
fffffff00c111d80: d29c9fd1     	mov	x17, #0xe4fe    // =58622
fffffff00c111d84: d73f0ad1     	blraa	x22, x17
fffffff00c111d88: 35006d00     	cbnz	w0, 0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c111d8c: b0fd85c8     	adrp	x8, 0xfffffff0071ca000
fffffff00c111d90: 3dc08100     	ldr	q0, [x8, #0x200]
fffffff00c111d94: 1400033b     	b	0xfffffff00c112a80 <PT_LOAD#0+0x35d2a80>
fffffff00c111d98: d2800008     	mov	x8, #0x0        // =0
fffffff00c111d9c: 528057e0     	mov	w0, #0x2bf      // =703
fffffff00c111da0: 72bc0000     	movk	w0, #0xe000, lsl #16
fffffff00c111da4: b9402309     	ldr	w9, [x24, #0x20]
fffffff00c111da8: 7100053f     	cmp	w9, #0x1
fffffff00c111dac: 54006be1     	b.ne	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c111db0: f9400aa9     	ldr	x9, [x21, #0x10]
fffffff00c111db4: f100053f     	cmp	x9, #0x1
fffffff00c111db8: 52800789     	mov	w9, #0x3c       // =60
fffffff00c111dbc: 7a4902e0     	ccmp	w23, w9, #0x0, eq
fffffff00c111dc0: 52800a89     	mov	w9, #0x54       // =84
fffffff00c111dc4: 7a4922c0     	ccmp	w22, w9, #0x0, hs
fffffff00c111dc8: 54006b03     	b.lo	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c111dcc: aa1303e0     	mov	x0, x19
fffffff00c111dd0: d2860f51     	mov	x17, #0x307a    // =12410
fffffff00c111dd4: d73f0911     	blraa	x8, x17
fffffff00c111dd8: 35006a80     	cbnz	w0, 0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c111ddc: b0fd85c8     	adrp	x8, 0xfffffff0071ca000
fffffff00c111de0: 3dc05900     	ldr	q0, [x8, #0x160]
fffffff00c111de4: 14000327     	b	0xfffffff00c112a80 <PT_LOAD#0+0x35d2a80>
fffffff00c111de8: d2800002     	mov	x2, #0x0        // =0
fffffff00c111dec: 910103e0     	add	x0, sp, #0x40
fffffff00c111df0: aa1303e1     	mov	x1, x19
fffffff00c111df4: 940008a1     	bl	0xfffffff00c114078 <PT_LOAD#0+0x35d4078>
fffffff00c111df8: 1400034c     	b	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c111dfc: d2800016     	mov	x22, #0x0       // =0
fffffff00c111e00: 528057e0     	mov	w0, #0x2bf      // =703
fffffff00c111e04: 72bc0000     	movk	w0, #0xe000, lsl #16
fffffff00c111e08: b9402328     	ldr	w8, [x25, #0x20]
fffffff00c111e0c: 7100091f     	cmp	w8, #0x2
fffffff00c111e10: 540068c1     	b.ne	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c111e14: f9400aa8     	ldr	x8, [x21, #0x10]
fffffff00c111e18: f100091f     	cmp	x8, #0x2
fffffff00c111e1c: 52800788     	mov	w8, #0x3c       // =60
fffffff00c111e20: 7a480300     	ccmp	w24, w8, #0x0, eq
fffffff00c111e24: 52800d88     	mov	w8, #0x6c       // =108
fffffff00c111e28: 7a4822e0     	ccmp	w23, w8, #0x0, hs
fffffff00c111e2c: 540067e3     	b.lo	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c111e30: f94012a0     	ldr	x0, [x21, #0x20]
fffffff00c111e34: b40055e0     	cbz	x0, 0xfffffff00c1128f0 <PT_LOAD#0+0x35d28f0>
fffffff00c111e38: 90fde8e8     	adrp	x8, 0xfffffff007e2d000
fffffff00c111e3c: 91324108     	add	x8, x8, #0xc90
fffffff00c111e40: f9400101     	ldr	x1, [x8]
fffffff00c111e44: 97fe6c32     	bl	0xfffffff00c0acf0c <PT_LOAD#0+0x356cf0c>
fffffff00c111e48: b40066a0     	cbz	x0, 0xfffffff00c112b1c <PT_LOAD#0+0x35d2b1c>
fffffff00c111e4c: f94012a1     	ldr	x1, [x21, #0x20]
fffffff00c111e50: 140002a9     	b	0xfffffff00c1128f4 <PT_LOAD#0+0x35d28f4>
fffffff00c111e54: d2800002     	mov	x2, #0x0        // =0
fffffff00c111e58: d10203a0     	sub	x0, x29, #0x80
fffffff00c111e5c: aa1303e1     	mov	x1, x19
fffffff00c111e60: 97fff6d0     	bl	0xfffffff00c10f9a0 <PT_LOAD#0+0x35cf9a0>
fffffff00c111e64: 14000331     	b	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c111e68: d2800017     	mov	x23, #0x0       // =0
fffffff00c111e6c: 528057e0     	mov	w0, #0x2bf      // =703
fffffff00c111e70: 72bc0000     	movk	w0, #0xe000, lsl #16
fffffff00c111e74: b9402328     	ldr	w8, [x25, #0x20]
fffffff00c111e78: 7100091f     	cmp	w8, #0x2
fffffff00c111e7c: 54006561     	b.ne	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c111e80: f9400aa8     	ldr	x8, [x21, #0x10]
fffffff00c111e84: f100091f     	cmp	x8, #0x2
fffffff00c111e88: 52800a88     	mov	w8, #0x54       // =84
fffffff00c111e8c: 7a480300     	ccmp	w24, w8, #0x0, eq
fffffff00c111e90: 52801e88     	mov	w8, #0xf4       // =244
fffffff00c111e94: 7a482280     	ccmp	w20, w8, #0x0, hs
fffffff00c111e98: 54006483     	b.lo	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c111e9c: f94012a0     	ldr	x0, [x21, #0x20]
fffffff00c111ea0: d0fde908     	adrp	x8, 0xfffffff007e33000
fffffff00c111ea4: 91282108     	add	x8, x8, #0xa08
fffffff00c111ea8: f9400101     	ldr	x1, [x8]
fffffff00c111eac: 97fe6c18     	bl	0xfffffff00c0acf0c <PT_LOAD#0+0x356cf0c>
fffffff00c111eb0: aa0003f4     	mov	x20, x0
fffffff00c111eb4: b40052e0     	cbz	x0, 0xfffffff00c112910 <PT_LOAD#0+0x35d2910>
fffffff00c111eb8: 9100c2a0     	add	x0, x21, #0x30
fffffff00c111ebc: 52801001     	mov	w1, #0x80       // =128
fffffff00c111ec0: 97ea8ff0     	bl	0xfffffff00bbb5e80 <PT_LOAD#0+0x3075e80>
fffffff00c111ec4: f101fc1f     	cmp	x0, #0x7f
fffffff00c111ec8: 540062a8     	b.hi	0xfffffff00c112b1c <PT_LOAD#0+0x35d2b1c>
fffffff00c111ecc: 9100c2a2     	add	x2, x21, #0x30
fffffff00c111ed0: 910132c3     	add	x3, x22, #0x4c
fffffff00c111ed4: aa1303e0     	mov	x0, x19
fffffff00c111ed8: aa1403e1     	mov	x1, x20
fffffff00c111edc: d28c3bd1     	mov	x17, #0x61de    // =25054
fffffff00c111ee0: d73f0af1     	blraa	x23, x17
fffffff00c111ee4: 35006220     	cbnz	w0, 0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c111ee8: b0fd85c8     	adrp	x8, 0xfffffff0071ca000
fffffff00c111eec: 3dc04500     	ldr	q0, [x8, #0x110]
fffffff00c111ef0: 3c8342c0     	stur	q0, [x22, #0x34]
fffffff00c111ef4: 52800a88     	mov	w8, #0x54       // =84
fffffff00c111ef8: b90006c8     	str	w8, [x22, #0x4]
fffffff00c111efc: 90fd85c8     	adrp	x8, 0xfffffff0071c9000
fffffff00c111f00: fd47c100     	ldr	d0, [x8, #0xf80]
fffffff00c111f04: fc01c2c0     	stur	d0, [x22, #0x1c]
fffffff00c111f08: 52800028     	mov	w8, #0x1        // =1
fffffff00c111f0c: f80442c8     	stur	x8, [x22, #0x44]
fffffff00c111f10: b9402ec8     	ldr	w8, [x22, #0x2c]
fffffff00c111f14: 12005d08     	and	w8, w8, #0xffffff
fffffff00c111f18: b9002ec8     	str	w8, [x22, #0x2c]
fffffff00c111f1c: 14000303     	b	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c111f20: d2800016     	mov	x22, #0x0       // =0
fffffff00c111f24: 528057e0     	mov	w0, #0x2bf      // =703
fffffff00c111f28: 72bc0000     	movk	w0, #0xe000, lsl #16
fffffff00c111f2c: b9402328     	ldr	w8, [x25, #0x20]
fffffff00c111f30: 7100091f     	cmp	w8, #0x2
fffffff00c111f34: 54005fa1     	b.ne	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c111f38: f9400aa8     	ldr	x8, [x21, #0x10]
fffffff00c111f3c: f100091f     	cmp	x8, #0x2
fffffff00c111f40: 52800a88     	mov	w8, #0x54       // =84
fffffff00c111f44: 7a480300     	ccmp	w24, w8, #0x0, eq
fffffff00c111f48: 52800e88     	mov	w8, #0x74       // =116
fffffff00c111f4c: 7a4822e0     	ccmp	w23, w8, #0x0, hs
fffffff00c111f50: 54005ec3     	b.lo	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c111f54: f94012a0     	ldr	x0, [x21, #0x20]
fffffff00c111f58: b4004e20     	cbz	x0, 0xfffffff00c11291c <PT_LOAD#0+0x35d291c>
fffffff00c111f5c: 90fde8e8     	adrp	x8, 0xfffffff007e2d000
fffffff00c111f60: 91324108     	add	x8, x8, #0xc90
fffffff00c111f64: f9400101     	ldr	x1, [x8]
fffffff00c111f68: 97fe6be9     	bl	0xfffffff00c0acf0c <PT_LOAD#0+0x356cf0c>
fffffff00c111f6c: b4005d80     	cbz	x0, 0xfffffff00c112b1c <PT_LOAD#0+0x35d2b1c>
fffffff00c111f70: f94012a2     	ldr	x2, [x21, #0x20]
fffffff00c111f74: 1400026b     	b	0xfffffff00c112920 <PT_LOAD#0+0x35d2920>
fffffff00c111f78: d2800016     	mov	x22, #0x0       // =0
fffffff00c111f7c: 528057e0     	mov	w0, #0x2bf      // =703
fffffff00c111f80: 72bc0000     	movk	w0, #0xe000, lsl #16
fffffff00c111f84: b9402328     	ldr	w8, [x25, #0x20]
fffffff00c111f88: 7100091f     	cmp	w8, #0x2
fffffff00c111f8c: 54005ce1     	b.ne	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c111f90: f9400aa8     	ldr	x8, [x21, #0x10]
fffffff00c111f94: f100091f     	cmp	x8, #0x2
fffffff00c111f98: 52800a88     	mov	w8, #0x54       // =84
fffffff00c111f9c: 7a480300     	ccmp	w24, w8, #0x0, eq
fffffff00c111fa0: 52800d88     	mov	w8, #0x6c       // =108
fffffff00c111fa4: 7a4822e0     	ccmp	w23, w8, #0x0, hs
fffffff00c111fa8: 54005c03     	b.lo	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c111fac: f94012a0     	ldr	x0, [x21, #0x20]
fffffff00c111fb0: b4004e00     	cbz	x0, 0xfffffff00c112970 <PT_LOAD#0+0x35d2970>
fffffff00c111fb4: f0fde8c8     	adrp	x8, 0xfffffff007e2c000
fffffff00c111fb8: 91348108     	add	x8, x8, #0xd20
fffffff00c111fbc: f9400101     	ldr	x1, [x8]
fffffff00c111fc0: 97fe6bd3     	bl	0xfffffff00c0acf0c <PT_LOAD#0+0x356cf0c>
fffffff00c111fc4: b4005ac0     	cbz	x0, 0xfffffff00c112b1c <PT_LOAD#0+0x35d2b1c>
fffffff00c111fc8: f94012a1     	ldr	x1, [x21, #0x20]
fffffff00c111fcc: 1400026a     	b	0xfffffff00c112974 <PT_LOAD#0+0x35d2974>
fffffff00c111fd0: d2800008     	mov	x8, #0x0        // =0
fffffff00c111fd4: 528057e0     	mov	w0, #0x2bf      // =703
fffffff00c111fd8: 72bc0000     	movk	w0, #0xe000, lsl #16
fffffff00c111fdc: b9402309     	ldr	w9, [x24, #0x20]
fffffff00c111fe0: 7100053f     	cmp	w9, #0x1
fffffff00c111fe4: 54005a21     	b.ne	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c111fe8: f9400aa9     	ldr	x9, [x21, #0x10]
fffffff00c111fec: f100053f     	cmp	x9, #0x1
fffffff00c111ff0: 52800889     	mov	w9, #0x44       // =68
fffffff00c111ff4: 7a4902e0     	ccmp	w23, w9, #0x0, eq
fffffff00c111ff8: 52800a89     	mov	w9, #0x54       // =84
fffffff00c111ffc: 7a4922c0     	ccmp	w22, w9, #0x0, hs
fffffff00c112000: 54005943     	b.lo	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c112004: 9100f281     	add	x1, x20, #0x3c
fffffff00c112008: aa1303e0     	mov	x0, x19
fffffff00c11200c: d29c9fd1     	mov	x17, #0xe4fe    // =58622
fffffff00c112010: d73f0911     	blraa	x8, x17
fffffff00c112014: 350058a0     	cbnz	w0, 0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c112018: 90fd85c8     	adrp	x8, 0xfffffff0071ca000
fffffff00c11201c: 3dc07500     	ldr	q0, [x8, #0x1d0]
fffffff00c112020: 1400011c     	b	0xfffffff00c112490 <PT_LOAD#0+0x35d2490>
fffffff00c112024: d2800008     	mov	x8, #0x0        // =0
fffffff00c112028: 528057e0     	mov	w0, #0x2bf      // =703
fffffff00c11202c: 72bc0000     	movk	w0, #0xe000, lsl #16
fffffff00c112030: b9402309     	ldr	w9, [x24, #0x20]
fffffff00c112034: 7100053f     	cmp	w9, #0x1
fffffff00c112038: 54005781     	b.ne	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c11203c: f9400aa9     	ldr	x9, [x21, #0x10]
fffffff00c112040: f100053f     	cmp	x9, #0x1
fffffff00c112044: 52800789     	mov	w9, #0x3c       // =60
fffffff00c112048: 7a4902e0     	ccmp	w23, w9, #0x0, eq
fffffff00c11204c: 52800b89     	mov	w9, #0x5c       // =92
fffffff00c112050: 7a4922c0     	ccmp	w22, w9, #0x0, hs
fffffff00c112054: 540056a3     	b.lo	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c112058: 394082a9     	ldrb	w9, [x21, #0x20]
fffffff00c11205c: 12000121     	and	w1, w9, #0x1
fffffff00c112060: aa1303e0     	mov	x0, x19
fffffff00c112064: d28a18f1     	mov	x17, #0x50c7    // =20679
fffffff00c112068: d73f0911     	blraa	x8, x17
fffffff00c11206c: 350055e0     	cbnz	w0, 0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c112070: 90fd85c8     	adrp	x8, 0xfffffff0071ca000
fffffff00c112074: 3dc04d00     	ldr	q0, [x8, #0x130]
fffffff00c112078: 14000282     	b	0xfffffff00c112a80 <PT_LOAD#0+0x35d2a80>
fffffff00c11207c: d2800016     	mov	x22, #0x0       // =0
fffffff00c112080: 528057e0     	mov	w0, #0x2bf      // =703
fffffff00c112084: 72bc0000     	movk	w0, #0xe000, lsl #16
fffffff00c112088: b9402328     	ldr	w8, [x25, #0x20]
fffffff00c11208c: 7100051f     	cmp	w8, #0x1
fffffff00c112090: 540054c1     	b.ne	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c112094: f9400aa8     	ldr	x8, [x21, #0x10]
fffffff00c112098: f100051f     	cmp	x8, #0x1
fffffff00c11209c: 52800a88     	mov	w8, #0x54       // =84
fffffff00c1120a0: 7a480300     	ccmp	w24, w8, #0x0, eq
fffffff00c1120a4: 52802d88     	mov	w8, #0x16c      // =364
fffffff00c1120a8: 7a4822e0     	ccmp	w23, w8, #0x0, hs
fffffff00c1120ac: 540053e3     	b.lo	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c1120b0: 9100a2a0     	add	x0, x21, #0x28
fffffff00c1120b4: 52801001     	mov	w1, #0x80       // =128
fffffff00c1120b8: 97ea8f72     	bl	0xfffffff00bbb5e80 <PT_LOAD#0+0x3075e80>
fffffff00c1120bc: aa0003e8     	mov	x8, x0
fffffff00c1120c0: 528057e0     	mov	w0, #0x2bf      // =703
fffffff00c1120c4: 72bc0000     	movk	w0, #0xe000, lsl #16
fffffff00c1120c8: 11000c00     	add	w0, w0, #0x3
fffffff00c1120cc: f101fd1f     	cmp	x8, #0x7f
fffffff00c1120d0: 540052c8     	b.hi	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c1120d4: aa0003f7     	mov	x23, x0
fffffff00c1120d8: 9102c2a0     	add	x0, x21, #0xb0
fffffff00c1120dc: 52801001     	mov	w1, #0x80       // =128
fffffff00c1120e0: 97ea8f68     	bl	0xfffffff00bbb5e80 <PT_LOAD#0+0x3075e80>
fffffff00c1120e4: f101fc1f     	cmp	x0, #0x7f
fffffff00c1120e8: 54004dc9     	b.ls	0xfffffff00c112aa0 <PT_LOAD#0+0x35d2aa0>
fffffff00c1120ec: aa1703e0     	mov	x0, x23
fffffff00c1120f0: 1400028e     	b	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c1120f4: d2800016     	mov	x22, #0x0       // =0
fffffff00c1120f8: 528057e0     	mov	w0, #0x2bf      // =703
fffffff00c1120fc: 72bc0000     	movk	w0, #0xe000, lsl #16
fffffff00c112100: b9402328     	ldr	w8, [x25, #0x20]
fffffff00c112104: 7100091f     	cmp	w8, #0x2
fffffff00c112108: 54005101     	b.ne	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c11210c: f9400aa8     	ldr	x8, [x21, #0x10]
fffffff00c112110: f100091f     	cmp	x8, #0x2
fffffff00c112114: 52800788     	mov	w8, #0x3c       // =60
fffffff00c112118: 7a480300     	ccmp	w24, w8, #0x0, eq
fffffff00c11211c: 52800e88     	mov	w8, #0x74       // =116
fffffff00c112120: 7a4822e0     	ccmp	w23, w8, #0x0, hs
fffffff00c112124: 54005023     	b.lo	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c112128: f94012a0     	ldr	x0, [x21, #0x20]
fffffff00c11212c: b0fde908     	adrp	x8, 0xfffffff007e33000
fffffff00c112130: 91282108     	add	x8, x8, #0xa08
fffffff00c112134: f9400101     	ldr	x1, [x8]
fffffff00c112138: 97fe6b75     	bl	0xfffffff00c0acf0c <PT_LOAD#0+0x356cf0c>
fffffff00c11213c: aa0003e1     	mov	x1, x0
fffffff00c112140: b40042a0     	cbz	x0, 0xfffffff00c112994 <PT_LOAD#0+0x35d2994>
fffffff00c112144: f94016a2     	ldr	x2, [x21, #0x28]
fffffff00c112148: aa1303e0     	mov	x0, x19
fffffff00c11214c: d28d04f1     	mov	x17, #0x6827    // =26663
fffffff00c112150: d73f0ad1     	blraa	x22, x17
fffffff00c112154: 35004ea0     	cbnz	w0, 0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c112158: 90fd85c8     	adrp	x8, 0xfffffff0071ca000
fffffff00c11215c: 3dc07900     	ldr	q0, [x8, #0x1e0]
fffffff00c112160: 14000248     	b	0xfffffff00c112a80 <PT_LOAD#0+0x35d2a80>
fffffff00c112164: d2800016     	mov	x22, #0x0       // =0
fffffff00c112168: 528057e0     	mov	w0, #0x2bf      // =703
fffffff00c11216c: 72bc0000     	movk	w0, #0xe000, lsl #16
fffffff00c112170: b9402328     	ldr	w8, [x25, #0x20]
fffffff00c112174: 71000d1f     	cmp	w8, #0x3
fffffff00c112178: 54004d81     	b.ne	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c11217c: f9400aa8     	ldr	x8, [x21, #0x10]
fffffff00c112180: f1000d1f     	cmp	x8, #0x3
fffffff00c112184: 52800788     	mov	w8, #0x3c       // =60
fffffff00c112188: 7a480300     	ccmp	w24, w8, #0x0, eq
fffffff00c11218c: 52801088     	mov	w8, #0x84       // =132
fffffff00c112190: 7a4822e0     	ccmp	w23, w8, #0x0, hs
fffffff00c112194: 54004ca3     	b.lo	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c112198: f94012a0     	ldr	x0, [x21, #0x20]
fffffff00c11219c: b4000120     	cbz	x0, 0xfffffff00c1121c0 <PT_LOAD#0+0x35d21c0>
fffffff00c1121a0: d0fde8e8     	adrp	x8, 0xfffffff007e30000
fffffff00c1121a4: 91188108     	add	x8, x8, #0x620
fffffff00c1121a8: f9400101     	ldr	x1, [x8]
fffffff00c1121ac: 97fe6b58     	bl	0xfffffff00c0acf0c <PT_LOAD#0+0x356cf0c>
fffffff00c1121b0: aa0003e8     	mov	x8, x0
fffffff00c1121b4: 528057e0     	mov	w0, #0x2bf      // =703
fffffff00c1121b8: 72bc0000     	movk	w0, #0xe000, lsl #16
fffffff00c1121bc: b4004b48     	cbz	x8, 0xfffffff00c112b24 <PT_LOAD#0+0x35d2b24>
fffffff00c1121c0: f94016a0     	ldr	x0, [x21, #0x28]
fffffff00c1121c4: b40043c0     	cbz	x0, 0xfffffff00c112a3c <PT_LOAD#0+0x35d2a3c>
fffffff00c1121c8: f0fde8c8     	adrp	x8, 0xfffffff007e2d000
fffffff00c1121cc: 91324108     	add	x8, x8, #0xc90
fffffff00c1121d0: f9400101     	ldr	x1, [x8]
fffffff00c1121d4: 97fe6b4e     	bl	0xfffffff00c0acf0c <PT_LOAD#0+0x356cf0c>
fffffff00c1121d8: b4004a20     	cbz	x0, 0xfffffff00c112b1c <PT_LOAD#0+0x35d2b1c>
fffffff00c1121dc: f94016a2     	ldr	x2, [x21, #0x28]
fffffff00c1121e0: 14000218     	b	0xfffffff00c112a40 <PT_LOAD#0+0x35d2a40>
fffffff00c1121e4: d2800008     	mov	x8, #0x0        // =0
fffffff00c1121e8: 528057e0     	mov	w0, #0x2bf      // =703
fffffff00c1121ec: 72bc0000     	movk	w0, #0xe000, lsl #16
fffffff00c1121f0: b9402309     	ldr	w9, [x24, #0x20]
fffffff00c1121f4: 7100053f     	cmp	w9, #0x1
fffffff00c1121f8: 54004981     	b.ne	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c1121fc: f9400aa9     	ldr	x9, [x21, #0x10]
fffffff00c112200: f100053f     	cmp	x9, #0x1
fffffff00c112204: 52800789     	mov	w9, #0x3c       // =60
fffffff00c112208: 7a4902e0     	ccmp	w23, w9, #0x0, eq
fffffff00c11220c: 52800b89     	mov	w9, #0x5c       // =92
fffffff00c112210: 7a4922c0     	ccmp	w22, w9, #0x0, hs
fffffff00c112214: 540048a3     	b.lo	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c112218: f94012a1     	ldr	x1, [x21, #0x20]
fffffff00c11221c: aa1303e0     	mov	x0, x19
fffffff00c112220: d28a18f1     	mov	x17, #0x50c7    // =20679
fffffff00c112224: d73f0911     	blraa	x8, x17
fffffff00c112228: 35004800     	cbnz	w0, 0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c11222c: 90fd85c8     	adrp	x8, 0xfffffff0071ca000
fffffff00c112230: 3dc04100     	ldr	q0, [x8, #0x100]
fffffff00c112234: 14000213     	b	0xfffffff00c112a80 <PT_LOAD#0+0x35d2a80>
fffffff00c112238: d2800016     	mov	x22, #0x0       // =0
fffffff00c11223c: 528057e0     	mov	w0, #0x2bf      // =703
fffffff00c112240: 72bc0000     	movk	w0, #0xe000, lsl #16
fffffff00c112244: b9402328     	ldr	w8, [x25, #0x20]
fffffff00c112248: 7100091f     	cmp	w8, #0x2
fffffff00c11224c: 540046e1     	b.ne	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c112250: f9400aa8     	ldr	x8, [x21, #0x10]
fffffff00c112254: f100091f     	cmp	x8, #0x2
fffffff00c112258: 52800a88     	mov	w8, #0x54       // =84
fffffff00c11225c: 7a480300     	ccmp	w24, w8, #0x0, eq
fffffff00c112260: 52800d88     	mov	w8, #0x6c       // =108
fffffff00c112264: 7a4822e0     	ccmp	w23, w8, #0x0, hs
fffffff00c112268: 54004603     	b.lo	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c11226c: f94012a0     	ldr	x0, [x21, #0x20]
fffffff00c112270: b4003980     	cbz	x0, 0xfffffff00c1129a0 <PT_LOAD#0+0x35d29a0>
fffffff00c112274: d0fde8e8     	adrp	x8, 0xfffffff007e30000
fffffff00c112278: 91188108     	add	x8, x8, #0x620
fffffff00c11227c: f9400101     	ldr	x1, [x8]
fffffff00c112280: 97fe6b23     	bl	0xfffffff00c0acf0c <PT_LOAD#0+0x356cf0c>
fffffff00c112284: b40044c0     	cbz	x0, 0xfffffff00c112b1c <PT_LOAD#0+0x35d2b1c>
fffffff00c112288: f94012a1     	ldr	x1, [x21, #0x20]
fffffff00c11228c: 140001c6     	b	0xfffffff00c1129a4 <PT_LOAD#0+0x35d29a4>
fffffff00c112290: d2800008     	mov	x8, #0x0        // =0
fffffff00c112294: 528057e0     	mov	w0, #0x2bf      // =703
fffffff00c112298: 72bc0000     	movk	w0, #0xe000, lsl #16
fffffff00c11229c: b9402309     	ldr	w9, [x24, #0x20]
fffffff00c1122a0: 7100053f     	cmp	w9, #0x1
fffffff00c1122a4: 54004421     	b.ne	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c1122a8: f9400aa9     	ldr	x9, [x21, #0x10]
fffffff00c1122ac: f100053f     	cmp	x9, #0x1
fffffff00c1122b0: 52800809     	mov	w9, #0x40       // =64
fffffff00c1122b4: 7a4902e0     	ccmp	w23, w9, #0x0, eq
fffffff00c1122b8: 52800a89     	mov	w9, #0x54       // =84
fffffff00c1122bc: 7a4922c0     	ccmp	w22, w9, #0x0, hs
fffffff00c1122c0: 54004343     	b.lo	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c1122c4: 9100f281     	add	x1, x20, #0x3c
fffffff00c1122c8: aa1303e0     	mov	x0, x19
fffffff00c1122cc: d29c9fd1     	mov	x17, #0xe4fe    // =58622
fffffff00c1122d0: d73f0911     	blraa	x8, x17
fffffff00c1122d4: 350042a0     	cbnz	w0, 0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c1122d8: 90fd85c8     	adrp	x8, 0xfffffff0071ca000
fffffff00c1122dc: 3dc03100     	ldr	q0, [x8, #0xc0]
fffffff00c1122e0: 140001c2     	b	0xfffffff00c1129e8 <PT_LOAD#0+0x35d29e8>
fffffff00c1122e4: d2800008     	mov	x8, #0x0        // =0
fffffff00c1122e8: 528057e0     	mov	w0, #0x2bf      // =703
fffffff00c1122ec: 72bc0000     	movk	w0, #0xe000, lsl #16
fffffff00c1122f0: b9402309     	ldr	w9, [x24, #0x20]
fffffff00c1122f4: 7100053f     	cmp	w9, #0x1
fffffff00c1122f8: 54004181     	b.ne	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c1122fc: f9400aa9     	ldr	x9, [x21, #0x10]
fffffff00c112300: f100053f     	cmp	x9, #0x1
fffffff00c112304: 52800a89     	mov	w9, #0x54       // =84
fffffff00c112308: 7a4902e0     	ccmp	w23, w9, #0x0, eq
fffffff00c11230c: 7a4922c0     	ccmp	w22, w9, #0x0, hs
fffffff00c112310: 540040c3     	b.lo	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c112314: 91013281     	add	x1, x20, #0x4c
fffffff00c112318: aa1303e0     	mov	x0, x19
fffffff00c11231c: d29c9fd1     	mov	x17, #0xe4fe    // =58622
fffffff00c112320: d73f0911     	blraa	x8, x17
fffffff00c112324: 35004020     	cbnz	w0, 0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c112328: 90fd85c8     	adrp	x8, 0xfffffff0071ca000
fffffff00c11232c: 3dc06900     	ldr	q0, [x8, #0x1a0]
fffffff00c112330: 14000184     	b	0xfffffff00c112940 <PT_LOAD#0+0x35d2940>
fffffff00c112334: d2800008     	mov	x8, #0x0        // =0
fffffff00c112338: 528057e0     	mov	w0, #0x2bf      // =703
fffffff00c11233c: 72bc0000     	movk	w0, #0xe000, lsl #16
fffffff00c112340: b9402309     	ldr	w9, [x24, #0x20]
fffffff00c112344: 7100053f     	cmp	w9, #0x1
fffffff00c112348: 54003f01     	b.ne	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c11234c: f9400aa9     	ldr	x9, [x21, #0x10]
fffffff00c112350: f100053f     	cmp	x9, #0x1
fffffff00c112354: 52800789     	mov	w9, #0x3c       // =60
fffffff00c112358: 7a4902e0     	ccmp	w23, w9, #0x0, eq
fffffff00c11235c: 52800b89     	mov	w9, #0x5c       // =92
fffffff00c112360: 7a4922c0     	ccmp	w22, w9, #0x0, hs
fffffff00c112364: 54003e23     	b.lo	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c112368: f94012a1     	ldr	x1, [x21, #0x20]
fffffff00c11236c: aa1303e0     	mov	x0, x19
fffffff00c112370: d28a18f1     	mov	x17, #0x50c7    // =20679
fffffff00c112374: d73f0911     	blraa	x8, x17
fffffff00c112378: 35003d80     	cbnz	w0, 0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c11237c: 90fd85c8     	adrp	x8, 0xfffffff0071ca000
fffffff00c112380: 3dc03900     	ldr	q0, [x8, #0xe0]
fffffff00c112384: 140001bf     	b	0xfffffff00c112a80 <PT_LOAD#0+0x35d2a80>
fffffff00c112388: d2800016     	mov	x22, #0x0       // =0
fffffff00c11238c: 528057e0     	mov	w0, #0x2bf      // =703
fffffff00c112390: 72bc0000     	movk	w0, #0xe000, lsl #16
fffffff00c112394: b9402328     	ldr	w8, [x25, #0x20]
fffffff00c112398: 7100091f     	cmp	w8, #0x2
fffffff00c11239c: 54003c61     	b.ne	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c1123a0: f9400aa8     	ldr	x8, [x21, #0x10]
fffffff00c1123a4: f100091f     	cmp	x8, #0x2
fffffff00c1123a8: 52800808     	mov	w8, #0x40       // =64
fffffff00c1123ac: 7a480300     	ccmp	w24, w8, #0x0, eq
fffffff00c1123b0: 52800e88     	mov	w8, #0x74       // =116
fffffff00c1123b4: 7a4822e0     	ccmp	w23, w8, #0x0, hs
fffffff00c1123b8: 54003b83     	b.lo	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c1123bc: f94012a0     	ldr	x0, [x21, #0x20]
fffffff00c1123c0: b4003020     	cbz	x0, 0xfffffff00c1129c4 <PT_LOAD#0+0x35d29c4>
fffffff00c1123c4: f0fde8c8     	adrp	x8, 0xfffffff007e2d000
fffffff00c1123c8: 91252108     	add	x8, x8, #0x948
fffffff00c1123cc: f9400101     	ldr	x1, [x8]
fffffff00c1123d0: 97fe6acf     	bl	0xfffffff00c0acf0c <PT_LOAD#0+0x356cf0c>
fffffff00c1123d4: b4003a40     	cbz	x0, 0xfffffff00c112b1c <PT_LOAD#0+0x35d2b1c>
fffffff00c1123d8: f94012a1     	ldr	x1, [x21, #0x20]
fffffff00c1123dc: 1400017b     	b	0xfffffff00c1129c8 <PT_LOAD#0+0x35d29c8>
fffffff00c1123e0: d2800008     	mov	x8, #0x0        // =0
fffffff00c1123e4: 528057e0     	mov	w0, #0x2bf      // =703
fffffff00c1123e8: 72bc0000     	movk	w0, #0xe000, lsl #16
fffffff00c1123ec: b9402309     	ldr	w9, [x24, #0x20]
fffffff00c1123f0: 7100053f     	cmp	w9, #0x1
fffffff00c1123f4: 540039a1     	b.ne	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c1123f8: f9400aa9     	ldr	x9, [x21, #0x10]
fffffff00c1123fc: f100053f     	cmp	x9, #0x1
fffffff00c112400: 52800789     	mov	w9, #0x3c       // =60
fffffff00c112404: 7a4902e0     	ccmp	w23, w9, #0x0, eq
fffffff00c112408: 52800b89     	mov	w9, #0x5c       // =92
fffffff00c11240c: 7a4922c0     	ccmp	w22, w9, #0x0, hs
fffffff00c112410: 540038c3     	b.lo	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c112414: b94022a1     	ldr	w1, [x21, #0x20]
fffffff00c112418: aa1303e0     	mov	x0, x19
fffffff00c11241c: d28a18f1     	mov	x17, #0x50c7    // =20679
fffffff00c112420: d73f0911     	blraa	x8, x17
fffffff00c112424: 35003820     	cbnz	w0, 0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c112428: 90fd85c8     	adrp	x8, 0xfffffff0071ca000
fffffff00c11242c: 3dc05100     	ldr	q0, [x8, #0x140]
fffffff00c112430: 14000194     	b	0xfffffff00c112a80 <PT_LOAD#0+0x35d2a80>
fffffff00c112434: d2800008     	mov	x8, #0x0        // =0
fffffff00c112438: 528057e0     	mov	w0, #0x2bf      // =703
fffffff00c11243c: 72bc0000     	movk	w0, #0xe000, lsl #16
fffffff00c112440: b9402309     	ldr	w9, [x24, #0x20]
fffffff00c112444: 7100053f     	cmp	w9, #0x1
fffffff00c112448: 54003701     	b.ne	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c11244c: f9400aa9     	ldr	x9, [x21, #0x10]
fffffff00c112450: f100053f     	cmp	x9, #0x1
fffffff00c112454: 52800889     	mov	w9, #0x44       // =68
fffffff00c112458: 7a4902e0     	ccmp	w23, w9, #0x0, eq
fffffff00c11245c: 52800b89     	mov	w9, #0x5c       // =92
fffffff00c112460: 7a4922c0     	ccmp	w22, w9, #0x0, hs
fffffff00c112464: 54003623     	b.lo	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c112468: b94022a1     	ldr	w1, [x21, #0x20]
fffffff00c11246c: 394092a9     	ldrb	w9, [x21, #0x24]
fffffff00c112470: 9100f282     	add	x2, x20, #0x3c
fffffff00c112474: 12000123     	and	w3, w9, #0x1
fffffff00c112478: aa1303e0     	mov	x0, x19
fffffff00c11247c: d28c5351     	mov	x17, #0x629a    // =25242
fffffff00c112480: d73f0911     	blraa	x8, x17
fffffff00c112484: 35003520     	cbnz	w0, 0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c112488: 90fd85c8     	adrp	x8, 0xfffffff0071ca000
fffffff00c11248c: 3dc00100     	ldr	q0, [x8]
fffffff00c112490: 3c824280     	stur	q0, [x20, #0x24]
fffffff00c112494: 52800888     	mov	w8, #0x44       // =68
fffffff00c112498: 1400017c     	b	0xfffffff00c112a88 <PT_LOAD#0+0x35d2a88>
fffffff00c11249c: d2800008     	mov	x8, #0x0        // =0
fffffff00c1124a0: 528057e0     	mov	w0, #0x2bf      // =703
fffffff00c1124a4: 72bc0000     	movk	w0, #0xe000, lsl #16
fffffff00c1124a8: b9402309     	ldr	w9, [x24, #0x20]
fffffff00c1124ac: 7100053f     	cmp	w9, #0x1
fffffff00c1124b0: 540033c1     	b.ne	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c1124b4: f9400aa9     	ldr	x9, [x21, #0x10]
fffffff00c1124b8: f100053f     	cmp	x9, #0x1
fffffff00c1124bc: 52800789     	mov	w9, #0x3c       // =60
fffffff00c1124c0: 7a4902e0     	ccmp	w23, w9, #0x0, eq
fffffff00c1124c4: 52800a89     	mov	w9, #0x54       // =84
fffffff00c1124c8: 7a4922c0     	ccmp	w22, w9, #0x0, hs
fffffff00c1124cc: 540032e3     	b.lo	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c1124d0: aa1303e0     	mov	x0, x19
fffffff00c1124d4: d2860f51     	mov	x17, #0x307a    // =12410
fffffff00c1124d8: d73f0911     	blraa	x8, x17
fffffff00c1124dc: 35003260     	cbnz	w0, 0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c1124e0: 90fd85c8     	adrp	x8, 0xfffffff0071ca000
fffffff00c1124e4: 3dc01900     	ldr	q0, [x8, #0x60]
fffffff00c1124e8: 14000166     	b	0xfffffff00c112a80 <PT_LOAD#0+0x35d2a80>
fffffff00c1124ec: d2800008     	mov	x8, #0x0        // =0
fffffff00c1124f0: 528057e0     	mov	w0, #0x2bf      // =703
fffffff00c1124f4: 72bc0000     	movk	w0, #0xe000, lsl #16
fffffff00c1124f8: b9402309     	ldr	w9, [x24, #0x20]
fffffff00c1124fc: 7100053f     	cmp	w9, #0x1
fffffff00c112500: 54003141     	b.ne	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c112504: f9400aa9     	ldr	x9, [x21, #0x10]
fffffff00c112508: f100053f     	cmp	x9, #0x1
fffffff00c11250c: 52800789     	mov	w9, #0x3c       // =60
fffffff00c112510: 7a4902e0     	ccmp	w23, w9, #0x0, eq
fffffff00c112514: 52800b89     	mov	w9, #0x5c       // =92
fffffff00c112518: 7a4922c0     	ccmp	w22, w9, #0x0, hs
fffffff00c11251c: 54003063     	b.lo	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c112520: f94012a1     	ldr	x1, [x21, #0x20]
fffffff00c112524: aa1303e0     	mov	x0, x19
fffffff00c112528: d28a18f1     	mov	x17, #0x50c7    // =20679
fffffff00c11252c: d73f0911     	blraa	x8, x17
fffffff00c112530: 35002fc0     	cbnz	w0, 0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c112534: f0fd85a8     	adrp	x8, 0xfffffff0071c9000
fffffff00c112538: 3dc3fd00     	ldr	q0, [x8, #0xff0]
fffffff00c11253c: 14000151     	b	0xfffffff00c112a80 <PT_LOAD#0+0x35d2a80>
fffffff00c112540: d2800008     	mov	x8, #0x0        // =0
fffffff00c112544: 528057e0     	mov	w0, #0x2bf      // =703
fffffff00c112548: 72bc0000     	movk	w0, #0xe000, lsl #16
fffffff00c11254c: b9402309     	ldr	w9, [x24, #0x20]
fffffff00c112550: 7100053f     	cmp	w9, #0x1
fffffff00c112554: 54002ea1     	b.ne	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c112558: f9400aa9     	ldr	x9, [x21, #0x10]
fffffff00c11255c: f100053f     	cmp	x9, #0x1
fffffff00c112560: 52800a89     	mov	w9, #0x54       // =84
fffffff00c112564: 7a4902e0     	ccmp	w23, w9, #0x0, eq
fffffff00c112568: 52800b89     	mov	w9, #0x5c       // =92
fffffff00c11256c: 7a4922c0     	ccmp	w22, w9, #0x0, hs
fffffff00c112570: 54002dc3     	b.lo	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c112574: b94022a1     	ldr	w1, [x21, #0x20]
fffffff00c112578: 91013282     	add	x2, x20, #0x4c
fffffff00c11257c: aa1303e0     	mov	x0, x19
fffffff00c112580: d28725d1     	mov	x17, #0x392e    // =14638
fffffff00c112584: d73f0911     	blraa	x8, x17
fffffff00c112588: 35002d00     	cbnz	w0, 0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c11258c: 90fd85c8     	adrp	x8, 0xfffffff0071ca000
fffffff00c112590: 3dc04900     	ldr	q0, [x8, #0x120]
fffffff00c112594: 140000eb     	b	0xfffffff00c112940 <PT_LOAD#0+0x35d2940>
fffffff00c112598: d2800002     	mov	x2, #0x0        // =0
fffffff00c11259c: 910083e0     	add	x0, sp, #0x20
fffffff00c1125a0: aa1303e1     	mov	x1, x19
fffffff00c1125a4: 940008e6     	bl	0xfffffff00c11493c <PT_LOAD#0+0x35d493c>
fffffff00c1125a8: 14000160     	b	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c1125ac: d2800017     	mov	x23, #0x0       // =0
fffffff00c1125b0: 528057e0     	mov	w0, #0x2bf      // =703
fffffff00c1125b4: 72bc0000     	movk	w0, #0xe000, lsl #16
fffffff00c1125b8: b9402328     	ldr	w8, [x25, #0x20]
fffffff00c1125bc: 7100051f     	cmp	w8, #0x1
fffffff00c1125c0: 54002b41     	b.ne	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c1125c4: f9400aa8     	ldr	x8, [x21, #0x10]
fffffff00c1125c8: f100051f     	cmp	x8, #0x1
fffffff00c1125cc: 52800788     	mov	w8, #0x3c       // =60
fffffff00c1125d0: 7a480300     	ccmp	w24, w8, #0x0, eq
fffffff00c1125d4: 52801b88     	mov	w8, #0xdc       // =220
fffffff00c1125d8: 7a4822c0     	ccmp	w22, w8, #0x0, hs
fffffff00c1125dc: 54002a63     	b.lo	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c1125e0: 9100a2a0     	add	x0, x21, #0x28
fffffff00c1125e4: 52801001     	mov	w1, #0x80       // =128
fffffff00c1125e8: 97ea8e26     	bl	0xfffffff00bbb5e80 <PT_LOAD#0+0x3075e80>
fffffff00c1125ec: f101fc1f     	cmp	x0, #0x7f
fffffff00c1125f0: 54002968     	b.hi	0xfffffff00c112b1c <PT_LOAD#0+0x35d2b1c>
fffffff00c1125f4: 9100a2a1     	add	x1, x21, #0x28
fffffff00c1125f8: aa1303e0     	mov	x0, x19
fffffff00c1125fc: d29c9fd1     	mov	x17, #0xe4fe    // =58622
fffffff00c112600: d73f0af1     	blraa	x23, x17
fffffff00c112604: 35002920     	cbnz	w0, 0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c112608: 90fd85c8     	adrp	x8, 0xfffffff0071ca000
fffffff00c11260c: 3dc07100     	ldr	q0, [x8, #0x1c0]
fffffff00c112610: 1400011c     	b	0xfffffff00c112a80 <PT_LOAD#0+0x35d2a80>
fffffff00c112614: d2800014     	mov	x20, #0x0       // =0
fffffff00c112618: 528057e0     	mov	w0, #0x2bf      // =703
fffffff00c11261c: 72bc0000     	movk	w0, #0xe000, lsl #16
fffffff00c112620: b9402328     	ldr	w8, [x25, #0x20]
fffffff00c112624: 7100091f     	cmp	w8, #0x2
fffffff00c112628: 54002801     	b.ne	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c11262c: f9400aa8     	ldr	x8, [x21, #0x10]
fffffff00c112630: f100091f     	cmp	x8, #0x2
fffffff00c112634: 540027a1     	b.ne	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c112638: 7101b31f     	cmp	w24, #0x6c
fffffff00c11263c: 54002763     	b.lo	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c112640: b4000077     	cbz	x23, 0xfffffff00c11264c <PT_LOAD#0+0x35d264c>
fffffff00c112644: 7100f2df     	cmp	w22, #0x3c
fffffff00c112648: 54002703     	b.lo	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c11264c: f94012a0     	ldr	x0, [x21, #0x20]
fffffff00c112650: b0fde908     	adrp	x8, 0xfffffff007e33000
fffffff00c112654: 91282108     	add	x8, x8, #0xa08
fffffff00c112658: f9400101     	ldr	x1, [x8]
fffffff00c11265c: 97fe6a2c     	bl	0xfffffff00c0acf0c <PT_LOAD#0+0x356cf0c>
fffffff00c112660: aa0003e1     	mov	x1, x0
fffffff00c112664: b4002580     	cbz	x0, 0xfffffff00c112b14 <PT_LOAD#0+0x35d2b14>
fffffff00c112668: aa1303e0     	mov	x0, x19
fffffff00c11266c: d28e7b11     	mov	x17, #0x73d8    // =29656
fffffff00c112670: d73f0a91     	blraa	x20, x17
fffffff00c112674: 52800000     	mov	w0, #0x0        // =0
fffffff00c112678: 1400012c     	b	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c11267c: d2800002     	mov	x2, #0x0        // =0
fffffff00c112680: 910203e0     	add	x0, sp, #0x80
fffffff00c112684: aa1303e1     	mov	x1, x19
fffffff00c112688: 94000519     	bl	0xfffffff00c113aec <PT_LOAD#0+0x35d3aec>
fffffff00c11268c: 14000127     	b	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c112690: d2800016     	mov	x22, #0x0       // =0
fffffff00c112694: 528057e0     	mov	w0, #0x2bf      // =703
fffffff00c112698: 72bc0000     	movk	w0, #0xe000, lsl #16
fffffff00c11269c: b9402328     	ldr	w8, [x25, #0x20]
fffffff00c1126a0: 7100091f     	cmp	w8, #0x2
fffffff00c1126a4: 54002421     	b.ne	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c1126a8: f9400aa8     	ldr	x8, [x21, #0x10]
fffffff00c1126ac: f100091f     	cmp	x8, #0x2
fffffff00c1126b0: 52800788     	mov	w8, #0x3c       // =60
fffffff00c1126b4: 7a480300     	ccmp	w24, w8, #0x0, eq
fffffff00c1126b8: 52800d88     	mov	w8, #0x6c       // =108
fffffff00c1126bc: 7a4822e0     	ccmp	w23, w8, #0x0, hs
fffffff00c1126c0: 54002343     	b.lo	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c1126c4: f94012a0     	ldr	x0, [x21, #0x20]
fffffff00c1126c8: b4001960     	cbz	x0, 0xfffffff00c1129f4 <PT_LOAD#0+0x35d29f4>
fffffff00c1126cc: d0fde8c8     	adrp	x8, 0xfffffff007e2c000
fffffff00c1126d0: 912b0108     	add	x8, x8, #0xac0
fffffff00c1126d4: f9400101     	ldr	x1, [x8]
fffffff00c1126d8: 97fe6a0d     	bl	0xfffffff00c0acf0c <PT_LOAD#0+0x356cf0c>
fffffff00c1126dc: b4002200     	cbz	x0, 0xfffffff00c112b1c <PT_LOAD#0+0x35d2b1c>
fffffff00c1126e0: f94012a1     	ldr	x1, [x21, #0x20]
fffffff00c1126e4: 140000c5     	b	0xfffffff00c1129f8 <PT_LOAD#0+0x35d29f8>
fffffff00c1126e8: d2800008     	mov	x8, #0x0        // =0
fffffff00c1126ec: 528057e0     	mov	w0, #0x2bf      // =703
fffffff00c1126f0: 72bc0000     	movk	w0, #0xe000, lsl #16
fffffff00c1126f4: b9402309     	ldr	w9, [x24, #0x20]
fffffff00c1126f8: 7100053f     	cmp	w9, #0x1
fffffff00c1126fc: 54002161     	b.ne	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c112700: f9400aa9     	ldr	x9, [x21, #0x10]
fffffff00c112704: f100053f     	cmp	x9, #0x1
fffffff00c112708: 52800a89     	mov	w9, #0x54       // =84
fffffff00c11270c: 7a4902e0     	ccmp	w23, w9, #0x0, eq
fffffff00c112710: 52800b89     	mov	w9, #0x5c       // =92
fffffff00c112714: 7a4922c0     	ccmp	w22, w9, #0x0, hs
fffffff00c112718: 54002083     	b.lo	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c11271c: b94022a1     	ldr	w1, [x21, #0x20]
fffffff00c112720: 91013282     	add	x2, x20, #0x4c
fffffff00c112724: aa1303e0     	mov	x0, x19
fffffff00c112728: d28725d1     	mov	x17, #0x392e    // =14638
fffffff00c11272c: d73f0911     	blraa	x8, x17
fffffff00c112730: 35001fc0     	cbnz	w0, 0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c112734: 90fd85c8     	adrp	x8, 0xfffffff0071ca000
fffffff00c112738: 3dc02100     	ldr	q0, [x8, #0x80]
fffffff00c11273c: 140000e3     	b	0xfffffff00c112ac8 <PT_LOAD#0+0x35d2ac8>
fffffff00c112740: d2800016     	mov	x22, #0x0       // =0
fffffff00c112744: 528057e0     	mov	w0, #0x2bf      // =703
fffffff00c112748: 72bc0000     	movk	w0, #0xe000, lsl #16
fffffff00c11274c: b9402328     	ldr	w8, [x25, #0x20]
fffffff00c112750: 71000d1f     	cmp	w8, #0x3
fffffff00c112754: 54001ea1     	b.ne	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c112758: f9400aa8     	ldr	x8, [x21, #0x10]
fffffff00c11275c: f1000d1f     	cmp	x8, #0x3
fffffff00c112760: 52800788     	mov	w8, #0x3c       // =60
fffffff00c112764: 7a480300     	ccmp	w24, w8, #0x0, eq
fffffff00c112768: 52801088     	mov	w8, #0x84       // =132
fffffff00c11276c: 7a4822e0     	ccmp	w23, w8, #0x0, hs
fffffff00c112770: 54001dc3     	b.lo	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c112774: f94012a0     	ldr	x0, [x21, #0x20]
fffffff00c112778: b4000120     	cbz	x0, 0xfffffff00c11279c <PT_LOAD#0+0x35d279c>
fffffff00c11277c: d0fde8e8     	adrp	x8, 0xfffffff007e30000
fffffff00c112780: 91188108     	add	x8, x8, #0x620
fffffff00c112784: f9400101     	ldr	x1, [x8]
fffffff00c112788: 97fe69e1     	bl	0xfffffff00c0acf0c <PT_LOAD#0+0x356cf0c>
fffffff00c11278c: aa0003e8     	mov	x8, x0
fffffff00c112790: 528057e0     	mov	w0, #0x2bf      // =703
fffffff00c112794: 72bc0000     	movk	w0, #0xe000, lsl #16
fffffff00c112798: b4001c68     	cbz	x8, 0xfffffff00c112b24 <PT_LOAD#0+0x35d2b24>
fffffff00c11279c: f94016a0     	ldr	x0, [x21, #0x28]
fffffff00c1127a0: b4001600     	cbz	x0, 0xfffffff00c112a60 <PT_LOAD#0+0x35d2a60>
fffffff00c1127a4: f0fde8c8     	adrp	x8, 0xfffffff007e2d000
fffffff00c1127a8: 91324108     	add	x8, x8, #0xc90
fffffff00c1127ac: f9400101     	ldr	x1, [x8]
fffffff00c1127b0: 97fe69d7     	bl	0xfffffff00c0acf0c <PT_LOAD#0+0x356cf0c>
fffffff00c1127b4: b4001b40     	cbz	x0, 0xfffffff00c112b1c <PT_LOAD#0+0x35d2b1c>
fffffff00c1127b8: f94016a2     	ldr	x2, [x21, #0x28]
fffffff00c1127bc: 140000aa     	b	0xfffffff00c112a64 <PT_LOAD#0+0x35d2a64>
fffffff00c1127c0: d2800008     	mov	x8, #0x0        // =0
fffffff00c1127c4: 528057e0     	mov	w0, #0x2bf      // =703
fffffff00c1127c8: 72bc0000     	movk	w0, #0xe000, lsl #16
fffffff00c1127cc: b9402309     	ldr	w9, [x24, #0x20]
fffffff00c1127d0: 7100053f     	cmp	w9, #0x1
fffffff00c1127d4: 54001aa1     	b.ne	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c1127d8: f9400aa9     	ldr	x9, [x21, #0x10]
fffffff00c1127dc: f100053f     	cmp	x9, #0x1
fffffff00c1127e0: 52800a89     	mov	w9, #0x54       // =84
fffffff00c1127e4: 7a4902e0     	ccmp	w23, w9, #0x0, eq
fffffff00c1127e8: 7a4922c0     	ccmp	w22, w9, #0x0, hs
fffffff00c1127ec: 540019e3     	b.lo	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c1127f0: 91013281     	add	x1, x20, #0x4c
fffffff00c1127f4: aa1303e0     	mov	x0, x19
fffffff00c1127f8: d29c9fd1     	mov	x17, #0xe4fe    // =58622
fffffff00c1127fc: d73f0911     	blraa	x8, x17
fffffff00c112800: 35001940     	cbnz	w0, 0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c112804: 90fd85c8     	adrp	x8, 0xfffffff0071ca000
fffffff00c112808: 3dc02500     	ldr	q0, [x8, #0x90]
fffffff00c11280c: 140000af     	b	0xfffffff00c112ac8 <PT_LOAD#0+0x35d2ac8>
fffffff00c112810: d2800016     	mov	x22, #0x0       // =0
fffffff00c112814: 528057e0     	mov	w0, #0x2bf      // =703
fffffff00c112818: 72bc0000     	movk	w0, #0xe000, lsl #16
fffffff00c11281c: b9402328     	ldr	w8, [x25, #0x20]
fffffff00c112820: 7100091f     	cmp	w8, #0x2
fffffff00c112824: 54001821     	b.ne	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c112828: f9400aa8     	ldr	x8, [x21, #0x10]
fffffff00c11282c: f100091f     	cmp	x8, #0x2
fffffff00c112830: 52800788     	mov	w8, #0x3c       // =60
fffffff00c112834: 7a480300     	ccmp	w24, w8, #0x0, eq
fffffff00c112838: 52800e88     	mov	w8, #0x74       // =116
fffffff00c11283c: 7a4822e0     	ccmp	w23, w8, #0x0, hs
fffffff00c112840: 54001743     	b.lo	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c112844: f94012a0     	ldr	x0, [x21, #0x20]
fffffff00c112848: b4000e60     	cbz	x0, 0xfffffff00c112a14 <PT_LOAD#0+0x35d2a14>
fffffff00c11284c: d0fde8c8     	adrp	x8, 0xfffffff007e2c000
fffffff00c112850: 91348108     	add	x8, x8, #0xd20
fffffff00c112854: f9400101     	ldr	x1, [x8]
fffffff00c112858: 97fe69ad     	bl	0xfffffff00c0acf0c <PT_LOAD#0+0x356cf0c>
fffffff00c11285c: b4001600     	cbz	x0, 0xfffffff00c112b1c <PT_LOAD#0+0x35d2b1c>
fffffff00c112860: f94012a1     	ldr	x1, [x21, #0x20]
fffffff00c112864: 1400006d     	b	0xfffffff00c112a18 <PT_LOAD#0+0x35d2a18>
fffffff00c112868: d2800008     	mov	x8, #0x0        // =0
fffffff00c11286c: 528057e0     	mov	w0, #0x2bf      // =703
fffffff00c112870: 72bc0000     	movk	w0, #0xe000, lsl #16
fffffff00c112874: b9402309     	ldr	w9, [x24, #0x20]
fffffff00c112878: 7100053f     	cmp	w9, #0x1
fffffff00c11287c: 54001561     	b.ne	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c112880: f9400aa9     	ldr	x9, [x21, #0x10]
fffffff00c112884: f100053f     	cmp	x9, #0x1
fffffff00c112888: 52800789     	mov	w9, #0x3c       // =60
fffffff00c11288c: 7a4902e0     	ccmp	w23, w9, #0x0, eq
fffffff00c112890: 52800a89     	mov	w9, #0x54       // =84
fffffff00c112894: 7a4922c0     	ccmp	w22, w9, #0x0, hs
fffffff00c112898: 54001483     	b.lo	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c11289c: aa1303e0     	mov	x0, x19
fffffff00c1128a0: d2860f51     	mov	x17, #0x307a    // =12410
fffffff00c1128a4: d73f0911     	blraa	x8, x17
fffffff00c1128a8: 35001400     	cbnz	w0, 0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c1128ac: 90fd85c8     	adrp	x8, 0xfffffff0071ca000
fffffff00c1128b0: 3dc06d00     	ldr	q0, [x8, #0x1b0]
fffffff00c1128b4: 14000073     	b	0xfffffff00c112a80 <PT_LOAD#0+0x35d2a80>
fffffff00c1128b8: d2800001     	mov	x1, #0x0        // =0
fffffff00c1128bc: aa1303e0     	mov	x0, x19
fffffff00c1128c0: d29c9fd1     	mov	x17, #0xe4fe    // =58622
fffffff00c1128c4: d73f0ad1     	blraa	x22, x17
fffffff00c1128c8: 35001300     	cbnz	w0, 0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c1128cc: 90fd85c8     	adrp	x8, 0xfffffff0071ca000
fffffff00c1128d0: 3dc01500     	ldr	q0, [x8, #0x50]
fffffff00c1128d4: 1400006b     	b	0xfffffff00c112a80 <PT_LOAD#0+0x35d2a80>
fffffff00c1128d8: f94012a8     	ldr	x8, [x21, #0x20]
fffffff00c1128dc: b5001208     	cbnz	x8, 0xfffffff00c112b1c <PT_LOAD#0+0x35d2b1c>
fffffff00c1128e0: 17fffd07     	b	0xfffffff00c111cfc <PT_LOAD#0+0x35d1cfc>
fffffff00c1128e4: f94012a8     	ldr	x8, [x21, #0x20]
fffffff00c1128e8: b50011a8     	cbnz	x8, 0xfffffff00c112b1c <PT_LOAD#0+0x35d2b1c>
fffffff00c1128ec: 17fffd24     	b	0xfffffff00c111d7c <PT_LOAD#0+0x35d1d7c>
fffffff00c1128f0: d2800001     	mov	x1, #0x0        // =0
fffffff00c1128f4: aa1303e0     	mov	x0, x19
fffffff00c1128f8: d29c9fd1     	mov	x17, #0xe4fe    // =58622
fffffff00c1128fc: d73f0ad1     	blraa	x22, x17
fffffff00c112900: 35001140     	cbnz	w0, 0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c112904: 90fd85c8     	adrp	x8, 0xfffffff0071ca000
fffffff00c112908: 3dc05d00     	ldr	q0, [x8, #0x170]
fffffff00c11290c: 1400005d     	b	0xfffffff00c112a80 <PT_LOAD#0+0x35d2a80>
fffffff00c112910: f94012a8     	ldr	x8, [x21, #0x20]
fffffff00c112914: b5001048     	cbnz	x8, 0xfffffff00c112b1c <PT_LOAD#0+0x35d2b1c>
fffffff00c112918: 17fffd68     	b	0xfffffff00c111eb8 <PT_LOAD#0+0x35d1eb8>
fffffff00c11291c: d2800002     	mov	x2, #0x0        // =0
fffffff00c112920: b9402aa1     	ldr	w1, [x21, #0x28]
fffffff00c112924: 91013283     	add	x3, x20, #0x4c
fffffff00c112928: aa1303e0     	mov	x0, x19
fffffff00c11292c: d2941531     	mov	x17, #0xa0a9    // =41129
fffffff00c112930: d73f0ad1     	blraa	x22, x17
fffffff00c112934: 35000fa0     	cbnz	w0, 0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c112938: f0fd85a8     	adrp	x8, 0xfffffff0071c9000
fffffff00c11293c: 3dc3f900     	ldr	q0, [x8, #0xfe0]
fffffff00c112940: 3c834280     	stur	q0, [x20, #0x34]
fffffff00c112944: 52800a88     	mov	w8, #0x54       // =84
fffffff00c112948: b9000688     	str	w8, [x20, #0x4]
fffffff00c11294c: f0fd85a8     	adrp	x8, 0xfffffff0071c9000
fffffff00c112950: fd47c100     	ldr	d0, [x8, #0xf80]
fffffff00c112954: fc01c280     	stur	d0, [x20, #0x1c]
fffffff00c112958: 52800028     	mov	w8, #0x1        // =1
fffffff00c11295c: f8044288     	stur	x8, [x20, #0x44]
fffffff00c112960: b9402e88     	ldr	w8, [x20, #0x2c]
fffffff00c112964: 12005d08     	and	w8, w8, #0xffffff
fffffff00c112968: b9002e88     	str	w8, [x20, #0x2c]
fffffff00c11296c: 1400006f     	b	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c112970: d2800001     	mov	x1, #0x0        // =0
fffffff00c112974: 91013282     	add	x2, x20, #0x4c
fffffff00c112978: aa1303e0     	mov	x0, x19
fffffff00c11297c: d29795b1     	mov	x17, #0xbcad    // =48301
fffffff00c112980: d73f0ad1     	blraa	x22, x17
fffffff00c112984: 35000d20     	cbnz	w0, 0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c112988: 90fd85c8     	adrp	x8, 0xfffffff0071ca000
fffffff00c11298c: 3dc03d00     	ldr	q0, [x8, #0xf0]
fffffff00c112990: 1400004e     	b	0xfffffff00c112ac8 <PT_LOAD#0+0x35d2ac8>
fffffff00c112994: f94012a8     	ldr	x8, [x21, #0x20]
fffffff00c112998: b5000c28     	cbnz	x8, 0xfffffff00c112b1c <PT_LOAD#0+0x35d2b1c>
fffffff00c11299c: 17fffdea     	b	0xfffffff00c112144 <PT_LOAD#0+0x35d2144>
fffffff00c1129a0: d2800001     	mov	x1, #0x0        // =0
fffffff00c1129a4: 91013282     	add	x2, x20, #0x4c
fffffff00c1129a8: aa1303e0     	mov	x0, x19
fffffff00c1129ac: d29795b1     	mov	x17, #0xbcad    // =48301
fffffff00c1129b0: d73f0ad1     	blraa	x22, x17
fffffff00c1129b4: 35000ba0     	cbnz	w0, 0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c1129b8: 90fd85c8     	adrp	x8, 0xfffffff0071ca000
fffffff00c1129bc: 3dc00500     	ldr	q0, [x8, #0x10]
fffffff00c1129c0: 14000042     	b	0xfffffff00c112ac8 <PT_LOAD#0+0x35d2ac8>
fffffff00c1129c4: d2800001     	mov	x1, #0x0        // =0
fffffff00c1129c8: b9402aa2     	ldr	w2, [x21, #0x28]
fffffff00c1129cc: 9100f283     	add	x3, x20, #0x3c
fffffff00c1129d0: aa1303e0     	mov	x0, x19
fffffff00c1129d4: d281c5d1     	mov	x17, #0xe2e     // =3630
fffffff00c1129d8: d73f0ad1     	blraa	x22, x17
fffffff00c1129dc: 35000a60     	cbnz	w0, 0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c1129e0: 90fd85c8     	adrp	x8, 0xfffffff0071ca000
fffffff00c1129e4: 3dc02d00     	ldr	q0, [x8, #0xb0]
fffffff00c1129e8: 3c824280     	stur	q0, [x20, #0x24]
fffffff00c1129ec: 52800808     	mov	w8, #0x40       // =64
fffffff00c1129f0: 14000026     	b	0xfffffff00c112a88 <PT_LOAD#0+0x35d2a88>
fffffff00c1129f4: d2800001     	mov	x1, #0x0        // =0
fffffff00c1129f8: aa1303e0     	mov	x0, x19
fffffff00c1129fc: d29c9fd1     	mov	x17, #0xe4fe    // =58622
fffffff00c112a00: d73f0ad1     	blraa	x22, x17
fffffff00c112a04: 35000920     	cbnz	w0, 0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c112a08: 90fd85c8     	adrp	x8, 0xfffffff0071ca000
fffffff00c112a0c: 3dc01d00     	ldr	q0, [x8, #0x70]
fffffff00c112a10: 1400001c     	b	0xfffffff00c112a80 <PT_LOAD#0+0x35d2a80>
fffffff00c112a14: d2800001     	mov	x1, #0x0        // =0
fffffff00c112a18: 3940a2a8     	ldrb	w8, [x21, #0x28]
fffffff00c112a1c: 12000102     	and	w2, w8, #0x1
fffffff00c112a20: aa1303e0     	mov	x0, x19
fffffff00c112a24: d28d04f1     	mov	x17, #0x6827    // =26663
fffffff00c112a28: d73f0ad1     	blraa	x22, x17
fffffff00c112a2c: 350007e0     	cbnz	w0, 0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c112a30: 90fd85c8     	adrp	x8, 0xfffffff0071ca000
fffffff00c112a34: 3dc02900     	ldr	q0, [x8, #0xa0]
fffffff00c112a38: 14000012     	b	0xfffffff00c112a80 <PT_LOAD#0+0x35d2a80>
fffffff00c112a3c: d2800002     	mov	x2, #0x0        // =0
fffffff00c112a40: f94012a1     	ldr	x1, [x21, #0x20]
fffffff00c112a44: aa1303e0     	mov	x0, x19
fffffff00c112a48: d29795b1     	mov	x17, #0xbcad    // =48301
fffffff00c112a4c: d73f0ad1     	blraa	x22, x17
fffffff00c112a50: 350006c0     	cbnz	w0, 0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c112a54: 90fd85c8     	adrp	x8, 0xfffffff0071ca000
fffffff00c112a58: 3dc00900     	ldr	q0, [x8, #0x20]
fffffff00c112a5c: 14000009     	b	0xfffffff00c112a80 <PT_LOAD#0+0x35d2a80>
fffffff00c112a60: d2800002     	mov	x2, #0x0        // =0
fffffff00c112a64: f94012a1     	ldr	x1, [x21, #0x20]
fffffff00c112a68: aa1303e0     	mov	x0, x19
fffffff00c112a6c: d29795b1     	mov	x17, #0xbcad    // =48301
fffffff00c112a70: d73f0ad1     	blraa	x22, x17
fffffff00c112a74: 350005a0     	cbnz	w0, 0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c112a78: 90fd85c8     	adrp	x8, 0xfffffff0071ca000
fffffff00c112a7c: 3dc00d00     	ldr	q0, [x8, #0x30]
fffffff00c112a80: 3c824280     	stur	q0, [x20, #0x24]
fffffff00c112a84: 52800788     	mov	w8, #0x3c       // =60
fffffff00c112a88: b9000688     	str	w8, [x20, #0x4]
fffffff00c112a8c: 5296d1a8     	mov	w8, #0xb68d     // =46733
fffffff00c112a90: 72a9b448     	movk	w8, #0x4da2, lsl #16
fffffff00c112a94: f801c288     	stur	x8, [x20, #0x1c]
fffffff00c112a98: f803429f     	stur	xzr, [x20, #0x34]
fffffff00c112a9c: 14000023     	b	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c112aa0: f9409aa3     	ldr	x3, [x21, #0x130]
fffffff00c112aa4: 9100a2a1     	add	x1, x21, #0x28
fffffff00c112aa8: 9102c2a2     	add	x2, x21, #0xb0
fffffff00c112aac: 91013284     	add	x4, x20, #0x4c
fffffff00c112ab0: aa1303e0     	mov	x0, x19
fffffff00c112ab4: d2970851     	mov	x17, #0xb842    // =47170
fffffff00c112ab8: d73f0ad1     	blraa	x22, x17
fffffff00c112abc: 35000360     	cbnz	w0, 0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c112ac0: 90fd85c8     	adrp	x8, 0xfffffff0071ca000
fffffff00c112ac4: 3dc06100     	ldr	q0, [x8, #0x180]
fffffff00c112ac8: 3c834280     	stur	q0, [x20, #0x34]
fffffff00c112acc: 52800a88     	mov	w8, #0x54       // =84
fffffff00c112ad0: b9000688     	str	w8, [x20, #0x4]
fffffff00c112ad4: f0fd85a8     	adrp	x8, 0xfffffff0071c9000
fffffff00c112ad8: fd47c100     	ldr	d0, [x8, #0xf80]
fffffff00c112adc: fc01c280     	stur	d0, [x20, #0x1c]
fffffff00c112ae0: 52800028     	mov	w8, #0x1        // =1
fffffff00c112ae4: f8044288     	stur	x8, [x20, #0x44]
fffffff00c112ae8: 91009288     	add	x8, x20, #0x24
fffffff00c112aec: 52800309     	mov	w9, #0x18       // =24
fffffff00c112af0: aa0803f0     	mov	x16, x8
fffffff00c112af4: f2eba9f0     	movk	x16, #0x5d4f, lsl #48
fffffff00c112af8: dac10a09     	pacda	x9, x16
fffffff00c112afc: b9402e88     	ldr	w8, [x20, #0x2c]
fffffff00c112b00: 12009d08     	and	w8, w8, #0xff00ff
fffffff00c112b04: 32088108     	orr	w8, w8, #0x1000100
fffffff00c112b08: f8024289     	stur	x9, [x20, #0x24]
fffffff00c112b0c: 2905fe88     	stp	w8, wzr, [x20, #0x2c]
fffffff00c112b10: 14000006     	b	0xfffffff00c112b28 <PT_LOAD#0+0x35d2b28>
fffffff00c112b14: f94012a8     	ldr	x8, [x21, #0x20]
fffffff00c112b18: b4ffda88     	cbz	x8, 0xfffffff00c112668 <PT_LOAD#0+0x35d2668>
fffffff00c112b1c: 528057e0     	mov	w0, #0x2bf      // =703
fffffff00c112b20: 72bc0000     	movk	w0, #0xe000, lsl #16
fffffff00c112b24: 11000c00     	add	w0, w0, #0x3
fffffff00c112b28: a9527bfd     	ldp	x29, x30, [sp, #0x120]
fffffff00c112b2c: a9514ff4     	ldp	x20, x19, [sp, #0x110]
fffffff00c112b30: a95057f6     	ldp	x22, x21, [sp, #0x100]
fffffff00c112b34: a94f5ff8     	ldp	x24, x23, [sp, #0xf0]
fffffff00c112b38: a94e67fa     	ldp	x26, x25, [sp, #0xe0]
fffffff00c112b3c: 9104c3ff     	add	sp, sp, #0x130
fffffff00c112b40: d65f0fff     	retab
