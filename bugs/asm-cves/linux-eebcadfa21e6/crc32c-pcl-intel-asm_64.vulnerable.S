# linux-eebcadfa21e6: linux 84ebf9dbe652355461b3e2f4693ce7b7402c30ca arch/x86/crypto/crc32c-pcl-intel-asm_64.S (CONFIG_FRAME_POINTER), expanded by prepare_kernel.py





	.text
	.globl	crc_pcl
	.p2align	4
crc_pcl:
	pushq	%rbx
	pushq	%rdi
	pushq	%rsi
	movq	%rdx, %r8
	movq	%rdi, %rcx
	cmpq	$200, %rsi
	jb	.Lsmall
	negq	%rdi
	andq	$7, %rdi
	je	.Lproc_block
.Ldo_align:
	movq	(%rcx), %rbx
	addq	%rdi, %rcx
	subq	%rdi, %rsi
.Lalign_loop:
	crc32b	%bl, %r8d
	shrq	$8, %rbx
	decq	%rdi
	jne	.Lalign_loop
.Lproc_block:
	movq	%rsi, %rbx
	cmpq	$3072, %rsi                     # imm = 0xC00
	jae	.Lfull_block
.Lcontinue_block:
	movq	$2731, %rax                     # imm = 0xAAB
	mull	%esi
	shrq	$16, %rax
	leaq	(%rcx,%rax,8), %rcx
	leaq	(%rcx,%rax,8), %rdx
	leaq	(%rdx,%rax,8), %r11
	xorq	%r9, %r9
	xorq	%r10, %r10
	leaq	jump_table(%rip), %rdi
	movq	(%rdi,%rax,8), %rdi
	jmpq	*%rdi
.Lfull_block:
	movl	$128, %eax
	leaq	2048(%rcx), %rdx
	leaq	3072(%rcx), %r11
	addq	$1024, %rcx                     # imm = 0x400
	xorq	%r9, %r9
	xorq	%r10, %r10
.set i, 128
.Lcrc_128:
	crc32q	-1024(%rcx), %r8
	crc32q	-1024(%rdx), %r9
	crc32q	-1024(%r11), %r10
.set i, 127
.Lcrc_127:
	crc32q	-1016(%rcx), %r8
	crc32q	-1016(%rdx), %r9
	crc32q	-1016(%r11), %r10
.set i, 126
.Lcrc_126:
	crc32q	-1008(%rcx), %r8
	crc32q	-1008(%rdx), %r9
	crc32q	-1008(%r11), %r10
.set i, 125
.Lcrc_125:
	crc32q	-1000(%rcx), %r8
	crc32q	-1000(%rdx), %r9
	crc32q	-1000(%r11), %r10
.set i, 124
.Lcrc_124:
	crc32q	-992(%rcx), %r8
	crc32q	-992(%rdx), %r9
	crc32q	-992(%r11), %r10
.set i, 123
.Lcrc_123:
	crc32q	-984(%rcx), %r8
	crc32q	-984(%rdx), %r9
	crc32q	-984(%r11), %r10
.set i, 122
.Lcrc_122:
	crc32q	-976(%rcx), %r8
	crc32q	-976(%rdx), %r9
	crc32q	-976(%r11), %r10
.set i, 121
.Lcrc_121:
	crc32q	-968(%rcx), %r8
	crc32q	-968(%rdx), %r9
	crc32q	-968(%r11), %r10
.set i, 120
.Lcrc_120:
	crc32q	-960(%rcx), %r8
	crc32q	-960(%rdx), %r9
	crc32q	-960(%r11), %r10
.set i, 119
.Lcrc_119:
	crc32q	-952(%rcx), %r8
	crc32q	-952(%rdx), %r9
	crc32q	-952(%r11), %r10
.set i, 118
.Lcrc_118:
	crc32q	-944(%rcx), %r8
	crc32q	-944(%rdx), %r9
	crc32q	-944(%r11), %r10
.set i, 117
.Lcrc_117:
	crc32q	-936(%rcx), %r8
	crc32q	-936(%rdx), %r9
	crc32q	-936(%r11), %r10
.set i, 116
.Lcrc_116:
	crc32q	-928(%rcx), %r8
	crc32q	-928(%rdx), %r9
	crc32q	-928(%r11), %r10
.set i, 115
.Lcrc_115:
	crc32q	-920(%rcx), %r8
	crc32q	-920(%rdx), %r9
	crc32q	-920(%r11), %r10
.set i, 114
.Lcrc_114:
	crc32q	-912(%rcx), %r8
	crc32q	-912(%rdx), %r9
	crc32q	-912(%r11), %r10
.set i, 113
.Lcrc_113:
	crc32q	-904(%rcx), %r8
	crc32q	-904(%rdx), %r9
	crc32q	-904(%r11), %r10
.set i, 112
.Lcrc_112:
	crc32q	-896(%rcx), %r8
	crc32q	-896(%rdx), %r9
	crc32q	-896(%r11), %r10
.set i, 111
.Lcrc_111:
	crc32q	-888(%rcx), %r8
	crc32q	-888(%rdx), %r9
	crc32q	-888(%r11), %r10
.set i, 110
.Lcrc_110:
	crc32q	-880(%rcx), %r8
	crc32q	-880(%rdx), %r9
	crc32q	-880(%r11), %r10
.set i, 109
.Lcrc_109:
	crc32q	-872(%rcx), %r8
	crc32q	-872(%rdx), %r9
	crc32q	-872(%r11), %r10
.set i, 108
.Lcrc_108:
	crc32q	-864(%rcx), %r8
	crc32q	-864(%rdx), %r9
	crc32q	-864(%r11), %r10
.set i, 107
.Lcrc_107:
	crc32q	-856(%rcx), %r8
	crc32q	-856(%rdx), %r9
	crc32q	-856(%r11), %r10
.set i, 106
.Lcrc_106:
	crc32q	-848(%rcx), %r8
	crc32q	-848(%rdx), %r9
	crc32q	-848(%r11), %r10
.set i, 105
.Lcrc_105:
	crc32q	-840(%rcx), %r8
	crc32q	-840(%rdx), %r9
	crc32q	-840(%r11), %r10
.set i, 104
.Lcrc_104:
	crc32q	-832(%rcx), %r8
	crc32q	-832(%rdx), %r9
	crc32q	-832(%r11), %r10
.set i, 103
.Lcrc_103:
	crc32q	-824(%rcx), %r8
	crc32q	-824(%rdx), %r9
	crc32q	-824(%r11), %r10
.set i, 102
.Lcrc_102:
	crc32q	-816(%rcx), %r8
	crc32q	-816(%rdx), %r9
	crc32q	-816(%r11), %r10
.set i, 101
.Lcrc_101:
	crc32q	-808(%rcx), %r8
	crc32q	-808(%rdx), %r9
	crc32q	-808(%r11), %r10
.set i, 100
.Lcrc_100:
	crc32q	-800(%rcx), %r8
	crc32q	-800(%rdx), %r9
	crc32q	-800(%r11), %r10
.set i, 99
.Lcrc_99:
	crc32q	-792(%rcx), %r8
	crc32q	-792(%rdx), %r9
	crc32q	-792(%r11), %r10
.set i, 98
.Lcrc_98:
	crc32q	-784(%rcx), %r8
	crc32q	-784(%rdx), %r9
	crc32q	-784(%r11), %r10
.set i, 97
.Lcrc_97:
	crc32q	-776(%rcx), %r8
	crc32q	-776(%rdx), %r9
	crc32q	-776(%r11), %r10
.set i, 96
.Lcrc_96:
	crc32q	-768(%rcx), %r8
	crc32q	-768(%rdx), %r9
	crc32q	-768(%r11), %r10
.set i, 95
.Lcrc_95:
	crc32q	-760(%rcx), %r8
	crc32q	-760(%rdx), %r9
	crc32q	-760(%r11), %r10
.set i, 94
.Lcrc_94:
	crc32q	-752(%rcx), %r8
	crc32q	-752(%rdx), %r9
	crc32q	-752(%r11), %r10
.set i, 93
.Lcrc_93:
	crc32q	-744(%rcx), %r8
	crc32q	-744(%rdx), %r9
	crc32q	-744(%r11), %r10
.set i, 92
.Lcrc_92:
	crc32q	-736(%rcx), %r8
	crc32q	-736(%rdx), %r9
	crc32q	-736(%r11), %r10
.set i, 91
.Lcrc_91:
	crc32q	-728(%rcx), %r8
	crc32q	-728(%rdx), %r9
	crc32q	-728(%r11), %r10
.set i, 90
.Lcrc_90:
	crc32q	-720(%rcx), %r8
	crc32q	-720(%rdx), %r9
	crc32q	-720(%r11), %r10
.set i, 89
.Lcrc_89:
	crc32q	-712(%rcx), %r8
	crc32q	-712(%rdx), %r9
	crc32q	-712(%r11), %r10
.set i, 88
.Lcrc_88:
	crc32q	-704(%rcx), %r8
	crc32q	-704(%rdx), %r9
	crc32q	-704(%r11), %r10
.set i, 87
.Lcrc_87:
	crc32q	-696(%rcx), %r8
	crc32q	-696(%rdx), %r9
	crc32q	-696(%r11), %r10
.set i, 86
.Lcrc_86:
	crc32q	-688(%rcx), %r8
	crc32q	-688(%rdx), %r9
	crc32q	-688(%r11), %r10
.set i, 85
.Lcrc_85:
	crc32q	-680(%rcx), %r8
	crc32q	-680(%rdx), %r9
	crc32q	-680(%r11), %r10
.set i, 84
.Lcrc_84:
	crc32q	-672(%rcx), %r8
	crc32q	-672(%rdx), %r9
	crc32q	-672(%r11), %r10
.set i, 83
.Lcrc_83:
	crc32q	-664(%rcx), %r8
	crc32q	-664(%rdx), %r9
	crc32q	-664(%r11), %r10
.set i, 82
.Lcrc_82:
	crc32q	-656(%rcx), %r8
	crc32q	-656(%rdx), %r9
	crc32q	-656(%r11), %r10
.set i, 81
.Lcrc_81:
	crc32q	-648(%rcx), %r8
	crc32q	-648(%rdx), %r9
	crc32q	-648(%r11), %r10
.set i, 80
.Lcrc_80:
	crc32q	-640(%rcx), %r8
	crc32q	-640(%rdx), %r9
	crc32q	-640(%r11), %r10
.set i, 79
.Lcrc_79:
	crc32q	-632(%rcx), %r8
	crc32q	-632(%rdx), %r9
	crc32q	-632(%r11), %r10
.set i, 78
.Lcrc_78:
	crc32q	-624(%rcx), %r8
	crc32q	-624(%rdx), %r9
	crc32q	-624(%r11), %r10
.set i, 77
.Lcrc_77:
	crc32q	-616(%rcx), %r8
	crc32q	-616(%rdx), %r9
	crc32q	-616(%r11), %r10
.set i, 76
.Lcrc_76:
	crc32q	-608(%rcx), %r8
	crc32q	-608(%rdx), %r9
	crc32q	-608(%r11), %r10
.set i, 75
.Lcrc_75:
	crc32q	-600(%rcx), %r8
	crc32q	-600(%rdx), %r9
	crc32q	-600(%r11), %r10
.set i, 74
.Lcrc_74:
	crc32q	-592(%rcx), %r8
	crc32q	-592(%rdx), %r9
	crc32q	-592(%r11), %r10
.set i, 73
.Lcrc_73:
	crc32q	-584(%rcx), %r8
	crc32q	-584(%rdx), %r9
	crc32q	-584(%r11), %r10
.set i, 72
.Lcrc_72:
	crc32q	-576(%rcx), %r8
	crc32q	-576(%rdx), %r9
	crc32q	-576(%r11), %r10
.set i, 71
.Lcrc_71:
	crc32q	-568(%rcx), %r8
	crc32q	-568(%rdx), %r9
	crc32q	-568(%r11), %r10
.set i, 70
.Lcrc_70:
	crc32q	-560(%rcx), %r8
	crc32q	-560(%rdx), %r9
	crc32q	-560(%r11), %r10
.set i, 69
.Lcrc_69:
	crc32q	-552(%rcx), %r8
	crc32q	-552(%rdx), %r9
	crc32q	-552(%r11), %r10
.set i, 68
.Lcrc_68:
	crc32q	-544(%rcx), %r8
	crc32q	-544(%rdx), %r9
	crc32q	-544(%r11), %r10
.set i, 67
.Lcrc_67:
	crc32q	-536(%rcx), %r8
	crc32q	-536(%rdx), %r9
	crc32q	-536(%r11), %r10
.set i, 66
.Lcrc_66:
	crc32q	-528(%rcx), %r8
	crc32q	-528(%rdx), %r9
	crc32q	-528(%r11), %r10
.set i, 65
.Lcrc_65:
	crc32q	-520(%rcx), %r8
	crc32q	-520(%rdx), %r9
	crc32q	-520(%r11), %r10
.set i, 64
.Lcrc_64:
	crc32q	-512(%rcx), %r8
	crc32q	-512(%rdx), %r9
	crc32q	-512(%r11), %r10
.set i, 63
.Lcrc_63:
	crc32q	-504(%rcx), %r8
	crc32q	-504(%rdx), %r9
	crc32q	-504(%r11), %r10
.set i, 62
.Lcrc_62:
	crc32q	-496(%rcx), %r8
	crc32q	-496(%rdx), %r9
	crc32q	-496(%r11), %r10
.set i, 61
.Lcrc_61:
	crc32q	-488(%rcx), %r8
	crc32q	-488(%rdx), %r9
	crc32q	-488(%r11), %r10
.set i, 60
.Lcrc_60:
	crc32q	-480(%rcx), %r8
	crc32q	-480(%rdx), %r9
	crc32q	-480(%r11), %r10
.set i, 59
.Lcrc_59:
	crc32q	-472(%rcx), %r8
	crc32q	-472(%rdx), %r9
	crc32q	-472(%r11), %r10
.set i, 58
.Lcrc_58:
	crc32q	-464(%rcx), %r8
	crc32q	-464(%rdx), %r9
	crc32q	-464(%r11), %r10
.set i, 57
.Lcrc_57:
	crc32q	-456(%rcx), %r8
	crc32q	-456(%rdx), %r9
	crc32q	-456(%r11), %r10
.set i, 56
.Lcrc_56:
	crc32q	-448(%rcx), %r8
	crc32q	-448(%rdx), %r9
	crc32q	-448(%r11), %r10
.set i, 55
.Lcrc_55:
	crc32q	-440(%rcx), %r8
	crc32q	-440(%rdx), %r9
	crc32q	-440(%r11), %r10
.set i, 54
.Lcrc_54:
	crc32q	-432(%rcx), %r8
	crc32q	-432(%rdx), %r9
	crc32q	-432(%r11), %r10
.set i, 53
.Lcrc_53:
	crc32q	-424(%rcx), %r8
	crc32q	-424(%rdx), %r9
	crc32q	-424(%r11), %r10
.set i, 52
.Lcrc_52:
	crc32q	-416(%rcx), %r8
	crc32q	-416(%rdx), %r9
	crc32q	-416(%r11), %r10
.set i, 51
.Lcrc_51:
	crc32q	-408(%rcx), %r8
	crc32q	-408(%rdx), %r9
	crc32q	-408(%r11), %r10
.set i, 50
.Lcrc_50:
	crc32q	-400(%rcx), %r8
	crc32q	-400(%rdx), %r9
	crc32q	-400(%r11), %r10
.set i, 49
.Lcrc_49:
	crc32q	-392(%rcx), %r8
	crc32q	-392(%rdx), %r9
	crc32q	-392(%r11), %r10
.set i, 48
.Lcrc_48:
	crc32q	-384(%rcx), %r8
	crc32q	-384(%rdx), %r9
	crc32q	-384(%r11), %r10
.set i, 47
.Lcrc_47:
	crc32q	-376(%rcx), %r8
	crc32q	-376(%rdx), %r9
	crc32q	-376(%r11), %r10
.set i, 46
.Lcrc_46:
	crc32q	-368(%rcx), %r8
	crc32q	-368(%rdx), %r9
	crc32q	-368(%r11), %r10
.set i, 45
.Lcrc_45:
	crc32q	-360(%rcx), %r8
	crc32q	-360(%rdx), %r9
	crc32q	-360(%r11), %r10
.set i, 44
.Lcrc_44:
	crc32q	-352(%rcx), %r8
	crc32q	-352(%rdx), %r9
	crc32q	-352(%r11), %r10
.set i, 43
.Lcrc_43:
	crc32q	-344(%rcx), %r8
	crc32q	-344(%rdx), %r9
	crc32q	-344(%r11), %r10
.set i, 42
.Lcrc_42:
	crc32q	-336(%rcx), %r8
	crc32q	-336(%rdx), %r9
	crc32q	-336(%r11), %r10
.set i, 41
.Lcrc_41:
	crc32q	-328(%rcx), %r8
	crc32q	-328(%rdx), %r9
	crc32q	-328(%r11), %r10
.set i, 40
.Lcrc_40:
	crc32q	-320(%rcx), %r8
	crc32q	-320(%rdx), %r9
	crc32q	-320(%r11), %r10
.set i, 39
.Lcrc_39:
	crc32q	-312(%rcx), %r8
	crc32q	-312(%rdx), %r9
	crc32q	-312(%r11), %r10
.set i, 38
.Lcrc_38:
	crc32q	-304(%rcx), %r8
	crc32q	-304(%rdx), %r9
	crc32q	-304(%r11), %r10
.set i, 37
.Lcrc_37:
	crc32q	-296(%rcx), %r8
	crc32q	-296(%rdx), %r9
	crc32q	-296(%r11), %r10
.set i, 36
.Lcrc_36:
	crc32q	-288(%rcx), %r8
	crc32q	-288(%rdx), %r9
	crc32q	-288(%r11), %r10
.set i, 35
.Lcrc_35:
	crc32q	-280(%rcx), %r8
	crc32q	-280(%rdx), %r9
	crc32q	-280(%r11), %r10
.set i, 34
.Lcrc_34:
	crc32q	-272(%rcx), %r8
	crc32q	-272(%rdx), %r9
	crc32q	-272(%r11), %r10
.set i, 33
.Lcrc_33:
	crc32q	-264(%rcx), %r8
	crc32q	-264(%rdx), %r9
	crc32q	-264(%r11), %r10
.set i, 32
.Lcrc_32:
	crc32q	-256(%rcx), %r8
	crc32q	-256(%rdx), %r9
	crc32q	-256(%r11), %r10
.set i, 31
.Lcrc_31:
	crc32q	-248(%rcx), %r8
	crc32q	-248(%rdx), %r9
	crc32q	-248(%r11), %r10
.set i, 30
.Lcrc_30:
	crc32q	-240(%rcx), %r8
	crc32q	-240(%rdx), %r9
	crc32q	-240(%r11), %r10
.set i, 29
.Lcrc_29:
	crc32q	-232(%rcx), %r8
	crc32q	-232(%rdx), %r9
	crc32q	-232(%r11), %r10
.set i, 28
.Lcrc_28:
	crc32q	-224(%rcx), %r8
	crc32q	-224(%rdx), %r9
	crc32q	-224(%r11), %r10
.set i, 27
.Lcrc_27:
	crc32q	-216(%rcx), %r8
	crc32q	-216(%rdx), %r9
	crc32q	-216(%r11), %r10
.set i, 26
.Lcrc_26:
	crc32q	-208(%rcx), %r8
	crc32q	-208(%rdx), %r9
	crc32q	-208(%r11), %r10
.set i, 25
.Lcrc_25:
	crc32q	-200(%rcx), %r8
	crc32q	-200(%rdx), %r9
	crc32q	-200(%r11), %r10
.set i, 24
.Lcrc_24:
	crc32q	-192(%rcx), %r8
	crc32q	-192(%rdx), %r9
	crc32q	-192(%r11), %r10
.set i, 23
.Lcrc_23:
	crc32q	-184(%rcx), %r8
	crc32q	-184(%rdx), %r9
	crc32q	-184(%r11), %r10
.set i, 22
.Lcrc_22:
	crc32q	-176(%rcx), %r8
	crc32q	-176(%rdx), %r9
	crc32q	-176(%r11), %r10
.set i, 21
.Lcrc_21:
	crc32q	-168(%rcx), %r8
	crc32q	-168(%rdx), %r9
	crc32q	-168(%r11), %r10
.set i, 20
.Lcrc_20:
	crc32q	-160(%rcx), %r8
	crc32q	-160(%rdx), %r9
	crc32q	-160(%r11), %r10
.set i, 19
.Lcrc_19:
	crc32q	-152(%rcx), %r8
	crc32q	-152(%rdx), %r9
	crc32q	-152(%r11), %r10
.set i, 18
.Lcrc_18:
	crc32q	-144(%rcx), %r8
	crc32q	-144(%rdx), %r9
	crc32q	-144(%r11), %r10
.set i, 17
.Lcrc_17:
	crc32q	-136(%rcx), %r8
	crc32q	-136(%rdx), %r9
	crc32q	-136(%r11), %r10
.set i, 16
.Lcrc_16:
	crc32q	-128(%rcx), %r8
	crc32q	-128(%rdx), %r9
	crc32q	-128(%r11), %r10
.set i, 15
.Lcrc_15:
	crc32q	-120(%rcx), %r8
	crc32q	-120(%rdx), %r9
	crc32q	-120(%r11), %r10
.set i, 14
.Lcrc_14:
	crc32q	-112(%rcx), %r8
	crc32q	-112(%rdx), %r9
	crc32q	-112(%r11), %r10
.set i, 13
.Lcrc_13:
	crc32q	-104(%rcx), %r8
	crc32q	-104(%rdx), %r9
	crc32q	-104(%r11), %r10
.set i, 12
.Lcrc_12:
	crc32q	-96(%rcx), %r8
	crc32q	-96(%rdx), %r9
	crc32q	-96(%r11), %r10
.set i, 11
.Lcrc_11:
	crc32q	-88(%rcx), %r8
	crc32q	-88(%rdx), %r9
	crc32q	-88(%r11), %r10
.set i, 10
.Lcrc_10:
	crc32q	-80(%rcx), %r8
	crc32q	-80(%rdx), %r9
	crc32q	-80(%r11), %r10
.set i, 9
.Lcrc_9:
	crc32q	-72(%rcx), %r8
	crc32q	-72(%rdx), %r9
	crc32q	-72(%r11), %r10
.set i, 8
.Lcrc_8:
	crc32q	-64(%rcx), %r8
	crc32q	-64(%rdx), %r9
	crc32q	-64(%r11), %r10
.set i, 7
.Lcrc_7:
	crc32q	-56(%rcx), %r8
	crc32q	-56(%rdx), %r9
	crc32q	-56(%r11), %r10
.set i, 6
.Lcrc_6:
	crc32q	-48(%rcx), %r8
	crc32q	-48(%rdx), %r9
	crc32q	-48(%r11), %r10
.set i, 5
.Lcrc_5:
	crc32q	-40(%rcx), %r8
	crc32q	-40(%rdx), %r9
	crc32q	-40(%r11), %r10
.set i, 4
.Lcrc_4:
	crc32q	-32(%rcx), %r8
	crc32q	-32(%rdx), %r9
	crc32q	-32(%r11), %r10
.set i, 3
.Lcrc_3:
	crc32q	-24(%rcx), %r8
	crc32q	-24(%rdx), %r9
	crc32q	-24(%r11), %r10
.set i, 2
.Lcrc_2:
	crc32q	-16(%rcx), %r8
	crc32q	-16(%rdx), %r9
	crc32q	-16(%r11), %r10
.set i, 1
.Lcrc_1:
	crc32q	-8(%rcx), %r8
	crc32q	-8(%rdx), %r9
	movq	%r11, %rcx
	leaq	K_table-8(%rip), %rdi
	shlq	$3, %rax
	pmovzxdq	(%rdi,%rax), %xmm0
	leal	(%eax,%eax,2), %eax
	subq	%rax, %rbx
	movq	%r8, %xmm1
	pclmulqdq	$0, %xmm0, %xmm1
	movq	%r9, %xmm2
	pclmulqdq	$16, %xmm0, %xmm2
	pxor	%xmm2, %xmm1
	movq	%xmm1, %rax
	xorq	-8(%r11), %rax
	movq	%r10, %r8
	crc32q	%rax, %r8
.Lcrc_0:
	movq	%rbx, %rsi
	cmpq	$3072, %rbx                     # imm = 0xC00
	jae	.Lfull_block
	cmpq	$200, %rbx
	jae	.Lcontinue_block
.Lsmall:
	testq	%rsi, %rsi
	je	.Ldone
	movl	%esi, %eax
	shrl	$3, %eax
	je	.Ldo_dword
.Ldo_qwords:
	crc32q	(%rcx), %r8
	addq	$8, %rcx
	decl	%eax
	jne	.Ldo_qwords
.Ldo_dword:
	testl	$4, %esi
	je	.Ldo_word
	crc32l	(%rcx), %r8d
	addq	$4, %rcx
.Ldo_word:
	testl	$2, %esi
	je	.Ldo_byte
	crc32w	(%rcx), %r8d
	addq	$2, %rcx
.Ldo_byte:
	testl	$1, %esi
	je	.Ldone
	crc32b	(%rcx), %r8d
.Ldone:
	movq	%r8, %rax
	popq	%rsi
	popq	%rdi
	popq	%rbx
	retq
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
jump_table:
.set i, 0
	.quad	.Lcrc_0
.set i, 1
	.quad	.Lcrc_1
.set i, 2
	.quad	.Lcrc_2
.set i, 3
	.quad	.Lcrc_3
.set i, 4
	.quad	.Lcrc_4
.set i, 5
	.quad	.Lcrc_5
.set i, 6
	.quad	.Lcrc_6
.set i, 7
	.quad	.Lcrc_7
.set i, 8
	.quad	.Lcrc_8
.set i, 9
	.quad	.Lcrc_9
.set i, 10
	.quad	.Lcrc_10
.set i, 11
	.quad	.Lcrc_11
.set i, 12
	.quad	.Lcrc_12
.set i, 13
	.quad	.Lcrc_13
.set i, 14
	.quad	.Lcrc_14
.set i, 15
	.quad	.Lcrc_15
.set i, 16
	.quad	.Lcrc_16
.set i, 17
	.quad	.Lcrc_17
.set i, 18
	.quad	.Lcrc_18
.set i, 19
	.quad	.Lcrc_19
.set i, 20
	.quad	.Lcrc_20
.set i, 21
	.quad	.Lcrc_21
.set i, 22
	.quad	.Lcrc_22
.set i, 23
	.quad	.Lcrc_23
.set i, 24
	.quad	.Lcrc_24
.set i, 25
	.quad	.Lcrc_25
.set i, 26
	.quad	.Lcrc_26
.set i, 27
	.quad	.Lcrc_27
.set i, 28
	.quad	.Lcrc_28
.set i, 29
	.quad	.Lcrc_29
.set i, 30
	.quad	.Lcrc_30
.set i, 31
	.quad	.Lcrc_31
.set i, 32
	.quad	.Lcrc_32
.set i, 33
	.quad	.Lcrc_33
.set i, 34
	.quad	.Lcrc_34
.set i, 35
	.quad	.Lcrc_35
.set i, 36
	.quad	.Lcrc_36
.set i, 37
	.quad	.Lcrc_37
.set i, 38
	.quad	.Lcrc_38
.set i, 39
	.quad	.Lcrc_39
.set i, 40
	.quad	.Lcrc_40
.set i, 41
	.quad	.Lcrc_41
.set i, 42
	.quad	.Lcrc_42
.set i, 43
	.quad	.Lcrc_43
.set i, 44
	.quad	.Lcrc_44
.set i, 45
	.quad	.Lcrc_45
.set i, 46
	.quad	.Lcrc_46
.set i, 47
	.quad	.Lcrc_47
.set i, 48
	.quad	.Lcrc_48
.set i, 49
	.quad	.Lcrc_49
.set i, 50
	.quad	.Lcrc_50
.set i, 51
	.quad	.Lcrc_51
.set i, 52
	.quad	.Lcrc_52
.set i, 53
	.quad	.Lcrc_53
.set i, 54
	.quad	.Lcrc_54
.set i, 55
	.quad	.Lcrc_55
.set i, 56
	.quad	.Lcrc_56
.set i, 57
	.quad	.Lcrc_57
.set i, 58
	.quad	.Lcrc_58
.set i, 59
	.quad	.Lcrc_59
.set i, 60
	.quad	.Lcrc_60
.set i, 61
	.quad	.Lcrc_61
.set i, 62
	.quad	.Lcrc_62
.set i, 63
	.quad	.Lcrc_63
.set i, 64
	.quad	.Lcrc_64
.set i, 65
	.quad	.Lcrc_65
.set i, 66
	.quad	.Lcrc_66
.set i, 67
	.quad	.Lcrc_67
.set i, 68
	.quad	.Lcrc_68
.set i, 69
	.quad	.Lcrc_69
.set i, 70
	.quad	.Lcrc_70
.set i, 71
	.quad	.Lcrc_71
.set i, 72
	.quad	.Lcrc_72
.set i, 73
	.quad	.Lcrc_73
.set i, 74
	.quad	.Lcrc_74
.set i, 75
	.quad	.Lcrc_75
.set i, 76
	.quad	.Lcrc_76
.set i, 77
	.quad	.Lcrc_77
.set i, 78
	.quad	.Lcrc_78
.set i, 79
	.quad	.Lcrc_79
.set i, 80
	.quad	.Lcrc_80
.set i, 81
	.quad	.Lcrc_81
.set i, 82
	.quad	.Lcrc_82
.set i, 83
	.quad	.Lcrc_83
.set i, 84
	.quad	.Lcrc_84
.set i, 85
	.quad	.Lcrc_85
.set i, 86
	.quad	.Lcrc_86
.set i, 87
	.quad	.Lcrc_87
.set i, 88
	.quad	.Lcrc_88
.set i, 89
	.quad	.Lcrc_89
.set i, 90
	.quad	.Lcrc_90
.set i, 91
	.quad	.Lcrc_91
.set i, 92
	.quad	.Lcrc_92
.set i, 93
	.quad	.Lcrc_93
.set i, 94
	.quad	.Lcrc_94
.set i, 95
	.quad	.Lcrc_95
.set i, 96
	.quad	.Lcrc_96
.set i, 97
	.quad	.Lcrc_97
.set i, 98
	.quad	.Lcrc_98
.set i, 99
	.quad	.Lcrc_99
.set i, 100
	.quad	.Lcrc_100
.set i, 101
	.quad	.Lcrc_101
.set i, 102
	.quad	.Lcrc_102
.set i, 103
	.quad	.Lcrc_103
.set i, 104
	.quad	.Lcrc_104
.set i, 105
	.quad	.Lcrc_105
.set i, 106
	.quad	.Lcrc_106
.set i, 107
	.quad	.Lcrc_107
.set i, 108
	.quad	.Lcrc_108
.set i, 109
	.quad	.Lcrc_109
.set i, 110
	.quad	.Lcrc_110
.set i, 111
	.quad	.Lcrc_111
.set i, 112
	.quad	.Lcrc_112
.set i, 113
	.quad	.Lcrc_113
.set i, 114
	.quad	.Lcrc_114
.set i, 115
	.quad	.Lcrc_115
.set i, 116
	.quad	.Lcrc_116
.set i, 117
	.quad	.Lcrc_117
.set i, 118
	.quad	.Lcrc_118
.set i, 119
	.quad	.Lcrc_119
.set i, 120
	.quad	.Lcrc_120
.set i, 121
	.quad	.Lcrc_121
.set i, 122
	.quad	.Lcrc_122
.set i, 123
	.quad	.Lcrc_123
.set i, 124
	.quad	.Lcrc_124
.set i, 125
	.quad	.Lcrc_125
.set i, 126
	.quad	.Lcrc_126
.set i, 127
	.quad	.Lcrc_127
.set i, 128
	.quad	.Lcrc_128
.set i, 129
	.p2align	3, 0x0
K_table:
	.long	1228700967
	.long	1
	.long	3125789326
	.long	1228700967
	.long	3720353067
	.long	4060876286
	.long	2655706616
	.long	3125789326
	.long	970175126
	.long	1034342603
	.long	118869587
	.long	3720353067
	.long	1205568279
	.long	472456452
	.long	221995154
	.long	2655706616
	.long	3379363264
	.long	1947135746
	.long	2274005671
	.long	970175126
	.long	3672958782
	.long	138047212
	.long	2876964650
	.long	118869587
	.long	560124805
	.long	3298774887
	.long	2201258034
	.long	1205568279
	.long	697845717
	.long	718871600
	.long	3118476166
	.long	221995154
	.long	414399054
	.long	1771228834
	.long	3067974811
	.long	3379363264
	.long	2027539639
	.long	2123399240
	.long	3133341051
	.long	2274005671
	.long	2785861755
	.long	457019177
	.long	3464444404
	.long	3672958782
	.long	1641557590
	.long	4057003358
	.long	3530617250
	.long	2876964650
	.long	3323560093
	.long	2826614952
	.long	725396573
	.long	560124805
	.long	1703295844
	.long	2221070336
	.long	453196159
	.long	2201258034
	.long	3954738109
	.long	1909526952
	.long	3018009640
	.long	697845717
	.long	105873190
	.long	4292367046
	.long	3716037388
	.long	3118476166
	.long	4068828444
	.long	3702618788
	.long	276066108
	.long	414399054
	.long	3349579861
	.long	4085013230
	.long	656250948
	.long	3067974811
	.long	2390125068
	.long	1615975842
	.long	2477127472
	.long	2027539639
	.long	1823510108
	.long	414242047
	.long	1802805170
	.long	3133341051
	.long	328458755
	.long	569629084
	.long	3468912174
	.long	2785861755
	.long	2529498555
	.long	2400550932
	.long	3875294826
	.long	3464444404
	.long	2183641994
	.long	2684639223
	.long	2966243176
	.long	1641557590
	.long	969408309
	.long	2372742211
	.long	3617882716
	.long	3530617250
	.long	179536971
	.long	11282895
	.long	23581458
	.long	3323560093
	.long	4127679812
	.long	3920492438
	.long	653698570
	.long	725396573
	.long	2806104511
	.long	2523106100
	.long	2564348363
	.long	1703295844
	.long	1237568668
	.long	3773428561
	.long	1757210746
	.long	453196159
	.long	1470353463
	.long	2599427885
	.long	1767308347
	.long	3954738109
	.long	1121552520
	.long	754926287
	.long	930212239
	.long	3018009640
	.long	3022709721
	.long	2297584186
	.long	561533242
	.long	105873190
	.long	3769373598
	.long	1312223408
	.long	385906426
	.long	3716037388
	.long	1145951251
	.long	3178201592
	.long	1865702981
	.long	4068828444
	.long	1104247652
	.long	2445917515
	.long	4279089815
	.long	276066108
	.long	2729917937
	.long	2287929467
	.long	4168279372
	.long	3349579861
	.long	507636220
	.long	1276397874
	.long	2262361298
	.long	656250948
	.long	1696323979
	.long	1377079042
	.long	1538847164
	.long	2390125068
	.long	2836386426
	.long	2747724666
	.long	3014592378
	.long	2477127472
	.long	1233442690
	.long	3619706239
	.long	3396268972
	.long	1823510108
	.long	592317222
	.long	1675546730
	.long	3714501563
	.long	1802805170
	.long	1167541610
	.long	1297520444
	.long	3923938996
	.long	328458755
	.long	2067789178
	.long	2523515359
	.long	3385374594
	.long	3468912174
	.long	1064356975
	.long	3826774922
	.long	2480998052
	.long	2529498555
	.long	1659661421
	.long	1268649841
	.long	3625169701
	.long	3875294826
	.long	233850496
	.long	3506747644
	.long	591527966
	.long	2183641994
	.long	170560894
	.long	1530492720
	.long	1838827863
	.long	2966243176
	.long	3904255627
	.long	3884889110
	.long	3536055578
	.long	969408309
	.long	2572834596
	.long	1644105217
	.long	2666958133
	.long	3617882716
	.long	202611505
	.long	2375439644
	.long	4062649952
	.long	179536971
	.long	185333962
	.long	200805842
	.long	644152715
	.long	23581458
	.long	3982786861
	.long	2283908077
	.long	49152946
	.long	4127679812
	.long	2248453647
	.long	1782960818
	.long	909891251
	.long	653698570
	.long	324830205
	.long	3637667353
	.long	1605101168
	.long	2806104511
	.long	904671865
	.long	3733422188
	.long	12383734
	.long	2564348363
	.long	2329937545
	.long	338921300
	.long	401766040
	.long	1237568668
	.long	1489657600
	.long	1540489503
	.long	2860284629
	.long	1757210746
	.long	3050293800
	.long	3708241038
	.long	3738339576
	.long	1470353463
	.long	1509042620
	.long	3723031993
	.long	1832455660
	.long	1767308347
	.long	924255120
	.long	2749620268
	.long	1666433484
	.long	1121552520
	.long	3294121820
	.long	3611065322
	.long	4102439657
	.long	930212239
	.long	1393784802
	.long	2164195475
	.long	3711286413
	.long	3022709721
	.long	2992318962
	.long	2414134093
	.long	2589908545
	.long	561533242
	.long	2774765661
	.long	3751410705
	.long	1171119950
	.long	3769373598
	.long	2902077699
	.long	1814292545
	.long	2770034997
	.long	385906426
