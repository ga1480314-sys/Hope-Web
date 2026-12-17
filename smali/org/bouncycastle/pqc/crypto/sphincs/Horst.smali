###### Class org.bouncycastle.pqc.crypto.sphincs.Horst (org.bouncycastle.pqc.crypto.sphincs.Horst)
.class Lorg/bouncycastle/pqc/crypto/sphincs/Horst;
.super Ljava/lang/Object;


# static fields
.field static final HORST_K:I = 0x20

.field static final HORST_LOGT:I = 0x10

.field static final HORST_SIGBYTES:I = 0x3400

.field static final HORST_SKBYTES:I = 0x20

.field static final HORST_T:I = 0x10000

.field static final N_MASKS:I = 0x20


# direct methods
.method constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static expand_seed([B[B)V
    .registers 8

    const/4 v1, 0x0

    const-wide/32 v2, 0x200000

    const/4 v5, 0x0

    move-object v0, p0

    move-object v4, p1

    invoke-static/range {v0 .. v5}, Lorg/bouncycastle/pqc/crypto/sphincs/Seed;->prg([BIJ[BI)V

    return-void
.end method

.method static horst_sign(Lorg/bouncycastle/pqc/crypto/sphincs/HashFunctions;[BI[B[B[B[B)I
    .registers 28

    const/high16 v0, 0x200000

    new-array v0, v0, [B

    const v1, 0x3fffe0

    new-array v1, v1, [B

    move-object/from16 v2, p4

    invoke-static {v0, v2}, Lorg/bouncycastle/pqc/crypto/sphincs/Horst;->expand_seed([B[B)V

    const/4 v9, 0x0

    move v2, v9

    :goto_10
    const/high16 v3, 0x10000

    const v10, 0xffff

    const/16 v11, 0x20

    if-ge v2, v3, :cond_25

    add-int/2addr v10, v2

    mul-int/2addr v10, v11

    mul-int/lit8 v3, v2, 0x20

    move-object/from16 v12, p0

    invoke-virtual {v12, v1, v10, v0, v3}, Lorg/bouncycastle/pqc/crypto/sphincs/HashFunctions;->hash_n_n([BI[BI)I

    add-int/lit8 v2, v2, 0x1

    goto :goto_10

    :cond_25
    move-object/from16 v12, p0

    move v13, v9

    :goto_28
    const/16 v2, 0x10

    const/4 v3, 0x1

    if-ge v13, v2, :cond_6d

    rsub-int/lit8 v2, v13, 0x10

    shl-int v4, v3, v2

    sub-int/2addr v4, v3

    int-to-long v14, v4

    sub-int/2addr v2, v3

    shl-int v8, v3, v2

    add-int/lit8 v2, v8, -0x1

    int-to-long v6, v2

    move v5, v9

    :goto_3a
    if-ge v5, v8, :cond_6a

    int-to-long v2, v5

    add-long/2addr v2, v6

    const-wide/16 v16, 0x20

    mul-long v2, v2, v16

    long-to-int v4, v2

    mul-int/lit8 v2, v5, 0x2

    int-to-long v2, v2

    add-long/2addr v2, v14

    mul-long v2, v2, v16

    long-to-int v3, v2

    mul-int/lit8 v2, v13, 0x2

    mul-int/lit8 v16, v2, 0x20

    move-object/from16 v2, p0

    move/from16 v17, v3

    move-object v3, v1

    move/from16 v18, v5

    move-object v5, v1

    move-wide/from16 v19, v6

    move/from16 v6, v17

    move-object/from16 v7, p5

    move/from16 v17, v8

    move/from16 v8, v16

    invoke-virtual/range {v2 .. v8}, Lorg/bouncycastle/pqc/crypto/sphincs/HashFunctions;->hash_2n_n_mask([BI[BI[BI)I

    add-int/lit8 v5, v18, 0x1

    move/from16 v8, v17

    move-wide/from16 v6, v19

    goto :goto_3a

    :cond_6a
    add-int/lit8 v13, v13, 0x1

    goto :goto_28

    :cond_6d
    const/16 v2, 0x7e0

    move v4, v2

    move/from16 v2, p2

    :goto_72
    const/16 v5, 0xfe0

    if-ge v4, v5, :cond_80

    add-int/lit8 v5, v2, 0x1

    aget-byte v6, v1, v4

    aput-byte v6, p1, v2

    add-int/lit8 v4, v4, 0x1

    move v2, v5

    goto :goto_72

    :cond_80
    move v4, v9

    :goto_81
    if-ge v4, v11, :cond_ca

    mul-int/lit8 v5, v4, 0x2

    aget-byte v6, p6, v5

    and-int/lit16 v6, v6, 0xff

    add-int/2addr v5, v3

    aget-byte v5, p6, v5

    and-int/lit16 v5, v5, 0xff

    shl-int/lit8 v5, v5, 0x8

    add-int/2addr v6, v5

    move v5, v9

    :goto_92
    if-ge v5, v11, :cond_a1

    add-int/lit8 v7, v2, 0x1

    mul-int/lit8 v8, v6, 0x20

    add-int/2addr v8, v5

    aget-byte v8, v0, v8

    aput-byte v8, p1, v2

    add-int/lit8 v5, v5, 0x1

    move v2, v7

    goto :goto_92

    :cond_a1
    add-int/2addr v6, v10

    move v5, v9

    :goto_a3
    const/16 v7, 0xa

    if-ge v5, v7, :cond_c7

    and-int/lit8 v7, v6, 0x1

    if-eqz v7, :cond_ae

    add-int/lit8 v6, v6, 0x1

    goto :goto_b0

    :cond_ae
    add-int/lit8 v6, v6, -0x1

    :goto_b0
    move v7, v9

    :goto_b1
    if-ge v7, v11, :cond_c0

    add-int/lit8 v8, v2, 0x1

    mul-int/lit8 v12, v6, 0x20

    add-int/2addr v12, v7

    aget-byte v12, v1, v12

    aput-byte v12, p1, v2

    add-int/lit8 v7, v7, 0x1

    move v2, v8

    goto :goto_b1

    :cond_c0
    add-int/lit8 v6, v6, -0x1

    div-int/lit8 v6, v6, 0x2

    add-int/lit8 v5, v5, 0x1

    goto :goto_a3

    :cond_c7
    add-int/lit8 v4, v4, 0x1

    goto :goto_81

    :cond_ca
    :goto_ca
    if-ge v9, v11, :cond_d3

    aget-byte v0, v1, v9

    aput-byte v0, p3, v9

    add-int/lit8 v9, v9, 0x1

    goto :goto_ca

    :cond_d3
    const/16 v0, 0x3400

    return v0
.end method

.method static horst_verify(Lorg/bouncycastle/pqc/crypto/sphincs/HashFunctions;[B[BI[B[B)I
    .registers 25

    move-object/from16 v7, p0

    move-object/from16 v8, p2

    move/from16 v9, p3

    const/16 v0, 0x400

    new-array v10, v0, [B

    add-int/lit16 v0, v9, 0x800

    const/4 v11, 0x0

    move v12, v11

    :goto_e
    const/16 v13, 0x8

    const/4 v14, 0x2

    const/16 v15, 0x20

    if-ge v12, v15, :cond_cc

    mul-int/lit8 v1, v12, 0x2

    aget-byte v2, p5, v1

    and-int/lit16 v2, v2, 0xff

    const/4 v3, 0x1

    add-int/2addr v1, v3

    aget-byte v1, p5, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/2addr v1, v13

    add-int/2addr v2, v1

    and-int/lit8 v1, v2, 0x1

    if-nez v1, :cond_39

    invoke-virtual {v7, v10, v11, v8, v0}, Lorg/bouncycastle/pqc/crypto/sphincs/HashFunctions;->hash_n_n([BI[BI)I

    move v1, v11

    :goto_2b
    if-ge v1, v15, :cond_49

    add-int/lit8 v4, v1, 0x20

    add-int/lit8 v5, v0, 0x20

    add-int/2addr v5, v1

    aget-byte v5, v8, v5

    aput-byte v5, v10, v4

    add-int/lit8 v1, v1, 0x1

    goto :goto_2b

    :cond_39
    invoke-virtual {v7, v10, v15, v8, v0}, Lorg/bouncycastle/pqc/crypto/sphincs/HashFunctions;->hash_n_n([BI[BI)I

    move v1, v11

    :goto_3d
    if-ge v1, v15, :cond_49

    add-int/lit8 v4, v0, 0x20

    add-int/2addr v4, v1

    aget-byte v4, v8, v4

    aput-byte v4, v10, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_3d

    :cond_49
    add-int/lit8 v0, v0, 0x40

    move v13, v0

    move v6, v3

    :goto_4d
    const/16 v0, 0xa

    if-ge v6, v0, :cond_9e

    ushr-int/lit8 v16, v2, 0x1

    and-int/lit8 v0, v16, 0x1

    if-nez v0, :cond_79

    const/4 v2, 0x0

    const/4 v4, 0x0

    add-int/lit8 v0, v6, -0x1

    mul-int/2addr v0, v14

    mul-int/lit8 v17, v0, 0x20

    move-object/from16 v0, p0

    move-object v1, v10

    move-object v3, v10

    move-object/from16 v5, p4

    move/from16 v18, v6

    move/from16 v6, v17

    invoke-virtual/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/sphincs/HashFunctions;->hash_2n_n_mask([BI[BI[BI)I

    move v0, v11

    :goto_6c
    if-ge v0, v15, :cond_97

    add-int/lit8 v1, v0, 0x20

    add-int v2, v13, v0

    aget-byte v2, v8, v2

    aput-byte v2, v10, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_6c

    :cond_79
    move/from16 v18, v6

    const/16 v2, 0x20

    const/4 v4, 0x0

    add-int/lit8 v6, v18, -0x1

    mul-int/2addr v6, v14

    mul-int/2addr v6, v15

    move-object/from16 v0, p0

    move-object v1, v10

    move-object v3, v10

    move-object/from16 v5, p4

    invoke-virtual/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/sphincs/HashFunctions;->hash_2n_n_mask([BI[BI[BI)I

    move v0, v11

    :goto_8c
    if-ge v0, v15, :cond_97

    add-int v1, v13, v0

    aget-byte v1, v8, v1

    aput-byte v1, v10, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_8c

    :cond_97
    add-int/lit8 v13, v13, 0x20

    add-int/lit8 v6, v18, 0x1

    move/from16 v2, v16

    goto :goto_4d

    :cond_9e
    ushr-int/lit8 v14, v2, 0x1

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/16 v6, 0x240

    move-object/from16 v0, p0

    move-object v1, v10

    move-object v3, v10

    move-object/from16 v5, p4

    invoke-virtual/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/sphincs/HashFunctions;->hash_2n_n_mask([BI[BI[BI)I

    move v0, v11

    :goto_ae
    if-ge v0, v15, :cond_c7

    mul-int/lit8 v1, v14, 0x20

    add-int/2addr v1, v9

    add-int/2addr v1, v0

    aget-byte v1, v8, v1

    aget-byte v2, v10, v0

    if-eq v1, v2, :cond_c4

    move v0, v11

    :goto_bb
    if-ge v0, v15, :cond_c2

    aput-byte v11, p1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_bb

    :cond_c2
    const/4 v0, -0x1

    return v0

    :cond_c4
    add-int/lit8 v0, v0, 0x1

    goto :goto_ae

    :cond_c7
    add-int/lit8 v12, v12, 0x1

    move v0, v13

    goto/16 :goto_e

    :cond_cc
    move v12, v11

    :goto_cd
    if-ge v12, v15, :cond_e5

    mul-int/lit8 v2, v12, 0x20

    mul-int/lit8 v0, v12, 0x2

    mul-int/2addr v0, v15

    add-int v4, v9, v0

    const/16 v6, 0x280

    move-object/from16 v0, p0

    move-object v1, v10

    move-object/from16 v3, p2

    move-object/from16 v5, p4

    invoke-virtual/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/sphincs/HashFunctions;->hash_2n_n_mask([BI[BI[BI)I

    add-int/lit8 v12, v12, 0x1

    goto :goto_cd

    :cond_e5
    move v8, v11

    :goto_e6
    const/16 v0, 0x10

    if-ge v8, v0, :cond_fe

    mul-int/lit8 v2, v8, 0x20

    mul-int/lit8 v0, v8, 0x2

    mul-int/lit8 v4, v0, 0x20

    const/16 v6, 0x2c0

    move-object/from16 v0, p0

    move-object v1, v10

    move-object v3, v10

    move-object/from16 v5, p4

    invoke-virtual/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/sphincs/HashFunctions;->hash_2n_n_mask([BI[BI[BI)I

    add-int/lit8 v8, v8, 0x1

    goto :goto_e6

    :cond_fe
    move v8, v11

    :goto_ff
    if-ge v8, v13, :cond_115

    mul-int/lit8 v2, v8, 0x20

    mul-int/lit8 v0, v8, 0x2

    mul-int/lit8 v4, v0, 0x20

    const/16 v6, 0x300

    move-object/from16 v0, p0

    move-object v1, v10

    move-object v3, v10

    move-object/from16 v5, p4

    invoke-virtual/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/sphincs/HashFunctions;->hash_2n_n_mask([BI[BI[BI)I

    add-int/lit8 v8, v8, 0x1

    goto :goto_ff

    :cond_115
    move v8, v11

    :goto_116
    const/4 v0, 0x4

    if-ge v8, v0, :cond_12d

    mul-int/lit8 v2, v8, 0x20

    mul-int/lit8 v0, v8, 0x2

    mul-int/lit8 v4, v0, 0x20

    const/16 v6, 0x340

    move-object/from16 v0, p0

    move-object v1, v10

    move-object v3, v10

    move-object/from16 v5, p4

    invoke-virtual/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/sphincs/HashFunctions;->hash_2n_n_mask([BI[BI[BI)I

    add-int/lit8 v8, v8, 0x1

    goto :goto_116

    :cond_12d
    move v8, v11

    :goto_12e
    if-ge v8, v14, :cond_144

    mul-int/lit8 v2, v8, 0x20

    mul-int/lit8 v0, v8, 0x2

    mul-int/lit8 v4, v0, 0x20

    const/16 v6, 0x380

    move-object/from16 v0, p0

    move-object v1, v10

    move-object v3, v10

    move-object/from16 v5, p4

    invoke-virtual/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/sphincs/HashFunctions;->hash_2n_n_mask([BI[BI[BI)I

    add-int/lit8 v8, v8, 0x1

    goto :goto_12e

    :cond_144
    const/4 v2, 0x0

    const/4 v4, 0x0

    const/16 v6, 0x3c0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v3, v10

    move-object/from16 v5, p4

    invoke-virtual/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/sphincs/HashFunctions;->hash_2n_n_mask([BI[BI[BI)I

    return v11
.end method
