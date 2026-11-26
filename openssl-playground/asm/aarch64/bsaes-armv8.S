	.text
_bsaes_decrypt8:
ldr	q8, [x9], #0x10
adrp	x11, _bsaes_consts
add	x11, x11, :lo12:_bsaes_consts
movi	v9.16b, #0x55
ldr	q10, [x11], #0x10
movi	v16.16b, #0x33
movi	v17.16b, #0xf
sub	x10, x10, #0x1
eor	v0.16b, v0.16b, v8.16b
eor	v1.16b, v1.16b, v8.16b
eor	v2.16b, v2.16b, v8.16b
eor	v4.16b, v4.16b, v8.16b
eor	v3.16b, v3.16b, v8.16b
eor	v5.16b, v5.16b, v8.16b
tbl	v0.16b, { v0.16b }, v10.16b
tbl	v1.16b, { v1.16b }, v10.16b
tbl	v2.16b, { v2.16b }, v10.16b
tbl	v4.16b, { v4.16b }, v10.16b
eor	v6.16b, v6.16b, v8.16b
eor	v7.16b, v7.16b, v8.16b
tbl	v3.16b, { v3.16b }, v10.16b
tbl	v5.16b, { v5.16b }, v10.16b
tbl	v6.16b, { v6.16b }, v10.16b
ushr	v8.2d, v0.2d, #0x1
tbl	v7.16b, { v7.16b }, v10.16b
ushr	v10.2d, v4.2d, #0x1
ushr	v18.2d, v2.2d, #0x1
eor	v8.16b, v8.16b, v1.16b
ushr	v19.2d, v6.2d, #0x1
eor	v10.16b, v10.16b, v5.16b
eor	v18.16b, v18.16b, v3.16b
and	v8.16b, v8.16b, v9.16b
eor	v19.16b, v19.16b, v7.16b
and	v10.16b, v10.16b, v9.16b
and	v18.16b, v18.16b, v9.16b
eor	v1.16b, v1.16b, v8.16b
shl	v8.2d, v8.2d, #0x1
and	v9.16b, v19.16b, v9.16b
eor	v5.16b, v5.16b, v10.16b
shl	v10.2d, v10.2d, #0x1
eor	v3.16b, v3.16b, v18.16b
shl	v18.2d, v18.2d, #0x1
eor	v0.16b, v0.16b, v8.16b
shl	v8.2d, v9.2d, #0x1
eor	v7.16b, v7.16b, v9.16b
eor	v4.16b, v4.16b, v10.16b
eor	v2.16b, v2.16b, v18.16b
ushr	v9.2d, v1.2d, #0x2
eor	v6.16b, v6.16b, v8.16b
ushr	v8.2d, v0.2d, #0x2
ushr	v10.2d, v5.2d, #0x2
ushr	v18.2d, v4.2d, #0x2
eor	v9.16b, v9.16b, v3.16b
eor	v8.16b, v8.16b, v2.16b
eor	v10.16b, v10.16b, v7.16b
eor	v18.16b, v18.16b, v6.16b
and	v9.16b, v9.16b, v16.16b
and	v8.16b, v8.16b, v16.16b
and	v10.16b, v10.16b, v16.16b
and	v16.16b, v18.16b, v16.16b
eor	v3.16b, v3.16b, v9.16b
shl	v9.2d, v9.2d, #0x2
eor	v2.16b, v2.16b, v8.16b
shl	v8.2d, v8.2d, #0x2
eor	v7.16b, v7.16b, v10.16b
shl	v10.2d, v10.2d, #0x2
eor	v6.16b, v6.16b, v16.16b
shl	v16.2d, v16.2d, #0x2
eor	v1.16b, v1.16b, v9.16b
eor	v0.16b, v0.16b, v8.16b
eor	v5.16b, v5.16b, v10.16b
eor	v4.16b, v4.16b, v16.16b
ushr	v8.2d, v3.2d, #0x4
ushr	v9.2d, v2.2d, #0x4
ushr	v10.2d, v1.2d, #0x4
ushr	v16.2d, v0.2d, #0x4
eor	v8.16b, v8.16b, v7.16b
eor	v9.16b, v9.16b, v6.16b
eor	v10.16b, v10.16b, v5.16b
eor	v16.16b, v16.16b, v4.16b
and	v8.16b, v8.16b, v17.16b
and	v9.16b, v9.16b, v17.16b
and	v10.16b, v10.16b, v17.16b
and	v16.16b, v16.16b, v17.16b
eor	v7.16b, v7.16b, v8.16b
shl	v8.2d, v8.2d, #0x4
eor	v6.16b, v6.16b, v9.16b
shl	v9.2d, v9.2d, #0x4
eor	v5.16b, v5.16b, v10.16b
shl	v10.2d, v10.2d, #0x4
eor	v4.16b, v4.16b, v16.16b
shl	v16.2d, v16.2d, #0x4
eor	v3.16b, v3.16b, v8.16b
eor	v2.16b, v2.16b, v9.16b
eor	v1.16b, v1.16b, v10.16b
eor	v0.16b, v0.16b, v16.16b
b	L_1e0
nop
nop
nop
L_190:
ld1	{ v16.16b, v17.16b, v18.16b, v19.16b }, [x9], #64
ldp	q8, q9, [x9], #0x20
eor	v0.16b, v16.16b, v0.16b
ldr	q10, [x9], #0x10
eor	v1.16b, v17.16b, v1.16b
ldr	q16, [x9], #0x10
eor	v2.16b, v18.16b, v2.16b
eor	v3.16b, v19.16b, v3.16b
eor	v4.16b, v8.16b, v4.16b
eor	v5.16b, v9.16b, v5.16b
eor	v6.16b, v10.16b, v6.16b
eor	v7.16b, v16.16b, v7.16b
tbl	v0.16b, { v0.16b }, v28.16b
tbl	v1.16b, { v1.16b }, v28.16b
tbl	v2.16b, { v2.16b }, v28.16b
tbl	v3.16b, { v3.16b }, v28.16b
tbl	v4.16b, { v4.16b }, v28.16b
tbl	v5.16b, { v5.16b }, v28.16b
tbl	v6.16b, { v6.16b }, v28.16b
tbl	v7.16b, { v7.16b }, v28.16b
L_1e0:
eor	v1.16b, v1.16b, v4.16b
eor	v3.16b, v3.16b, v4.16b
subs	x10, x10, #0x1
eor	v4.16b, v4.16b, v7.16b
eor	v2.16b, v2.16b, v7.16b
eor	v1.16b, v1.16b, v6.16b
eor	v6.16b, v6.16b, v4.16b
eor	v2.16b, v2.16b, v5.16b
eor	v0.16b, v0.16b, v1.16b
eor	v7.16b, v7.16b, v6.16b
eor	v8.16b, v6.16b, v2.16b
and	v9.16b, v4.16b, v6.16b
eor	v10.16b, v2.16b, v6.16b
eor	v3.16b, v3.16b, v0.16b
eor	v5.16b, v5.16b, v0.16b
eor	v16.16b, v7.16b, v4.16b
eor	v17.16b, v4.16b, v0.16b
and	v18.16b, v0.16b, v2.16b
eor	v19.16b, v7.16b, v4.16b
eor	v1.16b, v1.16b, v3.16b
eor	v20.16b, v3.16b, v0.16b
eor	v21.16b, v5.16b, v2.16b
eor	v22.16b, v3.16b, v7.16b
and	v8.16b, v17.16b, v8.16b
orr	v17.16b, v3.16b, v5.16b
eor	v23.16b, v1.16b, v6.16b
eor	v24.16b, v20.16b, v16.16b
eor	v25.16b, v1.16b, v5.16b
orr	v26.16b, v20.16b, v21.16b
and	v20.16b, v20.16b, v21.16b
and	v27.16b, v7.16b, v1.16b
eor	v21.16b, v21.16b, v23.16b
orr	v28.16b, v16.16b, v23.16b
orr	v29.16b, v22.16b, v25.16b
eor	v26.16b, v26.16b, v8.16b
and	v16.16b, v16.16b, v23.16b
and	v22.16b, v22.16b, v25.16b
and	v21.16b, v24.16b, v21.16b
eor	v8.16b, v28.16b, v8.16b
eor	v23.16b, v5.16b, v2.16b
eor	v24.16b, v1.16b, v6.16b
eor	v16.16b, v16.16b, v22.16b
eor	v22.16b, v3.16b, v0.16b
eor	v25.16b, v29.16b, v21.16b
eor	v21.16b, v26.16b, v21.16b
eor	v8.16b, v8.16b, v20.16b
eor	v26.16b, v23.16b, v24.16b
eor	v16.16b, v16.16b, v20.16b
eor	v28.16b, v22.16b, v19.16b
eor	v20.16b, v25.16b, v20.16b
eor	v9.16b, v21.16b, v9.16b
eor	v8.16b, v8.16b, v18.16b
eor	v18.16b, v5.16b, v1.16b
eor	v21.16b, v16.16b, v17.16b
eor	v16.16b, v16.16b, v17.16b
eor	v17.16b, v20.16b, v27.16b
eor	v20.16b, v3.16b, v7.16b
eor	v25.16b, v9.16b, v8.16b
eor	v27.16b, v0.16b, v4.16b
and	v29.16b, v9.16b, v17.16b
eor	v30.16b, v8.16b, v29.16b
eor	v31.16b, v21.16b, v29.16b
eor	v29.16b, v21.16b, v29.16b
bsl	v30.16b, v17.16b, v21.16b
bsl	v31.16b, v9.16b, v8.16b
bsl	v16.16b, v30.16b, v29.16b
bsl	v21.16b, v29.16b, v30.16b
eor	v8.16b, v31.16b, v30.16b
and	v1.16b, v1.16b, v31.16b
and	v9.16b, v16.16b, v31.16b
and	v6.16b, v6.16b, v30.16b
eor	v16.16b, v17.16b, v21.16b
and	v4.16b, v4.16b, v30.16b
eor	v17.16b, v8.16b, v30.16b
and	v21.16b, v24.16b, v8.16b
eor	v9.16b, v9.16b, v25.16b
and	v19.16b, v19.16b, v8.16b
eor	v24.16b, v30.16b, v16.16b
eor	v25.16b, v30.16b, v16.16b
and	v7.16b, v7.16b, v17.16b
and	v10.16b, v10.16b, v16.16b
eor	v29.16b, v9.16b, v16.16b
eor	v30.16b, v31.16b, v9.16b
and	v0.16b, v24.16b, v0.16b
and	v9.16b, v18.16b, v9.16b
and	v2.16b, v25.16b, v2.16b
eor	v10.16b, v10.16b, v6.16b
eor	v18.16b, v29.16b, v16.16b
and	v5.16b, v30.16b, v5.16b
eor	v24.16b, v8.16b, v29.16b
and	v25.16b, v26.16b, v29.16b
and	v26.16b, v28.16b, v29.16b
eor	v8.16b, v8.16b, v29.16b
eor	v17.16b, v17.16b, v18.16b
eor	v5.16b, v1.16b, v5.16b
and	v23.16b, v24.16b, v23.16b
eor	v21.16b, v21.16b, v25.16b
eor	v19.16b, v19.16b, v26.16b
eor	v0.16b, v4.16b, v0.16b
and	v3.16b, v17.16b, v3.16b
eor	v1.16b, v9.16b, v1.16b
eor	v9.16b, v25.16b, v23.16b
eor	v5.16b, v5.16b, v21.16b
eor	v2.16b, v6.16b, v2.16b
and	v6.16b, v8.16b, v22.16b
eor	v3.16b, v7.16b, v3.16b
and	v8.16b, v20.16b, v18.16b
eor	v10.16b, v10.16b, v9.16b
eor	v0.16b, v0.16b, v19.16b
eor	v9.16b, v1.16b, v9.16b
eor	v1.16b, v2.16b, v21.16b
eor	v3.16b, v3.16b, v19.16b
and	v16.16b, v27.16b, v16.16b
eor	v17.16b, v26.16b, v6.16b
eor	v6.16b, v8.16b, v7.16b
eor	v7.16b, v1.16b, v9.16b
eor	v1.16b, v5.16b, v3.16b
eor	v2.16b, v10.16b, v3.16b
eor	v4.16b, v16.16b, v4.16b
eor	v8.16b, v6.16b, v17.16b
eor	v5.16b, v9.16b, v3.16b
eor	v9.16b, v0.16b, v1.16b
eor	v6.16b, v7.16b, v1.16b
eor	v0.16b, v4.16b, v17.16b
eor	v4.16b, v8.16b, v7.16b
eor	v7.16b, v9.16b, v2.16b
eor	v8.16b, v3.16b, v0.16b
eor	v7.16b, v7.16b, v5.16b
eor	v3.16b, v4.16b, v7.16b
eor	v4.16b, v7.16b, v0.16b
eor	v7.16b, v8.16b, v3.16b
b.lo	L_530
ext	v8.16b, v0.16b, v0.16b, #0x8
ext	v9.16b, v1.16b, v1.16b, #0x8
ldr	q28, [x11]
ext	v10.16b, v6.16b, v6.16b, #0x8
ext	v16.16b, v3.16b, v3.16b, #0x8
ext	v17.16b, v5.16b, v5.16b, #0x8
ext	v18.16b, v4.16b, v4.16b, #0x8
eor	v8.16b, v8.16b, v0.16b
eor	v9.16b, v9.16b, v1.16b
eor	v10.16b, v10.16b, v6.16b
eor	v16.16b, v16.16b, v3.16b
eor	v17.16b, v17.16b, v5.16b
ext	v19.16b, v2.16b, v2.16b, #0x8
ext	v20.16b, v7.16b, v7.16b, #0x8
eor	v18.16b, v18.16b, v4.16b
eor	v6.16b, v6.16b, v8.16b
eor	v8.16b, v2.16b, v10.16b
eor	v4.16b, v4.16b, v9.16b
eor	v2.16b, v19.16b, v2.16b
eor	v9.16b, v20.16b, v7.16b
eor	v0.16b, v0.16b, v16.16b
eor	v1.16b, v1.16b, v16.16b
eor	v6.16b, v6.16b, v17.16b
eor	v8.16b, v8.16b, v16.16b
eor	v7.16b, v7.16b, v18.16b
eor	v4.16b, v4.16b, v16.16b
eor	v2.16b, v3.16b, v2.16b
eor	v1.16b, v1.16b, v17.16b
eor	v3.16b, v5.16b, v9.16b
eor	v5.16b, v8.16b, v17.16b
eor	v7.16b, v7.16b, v17.16b
ext	v8.16b, v0.16b, v0.16b, #0xc
ext	v9.16b, v6.16b, v6.16b, #0xc
ext	v10.16b, v4.16b, v4.16b, #0xc
ext	v16.16b, v1.16b, v1.16b, #0xc
ext	v17.16b, v5.16b, v5.16b, #0xc
ext	v18.16b, v7.16b, v7.16b, #0xc
eor	v0.16b, v0.16b, v8.16b
eor	v6.16b, v6.16b, v9.16b
eor	v4.16b, v4.16b, v10.16b
ext	v19.16b, v2.16b, v2.16b, #0xc
ext	v20.16b, v3.16b, v3.16b, #0xc
eor	v1.16b, v1.16b, v16.16b
eor	v5.16b, v5.16b, v17.16b
eor	v7.16b, v7.16b, v18.16b
eor	v2.16b, v2.16b, v19.16b
eor	v16.16b, v16.16b, v0.16b
eor	v3.16b, v3.16b, v20.16b
eor	v17.16b, v17.16b, v4.16b
eor	v10.16b, v10.16b, v6.16b
ext	v0.16b, v0.16b, v0.16b, #0x8
eor	v9.16b, v9.16b, v1.16b
ext	v1.16b, v1.16b, v1.16b, #0x8
eor	v8.16b, v8.16b, v3.16b
eor	v16.16b, v16.16b, v3.16b
eor	v18.16b, v18.16b, v5.16b
eor	v19.16b, v19.16b, v7.16b
ext	v21.16b, v5.16b, v5.16b, #0x8
ext	v5.16b, v7.16b, v7.16b, #0x8
eor	v7.16b, v20.16b, v2.16b
ext	v4.16b, v4.16b, v4.16b, #0x8
ext	v20.16b, v3.16b, v3.16b, #0x8
eor	v17.16b, v17.16b, v3.16b
ext	v2.16b, v2.16b, v2.16b, #0x8
eor	v3.16b, v10.16b, v3.16b
ext	v10.16b, v6.16b, v6.16b, #0x8
eor	v0.16b, v0.16b, v8.16b
eor	v1.16b, v1.16b, v16.16b
eor	v5.16b, v5.16b, v18.16b
eor	v3.16b, v3.16b, v4.16b
eor	v7.16b, v20.16b, v7.16b
eor	v6.16b, v2.16b, v19.16b
eor	v4.16b, v21.16b, v17.16b
eor	v2.16b, v10.16b, v9.16b
b.ne	L_190
ldr	q28, [x11, #0x10]!
b	L_190
nop
nop
nop
L_530:
ushr	v8.2d, v0.2d, #0x1
movi	v9.16b, #0x55
ldr	q10, [x9]
ushr	v16.2d, v2.2d, #0x1
movi	v17.16b, #0x33
ushr	v18.2d, v6.2d, #0x1
movi	v19.16b, #0xf
eor	v8.16b, v8.16b, v1.16b
ushr	v20.2d, v3.2d, #0x1
eor	v16.16b, v16.16b, v7.16b
eor	v18.16b, v18.16b, v4.16b
and	v8.16b, v8.16b, v9.16b
eor	v20.16b, v20.16b, v5.16b
and	v16.16b, v16.16b, v9.16b
and	v18.16b, v18.16b, v9.16b
shl	v21.2d, v8.2d, #0x1
eor	v1.16b, v1.16b, v8.16b
and	v8.16b, v20.16b, v9.16b
eor	v7.16b, v7.16b, v16.16b
shl	v9.2d, v16.2d, #0x1
eor	v4.16b, v4.16b, v18.16b
shl	v16.2d, v18.2d, #0x1
eor	v0.16b, v0.16b, v21.16b
shl	v18.2d, v8.2d, #0x1
eor	v5.16b, v5.16b, v8.16b
eor	v2.16b, v2.16b, v9.16b
eor	v6.16b, v6.16b, v16.16b
ushr	v8.2d, v1.2d, #0x2
eor	v3.16b, v3.16b, v18.16b
ushr	v9.2d, v0.2d, #0x2
ushr	v16.2d, v7.2d, #0x2
ushr	v18.2d, v2.2d, #0x2
eor	v8.16b, v8.16b, v4.16b
eor	v9.16b, v9.16b, v6.16b
eor	v16.16b, v16.16b, v5.16b
eor	v18.16b, v18.16b, v3.16b
and	v8.16b, v8.16b, v17.16b
and	v9.16b, v9.16b, v17.16b
and	v16.16b, v16.16b, v17.16b
and	v17.16b, v18.16b, v17.16b
eor	v4.16b, v4.16b, v8.16b
shl	v8.2d, v8.2d, #0x2
eor	v6.16b, v6.16b, v9.16b
shl	v9.2d, v9.2d, #0x2
eor	v5.16b, v5.16b, v16.16b
shl	v16.2d, v16.2d, #0x2
eor	v3.16b, v3.16b, v17.16b
shl	v17.2d, v17.2d, #0x2
eor	v1.16b, v1.16b, v8.16b
eor	v0.16b, v0.16b, v9.16b
eor	v7.16b, v7.16b, v16.16b
eor	v2.16b, v2.16b, v17.16b
ushr	v8.2d, v4.2d, #0x4
ushr	v9.2d, v6.2d, #0x4
ushr	v16.2d, v1.2d, #0x4
ushr	v17.2d, v0.2d, #0x4
eor	v8.16b, v8.16b, v5.16b
eor	v9.16b, v9.16b, v3.16b
eor	v16.16b, v16.16b, v7.16b
eor	v17.16b, v17.16b, v2.16b
and	v8.16b, v8.16b, v19.16b
and	v9.16b, v9.16b, v19.16b
and	v16.16b, v16.16b, v19.16b
and	v17.16b, v17.16b, v19.16b
eor	v5.16b, v5.16b, v8.16b
shl	v8.2d, v8.2d, #0x4
eor	v3.16b, v3.16b, v9.16b
shl	v9.2d, v9.2d, #0x4
eor	v7.16b, v7.16b, v16.16b
shl	v16.2d, v16.2d, #0x4
eor	v2.16b, v2.16b, v17.16b
shl	v17.2d, v17.2d, #0x4
eor	v4.16b, v4.16b, v8.16b
eor	v6.16b, v6.16b, v9.16b
eor	v7.16b, v7.16b, v10.16b
eor	v1.16b, v1.16b, v16.16b
eor	v2.16b, v2.16b, v10.16b
eor	v0.16b, v0.16b, v17.16b
eor	v4.16b, v4.16b, v10.16b
eor	v6.16b, v6.16b, v10.16b
eor	v3.16b, v3.16b, v10.16b
eor	v5.16b, v5.16b, v10.16b
eor	v1.16b, v1.16b, v10.16b
eor	v0.16b, v0.16b, v10.16b
ret
nop
nop
nop
_bsaes_encrypt8:
ldr	q8, [x9], #0x10
adrp	x11, _bsaes_consts+48
add	x11, x11, :lo12:_bsaes_consts+48
ldr	q9, [x11], #0x10
_bsaes_encrypt8_alt:
eor	v0.16b, v0.16b, v8.16b
eor	v1.16b, v1.16b, v8.16b
sub	x10, x10, #0x1
eor	v2.16b, v2.16b, v8.16b
eor	v4.16b, v4.16b, v8.16b
eor	v3.16b, v3.16b, v8.16b
eor	v5.16b, v5.16b, v8.16b
tbl	v0.16b, { v0.16b }, v9.16b
tbl	v1.16b, { v1.16b }, v9.16b
tbl	v2.16b, { v2.16b }, v9.16b
tbl	v4.16b, { v4.16b }, v9.16b
eor	v6.16b, v6.16b, v8.16b
eor	v7.16b, v7.16b, v8.16b
tbl	v3.16b, { v3.16b }, v9.16b
tbl	v5.16b, { v5.16b }, v9.16b
tbl	v6.16b, { v6.16b }, v9.16b
ushr	v8.2d, v0.2d, #0x1
movi	v10.16b, #0x55
tbl	v7.16b, { v7.16b }, v9.16b
ushr	v9.2d, v4.2d, #0x1
movi	v16.16b, #0x33
ushr	v17.2d, v2.2d, #0x1
eor	v8.16b, v8.16b, v1.16b
movi	v18.16b, #0xf
ushr	v19.2d, v6.2d, #0x1
eor	v9.16b, v9.16b, v5.16b
eor	v17.16b, v17.16b, v3.16b
and	v8.16b, v8.16b, v10.16b
eor	v19.16b, v19.16b, v7.16b
and	v9.16b, v9.16b, v10.16b
and	v17.16b, v17.16b, v10.16b
eor	v1.16b, v1.16b, v8.16b
shl	v8.2d, v8.2d, #0x1
and	v10.16b, v19.16b, v10.16b
eor	v5.16b, v5.16b, v9.16b
shl	v9.2d, v9.2d, #0x1
eor	v3.16b, v3.16b, v17.16b
shl	v17.2d, v17.2d, #0x1
eor	v0.16b, v0.16b, v8.16b
shl	v8.2d, v10.2d, #0x1
eor	v7.16b, v7.16b, v10.16b
eor	v4.16b, v4.16b, v9.16b
eor	v2.16b, v2.16b, v17.16b
ushr	v9.2d, v1.2d, #0x2
eor	v6.16b, v6.16b, v8.16b
ushr	v8.2d, v0.2d, #0x2
ushr	v10.2d, v5.2d, #0x2
ushr	v17.2d, v4.2d, #0x2
eor	v9.16b, v9.16b, v3.16b
eor	v8.16b, v8.16b, v2.16b
eor	v10.16b, v10.16b, v7.16b
eor	v17.16b, v17.16b, v6.16b
and	v9.16b, v9.16b, v16.16b
and	v8.16b, v8.16b, v16.16b
and	v10.16b, v10.16b, v16.16b
and	v16.16b, v17.16b, v16.16b
eor	v3.16b, v3.16b, v9.16b
shl	v9.2d, v9.2d, #0x2
eor	v2.16b, v2.16b, v8.16b
shl	v8.2d, v8.2d, #0x2
eor	v7.16b, v7.16b, v10.16b
shl	v10.2d, v10.2d, #0x2
eor	v6.16b, v6.16b, v16.16b
shl	v16.2d, v16.2d, #0x2
eor	v1.16b, v1.16b, v9.16b
eor	v0.16b, v0.16b, v8.16b
eor	v5.16b, v5.16b, v10.16b
eor	v4.16b, v4.16b, v16.16b
ushr	v8.2d, v3.2d, #0x4
ushr	v9.2d, v2.2d, #0x4
ushr	v10.2d, v1.2d, #0x4
ushr	v16.2d, v0.2d, #0x4
eor	v8.16b, v8.16b, v7.16b
eor	v9.16b, v9.16b, v6.16b
eor	v10.16b, v10.16b, v5.16b
eor	v16.16b, v16.16b, v4.16b
and	v8.16b, v8.16b, v18.16b
and	v9.16b, v9.16b, v18.16b
and	v10.16b, v10.16b, v18.16b
and	v16.16b, v16.16b, v18.16b
eor	v7.16b, v7.16b, v8.16b
shl	v8.2d, v8.2d, #0x4
eor	v6.16b, v6.16b, v9.16b
shl	v9.2d, v9.2d, #0x4
eor	v5.16b, v5.16b, v10.16b
shl	v10.2d, v10.2d, #0x4
eor	v4.16b, v4.16b, v16.16b
shl	v16.2d, v16.2d, #0x4
eor	v3.16b, v3.16b, v8.16b
eor	v2.16b, v2.16b, v9.16b
eor	v1.16b, v1.16b, v10.16b
eor	v0.16b, v0.16b, v16.16b
b	L_870
nop
nop
nop
L_820:
ld1	{ v16.16b, v17.16b, v18.16b, v19.16b }, [x9], #64
ldp	q8, q9, [x9], #0x20
eor	v0.16b, v16.16b, v0.16b
ldr	q10, [x9], #0x10
eor	v1.16b, v17.16b, v1.16b
ldr	q16, [x9], #0x10
eor	v2.16b, v18.16b, v2.16b
eor	v3.16b, v19.16b, v3.16b
eor	v4.16b, v8.16b, v4.16b
eor	v5.16b, v9.16b, v5.16b
eor	v6.16b, v10.16b, v6.16b
eor	v7.16b, v16.16b, v7.16b
tbl	v0.16b, { v0.16b }, v28.16b
tbl	v1.16b, { v1.16b }, v28.16b
tbl	v2.16b, { v2.16b }, v28.16b
tbl	v3.16b, { v3.16b }, v28.16b
tbl	v4.16b, { v4.16b }, v28.16b
tbl	v5.16b, { v5.16b }, v28.16b
tbl	v6.16b, { v6.16b }, v28.16b
tbl	v7.16b, { v7.16b }, v28.16b
L_870:
eor	v5.16b, v5.16b, v6.16b
eor	v3.16b, v3.16b, v0.16b
subs	x10, x10, #0x1
eor	v2.16b, v2.16b, v1.16b
eor	v5.16b, v5.16b, v0.16b
eor	v8.16b, v3.16b, v7.16b
eor	v6.16b, v6.16b, v2.16b
eor	v7.16b, v7.16b, v5.16b
eor	v8.16b, v8.16b, v4.16b
eor	v3.16b, v6.16b, v3.16b
eor	v4.16b, v4.16b, v5.16b
eor	v6.16b, v1.16b, v5.16b
eor	v2.16b, v2.16b, v7.16b
eor	v1.16b, v8.16b, v1.16b
eor	v8.16b, v7.16b, v4.16b
eor	v9.16b, v3.16b, v0.16b
eor	v10.16b, v7.16b, v6.16b
eor	v16.16b, v5.16b, v3.16b
eor	v17.16b, v6.16b, v2.16b
eor	v18.16b, v5.16b, v1.16b
eor	v19.16b, v2.16b, v4.16b
eor	v20.16b, v1.16b, v0.16b
orr	v21.16b, v8.16b, v9.16b
orr	v22.16b, v10.16b, v16.16b
eor	v23.16b, v8.16b, v17.16b
eor	v24.16b, v9.16b, v18.16b
and	v19.16b, v19.16b, v20.16b
orr	v20.16b, v17.16b, v18.16b
and	v8.16b, v8.16b, v9.16b
and	v9.16b, v17.16b, v18.16b
and	v17.16b, v23.16b, v24.16b
and	v10.16b, v10.16b, v16.16b
eor	v16.16b, v21.16b, v19.16b
eor	v18.16b, v20.16b, v19.16b
and	v19.16b, v2.16b, v1.16b
and	v20.16b, v6.16b, v5.16b
eor	v21.16b, v22.16b, v17.16b
eor	v9.16b, v9.16b, v10.16b
eor	v10.16b, v16.16b, v17.16b
eor	v16.16b, v18.16b, v8.16b
and	v17.16b, v4.16b, v0.16b
orr	v18.16b, v7.16b, v3.16b
eor	v21.16b, v21.16b, v8.16b
eor	v8.16b, v9.16b, v8.16b
eor	v9.16b, v10.16b, v19.16b
eor	v10.16b, v3.16b, v0.16b
eor	v16.16b, v16.16b, v17.16b
eor	v17.16b, v5.16b, v1.16b
eor	v19.16b, v21.16b, v20.16b
eor	v20.16b, v8.16b, v18.16b
eor	v8.16b, v8.16b, v18.16b
eor	v18.16b, v7.16b, v4.16b
eor	v21.16b, v9.16b, v16.16b
eor	v22.16b, v6.16b, v2.16b
and	v23.16b, v9.16b, v19.16b
eor	v24.16b, v10.16b, v17.16b
eor	v25.16b, v0.16b, v1.16b
eor	v26.16b, v7.16b, v6.16b
eor	v27.16b, v18.16b, v22.16b
eor	v28.16b, v3.16b, v5.16b
eor	v29.16b, v16.16b, v23.16b
eor	v30.16b, v20.16b, v23.16b
eor	v23.16b, v20.16b, v23.16b
eor	v31.16b, v4.16b, v2.16b
bsl	v29.16b, v19.16b, v20.16b
bsl	v30.16b, v9.16b, v16.16b
bsl	v8.16b, v29.16b, v23.16b
bsl	v20.16b, v23.16b, v29.16b
eor	v9.16b, v30.16b, v29.16b
and	v5.16b, v5.16b, v30.16b
and	v8.16b, v8.16b, v30.16b
and	v1.16b, v1.16b, v29.16b
eor	v16.16b, v19.16b, v20.16b
and	v2.16b, v2.16b, v29.16b
eor	v19.16b, v9.16b, v29.16b
and	v17.16b, v17.16b, v9.16b
eor	v8.16b, v8.16b, v21.16b
and	v20.16b, v22.16b, v9.16b
eor	v21.16b, v29.16b, v16.16b
eor	v22.16b, v29.16b, v16.16b
and	v23.16b, v25.16b, v16.16b
and	v6.16b, v6.16b, v19.16b
eor	v25.16b, v8.16b, v16.16b
eor	v29.16b, v30.16b, v8.16b
and	v4.16b, v21.16b, v4.16b
and	v8.16b, v28.16b, v8.16b
and	v0.16b, v22.16b, v0.16b
eor	v21.16b, v23.16b, v1.16b
eor	v22.16b, v9.16b, v25.16b
eor	v9.16b, v9.16b, v25.16b
eor	v23.16b, v25.16b, v16.16b
and	v3.16b, v29.16b, v3.16b
and	v24.16b, v24.16b, v25.16b
and	v25.16b, v27.16b, v25.16b
and	v10.16b, v22.16b, v10.16b
and	v9.16b, v9.16b, v18.16b
eor	v18.16b, v19.16b, v23.16b
and	v19.16b, v26.16b, v23.16b
eor	v3.16b, v5.16b, v3.16b
eor	v17.16b, v17.16b, v24.16b
eor	v10.16b, v24.16b, v10.16b
and	v16.16b, v31.16b, v16.16b
eor	v20.16b, v20.16b, v25.16b
eor	v9.16b, v25.16b, v9.16b
eor	v4.16b, v2.16b, v4.16b
and	v7.16b, v18.16b, v7.16b
eor	v18.16b, v19.16b, v6.16b
eor	v5.16b, v8.16b, v5.16b
eor	v0.16b, v1.16b, v0.16b
eor	v1.16b, v21.16b, v10.16b
eor	v8.16b, v3.16b, v17.16b
eor	v2.16b, v16.16b, v2.16b
eor	v3.16b, v6.16b, v7.16b
eor	v6.16b, v18.16b, v9.16b
eor	v4.16b, v4.16b, v20.16b
eor	v10.16b, v5.16b, v10.16b
eor	v0.16b, v0.16b, v17.16b
eor	v9.16b, v2.16b, v9.16b
eor	v3.16b, v3.16b, v20.16b
eor	v7.16b, v6.16b, v1.16b
eor	v5.16b, v8.16b, v4.16b
eor	v6.16b, v10.16b, v1.16b
eor	v2.16b, v4.16b, v0.16b
eor	v4.16b, v3.16b, v10.16b
eor	v9.16b, v9.16b, v7.16b
eor	v3.16b, v0.16b, v5.16b
eor	v0.16b, v1.16b, v4.16b
eor	v1.16b, v4.16b, v8.16b
eor	v4.16b, v9.16b, v5.16b
eor	v6.16b, v6.16b, v3.16b
b.lo	L_b40
ext	v8.16b, v0.16b, v0.16b, #0xc
ext	v9.16b, v4.16b, v4.16b, #0xc
ldr	q28, [x11]
ext	v10.16b, v6.16b, v6.16b, #0xc
ext	v16.16b, v1.16b, v1.16b, #0xc
ext	v17.16b, v3.16b, v3.16b, #0xc
ext	v18.16b, v7.16b, v7.16b, #0xc
eor	v0.16b, v0.16b, v8.16b
eor	v4.16b, v4.16b, v9.16b
eor	v6.16b, v6.16b, v10.16b
ext	v19.16b, v2.16b, v2.16b, #0xc
ext	v20.16b, v5.16b, v5.16b, #0xc
eor	v1.16b, v1.16b, v16.16b
eor	v3.16b, v3.16b, v17.16b
eor	v7.16b, v7.16b, v18.16b
eor	v2.16b, v2.16b, v19.16b
eor	v16.16b, v16.16b, v0.16b
eor	v5.16b, v5.16b, v20.16b
eor	v17.16b, v17.16b, v6.16b
eor	v10.16b, v10.16b, v4.16b
ext	v0.16b, v0.16b, v0.16b, #0x8
eor	v9.16b, v9.16b, v1.16b
ext	v1.16b, v1.16b, v1.16b, #0x8
eor	v8.16b, v8.16b, v5.16b
eor	v16.16b, v16.16b, v5.16b
eor	v18.16b, v18.16b, v3.16b
eor	v19.16b, v19.16b, v7.16b
ext	v3.16b, v3.16b, v3.16b, #0x8
ext	v7.16b, v7.16b, v7.16b, #0x8
eor	v20.16b, v20.16b, v2.16b
ext	v6.16b, v6.16b, v6.16b, #0x8
ext	v21.16b, v5.16b, v5.16b, #0x8
eor	v17.16b, v17.16b, v5.16b
ext	v2.16b, v2.16b, v2.16b, #0x8
eor	v10.16b, v10.16b, v5.16b
ext	v22.16b, v4.16b, v4.16b, #0x8
eor	v0.16b, v0.16b, v8.16b
eor	v1.16b, v1.16b, v16.16b
eor	v5.16b, v7.16b, v18.16b
eor	v4.16b, v3.16b, v17.16b
eor	v3.16b, v6.16b, v10.16b
eor	v7.16b, v21.16b, v20.16b
eor	v6.16b, v2.16b, v19.16b
eor	v2.16b, v22.16b, v9.16b
b.ne	L_820
ldr	q28, [x11, #0x10]!
b	L_820
nop
nop
L_b40:
ushr	v8.2d, v0.2d, #0x1
movi	v9.16b, #0x55
ldr	q10, [x9]
ushr	v16.2d, v3.2d, #0x1
movi	v17.16b, #0x33
ushr	v18.2d, v4.2d, #0x1
movi	v19.16b, #0xf
eor	v8.16b, v8.16b, v1.16b
ushr	v20.2d, v2.2d, #0x1
eor	v16.16b, v16.16b, v7.16b
eor	v18.16b, v18.16b, v6.16b
and	v8.16b, v8.16b, v9.16b
eor	v20.16b, v20.16b, v5.16b
and	v16.16b, v16.16b, v9.16b
and	v18.16b, v18.16b, v9.16b
shl	v21.2d, v8.2d, #0x1
eor	v1.16b, v1.16b, v8.16b
and	v8.16b, v20.16b, v9.16b
eor	v7.16b, v7.16b, v16.16b
shl	v9.2d, v16.2d, #0x1
eor	v6.16b, v6.16b, v18.16b
shl	v16.2d, v18.2d, #0x1
eor	v0.16b, v0.16b, v21.16b
shl	v18.2d, v8.2d, #0x1
eor	v5.16b, v5.16b, v8.16b
eor	v3.16b, v3.16b, v9.16b
eor	v4.16b, v4.16b, v16.16b
ushr	v8.2d, v1.2d, #0x2
eor	v2.16b, v2.16b, v18.16b
ushr	v9.2d, v0.2d, #0x2
ushr	v16.2d, v7.2d, #0x2
ushr	v18.2d, v3.2d, #0x2
eor	v8.16b, v8.16b, v6.16b
eor	v9.16b, v9.16b, v4.16b
eor	v16.16b, v16.16b, v5.16b
eor	v18.16b, v18.16b, v2.16b
and	v8.16b, v8.16b, v17.16b
and	v9.16b, v9.16b, v17.16b
and	v16.16b, v16.16b, v17.16b
and	v17.16b, v18.16b, v17.16b
eor	v6.16b, v6.16b, v8.16b
shl	v8.2d, v8.2d, #0x2
eor	v4.16b, v4.16b, v9.16b
shl	v9.2d, v9.2d, #0x2
eor	v5.16b, v5.16b, v16.16b
shl	v16.2d, v16.2d, #0x2
eor	v2.16b, v2.16b, v17.16b
shl	v17.2d, v17.2d, #0x2
eor	v1.16b, v1.16b, v8.16b
eor	v0.16b, v0.16b, v9.16b
eor	v7.16b, v7.16b, v16.16b
eor	v3.16b, v3.16b, v17.16b
ushr	v8.2d, v6.2d, #0x4
ushr	v9.2d, v4.2d, #0x4
ushr	v16.2d, v1.2d, #0x4
ushr	v17.2d, v0.2d, #0x4
eor	v8.16b, v8.16b, v5.16b
eor	v9.16b, v9.16b, v2.16b
eor	v16.16b, v16.16b, v7.16b
eor	v17.16b, v17.16b, v3.16b
and	v8.16b, v8.16b, v19.16b
and	v9.16b, v9.16b, v19.16b
and	v16.16b, v16.16b, v19.16b
and	v17.16b, v17.16b, v19.16b
eor	v5.16b, v5.16b, v8.16b
shl	v8.2d, v8.2d, #0x4
eor	v2.16b, v2.16b, v9.16b
shl	v9.2d, v9.2d, #0x4
eor	v7.16b, v7.16b, v16.16b
shl	v16.2d, v16.2d, #0x4
eor	v3.16b, v3.16b, v17.16b
shl	v17.2d, v17.2d, #0x4
eor	v6.16b, v6.16b, v8.16b
eor	v4.16b, v4.16b, v9.16b
eor	v7.16b, v7.16b, v10.16b
eor	v1.16b, v1.16b, v16.16b
eor	v3.16b, v3.16b, v10.16b
eor	v0.16b, v0.16b, v17.16b
eor	v6.16b, v6.16b, v10.16b
eor	v4.16b, v4.16b, v10.16b
eor	v2.16b, v2.16b, v10.16b
eor	v5.16b, v5.16b, v10.16b
eor	v1.16b, v1.16b, v10.16b
eor	v0.16b, v0.16b, v10.16b
ret
nop
nop
nop
_bsaes_key_convert:
adrp	x11, _bsaes_consts+112
add	x11, x11, :lo12:_bsaes_consts+112
ldr	q0, [x9], #0x10
ldr	q1, [x11]
ldr	q15, [x9], #0x10
movi	v7.16b, #0x63
movi	v16.16b, #0x1
movi	v17.16b, #0x2
movi	v18.16b, #0x4
movi	v19.16b, #0x8
movi	v20.16b, #0x10
movi	v21.16b, #0x20
movi	v22.16b, #0x40
movi	v23.16b, #0x80
rev32	v0.16b, v0.16b
sub	x10, x10, #0x1
str	q0, [x17], #0x10
nop
nop
nop
L_cf0:
tbl	v0.16b, { v15.16b }, v1.16b
ldr	q15, [x9], #0x10
eor	v0.16b, v0.16b, v7.16b
cmtst	v24.16b, v0.16b, v16.16b
cmtst	v25.16b, v0.16b, v17.16b
cmtst	v26.16b, v0.16b, v18.16b
cmtst	v27.16b, v0.16b, v19.16b
cmtst	v28.16b, v0.16b, v20.16b
cmtst	v29.16b, v0.16b, v21.16b
cmtst	v30.16b, v0.16b, v22.16b
cmtst	v31.16b, v0.16b, v23.16b
sub	x10, x10, #0x1
st1	{ v24.16b, v25.16b, v26.16b, v27.16b }, [x17], #64
st1	{ v28.16b, v29.16b, v30.16b, v31.16b }, [x17], #64
cbnz	x10, L_cf0
rev32	v15.16b, v15.16b
adrp	x11, _bsaes_consts+96
add	x11, x11, :lo12:_bsaes_consts+96
ret
nop
ossl_bsaes_cbc_encrypt:
cmp	x2, #0x80
b.hs	L_d4c
b	AES_cbc_encrypt
L_d4c:
stp	x29, x30, [sp, #-0x30]!
stp	d8, d9, [sp, #0x10]
stp	d10, d15, [sp, #0x20]
lsr	x2, x2, #4
ldr	w15, [x3, #0xf0]
mov	x14, sp
add	x17, sp, #0x60
sub	x17, x17, x15, lsl #7
mov	x9, x3
mov	x10, x15
mov	sp, x17
bl	_bsaes_key_convert
ldr	q6, [sp]
str	q15, [x17]
eor	v6.16b, v6.16b, v7.16b
str	q6, [sp]
ldr	q15, [x4]
b	L_da0
nop
nop
nop
L_da0:
subs	x2, x2, #0x8
b.mi	L_e38
ldr	q0, [x0], #0x10
mov	x9, sp
ldr	q1, [x0], #0x10
mov	x10, x15
ldr	q2, [x0], #0x10
ldr	q3, [x0], #0x10
ldr	q4, [x0], #0x10
ldr	q5, [x0], #0x10
ldr	q6, [x0], #0x10
ldr	q7, [x0], #-0x70
bl	_bsaes_decrypt8
ldr	q16, [x0], #0x10
eor	v0.16b, v0.16b, v15.16b
eor	v1.16b, v1.16b, v16.16b
str	q0, [x1], #0x10
ldr	q0, [x0], #0x10
str	q1, [x1], #0x10
ldr	q1, [x0], #0x10
eor	v1.16b, v4.16b, v1.16b
ldr	q4, [x0], #0x10
eor	v2.16b, v2.16b, v4.16b
eor	v0.16b, v6.16b, v0.16b
ldr	q4, [x0], #0x10
str	q0, [x1], #0x10
str	q1, [x1], #0x10
eor	v0.16b, v7.16b, v4.16b
ldr	q1, [x0], #0x10
str	q2, [x1], #0x10
ldr	q2, [x0], #0x10
ldr	q15, [x0], #0x10
str	q0, [x1], #0x10
eor	v0.16b, v5.16b, v2.16b
eor	v1.16b, v3.16b, v1.16b
str	q1, [x1], #0x10
str	q0, [x1], #0x10
b	L_da0
L_e38:
adds	x2, x2, #0x8
b.eq	L_1070
ldr	q0, [x0], #0x10
cmp	x2, #0x2
b.lo	L_1040
ldr	q1, [x0], #0x10
mov	x9, sp
mov	x10, x15
b.eq	L_1010
ldr	q2, [x0], #0x10
cmp	x2, #0x4
b.lo	L_fe0
ldr	q3, [x0], #0x10
b.eq	L_fa0
ldr	q4, [x0], #0x10
cmp	x2, #0x6
b.lo	L_f50
ldr	q5, [x0], #0x10
b.eq	L_ef0
ldr	q6, [x0], #-0x60
bl	_bsaes_decrypt8
ldr	q5, [x0], #0x10
eor	v0.16b, v0.16b, v15.16b
ldr	q8, [x0], #0x10
ldr	q9, [x0], #0x10
ldr	q10, [x0], #0x10
str	q0, [x1], #0x10
ldr	q0, [x0], #0x10
eor	v1.16b, v1.16b, v5.16b
ldr	q5, [x0], #0x10
eor	v6.16b, v6.16b, v8.16b
ldr	q15, [x0]
eor	v4.16b, v4.16b, v9.16b
eor	v2.16b, v2.16b, v10.16b
str	q1, [x1], #0x10
eor	v0.16b, v7.16b, v0.16b
str	q6, [x1], #0x10
eor	v1.16b, v3.16b, v5.16b
str	q4, [x1], #0x10
str	q2, [x1], #0x10
str	q0, [x1], #0x10
str	q1, [x1]
b	L_1070
nop
nop
nop
L_ef0:
sub	x0, x0, #0x60
bl	_bsaes_decrypt8
ldr	q3, [x0], #0x10
eor	v0.16b, v0.16b, v15.16b
ldr	q5, [x0], #0x10
ldr	q8, [x0], #0x10
ldr	q9, [x0], #0x10
str	q0, [x1], #0x10
ldr	q0, [x0], #0x10
eor	v1.16b, v1.16b, v3.16b
ldr	q15, [x0]
eor	v3.16b, v6.16b, v5.16b
eor	v4.16b, v4.16b, v8.16b
eor	v2.16b, v2.16b, v9.16b
str	q1, [x1], #0x10
eor	v0.16b, v7.16b, v0.16b
str	q3, [x1], #0x10
str	q4, [x1], #0x10
str	q2, [x1], #0x10
str	q0, [x1]
b	L_1070
nop
nop
nop
L_f50:
sub	x0, x0, #0x50
bl	_bsaes_decrypt8
ldr	q3, [x0], #0x10
eor	v0.16b, v0.16b, v15.16b
ldr	q5, [x0], #0x10
ldr	q7, [x0], #0x10
ldr	q8, [x0], #0x10
str	q0, [x1], #0x10
ldr	q15, [x0]
eor	v0.16b, v1.16b, v3.16b
eor	v1.16b, v6.16b, v5.16b
eor	v3.16b, v4.16b, v7.16b
str	q0, [x1], #0x10
eor	v0.16b, v2.16b, v8.16b
str	q1, [x1], #0x10
str	q3, [x1], #0x10
str	q0, [x1]
b	L_1070
nop
nop
L_fa0:
sub	x0, x0, #0x40
bl	_bsaes_decrypt8
ldr	q2, [x0], #0x10
eor	v0.16b, v0.16b, v15.16b
ldr	q3, [x0], #0x10
ldr	q5, [x0], #0x10
str	q0, [x1], #0x10
ldr	q15, [x0]
eor	v0.16b, v1.16b, v2.16b
eor	v1.16b, v6.16b, v3.16b
eor	v2.16b, v4.16b, v5.16b
str	q0, [x1], #0x10
str	q1, [x1], #0x10
str	q2, [x1]
b	L_1070
nop
L_fe0:
sub	x0, x0, #0x30
bl	_bsaes_decrypt8
ldr	q2, [x0], #0x10
eor	v0.16b, v0.16b, v15.16b
ldr	q3, [x0], #0x10
ldr	q15, [x0]
str	q0, [x1], #0x10
eor	v0.16b, v1.16b, v2.16b
eor	v1.16b, v6.16b, v3.16b
str	q0, [x1], #0x10
str	q1, [x1]
b	L_1070
L_1010:
sub	x0, x0, #0x20
bl	_bsaes_decrypt8
ldr	q2, [x0], #0x10
eor	v0.16b, v0.16b, v15.16b
ldr	q15, [x0]
str	q0, [x1], #0x10
eor	v0.16b, v1.16b, v2.16b
str	q0, [x1]
b	L_1070
nop
nop
nop
L_1040:
sub	x0, x0, #0x10
stp	x1, x4, [sp, #-0x20]!
str	x14, [sp, #0x10]
mov	v8.16b, v15.16b
mov	v15.16b, v0.16b
mov	x2, x3
bl	AES_decrypt
ldr	x14, [sp, #0x10]
ldp	x1, x4, [sp], #0x20
ldr	q0, [x1]
eor	v0.16b, v0.16b, v8.16b
str	q0, [x1]
L_1070:
movi	v0.16b, #0x0
movi	v1.16b, #0x0
L_1078:
stp	q0, q1, [sp], #0x20
cmp	sp, x14
b.ne	L_1078
str	q15, [x4]
ldp	d8, d9, [sp, #0x10]
ldp	d10, d15, [sp, #0x20]
ldp	x29, x30, [sp], #0x30
ret
nop
nop
ossl_bsaes_ctr32_encrypt_blocks:
cmp	x2, #0x8
b.lo	L_1278
stp	x29, x30, [sp, #-0x50]!
stp	d8, d9, [sp, #0x10]
stp	d10, d11, [sp, #0x20]
stp	d12, d13, [sp, #0x30]
stp	d14, d15, [sp, #0x40]
ldr	w15, [x3, #0xf0]
mov	x14, sp
add	x17, sp, #0x60
sub	x17, x17, x15, lsl #7
mov	x9, x3
mov	x10, x15
mov	sp, x17
bl	_bsaes_key_convert
eor	v7.16b, v7.16b, v15.16b
str	q7, [x17]
ldr	q0, [x4]
add	x13, x11, #0x20
ldr	q4, [sp]
movi	v8.4s, #0x1
movi	v9.16b, #0x0
rev32	v15.16b, v0.16b
rev32	v0.16b, v0.16b
ext	v11.16b, v9.16b, v8.16b, #0x4
rev32	v4.16b, v4.16b
add	v12.4s, v11.4s, v11.4s
str	q4, [sp]
add	v13.4s, v11.4s, v12.4s
add	v14.4s, v12.4s, v12.4s
b	L_1120
nop
L_1120:
add	v1.4s, v15.4s, v11.4s
add	x9, sp, #0x10
add	v2.4s, v15.4s, v12.4s
ldr	q9, [x13]
ldr	q8, [sp]
add	v3.4s, v15.4s, v13.4s
mov	x10, x15
sub	x11, x13, #0x40
add	v6.4s, v2.4s, v14.4s
add	v4.4s, v15.4s, v14.4s
add	v7.4s, v3.4s, v14.4s
add	v15.4s, v4.4s, v14.4s
add	v5.4s, v1.4s, v14.4s
bl	_bsaes_encrypt8_alt
subs	x2, x2, #0x8
b.lo	L_11d0
ldr	q16, [x0], #0x10
ldr	q17, [x0], #0x10
eor	v1.16b, v1.16b, v17.16b
ldr	q17, [x0], #0x10
eor	v0.16b, v0.16b, v16.16b
eor	v4.16b, v4.16b, v17.16b
str	q0, [x1], #0x10
ldr	q16, [x0], #0x10
str	q1, [x1], #0x10
mov	v0.16b, v15.16b
str	q4, [x1], #0x10
ldr	q1, [x0], #0x10
eor	v4.16b, v6.16b, v16.16b
eor	v1.16b, v3.16b, v1.16b
ldr	q3, [x0], #0x10
eor	v3.16b, v7.16b, v3.16b
ldr	q6, [x0], #0x10
eor	v2.16b, v2.16b, v6.16b
ldr	q6, [x0], #0x10
eor	v5.16b, v5.16b, v6.16b
str	q4, [x1], #0x10
str	q1, [x1], #0x10
str	q3, [x1], #0x10
str	q2, [x1], #0x10
str	q5, [x1], #0x10
b.ne	L_1120
b	L_124c
nop
L_11d0:
add	x2, x2, #0x8
ldr	q16, [x0], #0x10
eor	v0.16b, v0.16b, v16.16b
str	q0, [x1], #0x10
cmp	x2, #0x2
b.lo	L_124c
ldr	q17, [x0], #0x10
eor	v1.16b, v1.16b, v17.16b
str	q1, [x1], #0x10
b.eq	L_124c
ldr	q18, [x0], #0x10
eor	v4.16b, v4.16b, v18.16b
str	q4, [x1], #0x10
cmp	x2, #0x4
b.lo	L_124c
ldr	q19, [x0], #0x10
eor	v6.16b, v6.16b, v19.16b
str	q6, [x1], #0x10
b.eq	L_124c
ldr	q20, [x0], #0x10
eor	v3.16b, v3.16b, v20.16b
str	q3, [x1], #0x10
cmp	x2, #0x6
b.lo	L_124c
ldr	q21, [x0], #0x10
eor	v7.16b, v7.16b, v21.16b
str	q7, [x1], #0x10
b.eq	L_124c
ldr	q22, [x0]
eor	v2.16b, v2.16b, v22.16b
str	q2, [x1], #0x10
L_124c:
movi	v0.16b, #0x0
movi	v1.16b, #0x0
L_1254:
stp	q0, q1, [sp], #0x20
cmp	sp, x14
b.ne	L_1254
ldp	d8, d9, [sp, #0x10]
ldp	d10, d11, [sp, #0x20]
ldp	d12, d13, [sp, #0x30]
ldp	d14, d15, [sp, #0x40]
ldp	x29, x30, [sp], #0x50
ret
L_1278:
stp	x29, x30, [sp, #-0x60]!
stp	x19, x20, [sp, #0x10]
stp	x21, x22, [sp, #0x20]
str	x23, [sp, #0x30]
mov	x19, x0
mov	x20, x1
mov	x21, x2
mov	x22, x3
ldr	w23, [x4, #0xc]
ldr	q1, [x4]
rev	w23, w23
str	q1, [sp, #0x50]
L_12a8:
add	x0, sp, #0x50
add	x1, sp, #0x40
mov	x2, x22
bl	AES_encrypt
ldr	q0, [x19], #0x10
ldr	q1, [sp, #0x40]
add	x23, x23, #0x1
rev	w0, w23
str	w0, [sp, #0x5c]
eor	v0.16b, v0.16b, v1.16b
str	q0, [x20], #0x10
subs	x21, x21, #0x1
b.ne	L_12a8
movi	v0.16b, #0x0
movi	v1.16b, #0x0
stp	q0, q1, [sp, #0x40]
ldr	x23, [sp, #0x30]
ldp	x21, x22, [sp, #0x20]
ldp	x19, x20, [sp, #0x10]
ldp	x29, x30, [sp], #0x60
ret
nop
ossl_bsaes_xts_encrypt:
stp	x29, x30, [sp, #-0xc0]!
stp	x19, x20, [sp, #0x50]
stp	x21, x22, [sp, #0x60]
str	x23, [sp, #0x70]
stp	d8, d9, [sp, #0x80]
stp	d10, d11, [sp, #0x90]
stp	d12, d13, [sp, #0xa0]
stp	d14, d15, [sp, #0xb0]
mov	x19, sp
mov	x20, x0
mov	x21, x1
mov	x22, x2
mov	x23, x3
sub	sp, sp, #0x10
mov	x0, x5
mov	x1, sp
mov	x2, x4
bl	AES_encrypt
ldr	q11, [sp], #0x10
ldr	w1, [x23, #0xf0]
add	x17, sp, #0x60
sub	x17, x17, x1, lsl #7
mov	x9, x23
mov	x10, x1
mov	sp, x17
bl	_bsaes_key_convert
eor	v15.16b, v15.16b, v7.16b
str	q15, [x17]
subs	x22, x22, #0x80
b.lo	L_14e4
b	L_1380
nop
L_1380:
ldr	q8, L_18a0
mov	x10, x1
add	x2, x19, #0x10
ldr	q0, [x20], #0x10
sshr	v1.2d, v11.2d, #0x3f
mov	x9, sp
ldr	q6, L_18b0
add	v2.2d, v11.2d, v11.2d
cmtst	v3.2d, v11.2d, v6.2d
and	v1.16b, v1.16b, v8.16b
ext	v1.16b, v1.16b, v1.16b, #0x8
and	v3.16b, v3.16b, v8.16b
ldr	q4, [x20], #0x10
eor	v12.16b, v2.16b, v1.16b
eor	v1.16b, v4.16b, v12.16b
eor	v0.16b, v0.16b, v11.16b
cmtst	v2.2d, v12.2d, v6.2d
add	v4.2d, v12.2d, v12.2d
add	x0, x19, #0x10
ext	v3.16b, v3.16b, v3.16b, #0x8
and	v2.16b, v2.16b, v8.16b
eor	v13.16b, v4.16b, v3.16b
ldr	q3, [x20], #0x10
ext	v4.16b, v2.16b, v2.16b, #0x8
eor	v2.16b, v3.16b, v13.16b
ldr	q3, [x20], #0x10
add	v5.2d, v13.2d, v13.2d
cmtst	v7.2d, v13.2d, v6.2d
and	v7.16b, v7.16b, v8.16b
ldr	q9, [x20], #0x10
ext	v7.16b, v7.16b, v7.16b, #0x8
ldr	q10, [x20], #0x10
eor	v14.16b, v5.16b, v4.16b
ldr	q16, [x20], #0x10
add	v4.2d, v14.2d, v14.2d
eor	v3.16b, v3.16b, v14.16b
eor	v15.16b, v4.16b, v7.16b
add	v5.2d, v15.2d, v15.2d
ldr	q7, [x20], #0x10
cmtst	v4.2d, v14.2d, v6.2d
and	v17.16b, v4.16b, v8.16b
cmtst	v18.2d, v15.2d, v6.2d
eor	v4.16b, v9.16b, v15.16b
ext	v9.16b, v17.16b, v17.16b, #0x8
eor	v9.16b, v5.16b, v9.16b
add	v17.2d, v9.2d, v9.2d
and	v18.16b, v18.16b, v8.16b
eor	v5.16b, v10.16b, v9.16b
str	q9, [x2], #0x10
ext	v10.16b, v18.16b, v18.16b, #0x8
cmtst	v9.2d, v9.2d, v6.2d
and	v9.16b, v9.16b, v8.16b
eor	v10.16b, v17.16b, v10.16b
cmtst	v17.2d, v10.2d, v6.2d
eor	v6.16b, v16.16b, v10.16b
str	q10, [x2], #0x10
ext	v9.16b, v9.16b, v9.16b, #0x8
add	v10.2d, v10.2d, v10.2d
eor	v9.16b, v10.16b, v9.16b
str	q9, [x2], #0x10
eor	v7.16b, v7.16b, v9.16b
add	v9.2d, v9.2d, v9.2d
and	v8.16b, v17.16b, v8.16b
ext	v8.16b, v8.16b, v8.16b, #0x8
eor	v8.16b, v9.16b, v8.16b
str	q8, [x2]
bl	_bsaes_encrypt8
ldr	q8, [x0], #0x10
eor	v0.16b, v0.16b, v11.16b
eor	v1.16b, v1.16b, v12.16b
ldr	q9, [x0], #0x10
eor	v4.16b, v4.16b, v13.16b
eor	v6.16b, v6.16b, v14.16b
ldr	q10, [x0], #0x10
eor	v3.16b, v3.16b, v15.16b
subs	x22, x22, #0x80
str	q0, [x21], #0x10
ldr	q11, [x0]
str	q1, [x21], #0x10
eor	v0.16b, v7.16b, v8.16b
eor	v1.16b, v2.16b, v9.16b
str	q4, [x21], #0x10
eor	v2.16b, v5.16b, v10.16b
str	q6, [x21], #0x10
str	q3, [x21], #0x10
str	q0, [x21], #0x10
str	q1, [x21], #0x10
str	q2, [x21], #0x10
b.pl	L_1380
L_14e4:
adds	x22, x22, #0x70
b.mi	L_17f4
ldr	q8, L_18a0
sshr	v1.2d, v11.2d, #0x3f
add	v2.2d, v11.2d, v11.2d
ldr	q9, L_18b0
subs	x22, x22, #0x10
ldr	q0, [x20], #0x10
and	v1.16b, v1.16b, v8.16b
cmtst	v3.2d, v11.2d, v9.2d
ext	v1.16b, v1.16b, v1.16b, #0x8
and	v3.16b, v3.16b, v8.16b
eor	v12.16b, v2.16b, v1.16b
ext	v1.16b, v3.16b, v3.16b, #0x8
add	v2.2d, v12.2d, v12.2d
cmtst	v3.2d, v12.2d, v9.2d
eor	v13.16b, v2.16b, v1.16b
and	v22.16b, v3.16b, v8.16b
b.mi	L_17c0
ext	v2.16b, v22.16b, v22.16b, #0x8
add	v3.2d, v13.2d, v13.2d
ldr	q1, [x20], #0x10
cmtst	v4.2d, v13.2d, v9.2d
subs	x22, x22, #0x10
eor	v14.16b, v3.16b, v2.16b
and	v23.16b, v4.16b, v8.16b
b.mi	L_1790
ext	v3.16b, v23.16b, v23.16b, #0x8
add	v4.2d, v14.2d, v14.2d
ldr	q2, [x20], #0x10
cmtst	v5.2d, v14.2d, v9.2d
eor	v0.16b, v0.16b, v11.16b
subs	x22, x22, #0x10
eor	v15.16b, v4.16b, v3.16b
and	v24.16b, v5.16b, v8.16b
b.mi	L_1750
ext	v4.16b, v24.16b, v24.16b, #0x8
add	v5.2d, v15.2d, v15.2d
ldr	q3, [x20], #0x10
cmtst	v6.2d, v15.2d, v9.2d
eor	v1.16b, v1.16b, v12.16b
subs	x22, x22, #0x10
eor	v16.16b, v5.16b, v4.16b
and	v25.16b, v6.16b, v8.16b
b.mi	L_1710
ext	v5.16b, v25.16b, v25.16b, #0x8
add	v6.2d, v16.2d, v16.2d
add	x0, x19, #0x10
cmtst	v7.2d, v16.2d, v9.2d
ldr	q4, [x20], #0x10
eor	v2.16b, v2.16b, v13.16b
str	q16, [x0], #0x10
subs	x22, x22, #0x10
eor	v17.16b, v6.16b, v5.16b
and	v26.16b, v7.16b, v8.16b
b.mi	L_16c0
ext	v7.16b, v26.16b, v26.16b, #0x8
add	v18.2d, v17.2d, v17.2d
ldr	q5, [x20], #0x10
eor	v3.16b, v3.16b, v14.16b
str	q17, [x0], #0x10
subs	x22, x22, #0x10
eor	v18.16b, v18.16b, v7.16b
b.mi	L_1660
ldr	q6, [x20], #0x10
eor	v4.16b, v4.16b, v15.16b
eor	v5.16b, v5.16b, v16.16b
str	q18, [x0]
mov	x9, sp
mov	x10, x1
add	x0, x19, #0x10
sub	x22, x22, #0x10
eor	v6.16b, v6.16b, v17.16b
bl	_bsaes_encrypt8
ldr	q16, [x0], #0x10
eor	v0.16b, v0.16b, v11.16b
eor	v1.16b, v1.16b, v12.16b
ldr	q17, [x0], #0x10
eor	v4.16b, v4.16b, v13.16b
eor	v6.16b, v6.16b, v14.16b
eor	v3.16b, v3.16b, v15.16b
ldr	q11, [x0]
str	q0, [x21], #0x10
str	q1, [x21], #0x10
eor	v0.16b, v7.16b, v16.16b
eor	v1.16b, v2.16b, v17.16b
str	q4, [x21], #0x10
str	q6, [x21], #0x10
str	q3, [x21], #0x10
str	q0, [x21], #0x10
str	q1, [x21], #0x10
b	L_17f4
nop
nop
nop
L_1660:
eor	v4.16b, v4.16b, v15.16b
eor	v5.16b, v5.16b, v16.16b
mov	x9, sp
mov	x10, x1
add	x0, x19, #0x10
bl	_bsaes_encrypt8
ldr	q16, [x0], #0x10
eor	v0.16b, v0.16b, v11.16b
eor	v1.16b, v1.16b, v12.16b
eor	v4.16b, v4.16b, v13.16b
eor	v6.16b, v6.16b, v14.16b
ldr	q11, [x0]
eor	v3.16b, v3.16b, v15.16b
str	q0, [x21], #0x10
str	q1, [x21], #0x10
eor	v0.16b, v7.16b, v16.16b
str	q4, [x21], #0x10
str	q6, [x21], #0x10
str	q3, [x21], #0x10
str	q0, [x21], #0x10
b	L_17f4
nop
nop
nop
L_16c0:
eor	v3.16b, v3.16b, v14.16b
eor	v4.16b, v4.16b, v15.16b
mov	x9, sp
mov	x10, x1
add	x0, x19, #0x10
bl	_bsaes_encrypt8
eor	v0.16b, v0.16b, v11.16b
eor	v1.16b, v1.16b, v12.16b
ldr	q11, [x0]
eor	v4.16b, v4.16b, v13.16b
eor	v6.16b, v6.16b, v14.16b
eor	v3.16b, v3.16b, v15.16b
str	q0, [x21], #0x10
str	q1, [x21], #0x10
str	q4, [x21], #0x10
str	q6, [x21], #0x10
str	q3, [x21], #0x10
b	L_17f4
nop
nop
L_1710:
eor	v2.16b, v2.16b, v13.16b
eor	v3.16b, v3.16b, v14.16b
mov	x9, sp
mov	x10, x1
add	x0, x19, #0x10
bl	_bsaes_encrypt8
eor	v0.16b, v0.16b, v11.16b
eor	v1.16b, v1.16b, v12.16b
eor	v4.16b, v4.16b, v13.16b
eor	v6.16b, v6.16b, v14.16b
mov	v11.16b, v15.16b
str	q0, [x21], #0x10
str	q1, [x21], #0x10
str	q4, [x21], #0x10
str	q6, [x21], #0x10
b	L_17f4
L_1750:
eor	v1.16b, v1.16b, v12.16b
eor	v2.16b, v2.16b, v13.16b
mov	x9, sp
mov	x10, x1
add	x0, x19, #0x10
bl	_bsaes_encrypt8
eor	v0.16b, v0.16b, v11.16b
eor	v1.16b, v1.16b, v12.16b
eor	v4.16b, v4.16b, v13.16b
mov	v11.16b, v14.16b
str	q0, [x21], #0x10
str	q1, [x21], #0x10
str	q4, [x21], #0x10
b	L_17f4
nop
nop
L_1790:
eor	v0.16b, v0.16b, v11.16b
eor	v1.16b, v1.16b, v12.16b
mov	x9, sp
mov	x10, x1
add	x0, x19, #0x10
bl	_bsaes_encrypt8
eor	v0.16b, v0.16b, v11.16b
eor	v1.16b, v1.16b, v12.16b
mov	v11.16b, v13.16b
str	q0, [x21], #0x10
str	q1, [x21], #0x10
b	L_17f4
L_17c0:
eor	v0.16b, v0.16b, v11.16b
sub	x0, sp, #0x10
sub	x1, sp, #0x10
mov	x2, x23
mov	v13.d[0], v11.d[1]
mov	v14.d[0], v12.d[1]
str	q0, [sp, #-0x10]!
bl	AES_encrypt
ldr	q0, [sp], #0x10
trn1	v13.2d, v11.2d, v13.2d
trn1	v11.2d, v12.2d, v14.2d
eor	v0.16b, v0.16b, v13.16b
str	q0, [x21], #0x10
L_17f4:
adds	x22, x22, #0x10
b.eq	L_184c
sub	x6, x21, #0x10
L_1800:
ldrb	w0, [x20], #0x1
ldurb	w1, [x21, #-0x10]
sturb	w0, [x21, #-0x10]
strb	w1, [x21], #0x1
subs	x22, x22, #0x1
b.hi	L_1800
ldr	q0, [x6]
eor	v0.16b, v0.16b, v11.16b
str	q0, [sp, #-0x10]!
mov	x0, sp
mov	x1, sp
mov	x2, x23
mov	x21, x6
mov	v13.d[0], v11.d[1]
bl	AES_encrypt
trn1	v11.2d, v11.2d, v13.2d
ldr	q0, [sp], #0x10
eor	v0.16b, v0.16b, v11.16b
str	q0, [x21]
L_184c:
movi	v0.16b, #0x0
movi	v1.16b, #0x0
L_1854:
stp	q0, q1, [sp], #0x20
cmp	sp, x19
b.ne	L_1854
ldp	x19, x20, [sp, #0x50]
ldp	x21, x22, [sp, #0x60]
ldr	x23, [sp, #0x70]
ldp	d8, d9, [sp, #0x80]
ldp	d10, d11, [sp, #0x90]
ldp	d12, d13, [sp, #0xa0]
ldp	d14, d15, [sp, #0xb0]
ldp	x29, x30, [sp], #0xc0
ret
nop
nop
nop
nop
nop
nop
nop
ossl_bsaes_xts_decrypt:
stp	x29, x30, [sp, #-0xc0]!
stp	x19, x20, [sp, #0x50]
stp	x21, x22, [sp, #0x60]
str	x23, [sp, #0x70]
stp	d8, d9, [sp, #0x80]
stp	d10, d11, [sp, #0x90]
stp	d12, d13, [sp, #0xa0]
stp	d14, d15, [sp, #0xb0]
mov	x19, sp
mov	x20, x0
mov	x21, x1
mov	x22, x2
mov	x23, x3
sub	sp, sp, #0x10
mov	x0, x5
mov	x1, sp
mov	x2, x4
bl	AES_encrypt
ldr	q11, [sp], #0x10
ldr	w1, [x23, #0xf0]
add	x17, sp, #0x60
sub	x17, x17, x1, lsl #7
mov	x9, x23
mov	x10, x1
mov	sp, x17
bl	_bsaes_key_convert
ldr	q6, [sp]
str	q15, [x17]
eor	v6.16b, v6.16b, v7.16b
str	q6, [sp]
sub	x30, x22, #0x10
tst	x22, #0xf
csel	x22, x30, x22, ne
subs	x22, x22, #0x80
b.lo	L_1ab4
b	L_1950
L_1950:
ldr	q8, L_18a0
mov	x10, x1
add	x2, x19, #0x10
ldr	q0, [x20], #0x10
sshr	v1.2d, v11.2d, #0x3f
mov	x9, sp
ldr	q6, L_18b0
add	v2.2d, v11.2d, v11.2d
cmtst	v3.2d, v11.2d, v6.2d
and	v1.16b, v1.16b, v8.16b
ext	v1.16b, v1.16b, v1.16b, #0x8
and	v3.16b, v3.16b, v8.16b
ldr	q4, [x20], #0x10
eor	v12.16b, v2.16b, v1.16b
eor	v1.16b, v4.16b, v12.16b
eor	v0.16b, v0.16b, v11.16b
cmtst	v2.2d, v12.2d, v6.2d
add	v4.2d, v12.2d, v12.2d
add	x0, x19, #0x10
ext	v3.16b, v3.16b, v3.16b, #0x8
and	v2.16b, v2.16b, v8.16b
eor	v13.16b, v4.16b, v3.16b
ldr	q3, [x20], #0x10
ext	v4.16b, v2.16b, v2.16b, #0x8
eor	v2.16b, v3.16b, v13.16b
ldr	q3, [x20], #0x10
add	v5.2d, v13.2d, v13.2d
cmtst	v7.2d, v13.2d, v6.2d
and	v7.16b, v7.16b, v8.16b
ldr	q9, [x20], #0x10
ext	v7.16b, v7.16b, v7.16b, #0x8
ldr	q10, [x20], #0x10
eor	v14.16b, v5.16b, v4.16b
ldr	q16, [x20], #0x10
add	v4.2d, v14.2d, v14.2d
eor	v3.16b, v3.16b, v14.16b
eor	v15.16b, v4.16b, v7.16b
add	v5.2d, v15.2d, v15.2d
ldr	q7, [x20], #0x10
cmtst	v4.2d, v14.2d, v6.2d
and	v17.16b, v4.16b, v8.16b
cmtst	v18.2d, v15.2d, v6.2d
eor	v4.16b, v9.16b, v15.16b
ext	v9.16b, v17.16b, v17.16b, #0x8
eor	v9.16b, v5.16b, v9.16b
add	v17.2d, v9.2d, v9.2d
and	v18.16b, v18.16b, v8.16b
eor	v5.16b, v10.16b, v9.16b
str	q9, [x2], #0x10
ext	v10.16b, v18.16b, v18.16b, #0x8
cmtst	v9.2d, v9.2d, v6.2d
and	v9.16b, v9.16b, v8.16b
eor	v10.16b, v17.16b, v10.16b
cmtst	v17.2d, v10.2d, v6.2d
eor	v6.16b, v16.16b, v10.16b
str	q10, [x2], #0x10
ext	v9.16b, v9.16b, v9.16b, #0x8
add	v10.2d, v10.2d, v10.2d
eor	v9.16b, v10.16b, v9.16b
str	q9, [x2], #0x10
eor	v7.16b, v7.16b, v9.16b
add	v9.2d, v9.2d, v9.2d
and	v8.16b, v17.16b, v8.16b
ext	v8.16b, v8.16b, v8.16b, #0x8
eor	v8.16b, v9.16b, v8.16b
str	q8, [x2]
bl	_bsaes_decrypt8
eor	v6.16b, v6.16b, v13.16b
eor	v0.16b, v0.16b, v11.16b
ldr	q8, [x0], #0x10
eor	v7.16b, v7.16b, v8.16b
str	q0, [x21], #0x10
eor	v0.16b, v1.16b, v12.16b
ldr	q1, [x0], #0x10
eor	v1.16b, v3.16b, v1.16b
subs	x22, x22, #0x80
eor	v2.16b, v2.16b, v15.16b
eor	v3.16b, v4.16b, v14.16b
ldr	q4, [x0], #0x10
str	q0, [x21], #0x10
ldr	q11, [x0]
eor	v0.16b, v5.16b, v4.16b
str	q6, [x21], #0x10
str	q3, [x21], #0x10
str	q2, [x21], #0x10
str	q7, [x21], #0x10
str	q1, [x21], #0x10
str	q0, [x21], #0x10
b.pl	L_1950
L_1ab4:
adds	x22, x22, #0x70
b.mi	L_1dc4
ldr	q8, L_18a0
sshr	v1.2d, v11.2d, #0x3f
add	v2.2d, v11.2d, v11.2d
ldr	q9, L_18b0
subs	x22, x22, #0x10
ldr	q0, [x20], #0x10
and	v1.16b, v1.16b, v8.16b
cmtst	v3.2d, v11.2d, v9.2d
ext	v1.16b, v1.16b, v1.16b, #0x8
and	v3.16b, v3.16b, v8.16b
eor	v12.16b, v2.16b, v1.16b
ext	v1.16b, v3.16b, v3.16b, #0x8
add	v2.2d, v12.2d, v12.2d
cmtst	v3.2d, v12.2d, v9.2d
eor	v13.16b, v2.16b, v1.16b
and	v22.16b, v3.16b, v8.16b
b.mi	L_1d90
ext	v2.16b, v22.16b, v22.16b, #0x8
add	v3.2d, v13.2d, v13.2d
ldr	q1, [x20], #0x10
cmtst	v4.2d, v13.2d, v9.2d
subs	x22, x22, #0x10
eor	v14.16b, v3.16b, v2.16b
and	v23.16b, v4.16b, v8.16b
b.mi	L_1d60
ext	v3.16b, v23.16b, v23.16b, #0x8
add	v4.2d, v14.2d, v14.2d
ldr	q2, [x20], #0x10
cmtst	v5.2d, v14.2d, v9.2d
eor	v0.16b, v0.16b, v11.16b
subs	x22, x22, #0x10
eor	v15.16b, v4.16b, v3.16b
and	v24.16b, v5.16b, v8.16b
b.mi	L_1d20
ext	v4.16b, v24.16b, v24.16b, #0x8
add	v5.2d, v15.2d, v15.2d
ldr	q3, [x20], #0x10
cmtst	v6.2d, v15.2d, v9.2d
eor	v1.16b, v1.16b, v12.16b
subs	x22, x22, #0x10
eor	v16.16b, v5.16b, v4.16b
and	v25.16b, v6.16b, v8.16b
b.mi	L_1ce0
ext	v5.16b, v25.16b, v25.16b, #0x8
add	v6.2d, v16.2d, v16.2d
add	x0, x19, #0x10
cmtst	v7.2d, v16.2d, v9.2d
ldr	q4, [x20], #0x10
eor	v2.16b, v2.16b, v13.16b
str	q16, [x0], #0x10
subs	x22, x22, #0x10
eor	v17.16b, v6.16b, v5.16b
and	v26.16b, v7.16b, v8.16b
b.mi	L_1c90
ext	v7.16b, v26.16b, v26.16b, #0x8
add	v18.2d, v17.2d, v17.2d
ldr	q5, [x20], #0x10
eor	v3.16b, v3.16b, v14.16b
str	q17, [x0], #0x10
subs	x22, x22, #0x10
eor	v18.16b, v18.16b, v7.16b
b.mi	L_1c30
ldr	q6, [x20], #0x10
eor	v4.16b, v4.16b, v15.16b
eor	v5.16b, v5.16b, v16.16b
str	q18, [x0]
mov	x9, sp
mov	x10, x1
add	x0, x19, #0x10
sub	x22, x22, #0x10
eor	v6.16b, v6.16b, v17.16b
bl	_bsaes_decrypt8
ldr	q16, [x0], #0x10
eor	v0.16b, v0.16b, v11.16b
eor	v1.16b, v1.16b, v12.16b
ldr	q17, [x0], #0x10
eor	v6.16b, v6.16b, v13.16b
eor	v4.16b, v4.16b, v14.16b
eor	v2.16b, v2.16b, v15.16b
ldr	q11, [x0]
str	q0, [x21], #0x10
str	q1, [x21], #0x10
eor	v0.16b, v7.16b, v16.16b
eor	v1.16b, v3.16b, v17.16b
str	q6, [x21], #0x10
str	q4, [x21], #0x10
str	q2, [x21], #0x10
str	q0, [x21], #0x10
str	q1, [x21], #0x10
b	L_1dc4
nop
nop
nop
L_1c30:
eor	v4.16b, v4.16b, v15.16b
eor	v5.16b, v5.16b, v16.16b
mov	x9, sp
mov	x10, x1
add	x0, x19, #0x10
bl	_bsaes_decrypt8
ldr	q16, [x0], #0x10
eor	v0.16b, v0.16b, v11.16b
eor	v1.16b, v1.16b, v12.16b
eor	v6.16b, v6.16b, v13.16b
eor	v4.16b, v4.16b, v14.16b
ldr	q11, [x0]
eor	v2.16b, v2.16b, v15.16b
str	q0, [x21], #0x10
str	q1, [x21], #0x10
eor	v0.16b, v7.16b, v16.16b
str	q6, [x21], #0x10
str	q4, [x21], #0x10
str	q2, [x21], #0x10
str	q0, [x21], #0x10
b	L_1dc4
nop
nop
nop
L_1c90:
eor	v3.16b, v3.16b, v14.16b
eor	v4.16b, v4.16b, v15.16b
mov	x9, sp
mov	x10, x1
add	x0, x19, #0x10
bl	_bsaes_decrypt8
eor	v0.16b, v0.16b, v11.16b
eor	v1.16b, v1.16b, v12.16b
ldr	q11, [x0]
eor	v6.16b, v6.16b, v13.16b
eor	v4.16b, v4.16b, v14.16b
eor	v2.16b, v2.16b, v15.16b
str	q0, [x21], #0x10
str	q1, [x21], #0x10
str	q6, [x21], #0x10
str	q4, [x21], #0x10
str	q2, [x21], #0x10
b	L_1dc4
nop
nop
L_1ce0:
eor	v2.16b, v2.16b, v13.16b
eor	v3.16b, v3.16b, v14.16b
mov	x9, sp
mov	x10, x1
add	x0, x19, #0x10
bl	_bsaes_decrypt8
eor	v0.16b, v0.16b, v11.16b
eor	v1.16b, v1.16b, v12.16b
eor	v6.16b, v6.16b, v13.16b
eor	v4.16b, v4.16b, v14.16b
mov	v11.16b, v15.16b
str	q0, [x21], #0x10
str	q1, [x21], #0x10
str	q6, [x21], #0x10
str	q4, [x21], #0x10
b	L_1dc4
L_1d20:
eor	v1.16b, v1.16b, v12.16b
eor	v2.16b, v2.16b, v13.16b
mov	x9, sp
mov	x10, x1
add	x0, x19, #0x10
bl	_bsaes_decrypt8
eor	v0.16b, v0.16b, v11.16b
eor	v1.16b, v1.16b, v12.16b
eor	v6.16b, v6.16b, v13.16b
mov	v11.16b, v14.16b
str	q0, [x21], #0x10
str	q1, [x21], #0x10
str	q6, [x21], #0x10
b	L_1dc4
nop
nop
L_1d60:
eor	v0.16b, v0.16b, v11.16b
eor	v1.16b, v1.16b, v12.16b
mov	x9, sp
mov	x10, x1
add	x0, x19, #0x10
bl	_bsaes_decrypt8
eor	v0.16b, v0.16b, v11.16b
eor	v1.16b, v1.16b, v12.16b
mov	v11.16b, v13.16b
str	q0, [x21], #0x10
str	q1, [x21], #0x10
b	L_1dc4
L_1d90:
eor	v0.16b, v0.16b, v11.16b
sub	x0, sp, #0x10
sub	x1, sp, #0x10
mov	x2, x23
mov	v13.d[0], v11.d[1]
mov	v14.d[0], v12.d[1]
str	q0, [sp, #-0x10]!
bl	AES_decrypt
ldr	q0, [sp], #0x10
trn1	v13.2d, v11.2d, v13.2d
trn1	v11.2d, v12.2d, v14.2d
eor	v0.16b, v0.16b, v13.16b
str	q0, [x21], #0x10
L_1dc4:
adds	x22, x22, #0x10
b.eq	L_1e68
ldr	q8, L_18a0
sshr	v6.2d, v11.2d, #0x3f
and	v6.16b, v6.16b, v8.16b
add	v12.2d, v11.2d, v11.2d
ext	v6.16b, v6.16b, v6.16b, #0x8
eor	v12.16b, v12.16b, v6.16b
ldr	q0, [x20], #0x10
eor	v0.16b, v0.16b, v12.16b
str	q0, [sp, #-0x10]!
mov	x0, sp
mov	x1, sp
mov	x2, x23
mov	v13.d[0], v11.d[1]
mov	v14.d[0], v12.d[1]
bl	AES_decrypt
trn1	v12.2d, v12.2d, v14.2d
trn1	v11.2d, v11.2d, v13.2d
ldr	q0, [sp], #0x10
eor	v0.16b, v0.16b, v12.16b
str	q0, [x21]
mov	x6, x21
L_1e20:
ldrb	w1, [x21]
ldrb	w0, [x20], #0x1
strb	w1, [x21, #0x10]
strb	w0, [x21], #0x1
subs	x22, x22, #0x1
b.hi	L_1e20
ldr	q0, [x6]
eor	v0.16b, v0.16b, v11.16b
str	q0, [sp, #-0x10]!
mov	x0, sp
mov	x1, sp
mov	x2, x23
mov	x21, x6
bl	AES_decrypt
trn1	v11.2d, v11.2d, v13.2d
ldr	q0, [sp], #0x10
eor	v0.16b, v0.16b, v11.16b
str	q0, [x21]
L_1e68:
movi	v0.16b, #0x0
movi	v1.16b, #0x0
L_1e70:
stp	q0, q1, [sp], #0x20
cmp	sp, x19
b.ne	L_1e70
ldp	x19, x20, [sp, #0x50]
ldp	x21, x22, [sp, #0x60]
ldr	x23, [sp, #0x70]
ldp	d8, d9, [sp, #0x80]
ldp	d10, d11, [sp, #0x90]
ldp	d12, d13, [sp, #0xa0]
ldp	d14, d15, [sp, #0xb0]
ldp	x29, x30, [sp], #0xc0
ret
	.section .text_data
L_18a0:
	.word 0x00000001
	.word 0x00000000
	.word 0x00000087
	.word 0x00000000
L_18b0:
	.word 0x00000000
	.word 0x40000000
	.word 0x00000000
	.word 0x40000000
	.section .rodata
	.p2align 6
_bsaes_consts:
	.size _bsaes_consts, 192
	.byte 3,15,11,7,6,2,14,10,9,5,1,13,12,8,4,0
	.byte 3,0,1,2,6,7,4,5,9,10,11,8,12,13,14,15
	.byte 15,8,5,2,14,11,4,1,13,10,7,0,12,9,6,3
	.byte 11,7,3,15,6,2,14,10,1,13,9,5,12,8,4,0
	.byte 1,2,3,0,6,7,4,5,11,8,9,10,12,13,14,15
	.byte 15,10,5,0,14,9,4,3,13,8,7,2,12,11,6,1
	.byte 15,11,7,3,14,10,6,2,13,9,5,1,12,8,4,0
	.byte 12,8,4,0,13,9,5,1,14,10,6,2,15,11,7,3
	.byte 8,4,0,12,5,1,13,9,2,14,10,6,15,11,7,3
	.byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	.byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	.byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
// ---- aes_cbc.S, for AES_cbc_encrypt
	.text
	.text
AES_cbc_encrypt:
cbz	w5, Laes_cbc__10
adrp	x5, AES_encrypt
add	x5, x5, :lo12:AES_encrypt
b	CRYPTO_cbc128_encrypt
Laes_cbc__10:
adrp	x5, AES_decrypt
add	x5, x5, :lo12:AES_decrypt
b	CRYPTO_cbc128_decrypt
// ---- aes_core.S, for AES_decrypt, AES_encrypt
	.text
	.text
AES_set_encrypt_key:
mov	w8, #-0x1
cbz	x0, Laes_core__130
cbz	x2, Laes_core__130
cmp	w1, #0x80
b.eq	Laes_core__24
cmp	w1, #0x100
b.eq	Laes_core__24
cmp	w1, #0xc0
b.ne	Laes_core__44
Laes_core__24:
cmp	w1, #0x80
b.ne	Laes_core__34
mov	w8, #0xa
b	Laes_core__50
Laes_core__34:
cmp	w1, #0xc0
b.ne	Laes_core__4c
mov	w8, #0xc
b	Laes_core__50
Laes_core__44:
mov	w0, #-0x2
ret
Laes_core__4c:
mov	w8, #0xe
Laes_core__50:
str	w8, [x2, #0xf0]
cmp	w1, #0x80
ldr	w8, [x0]
rev	w8, w8
str	w8, [x2]
ldr	w9, [x0, #0x4]
rev	w9, w9
str	w9, [x2, #0x4]
ldr	w10, [x0, #0x8]
rev	w10, w10
str	w10, [x2, #0x8]
ldr	w11, [x0, #0xc]
rev	w11, w11
str	w11, [x2, #0xc]
b.ne	Laes_core__138
mov	x9, xzr
adrp	x10, Te2
add	x10, x10, :lo12:Te2
adrp	x11, Te3
add	x11, x11, :lo12:Te3
adrp	x12, Te0
add	x12, x12, :lo12:Te0
adrp	x13, Te1
add	x13, x13, :lo12:Te1
add	x14, x2, #0x10
adrp	x15, rcon
add	x15, x15, :lo12:rcon
Laes_core__bc:
ldur	w16, [x14, #-0x4]
lsr	x17, x16, #16
lsr	x18, x16, #8
lsr	x0, x16, #22
add	x17, x10, w17, uxtb #2
add	x18, x11, w18, uxtb #2
ldrb	w17, [x17, #0x3]
eor	w8, w8, w17, lsl #24
ldrb	w17, [x18, #0x2]
add	x18, x12, w16, uxtb #2
eor	w8, w8, w17, lsl #16
ldrb	w17, [x18, #0x1]
and	x18, x0, #0x3fc
ldrb	w18, [x13, x18]
ldr	w0, [x15, x9]
add	x9, x9, #0x4
eor	w8, w8, w17, lsl #8
cmp	x9, #0x28
eor	w17, w18, w0
eor	w8, w8, w17
ldp	w18, w17, [x14, #-0xc]
eor	w18, w18, w8
eor	w17, w17, w18
stp	w8, w18, [x14]
eor	w16, w17, w16
stp	w17, w16, [x14, #0x8]
add	x14, x14, #0x10
b.ne	Laes_core__bc
Laes_core__12c:
mov	w8, wzr
Laes_core__130:
mov	w0, w8
ret
Laes_core__138:
ldr	w12, [x0, #0x10]
cmp	w1, #0xc0
rev	w12, w12
str	w12, [x2, #0x10]
ldr	w12, [x0, #0x14]
rev	w12, w12
str	w12, [x2, #0x14]
b.ne	Laes_core__208
mov	x13, xzr
adrp	x14, Te2
add	x14, x14, :lo12:Te2
adrp	x15, Te3
add	x15, x15, :lo12:Te3
adrp	x16, Te0
add	x16, x16, :lo12:Te0
adrp	x17, Te1
add	x17, x17, :lo12:Te1
add	x18, x2, #0x2c
adrp	x0, rcon
add	x0, x0, :lo12:rcon
Laes_core__188:
ubfx	w1, w12, #16, #8
ubfx	w2, w12, #8, #8
and	w3, w12, #0xff
lsr	w4, w12, #24
cmp	x13, #0x1c
add	x1, x14, w1, uxtw #2
add	x2, x15, w2, uxtw #2
ldrb	w1, [x1, #0x3]
eor	w8, w8, w1, lsl #24
ldrb	w1, [x2, #0x2]
add	x2, x16, w3, uxtw #2
ubfiz	x3, x4, #2, #32
eor	w8, w8, w1, lsl #16
ldrb	w1, [x2, #0x1]
ldrb	w2, [x17, x3]
ldr	w3, [x0, x13]
eor	w8, w8, w1, lsl #8
eor	w1, w2, w3
eor	w8, w8, w1
eor	w9, w9, w8
eor	w10, w10, w9
stp	w8, w9, [x18, #-0x14]
eor	w11, w11, w10
stp	w10, w11, [x18, #-0xc]
b.eq	Laes_core__12c
ldur	w1, [x18, #-0x1c]
add	x13, x13, #0x4
eor	w1, w1, w11
eor	w12, w1, w12
stp	w1, w12, [x18, #-0x4]
add	x18, x18, #0x18
b	Laes_core__188
Laes_core__208:
ldr	w12, [x0, #0x18]
cmp	w1, #0x100
rev	w12, w12
str	w12, [x2, #0x18]
ldr	w12, [x0, #0x1c]
rev	w12, w12
str	w12, [x2, #0x1c]
b.ne	Laes_core__12c
mov	x13, xzr
adrp	x14, Te2
add	x14, x14, :lo12:Te2
adrp	x15, Te3
add	x15, x15, :lo12:Te3
adrp	x16, Te0
add	x16, x16, :lo12:Te0
adrp	x17, Te1
add	x17, x17, :lo12:Te1
add	x18, x2, #0x20
adrp	x0, rcon
add	x0, x0, :lo12:rcon
Laes_core__258:
ubfx	w1, w12, #16, #8
ubfx	w2, w12, #8, #8
and	w3, w12, #0xff
lsr	w4, w12, #24
cmp	x13, #0x18
add	x1, x14, w1, uxtw #2
add	x2, x15, w2, uxtw #2
ldrb	w1, [x1, #0x3]
eor	w8, w8, w1, lsl #24
ldrb	w1, [x2, #0x2]
add	x2, x16, w3, uxtw #2
ubfiz	x3, x4, #2, #32
eor	w8, w8, w1, lsl #16
ldrb	w1, [x2, #0x1]
ldrb	w2, [x17, x3]
ldr	w3, [x0, x13]
eor	w8, w8, w1, lsl #8
eor	w1, w2, w3
eor	w8, w8, w1
eor	w9, w9, w8
eor	w10, w10, w9
stp	w8, w9, [x18]
eor	w11, w11, w10
stp	w10, w11, [x18, #0x8]
b.eq	Laes_core__12c
lsr	w1, w11, #24
ubfx	w2, w11, #16, #8
ubfx	w3, w11, #8, #8
ldp	w4, w5, [x18, #-0x10]
add	x1, x14, w1, uxtw #2
add	x2, x15, w2, uxtw #2
add	x3, x16, w3, uxtw #2
add	x13, x13, #0x4
ldrb	w1, [x1, #0x3]
ldrb	w2, [x2, #0x2]
eor	w1, w4, w1, lsl #24
and	w4, w11, #0xff
eor	w1, w1, w2, lsl #16
ldrb	w2, [x3, #0x1]
ubfiz	x3, x4, #2, #32
eor	w1, w1, w2, lsl #8
ldrb	w2, [x17, x3]
eor	w1, w1, w2
ldur	w2, [x18, #-0x8]
eor	w3, w5, w1
stp	w1, w3, [x18, #0x10]
eor	w1, w2, w3
eor	w12, w1, w12
stp	w1, w12, [x18, #0x18]
add	x18, x18, #0x20
b	Laes_core__258
AES_set_decrypt_key:
stp	x29, x30, [sp, #-0x20]!
str	x19, [sp, #0x10]
mov	x29, sp
mov	x19, x2
bl	AES_set_encrypt_key
tbnz	w0, #0x1f, Laes_core__554
ldr	w9, [x19, #0xf0]
cmp	w9, #0x1
b.lt	Laes_core__550
lsl	w10, w9, #2
add	x9, x19, #0x8
mov	x8, xzr
sxtw	x11, w10
add	x10, x9, w10, sxtw #2
sub	x11, x11, #0x4
Laes_core__360:
ldur	w12, [x10, #-0x8]
ldur	w13, [x9, #-0x8]
add	x8, x8, #0x4
cmp	x8, x11
sub	x11, x11, #0x4
stur	w12, [x9, #-0x8]
stur	w13, [x10, #-0x8]
ldur	w12, [x10, #-0x4]
ldur	w13, [x9, #-0x4]
stur	w12, [x9, #-0x4]
stur	w13, [x10, #-0x4]
ldr	w12, [x10]
ldr	w13, [x9]
str	w12, [x9]
str	w13, [x10]
ldr	w12, [x10, #0x4]
ldr	w13, [x9, #0x4]
str	w12, [x9, #0x4]
add	x9, x9, #0x10
str	w13, [x10, #0x4]
sub	x10, x10, #0x10
b.lt	Laes_core__360
ldr	w8, [x19, #0xf0]
cmp	w8, #0x2
b.lt	Laes_core__550
adrp	x8, Te1
add	x8, x8, :lo12:Te1
adrp	x9, Td0
add	x9, x9, :lo12:Td0
adrp	x10, Td1
add	x10, x10, :lo12:Td1
add	x11, x19, #0x1c
adrp	x12, Td2
add	x12, x12, :lo12:Td2
mov	w13, #0x1
adrp	x14, Td3
add	x14, x14, :lo12:Td3
Laes_core__3f4:
ldp	w15, w16, [x11, #-0xc]
add	w13, w13, #0x1
ubfx	x17, x15, #16, #8
ubfx	x0, x15, #8, #8
lsr	x18, x15, #22
and	x15, x15, #0xff
lsr	x1, x16, #22
lsl	x17, x17, #2
lsl	x15, x15, #2
lsl	x0, x0, #2
and	x18, x18, #0x3fc
ldrb	w18, [x8, x18]
ldrb	w17, [x8, x17]
ldrb	w15, [x8, x15]
ldrb	w0, [x8, x0]
ldr	w18, [x9, x18, lsl #2]
ldr	w17, [x10, x17, lsl #2]
ldr	w15, [x14, x15, lsl #2]
ldr	w0, [x12, x0, lsl #2]
eor	w17, w17, w18
ubfx	x18, x16, #16, #8
eor	w15, w0, w15
ubfx	x0, x16, #8, #8
and	x16, x16, #0xff
lsl	x16, x16, #2
lsl	x18, x18, #2
eor	w15, w17, w15
lsl	x0, x0, #2
and	x17, x1, #0x3fc
stur	w15, [x11, #-0xc]
ldrb	w15, [x8, x17]
ldrb	w17, [x8, x18]
ldrb	w16, [x8, x16]
ldrb	w18, [x8, x0]
ldur	w0, [x11, #-0x4]
ldr	w15, [x9, x15, lsl #2]
ldr	w17, [x10, x17, lsl #2]
ldr	w16, [x14, x16, lsl #2]
ldr	w18, [x12, x18, lsl #2]
lsr	x1, x0, #22
eor	w15, w17, w15
ubfx	x17, x0, #16, #8
eor	w16, w18, w16
ubfx	x18, x0, #8, #8
and	x0, x0, #0xff
eor	w15, w15, w16
lsl	x16, x0, #2
lsl	x17, x17, #2
lsl	x18, x18, #2
and	x0, x1, #0x3fc
stur	w15, [x11, #-0x8]
ldrb	w15, [x8, x0]
ldrb	w17, [x8, x17]
ldrb	w16, [x8, x16]
ldrb	w18, [x8, x18]
ldr	w0, [x11]
ldr	w15, [x9, x15, lsl #2]
ldr	w17, [x10, x17, lsl #2]
ldr	w16, [x14, x16, lsl #2]
ldr	w18, [x12, x18, lsl #2]
eor	w15, w17, w15
lsr	x17, x0, #22
eor	w16, w18, w16
ubfx	x18, x0, #16, #8
eor	w15, w15, w16
ubfx	x16, x0, #8, #8
and	x0, x0, #0xff
stur	w15, [x11, #-0x4]
lsl	x15, x0, #2
lsl	x18, x18, #2
lsl	x16, x16, #2
and	x17, x17, #0x3fc
ldrb	w17, [x8, x17]
ldrb	w18, [x8, x18]
ldrb	w15, [x8, x15]
ldrb	w16, [x8, x16]
ldr	w17, [x9, x17, lsl #2]
ldr	w18, [x10, x18, lsl #2]
ldr	w15, [x14, x15, lsl #2]
ldr	w16, [x12, x16, lsl #2]
eor	w17, w18, w17
eor	w15, w16, w15
eor	w15, w17, w15
str	w15, [x11], #0x10
ldr	w15, [x19, #0xf0]
cmp	w13, w15
b.lt	Laes_core__3f4
Laes_core__550:
mov	w0, wzr
Laes_core__554:
ldr	x19, [sp, #0x10]
ldp	x29, x30, [sp], #0x20
ret
AES_encrypt:
str	x25, [sp, #-0x40]!
ldp	w8, w9, [x0]
ldp	w10, w11, [x2]
ldp	w12, w13, [x0, #0x8]
ldr	w14, [x2, #0xf0]
rev	w8, w8
rev	w9, w9
eor	w4, w8, w10
eor	w16, w9, w11
stp	x24, x23, [sp, #0x10]
ldp	w8, w10, [x2, #0x8]
asr	w11, w14, #1
rev	w9, w12
add	x14, x2, #0x18
stp	x22, x21, [sp, #0x20]
eor	w15, w9, w8
rev	w8, w13
sub	w12, w11, #0x1
eor	w17, w8, w10
adrp	x9, Te0
add	x9, x9, :lo12:Te0
adrp	x8, Te1
add	x8, x8, :lo12:Te1
adrp	x11, Te2
add	x11, x11, :lo12:Te2
adrp	x10, Te3
add	x10, x10, :lo12:Te3
mov	w13, w12
stp	x20, x19, [sp, #0x30]
Laes_core__5d4:
lsr	w18, w4, #24
ubfx	w0, w16, #16, #8
ubfx	w3, w15, #8, #8
and	w5, w17, #0xff
lsr	w6, w16, #24
ubfx	w7, w15, #16, #8
ldr	w5, [x10, w5, uxtw #2]
ldr	w18, [x9, w18, uxtw #2]
ldr	w0, [x8, w0, uxtw #2]
ldr	w3, [x11, w3, uxtw #2]
ubfx	w19, w17, #8, #8
ldr	w20, [x9, w6, uxtw #2]
eor	w18, w0, w18
and	w21, w4, #0xff
eor	w0, w3, w5
ldr	w5, [x8, w7, uxtw #2]
lsr	w7, w15, #24
eor	w18, w18, w0
and	w15, w15, #0xff
ldp	w3, w0, [x14, #-0x8]
ldr	w15, [x10, w15, uxtw #2]
ldr	w7, [x9, w7, uxtw #2]
eor	w6, w18, w3
ubfx	w18, w17, #16, #8
eor	w3, w5, w20
ldr	w5, [x11, w19, uxtw #2]
ldr	w19, [x10, w21, uxtw #2]
ubfx	w20, w4, #8, #8
and	w21, w16, #0xff
lsr	w17, w17, #24
ubfx	w4, w4, #16, #8
ubfx	w16, w16, #8, #8
ldr	w18, [x8, w18, uxtw #2]
ldr	w20, [x11, w20, uxtw #2]
ldr	w17, [x9, w17, uxtw #2]
ldr	w4, [x8, w4, uxtw #2]
ldr	w21, [x10, w21, uxtw #2]
ldr	w16, [x11, w16, uxtw #2]
eor	w5, w5, w19
eor	w18, w18, w7
eor	w17, w4, w17
eor	w7, w20, w21
eor	w3, w3, w5
eor	w15, w16, w15
eor	w18, w18, w7
eor	w0, w3, w0
ldp	w16, w4, [x14]
eor	w17, w17, w15
lsr	w24, w6, #24
ubfx	w23, w0, #16, #8
lsr	w20, w0, #24
ubfx	w3, w6, #8, #8
eor	w15, w18, w16
eor	w21, w17, w4
ubfx	w17, w6, #16, #8
ubfx	w22, w15, #8, #8
ubfx	w19, w15, #16, #8
ubfx	w4, w21, #8, #8
lsr	w7, w15, #24
ubfx	w5, w21, #16, #8
lsr	w18, w21, #24
ubfx	w16, w0, #8, #8
cbz	w13, Laes_core__774
and	w21, w21, #0xff
ldr	w24, [x9, w24, uxtw #2]
ldr	w23, [x8, w23, uxtw #2]
ldr	w22, [x11, w22, uxtw #2]
ldr	w21, [x10, w21, uxtw #2]
and	w6, w6, #0xff
and	w0, w0, #0xff
and	w15, w15, #0xff
ldr	w20, [x9, w20, uxtw #2]
ldr	w19, [x8, w19, uxtw #2]
eor	w23, w23, w24
ldr	w24, [x11, w4, uxtw #2]
eor	w4, w22, w21
ldr	w6, [x10, w6, uxtw #2]
ldr	w7, [x9, w7, uxtw #2]
ldr	w5, [x8, w5, uxtw #2]
ldr	w3, [x11, w3, uxtw #2]
ldr	w0, [x10, w0, uxtw #2]
ldr	w18, [x9, w18, uxtw #2]
ldr	w17, [x8, w17, uxtw #2]
eor	w4, w23, w4
ldr	w16, [x11, w16, uxtw #2]
ldr	w15, [x10, w15, uxtw #2]
eor	w19, w19, w20
ldp	w21, w22, [x14, #0x8]
ldp	w23, w25, [x14, #0x10]
eor	w6, w24, w6
eor	w5, w5, w7
eor	w0, w3, w0
eor	w17, w17, w18
eor	w18, w16, w15
eor	w6, w19, w6
eor	w0, w5, w0
eor	w17, w17, w18
add	x14, x14, #0x20
eor	w4, w4, w21
eor	w16, w6, w22
eor	w15, w0, w23
eor	w17, w17, w25
sub	w13, w13, #0x1
b	Laes_core__5d4
Laes_core__774:
add	x13, x11, w24, uxtw #2
add	x14, x10, w23, uxtw #2
add	x22, x9, w22, uxtw #2
and	w21, w21, #0xff
add	x12, x2, x12, lsl #5
and	w0, w0, #0xff
ldrb	w13, [x13, #0x3]
ldrb	w14, [x14, #0x2]
ubfiz	x21, x21, #2, #32
ldr	w2, [x12, #0x20]
ubfiz	x0, x0, #2, #32
lsl	w13, w13, #24
ldp	x24, x23, [sp, #0x10]
orr	w13, w13, w14, lsl #16
ldrb	w14, [x22, #0x1]
orr	w13, w13, w14, lsl #8
ldrb	w14, [x8, x21]
ldp	x22, x21, [sp, #0x20]
orr	w13, w13, w14
add	x14, x11, w20, uxtw #2
eor	w13, w13, w2
add	x2, x9, w4, uxtw #2
and	w4, w6, #0xff
rev	w13, w13
str	w13, [x1]
ldrb	w13, [x14, #0x3]
add	x14, x10, w19, uxtw #2
ldp	x20, x19, [sp, #0x30]
lsl	w13, w13, #24
ldrb	w14, [x14, #0x2]
orr	w13, w13, w14, lsl #16
ldrb	w14, [x2, #0x1]
ubfiz	x2, x4, #2, #32
orr	w13, w13, w14, lsl #8
ldrb	w14, [x8, x2]
ldr	w2, [x12, #0x24]
orr	w13, w13, w14
add	x14, x11, w7, uxtw #2
add	x11, x11, w18, uxtw #2
eor	w13, w13, w2
add	x2, x9, w3, uxtw #2
add	x9, x9, w16, uxtw #2
rev	w13, w13
str	w13, [x1, #0x4]
ldrb	w13, [x14, #0x3]
add	x14, x10, w5, uxtw #2
add	x10, x10, w17, uxtw #2
lsl	w13, w13, #24
ldrb	w14, [x14, #0x2]
orr	w13, w13, w14, lsl #16
ldrb	w14, [x2, #0x1]
orr	w13, w13, w14, lsl #8
ldrb	w14, [x8, x0]
ldr	w0, [x12, #0x28]
orr	w13, w13, w14
eor	w13, w13, w0
rev	w13, w13
str	w13, [x1, #0x8]
and	w13, w15, #0xff
ldrb	w11, [x11, #0x3]
ldrb	w10, [x10, #0x2]
ldrb	w9, [x9, #0x1]
lsl	w11, w11, #24
orr	w10, w11, w10, lsl #16
ubfiz	x11, x13, #2, #32
orr	w9, w10, w9, lsl #8
ldrb	w8, [x8, x11]
ldr	w10, [x12, #0x2c]
orr	w8, w9, w8
eor	w8, w8, w10
rev	w8, w8
str	w8, [x1, #0xc]
ldr	x25, [sp], #0x40
ret
AES_decrypt:
str	x21, [sp, #-0x20]!
ldp	w8, w9, [x0]
ldp	w10, w11, [x2]
ldp	w12, w13, [x0, #0x8]
rev	w8, w8
ldr	w14, [x2, #0xf0]
rev	w9, w9
eor	w17, w8, w10
eor	w16, w9, w11
adrp	x11, Td1
add	x11, x11, :lo12:Td1
rev	w9, w12
add	x15, x2, #0x18
ldp	w8, w10, [x2, #0x8]
adrp	x12, Td2
add	x12, x12, :lo12:Td2
stp	x20, x19, [sp, #0x10]
eor	w18, w9, w8
asr	w9, w14, #1
rev	w8, w13
eor	w0, w8, w10
adrp	x10, Td0
add	x10, x10, :lo12:Td0
sub	w8, w9, #0x1
adrp	x13, Td3
add	x13, x13, :lo12:Td3
mov	w14, w8
Laes_core__908:
lsr	w9, w17, #24
ubfx	w3, w0, #16, #8
ubfx	w4, w18, #8, #8
and	w5, w16, #0xff
lsr	w6, w16, #24
ubfx	w7, w17, #16, #8
ldr	w5, [x13, w5, uxtw #2]
ldr	w9, [x10, w9, uxtw #2]
ldr	w3, [x11, w3, uxtw #2]
ldr	w4, [x12, w4, uxtw #2]
ubfx	w19, w0, #8, #8
ldr	w6, [x10, w6, uxtw #2]
eor	w9, w3, w9
and	w20, w18, #0xff
and	w21, w0, #0xff
eor	w3, w4, w5
ldr	w5, [x11, w7, uxtw #2]
lsr	w7, w18, #24
eor	w9, w9, w3
lsr	w0, w0, #24
ubfx	w18, w18, #16, #8
ldp	w4, w3, [x15, #-0x8]
eor	w5, w5, w6
ldr	w6, [x12, w19, uxtw #2]
ldr	w19, [x13, w20, uxtw #2]
ubfx	w20, w17, #8, #8
and	w17, w17, #0xff
ldr	w0, [x10, w0, uxtw #2]
eor	w9, w9, w4
ubfx	w4, w16, #16, #8
ubfx	w16, w16, #8, #8
ldr	w18, [x11, w18, uxtw #2]
ldr	w17, [x13, w17, uxtw #2]
ldr	w7, [x10, w7, uxtw #2]
ldr	w16, [x12, w16, uxtw #2]
ldr	w4, [x11, w4, uxtw #2]
ldr	w20, [x12, w20, uxtw #2]
ldr	w21, [x13, w21, uxtw #2]
eor	w18, w18, w0
eor	w6, w6, w19
eor	w16, w16, w17
eor	w4, w4, w7
eor	w5, w5, w6
ldp	w17, w0, [x15]
eor	w7, w20, w21
eor	w6, w18, w16
eor	w16, w5, w3
eor	w4, w4, w7
eor	w18, w4, w17
eor	w0, w6, w0
cbz	w14, Laes_core__aa8
lsr	w17, w9, #24
ubfx	w3, w0, #16, #8
ubfx	w4, w18, #8, #8
and	w5, w16, #0xff
lsr	w6, w16, #24
ubfx	w7, w9, #16, #8
ldr	w17, [x10, w17, uxtw #2]
ldr	w3, [x11, w3, uxtw #2]
ldr	w5, [x13, w5, uxtw #2]
ldr	w4, [x12, w4, uxtw #2]
ubfx	w19, w0, #8, #8
ldr	w6, [x10, w6, uxtw #2]
eor	w17, w3, w17
and	w3, w18, #0xff
sub	w14, w14, #0x1
eor	w4, w4, w5
ldr	w5, [x11, w7, uxtw #2]
ldr	w7, [x12, w19, uxtw #2]
ldr	w3, [x13, w3, uxtw #2]
eor	w17, w17, w4
ubfx	w19, w16, #16, #8
eor	w4, w5, w6
ubfx	w16, w16, #8, #8
ldp	w5, w6, [x15, #0x8]
eor	w3, w7, w3
lsr	w7, w18, #24
ubfx	w18, w18, #16, #8
eor	w3, w4, w3
ubfx	w4, w9, #8, #8
and	w9, w9, #0xff
eor	w17, w17, w5
ldr	w5, [x10, w7, uxtw #2]
ldr	w7, [x11, w19, uxtw #2]
and	w19, w0, #0xff
ldr	w4, [x12, w4, uxtw #2]
lsr	w0, w0, #24
ldr	w19, [x13, w19, uxtw #2]
eor	w5, w7, w5
ldr	w18, [x11, w18, uxtw #2]
ldr	w0, [x10, w0, uxtw #2]
ldr	w16, [x12, w16, uxtw #2]
ldr	w9, [x13, w9, uxtw #2]
eor	w4, w4, w19
eor	w4, w5, w4
eor	w0, w18, w0
eor	w9, w16, w9
ldp	w5, w7, [x15, #0x10]
eor	w9, w0, w9
add	x15, x15, #0x20
eor	w16, w3, w6
eor	w18, w4, w5
eor	w0, w9, w7
b	Laes_core__908
Laes_core__aa8:
lsr	x11, x9, #24
adrp	x10, Td4
add	x10, x10, :lo12:Td4
ubfx	x12, x0, #16, #8
ubfx	x13, x18, #8, #8
add	x8, x2, x8, lsl #5
ldrb	w11, [x10, x11]
ldp	x20, x19, [sp, #0x10]
ldrb	w12, [x10, x12]
lsl	w11, w11, #24
orr	w11, w11, w12, lsl #16
ldrb	w12, [x10, x13]
and	x13, x16, #0xff
orr	w11, w11, w12, lsl #8
ldrb	w12, [x10, x13]
ldr	w13, [x8, #0x20]
orr	w11, w11, w12
lsr	x12, x16, #24
eor	w11, w11, w13
ubfx	x13, x0, #8, #8
rev	w11, w11
str	w11, [x1]
ldrb	w11, [x10, x12]
ubfx	x12, x9, #16, #8
lsl	w11, w11, #24
ldrb	w12, [x10, x12]
orr	w11, w11, w12, lsl #16
ldrb	w12, [x10, x13]
and	x13, x18, #0xff
orr	w11, w11, w12, lsl #8
ldrb	w12, [x10, x13]
ldr	w13, [x8, #0x24]
orr	w11, w11, w12
lsr	x12, x18, #24
eor	w11, w11, w13
ubfx	x13, x9, #8, #8
and	x9, x9, #0xff
rev	w11, w11
str	w11, [x1, #0x4]
ldrb	w11, [x10, x12]
ubfx	x12, x16, #16, #8
lsl	w11, w11, #24
ldrb	w12, [x10, x12]
orr	w11, w11, w12, lsl #16
ldrb	w12, [x10, x13]
and	x13, x0, #0xff
orr	w11, w11, w12, lsl #8
ldrb	w12, [x10, x13]
ldr	w13, [x8, #0x28]
orr	w11, w11, w12
lsr	x12, x0, #24
eor	w11, w11, w13
ubfx	x13, x16, #8, #8
rev	w11, w11
str	w11, [x1, #0x8]
ldrb	w11, [x10, x12]
ubfx	x12, x18, #16, #8
ldrb	w9, [x10, x9]
ldr	w8, [x8, #0x2c]
lsl	w11, w11, #24
ldrb	w12, [x10, x12]
orr	w11, w11, w12, lsl #16
ldrb	w12, [x10, x13]
orr	w11, w11, w12, lsl #8
orr	w9, w11, w9
eor	w8, w9, w8
rev	w8, w8
str	w8, [x1, #0xc]
ldr	x21, [sp], #0x20
ret
	.section .rodata
	.p2align 2
Te2:
	.size Te2, 1024
	.byte 99,198,165,99,124,248,132,124,119,238,153,119,123,246,141,123
	.byte 242,255,13,242,107,214,189,107,111,222,177,111,197,145,84,197
	.byte 48,96,80,48,1,2,3,1,103,206,169,103,43,86,125,43
	.byte 254,231,25,254,215,181,98,215,171,77,230,171,118,236,154,118
	.byte 202,143,69,202,130,31,157,130,201,137,64,201,125,250,135,125
	.byte 250,239,21,250,89,178,235,89,71,142,201,71,240,251,11,240
	.byte 173,65,236,173,212,179,103,212,162,95,253,162,175,69,234,175
	.byte 156,35,191,156,164,83,247,164,114,228,150,114,192,155,91,192
	.byte 183,117,194,183,253,225,28,253,147,61,174,147,38,76,106,38
	.byte 54,108,90,54,63,126,65,63,247,245,2,247,204,131,79,204
	.byte 52,104,92,52,165,81,244,165,229,209,52,229,241,249,8,241
	.byte 113,226,147,113,216,171,115,216,49,98,83,49,21,42,63,21
	.byte 4,8,12,4,199,149,82,199,35,70,101,35,195,157,94,195
	.byte 24,48,40,24,150,55,161,150,5,10,15,5,154,47,181,154
	.byte 7,14,9,7,18,36,54,18,128,27,155,128,226,223,61,226
	.byte 235,205,38,235,39,78,105,39,178,127,205,178,117,234,159,117
	.byte 9,18,27,9,131,29,158,131,44,88,116,44,26,52,46,26
	.byte 27,54,45,27,110,220,178,110,90,180,238,90,160,91,251,160
	.byte 82,164,246,82,59,118,77,59,214,183,97,214,179,125,206,179
	.byte 41,82,123,41,227,221,62,227,47,94,113,47,132,19,151,132
	.byte 83,166,245,83,209,185,104,209,0,0,0,0,237,193,44,237
	.byte 32,64,96,32,252,227,31,252,177,121,200,177,91,182,237,91
	.byte 106,212,190,106,203,141,70,203,190,103,217,190,57,114,75,57
	.byte 74,148,222,74,76,152,212,76,88,176,232,88,207,133,74,207
	.byte 208,187,107,208,239,197,42,239,170,79,229,170,251,237,22,251
	.byte 67,134,197,67,77,154,215,77,51,102,85,51,133,17,148,133
	.byte 69,138,207,69,249,233,16,249,2,4,6,2,127,254,129,127
	.byte 80,160,240,80,60,120,68,60,159,37,186,159,168,75,227,168
	.byte 81,162,243,81,163,93,254,163,64,128,192,64,143,5,138,143
	.byte 146,63,173,146,157,33,188,157,56,112,72,56,245,241,4,245
	.byte 188,99,223,188,182,119,193,182,218,175,117,218,33,66,99,33
	.byte 16,32,48,16,255,229,26,255,243,253,14,243,210,191,109,210
	.byte 205,129,76,205,12,24,20,12,19,38,53,19,236,195,47,236
	.byte 95,190,225,95,151,53,162,151,68,136,204,68,23,46,57,23
	.byte 196,147,87,196,167,85,242,167,126,252,130,126,61,122,71,61
	.byte 100,200,172,100,93,186,231,93,25,50,43,25,115,230,149,115
	.byte 96,192,160,96,129,25,152,129,79,158,209,79,220,163,127,220
	.byte 34,68,102,34,42,84,126,42,144,59,171,144,136,11,131,136
	.byte 70,140,202,70,238,199,41,238,184,107,211,184,20,40,60,20
	.byte 222,167,121,222,94,188,226,94,11,22,29,11,219,173,118,219
	.byte 224,219,59,224,50,100,86,50,58,116,78,58,10,20,30,10
	.byte 73,146,219,73,6,12,10,6,36,72,108,36,92,184,228,92
	.byte 194,159,93,194,211,189,110,211,172,67,239,172,98,196,166,98
	.byte 145,57,168,145,149,49,164,149,228,211,55,228,121,242,139,121
	.byte 231,213,50,231,200,139,67,200,55,110,89,55,109,218,183,109
	.byte 141,1,140,141,213,177,100,213,78,156,210,78,169,73,224,169
	.byte 108,216,180,108,86,172,250,86,244,243,7,244,234,207,37,234
	.byte 101,202,175,101,122,244,142,122,174,71,233,174,8,16,24,8
	.byte 186,111,213,186,120,240,136,120,37,74,111,37,46,92,114,46
	.byte 28,56,36,28,166,87,241,166,180,115,199,180,198,151,81,198
	.byte 232,203,35,232,221,161,124,221,116,232,156,116,31,62,33,31
	.byte 75,150,221,75,189,97,220,189,139,13,134,139,138,15,133,138
	.byte 112,224,144,112,62,124,66,62,181,113,196,181,102,204,170,102
	.byte 72,144,216,72,3,6,5,3,246,247,1,246,14,28,18,14
	.byte 97,194,163,97,53,106,95,53,87,174,249,87,185,105,208,185
	.byte 134,23,145,134,193,153,88,193,29,58,39,29,158,39,185,158
	.byte 225,217,56,225,248,235,19,248,152,43,179,152,17,34,51,17
	.byte 105,210,187,105,217,169,112,217,142,7,137,142,148,51,167,148
	.byte 155,45,182,155,30,60,34,30,135,21,146,135,233,201,32,233
	.byte 206,135,73,206,85,170,255,85,40,80,120,40,223,165,122,223
	.byte 140,3,143,140,161,89,248,161,137,9,128,137,13,26,23,13
	.byte 191,101,218,191,230,215,49,230,66,132,198,66,104,208,184,104
	.byte 65,130,195,65,153,41,176,153,45,90,119,45,15,30,17,15
	.byte 176,123,203,176,84,168,252,84,187,109,214,187,22,44,58,22
Te3:
	.size Te3, 1024
	.byte 198,165,99,99,248,132,124,124,238,153,119,119,246,141,123,123
	.byte 255,13,242,242,214,189,107,107,222,177,111,111,145,84,197,197
	.byte 96,80,48,48,2,3,1,1,206,169,103,103,86,125,43,43
	.byte 231,25,254,254,181,98,215,215,77,230,171,171,236,154,118,118
	.byte 143,69,202,202,31,157,130,130,137,64,201,201,250,135,125,125
	.byte 239,21,250,250,178,235,89,89,142,201,71,71,251,11,240,240
	.byte 65,236,173,173,179,103,212,212,95,253,162,162,69,234,175,175
	.byte 35,191,156,156,83,247,164,164,228,150,114,114,155,91,192,192
	.byte 117,194,183,183,225,28,253,253,61,174,147,147,76,106,38,38
	.byte 108,90,54,54,126,65,63,63,245,2,247,247,131,79,204,204
	.byte 104,92,52,52,81,244,165,165,209,52,229,229,249,8,241,241
	.byte 226,147,113,113,171,115,216,216,98,83,49,49,42,63,21,21
	.byte 8,12,4,4,149,82,199,199,70,101,35,35,157,94,195,195
	.byte 48,40,24,24,55,161,150,150,10,15,5,5,47,181,154,154
	.byte 14,9,7,7,36,54,18,18,27,155,128,128,223,61,226,226
	.byte 205,38,235,235,78,105,39,39,127,205,178,178,234,159,117,117
	.byte 18,27,9,9,29,158,131,131,88,116,44,44,52,46,26,26
	.byte 54,45,27,27,220,178,110,110,180,238,90,90,91,251,160,160
	.byte 164,246,82,82,118,77,59,59,183,97,214,214,125,206,179,179
	.byte 82,123,41,41,221,62,227,227,94,113,47,47,19,151,132,132
	.byte 166,245,83,83,185,104,209,209,0,0,0,0,193,44,237,237
	.byte 64,96,32,32,227,31,252,252,121,200,177,177,182,237,91,91
	.byte 212,190,106,106,141,70,203,203,103,217,190,190,114,75,57,57
	.byte 148,222,74,74,152,212,76,76,176,232,88,88,133,74,207,207
	.byte 187,107,208,208,197,42,239,239,79,229,170,170,237,22,251,251
	.byte 134,197,67,67,154,215,77,77,102,85,51,51,17,148,133,133
	.byte 138,207,69,69,233,16,249,249,4,6,2,2,254,129,127,127
	.byte 160,240,80,80,120,68,60,60,37,186,159,159,75,227,168,168
	.byte 162,243,81,81,93,254,163,163,128,192,64,64,5,138,143,143
	.byte 63,173,146,146,33,188,157,157,112,72,56,56,241,4,245,245
	.byte 99,223,188,188,119,193,182,182,175,117,218,218,66,99,33,33
	.byte 32,48,16,16,229,26,255,255,253,14,243,243,191,109,210,210
	.byte 129,76,205,205,24,20,12,12,38,53,19,19,195,47,236,236
	.byte 190,225,95,95,53,162,151,151,136,204,68,68,46,57,23,23
	.byte 147,87,196,196,85,242,167,167,252,130,126,126,122,71,61,61
	.byte 200,172,100,100,186,231,93,93,50,43,25,25,230,149,115,115
	.byte 192,160,96,96,25,152,129,129,158,209,79,79,163,127,220,220
	.byte 68,102,34,34,84,126,42,42,59,171,144,144,11,131,136,136
	.byte 140,202,70,70,199,41,238,238,107,211,184,184,40,60,20,20
	.byte 167,121,222,222,188,226,94,94,22,29,11,11,173,118,219,219
	.byte 219,59,224,224,100,86,50,50,116,78,58,58,20,30,10,10
	.byte 146,219,73,73,12,10,6,6,72,108,36,36,184,228,92,92
	.byte 159,93,194,194,189,110,211,211,67,239,172,172,196,166,98,98
	.byte 57,168,145,145,49,164,149,149,211,55,228,228,242,139,121,121
	.byte 213,50,231,231,139,67,200,200,110,89,55,55,218,183,109,109
	.byte 1,140,141,141,177,100,213,213,156,210,78,78,73,224,169,169
	.byte 216,180,108,108,172,250,86,86,243,7,244,244,207,37,234,234
	.byte 202,175,101,101,244,142,122,122,71,233,174,174,16,24,8,8
	.byte 111,213,186,186,240,136,120,120,74,111,37,37,92,114,46,46
	.byte 56,36,28,28,87,241,166,166,115,199,180,180,151,81,198,198
	.byte 203,35,232,232,161,124,221,221,232,156,116,116,62,33,31,31
	.byte 150,221,75,75,97,220,189,189,13,134,139,139,15,133,138,138
	.byte 224,144,112,112,124,66,62,62,113,196,181,181,204,170,102,102
	.byte 144,216,72,72,6,5,3,3,247,1,246,246,28,18,14,14
	.byte 194,163,97,97,106,95,53,53,174,249,87,87,105,208,185,185
	.byte 23,145,134,134,153,88,193,193,58,39,29,29,39,185,158,158
	.byte 217,56,225,225,235,19,248,248,43,179,152,152,34,51,17,17
	.byte 210,187,105,105,169,112,217,217,7,137,142,142,51,167,148,148
	.byte 45,182,155,155,60,34,30,30,21,146,135,135,201,32,233,233
	.byte 135,73,206,206,170,255,85,85,80,120,40,40,165,122,223,223
	.byte 3,143,140,140,89,248,161,161,9,128,137,137,26,23,13,13
	.byte 101,218,191,191,215,49,230,230,132,198,66,66,208,184,104,104
	.byte 130,195,65,65,41,176,153,153,90,119,45,45,30,17,15,15
	.byte 123,203,176,176,168,252,84,84,109,214,187,187,44,58,22,22
Te0:
	.size Te0, 1024
	.byte 165,99,99,198,132,124,124,248,153,119,119,238,141,123,123,246
	.byte 13,242,242,255,189,107,107,214,177,111,111,222,84,197,197,145
	.byte 80,48,48,96,3,1,1,2,169,103,103,206,125,43,43,86
	.byte 25,254,254,231,98,215,215,181,230,171,171,77,154,118,118,236
	.byte 69,202,202,143,157,130,130,31,64,201,201,137,135,125,125,250
	.byte 21,250,250,239,235,89,89,178,201,71,71,142,11,240,240,251
	.byte 236,173,173,65,103,212,212,179,253,162,162,95,234,175,175,69
	.byte 191,156,156,35,247,164,164,83,150,114,114,228,91,192,192,155
	.byte 194,183,183,117,28,253,253,225,174,147,147,61,106,38,38,76
	.byte 90,54,54,108,65,63,63,126,2,247,247,245,79,204,204,131
	.byte 92,52,52,104,244,165,165,81,52,229,229,209,8,241,241,249
	.byte 147,113,113,226,115,216,216,171,83,49,49,98,63,21,21,42
	.byte 12,4,4,8,82,199,199,149,101,35,35,70,94,195,195,157
	.byte 40,24,24,48,161,150,150,55,15,5,5,10,181,154,154,47
	.byte 9,7,7,14,54,18,18,36,155,128,128,27,61,226,226,223
	.byte 38,235,235,205,105,39,39,78,205,178,178,127,159,117,117,234
	.byte 27,9,9,18,158,131,131,29,116,44,44,88,46,26,26,52
	.byte 45,27,27,54,178,110,110,220,238,90,90,180,251,160,160,91
	.byte 246,82,82,164,77,59,59,118,97,214,214,183,206,179,179,125
	.byte 123,41,41,82,62,227,227,221,113,47,47,94,151,132,132,19
	.byte 245,83,83,166,104,209,209,185,0,0,0,0,44,237,237,193
	.byte 96,32,32,64,31,252,252,227,200,177,177,121,237,91,91,182
	.byte 190,106,106,212,70,203,203,141,217,190,190,103,75,57,57,114
	.byte 222,74,74,148,212,76,76,152,232,88,88,176,74,207,207,133
	.byte 107,208,208,187,42,239,239,197,229,170,170,79,22,251,251,237
	.byte 197,67,67,134,215,77,77,154,85,51,51,102,148,133,133,17
	.byte 207,69,69,138,16,249,249,233,6,2,2,4,129,127,127,254
	.byte 240,80,80,160,68,60,60,120,186,159,159,37,227,168,168,75
	.byte 243,81,81,162,254,163,163,93,192,64,64,128,138,143,143,5
	.byte 173,146,146,63,188,157,157,33,72,56,56,112,4,245,245,241
	.byte 223,188,188,99,193,182,182,119,117,218,218,175,99,33,33,66
	.byte 48,16,16,32,26,255,255,229,14,243,243,253,109,210,210,191
	.byte 76,205,205,129,20,12,12,24,53,19,19,38,47,236,236,195
	.byte 225,95,95,190,162,151,151,53,204,68,68,136,57,23,23,46
	.byte 87,196,196,147,242,167,167,85,130,126,126,252,71,61,61,122
	.byte 172,100,100,200,231,93,93,186,43,25,25,50,149,115,115,230
	.byte 160,96,96,192,152,129,129,25,209,79,79,158,127,220,220,163
	.byte 102,34,34,68,126,42,42,84,171,144,144,59,131,136,136,11
	.byte 202,70,70,140,41,238,238,199,211,184,184,107,60,20,20,40
	.byte 121,222,222,167,226,94,94,188,29,11,11,22,118,219,219,173
	.byte 59,224,224,219,86,50,50,100,78,58,58,116,30,10,10,20
	.byte 219,73,73,146,10,6,6,12,108,36,36,72,228,92,92,184
	.byte 93,194,194,159,110,211,211,189,239,172,172,67,166,98,98,196
	.byte 168,145,145,57,164,149,149,49,55,228,228,211,139,121,121,242
	.byte 50,231,231,213,67,200,200,139,89,55,55,110,183,109,109,218
	.byte 140,141,141,1,100,213,213,177,210,78,78,156,224,169,169,73
	.byte 180,108,108,216,250,86,86,172,7,244,244,243,37,234,234,207
	.byte 175,101,101,202,142,122,122,244,233,174,174,71,24,8,8,16
	.byte 213,186,186,111,136,120,120,240,111,37,37,74,114,46,46,92
	.byte 36,28,28,56,241,166,166,87,199,180,180,115,81,198,198,151
	.byte 35,232,232,203,124,221,221,161,156,116,116,232,33,31,31,62
	.byte 221,75,75,150,220,189,189,97,134,139,139,13,133,138,138,15
	.byte 144,112,112,224,66,62,62,124,196,181,181,113,170,102,102,204
	.byte 216,72,72,144,5,3,3,6,1,246,246,247,18,14,14,28
	.byte 163,97,97,194,95,53,53,106,249,87,87,174,208,185,185,105
	.byte 145,134,134,23,88,193,193,153,39,29,29,58,185,158,158,39
	.byte 56,225,225,217,19,248,248,235,179,152,152,43,51,17,17,34
	.byte 187,105,105,210,112,217,217,169,137,142,142,7,167,148,148,51
	.byte 182,155,155,45,34,30,30,60,146,135,135,21,32,233,233,201
	.byte 73,206,206,135,255,85,85,170,120,40,40,80,122,223,223,165
	.byte 143,140,140,3,248,161,161,89,128,137,137,9,23,13,13,26
	.byte 218,191,191,101,49,230,230,215,198,66,66,132,184,104,104,208
	.byte 195,65,65,130,176,153,153,41,119,45,45,90,17,15,15,30
	.byte 203,176,176,123,252,84,84,168,214,187,187,109,58,22,22,44
Te1:
	.size Te1, 1024
	.byte 99,99,198,165,124,124,248,132,119,119,238,153,123,123,246,141
	.byte 242,242,255,13,107,107,214,189,111,111,222,177,197,197,145,84
	.byte 48,48,96,80,1,1,2,3,103,103,206,169,43,43,86,125
	.byte 254,254,231,25,215,215,181,98,171,171,77,230,118,118,236,154
	.byte 202,202,143,69,130,130,31,157,201,201,137,64,125,125,250,135
	.byte 250,250,239,21,89,89,178,235,71,71,142,201,240,240,251,11
	.byte 173,173,65,236,212,212,179,103,162,162,95,253,175,175,69,234
	.byte 156,156,35,191,164,164,83,247,114,114,228,150,192,192,155,91
	.byte 183,183,117,194,253,253,225,28,147,147,61,174,38,38,76,106
	.byte 54,54,108,90,63,63,126,65,247,247,245,2,204,204,131,79
	.byte 52,52,104,92,165,165,81,244,229,229,209,52,241,241,249,8
	.byte 113,113,226,147,216,216,171,115,49,49,98,83,21,21,42,63
	.byte 4,4,8,12,199,199,149,82,35,35,70,101,195,195,157,94
	.byte 24,24,48,40,150,150,55,161,5,5,10,15,154,154,47,181
	.byte 7,7,14,9,18,18,36,54,128,128,27,155,226,226,223,61
	.byte 235,235,205,38,39,39,78,105,178,178,127,205,117,117,234,159
	.byte 9,9,18,27,131,131,29,158,44,44,88,116,26,26,52,46
	.byte 27,27,54,45,110,110,220,178,90,90,180,238,160,160,91,251
	.byte 82,82,164,246,59,59,118,77,214,214,183,97,179,179,125,206
	.byte 41,41,82,123,227,227,221,62,47,47,94,113,132,132,19,151
	.byte 83,83,166,245,209,209,185,104,0,0,0,0,237,237,193,44
	.byte 32,32,64,96,252,252,227,31,177,177,121,200,91,91,182,237
	.byte 106,106,212,190,203,203,141,70,190,190,103,217,57,57,114,75
	.byte 74,74,148,222,76,76,152,212,88,88,176,232,207,207,133,74
	.byte 208,208,187,107,239,239,197,42,170,170,79,229,251,251,237,22
	.byte 67,67,134,197,77,77,154,215,51,51,102,85,133,133,17,148
	.byte 69,69,138,207,249,249,233,16,2,2,4,6,127,127,254,129
	.byte 80,80,160,240,60,60,120,68,159,159,37,186,168,168,75,227
	.byte 81,81,162,243,163,163,93,254,64,64,128,192,143,143,5,138
	.byte 146,146,63,173,157,157,33,188,56,56,112,72,245,245,241,4
	.byte 188,188,99,223,182,182,119,193,218,218,175,117,33,33,66,99
	.byte 16,16,32,48,255,255,229,26,243,243,253,14,210,210,191,109
	.byte 205,205,129,76,12,12,24,20,19,19,38,53,236,236,195,47
	.byte 95,95,190,225,151,151,53,162,68,68,136,204,23,23,46,57
	.byte 196,196,147,87,167,167,85,242,126,126,252,130,61,61,122,71
	.byte 100,100,200,172,93,93,186,231,25,25,50,43,115,115,230,149
	.byte 96,96,192,160,129,129,25,152,79,79,158,209,220,220,163,127
	.byte 34,34,68,102,42,42,84,126,144,144,59,171,136,136,11,131
	.byte 70,70,140,202,238,238,199,41,184,184,107,211,20,20,40,60
	.byte 222,222,167,121,94,94,188,226,11,11,22,29,219,219,173,118
	.byte 224,224,219,59,50,50,100,86,58,58,116,78,10,10,20,30
	.byte 73,73,146,219,6,6,12,10,36,36,72,108,92,92,184,228
	.byte 194,194,159,93,211,211,189,110,172,172,67,239,98,98,196,166
	.byte 145,145,57,168,149,149,49,164,228,228,211,55,121,121,242,139
	.byte 231,231,213,50,200,200,139,67,55,55,110,89,109,109,218,183
	.byte 141,141,1,140,213,213,177,100,78,78,156,210,169,169,73,224
	.byte 108,108,216,180,86,86,172,250,244,244,243,7,234,234,207,37
	.byte 101,101,202,175,122,122,244,142,174,174,71,233,8,8,16,24
	.byte 186,186,111,213,120,120,240,136,37,37,74,111,46,46,92,114
	.byte 28,28,56,36,166,166,87,241,180,180,115,199,198,198,151,81
	.byte 232,232,203,35,221,221,161,124,116,116,232,156,31,31,62,33
	.byte 75,75,150,221,189,189,97,220,139,139,13,134,138,138,15,133
	.byte 112,112,224,144,62,62,124,66,181,181,113,196,102,102,204,170
	.byte 72,72,144,216,3,3,6,5,246,246,247,1,14,14,28,18
	.byte 97,97,194,163,53,53,106,95,87,87,174,249,185,185,105,208
	.byte 134,134,23,145,193,193,153,88,29,29,58,39,158,158,39,185
	.byte 225,225,217,56,248,248,235,19,152,152,43,179,17,17,34,51
	.byte 105,105,210,187,217,217,169,112,142,142,7,137,148,148,51,167
	.byte 155,155,45,182,30,30,60,34,135,135,21,146,233,233,201,32
	.byte 206,206,135,73,85,85,170,255,40,40,80,120,223,223,165,122
	.byte 140,140,3,143,161,161,89,248,137,137,9,128,13,13,26,23
	.byte 191,191,101,218,230,230,215,49,66,66,132,198,104,104,208,184
	.byte 65,65,130,195,153,153,41,176,45,45,90,119,15,15,30,17
	.byte 176,176,123,203,84,84,168,252,187,187,109,214,22,22,44,58
rcon:
	.size rcon, 40
	.byte 0,0,0,1,0,0,0,2,0,0,0,4,0,0,0,8
	.byte 0,0,0,16,0,0,0,32,0,0,0,64,0,0,0,128
	.byte 0,0,0,27,0,0,0,54
Td0:
	.size Td0, 1024
	.byte 80,167,244,81,83,101,65,126,195,164,23,26,150,94,39,58
	.byte 203,107,171,59,241,69,157,31,171,88,250,172,147,3,227,75
	.byte 85,250,48,32,246,109,118,173,145,118,204,136,37,76,2,245
	.byte 252,215,229,79,215,203,42,197,128,68,53,38,143,163,98,181
	.byte 73,90,177,222,103,27,186,37,152,14,234,69,225,192,254,93
	.byte 2,117,47,195,18,240,76,129,163,151,70,141,198,249,211,107
	.byte 231,95,143,3,149,156,146,21,235,122,109,191,218,89,82,149
	.byte 45,131,190,212,211,33,116,88,41,105,224,73,68,200,201,142
	.byte 106,137,194,117,120,121,142,244,107,62,88,153,221,113,185,39
	.byte 182,79,225,190,23,173,136,240,102,172,32,201,180,58,206,125
	.byte 24,74,223,99,130,49,26,229,96,51,81,151,69,127,83,98
	.byte 224,119,100,177,132,174,107,187,28,160,129,254,148,43,8,249
	.byte 88,104,72,112,25,253,69,143,135,108,222,148,183,248,123,82
	.byte 35,211,115,171,226,2,75,114,87,143,31,227,42,171,85,102
	.byte 7,40,235,178,3,194,181,47,154,123,197,134,165,8,55,211
	.byte 242,135,40,48,178,165,191,35,186,106,3,2,92,130,22,237
	.byte 43,28,207,138,146,180,121,167,240,242,7,243,161,226,105,78
	.byte 205,244,218,101,213,190,5,6,31,98,52,209,138,254,166,196
	.byte 157,83,46,52,160,85,243,162,50,225,138,5,117,235,246,164
	.byte 57,236,131,11,170,239,96,64,6,159,113,94,81,16,110,189
	.byte 249,138,33,62,61,6,221,150,174,5,62,221,70,189,230,77
	.byte 181,141,84,145,5,93,196,113,111,212,6,4,255,21,80,96
	.byte 36,251,152,25,151,233,189,214,204,67,64,137,119,158,217,103
	.byte 189,66,232,176,136,139,137,7,56,91,25,231,219,238,200,121
	.byte 71,10,124,161,233,15,66,124,201,30,132,248,0,0,0,0
	.byte 131,134,128,9,72,237,43,50,172,112,17,30,78,114,90,108
	.byte 251,255,14,253,86,56,133,15,30,213,174,61,39,57,45,54
	.byte 100,217,15,10,33,166,92,104,209,84,91,155,58,46,54,36
	.byte 177,103,10,12,15,231,87,147,210,150,238,180,158,145,155,27
	.byte 79,197,192,128,162,32,220,97,105,75,119,90,22,26,18,28
	.byte 10,186,147,226,229,42,160,192,67,224,34,60,29,23,27,18
	.byte 11,13,9,14,173,199,139,242,185,168,182,45,200,169,30,20
	.byte 133,25,241,87,76,7,117,175,187,221,153,238,253,96,127,163
	.byte 159,38,1,247,188,245,114,92,197,59,102,68,52,126,251,91
	.byte 118,41,67,139,220,198,35,203,104,252,237,182,99,241,228,184
	.byte 202,220,49,215,16,133,99,66,64,34,151,19,32,17,198,132
	.byte 125,36,74,133,248,61,187,210,17,50,249,174,109,161,41,199
	.byte 75,47,158,29,243,48,178,220,236,82,134,13,208,227,193,119
	.byte 108,22,179,43,153,185,112,169,250,72,148,17,34,100,233,71
	.byte 196,140,252,168,26,63,240,160,216,44,125,86,239,144,51,34
	.byte 199,78,73,135,193,209,56,217,254,162,202,140,54,11,212,152
	.byte 207,129,245,166,40,222,122,165,38,142,183,218,164,191,173,63
	.byte 228,157,58,44,13,146,120,80,155,204,95,106,98,70,126,84
	.byte 194,19,141,246,232,184,216,144,94,247,57,46,245,175,195,130
	.byte 190,128,93,159,124,147,208,105,169,45,213,111,179,18,37,207
	.byte 59,153,172,200,167,125,24,16,110,99,156,232,123,187,59,219
	.byte 9,120,38,205,244,24,89,110,1,183,154,236,168,154,79,131
	.byte 101,110,149,230,126,230,255,170,8,207,188,33,230,232,21,239
	.byte 217,155,231,186,206,54,111,74,212,9,159,234,214,124,176,41
	.byte 175,178,164,49,49,35,63,42,48,148,165,198,192,102,162,53
	.byte 55,188,78,116,166,202,130,252,176,208,144,224,21,216,167,51
	.byte 74,152,4,241,247,218,236,65,14,80,205,127,47,246,145,23
	.byte 141,214,77,118,77,176,239,67,84,77,170,204,223,4,150,228
	.byte 227,181,209,158,27,136,106,76,184,31,44,193,127,81,101,70
	.byte 4,234,94,157,93,53,140,1,115,116,135,250,46,65,11,251
	.byte 90,29,103,179,82,210,219,146,51,86,16,233,19,71,214,109
	.byte 140,97,215,154,122,12,161,55,142,20,248,89,137,60,19,235
	.byte 238,39,169,206,53,201,97,183,237,229,28,225,60,177,71,122
	.byte 89,223,210,156,63,115,242,85,121,206,20,24,191,55,199,115
	.byte 234,205,247,83,91,170,253,95,20,111,61,223,134,219,68,120
	.byte 129,243,175,202,62,196,104,185,44,52,36,56,95,64,163,194
	.byte 114,195,29,22,12,37,226,188,139,73,60,40,65,149,13,255
	.byte 113,1,168,57,222,179,12,8,156,228,180,216,144,193,86,100
	.byte 97,132,203,123,112,182,50,213,116,92,108,72,66,87,184,208
Td1:
	.size Td1, 1024
	.byte 167,244,81,80,101,65,126,83,164,23,26,195,94,39,58,150
	.byte 107,171,59,203,69,157,31,241,88,250,172,171,3,227,75,147
	.byte 250,48,32,85,109,118,173,246,118,204,136,145,76,2,245,37
	.byte 215,229,79,252,203,42,197,215,68,53,38,128,163,98,181,143
	.byte 90,177,222,73,27,186,37,103,14,234,69,152,192,254,93,225
	.byte 117,47,195,2,240,76,129,18,151,70,141,163,249,211,107,198
	.byte 95,143,3,231,156,146,21,149,122,109,191,235,89,82,149,218
	.byte 131,190,212,45,33,116,88,211,105,224,73,41,200,201,142,68
	.byte 137,194,117,106,121,142,244,120,62,88,153,107,113,185,39,221
	.byte 79,225,190,182,173,136,240,23,172,32,201,102,58,206,125,180
	.byte 74,223,99,24,49,26,229,130,51,81,151,96,127,83,98,69
	.byte 119,100,177,224,174,107,187,132,160,129,254,28,43,8,249,148
	.byte 104,72,112,88,253,69,143,25,108,222,148,135,248,123,82,183
	.byte 211,115,171,35,2,75,114,226,143,31,227,87,171,85,102,42
	.byte 40,235,178,7,194,181,47,3,123,197,134,154,8,55,211,165
	.byte 135,40,48,242,165,191,35,178,106,3,2,186,130,22,237,92
	.byte 28,207,138,43,180,121,167,146,242,7,243,240,226,105,78,161
	.byte 244,218,101,205,190,5,6,213,98,52,209,31,254,166,196,138
	.byte 83,46,52,157,85,243,162,160,225,138,5,50,235,246,164,117
	.byte 236,131,11,57,239,96,64,170,159,113,94,6,16,110,189,81
	.byte 138,33,62,249,6,221,150,61,5,62,221,174,189,230,77,70
	.byte 141,84,145,181,93,196,113,5,212,6,4,111,21,80,96,255
	.byte 251,152,25,36,233,189,214,151,67,64,137,204,158,217,103,119
	.byte 66,232,176,189,139,137,7,136,91,25,231,56,238,200,121,219
	.byte 10,124,161,71,15,66,124,233,30,132,248,201,0,0,0,0
	.byte 134,128,9,131,237,43,50,72,112,17,30,172,114,90,108,78
	.byte 255,14,253,251,56,133,15,86,213,174,61,30,57,45,54,39
	.byte 217,15,10,100,166,92,104,33,84,91,155,209,46,54,36,58
	.byte 103,10,12,177,231,87,147,15,150,238,180,210,145,155,27,158
	.byte 197,192,128,79,32,220,97,162,75,119,90,105,26,18,28,22
	.byte 186,147,226,10,42,160,192,229,224,34,60,67,23,27,18,29
	.byte 13,9,14,11,199,139,242,173,168,182,45,185,169,30,20,200
	.byte 25,241,87,133,7,117,175,76,221,153,238,187,96,127,163,253
	.byte 38,1,247,159,245,114,92,188,59,102,68,197,126,251,91,52
	.byte 41,67,139,118,198,35,203,220,252,237,182,104,241,228,184,99
	.byte 220,49,215,202,133,99,66,16,34,151,19,64,17,198,132,32
	.byte 36,74,133,125,61,187,210,248,50,249,174,17,161,41,199,109
	.byte 47,158,29,75,48,178,220,243,82,134,13,236,227,193,119,208
	.byte 22,179,43,108,185,112,169,153,72,148,17,250,100,233,71,34
	.byte 140,252,168,196,63,240,160,26,44,125,86,216,144,51,34,239
	.byte 78,73,135,199,209,56,217,193,162,202,140,254,11,212,152,54
	.byte 129,245,166,207,222,122,165,40,142,183,218,38,191,173,63,164
	.byte 157,58,44,228,146,120,80,13,204,95,106,155,70,126,84,98
	.byte 19,141,246,194,184,216,144,232,247,57,46,94,175,195,130,245
	.byte 128,93,159,190,147,208,105,124,45,213,111,169,18,37,207,179
	.byte 153,172,200,59,125,24,16,167,99,156,232,110,187,59,219,123
	.byte 120,38,205,9,24,89,110,244,183,154,236,1,154,79,131,168
	.byte 110,149,230,101,230,255,170,126,207,188,33,8,232,21,239,230
	.byte 155,231,186,217,54,111,74,206,9,159,234,212,124,176,41,214
	.byte 178,164,49,175,35,63,42,49,148,165,198,48,102,162,53,192
	.byte 188,78,116,55,202,130,252,166,208,144,224,176,216,167,51,21
	.byte 152,4,241,74,218,236,65,247,80,205,127,14,246,145,23,47
	.byte 214,77,118,141,176,239,67,77,77,170,204,84,4,150,228,223
	.byte 181,209,158,227,136,106,76,27,31,44,193,184,81,101,70,127
	.byte 234,94,157,4,53,140,1,93,116,135,250,115,65,11,251,46
	.byte 29,103,179,90,210,219,146,82,86,16,233,51,71,214,109,19
	.byte 97,215,154,140,12,161,55,122,20,248,89,142,60,19,235,137
	.byte 39,169,206,238,201,97,183,53,229,28,225,237,177,71,122,60
	.byte 223,210,156,89,115,242,85,63,206,20,24,121,55,199,115,191
	.byte 205,247,83,234,170,253,95,91,111,61,223,20,219,68,120,134
	.byte 243,175,202,129,196,104,185,62,52,36,56,44,64,163,194,95
	.byte 195,29,22,114,37,226,188,12,73,60,40,139,149,13,255,65
	.byte 1,168,57,113,179,12,8,222,228,180,216,156,193,86,100,144
	.byte 132,203,123,97,182,50,213,112,92,108,72,116,87,184,208,66
Td2:
	.size Td2, 1024
	.byte 244,81,80,167,65,126,83,101,23,26,195,164,39,58,150,94
	.byte 171,59,203,107,157,31,241,69,250,172,171,88,227,75,147,3
	.byte 48,32,85,250,118,173,246,109,204,136,145,118,2,245,37,76
	.byte 229,79,252,215,42,197,215,203,53,38,128,68,98,181,143,163
	.byte 177,222,73,90,186,37,103,27,234,69,152,14,254,93,225,192
	.byte 47,195,2,117,76,129,18,240,70,141,163,151,211,107,198,249
	.byte 143,3,231,95,146,21,149,156,109,191,235,122,82,149,218,89
	.byte 190,212,45,131,116,88,211,33,224,73,41,105,201,142,68,200
	.byte 194,117,106,137,142,244,120,121,88,153,107,62,185,39,221,113
	.byte 225,190,182,79,136,240,23,173,32,201,102,172,206,125,180,58
	.byte 223,99,24,74,26,229,130,49,81,151,96,51,83,98,69,127
	.byte 100,177,224,119,107,187,132,174,129,254,28,160,8,249,148,43
	.byte 72,112,88,104,69,143,25,253,222,148,135,108,123,82,183,248
	.byte 115,171,35,211,75,114,226,2,31,227,87,143,85,102,42,171
	.byte 235,178,7,40,181,47,3,194,197,134,154,123,55,211,165,8
	.byte 40,48,242,135,191,35,178,165,3,2,186,106,22,237,92,130
	.byte 207,138,43,28,121,167,146,180,7,243,240,242,105,78,161,226
	.byte 218,101,205,244,5,6,213,190,52,209,31,98,166,196,138,254
	.byte 46,52,157,83,243,162,160,85,138,5,50,225,246,164,117,235
	.byte 131,11,57,236,96,64,170,239,113,94,6,159,110,189,81,16
	.byte 33,62,249,138,221,150,61,6,62,221,174,5,230,77,70,189
	.byte 84,145,181,141,196,113,5,93,6,4,111,212,80,96,255,21
	.byte 152,25,36,251,189,214,151,233,64,137,204,67,217,103,119,158
	.byte 232,176,189,66,137,7,136,139,25,231,56,91,200,121,219,238
	.byte 124,161,71,10,66,124,233,15,132,248,201,30,0,0,0,0
	.byte 128,9,131,134,43,50,72,237,17,30,172,112,90,108,78,114
	.byte 14,253,251,255,133,15,86,56,174,61,30,213,45,54,39,57
	.byte 15,10,100,217,92,104,33,166,91,155,209,84,54,36,58,46
	.byte 10,12,177,103,87,147,15,231,238,180,210,150,155,27,158,145
	.byte 192,128,79,197,220,97,162,32,119,90,105,75,18,28,22,26
	.byte 147,226,10,186,160,192,229,42,34,60,67,224,27,18,29,23
	.byte 9,14,11,13,139,242,173,199,182,45,185,168,30,20,200,169
	.byte 241,87,133,25,117,175,76,7,153,238,187,221,127,163,253,96
	.byte 1,247,159,38,114,92,188,245,102,68,197,59,251,91,52,126
	.byte 67,139,118,41,35,203,220,198,237,182,104,252,228,184,99,241
	.byte 49,215,202,220,99,66,16,133,151,19,64,34,198,132,32,17
	.byte 74,133,125,36,187,210,248,61,249,174,17,50,41,199,109,161
	.byte 158,29,75,47,178,220,243,48,134,13,236,82,193,119,208,227
	.byte 179,43,108,22,112,169,153,185,148,17,250,72,233,71,34,100
	.byte 252,168,196,140,240,160,26,63,125,86,216,44,51,34,239,144
	.byte 73,135,199,78,56,217,193,209,202,140,254,162,212,152,54,11
	.byte 245,166,207,129,122,165,40,222,183,218,38,142,173,63,164,191
	.byte 58,44,228,157,120,80,13,146,95,106,155,204,126,84,98,70
	.byte 141,246,194,19,216,144,232,184,57,46,94,247,195,130,245,175
	.byte 93,159,190,128,208,105,124,147,213,111,169,45,37,207,179,18
	.byte 172,200,59,153,24,16,167,125,156,232,110,99,59,219,123,187
	.byte 38,205,9,120,89,110,244,24,154,236,1,183,79,131,168,154
	.byte 149,230,101,110,255,170,126,230,188,33,8,207,21,239,230,232
	.byte 231,186,217,155,111,74,206,54,159,234,212,9,176,41,214,124
	.byte 164,49,175,178,63,42,49,35,165,198,48,148,162,53,192,102
	.byte 78,116,55,188,130,252,166,202,144,224,176,208,167,51,21,216
	.byte 4,241,74,152,236,65,247,218,205,127,14,80,145,23,47,246
	.byte 77,118,141,214,239,67,77,176,170,204,84,77,150,228,223,4
	.byte 209,158,227,181,106,76,27,136,44,193,184,31,101,70,127,81
	.byte 94,157,4,234,140,1,93,53,135,250,115,116,11,251,46,65
	.byte 103,179,90,29,219,146,82,210,16,233,51,86,214,109,19,71
	.byte 215,154,140,97,161,55,122,12,248,89,142,20,19,235,137,60
	.byte 169,206,238,39,97,183,53,201,28,225,237,229,71,122,60,177
	.byte 210,156,89,223,242,85,63,115,20,24,121,206,199,115,191,55
	.byte 247,83,234,205,253,95,91,170,61,223,20,111,68,120,134,219
	.byte 175,202,129,243,104,185,62,196,36,56,44,52,163,194,95,64
	.byte 29,22,114,195,226,188,12,37,60,40,139,73,13,255,65,149
	.byte 168,57,113,1,12,8,222,179,180,216,156,228,86,100,144,193
	.byte 203,123,97,132,50,213,112,182,108,72,116,92,184,208,66,87
Td3:
	.size Td3, 1024
	.byte 81,80,167,244,126,83,101,65,26,195,164,23,58,150,94,39
	.byte 59,203,107,171,31,241,69,157,172,171,88,250,75,147,3,227
	.byte 32,85,250,48,173,246,109,118,136,145,118,204,245,37,76,2
	.byte 79,252,215,229,197,215,203,42,38,128,68,53,181,143,163,98
	.byte 222,73,90,177,37,103,27,186,69,152,14,234,93,225,192,254
	.byte 195,2,117,47,129,18,240,76,141,163,151,70,107,198,249,211
	.byte 3,231,95,143,21,149,156,146,191,235,122,109,149,218,89,82
	.byte 212,45,131,190,88,211,33,116,73,41,105,224,142,68,200,201
	.byte 117,106,137,194,244,120,121,142,153,107,62,88,39,221,113,185
	.byte 190,182,79,225,240,23,173,136,201,102,172,32,125,180,58,206
	.byte 99,24,74,223,229,130,49,26,151,96,51,81,98,69,127,83
	.byte 177,224,119,100,187,132,174,107,254,28,160,129,249,148,43,8
	.byte 112,88,104,72,143,25,253,69,148,135,108,222,82,183,248,123
	.byte 171,35,211,115,114,226,2,75,227,87,143,31,102,42,171,85
	.byte 178,7,40,235,47,3,194,181,134,154,123,197,211,165,8,55
	.byte 48,242,135,40,35,178,165,191,2,186,106,3,237,92,130,22
	.byte 138,43,28,207,167,146,180,121,243,240,242,7,78,161,226,105
	.byte 101,205,244,218,6,213,190,5,209,31,98,52,196,138,254,166
	.byte 52,157,83,46,162,160,85,243,5,50,225,138,164,117,235,246
	.byte 11,57,236,131,64,170,239,96,94,6,159,113,189,81,16,110
	.byte 62,249,138,33,150,61,6,221,221,174,5,62,77,70,189,230
	.byte 145,181,141,84,113,5,93,196,4,111,212,6,96,255,21,80
	.byte 25,36,251,152,214,151,233,189,137,204,67,64,103,119,158,217
	.byte 176,189,66,232,7,136,139,137,231,56,91,25,121,219,238,200
	.byte 161,71,10,124,124,233,15,66,248,201,30,132,0,0,0,0
	.byte 9,131,134,128,50,72,237,43,30,172,112,17,108,78,114,90
	.byte 253,251,255,14,15,86,56,133,61,30,213,174,54,39,57,45
	.byte 10,100,217,15,104,33,166,92,155,209,84,91,36,58,46,54
	.byte 12,177,103,10,147,15,231,87,180,210,150,238,27,158,145,155
	.byte 128,79,197,192,97,162,32,220,90,105,75,119,28,22,26,18
	.byte 226,10,186,147,192,229,42,160,60,67,224,34,18,29,23,27
	.byte 14,11,13,9,242,173,199,139,45,185,168,182,20,200,169,30
	.byte 87,133,25,241,175,76,7,117,238,187,221,153,163,253,96,127
	.byte 247,159,38,1,92,188,245,114,68,197,59,102,91,52,126,251
	.byte 139,118,41,67,203,220,198,35,182,104,252,237,184,99,241,228
	.byte 215,202,220,49,66,16,133,99,19,64,34,151,132,32,17,198
	.byte 133,125,36,74,210,248,61,187,174,17,50,249,199,109,161,41
	.byte 29,75,47,158,220,243,48,178,13,236,82,134,119,208,227,193
	.byte 43,108,22,179,169,153,185,112,17,250,72,148,71,34,100,233
	.byte 168,196,140,252,160,26,63,240,86,216,44,125,34,239,144,51
	.byte 135,199,78,73,217,193,209,56,140,254,162,202,152,54,11,212
	.byte 166,207,129,245,165,40,222,122,218,38,142,183,63,164,191,173
	.byte 44,228,157,58,80,13,146,120,106,155,204,95,84,98,70,126
	.byte 246,194,19,141,144,232,184,216,46,94,247,57,130,245,175,195
	.byte 159,190,128,93,105,124,147,208,111,169,45,213,207,179,18,37
	.byte 200,59,153,172,16,167,125,24,232,110,99,156,219,123,187,59
	.byte 205,9,120,38,110,244,24,89,236,1,183,154,131,168,154,79
	.byte 230,101,110,149,170,126,230,255,33,8,207,188,239,230,232,21
	.byte 186,217,155,231,74,206,54,111,234,212,9,159,41,214,124,176
	.byte 49,175,178,164,42,49,35,63,198,48,148,165,53,192,102,162
	.byte 116,55,188,78,252,166,202,130,224,176,208,144,51,21,216,167
	.byte 241,74,152,4,65,247,218,236,127,14,80,205,23,47,246,145
	.byte 118,141,214,77,67,77,176,239,204,84,77,170,228,223,4,150
	.byte 158,227,181,209,76,27,136,106,193,184,31,44,70,127,81,101
	.byte 157,4,234,94,1,93,53,140,250,115,116,135,251,46,65,11
	.byte 179,90,29,103,146,82,210,219,233,51,86,16,109,19,71,214
	.byte 154,140,97,215,55,122,12,161,89,142,20,248,235,137,60,19
	.byte 206,238,39,169,183,53,201,97,225,237,229,28,122,60,177,71
	.byte 156,89,223,210,85,63,115,242,24,121,206,20,115,191,55,199
	.byte 83,234,205,247,95,91,170,253,223,20,111,61,120,134,219,68
	.byte 202,129,243,175,185,62,196,104,56,44,52,36,194,95,64,163
	.byte 22,114,195,29,188,12,37,226,40,139,73,60,255,65,149,13
	.byte 57,113,1,168,8,222,179,12,216,156,228,180,100,144,193,86
	.byte 123,97,132,203,213,112,182,50,72,116,92,108,208,66,87,184
Td4:
	.size Td4, 256
	.byte 82,9,106,213,48,54,165,56,191,64,163,158,129,243,215,251
	.byte 124,227,57,130,155,47,255,135,52,142,67,68,196,222,233,203
	.byte 84,123,148,50,166,194,35,61,238,76,149,11,66,250,195,78
	.byte 8,46,161,102,40,217,36,178,118,91,162,73,109,139,209,37
	.byte 114,248,246,100,134,104,152,22,212,164,92,204,93,101,182,146
	.byte 108,112,72,80,253,237,185,218,94,21,70,87,167,141,157,132
	.byte 144,216,171,0,140,188,211,10,247,228,88,5,184,179,69,6
	.byte 208,44,30,143,202,63,15,2,193,175,189,3,1,19,138,107
	.byte 58,145,17,65,79,103,220,234,151,242,207,206,240,180,230,115
	.byte 150,172,116,34,231,173,53,133,226,249,55,232,28,117,223,110
	.byte 71,241,26,113,29,41,197,137,111,183,98,14,170,24,190,27
	.byte 252,86,62,75,198,210,121,32,154,219,192,254,120,205,90,244
	.byte 31,221,168,51,136,7,199,49,177,18,16,89,39,128,236,95
	.byte 96,81,127,169,25,181,74,13,45,229,122,159,147,201,156,239
	.byte 160,224,59,77,174,42,245,176,200,235,187,60,131,83,153,97
	.byte 23,43,4,126,186,119,214,38,225,105,20,99,85,33,12,125
// ---- cbc128.S, for CRYPTO_cbc128_decrypt, CRYPTO_cbc128_encrypt
	.text
	.text
CRYPTO_cbc128_encrypt:
stp	x29, x30, [sp, #-0x60]!
str	x27, [sp, #0x10]
mov	x29, sp
stp	x26, x25, [sp, #0x20]
stp	x24, x23, [sp, #0x30]
stp	x22, x21, [sp, #0x40]
stp	x20, x19, [sp, #0x50]
cbz	x2, Lcbc128__1d4
mov	x21, x5
mov	x19, x4
mov	x22, x3
mov	x20, x1
mov	x23, x0
cmp	x2, #0x10
b.lo	Lcbc128__c0
mov	x25, xzr
mov	x8, x19
mov	x27, x20
mov	x26, x2
mov	x24, x2
Lcbc128__50:
add	x9, x23, x25
ldr	x11, [x8]
add	x0, x20, x25
ldr	x10, [x9]
mov	x1, x0
mov	x2, x22
eor	x10, x11, x10
str	x10, [x0]
ldr	x9, [x9, #0x8]
ldr	x8, [x8, #0x8]
eor	x8, x8, x9
str	x8, [x0, #0x8]
blr	x21
sub	x24, x24, #0x10
add	x9, x27, #0x10
mov	x8, x27
cmp	x24, #0xf
add	x25, x25, #0x10
mov	x27, x9
b.hi	Lcbc128__50
add	x20, x20, x25
cmp	x26, x25
sub	x8, x20, #0x10
b.ne	Lcbc128__d4
mov	x20, x8
cmp	x19, x20
b.ne	Lcbc128__1cc
b	Lcbc128__1d4
Lcbc128__c0:
mov	x8, x19
mov	x24, x2
cmp	x24, #0x1f
b.hi	Lcbc128__e0
b	Lcbc128__128
Lcbc128__d4:
add	x23, x23, x25
cmp	x24, #0x1f
b.ls	Lcbc128__128
Lcbc128__e0:
sub	x9, x20, x23
cmp	x9, #0x20
b.lo	Lcbc128__128
sub	x9, x20, x8
cmp	x9, #0x20
b.lo	Lcbc128__128
add	x9, x23, #0x10
add	x8, x8, #0x10
add	x10, x20, #0x10
Lcbc128__104:
ldp	q0, q3, [x8, #-0x10]
add	x8, x8, #0x20
ldp	q1, q2, [x9, #-0x10]
add	x9, x9, #0x20
eor	v0.16b, v0.16b, v1.16b
eor	v1.16b, v3.16b, v2.16b
stp	q0, q1, [x10, #-0x10]
add	x10, x10, #0x20
b	Lcbc128__104
Lcbc128__128:
mov	x9, xzr
Lcbc128__12c:
ldrb	w10, [x23, x9]
ldrb	w11, [x8, x9]
eor	w10, w11, w10
strb	w10, [x20, x9]
add	x9, x9, #0x1
cmp	x24, x9
b.ne	Lcbc128__12c
sub	x9, x9, #0x1
cmp	x9, #0xe
b.hi	Lcbc128__1b4
cmp	x24, #0x8
b.hi	Lcbc128__1a0
sub	x9, x20, x8
cmp	x9, #0x1f
b.ls	Lcbc128__1a0
mov	w9, #0x10
ldr	d0, [x8, x24]
sub	x9, x9, x24
str	d0, [x20, x24]
and	x10, x9, #0x18
cmp	x10, #0x8
add	x11, x24, x10
b.eq	Lcbc128__194
add	x12, x24, #0x8
ldr	d0, [x8, x12]
str	d0, [x20, x12]
Lcbc128__194:
cmp	x9, x10
mov	x24, x11
b.eq	Lcbc128__1b4
Lcbc128__1a0:
ldrb	w9, [x8, x24]
strb	w9, [x20, x24]
add	x24, x24, #0x1
cmp	x24, #0x10
b.ne	Lcbc128__1a0
Lcbc128__1b4:
mov	x0, x20
mov	x1, x20
mov	x2, x22
blr	x21
cmp	x19, x20
b.eq	Lcbc128__1d4
Lcbc128__1cc:
ldr	q0, [x20]
str	q0, [x19]
Lcbc128__1d4:
ldp	x20, x19, [sp, #0x50]
ldr	x27, [sp, #0x10]
ldp	x22, x21, [sp, #0x40]
ldp	x24, x23, [sp, #0x30]
ldp	x26, x25, [sp, #0x20]
ldp	x29, x30, [sp], #0x60
ret
CRYPTO_cbc128_decrypt:
cbz	x2, Lcbc128__508
sub	sp, sp, #0x60
stp	x24, x23, [sp, #0x30]
mov	x23, x5
mov	x24, x3
stp	x22, x21, [sp, #0x40]
mov	x22, x1
mov	x21, x0
stp	x20, x19, [sp, #0x50]
mov	x19, x4
mov	x20, x2
cmp	x0, x1
stp	x29, x30, [sp, #0x10]
add	x29, sp, #0x10
str	x25, [sp, #0x20]
b.eq	Lcbc128__29c
cmp	x20, #0x10
b.lo	Lcbc128__2f8
sub	x25, x21, #0x10
mov	x21, x19
Lcbc128__240:
add	x25, x25, #0x10
mov	x1, x22
mov	x2, x24
mov	x0, x25
blr	x23
ldp	x9, x10, [x22]
sub	x20, x20, #0x10
ldr	x8, [x21]
cmp	x20, #0xf
eor	x8, x9, x8
str	x8, [x22]
ldr	x8, [x21, #0x8]
mov	x21, x25
eor	x8, x10, x8
str	x8, [x22, #0x8]
add	x22, x22, #0x10
b.hi	Lcbc128__240
cmp	x25, x19
add	x21, x25, #0x10
b.eq	Lcbc128__2f4
ldr	q0, [x25]
str	q0, [x19]
b	Lcbc128__2f4
Lcbc128__29c:
cmp	x20, #0x10
b.lo	Lcbc128__2f8
Lcbc128__2a4:
mov	x1, sp
mov	x0, x21
mov	x2, x24
blr	x23
ldp	x9, x10, [sp]
sub	x20, x20, #0x10
ldr	x8, [x19]
cmp	x20, #0xf
eor	x8, x8, x9
ldr	x9, [x21]
str	x8, [x22]
ldr	x8, [x19, #0x8]
str	x9, [x19]
ldr	x9, [x21, #0x8]
add	x21, x21, #0x10
eor	x8, x8, x10
str	x8, [x22, #0x8]
add	x22, x22, #0x10
str	x9, [x19, #0x8]
b.hi	Lcbc128__2a4
Lcbc128__2f4:
cbz	x20, Lcbc128__4f0
Lcbc128__2f8:
mov	x1, sp
mov	x0, x21
mov	x2, x24
mov	x24, sp
blr	x23
mov	w8, #0x11
cmp	x20, #0x20
sub	x8, x8, x20
b.hs	Lcbc128__3a0
mov	x9, xzr
Lcbc128__320:
mov	x10, xzr
sub	x11, x9, x20
add	x12, x22, x9
add	x13, x19, x9
add	x14, x24, x9
add	x15, x21, x9
Lcbc128__338:
ldrb	w16, [x14, x10]
ldrb	w17, [x13, x10]
ldrb	w18, [x15, x10]
eor	w16, w17, w16
strb	w16, [x12, x10]
strb	w18, [x13, x10]
add	x10, x10, #0x1
cmn	x11, x10
b.ne	Lcbc128__338
add	x8, x8, x10
add	x9, x9, x10
Lcbc128__364:
sub	x9, x9, #0x1
sub	x8, x8, #0x1
cmp	x9, #0xe
b.hi	Lcbc128__4f0
mov	w9, #0x10
sub	x9, x9, x20
cmp	x9, #0x8
b.lo	Lcbc128__4d4
sub	x10, x19, x21
cmp	x10, #0x1f
b.ls	Lcbc128__4d4
cmp	x9, #0x20
b.hs	Lcbc128__460
mov	x10, xzr
b	Lcbc128__49c
Lcbc128__3a0:
add	x9, x21, x20
add	x14, x22, x20
add	x12, x24, x20
cmp	x22, x9
add	x15, x19, x20
ccmp	x21, x14, #0x2, lo
cset	w10, lo
cmp	x22, x12
ccmp	x24, x14, #0x2, lo
cset	w11, lo
cmp	x19, x9
mov	x9, xzr
ccmp	x21, x15, #0x2, lo
cset	w13, lo
cmp	x19, x12
ccmp	x24, x15, #0x2, lo
cset	w12, lo
cmp	x19, x14
ccmp	x22, x15, #0x2, lo
b.lo	Lcbc128__320
tbnz	w10, #0x0, Lcbc128__320
tbnz	w11, #0x0, Lcbc128__320
tbnz	w13, #0x0, Lcbc128__320
tbnz	w12, #0x0, Lcbc128__320
and	x9, x20, #0xffffffffffffffe0
mov	x11, sp
add	x10, x21, #0x10
orr	x8, x8, x9
add	x11, x11, #0x10
add	x12, x22, #0x10
add	x13, x19, #0x10
mov	x14, x9
Lcbc128__420:
ldp	q0, q3, [x13, #-0x10]
subs	x14, x14, #0x20
ldp	q1, q2, [x11, #-0x10]
add	x11, x11, #0x20
ldp	q4, q5, [x10, #-0x10]
add	x10, x10, #0x20
eor	v0.16b, v0.16b, v1.16b
eor	v1.16b, v3.16b, v2.16b
stp	q4, q5, [x13, #-0x10]
add	x13, x13, #0x20
stp	q0, q1, [x12, #-0x10]
add	x12, x12, #0x20
b.ne	Lcbc128__420
cmp	x20, x9
b.ne	Lcbc128__320
b	Lcbc128__364
Lcbc128__460:
and	x10, x9, #0xffffffffffffffe0
add	x12, x20, #0x10
add	x11, x21, x12
add	x12, x19, x12
mov	x13, x10
Lcbc128__474:
ldp	q0, q1, [x11, #-0x10]
subs	x13, x13, #0x20
add	x11, x11, #0x20
stp	q0, q1, [x12, #-0x10]
add	x12, x12, #0x20
b.ne	Lcbc128__474
cmp	x9, x10
b.eq	Lcbc128__4f0
tst	x9, #0x18
b.eq	Lcbc128__4d0
Lcbc128__49c:
and	x11, x9, #0xfffffffffffffff8
add	x13, x20, x10
add	x20, x20, x11
sub	x10, x10, x11
add	x12, x21, x13
add	x13, x19, x13
Lcbc128__4b4:
ldr	d0, [x12], #0x8
adds	x10, x10, #0x8
str	d0, [x13], #0x8
b.ne	Lcbc128__4b4
cmp	x9, x11
b.ne	Lcbc128__4d4
b	Lcbc128__4f0
Lcbc128__4d0:
add	x20, x20, x10
Lcbc128__4d4:
sub	x8, x8, x20
add	x9, x19, x20
add	x10, x21, x20
Lcbc128__4e0:
ldrb	w11, [x10], #0x1
subs	x8, x8, #0x1
strb	w11, [x9], #0x1
b.ne	Lcbc128__4e0
Lcbc128__4f0:
ldp	x20, x19, [sp, #0x50]
ldr	x25, [sp, #0x20]
ldp	x22, x21, [sp, #0x40]
ldp	x24, x23, [sp, #0x30]
ldp	x29, x30, [sp, #0x10]
add	sp, sp, #0x60
Lcbc128__508:
ret
