###### Class org.eclipse.jgit.util.sha1.UbcCheck (org.eclipse.jgit.util.sha1.UbcCheck)
.class final Lorg/eclipse/jgit/util/sha1/UbcCheck;
.super Ljava/lang/Object;
.source "UbcCheck.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;
    }
.end annotation


# static fields
.field static final DV:[Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;

.field private static final DV_II_45_0_bit:I = 0x10000

.field private static final DV_II_46_0_bit:I = 0x20000

.field private static final DV_II_46_2_bit:I = 0x40000

.field private static final DV_II_47_0_bit:I = 0x80000

.field private static final DV_II_48_0_bit:I = 0x100000

.field private static final DV_II_49_0_bit:I = 0x200000

.field private static final DV_II_49_2_bit:I = 0x400000

.field private static final DV_II_50_0_bit:I = 0x800000

.field private static final DV_II_50_2_bit:I = 0x1000000

.field private static final DV_II_51_0_bit:I = 0x2000000

.field private static final DV_II_51_2_bit:I = 0x4000000

.field private static final DV_II_52_0_bit:I = 0x8000000

.field private static final DV_II_53_0_bit:I = 0x10000000

.field private static final DV_II_54_0_bit:I = 0x20000000

.field private static final DV_II_55_0_bit:I = 0x40000000

.field private static final DV_II_56_0_bit:I = -0x80000000

.field private static final DV_I_43_0_bit:I = 0x1

.field private static final DV_I_44_0_bit:I = 0x2

.field private static final DV_I_45_0_bit:I = 0x4

.field private static final DV_I_46_0_bit:I = 0x8

.field private static final DV_I_46_2_bit:I = 0x10

.field private static final DV_I_47_0_bit:I = 0x20

.field private static final DV_I_47_2_bit:I = 0x40

.field private static final DV_I_48_0_bit:I = 0x80

.field private static final DV_I_48_2_bit:I = 0x100

.field private static final DV_I_49_0_bit:I = 0x200

.field private static final DV_I_49_2_bit:I = 0x400

.field private static final DV_I_50_0_bit:I = 0x800

.field private static final DV_I_50_2_bit:I = 0x1000

.field private static final DV_I_51_0_bit:I = 0x2000

.field private static final DV_I_51_2_bit:I = 0x4000

.field private static final DV_I_52_0_bit:I = 0x8000


# direct methods
.method static constructor <clinit>()V
    .registers 44

    const/16 v0, 0x20

    new-array v1, v0, [Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;

    .line 486
    new-instance v9, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;

    const/4 v3, 0x1

    const/16 v4, 0x2b

    const/4 v5, 0x0

    const/16 v6, 0x3a

    const/4 v7, 0x0

    const/16 v2, 0x50

    new-array v8, v2, [I

    const/4 v2, 0x0

    const/high16 v10, 0x8000000

    aput v10, v8, v2

    const v2, -0x67fffff4

    const/4 v10, 0x1

    aput v2, v8, v10

    const v2, -0x27fffff0

    const/4 v11, 0x2

    aput v2, v8, v11

    const v2, 0x8000010

    const/4 v12, 0x3

    aput v2, v8, v12

    const v2, -0x47fffff0

    const/4 v13, 0x4

    aput v2, v8, v13

    const/4 v2, 0x5

    const/high16 v14, -0x68000000

    aput v14, v8, v2

    const/4 v2, 0x6

    const/high16 v14, 0x60000000

    aput v14, v8, v2

    const/4 v2, 0x7

    const/16 v15, 0x8

    aput v15, v8, v2

    const/high16 v2, -0x40000000    # -2.0f

    aput v2, v8, v15

    const v2, -0x6fffffec

    const/16 v16, 0x9

    aput v2, v8, v16

    const/16 v2, 0xa

    const v17, 0x10000010

    aput v17, v8, v2

    const/16 v2, 0xb

    const v17, -0x47ffffec

    aput v17, v8, v2

    const/high16 v2, 0x28000000

    const/16 v17, 0xc

    aput v2, v8, v17

    const/16 v2, 0xd

    const v18, 0x20000010

    aput v18, v8, v2

    const/16 v2, 0xe

    const/high16 v19, 0x48000000    # 131072.0f

    aput v19, v8, v2

    const/16 v2, 0xf

    const v19, 0x8000018

    aput v19, v8, v2

    const/16 v19, 0x10

    aput v14, v8, v19

    const/16 v2, 0x11

    const v20, -0x6ffffff0

    aput v20, v8, v2

    const v2, -0xffffff0

    const/16 v21, 0x12

    aput v2, v8, v21

    const/16 v2, 0x13

    const v22, -0x6ffffff8

    aput v22, v8, v2

    const/high16 v2, -0x40000000    # -2.0f

    const/16 v22, 0x14

    aput v2, v8, v22

    const/16 v2, 0x15

    aput v20, v8, v2

    const/16 v2, 0x16

    const v23, -0xffffff0

    aput v23, v8, v2

    const/16 v2, 0x17

    const v23, -0x4ffffff8

    aput v23, v8, v2

    const/high16 v2, 0x40000000    # 2.0f

    const/16 v23, 0x18

    aput v2, v8, v23

    const/16 v2, 0x19

    const/high16 v24, -0x70000000

    aput v24, v8, v2

    const/16 v2, 0x1a

    const v24, -0xffffff0

    aput v24, v8, v2

    const/16 v2, 0x1b

    const v24, -0x6fffffe8

    aput v24, v8, v2

    const/16 v2, 0x1c

    aput v14, v8, v2

    const/16 v2, 0x1d

    aput v20, v8, v2

    const/16 v2, 0x1e

    aput v20, v8, v2

    const/16 v2, 0x1f

    const/high16 v24, -0x70000000

    aput v24, v8, v2

    const/high16 v24, -0x80000000

    aput v24, v8, v0

    const/16 v2, 0x21

    aput v19, v8, v2

    const/16 v2, 0x22

    const/high16 v25, -0x60000000

    aput v25, v8, v2

    const/16 v2, 0x23

    const/high16 v26, 0x20000000

    aput v26, v8, v2

    const/16 v2, 0x24

    aput v25, v8, v2

    const/16 v2, 0x25

    aput v18, v8, v2

    const/16 v2, 0x27

    aput v18, v8, v2

    const/16 v2, 0x28

    aput v26, v8, v2

    const/16 v2, 0x29

    aput v19, v8, v2

    const/16 v2, 0x2a

    aput v26, v8, v2

    const/16 v2, 0x2b

    aput v19, v8, v2

    const/16 v2, 0x2c

    aput v25, v8, v2

    const/16 v2, 0x2e

    aput v26, v8, v2

    const/16 v2, 0x2f

    aput v26, v8, v2

    const/16 v2, 0x3a

    aput v10, v8, v2

    const/16 v2, 0x3b

    aput v0, v8, v2

    const/16 v2, 0x3c

    aput v10, v8, v2

    const/16 v2, 0x3d

    const v27, 0x40000002    # 2.0000005f

    aput v27, v8, v2

    const/16 v2, 0x3e

    const v28, 0x40000040    # 2.0000153f

    aput v28, v8, v2

    const/16 v2, 0x3f

    aput v27, v8, v2

    const v2, -0x7ffffffc

    const/16 v28, 0x40

    aput v2, v8, v28

    const/16 v2, 0x41

    const v29, -0x7fffff80

    aput v29, v8, v2

    const/16 v2, 0x42

    const v29, -0x7ffffffa

    aput v29, v8, v2

    const/16 v2, 0x43

    const/16 v29, 0x49

    aput v29, v8, v2

    const/16 v2, 0x44

    const/16 v30, 0x103

    aput v30, v8, v2

    const/16 v2, 0x45

    const v30, -0x7ffffff7

    aput v30, v8, v2

    const/16 v2, 0x46

    const v30, -0x7fffffee

    aput v30, v8, v2

    const/16 v2, 0x47

    const v30, -0x7ffffdfe

    aput v30, v8, v2

    const/16 v2, 0x48

    aput v23, v8, v2

    const/16 v2, 0x164

    aput v2, v8, v29

    const/16 v2, 0x408

    const/16 v30, 0x4a

    aput v2, v8, v30

    const/16 v2, 0x4b

    const v31, -0x7fffff1a

    aput v31, v8, v2

    const/16 v2, 0x4c

    const v31, -0x7fffffb4

    aput v31, v8, v2

    const/16 v2, 0x4d

    const/16 v31, 0x803

    aput v31, v8, v2

    const/16 v2, 0x4e

    const v31, -0x7ffffe9f

    aput v31, v8, v2

    const/16 v2, 0x4f

    const v31, -0x7ffffa67

    aput v31, v8, v2

    move-object v2, v9

    invoke-direct/range {v2 .. v8}, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;-><init>(IIIII[I)V

    const/4 v2, 0x0

    aput-object v9, v1, v2

    .line 503
    new-instance v2, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;

    const/16 v32, 0x1

    const/16 v33, 0x2c

    const/16 v34, 0x0

    const/16 v35, 0x3a

    const/16 v36, 0x1

    const/16 v3, 0x50

    new-array v3, v3, [I

    const/4 v4, 0x0

    const v5, -0x4bfffff8

    aput v5, v3, v4

    const/high16 v4, 0x8000000

    aput v4, v3, v10

    const v4, -0x67fffff4

    aput v4, v3, v11

    const v4, -0x27fffff0

    aput v4, v3, v12

    const v4, 0x8000010

    aput v4, v3, v13

    const/4 v4, 0x5

    const v5, -0x47fffff0

    aput v5, v3, v4

    const/4 v4, 0x6

    const/high16 v5, -0x68000000

    aput v5, v3, v4

    const/4 v4, 0x7

    aput v14, v3, v4

    aput v15, v3, v15

    const/high16 v4, -0x40000000    # -2.0f

    aput v4, v3, v16

    const/16 v4, 0xa

    const v5, -0x6fffffec

    aput v5, v3, v4

    const/16 v4, 0xb

    const v5, 0x10000010

    aput v5, v3, v4

    const v4, -0x47ffffec

    aput v4, v3, v17

    const/16 v4, 0xd

    const/high16 v5, 0x28000000

    aput v5, v3, v4

    const/16 v4, 0xe

    aput v18, v3, v4

    const/16 v4, 0xf

    const/high16 v5, 0x48000000    # 131072.0f

    aput v5, v3, v4

    const v4, 0x8000018

    aput v4, v3, v19

    const/16 v4, 0x11

    aput v14, v3, v4

    aput v20, v3, v21

    const/16 v4, 0x13

    const v5, -0xffffff0

    aput v5, v3, v4

    const v4, -0x6ffffff8

    aput v4, v3, v22

    const/16 v4, 0x15

    const/high16 v5, -0x40000000    # -2.0f

    aput v5, v3, v4

    const/16 v4, 0x16

    aput v20, v3, v4

    const/16 v4, 0x17

    const v5, -0xffffff0

    aput v5, v3, v4

    const v4, -0x4ffffff8

    aput v4, v3, v23

    const/16 v4, 0x19

    const/high16 v5, 0x40000000    # 2.0f

    aput v5, v3, v4

    const/16 v4, 0x1a

    const/high16 v5, -0x70000000

    aput v5, v3, v4

    const/16 v4, 0x1b

    const v5, -0xffffff0

    aput v5, v3, v4

    const/16 v4, 0x1c

    const v5, -0x6fffffe8

    aput v5, v3, v4

    const/16 v4, 0x1d

    aput v14, v3, v4

    const/16 v4, 0x1e

    aput v20, v3, v4

    const/16 v4, 0x1f

    aput v20, v3, v4

    const/high16 v4, -0x70000000

    aput v4, v3, v0

    const/16 v4, 0x21

    aput v24, v3, v4

    const/16 v4, 0x22

    aput v19, v3, v4

    const/16 v4, 0x23

    aput v25, v3, v4

    const/16 v4, 0x24

    aput v26, v3, v4

    const/16 v4, 0x25

    aput v25, v3, v4

    const/16 v4, 0x26

    aput v18, v3, v4

    const/16 v4, 0x28

    aput v18, v3, v4

    const/16 v4, 0x29

    aput v26, v3, v4

    const/16 v4, 0x2a

    aput v19, v3, v4

    const/16 v4, 0x2b

    aput v26, v3, v4

    const/16 v4, 0x2c

    aput v19, v3, v4

    const/16 v4, 0x2d

    aput v25, v3, v4

    const/16 v4, 0x2f

    aput v26, v3, v4

    const/16 v4, 0x30

    aput v26, v3, v4

    const/16 v4, 0x3b

    aput v10, v3, v4

    const/16 v4, 0x3c

    aput v0, v3, v4

    const/16 v4, 0x3d

    aput v10, v3, v4

    const/16 v4, 0x3e

    aput v27, v3, v4

    const/16 v4, 0x3f

    const v5, 0x40000040    # 2.0000153f

    aput v5, v3, v4

    aput v27, v3, v28

    const/16 v4, 0x41

    const v5, -0x7ffffffc

    aput v5, v3, v4

    const/16 v4, 0x42

    const v5, -0x7fffff80

    aput v5, v3, v4

    const/16 v4, 0x43

    const v5, -0x7ffffffa

    aput v5, v3, v4

    const/16 v4, 0x44

    aput v29, v3, v4

    const/16 v4, 0x45

    const/16 v5, 0x103

    aput v5, v3, v4

    const/16 v4, 0x46

    const v5, -0x7ffffff7

    aput v5, v3, v4

    const/16 v4, 0x47

    const v5, -0x7fffffee

    aput v5, v3, v4

    const/16 v4, 0x48

    const v5, -0x7ffffdfe

    aput v5, v3, v4

    aput v23, v3, v29

    const/16 v4, 0x164

    aput v4, v3, v30

    const/16 v4, 0x4b

    const/16 v5, 0x408

    aput v5, v3, v4

    const/16 v4, 0x4c

    const v5, -0x7fffff1a

    aput v5, v3, v4

    const/16 v4, 0x4d

    const v5, -0x7fffffb4

    aput v5, v3, v4

    const/16 v4, 0x4e

    const/16 v5, 0x803

    aput v5, v3, v4

    const/16 v4, 0x4f

    const v5, -0x7ffffe9f

    aput v5, v3, v4

    move-object/from16 v31, v2

    move-object/from16 v37, v3

    invoke-direct/range {v31 .. v37}, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;-><init>(IIIII[I)V

    aput-object v2, v1, v10

    .line 520
    new-instance v2, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;

    const/16 v38, 0x1

    const/16 v39, 0x2d

    const/16 v40, 0x0

    const/16 v41, 0x3a

    const/16 v42, 0x2

    const/16 v3, 0x50

    new-array v3, v3, [I

    const/4 v4, 0x0

    const v5, -0xbffffec

    aput v5, v3, v4

    const v4, -0x4bfffff8

    aput v4, v3, v10

    const/high16 v4, 0x8000000

    aput v4, v3, v11

    const v4, -0x67fffff4

    aput v4, v3, v12

    const v4, -0x27fffff0

    aput v4, v3, v13

    const/4 v4, 0x5

    const v5, 0x8000010

    aput v5, v3, v4

    const/4 v4, 0x6

    const v5, -0x47fffff0

    aput v5, v3, v4

    const/4 v4, 0x7

    const/high16 v5, -0x68000000

    aput v5, v3, v4

    aput v14, v3, v15

    aput v15, v3, v16

    const/16 v4, 0xa

    const/high16 v5, -0x40000000    # -2.0f

    aput v5, v3, v4

    const/16 v4, 0xb

    const v5, -0x6fffffec

    aput v5, v3, v4

    const v4, 0x10000010

    aput v4, v3, v17

    const/16 v4, 0xd

    const v5, -0x47ffffec

    aput v5, v3, v4

    const/16 v4, 0xe

    const/high16 v5, 0x28000000

    aput v5, v3, v4

    const/16 v4, 0xf

    aput v18, v3, v4

    const/high16 v4, 0x48000000    # 131072.0f

    aput v4, v3, v19

    const/16 v4, 0x11

    const v5, 0x8000018

    aput v5, v3, v4

    aput v14, v3, v21

    const/16 v4, 0x13

    aput v20, v3, v4

    const v4, -0xffffff0

    aput v4, v3, v22

    const/16 v4, 0x15

    const v5, -0x6ffffff8

    aput v5, v3, v4

    const/16 v4, 0x16

    const/high16 v5, -0x40000000    # -2.0f

    aput v5, v3, v4

    const/16 v4, 0x17

    aput v20, v3, v4

    const v4, -0xffffff0

    aput v4, v3, v23

    const/16 v4, 0x19

    const v5, -0x4ffffff8

    aput v5, v3, v4

    const/16 v4, 0x1a

    const/high16 v5, 0x40000000    # 2.0f

    aput v5, v3, v4

    const/16 v4, 0x1b

    const/high16 v5, -0x70000000

    aput v5, v3, v4

    const/16 v4, 0x1c

    const v5, -0xffffff0

    aput v5, v3, v4

    const/16 v4, 0x1d

    const v5, -0x6fffffe8

    aput v5, v3, v4

    const/16 v4, 0x1e

    aput v14, v3, v4

    const/16 v4, 0x1f

    aput v20, v3, v4

    aput v20, v3, v0

    const/16 v4, 0x21

    const/high16 v5, -0x70000000

    aput v5, v3, v4

    const/16 v4, 0x22

    aput v24, v3, v4

    const/16 v4, 0x23

    aput v19, v3, v4

    const/16 v4, 0x24

    aput v25, v3, v4

    const/16 v4, 0x25

    aput v26, v3, v4

    const/16 v4, 0x26

    aput v25, v3, v4

    const/16 v4, 0x27

    aput v18, v3, v4

    const/16 v4, 0x29

    aput v18, v3, v4

    const/16 v4, 0x2a

    aput v26, v3, v4

    const/16 v4, 0x2b

    aput v19, v3, v4

    const/16 v4, 0x2c

    aput v26, v3, v4

    const/16 v4, 0x2d

    aput v19, v3, v4

    const/16 v4, 0x2e

    aput v25, v3, v4

    const/16 v4, 0x30

    aput v26, v3, v4

    const/16 v4, 0x31

    aput v26, v3, v4

    const/16 v4, 0x3c

    aput v10, v3, v4

    const/16 v4, 0x3d

    aput v0, v3, v4

    const/16 v4, 0x3e

    aput v10, v3, v4

    const/16 v4, 0x3f

    aput v27, v3, v4

    const v4, 0x40000040    # 2.0000153f

    aput v4, v3, v28

    const/16 v4, 0x41

    aput v27, v3, v4

    const/16 v4, 0x42

    const v5, -0x7ffffffc

    aput v5, v3, v4

    const/16 v4, 0x43

    const v5, -0x7fffff80

    aput v5, v3, v4

    const/16 v4, 0x44

    const v5, -0x7ffffffa

    aput v5, v3, v4

    const/16 v4, 0x45

    aput v29, v3, v4

    const/16 v4, 0x46

    const/16 v5, 0x103

    aput v5, v3, v4

    const/16 v4, 0x47

    const v5, -0x7ffffff7

    aput v5, v3, v4

    const/16 v4, 0x48

    const v5, -0x7fffffee

    aput v5, v3, v4

    const v4, -0x7ffffdfe

    aput v4, v3, v29

    aput v23, v3, v30

    const/16 v4, 0x4b

    const/16 v5, 0x164

    aput v5, v3, v4

    const/16 v4, 0x4c

    const/16 v5, 0x408

    aput v5, v3, v4

    const/16 v4, 0x4d

    const v5, -0x7fffff1a

    aput v5, v3, v4

    const/16 v4, 0x4e

    const v5, -0x7fffffb4

    aput v5, v3, v4

    const/16 v4, 0x4f

    const/16 v5, 0x803

    aput v5, v3, v4

    move-object/from16 v37, v2

    move-object/from16 v43, v3

    invoke-direct/range {v37 .. v43}, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;-><init>(IIIII[I)V

    aput-object v2, v1, v11

    .line 537
    new-instance v2, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;

    const/16 v33, 0x2e

    const/16 v36, 0x3

    const/16 v3, 0x50

    new-array v3, v3, [I

    const/4 v4, 0x0

    const v5, 0x2c000010

    aput v5, v3, v4

    const v4, -0xbffffec

    aput v4, v3, v10

    const v4, -0x4bfffff8

    aput v4, v3, v11

    const/high16 v4, 0x8000000

    aput v4, v3, v12

    const v4, -0x67fffff4

    aput v4, v3, v13

    const/4 v4, 0x5

    const v5, -0x27fffff0

    aput v5, v3, v4

    const/4 v4, 0x6

    const v5, 0x8000010

    aput v5, v3, v4

    const/4 v4, 0x7

    const v5, -0x47fffff0

    aput v5, v3, v4

    const/high16 v4, -0x68000000

    aput v4, v3, v15

    aput v14, v3, v16

    const/16 v4, 0xa

    aput v15, v3, v4

    const/16 v4, 0xb

    const/high16 v5, -0x40000000    # -2.0f

    aput v5, v3, v4

    const v4, -0x6fffffec

    aput v4, v3, v17

    const/16 v4, 0xd

    const v5, 0x10000010

    aput v5, v3, v4

    const/16 v4, 0xe

    const v5, -0x47ffffec

    aput v5, v3, v4

    const/16 v4, 0xf

    const/high16 v5, 0x28000000

    aput v5, v3, v4

    aput v18, v3, v19

    const/16 v4, 0x11

    const/high16 v5, 0x48000000    # 131072.0f

    aput v5, v3, v4

    const v4, 0x8000018

    aput v4, v3, v21

    const/16 v4, 0x13

    aput v14, v3, v4

    aput v20, v3, v22

    const/16 v4, 0x15

    const v5, -0xffffff0

    aput v5, v3, v4

    const/16 v4, 0x16

    const v5, -0x6ffffff8

    aput v5, v3, v4

    const/16 v4, 0x17

    const/high16 v5, -0x40000000    # -2.0f

    aput v5, v3, v4

    aput v20, v3, v23

    const/16 v4, 0x19

    const v5, -0xffffff0

    aput v5, v3, v4

    const/16 v4, 0x1a

    const v5, -0x4ffffff8

    aput v5, v3, v4

    const/16 v4, 0x1b

    const/high16 v5, 0x40000000    # 2.0f

    aput v5, v3, v4

    const/16 v4, 0x1c

    const/high16 v5, -0x70000000

    aput v5, v3, v4

    const/16 v4, 0x1d

    const v5, -0xffffff0

    aput v5, v3, v4

    const/16 v4, 0x1e

    const v5, -0x6fffffe8

    aput v5, v3, v4

    const/16 v4, 0x1f

    aput v14, v3, v4

    aput v20, v3, v0

    const/16 v4, 0x21

    aput v20, v3, v4

    const/16 v4, 0x22

    const/high16 v5, -0x70000000

    aput v5, v3, v4

    const/16 v4, 0x23

    aput v24, v3, v4

    const/16 v4, 0x24

    aput v19, v3, v4

    const/16 v4, 0x25

    aput v25, v3, v4

    const/16 v4, 0x26

    aput v26, v3, v4

    const/16 v4, 0x27

    aput v25, v3, v4

    const/16 v4, 0x28

    aput v18, v3, v4

    const/16 v4, 0x2a

    aput v18, v3, v4

    const/16 v4, 0x2b

    aput v26, v3, v4

    const/16 v4, 0x2c

    aput v19, v3, v4

    const/16 v4, 0x2d

    aput v26, v3, v4

    const/16 v4, 0x2e

    aput v19, v3, v4

    const/16 v4, 0x2f

    aput v25, v3, v4

    const/16 v4, 0x31

    aput v26, v3, v4

    const/16 v4, 0x32

    aput v26, v3, v4

    const/16 v4, 0x3d

    aput v10, v3, v4

    const/16 v4, 0x3e

    aput v0, v3, v4

    const/16 v4, 0x3f

    aput v10, v3, v4

    aput v27, v3, v28

    const/16 v4, 0x41

    const v5, 0x40000040    # 2.0000153f

    aput v5, v3, v4

    const/16 v4, 0x42

    aput v27, v3, v4

    const/16 v4, 0x43

    const v5, -0x7ffffffc

    aput v5, v3, v4

    const/16 v4, 0x44

    const v5, -0x7fffff80

    aput v5, v3, v4

    const/16 v4, 0x45

    const v5, -0x7ffffffa

    aput v5, v3, v4

    const/16 v4, 0x46

    aput v29, v3, v4

    const/16 v4, 0x47

    const/16 v5, 0x103

    aput v5, v3, v4

    const/16 v4, 0x48

    const v5, -0x7ffffff7

    aput v5, v3, v4

    const v4, -0x7fffffee

    aput v4, v3, v29

    const v4, -0x7ffffdfe

    aput v4, v3, v30

    const/16 v4, 0x4b

    aput v23, v3, v4

    const/16 v4, 0x4c

    const/16 v5, 0x164

    aput v5, v3, v4

    const/16 v4, 0x4d

    const/16 v5, 0x408

    aput v5, v3, v4

    const/16 v4, 0x4e

    const v5, -0x7fffff1a

    aput v5, v3, v4

    const/16 v4, 0x4f

    const v5, -0x7fffffb4

    aput v5, v3, v4

    move-object/from16 v31, v2

    move-object/from16 v37, v3

    invoke-direct/range {v31 .. v37}, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;-><init>(IIIII[I)V

    aput-object v2, v1, v12

    .line 554
    new-instance v2, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;

    const/16 v39, 0x2e

    const/16 v40, 0x2

    const/16 v42, 0x4

    const/16 v3, 0x50

    new-array v3, v3, [I

    const/4 v4, 0x0

    const v5, -0x4fffffc0

    aput v5, v3, v4

    const v4, -0x2fffffad

    aput v4, v3, v10

    const v4, -0x2fffffde

    aput v4, v3, v11

    aput v26, v3, v12

    const v4, 0x60000032

    aput v4, v3, v13

    const/4 v4, 0x5

    const v5, 0x60000043

    aput v5, v3, v4

    const/4 v4, 0x6

    const v5, 0x20000040

    aput v5, v3, v4

    const/4 v4, 0x7

    const v5, -0x1fffffbe

    aput v5, v3, v4

    const v4, 0x60000002

    aput v4, v3, v15

    const v4, -0x7fffffff

    aput v4, v3, v16

    const/16 v4, 0xa

    aput v0, v3, v4

    const/16 v4, 0xb

    aput v12, v3, v4

    const v4, 0x40000052    # 2.0000196f

    aput v4, v3, v17

    const/16 v4, 0xd

    const v5, 0x40000040    # 2.0000153f

    aput v5, v3, v4

    const/16 v4, 0xe

    const v5, -0x1fffffae

    aput v5, v3, v4

    const/16 v4, 0xf

    aput v25, v3, v4

    const v4, -0x7fffffc0

    aput v4, v3, v19

    const/16 v4, 0x11

    const v5, 0x20000001

    aput v5, v3, v4

    const v4, 0x20000060

    aput v4, v3, v21

    const/16 v4, 0x13

    const v5, -0x7fffffff

    aput v5, v3, v4

    const v4, 0x40000042    # 2.0000157f

    aput v4, v3, v22

    const/16 v4, 0x15

    const v5, -0x3fffffbd    # -2.000016f

    aput v5, v3, v4

    const/16 v4, 0x16

    const v5, 0x40000022    # 2.000008f

    aput v5, v3, v4

    const/16 v4, 0x17

    aput v12, v3, v4

    const v4, 0x40000042    # 2.0000157f

    aput v4, v3, v23

    const/16 v4, 0x19

    const v5, -0x3fffffbd    # -2.000016f

    aput v5, v3, v4

    const/16 v4, 0x1a

    const v5, -0x3fffffde    # -2.000008f

    aput v5, v3, v4

    const/16 v4, 0x1b

    aput v10, v3, v4

    const/16 v4, 0x1c

    aput v27, v3, v4

    const/16 v4, 0x1d

    const v5, -0x3fffffbd    # -2.000016f

    aput v5, v3, v4

    const/16 v4, 0x1e

    const v5, 0x40000062    # 2.0000234f

    aput v5, v3, v4

    const/16 v4, 0x1f

    const v5, -0x7fffffff

    aput v5, v3, v4

    const v4, 0x40000042    # 2.0000157f

    aput v4, v3, v0

    const/16 v4, 0x21

    const v5, 0x40000042    # 2.0000157f

    aput v5, v3, v4

    const/16 v4, 0x22

    aput v27, v3, v4

    const/16 v4, 0x23

    aput v11, v3, v4

    const/16 v4, 0x24

    aput v28, v3, v4

    const/16 v4, 0x25

    const v5, -0x7ffffffe

    aput v5, v3, v4

    const/16 v4, 0x26

    aput v24, v3, v4

    const/16 v4, 0x27

    aput v5, v3, v4

    const/16 v4, 0x28

    const v5, -0x7fffffc0

    aput v5, v3, v4

    const/16 v4, 0x2a

    aput v5, v3, v4

    const/16 v4, 0x2b

    aput v24, v3, v4

    const/16 v4, 0x2c

    aput v28, v3, v4

    const/16 v4, 0x2d

    aput v24, v3, v4

    const/16 v4, 0x2e

    aput v28, v3, v4

    const/16 v4, 0x2f

    const v5, -0x7ffffffe

    aput v5, v3, v4

    const/16 v4, 0x31

    aput v24, v3, v4

    const/16 v4, 0x32

    aput v24, v3, v4

    const/16 v4, 0x3d

    aput v13, v3, v4

    const/16 v4, 0x3e

    const/16 v5, 0x80

    aput v5, v3, v4

    const/16 v4, 0x3f

    aput v13, v3, v4

    aput v16, v3, v28

    const/16 v4, 0x41

    const/16 v5, 0x101

    aput v5, v3, v4

    const/16 v4, 0x42

    aput v16, v3, v4

    const/16 v4, 0x43

    aput v21, v3, v4

    const/16 v4, 0x44

    const/16 v5, 0x202

    aput v5, v3, v4

    const/16 v4, 0x45

    const/16 v5, 0x1a

    aput v5, v3, v4

    const/16 v4, 0x46

    const/16 v5, 0x124

    aput v5, v3, v4

    const/16 v4, 0x47

    const/16 v5, 0x40c

    aput v5, v3, v4

    const/16 v4, 0x48

    const/16 v5, 0x26

    aput v5, v3, v4

    aput v30, v3, v29

    const/16 v4, 0x80a

    aput v4, v3, v30

    const/16 v4, 0x4b

    const/16 v5, 0x60

    aput v5, v3, v4

    const/16 v4, 0x4c

    const/16 v5, 0x590

    aput v5, v3, v4

    const/16 v4, 0x4d

    const/16 v5, 0x1020

    aput v5, v3, v4

    const/16 v4, 0x4e

    const/16 v5, 0x39a

    aput v5, v3, v4

    const/16 v4, 0x4f

    const/16 v5, 0x132

    aput v5, v3, v4

    move-object/from16 v37, v2

    move-object/from16 v43, v3

    invoke-direct/range {v37 .. v43}, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;-><init>(IIIII[I)V

    aput-object v2, v1, v13

    .line 571
    new-instance v2, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;

    const/16 v33, 0x2f

    const/16 v36, 0x5

    const/16 v3, 0x50

    new-array v3, v3, [I

    const/4 v4, 0x0

    const v5, -0x37fffff0

    aput v5, v3, v4

    const v4, 0x2c000010

    aput v4, v3, v10

    const v4, -0xbffffec

    aput v4, v3, v11

    const v4, -0x4bfffff8

    aput v4, v3, v12

    const/high16 v4, 0x8000000

    aput v4, v3, v13

    const/4 v4, 0x5

    const v5, -0x67fffff4

    aput v5, v3, v4

    const/4 v4, 0x6

    const v5, -0x27fffff0

    aput v5, v3, v4

    const/4 v4, 0x7

    const v5, 0x8000010

    aput v5, v3, v4

    const v4, -0x47fffff0

    aput v4, v3, v15

    const/high16 v4, -0x68000000

    aput v4, v3, v16

    const/16 v4, 0xa

    aput v14, v3, v4

    const/16 v4, 0xb

    aput v15, v3, v4

    const/high16 v4, -0x40000000    # -2.0f

    aput v4, v3, v17

    const/16 v4, 0xd

    const v5, -0x6fffffec

    aput v5, v3, v4

    const/16 v4, 0xe

    const v5, 0x10000010

    aput v5, v3, v4

    const/16 v4, 0xf

    const v5, -0x47ffffec

    aput v5, v3, v4

    const/high16 v4, 0x28000000

    aput v4, v3, v19

    const/16 v4, 0x11

    aput v18, v3, v4

    const/high16 v4, 0x48000000    # 131072.0f

    aput v4, v3, v21

    const/16 v4, 0x13

    const v5, 0x8000018

    aput v5, v3, v4

    aput v14, v3, v22

    const/16 v4, 0x15

    aput v20, v3, v4

    const/16 v4, 0x16

    const v5, -0xffffff0

    aput v5, v3, v4

    const/16 v4, 0x17

    const v5, -0x6ffffff8

    aput v5, v3, v4

    const/high16 v4, -0x40000000    # -2.0f

    aput v4, v3, v23

    const/16 v4, 0x19

    aput v20, v3, v4

    const/16 v4, 0x1a

    const v5, -0xffffff0

    aput v5, v3, v4

    const/16 v4, 0x1b

    const v5, -0x4ffffff8

    aput v5, v3, v4

    const/16 v4, 0x1c

    const/high16 v5, 0x40000000    # 2.0f

    aput v5, v3, v4

    const/16 v4, 0x1d

    const/high16 v5, -0x70000000

    aput v5, v3, v4

    const/16 v4, 0x1e

    const v5, -0xffffff0

    aput v5, v3, v4

    const/16 v4, 0x1f

    const v5, -0x6fffffe8

    aput v5, v3, v4

    aput v14, v3, v0

    const/16 v4, 0x21

    aput v20, v3, v4

    const/16 v4, 0x22

    aput v20, v3, v4

    const/16 v4, 0x23

    const/high16 v5, -0x70000000

    aput v5, v3, v4

    const/16 v4, 0x24

    aput v24, v3, v4

    const/16 v4, 0x25

    aput v19, v3, v4

    const/16 v4, 0x26

    aput v25, v3, v4

    const/16 v4, 0x27

    aput v26, v3, v4

    const/16 v4, 0x28

    aput v25, v3, v4

    const/16 v4, 0x29

    aput v18, v3, v4

    const/16 v4, 0x2b

    aput v18, v3, v4

    const/16 v4, 0x2c

    aput v26, v3, v4

    const/16 v4, 0x2d

    aput v19, v3, v4

    const/16 v4, 0x2e

    aput v26, v3, v4

    const/16 v4, 0x2f

    aput v19, v3, v4

    const/16 v4, 0x30

    aput v25, v3, v4

    const/16 v4, 0x32

    aput v26, v3, v4

    const/16 v4, 0x33

    aput v26, v3, v4

    const/16 v4, 0x3e

    aput v10, v3, v4

    const/16 v4, 0x3f

    aput v0, v3, v4

    aput v10, v3, v28

    const/16 v4, 0x41

    aput v27, v3, v4

    const/16 v4, 0x42

    const v5, 0x40000040    # 2.0000153f

    aput v5, v3, v4

    const/16 v4, 0x43

    aput v27, v3, v4

    const/16 v4, 0x44

    const v5, -0x7ffffffc

    aput v5, v3, v4

    const/16 v4, 0x45

    const v5, -0x7fffff80

    aput v5, v3, v4

    const/16 v4, 0x46

    const v5, -0x7ffffffa

    aput v5, v3, v4

    const/16 v4, 0x47

    aput v29, v3, v4

    const/16 v4, 0x48

    const/16 v5, 0x103

    aput v5, v3, v4

    const v4, -0x7ffffff7

    aput v4, v3, v29

    const v4, -0x7fffffee

    aput v4, v3, v30

    const/16 v4, 0x4b

    const v5, -0x7ffffdfe

    aput v5, v3, v4

    const/16 v4, 0x4c

    aput v23, v3, v4

    const/16 v4, 0x4d

    const/16 v5, 0x164

    aput v5, v3, v4

    const/16 v4, 0x4e

    const/16 v5, 0x408

    aput v5, v3, v4

    const/16 v4, 0x4f

    const v5, -0x7fffff1a

    aput v5, v3, v4

    move-object/from16 v31, v2

    move-object/from16 v37, v3

    invoke-direct/range {v31 .. v37}, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;-><init>(IIIII[I)V

    const/4 v3, 0x5

    aput-object v2, v1, v3

    .line 588
    new-instance v2, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;

    const/16 v34, 0x2

    const/16 v36, 0x6

    const/16 v3, 0x50

    new-array v3, v3, [I

    const/4 v4, 0x0

    const v5, 0x20000043

    aput v5, v3, v4

    const v4, -0x4fffffc0

    aput v4, v3, v10

    const v4, -0x2fffffad

    aput v4, v3, v11

    const v4, -0x2fffffde

    aput v4, v3, v12

    aput v26, v3, v13

    const/4 v4, 0x5

    const v5, 0x60000032

    aput v5, v3, v4

    const/4 v4, 0x6

    const v5, 0x60000043

    aput v5, v3, v4

    const/4 v4, 0x7

    const v5, 0x20000040

    aput v5, v3, v4

    const v4, -0x1fffffbe

    aput v4, v3, v15

    const v4, 0x60000002

    aput v4, v3, v16

    const/16 v4, 0xa

    const v5, -0x7fffffff

    aput v5, v3, v4

    const/16 v4, 0xb

    aput v0, v3, v4

    aput v12, v3, v17

    const/16 v4, 0xd

    const v5, 0x40000052    # 2.0000196f

    aput v5, v3, v4

    const/16 v4, 0xe

    const v5, 0x40000040    # 2.0000153f

    aput v5, v3, v4

    const/16 v4, 0xf

    const v5, -0x1fffffae

    aput v5, v3, v4

    aput v25, v3, v19

    const/16 v4, 0x11

    const v5, -0x7fffffc0

    aput v5, v3, v4

    const v4, 0x20000001

    aput v4, v3, v21

    const/16 v4, 0x13

    const v5, 0x20000060

    aput v5, v3, v4

    const v4, -0x7fffffff

    aput v4, v3, v22

    const/16 v4, 0x15

    const v5, 0x40000042    # 2.0000157f

    aput v5, v3, v4

    const/16 v4, 0x16

    const v5, -0x3fffffbd    # -2.000016f

    aput v5, v3, v4

    const/16 v4, 0x17

    const v5, 0x40000022    # 2.000008f

    aput v5, v3, v4

    aput v12, v3, v23

    const/16 v4, 0x19

    const v5, 0x40000042    # 2.0000157f

    aput v5, v3, v4

    const/16 v4, 0x1a

    const v5, -0x3fffffbd    # -2.000016f

    aput v5, v3, v4

    const/16 v4, 0x1b

    const v5, -0x3fffffde    # -2.000008f

    aput v5, v3, v4

    const/16 v4, 0x1c

    aput v10, v3, v4

    const/16 v4, 0x1d

    aput v27, v3, v4

    const/16 v4, 0x1e

    const v5, -0x3fffffbd    # -2.000016f

    aput v5, v3, v4

    const/16 v4, 0x1f

    const v5, 0x40000062    # 2.0000234f

    aput v5, v3, v4

    const v4, -0x7fffffff

    aput v4, v3, v0

    const/16 v4, 0x21

    const v5, 0x40000042    # 2.0000157f

    aput v5, v3, v4

    const/16 v4, 0x22

    aput v5, v3, v4

    const/16 v4, 0x23

    aput v27, v3, v4

    const/16 v4, 0x24

    aput v11, v3, v4

    const/16 v4, 0x25

    aput v28, v3, v4

    const/16 v4, 0x26

    const v5, -0x7ffffffe

    aput v5, v3, v4

    const/16 v4, 0x27

    aput v24, v3, v4

    const/16 v4, 0x28

    aput v5, v3, v4

    const/16 v4, 0x29

    const v5, -0x7fffffc0

    aput v5, v3, v4

    const/16 v4, 0x2b

    aput v5, v3, v4

    const/16 v4, 0x2c

    aput v24, v3, v4

    const/16 v4, 0x2d

    aput v28, v3, v4

    const/16 v4, 0x2e

    aput v24, v3, v4

    const/16 v4, 0x2f

    aput v28, v3, v4

    const/16 v4, 0x30

    const v5, -0x7ffffffe

    aput v5, v3, v4

    const/16 v4, 0x32

    aput v24, v3, v4

    const/16 v4, 0x33

    aput v24, v3, v4

    const/16 v4, 0x3e

    aput v13, v3, v4

    const/16 v4, 0x3f

    const/16 v5, 0x80

    aput v5, v3, v4

    aput v13, v3, v28

    const/16 v4, 0x41

    aput v16, v3, v4

    const/16 v4, 0x42

    const/16 v5, 0x101

    aput v5, v3, v4

    const/16 v4, 0x43

    aput v16, v3, v4

    const/16 v4, 0x44

    aput v21, v3, v4

    const/16 v4, 0x45

    const/16 v5, 0x202

    aput v5, v3, v4

    const/16 v4, 0x46

    const/16 v5, 0x1a

    aput v5, v3, v4

    const/16 v4, 0x47

    const/16 v5, 0x124

    aput v5, v3, v4

    const/16 v4, 0x48

    const/16 v5, 0x40c

    aput v5, v3, v4

    const/16 v4, 0x26

    aput v4, v3, v29

    aput v30, v3, v30

    const/16 v4, 0x4b

    const/16 v5, 0x80a

    aput v5, v3, v4

    const/16 v4, 0x4c

    const/16 v5, 0x60

    aput v5, v3, v4

    const/16 v4, 0x4d

    const/16 v5, 0x590

    aput v5, v3, v4

    const/16 v4, 0x4e

    const/16 v5, 0x1020

    aput v5, v3, v4

    const/16 v4, 0x4f

    const/16 v5, 0x39a

    aput v5, v3, v4

    move-object/from16 v31, v2

    move-object/from16 v37, v3

    invoke-direct/range {v31 .. v37}, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;-><init>(IIIII[I)V

    const/4 v3, 0x6

    aput-object v2, v1, v3

    .line 605
    new-instance v2, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;

    const/16 v33, 0x30

    const/16 v34, 0x0

    const/16 v36, 0x7

    const/16 v3, 0x50

    new-array v3, v3, [I

    const/4 v4, 0x0

    const v5, -0x47fffff6

    aput v5, v3, v4

    const v4, -0x37fffff0

    aput v4, v3, v10

    const v4, 0x2c000010

    aput v4, v3, v11

    const v4, -0xbffffec

    aput v4, v3, v12

    const v4, -0x4bfffff8

    aput v4, v3, v13

    const/4 v4, 0x5

    const/high16 v5, 0x8000000

    aput v5, v3, v4

    const/4 v4, 0x6

    const v5, -0x67fffff4

    aput v5, v3, v4

    const/4 v4, 0x7

    const v5, -0x27fffff0

    aput v5, v3, v4

    const v4, 0x8000010

    aput v4, v3, v15

    const v4, -0x47fffff0

    aput v4, v3, v16

    const/16 v4, 0xa

    const/high16 v5, -0x68000000

    aput v5, v3, v4

    const/16 v4, 0xb

    aput v14, v3, v4

    aput v15, v3, v17

    const/16 v4, 0xd

    const/high16 v5, -0x40000000    # -2.0f

    aput v5, v3, v4

    const/16 v4, 0xe

    const v5, -0x6fffffec

    aput v5, v3, v4

    const/16 v4, 0xf

    const v5, 0x10000010

    aput v5, v3, v4

    const v4, -0x47ffffec

    aput v4, v3, v19

    const/16 v4, 0x11

    const/high16 v5, 0x28000000

    aput v5, v3, v4

    aput v18, v3, v21

    const/16 v4, 0x13

    const/high16 v5, 0x48000000    # 131072.0f

    aput v5, v3, v4

    const v4, 0x8000018

    aput v4, v3, v22

    const/16 v4, 0x15

    aput v14, v3, v4

    const/16 v4, 0x16

    aput v20, v3, v4

    const/16 v4, 0x17

    const v5, -0xffffff0

    aput v5, v3, v4

    const v4, -0x6ffffff8

    aput v4, v3, v23

    const/16 v4, 0x19

    const/high16 v5, -0x40000000    # -2.0f

    aput v5, v3, v4

    const/16 v4, 0x1a

    aput v20, v3, v4

    const/16 v4, 0x1b

    const v5, -0xffffff0

    aput v5, v3, v4

    const/16 v4, 0x1c

    const v5, -0x4ffffff8

    aput v5, v3, v4

    const/16 v4, 0x1d

    const/high16 v5, 0x40000000    # 2.0f

    aput v5, v3, v4

    const/16 v4, 0x1e

    const/high16 v5, -0x70000000

    aput v5, v3, v4

    const/16 v4, 0x1f

    const v5, -0xffffff0

    aput v5, v3, v4

    const v4, -0x6fffffe8

    aput v4, v3, v0

    const/16 v4, 0x21

    aput v14, v3, v4

    const/16 v4, 0x22

    aput v20, v3, v4

    const/16 v4, 0x23

    aput v20, v3, v4

    const/16 v4, 0x24

    const/high16 v5, -0x70000000

    aput v5, v3, v4

    const/16 v4, 0x25

    aput v24, v3, v4

    const/16 v4, 0x26

    aput v19, v3, v4

    const/16 v4, 0x27

    aput v25, v3, v4

    const/16 v4, 0x28

    aput v26, v3, v4

    const/16 v4, 0x29

    aput v25, v3, v4

    const/16 v4, 0x2a

    aput v18, v3, v4

    const/16 v4, 0x2c

    aput v18, v3, v4

    const/16 v4, 0x2d

    aput v26, v3, v4

    const/16 v4, 0x2e

    aput v19, v3, v4

    const/16 v4, 0x2f

    aput v26, v3, v4

    const/16 v4, 0x30

    aput v19, v3, v4

    const/16 v4, 0x31

    aput v25, v3, v4

    const/16 v4, 0x33

    aput v26, v3, v4

    const/16 v4, 0x34

    aput v26, v3, v4

    const/16 v4, 0x3f

    aput v10, v3, v4

    aput v0, v3, v28

    const/16 v4, 0x41

    aput v10, v3, v4

    const/16 v4, 0x42

    aput v27, v3, v4

    const/16 v4, 0x43

    const v5, 0x40000040    # 2.0000153f

    aput v5, v3, v4

    const/16 v4, 0x44

    aput v27, v3, v4

    const/16 v4, 0x45

    const v5, -0x7ffffffc

    aput v5, v3, v4

    const/16 v4, 0x46

    const v5, -0x7fffff80

    aput v5, v3, v4

    const/16 v4, 0x47

    const v5, -0x7ffffffa

    aput v5, v3, v4

    const/16 v4, 0x48

    aput v29, v3, v4

    const/16 v4, 0x103

    aput v4, v3, v29

    const v4, -0x7ffffff7

    aput v4, v3, v30

    const/16 v4, 0x4b

    const v5, -0x7fffffee

    aput v5, v3, v4

    const/16 v4, 0x4c

    const v5, -0x7ffffdfe

    aput v5, v3, v4

    const/16 v4, 0x4d

    aput v23, v3, v4

    const/16 v4, 0x4e

    const/16 v5, 0x164

    aput v5, v3, v4

    const/16 v4, 0x4f

    const/16 v5, 0x408

    aput v5, v3, v4

    move-object/from16 v31, v2

    move-object/from16 v37, v3

    invoke-direct/range {v31 .. v37}, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;-><init>(IIIII[I)V

    const/4 v3, 0x7

    aput-object v2, v1, v3

    .line 622
    new-instance v2, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;

    const/16 v34, 0x2

    const/16 v36, 0x8

    const/16 v3, 0x50

    new-array v3, v3, [I

    const/4 v4, 0x0

    const v5, -0x1fffffd6

    aput v5, v3, v4

    const v4, 0x20000043

    aput v4, v3, v10

    const v4, -0x4fffffc0

    aput v4, v3, v11

    const v4, -0x2fffffad

    aput v4, v3, v12

    const v4, -0x2fffffde

    aput v4, v3, v13

    const/4 v4, 0x5

    aput v26, v3, v4

    const/4 v4, 0x6

    const v5, 0x60000032

    aput v5, v3, v4

    const/4 v4, 0x7

    const v5, 0x60000043

    aput v5, v3, v4

    const v4, 0x20000040

    aput v4, v3, v15

    const v4, -0x1fffffbe

    aput v4, v3, v16

    const/16 v4, 0xa

    const v5, 0x60000002

    aput v5, v3, v4

    const/16 v4, 0xb

    const v5, -0x7fffffff

    aput v5, v3, v4

    aput v0, v3, v17

    const/16 v4, 0xd

    aput v12, v3, v4

    const/16 v4, 0xe

    const v5, 0x40000052    # 2.0000196f

    aput v5, v3, v4

    const/16 v4, 0xf

    const v5, 0x40000040    # 2.0000153f

    aput v5, v3, v4

    const v4, -0x1fffffae

    aput v4, v3, v19

    const/16 v4, 0x11

    aput v25, v3, v4

    const v4, -0x7fffffc0

    aput v4, v3, v21

    const/16 v4, 0x13

    const v5, 0x20000001

    aput v5, v3, v4

    const v4, 0x20000060

    aput v4, v3, v22

    const/16 v4, 0x15

    const v5, -0x7fffffff

    aput v5, v3, v4

    const/16 v4, 0x16

    const v5, 0x40000042    # 2.0000157f

    aput v5, v3, v4

    const/16 v4, 0x17

    const v5, -0x3fffffbd    # -2.000016f

    aput v5, v3, v4

    const v4, 0x40000022    # 2.000008f

    aput v4, v3, v23

    const/16 v4, 0x19

    aput v12, v3, v4

    const/16 v4, 0x1a

    const v5, 0x40000042    # 2.0000157f

    aput v5, v3, v4

    const/16 v4, 0x1b

    const v5, -0x3fffffbd    # -2.000016f

    aput v5, v3, v4

    const/16 v4, 0x1c

    const v5, -0x3fffffde    # -2.000008f

    aput v5, v3, v4

    const/16 v4, 0x1d

    aput v10, v3, v4

    const/16 v4, 0x1e

    aput v27, v3, v4

    const/16 v4, 0x1f

    const v5, -0x3fffffbd    # -2.000016f

    aput v5, v3, v4

    const v4, 0x40000062    # 2.0000234f

    aput v4, v3, v0

    const/16 v4, 0x21

    const v5, -0x7fffffff

    aput v5, v3, v4

    const/16 v4, 0x22

    const v5, 0x40000042    # 2.0000157f

    aput v5, v3, v4

    const/16 v4, 0x23

    aput v5, v3, v4

    const/16 v4, 0x24

    aput v27, v3, v4

    const/16 v4, 0x25

    aput v11, v3, v4

    const/16 v4, 0x26

    aput v28, v3, v4

    const/16 v4, 0x27

    const v5, -0x7ffffffe

    aput v5, v3, v4

    const/16 v4, 0x28

    aput v24, v3, v4

    const/16 v4, 0x29

    aput v5, v3, v4

    const/16 v4, 0x2a

    const v5, -0x7fffffc0

    aput v5, v3, v4

    const/16 v4, 0x2c

    aput v5, v3, v4

    const/16 v4, 0x2d

    aput v24, v3, v4

    const/16 v4, 0x2e

    aput v28, v3, v4

    const/16 v4, 0x2f

    aput v24, v3, v4

    const/16 v4, 0x30

    aput v28, v3, v4

    const/16 v4, 0x31

    const v5, -0x7ffffffe

    aput v5, v3, v4

    const/16 v4, 0x33

    aput v24, v3, v4

    const/16 v4, 0x34

    aput v24, v3, v4

    const/16 v4, 0x3f

    aput v13, v3, v4

    const/16 v4, 0x80

    aput v4, v3, v28

    const/16 v4, 0x41

    aput v13, v3, v4

    const/16 v4, 0x42

    aput v16, v3, v4

    const/16 v4, 0x43

    const/16 v5, 0x101

    aput v5, v3, v4

    const/16 v4, 0x44

    aput v16, v3, v4

    const/16 v4, 0x45

    aput v21, v3, v4

    const/16 v4, 0x46

    const/16 v5, 0x202

    aput v5, v3, v4

    const/16 v4, 0x47

    const/16 v5, 0x1a

    aput v5, v3, v4

    const/16 v4, 0x48

    const/16 v5, 0x124

    aput v5, v3, v4

    const/16 v4, 0x40c

    aput v4, v3, v29

    const/16 v4, 0x26

    aput v4, v3, v30

    const/16 v4, 0x4b

    aput v30, v3, v4

    const/16 v4, 0x4c

    const/16 v5, 0x80a

    aput v5, v3, v4

    const/16 v4, 0x4d

    const/16 v5, 0x60

    aput v5, v3, v4

    const/16 v4, 0x4e

    const/16 v5, 0x590

    aput v5, v3, v4

    const/16 v4, 0x4f

    const/16 v5, 0x1020

    aput v5, v3, v4

    move-object/from16 v31, v2

    move-object/from16 v37, v3

    invoke-direct/range {v31 .. v37}, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;-><init>(IIIII[I)V

    aput-object v2, v1, v15

    .line 639
    new-instance v2, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;

    const/16 v39, 0x31

    const/16 v40, 0x0

    const/16 v42, 0x9

    const/16 v3, 0x50

    new-array v3, v3, [I

    const/4 v4, 0x0

    const/high16 v5, 0x18000000

    aput v5, v3, v4

    const v4, -0x47fffff6

    aput v4, v3, v10

    const v4, -0x37fffff0

    aput v4, v3, v11

    const v4, 0x2c000010

    aput v4, v3, v12

    const v4, -0xbffffec

    aput v4, v3, v13

    const/4 v4, 0x5

    const v5, -0x4bfffff8

    aput v5, v3, v4

    const/4 v4, 0x6

    const/high16 v5, 0x8000000

    aput v5, v3, v4

    const/4 v4, 0x7

    const v5, -0x67fffff4

    aput v5, v3, v4

    const v4, -0x27fffff0

    aput v4, v3, v15

    const v4, 0x8000010

    aput v4, v3, v16

    const/16 v4, 0xa

    const v5, -0x47fffff0

    aput v5, v3, v4

    const/16 v4, 0xb

    const/high16 v5, -0x68000000

    aput v5, v3, v4

    aput v14, v3, v17

    const/16 v4, 0xd

    aput v15, v3, v4

    const/16 v4, 0xe

    const/high16 v5, -0x40000000    # -2.0f

    aput v5, v3, v4

    const/16 v4, 0xf

    const v5, -0x6fffffec

    aput v5, v3, v4

    const v4, 0x10000010

    aput v4, v3, v19

    const/16 v4, 0x11

    const v5, -0x47ffffec

    aput v5, v3, v4

    const/high16 v4, 0x28000000

    aput v4, v3, v21

    const/16 v4, 0x13

    aput v18, v3, v4

    const/high16 v4, 0x48000000    # 131072.0f

    aput v4, v3, v22

    const/16 v4, 0x15

    const v5, 0x8000018

    aput v5, v3, v4

    const/16 v4, 0x16

    aput v14, v3, v4

    const/16 v4, 0x17

    aput v20, v3, v4

    const v4, -0xffffff0

    aput v4, v3, v23

    const/16 v4, 0x19

    const v5, -0x6ffffff8

    aput v5, v3, v4

    const/16 v4, 0x1a

    const/high16 v5, -0x40000000    # -2.0f

    aput v5, v3, v4

    const/16 v4, 0x1b

    aput v20, v3, v4

    const/16 v4, 0x1c

    const v5, -0xffffff0

    aput v5, v3, v4

    const/16 v4, 0x1d

    const v5, -0x4ffffff8

    aput v5, v3, v4

    const/16 v4, 0x1e

    const/high16 v5, 0x40000000    # 2.0f

    aput v5, v3, v4

    const/16 v4, 0x1f

    const/high16 v5, -0x70000000

    aput v5, v3, v4

    const v4, -0xffffff0

    aput v4, v3, v0

    const/16 v4, 0x21

    const v5, -0x6fffffe8

    aput v5, v3, v4

    const/16 v4, 0x22

    aput v14, v3, v4

    const/16 v4, 0x23

    aput v20, v3, v4

    const/16 v4, 0x24

    aput v20, v3, v4

    const/16 v4, 0x25

    const/high16 v5, -0x70000000

    aput v5, v3, v4

    const/16 v4, 0x26

    aput v24, v3, v4

    const/16 v4, 0x27

    aput v19, v3, v4

    const/16 v4, 0x28

    aput v25, v3, v4

    const/16 v4, 0x29

    aput v26, v3, v4

    const/16 v4, 0x2a

    aput v25, v3, v4

    const/16 v4, 0x2b

    aput v18, v3, v4

    const/16 v4, 0x2d

    aput v18, v3, v4

    const/16 v4, 0x2e

    aput v26, v3, v4

    const/16 v4, 0x2f

    aput v19, v3, v4

    const/16 v4, 0x30

    aput v26, v3, v4

    const/16 v4, 0x31

    aput v19, v3, v4

    const/16 v4, 0x32

    aput v25, v3, v4

    const/16 v4, 0x34

    aput v26, v3, v4

    const/16 v4, 0x35

    aput v26, v3, v4

    aput v10, v3, v28

    const/16 v4, 0x41

    aput v0, v3, v4

    const/16 v4, 0x42

    aput v10, v3, v4

    const/16 v4, 0x43

    aput v27, v3, v4

    const/16 v4, 0x44

    const v5, 0x40000040    # 2.0000153f

    aput v5, v3, v4

    const/16 v4, 0x45

    aput v27, v3, v4

    const/16 v4, 0x46

    const v5, -0x7ffffffc

    aput v5, v3, v4

    const/16 v4, 0x47

    const v5, -0x7fffff80

    aput v5, v3, v4

    const/16 v4, 0x48

    const v5, -0x7ffffffa

    aput v5, v3, v4

    aput v29, v3, v29

    const/16 v4, 0x103

    aput v4, v3, v30

    const/16 v4, 0x4b

    const v5, -0x7ffffff7

    aput v5, v3, v4

    const/16 v4, 0x4c

    const v5, -0x7fffffee

    aput v5, v3, v4

    const/16 v4, 0x4d

    const v5, -0x7ffffdfe

    aput v5, v3, v4

    const/16 v4, 0x4e

    aput v23, v3, v4

    const/16 v4, 0x4f

    const/16 v5, 0x164

    aput v5, v3, v4

    move-object/from16 v37, v2

    move-object/from16 v43, v3

    invoke-direct/range {v37 .. v43}, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;-><init>(IIIII[I)V

    aput-object v2, v1, v16

    .line 656
    new-instance v2, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;

    const/16 v33, 0x31

    const/16 v36, 0xa

    const/16 v3, 0x50

    new-array v3, v3, [I

    const/4 v4, 0x0

    aput v14, v3, v4

    const v4, -0x1fffffd6

    aput v4, v3, v10

    const v4, 0x20000043

    aput v4, v3, v11

    const v4, -0x4fffffc0

    aput v4, v3, v12

    const v4, -0x2fffffad

    aput v4, v3, v13

    const/4 v4, 0x5

    const v5, -0x2fffffde

    aput v5, v3, v4

    const/4 v4, 0x6

    aput v26, v3, v4

    const/4 v4, 0x7

    const v5, 0x60000032

    aput v5, v3, v4

    const v4, 0x60000043

    aput v4, v3, v15

    const v4, 0x20000040

    aput v4, v3, v16

    const/16 v4, 0xa

    const v5, -0x1fffffbe

    aput v5, v3, v4

    const/16 v4, 0xb

    const v5, 0x60000002

    aput v5, v3, v4

    const v4, -0x7fffffff

    aput v4, v3, v17

    const/16 v4, 0xd

    aput v0, v3, v4

    const/16 v4, 0xe

    aput v12, v3, v4

    const/16 v4, 0xf

    const v5, 0x40000052    # 2.0000196f

    aput v5, v3, v4

    const v4, 0x40000040    # 2.0000153f

    aput v4, v3, v19

    const/16 v4, 0x11

    const v5, -0x1fffffae

    aput v5, v3, v4

    aput v25, v3, v21

    const/16 v4, 0x13

    const v5, -0x7fffffc0

    aput v5, v3, v4

    const v4, 0x20000001

    aput v4, v3, v22

    const/16 v4, 0x15

    const v5, 0x20000060

    aput v5, v3, v4

    const/16 v4, 0x16

    const v5, -0x7fffffff

    aput v5, v3, v4

    const/16 v4, 0x17

    const v5, 0x40000042    # 2.0000157f

    aput v5, v3, v4

    const v4, -0x3fffffbd    # -2.000016f

    aput v4, v3, v23

    const/16 v4, 0x19

    const v5, 0x40000022    # 2.000008f

    aput v5, v3, v4

    const/16 v4, 0x1a

    aput v12, v3, v4

    const/16 v4, 0x1b

    const v5, 0x40000042    # 2.0000157f

    aput v5, v3, v4

    const/16 v4, 0x1c

    const v5, -0x3fffffbd    # -2.000016f

    aput v5, v3, v4

    const/16 v4, 0x1d

    const v5, -0x3fffffde    # -2.000008f

    aput v5, v3, v4

    const/16 v4, 0x1e

    aput v10, v3, v4

    const/16 v4, 0x1f

    aput v27, v3, v4

    const v4, -0x3fffffbd    # -2.000016f

    aput v4, v3, v0

    const/16 v4, 0x21

    const v5, 0x40000062    # 2.0000234f

    aput v5, v3, v4

    const/16 v4, 0x22

    const v5, -0x7fffffff

    aput v5, v3, v4

    const/16 v4, 0x23

    const v5, 0x40000042    # 2.0000157f

    aput v5, v3, v4

    const/16 v4, 0x24

    aput v5, v3, v4

    const/16 v4, 0x25

    aput v27, v3, v4

    const/16 v4, 0x26

    aput v11, v3, v4

    const/16 v4, 0x27

    aput v28, v3, v4

    const/16 v4, 0x28

    const v5, -0x7ffffffe

    aput v5, v3, v4

    const/16 v4, 0x29

    aput v24, v3, v4

    const/16 v4, 0x2a

    aput v5, v3, v4

    const/16 v4, 0x2b

    const v5, -0x7fffffc0

    aput v5, v3, v4

    const/16 v4, 0x2d

    aput v5, v3, v4

    const/16 v4, 0x2e

    aput v24, v3, v4

    const/16 v4, 0x2f

    aput v28, v3, v4

    const/16 v4, 0x30

    aput v24, v3, v4

    const/16 v4, 0x31

    aput v28, v3, v4

    const/16 v4, 0x32

    const v5, -0x7ffffffe

    aput v5, v3, v4

    const/16 v4, 0x34

    aput v24, v3, v4

    const/16 v4, 0x35

    aput v24, v3, v4

    aput v13, v3, v28

    const/16 v4, 0x41

    const/16 v5, 0x80

    aput v5, v3, v4

    const/16 v4, 0x42

    aput v13, v3, v4

    const/16 v4, 0x43

    aput v16, v3, v4

    const/16 v4, 0x44

    const/16 v5, 0x101

    aput v5, v3, v4

    const/16 v4, 0x45

    aput v16, v3, v4

    const/16 v4, 0x46

    aput v21, v3, v4

    const/16 v4, 0x47

    const/16 v5, 0x202

    aput v5, v3, v4

    const/16 v4, 0x48

    const/16 v5, 0x1a

    aput v5, v3, v4

    const/16 v4, 0x124

    aput v4, v3, v29

    const/16 v4, 0x40c

    aput v4, v3, v30

    const/16 v4, 0x4b

    const/16 v5, 0x26

    aput v5, v3, v4

    const/16 v4, 0x4c

    aput v30, v3, v4

    const/16 v4, 0x4d

    const/16 v5, 0x80a

    aput v5, v3, v4

    const/16 v4, 0x4e

    const/16 v5, 0x60

    aput v5, v3, v4

    const/16 v4, 0x4f

    const/16 v5, 0x590

    aput v5, v3, v4

    move-object/from16 v31, v2

    move-object/from16 v37, v3

    invoke-direct/range {v31 .. v37}, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;-><init>(IIIII[I)V

    const/16 v3, 0xa

    aput-object v2, v1, v3

    .line 673
    new-instance v2, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;

    const/16 v33, 0x32

    const/16 v34, 0x0

    const/16 v35, 0x41

    const/16 v36, 0xb

    const/16 v3, 0x50

    new-array v3, v3, [I

    const/4 v4, 0x0

    const v5, 0x800000c

    aput v5, v3, v4

    const/high16 v4, 0x18000000

    aput v4, v3, v10

    const v4, -0x47fffff6

    aput v4, v3, v11

    const v4, -0x37fffff0

    aput v4, v3, v12

    const v4, 0x2c000010

    aput v4, v3, v13

    const/4 v4, 0x5

    const v5, -0xbffffec

    aput v5, v3, v4

    const/4 v4, 0x6

    const v5, -0x4bfffff8

    aput v5, v3, v4

    const/4 v4, 0x7

    const/high16 v5, 0x8000000

    aput v5, v3, v4

    const v4, -0x67fffff4

    aput v4, v3, v15

    const v4, -0x27fffff0

    aput v4, v3, v16

    const/16 v4, 0xa

    const v5, 0x8000010

    aput v5, v3, v4

    const/16 v4, 0xb

    const v5, -0x47fffff0

    aput v5, v3, v4

    const/high16 v4, -0x68000000

    aput v4, v3, v17

    const/16 v4, 0xd

    aput v14, v3, v4

    const/16 v4, 0xe

    aput v15, v3, v4

    const/16 v4, 0xf

    const/high16 v5, -0x40000000    # -2.0f

    aput v5, v3, v4

    const v4, -0x6fffffec

    aput v4, v3, v19

    const/16 v4, 0x11

    const v5, 0x10000010

    aput v5, v3, v4

    const v4, -0x47ffffec

    aput v4, v3, v21

    const/16 v4, 0x13

    const/high16 v5, 0x28000000

    aput v5, v3, v4

    aput v18, v3, v22

    const/16 v4, 0x15

    const/high16 v5, 0x48000000    # 131072.0f

    aput v5, v3, v4

    const/16 v4, 0x16

    const v5, 0x8000018

    aput v5, v3, v4

    const/16 v4, 0x17

    aput v14, v3, v4

    aput v20, v3, v23

    const/16 v4, 0x19

    const v5, -0xffffff0

    aput v5, v3, v4

    const/16 v4, 0x1a

    const v5, -0x6ffffff8

    aput v5, v3, v4

    const/16 v4, 0x1b

    const/high16 v5, -0x40000000    # -2.0f

    aput v5, v3, v4

    const/16 v4, 0x1c

    aput v20, v3, v4

    const/16 v4, 0x1d

    const v5, -0xffffff0

    aput v5, v3, v4

    const/16 v4, 0x1e

    const v5, -0x4ffffff8

    aput v5, v3, v4

    const/16 v4, 0x1f

    const/high16 v5, 0x40000000    # 2.0f

    aput v5, v3, v4

    const/high16 v4, -0x70000000

    aput v4, v3, v0

    const/16 v4, 0x21

    const v5, -0xffffff0

    aput v5, v3, v4

    const/16 v4, 0x22

    const v5, -0x6fffffe8

    aput v5, v3, v4

    const/16 v4, 0x23

    aput v14, v3, v4

    const/16 v4, 0x24

    aput v20, v3, v4

    const/16 v4, 0x25

    aput v20, v3, v4

    const/16 v4, 0x26

    const/high16 v5, -0x70000000

    aput v5, v3, v4

    const/16 v4, 0x27

    aput v24, v3, v4

    const/16 v4, 0x28

    aput v19, v3, v4

    const/16 v4, 0x29

    aput v25, v3, v4

    const/16 v4, 0x2a

    aput v26, v3, v4

    const/16 v4, 0x2b

    aput v25, v3, v4

    const/16 v4, 0x2c

    aput v18, v3, v4

    const/16 v4, 0x2e

    aput v18, v3, v4

    const/16 v4, 0x2f

    aput v26, v3, v4

    const/16 v4, 0x30

    aput v19, v3, v4

    const/16 v4, 0x31

    aput v26, v3, v4

    const/16 v4, 0x32

    aput v19, v3, v4

    const/16 v4, 0x33

    aput v25, v3, v4

    const/16 v4, 0x35

    aput v26, v3, v4

    const/16 v4, 0x36

    aput v26, v3, v4

    const/16 v4, 0x41

    aput v10, v3, v4

    const/16 v4, 0x42

    aput v0, v3, v4

    const/16 v4, 0x43

    aput v10, v3, v4

    const/16 v4, 0x44

    aput v27, v3, v4

    const/16 v4, 0x45

    const v5, 0x40000040    # 2.0000153f

    aput v5, v3, v4

    const/16 v4, 0x46

    aput v27, v3, v4

    const/16 v4, 0x47

    const v5, -0x7ffffffc

    aput v5, v3, v4

    const/16 v4, 0x48

    const v5, -0x7fffff80

    aput v5, v3, v4

    const v4, -0x7ffffffa

    aput v4, v3, v29

    aput v29, v3, v30

    const/16 v4, 0x4b

    const/16 v5, 0x103

    aput v5, v3, v4

    const/16 v4, 0x4c

    const v5, -0x7ffffff7

    aput v5, v3, v4

    const/16 v4, 0x4d

    const v5, -0x7fffffee

    aput v5, v3, v4

    const/16 v4, 0x4e

    const v5, -0x7ffffdfe

    aput v5, v3, v4

    const/16 v4, 0x4f

    aput v23, v3, v4

    move-object/from16 v31, v2

    move-object/from16 v37, v3

    invoke-direct/range {v31 .. v37}, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;-><init>(IIIII[I)V

    const/16 v3, 0xb

    aput-object v2, v1, v3

    .line 690
    new-instance v2, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;

    const/16 v34, 0x2

    const/16 v36, 0xc

    const/16 v3, 0x50

    new-array v3, v3, [I

    const/4 v4, 0x0

    const v5, 0x20000030

    aput v5, v3, v4

    aput v14, v3, v10

    const v4, -0x1fffffd6

    aput v4, v3, v11

    const v4, 0x20000043

    aput v4, v3, v12

    const v4, -0x4fffffc0

    aput v4, v3, v13

    const/4 v4, 0x5

    const v5, -0x2fffffad

    aput v5, v3, v4

    const/4 v4, 0x6

    const v5, -0x2fffffde

    aput v5, v3, v4

    const/4 v4, 0x7

    aput v26, v3, v4

    const v4, 0x60000032

    aput v4, v3, v15

    const v4, 0x60000043

    aput v4, v3, v16

    const/16 v4, 0xa

    const v5, 0x20000040

    aput v5, v3, v4

    const/16 v4, 0xb

    const v5, -0x1fffffbe

    aput v5, v3, v4

    const v4, 0x60000002

    aput v4, v3, v17

    const/16 v4, 0xd

    const v5, -0x7fffffff

    aput v5, v3, v4

    const/16 v4, 0xe

    aput v0, v3, v4

    const/16 v4, 0xf

    aput v12, v3, v4

    const v4, 0x40000052    # 2.0000196f

    aput v4, v3, v19

    const/16 v4, 0x11

    const v5, 0x40000040    # 2.0000153f

    aput v5, v3, v4

    const v4, -0x1fffffae

    aput v4, v3, v21

    const/16 v4, 0x13

    aput v25, v3, v4

    const v4, -0x7fffffc0

    aput v4, v3, v22

    const/16 v4, 0x15

    const v5, 0x20000001

    aput v5, v3, v4

    const/16 v4, 0x16

    const v5, 0x20000060

    aput v5, v3, v4

    const/16 v4, 0x17

    const v5, -0x7fffffff

    aput v5, v3, v4

    const v4, 0x40000042    # 2.0000157f

    aput v4, v3, v23

    const/16 v4, 0x19

    const v5, -0x3fffffbd    # -2.000016f

    aput v5, v3, v4

    const/16 v4, 0x1a

    const v5, 0x40000022    # 2.000008f

    aput v5, v3, v4

    const/16 v4, 0x1b

    aput v12, v3, v4

    const/16 v4, 0x1c

    const v5, 0x40000042    # 2.0000157f

    aput v5, v3, v4

    const/16 v4, 0x1d

    const v5, -0x3fffffbd    # -2.000016f

    aput v5, v3, v4

    const/16 v4, 0x1e

    const v5, -0x3fffffde    # -2.000008f

    aput v5, v3, v4

    const/16 v4, 0x1f

    aput v10, v3, v4

    aput v27, v3, v0

    const/16 v4, 0x21

    const v5, -0x3fffffbd    # -2.000016f

    aput v5, v3, v4

    const/16 v4, 0x22

    const v5, 0x40000062    # 2.0000234f

    aput v5, v3, v4

    const/16 v4, 0x23

    const v5, -0x7fffffff

    aput v5, v3, v4

    const/16 v4, 0x24

    const v5, 0x40000042    # 2.0000157f

    aput v5, v3, v4

    const/16 v4, 0x25

    aput v5, v3, v4

    const/16 v4, 0x26

    aput v27, v3, v4

    const/16 v4, 0x27

    aput v11, v3, v4

    const/16 v4, 0x28

    aput v28, v3, v4

    const/16 v4, 0x29

    const v5, -0x7ffffffe

    aput v5, v3, v4

    const/16 v4, 0x2a

    aput v24, v3, v4

    const/16 v4, 0x2b

    aput v5, v3, v4

    const/16 v4, 0x2c

    const v5, -0x7fffffc0

    aput v5, v3, v4

    const/16 v4, 0x2e

    aput v5, v3, v4

    const/16 v4, 0x2f

    aput v24, v3, v4

    const/16 v4, 0x30

    aput v28, v3, v4

    const/16 v4, 0x31

    aput v24, v3, v4

    const/16 v4, 0x32

    aput v28, v3, v4

    const/16 v4, 0x33

    const v5, -0x7ffffffe

    aput v5, v3, v4

    const/16 v4, 0x35

    aput v24, v3, v4

    const/16 v4, 0x36

    aput v24, v3, v4

    const/16 v4, 0x41

    aput v13, v3, v4

    const/16 v4, 0x42

    const/16 v5, 0x80

    aput v5, v3, v4

    const/16 v4, 0x43

    aput v13, v3, v4

    const/16 v4, 0x44

    aput v16, v3, v4

    const/16 v4, 0x45

    const/16 v5, 0x101

    aput v5, v3, v4

    const/16 v4, 0x46

    aput v16, v3, v4

    const/16 v4, 0x47

    aput v21, v3, v4

    const/16 v4, 0x48

    const/16 v5, 0x202

    aput v5, v3, v4

    const/16 v4, 0x1a

    aput v4, v3, v29

    const/16 v4, 0x124

    aput v4, v3, v30

    const/16 v4, 0x4b

    const/16 v5, 0x40c

    aput v5, v3, v4

    const/16 v4, 0x4c

    const/16 v5, 0x26

    aput v5, v3, v4

    const/16 v4, 0x4d

    aput v30, v3, v4

    const/16 v4, 0x4e

    const/16 v5, 0x80a

    aput v5, v3, v4

    const/16 v4, 0x4f

    const/16 v5, 0x60

    aput v5, v3, v4

    move-object/from16 v31, v2

    move-object/from16 v37, v3

    invoke-direct/range {v31 .. v37}, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;-><init>(IIIII[I)V

    aput-object v2, v1, v17

    .line 707
    new-instance v2, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;

    const/16 v39, 0x33

    const/16 v41, 0x41

    const/16 v42, 0xd

    const/16 v3, 0x50

    new-array v3, v3, [I

    const/4 v4, 0x0

    const/high16 v5, -0x18000000

    aput v5, v3, v4

    const v4, 0x800000c

    aput v4, v3, v10

    const/high16 v4, 0x18000000

    aput v4, v3, v11

    const v4, -0x47fffff6

    aput v4, v3, v12

    const v4, -0x37fffff0

    aput v4, v3, v13

    const/4 v4, 0x5

    const v5, 0x2c000010

    aput v5, v3, v4

    const/4 v4, 0x6

    const v5, -0xbffffec

    aput v5, v3, v4

    const/4 v4, 0x7

    const v5, -0x4bfffff8

    aput v5, v3, v4

    const/high16 v4, 0x8000000

    aput v4, v3, v15

    const v4, -0x67fffff4

    aput v4, v3, v16

    const/16 v4, 0xa

    const v5, -0x27fffff0

    aput v5, v3, v4

    const/16 v4, 0xb

    const v5, 0x8000010

    aput v5, v3, v4

    const v4, -0x47fffff0

    aput v4, v3, v17

    const/16 v4, 0xd

    const/high16 v5, -0x68000000

    aput v5, v3, v4

    const/16 v4, 0xe

    aput v14, v3, v4

    const/16 v4, 0xf

    aput v15, v3, v4

    const/high16 v4, -0x40000000    # -2.0f

    aput v4, v3, v19

    const/16 v4, 0x11

    const v5, -0x6fffffec

    aput v5, v3, v4

    const v4, 0x10000010

    aput v4, v3, v21

    const/16 v4, 0x13

    const v5, -0x47ffffec

    aput v5, v3, v4

    const/high16 v4, 0x28000000

    aput v4, v3, v22

    const/16 v4, 0x15

    aput v18, v3, v4

    const/16 v4, 0x16

    const/high16 v5, 0x48000000    # 131072.0f

    aput v5, v3, v4

    const/16 v4, 0x17

    const v5, 0x8000018

    aput v5, v3, v4

    aput v14, v3, v23

    const/16 v4, 0x19

    aput v20, v3, v4

    const/16 v4, 0x1a

    const v5, -0xffffff0

    aput v5, v3, v4

    const/16 v4, 0x1b

    const v5, -0x6ffffff8

    aput v5, v3, v4

    const/16 v4, 0x1c

    const/high16 v5, -0x40000000    # -2.0f

    aput v5, v3, v4

    const/16 v4, 0x1d

    aput v20, v3, v4

    const/16 v4, 0x1e

    const v5, -0xffffff0

    aput v5, v3, v4

    const/16 v4, 0x1f

    const v5, -0x4ffffff8

    aput v5, v3, v4

    const/high16 v4, 0x40000000    # 2.0f

    aput v4, v3, v0

    const/16 v4, 0x21

    const/high16 v5, -0x70000000

    aput v5, v3, v4

    const/16 v4, 0x22

    const v5, -0xffffff0

    aput v5, v3, v4

    const/16 v4, 0x23

    const v5, -0x6fffffe8

    aput v5, v3, v4

    const/16 v4, 0x24

    aput v14, v3, v4

    const/16 v4, 0x25

    aput v20, v3, v4

    const/16 v4, 0x26

    aput v20, v3, v4

    const/16 v4, 0x27

    const/high16 v5, -0x70000000

    aput v5, v3, v4

    const/16 v4, 0x28

    aput v24, v3, v4

    const/16 v4, 0x29

    aput v19, v3, v4

    const/16 v4, 0x2a

    aput v25, v3, v4

    const/16 v4, 0x2b

    aput v26, v3, v4

    const/16 v4, 0x2c

    aput v25, v3, v4

    const/16 v4, 0x2d

    aput v18, v3, v4

    const/16 v4, 0x2f

    aput v18, v3, v4

    const/16 v4, 0x30

    aput v26, v3, v4

    const/16 v4, 0x31

    aput v19, v3, v4

    const/16 v4, 0x32

    aput v26, v3, v4

    const/16 v4, 0x33

    aput v19, v3, v4

    const/16 v4, 0x34

    aput v25, v3, v4

    const/16 v4, 0x36

    aput v26, v3, v4

    const/16 v4, 0x37

    aput v26, v3, v4

    const/16 v4, 0x42

    aput v10, v3, v4

    const/16 v4, 0x43

    aput v0, v3, v4

    const/16 v4, 0x44

    aput v10, v3, v4

    const/16 v4, 0x45

    aput v27, v3, v4

    const/16 v4, 0x46

    const v5, 0x40000040    # 2.0000153f

    aput v5, v3, v4

    const/16 v4, 0x47

    aput v27, v3, v4

    const/16 v4, 0x48

    const v5, -0x7ffffffc

    aput v5, v3, v4

    const v4, -0x7fffff80

    aput v4, v3, v29

    const v4, -0x7ffffffa

    aput v4, v3, v30

    const/16 v4, 0x4b

    aput v29, v3, v4

    const/16 v4, 0x4c

    const/16 v5, 0x103

    aput v5, v3, v4

    const/16 v4, 0x4d

    const v5, -0x7ffffff7

    aput v5, v3, v4

    const/16 v4, 0x4e

    const v5, -0x7fffffee

    aput v5, v3, v4

    const/16 v4, 0x4f

    const v5, -0x7ffffdfe

    aput v5, v3, v4

    move-object/from16 v37, v2

    move-object/from16 v43, v3

    invoke-direct/range {v37 .. v43}, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;-><init>(IIIII[I)V

    const/16 v3, 0xd

    aput-object v2, v1, v3

    .line 724
    new-instance v2, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;

    const/16 v33, 0x33

    const/16 v36, 0xe

    const/16 v3, 0x50

    new-array v3, v3, [I

    const/4 v4, 0x0

    const v5, -0x5ffffffd

    aput v5, v3, v4

    const v4, 0x20000030

    aput v4, v3, v10

    aput v14, v3, v11

    const v4, -0x1fffffd6

    aput v4, v3, v12

    const v4, 0x20000043

    aput v4, v3, v13

    const/4 v4, 0x5

    const v5, -0x4fffffc0

    aput v5, v3, v4

    const/4 v4, 0x6

    const v5, -0x2fffffad

    aput v5, v3, v4

    const/4 v4, 0x7

    const v5, -0x2fffffde

    aput v5, v3, v4

    aput v26, v3, v15

    const v4, 0x60000032

    aput v4, v3, v16

    const/16 v4, 0xa

    const v5, 0x60000043

    aput v5, v3, v4

    const/16 v4, 0xb

    const v5, 0x20000040

    aput v5, v3, v4

    const v4, -0x1fffffbe

    aput v4, v3, v17

    const/16 v4, 0xd

    const v5, 0x60000002

    aput v5, v3, v4

    const/16 v4, 0xe

    const v5, -0x7fffffff

    aput v5, v3, v4

    const/16 v4, 0xf

    aput v0, v3, v4

    aput v12, v3, v19

    const/16 v4, 0x11

    const v5, 0x40000052    # 2.0000196f

    aput v5, v3, v4

    const v4, 0x40000040    # 2.0000153f

    aput v4, v3, v21

    const/16 v4, 0x13

    const v5, -0x1fffffae

    aput v5, v3, v4

    aput v25, v3, v22

    const/16 v4, 0x15

    const v5, -0x7fffffc0

    aput v5, v3, v4

    const/16 v4, 0x16

    const v5, 0x20000001

    aput v5, v3, v4

    const/16 v4, 0x17

    const v5, 0x20000060

    aput v5, v3, v4

    const v4, -0x7fffffff

    aput v4, v3, v23

    const/16 v4, 0x19

    const v5, 0x40000042    # 2.0000157f

    aput v5, v3, v4

    const/16 v4, 0x1a

    const v5, -0x3fffffbd    # -2.000016f

    aput v5, v3, v4

    const/16 v4, 0x1b

    const v5, 0x40000022    # 2.000008f

    aput v5, v3, v4

    const/16 v4, 0x1c

    aput v12, v3, v4

    const/16 v4, 0x1d

    const v5, 0x40000042    # 2.0000157f

    aput v5, v3, v4

    const/16 v4, 0x1e

    const v5, -0x3fffffbd    # -2.000016f

    aput v5, v3, v4

    const/16 v4, 0x1f

    const v5, -0x3fffffde    # -2.000008f

    aput v5, v3, v4

    aput v10, v3, v0

    const/16 v4, 0x21

    aput v27, v3, v4

    const/16 v4, 0x22

    const v5, -0x3fffffbd    # -2.000016f

    aput v5, v3, v4

    const/16 v4, 0x23

    const v5, 0x40000062    # 2.0000234f

    aput v5, v3, v4

    const/16 v4, 0x24

    const v5, -0x7fffffff

    aput v5, v3, v4

    const/16 v4, 0x25

    const v5, 0x40000042    # 2.0000157f

    aput v5, v3, v4

    const/16 v4, 0x26

    aput v5, v3, v4

    const/16 v4, 0x27

    aput v27, v3, v4

    const/16 v4, 0x28

    aput v11, v3, v4

    const/16 v4, 0x29

    aput v28, v3, v4

    const/16 v4, 0x2a

    const v5, -0x7ffffffe

    aput v5, v3, v4

    const/16 v4, 0x2b

    aput v24, v3, v4

    const/16 v4, 0x2c

    aput v5, v3, v4

    const/16 v4, 0x2d

    const v5, -0x7fffffc0

    aput v5, v3, v4

    const/16 v4, 0x2f

    aput v5, v3, v4

    const/16 v4, 0x30

    aput v24, v3, v4

    const/16 v4, 0x31

    aput v28, v3, v4

    const/16 v4, 0x32

    aput v24, v3, v4

    const/16 v4, 0x33

    aput v28, v3, v4

    const/16 v4, 0x34

    const v5, -0x7ffffffe

    aput v5, v3, v4

    const/16 v4, 0x36

    aput v24, v3, v4

    const/16 v4, 0x37

    aput v24, v3, v4

    const/16 v4, 0x42

    aput v13, v3, v4

    const/16 v4, 0x43

    const/16 v5, 0x80

    aput v5, v3, v4

    const/16 v4, 0x44

    aput v13, v3, v4

    const/16 v4, 0x45

    aput v16, v3, v4

    const/16 v4, 0x46

    const/16 v5, 0x101

    aput v5, v3, v4

    const/16 v4, 0x47

    aput v16, v3, v4

    const/16 v4, 0x48

    aput v21, v3, v4

    const/16 v4, 0x202

    aput v4, v3, v29

    const/16 v4, 0x1a

    aput v4, v3, v30

    const/16 v4, 0x4b

    const/16 v5, 0x124

    aput v5, v3, v4

    const/16 v4, 0x4c

    const/16 v5, 0x40c

    aput v5, v3, v4

    const/16 v4, 0x4d

    const/16 v5, 0x26

    aput v5, v3, v4

    const/16 v4, 0x4e

    aput v30, v3, v4

    const/16 v4, 0x4f

    const/16 v5, 0x80a

    aput v5, v3, v4

    move-object/from16 v31, v2

    move-object/from16 v37, v3

    invoke-direct/range {v31 .. v37}, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;-><init>(IIIII[I)V

    const/16 v3, 0xe

    aput-object v2, v1, v3

    .line 741
    new-instance v2, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;

    const/16 v33, 0x34

    const/16 v34, 0x0

    const/16 v36, 0xf

    const/16 v3, 0x50

    new-array v3, v3, [I

    const/4 v4, 0x0

    const v5, 0x4000010

    aput v5, v3, v4

    const/high16 v4, -0x18000000

    aput v4, v3, v10

    const v4, 0x800000c

    aput v4, v3, v11

    const/high16 v4, 0x18000000

    aput v4, v3, v12

    const v4, -0x47fffff6

    aput v4, v3, v13

    const/4 v4, 0x5

    const v5, -0x37fffff0

    aput v5, v3, v4

    const/4 v4, 0x6

    const v5, 0x2c000010

    aput v5, v3, v4

    const/4 v4, 0x7

    const v5, -0xbffffec

    aput v5, v3, v4

    const v4, -0x4bfffff8

    aput v4, v3, v15

    const/high16 v4, 0x8000000

    aput v4, v3, v16

    const/16 v4, 0xa

    const v5, -0x67fffff4

    aput v5, v3, v4

    const/16 v4, 0xb

    const v5, -0x27fffff0

    aput v5, v3, v4

    const v4, 0x8000010

    aput v4, v3, v17

    const/16 v4, 0xd

    const v5, -0x47fffff0

    aput v5, v3, v4

    const/16 v4, 0xe

    const/high16 v5, -0x68000000

    aput v5, v3, v4

    const/16 v4, 0xf

    aput v14, v3, v4

    aput v15, v3, v19

    const/16 v4, 0x11

    const/high16 v5, -0x40000000    # -2.0f

    aput v5, v3, v4

    const v4, -0x6fffffec

    aput v4, v3, v21

    const/16 v4, 0x13

    const v5, 0x10000010

    aput v5, v3, v4

    const v4, -0x47ffffec

    aput v4, v3, v22

    const/16 v4, 0x15

    const/high16 v5, 0x28000000

    aput v5, v3, v4

    const/16 v4, 0x16

    aput v18, v3, v4

    const/16 v4, 0x17

    const/high16 v5, 0x48000000    # 131072.0f

    aput v5, v3, v4

    const v4, 0x8000018

    aput v4, v3, v23

    const/16 v4, 0x19

    aput v14, v3, v4

    const/16 v4, 0x1a

    aput v20, v3, v4

    const/16 v4, 0x1b

    const v5, -0xffffff0

    aput v5, v3, v4

    const/16 v4, 0x1c

    const v5, -0x6ffffff8

    aput v5, v3, v4

    const/16 v4, 0x1d

    const/high16 v5, -0x40000000    # -2.0f

    aput v5, v3, v4

    const/16 v4, 0x1e

    aput v20, v3, v4

    const/16 v4, 0x1f

    const v5, -0xffffff0

    aput v5, v3, v4

    const v4, -0x4ffffff8

    aput v4, v3, v0

    const/16 v4, 0x21

    const/high16 v5, 0x40000000    # 2.0f

    aput v5, v3, v4

    const/16 v4, 0x22

    const/high16 v5, -0x70000000

    aput v5, v3, v4

    const/16 v4, 0x23

    const v5, -0xffffff0

    aput v5, v3, v4

    const/16 v4, 0x24

    const v5, -0x6fffffe8

    aput v5, v3, v4

    const/16 v4, 0x25

    aput v14, v3, v4

    const/16 v4, 0x26

    aput v20, v3, v4

    const/16 v4, 0x27

    aput v20, v3, v4

    const/16 v4, 0x28

    const/high16 v5, -0x70000000

    aput v5, v3, v4

    const/16 v4, 0x29

    aput v24, v3, v4

    const/16 v4, 0x2a

    aput v19, v3, v4

    const/16 v4, 0x2b

    aput v25, v3, v4

    const/16 v4, 0x2c

    aput v26, v3, v4

    const/16 v4, 0x2d

    aput v25, v3, v4

    const/16 v4, 0x2e

    aput v18, v3, v4

    const/16 v4, 0x30

    aput v18, v3, v4

    const/16 v4, 0x31

    aput v26, v3, v4

    const/16 v4, 0x32

    aput v19, v3, v4

    const/16 v4, 0x33

    aput v26, v3, v4

    const/16 v4, 0x34

    aput v19, v3, v4

    const/16 v4, 0x35

    aput v25, v3, v4

    const/16 v4, 0x37

    aput v26, v3, v4

    const/16 v4, 0x38

    aput v26, v3, v4

    const/16 v4, 0x43

    aput v10, v3, v4

    const/16 v4, 0x44

    aput v0, v3, v4

    const/16 v4, 0x45

    aput v10, v3, v4

    const/16 v4, 0x46

    aput v27, v3, v4

    const/16 v4, 0x47

    const v5, 0x40000040    # 2.0000153f

    aput v5, v3, v4

    const/16 v4, 0x48

    aput v27, v3, v4

    const v4, -0x7ffffffc

    aput v4, v3, v29

    const v4, -0x7fffff80

    aput v4, v3, v30

    const/16 v4, 0x4b

    const v5, -0x7ffffffa

    aput v5, v3, v4

    const/16 v4, 0x4c

    aput v29, v3, v4

    const/16 v4, 0x4d

    const/16 v5, 0x103

    aput v5, v3, v4

    const/16 v4, 0x4e

    const v5, -0x7ffffff7

    aput v5, v3, v4

    const/16 v4, 0x4f

    const v5, -0x7fffffee

    aput v5, v3, v4

    move-object/from16 v31, v2

    move-object/from16 v37, v3

    invoke-direct/range {v31 .. v37}, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;-><init>(IIIII[I)V

    const/16 v3, 0xf

    aput-object v2, v1, v3

    .line 758
    new-instance v2, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;

    const/16 v32, 0x2

    const/16 v33, 0x2d

    const/16 v35, 0x3a

    const/16 v36, 0x10

    const/16 v3, 0x50

    new-array v3, v3, [I

    const/4 v4, 0x0

    const v5, -0x13ffffec

    aput v5, v3, v4

    const v4, 0xc000002

    aput v4, v3, v10

    const v4, -0x3ffffff0    # -2.0000038f

    aput v4, v3, v11

    const v4, -0x4bffffe4

    aput v4, v3, v12

    const v4, 0x2c000004

    aput v4, v3, v13

    const/4 v4, 0x5

    const v5, -0x43ffffe8

    aput v5, v3, v4

    const/4 v4, 0x6

    const v5, -0x4ffffff0

    aput v5, v3, v4

    const/4 v4, 0x7

    aput v17, v3, v4

    const v4, -0x47fffff0

    aput v4, v3, v15

    const v4, 0x8000018

    aput v4, v3, v16

    const/16 v4, 0xa

    const v5, 0x78000010

    aput v5, v3, v4

    const/16 v4, 0xb

    const v5, 0x8000014

    aput v5, v3, v4

    const v4, 0x70000010

    aput v4, v3, v17

    const/16 v4, 0xd

    const v5, -0x47ffffe4

    aput v5, v3, v4

    const/16 v4, 0xe

    const/high16 v5, -0x18000000

    aput v5, v3, v4

    const/16 v4, 0xf

    const v5, -0x4ffffffc

    aput v5, v3, v4

    const v4, 0x58000010

    aput v4, v3, v19

    const/16 v4, 0x11

    const v5, -0x4ffffff4

    aput v5, v3, v4

    const/high16 v4, 0x48000000    # 131072.0f

    aput v4, v3, v21

    const/16 v4, 0x13

    const/high16 v5, -0x50000000

    aput v5, v3, v4

    const v4, -0x47fffff0

    aput v4, v3, v22

    const/16 v4, 0x15

    const v5, -0x67fffff0

    aput v5, v3, v4

    const/16 v4, 0x16

    aput v25, v3, v4

    const/16 v4, 0x19

    aput v26, v3, v4

    const/16 v4, 0x1a

    aput v24, v3, v4

    const/16 v4, 0x1b

    aput v19, v3, v4

    const/16 v4, 0x1d

    aput v18, v3, v4

    const/16 v4, 0x1e

    aput v26, v3, v4

    const/16 v4, 0x1f

    aput v19, v3, v4

    aput v14, v3, v0

    const/16 v4, 0x21

    aput v23, v3, v4

    const/16 v4, 0x22

    const/high16 v5, -0x20000000

    aput v5, v3, v4

    const/16 v4, 0x23

    const/high16 v5, -0x70000000

    aput v5, v3, v4

    const/16 v4, 0x24

    const v5, 0x30000010

    aput v5, v3, v4

    const/16 v4, 0x25

    const/high16 v5, -0x50000000

    aput v5, v3, v4

    const/16 v4, 0x26

    aput v26, v3, v4

    const/16 v4, 0x27

    aput v26, v3, v4

    const/16 v4, 0x28

    aput v25, v3, v4

    const/16 v4, 0x29

    aput v19, v3, v4

    const/16 v4, 0x2a

    aput v24, v3, v4

    const/16 v4, 0x2b

    aput v26, v3, v4

    const/16 v4, 0x2c

    aput v26, v3, v4

    const/16 v4, 0x2d

    aput v26, v3, v4

    const/16 v4, 0x2e

    aput v24, v3, v4

    const/16 v4, 0x2f

    aput v19, v3, v4

    const/16 v4, 0x31

    aput v18, v3, v4

    const/16 v4, 0x32

    aput v25, v3, v4

    const/16 v4, 0x34

    aput v26, v3, v4

    const/16 v4, 0x35

    aput v26, v3, v4

    const/16 v4, 0x3c

    aput v10, v3, v4

    const/16 v4, 0x3d

    aput v0, v3, v4

    const/16 v4, 0x3e

    aput v10, v3, v4

    const/16 v4, 0x3f

    aput v27, v3, v4

    const v4, 0x40000041    # 2.0000155f

    aput v4, v3, v28

    const/16 v4, 0x41

    const v5, 0x40000022    # 2.000008f

    aput v5, v3, v4

    const/16 v4, 0x42

    const v5, -0x7ffffffb

    aput v5, v3, v4

    const/16 v4, 0x43

    const v5, -0x3fffff7e    # -2.000031f

    aput v5, v3, v4

    const/16 v4, 0x44

    const v5, -0x3fffffba    # -2.0000167f

    aput v5, v3, v4

    const/16 v4, 0x45

    const v5, 0x4000004b    # 2.000018f

    aput v5, v3, v4

    const/16 v4, 0x46

    const v5, -0x7ffffef9

    aput v5, v3, v4

    const/16 v4, 0x47

    const/16 v5, 0x89

    aput v5, v3, v4

    const/16 v4, 0x48

    aput v22, v3, v4

    const v4, -0x7ffffdb5

    aput v4, v3, v29

    const/16 v4, 0x11b

    aput v4, v3, v30

    const/16 v4, 0x4b

    const v5, -0x7ffffe93

    aput v5, v3, v4

    const/16 v4, 0x4c

    const v5, -0x7ffffbe6

    aput v5, v3, v4

    const/16 v4, 0x4d

    const/16 v5, 0x2e4

    aput v5, v3, v4

    const/16 v4, 0x4e

    const v5, -0x7fffffac

    aput v5, v3, v4

    const/16 v4, 0x4f

    const/16 v5, 0x967

    aput v5, v3, v4

    move-object/from16 v31, v2

    move-object/from16 v37, v3

    invoke-direct/range {v31 .. v37}, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;-><init>(IIIII[I)V

    aput-object v2, v1, v19

    .line 775
    new-instance v2, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;

    const/16 v38, 0x2

    const/16 v39, 0x2e

    const/16 v41, 0x3a

    const/16 v42, 0x11

    const/16 v3, 0x50

    new-array v3, v3, [I

    const/4 v4, 0x0

    const v5, 0x2400001c

    aput v5, v3, v4

    const v4, -0x13ffffec

    aput v4, v3, v10

    const v4, 0xc000002

    aput v4, v3, v11

    const v4, -0x3ffffff0    # -2.0000038f

    aput v4, v3, v12

    const v4, -0x4bffffe4

    aput v4, v3, v13

    const/4 v4, 0x5

    const v5, 0x2c000004

    aput v5, v3, v4

    const/4 v4, 0x6

    const v5, -0x43ffffe8

    aput v5, v3, v4

    const/4 v4, 0x7

    const v5, -0x4ffffff0

    aput v5, v3, v4

    aput v17, v3, v15

    const v4, -0x47fffff0

    aput v4, v3, v16

    const/16 v4, 0xa

    const v5, 0x8000018

    aput v5, v3, v4

    const/16 v4, 0xb

    const v5, 0x78000010

    aput v5, v3, v4

    const v4, 0x8000014

    aput v4, v3, v17

    const/16 v4, 0xd

    const v5, 0x70000010

    aput v5, v3, v4

    const/16 v4, 0xe

    const v5, -0x47ffffe4

    aput v5, v3, v4

    const/16 v4, 0xf

    const/high16 v5, -0x18000000

    aput v5, v3, v4

    const v4, -0x4ffffffc

    aput v4, v3, v19

    const/16 v4, 0x11

    const v5, 0x58000010

    aput v5, v3, v4

    const v4, -0x4ffffff4

    aput v4, v3, v21

    const/16 v4, 0x13

    const/high16 v5, 0x48000000    # 131072.0f

    aput v5, v3, v4

    const/high16 v4, -0x50000000

    aput v4, v3, v22

    const/16 v4, 0x15

    const v5, -0x47fffff0

    aput v5, v3, v4

    const/16 v4, 0x16

    const v5, -0x67fffff0

    aput v5, v3, v4

    const/16 v4, 0x17

    aput v25, v3, v4

    const/16 v4, 0x1a

    aput v26, v3, v4

    const/16 v4, 0x1b

    aput v24, v3, v4

    const/16 v4, 0x1c

    aput v19, v3, v4

    const/16 v4, 0x1e

    aput v18, v3, v4

    const/16 v4, 0x1f

    aput v26, v3, v4

    aput v19, v3, v0

    const/16 v4, 0x21

    aput v14, v3, v4

    const/16 v4, 0x22

    aput v23, v3, v4

    const/16 v4, 0x23

    const/high16 v5, -0x20000000

    aput v5, v3, v4

    const/16 v4, 0x24

    const/high16 v5, -0x70000000

    aput v5, v3, v4

    const/16 v4, 0x25

    const v5, 0x30000010

    aput v5, v3, v4

    const/16 v4, 0x26

    const/high16 v5, -0x50000000

    aput v5, v3, v4

    const/16 v4, 0x27

    aput v26, v3, v4

    const/16 v4, 0x28

    aput v26, v3, v4

    const/16 v4, 0x29

    aput v25, v3, v4

    const/16 v4, 0x2a

    aput v19, v3, v4

    const/16 v4, 0x2b

    aput v24, v3, v4

    const/16 v4, 0x2c

    aput v26, v3, v4

    const/16 v4, 0x2d

    aput v26, v3, v4

    const/16 v4, 0x2e

    aput v26, v3, v4

    const/16 v4, 0x2f

    aput v24, v3, v4

    const/16 v4, 0x30

    aput v19, v3, v4

    const/16 v4, 0x32

    aput v18, v3, v4

    const/16 v4, 0x33

    aput v25, v3, v4

    const/16 v4, 0x35

    aput v26, v3, v4

    const/16 v4, 0x36

    aput v26, v3, v4

    const/16 v4, 0x3d

    aput v10, v3, v4

    const/16 v4, 0x3e

    aput v0, v3, v4

    const/16 v4, 0x3f

    aput v10, v3, v4

    aput v27, v3, v28

    const/16 v4, 0x41

    const v5, 0x40000041    # 2.0000155f

    aput v5, v3, v4

    const/16 v4, 0x42

    const v5, 0x40000022    # 2.000008f

    aput v5, v3, v4

    const/16 v4, 0x43

    const v5, -0x7ffffffb

    aput v5, v3, v4

    const/16 v4, 0x44

    const v5, -0x3fffff7e    # -2.000031f

    aput v5, v3, v4

    const/16 v4, 0x45

    const v5, -0x3fffffba    # -2.0000167f

    aput v5, v3, v4

    const/16 v4, 0x46

    const v5, 0x4000004b    # 2.000018f

    aput v5, v3, v4

    const/16 v4, 0x47

    const v5, -0x7ffffef9

    aput v5, v3, v4

    const/16 v4, 0x48

    const/16 v5, 0x89

    aput v5, v3, v4

    aput v22, v3, v29

    const v4, -0x7ffffdb5

    aput v4, v3, v30

    const/16 v4, 0x4b

    const/16 v5, 0x11b

    aput v5, v3, v4

    const/16 v4, 0x4c

    const v5, -0x7ffffe93

    aput v5, v3, v4

    const/16 v4, 0x4d

    const v5, -0x7ffffbe6

    aput v5, v3, v4

    const/16 v4, 0x4e

    const/16 v5, 0x2e4

    aput v5, v3, v4

    const/16 v4, 0x4f

    const v5, -0x7fffffac

    aput v5, v3, v4

    move-object/from16 v37, v2

    move-object/from16 v43, v3

    invoke-direct/range {v37 .. v43}, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;-><init>(IIIII[I)V

    const/16 v3, 0x11

    aput-object v2, v1, v3

    .line 792
    new-instance v2, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;

    const/16 v33, 0x2e

    const/16 v34, 0x2

    const/16 v36, 0x12

    const/16 v3, 0x50

    new-array v3, v3, [I

    const/4 v4, 0x0

    const v5, -0x6fffff90

    aput v5, v3, v4

    const v4, -0x4fffffad

    aput v4, v3, v10

    const v4, 0x30000008

    aput v4, v3, v11

    const/16 v4, 0x43

    aput v4, v3, v12

    const v4, -0x2fffff8e

    aput v4, v3, v13

    const/4 v4, 0x5

    const v5, -0x4ffffff0

    aput v5, v3, v4

    const/4 v4, 0x6

    const v5, -0xfffff9e

    aput v5, v3, v4

    const/4 v4, 0x7

    const v5, -0x3fffffbe    # -2.0000157f

    aput v5, v3, v4

    const/16 v4, 0x30

    aput v4, v3, v15

    const v4, -0x1fffffbe

    aput v4, v3, v16

    const/16 v4, 0xa

    const v5, 0x20000060

    aput v5, v3, v4

    const/16 v4, 0xb

    const v5, -0x1fffffbf

    aput v5, v3, v4

    const v4, 0x20000050

    aput v4, v3, v17

    const/16 v4, 0xd

    const v5, -0x3fffffbf    # -2.0000155f

    aput v5, v3, v4

    const/16 v4, 0xe

    const v5, -0x1fffff8e

    aput v5, v3, v4

    const/16 v4, 0xf

    const v5, -0x5ffffffd

    aput v5, v3, v4

    const v4, -0x3fffffee    # -2.0000043f

    aput v4, v3, v19

    const/16 v4, 0x11

    const v5, 0x60000041

    aput v5, v3, v4

    const v4, -0x3fffffce    # -2.000012f

    aput v4, v3, v21

    const/16 v4, 0x13

    const v5, 0x20000001

    aput v5, v3, v4

    const v4, -0x3ffffffe    # -2.0000005f

    aput v4, v3, v22

    const/16 v4, 0x15

    const v5, -0x1fffffbe

    aput v5, v3, v4

    const/16 v4, 0x16

    const v5, 0x60000042

    aput v5, v3, v4

    const/16 v4, 0x17

    const v5, -0x7ffffffe

    aput v5, v3, v4

    const/16 v4, 0x1a

    aput v24, v3, v4

    const/16 v4, 0x1b

    aput v11, v3, v4

    const/16 v4, 0x1c

    aput v28, v3, v4

    const/16 v4, 0x1e

    const v5, -0x7fffffc0

    aput v5, v3, v4

    const/16 v4, 0x1f

    aput v24, v3, v4

    aput v28, v3, v0

    const/16 v4, 0x21

    const v5, -0x7fffffff

    aput v5, v3, v4

    const/16 v4, 0x22

    const/16 v5, 0x60

    aput v5, v3, v4

    const/16 v4, 0x23

    const v5, -0x7ffffffd

    aput v5, v3, v4

    const/16 v4, 0x24

    aput v27, v3, v4

    const/16 v4, 0x25

    const v5, -0x3fffffc0    # -2.0000153f

    aput v5, v3, v4

    const/16 v4, 0x26

    const v5, -0x3ffffffe    # -2.0000005f

    aput v5, v3, v4

    const/16 v4, 0x27

    aput v24, v3, v4

    const/16 v4, 0x28

    aput v24, v3, v4

    const/16 v4, 0x29

    const v5, -0x7ffffffe

    aput v5, v3, v4

    const/16 v4, 0x2a

    aput v28, v3, v4

    const/16 v4, 0x2b

    aput v11, v3, v4

    const/16 v4, 0x2c

    aput v24, v3, v4

    const/16 v4, 0x2d

    aput v24, v3, v4

    const/16 v4, 0x2e

    aput v24, v3, v4

    const/16 v4, 0x2f

    aput v11, v3, v4

    const/16 v4, 0x30

    aput v28, v3, v4

    const/16 v4, 0x32

    const v5, -0x7fffffc0

    aput v5, v3, v4

    const/16 v4, 0x33

    const v5, -0x7ffffffe

    aput v5, v3, v4

    const/16 v4, 0x35

    aput v24, v3, v4

    const/16 v4, 0x36

    aput v24, v3, v4

    const/16 v4, 0x3d

    aput v13, v3, v4

    const/16 v4, 0x3e

    const/16 v5, 0x80

    aput v5, v3, v4

    const/16 v4, 0x3f

    aput v13, v3, v4

    aput v16, v3, v28

    const/16 v4, 0x41

    const/16 v5, 0x105

    aput v5, v3, v4

    const/16 v4, 0x42

    const/16 v5, 0x89

    aput v5, v3, v4

    const/16 v4, 0x43

    const/16 v5, 0x16

    aput v5, v3, v4

    const/16 v4, 0x44

    const/16 v5, 0x20b

    aput v5, v3, v4

    const/16 v4, 0x45

    const/16 v5, 0x11b

    aput v5, v3, v4

    const/16 v4, 0x46

    const/16 v5, 0x12d

    aput v5, v3, v4

    const/16 v4, 0x47

    const/16 v5, 0x41e

    aput v5, v3, v4

    const/16 v4, 0x48

    const/16 v5, 0x224

    aput v5, v3, v4

    const/16 v4, 0x50

    aput v4, v3, v29

    const/16 v4, 0x92e

    aput v4, v3, v30

    const/16 v4, 0x4b

    const/16 v5, 0x46c

    aput v5, v3, v4

    const/16 v4, 0x4c

    const/16 v5, 0x5b6

    aput v5, v3, v4

    const/16 v4, 0x4d

    const/16 v5, 0x106a

    aput v5, v3, v4

    const/16 v4, 0x4e

    const/16 v5, 0xb90

    aput v5, v3, v4

    const/16 v4, 0x4f

    const/16 v5, 0x152

    aput v5, v3, v4

    move-object/from16 v31, v2

    move-object/from16 v37, v3

    invoke-direct/range {v31 .. v37}, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;-><init>(IIIII[I)V

    aput-object v2, v1, v21

    .line 809
    new-instance v2, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;

    const/16 v39, 0x2f

    const/16 v42, 0x13

    const/16 v3, 0x50

    new-array v3, v3, [I

    const/4 v4, 0x0

    aput v18, v3, v4

    const v4, 0x2400001c

    aput v4, v3, v10

    const v4, -0x13ffffec

    aput v4, v3, v11

    const v4, 0xc000002

    aput v4, v3, v12

    const v4, -0x3ffffff0    # -2.0000038f

    aput v4, v3, v13

    const/4 v4, 0x5

    const v5, -0x4bffffe4

    aput v5, v3, v4

    const/4 v4, 0x6

    const v5, 0x2c000004

    aput v5, v3, v4

    const/4 v4, 0x7

    const v5, -0x43ffffe8

    aput v5, v3, v4

    const v4, -0x4ffffff0

    aput v4, v3, v15

    aput v17, v3, v16

    const/16 v4, 0xa

    const v5, -0x47fffff0

    aput v5, v3, v4

    const/16 v4, 0xb

    const v5, 0x8000018

    aput v5, v3, v4

    const v4, 0x78000010

    aput v4, v3, v17

    const/16 v4, 0xd

    const v5, 0x8000014

    aput v5, v3, v4

    const/16 v4, 0xe

    const v5, 0x70000010

    aput v5, v3, v4

    const/16 v4, 0xf

    const v5, -0x47ffffe4

    aput v5, v3, v4

    const/high16 v4, -0x18000000

    aput v4, v3, v19

    const/16 v4, 0x11

    const v5, -0x4ffffffc

    aput v5, v3, v4

    const v4, 0x58000010

    aput v4, v3, v21

    const/16 v4, 0x13

    const v5, -0x4ffffff4

    aput v5, v3, v4

    const/high16 v4, 0x48000000    # 131072.0f

    aput v4, v3, v22

    const/16 v4, 0x15

    const/high16 v5, -0x50000000

    aput v5, v3, v4

    const/16 v4, 0x16

    const v5, -0x47fffff0

    aput v5, v3, v4

    const/16 v4, 0x17

    const v5, -0x67fffff0

    aput v5, v3, v4

    aput v25, v3, v23

    const/16 v4, 0x1b

    aput v26, v3, v4

    const/16 v4, 0x1c

    aput v24, v3, v4

    const/16 v4, 0x1d

    aput v19, v3, v4

    const/16 v4, 0x1f

    aput v18, v3, v4

    aput v26, v3, v0

    const/16 v4, 0x21

    aput v19, v3, v4

    const/16 v4, 0x22

    aput v14, v3, v4

    const/16 v4, 0x23

    aput v23, v3, v4

    const/16 v4, 0x24

    const/high16 v5, -0x20000000

    aput v5, v3, v4

    const/16 v4, 0x25

    const/high16 v5, -0x70000000

    aput v5, v3, v4

    const/16 v4, 0x26

    const v5, 0x30000010

    aput v5, v3, v4

    const/16 v4, 0x27

    const/high16 v5, -0x50000000

    aput v5, v3, v4

    const/16 v4, 0x28

    aput v26, v3, v4

    const/16 v4, 0x29

    aput v26, v3, v4

    const/16 v4, 0x2a

    aput v25, v3, v4

    const/16 v4, 0x2b

    aput v19, v3, v4

    const/16 v4, 0x2c

    aput v24, v3, v4

    const/16 v4, 0x2d

    aput v26, v3, v4

    const/16 v4, 0x2e

    aput v26, v3, v4

    const/16 v4, 0x2f

    aput v26, v3, v4

    const/16 v4, 0x30

    aput v24, v3, v4

    const/16 v4, 0x31

    aput v19, v3, v4

    const/16 v4, 0x33

    aput v18, v3, v4

    const/16 v4, 0x34

    aput v25, v3, v4

    const/16 v4, 0x36

    aput v26, v3, v4

    const/16 v4, 0x37

    aput v26, v3, v4

    const/16 v4, 0x3e

    aput v10, v3, v4

    const/16 v4, 0x3f

    aput v0, v3, v4

    aput v10, v3, v28

    const/16 v4, 0x41

    aput v27, v3, v4

    const/16 v4, 0x42

    const v5, 0x40000041    # 2.0000155f

    aput v5, v3, v4

    const/16 v4, 0x43

    const v5, 0x40000022    # 2.000008f

    aput v5, v3, v4

    const/16 v4, 0x44

    const v5, -0x7ffffffb

    aput v5, v3, v4

    const/16 v4, 0x45

    const v5, -0x3fffff7e    # -2.000031f

    aput v5, v3, v4

    const/16 v4, 0x46

    const v5, -0x3fffffba    # -2.0000167f

    aput v5, v3, v4

    const/16 v4, 0x47

    const v5, 0x4000004b    # 2.000018f

    aput v5, v3, v4

    const/16 v4, 0x48

    const v5, -0x7ffffef9

    aput v5, v3, v4

    const/16 v4, 0x89

    aput v4, v3, v29

    aput v22, v3, v30

    const/16 v4, 0x4b

    const v5, -0x7ffffdb5

    aput v5, v3, v4

    const/16 v4, 0x4c

    const/16 v5, 0x11b

    aput v5, v3, v4

    const/16 v4, 0x4d

    const v5, -0x7ffffe93

    aput v5, v3, v4

    const/16 v4, 0x4e

    const v5, -0x7ffffbe6

    aput v5, v3, v4

    const/16 v4, 0x4f

    const/16 v5, 0x2e4

    aput v5, v3, v4

    move-object/from16 v37, v2

    move-object/from16 v43, v3

    invoke-direct/range {v37 .. v43}, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;-><init>(IIIII[I)V

    const/16 v3, 0x13

    aput-object v2, v1, v3

    .line 826
    new-instance v2, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;

    const/16 v33, 0x30

    const/16 v34, 0x0

    const/16 v36, 0x14

    const/16 v3, 0x50

    new-array v3, v3, [I

    const/4 v4, 0x0

    const v5, -0x43ffffe6

    aput v5, v3, v4

    aput v18, v3, v10

    const v4, 0x2400001c

    aput v4, v3, v11

    const v4, -0x13ffffec

    aput v4, v3, v12

    const v4, 0xc000002

    aput v4, v3, v13

    const/4 v4, 0x5

    const v5, -0x3ffffff0    # -2.0000038f

    aput v5, v3, v4

    const/4 v4, 0x6

    const v5, -0x4bffffe4

    aput v5, v3, v4

    const/4 v4, 0x7

    const v5, 0x2c000004

    aput v5, v3, v4

    const v4, -0x43ffffe8

    aput v4, v3, v15

    const v4, -0x4ffffff0

    aput v4, v3, v16

    const/16 v4, 0xa

    aput v17, v3, v4

    const/16 v4, 0xb

    const v5, -0x47fffff0

    aput v5, v3, v4

    const v4, 0x8000018

    aput v4, v3, v17

    const/16 v4, 0xd

    const v5, 0x78000010

    aput v5, v3, v4

    const/16 v4, 0xe

    const v5, 0x8000014

    aput v5, v3, v4

    const/16 v4, 0xf

    const v5, 0x70000010

    aput v5, v3, v4

    const v4, -0x47ffffe4

    aput v4, v3, v19

    const/16 v4, 0x11

    const/high16 v5, -0x18000000

    aput v5, v3, v4

    const v4, -0x4ffffffc

    aput v4, v3, v21

    const/16 v4, 0x13

    const v5, 0x58000010

    aput v5, v3, v4

    const v4, -0x4ffffff4

    aput v4, v3, v22

    const/16 v4, 0x15

    const/high16 v5, 0x48000000    # 131072.0f

    aput v5, v3, v4

    const/16 v4, 0x16

    const/high16 v5, -0x50000000

    aput v5, v3, v4

    const/16 v4, 0x17

    const v5, -0x47fffff0

    aput v5, v3, v4

    const v4, -0x67fffff0

    aput v4, v3, v23

    const/16 v4, 0x19

    aput v25, v3, v4

    const/16 v4, 0x1c

    aput v26, v3, v4

    const/16 v4, 0x1d

    aput v24, v3, v4

    const/16 v4, 0x1e

    aput v19, v3, v4

    aput v18, v3, v0

    const/16 v4, 0x21

    aput v26, v3, v4

    const/16 v4, 0x22

    aput v19, v3, v4

    const/16 v4, 0x23

    aput v14, v3, v4

    const/16 v4, 0x24

    aput v23, v3, v4

    const/16 v4, 0x25

    const/high16 v5, -0x20000000

    aput v5, v3, v4

    const/16 v4, 0x26

    const/high16 v5, -0x70000000

    aput v5, v3, v4

    const/16 v4, 0x27

    const v5, 0x30000010

    aput v5, v3, v4

    const/16 v4, 0x28

    const/high16 v5, -0x50000000

    aput v5, v3, v4

    const/16 v4, 0x29

    aput v26, v3, v4

    const/16 v4, 0x2a

    aput v26, v3, v4

    const/16 v4, 0x2b

    aput v25, v3, v4

    const/16 v4, 0x2c

    aput v19, v3, v4

    const/16 v4, 0x2d

    aput v24, v3, v4

    const/16 v4, 0x2e

    aput v26, v3, v4

    const/16 v4, 0x2f

    aput v26, v3, v4

    const/16 v4, 0x30

    aput v26, v3, v4

    const/16 v4, 0x31

    aput v24, v3, v4

    const/16 v4, 0x32

    aput v19, v3, v4

    const/16 v4, 0x34

    aput v18, v3, v4

    const/16 v4, 0x35

    aput v25, v3, v4

    const/16 v4, 0x37

    aput v26, v3, v4

    const/16 v4, 0x38

    aput v26, v3, v4

    const/16 v4, 0x3f

    aput v10, v3, v4

    aput v0, v3, v28

    const/16 v4, 0x41

    aput v10, v3, v4

    const/16 v4, 0x42

    aput v27, v3, v4

    const/16 v4, 0x43

    const v5, 0x40000041    # 2.0000155f

    aput v5, v3, v4

    const/16 v4, 0x44

    const v5, 0x40000022    # 2.000008f

    aput v5, v3, v4

    const/16 v4, 0x45

    const v5, -0x7ffffffb

    aput v5, v3, v4

    const/16 v4, 0x46

    const v5, -0x3fffff7e    # -2.000031f

    aput v5, v3, v4

    const/16 v4, 0x47

    const v5, -0x3fffffba    # -2.0000167f

    aput v5, v3, v4

    const/16 v4, 0x48

    const v5, 0x4000004b    # 2.000018f

    aput v5, v3, v4

    const v4, -0x7ffffef9

    aput v4, v3, v29

    const/16 v4, 0x89

    aput v4, v3, v30

    const/16 v4, 0x4b

    aput v22, v3, v4

    const/16 v4, 0x4c

    const v5, -0x7ffffdb5

    aput v5, v3, v4

    const/16 v4, 0x4d

    const/16 v5, 0x11b

    aput v5, v3, v4

    const/16 v4, 0x4e

    const v5, -0x7ffffe93

    aput v5, v3, v4

    const/16 v4, 0x4f

    const v5, -0x7ffffbe6

    aput v5, v3, v4

    move-object/from16 v31, v2

    move-object/from16 v37, v3

    invoke-direct/range {v31 .. v37}, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;-><init>(IIIII[I)V

    aput-object v2, v1, v22

    .line 843
    new-instance v2, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;

    const/16 v39, 0x31

    const/16 v42, 0x15

    const/16 v3, 0x50

    new-array v3, v3, [I

    const/4 v4, 0x0

    const v5, 0x3c000004

    aput v5, v3, v4

    const v4, -0x43ffffe6

    aput v4, v3, v10

    aput v18, v3, v11

    const v4, 0x2400001c

    aput v4, v3, v12

    const v4, -0x13ffffec

    aput v4, v3, v13

    const/4 v4, 0x5

    const v5, 0xc000002

    aput v5, v3, v4

    const/4 v4, 0x6

    const v5, -0x3ffffff0    # -2.0000038f

    aput v5, v3, v4

    const/4 v4, 0x7

    const v5, -0x4bffffe4

    aput v5, v3, v4

    const v4, 0x2c000004

    aput v4, v3, v15

    const v4, -0x43ffffe8

    aput v4, v3, v16

    const/16 v4, 0xa

    const v5, -0x4ffffff0

    aput v5, v3, v4

    const/16 v4, 0xb

    aput v17, v3, v4

    const v4, -0x47fffff0

    aput v4, v3, v17

    const/16 v4, 0xd

    const v5, 0x8000018

    aput v5, v3, v4

    const/16 v4, 0xe

    const v5, 0x78000010

    aput v5, v3, v4

    const/16 v4, 0xf

    const v5, 0x8000014

    aput v5, v3, v4

    const v4, 0x70000010

    aput v4, v3, v19

    const/16 v4, 0x11

    const v5, -0x47ffffe4

    aput v5, v3, v4

    const/high16 v4, -0x18000000

    aput v4, v3, v21

    const/16 v4, 0x13

    const v5, -0x4ffffffc

    aput v5, v3, v4

    const v4, 0x58000010

    aput v4, v3, v22

    const/16 v4, 0x15

    const v5, -0x4ffffff4

    aput v5, v3, v4

    const/16 v4, 0x16

    const/high16 v5, 0x48000000    # 131072.0f

    aput v5, v3, v4

    const/16 v4, 0x17

    const/high16 v5, -0x50000000

    aput v5, v3, v4

    const v4, -0x47fffff0

    aput v4, v3, v23

    const/16 v4, 0x19

    const v5, -0x67fffff0

    aput v5, v3, v4

    const/16 v4, 0x1a

    aput v25, v3, v4

    const/16 v4, 0x1d

    aput v26, v3, v4

    const/16 v4, 0x1e

    aput v24, v3, v4

    const/16 v4, 0x1f

    aput v19, v3, v4

    const/16 v4, 0x21

    aput v18, v3, v4

    const/16 v4, 0x22

    aput v26, v3, v4

    const/16 v4, 0x23

    aput v19, v3, v4

    const/16 v4, 0x24

    aput v14, v3, v4

    const/16 v4, 0x25

    aput v23, v3, v4

    const/16 v4, 0x26

    const/high16 v5, -0x20000000

    aput v5, v3, v4

    const/16 v4, 0x27

    const/high16 v5, -0x70000000

    aput v5, v3, v4

    const/16 v4, 0x28

    const v5, 0x30000010

    aput v5, v3, v4

    const/16 v4, 0x29

    const/high16 v5, -0x50000000

    aput v5, v3, v4

    const/16 v4, 0x2a

    aput v26, v3, v4

    const/16 v4, 0x2b

    aput v26, v3, v4

    const/16 v4, 0x2c

    aput v25, v3, v4

    const/16 v4, 0x2d

    aput v19, v3, v4

    const/16 v4, 0x2e

    aput v24, v3, v4

    const/16 v4, 0x2f

    aput v26, v3, v4

    const/16 v4, 0x30

    aput v26, v3, v4

    const/16 v4, 0x31

    aput v26, v3, v4

    const/16 v4, 0x32

    aput v24, v3, v4

    const/16 v4, 0x33

    aput v19, v3, v4

    const/16 v4, 0x35

    aput v18, v3, v4

    const/16 v4, 0x36

    aput v25, v3, v4

    const/16 v4, 0x38

    aput v26, v3, v4

    const/16 v4, 0x39

    aput v26, v3, v4

    aput v10, v3, v28

    const/16 v4, 0x41

    aput v0, v3, v4

    const/16 v4, 0x42

    aput v10, v3, v4

    const/16 v4, 0x43

    aput v27, v3, v4

    const/16 v4, 0x44

    const v5, 0x40000041    # 2.0000155f

    aput v5, v3, v4

    const/16 v4, 0x45

    const v5, 0x40000022    # 2.000008f

    aput v5, v3, v4

    const/16 v4, 0x46

    const v5, -0x7ffffffb

    aput v5, v3, v4

    const/16 v4, 0x47

    const v5, -0x3fffff7e    # -2.000031f

    aput v5, v3, v4

    const/16 v4, 0x48

    const v5, -0x3fffffba    # -2.0000167f

    aput v5, v3, v4

    const v4, 0x4000004b    # 2.000018f

    aput v4, v3, v29

    const v4, -0x7ffffef9

    aput v4, v3, v30

    const/16 v4, 0x4b

    const/16 v5, 0x89

    aput v5, v3, v4

    const/16 v4, 0x4c

    aput v22, v3, v4

    const/16 v4, 0x4d

    const v5, -0x7ffffdb5

    aput v5, v3, v4

    const/16 v4, 0x4e

    const/16 v5, 0x11b

    aput v5, v3, v4

    const/16 v4, 0x4f

    const v5, -0x7ffffe93

    aput v5, v3, v4

    move-object/from16 v37, v2

    move-object/from16 v43, v3

    invoke-direct/range {v37 .. v43}, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;-><init>(IIIII[I)V

    const/16 v3, 0x15

    aput-object v2, v1, v3

    .line 860
    new-instance v2, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;

    const/16 v33, 0x31

    const/16 v34, 0x2

    const/16 v36, 0x16

    const/16 v3, 0x50

    new-array v3, v3, [I

    const/4 v4, 0x0

    const v5, -0xffffff0

    aput v5, v3, v4

    const v4, -0xfffff96

    aput v4, v3, v10

    const v4, -0x7fffffc0

    aput v4, v3, v11

    const v4, -0x6fffff90

    aput v4, v3, v12

    const v4, -0x4fffffad

    aput v4, v3, v13

    const/4 v4, 0x5

    const v5, 0x30000008

    aput v5, v3, v4

    const/4 v4, 0x6

    const/16 v5, 0x43

    aput v5, v3, v4

    const/4 v4, 0x7

    const v5, -0x2fffff8e

    aput v5, v3, v4

    const v4, -0x4ffffff0

    aput v4, v3, v15

    const v4, -0xfffff9e

    aput v4, v3, v16

    const/16 v4, 0xa

    const v5, -0x3fffffbe    # -2.0000157f

    aput v5, v3, v4

    const/16 v4, 0xb

    const/16 v5, 0x30

    aput v5, v3, v4

    const v4, -0x1fffffbe

    aput v4, v3, v17

    const/16 v4, 0xd

    const v5, 0x20000060

    aput v5, v3, v4

    const/16 v4, 0xe

    const v5, -0x1fffffbf

    aput v5, v3, v4

    const/16 v4, 0xf

    const v5, 0x20000050

    aput v5, v3, v4

    const v4, -0x3fffffbf    # -2.0000155f

    aput v4, v3, v19

    const/16 v4, 0x11

    const v5, -0x1fffff8e

    aput v5, v3, v4

    const v4, -0x5ffffffd

    aput v4, v3, v21

    const/16 v4, 0x13

    const v5, -0x3fffffee    # -2.0000043f

    aput v5, v3, v4

    const v4, 0x60000041

    aput v4, v3, v22

    const/16 v4, 0x15

    const v5, -0x3fffffce    # -2.000012f

    aput v5, v3, v4

    const/16 v4, 0x16

    const v5, 0x20000001

    aput v5, v3, v4

    const/16 v4, 0x17

    const v5, -0x3ffffffe    # -2.0000005f

    aput v5, v3, v4

    const v4, -0x1fffffbe

    aput v4, v3, v23

    const/16 v4, 0x19

    const v5, 0x60000042

    aput v5, v3, v4

    const/16 v4, 0x1a

    const v5, -0x7ffffffe

    aput v5, v3, v4

    const/16 v4, 0x1d

    aput v24, v3, v4

    const/16 v4, 0x1e

    aput v11, v3, v4

    const/16 v4, 0x1f

    aput v28, v3, v4

    const/16 v4, 0x21

    const v5, -0x7fffffc0

    aput v5, v3, v4

    const/16 v4, 0x22

    aput v24, v3, v4

    const/16 v4, 0x23

    aput v28, v3, v4

    const/16 v4, 0x24

    const v5, -0x7fffffff

    aput v5, v3, v4

    const/16 v4, 0x25

    const/16 v5, 0x60

    aput v5, v3, v4

    const/16 v4, 0x26

    const v5, -0x7ffffffd

    aput v5, v3, v4

    const/16 v4, 0x27

    aput v27, v3, v4

    const/16 v4, 0x28

    const v5, -0x3fffffc0    # -2.0000153f

    aput v5, v3, v4

    const/16 v4, 0x29

    const v5, -0x3ffffffe    # -2.0000005f

    aput v5, v3, v4

    const/16 v4, 0x2a

    aput v24, v3, v4

    const/16 v4, 0x2b

    aput v24, v3, v4

    const/16 v4, 0x2c

    const v5, -0x7ffffffe

    aput v5, v3, v4

    const/16 v4, 0x2d

    aput v28, v3, v4

    const/16 v4, 0x2e

    aput v11, v3, v4

    const/16 v4, 0x2f

    aput v24, v3, v4

    const/16 v4, 0x30

    aput v24, v3, v4

    const/16 v4, 0x31

    aput v24, v3, v4

    const/16 v4, 0x32

    aput v11, v3, v4

    const/16 v4, 0x33

    aput v28, v3, v4

    const/16 v4, 0x35

    const v5, -0x7fffffc0

    aput v5, v3, v4

    const/16 v4, 0x36

    const v5, -0x7ffffffe

    aput v5, v3, v4

    const/16 v4, 0x38

    aput v24, v3, v4

    const/16 v4, 0x39

    aput v24, v3, v4

    aput v13, v3, v28

    const/16 v4, 0x41

    const/16 v5, 0x80

    aput v5, v3, v4

    const/16 v4, 0x42

    aput v13, v3, v4

    const/16 v4, 0x43

    aput v16, v3, v4

    const/16 v4, 0x44

    const/16 v5, 0x105

    aput v5, v3, v4

    const/16 v4, 0x45

    const/16 v5, 0x89

    aput v5, v3, v4

    const/16 v4, 0x46

    const/16 v5, 0x16

    aput v5, v3, v4

    const/16 v4, 0x47

    const/16 v5, 0x20b

    aput v5, v3, v4

    const/16 v4, 0x48

    const/16 v5, 0x11b

    aput v5, v3, v4

    const/16 v4, 0x12d

    aput v4, v3, v29

    const/16 v4, 0x41e

    aput v4, v3, v30

    const/16 v4, 0x4b

    const/16 v5, 0x224

    aput v5, v3, v4

    const/16 v4, 0x4c

    const/16 v5, 0x50

    aput v5, v3, v4

    const/16 v4, 0x4d

    const/16 v5, 0x92e

    aput v5, v3, v4

    const/16 v4, 0x4e

    const/16 v5, 0x46c

    aput v5, v3, v4

    const/16 v4, 0x4f

    const/16 v5, 0x5b6

    aput v5, v3, v4

    move-object/from16 v31, v2

    move-object/from16 v37, v3

    invoke-direct/range {v31 .. v37}, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;-><init>(IIIII[I)V

    const/16 v3, 0x16

    aput-object v2, v1, v3

    .line 877
    new-instance v2, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;

    const/16 v33, 0x32

    const/16 v34, 0x0

    const/16 v35, 0x41

    const/16 v36, 0x17

    const/16 v3, 0x50

    new-array v3, v3, [I

    const/4 v4, 0x0

    const v5, -0x4bffffe4

    aput v5, v3, v4

    const v4, 0x3c000004

    aput v4, v3, v10

    const v4, -0x43ffffe6

    aput v4, v3, v11

    aput v18, v3, v12

    const v4, 0x2400001c

    aput v4, v3, v13

    const/4 v4, 0x5

    const v5, -0x13ffffec

    aput v5, v3, v4

    const/4 v4, 0x6

    const v5, 0xc000002

    aput v5, v3, v4

    const/4 v4, 0x7

    const v5, -0x3ffffff0    # -2.0000038f

    aput v5, v3, v4

    const v4, -0x4bffffe4

    aput v4, v3, v15

    const v4, 0x2c000004

    aput v4, v3, v16

    const/16 v4, 0xa

    const v5, -0x43ffffe8

    aput v5, v3, v4

    const/16 v4, 0xb

    const v5, -0x4ffffff0

    aput v5, v3, v4

    aput v17, v3, v17

    const/16 v4, 0xd

    const v5, -0x47fffff0

    aput v5, v3, v4

    const/16 v4, 0xe

    const v5, 0x8000018

    aput v5, v3, v4

    const/16 v4, 0xf

    const v5, 0x78000010

    aput v5, v3, v4

    const v4, 0x8000014

    aput v4, v3, v19

    const/16 v4, 0x11

    const v5, 0x70000010

    aput v5, v3, v4

    const v4, -0x47ffffe4

    aput v4, v3, v21

    const/16 v4, 0x13

    const/high16 v5, -0x18000000

    aput v5, v3, v4

    const v4, -0x4ffffffc

    aput v4, v3, v22

    const/16 v4, 0x15

    const v5, 0x58000010

    aput v5, v3, v4

    const/16 v4, 0x16

    const v5, -0x4ffffff4

    aput v5, v3, v4

    const/16 v4, 0x17

    const/high16 v5, 0x48000000    # 131072.0f

    aput v5, v3, v4

    const/high16 v4, -0x50000000

    aput v4, v3, v23

    const/16 v4, 0x19

    const v5, -0x47fffff0

    aput v5, v3, v4

    const/16 v4, 0x1a

    const v5, -0x67fffff0

    aput v5, v3, v4

    const/16 v4, 0x1b

    aput v25, v3, v4

    const/16 v4, 0x1e

    aput v26, v3, v4

    const/16 v4, 0x1f

    aput v24, v3, v4

    aput v19, v3, v0

    const/16 v4, 0x22

    aput v18, v3, v4

    const/16 v4, 0x23

    aput v26, v3, v4

    const/16 v4, 0x24

    aput v19, v3, v4

    const/16 v4, 0x25

    aput v14, v3, v4

    const/16 v4, 0x26

    aput v23, v3, v4

    const/16 v4, 0x27

    const/high16 v5, -0x20000000

    aput v5, v3, v4

    const/16 v4, 0x28

    const/high16 v5, -0x70000000

    aput v5, v3, v4

    const/16 v4, 0x29

    const v5, 0x30000010

    aput v5, v3, v4

    const/16 v4, 0x2a

    const/high16 v5, -0x50000000

    aput v5, v3, v4

    const/16 v4, 0x2b

    aput v26, v3, v4

    const/16 v4, 0x2c

    aput v26, v3, v4

    const/16 v4, 0x2d

    aput v25, v3, v4

    const/16 v4, 0x2e

    aput v19, v3, v4

    const/16 v4, 0x2f

    aput v24, v3, v4

    const/16 v4, 0x30

    aput v26, v3, v4

    const/16 v4, 0x31

    aput v26, v3, v4

    const/16 v4, 0x32

    aput v26, v3, v4

    const/16 v4, 0x33

    aput v24, v3, v4

    const/16 v4, 0x34

    aput v19, v3, v4

    const/16 v4, 0x36

    aput v18, v3, v4

    const/16 v4, 0x37

    aput v25, v3, v4

    const/16 v4, 0x39

    aput v26, v3, v4

    const/16 v4, 0x3a

    aput v26, v3, v4

    const/16 v4, 0x41

    aput v10, v3, v4

    const/16 v4, 0x42

    aput v0, v3, v4

    const/16 v4, 0x43

    aput v10, v3, v4

    const/16 v4, 0x44

    aput v27, v3, v4

    const/16 v4, 0x45

    const v5, 0x40000041    # 2.0000155f

    aput v5, v3, v4

    const/16 v4, 0x46

    const v5, 0x40000022    # 2.000008f

    aput v5, v3, v4

    const/16 v4, 0x47

    const v5, -0x7ffffffb

    aput v5, v3, v4

    const/16 v4, 0x48

    const v5, -0x3fffff7e    # -2.000031f

    aput v5, v3, v4

    const v4, -0x3fffffba    # -2.0000167f

    aput v4, v3, v29

    const v4, 0x4000004b    # 2.000018f

    aput v4, v3, v30

    const/16 v4, 0x4b

    const v5, -0x7ffffef9

    aput v5, v3, v4

    const/16 v4, 0x4c

    const/16 v5, 0x89

    aput v5, v3, v4

    const/16 v4, 0x4d

    aput v22, v3, v4

    const/16 v4, 0x4e

    const v5, -0x7ffffdb5

    aput v5, v3, v4

    const/16 v4, 0x4f

    const/16 v5, 0x11b

    aput v5, v3, v4

    move-object/from16 v31, v2

    move-object/from16 v37, v3

    invoke-direct/range {v31 .. v37}, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;-><init>(IIIII[I)V

    const/16 v3, 0x17

    aput-object v2, v1, v3

    .line 894
    new-instance v2, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;

    const/16 v34, 0x2

    const/16 v36, 0x18

    const/16 v3, 0x50

    new-array v3, v3, [I

    const/4 v4, 0x0

    const v5, -0x2fffff8e

    aput v5, v3, v4

    const v4, -0xffffff0

    aput v4, v3, v10

    const v4, -0xfffff96

    aput v4, v3, v11

    const v4, -0x7fffffc0

    aput v4, v3, v12

    const v4, -0x6fffff90

    aput v4, v3, v13

    const/4 v4, 0x5

    const v5, -0x4fffffad

    aput v5, v3, v4

    const/4 v4, 0x6

    const v5, 0x30000008

    aput v5, v3, v4

    const/4 v4, 0x7

    const/16 v5, 0x43

    aput v5, v3, v4

    const v4, -0x2fffff8e

    aput v4, v3, v15

    const v4, -0x4ffffff0

    aput v4, v3, v16

    const/16 v4, 0xa

    const v5, -0xfffff9e

    aput v5, v3, v4

    const/16 v4, 0xb

    const v5, -0x3fffffbe    # -2.0000157f

    aput v5, v3, v4

    const/16 v4, 0x30

    aput v4, v3, v17

    const/16 v4, 0xd

    const v5, -0x1fffffbe

    aput v5, v3, v4

    const/16 v4, 0xe

    const v5, 0x20000060

    aput v5, v3, v4

    const/16 v4, 0xf

    const v5, -0x1fffffbf

    aput v5, v3, v4

    const v4, 0x20000050

    aput v4, v3, v19

    const/16 v4, 0x11

    const v5, -0x3fffffbf    # -2.0000155f

    aput v5, v3, v4

    const v4, -0x1fffff8e

    aput v4, v3, v21

    const/16 v4, 0x13

    const v5, -0x5ffffffd

    aput v5, v3, v4

    const v4, -0x3fffffee    # -2.0000043f

    aput v4, v3, v22

    const/16 v4, 0x15

    const v5, 0x60000041

    aput v5, v3, v4

    const/16 v4, 0x16

    const v5, -0x3fffffce    # -2.000012f

    aput v5, v3, v4

    const/16 v4, 0x17

    const v5, 0x20000001

    aput v5, v3, v4

    const v4, -0x3ffffffe    # -2.0000005f

    aput v4, v3, v23

    const/16 v4, 0x19

    const v5, -0x1fffffbe

    aput v5, v3, v4

    const/16 v4, 0x1a

    const v5, 0x60000042

    aput v5, v3, v4

    const/16 v4, 0x1b

    const v5, -0x7ffffffe

    aput v5, v3, v4

    const/16 v4, 0x1e

    aput v24, v3, v4

    const/16 v4, 0x1f

    aput v11, v3, v4

    aput v28, v3, v0

    const/16 v4, 0x22

    const v5, -0x7fffffc0

    aput v5, v3, v4

    const/16 v4, 0x23

    aput v24, v3, v4

    const/16 v4, 0x24

    aput v28, v3, v4

    const/16 v4, 0x25

    const v5, -0x7fffffff

    aput v5, v3, v4

    const/16 v4, 0x26

    const/16 v5, 0x60

    aput v5, v3, v4

    const/16 v4, 0x27

    const v5, -0x7ffffffd

    aput v5, v3, v4

    const/16 v4, 0x28

    aput v27, v3, v4

    const/16 v4, 0x29

    const v5, -0x3fffffc0    # -2.0000153f

    aput v5, v3, v4

    const/16 v4, 0x2a

    const v5, -0x3ffffffe    # -2.0000005f

    aput v5, v3, v4

    const/16 v4, 0x2b

    aput v24, v3, v4

    const/16 v4, 0x2c

    aput v24, v3, v4

    const/16 v4, 0x2d

    const v5, -0x7ffffffe

    aput v5, v3, v4

    const/16 v4, 0x2e

    aput v28, v3, v4

    const/16 v4, 0x2f

    aput v11, v3, v4

    const/16 v4, 0x30

    aput v24, v3, v4

    const/16 v4, 0x31

    aput v24, v3, v4

    const/16 v4, 0x32

    aput v24, v3, v4

    const/16 v4, 0x33

    aput v11, v3, v4

    const/16 v4, 0x34

    aput v28, v3, v4

    const/16 v4, 0x36

    const v5, -0x7fffffc0

    aput v5, v3, v4

    const/16 v4, 0x37

    const v5, -0x7ffffffe

    aput v5, v3, v4

    const/16 v4, 0x39

    aput v24, v3, v4

    const/16 v4, 0x3a

    aput v24, v3, v4

    const/16 v4, 0x41

    aput v13, v3, v4

    const/16 v4, 0x42

    const/16 v5, 0x80

    aput v5, v3, v4

    const/16 v4, 0x43

    aput v13, v3, v4

    const/16 v4, 0x44

    aput v16, v3, v4

    const/16 v4, 0x45

    const/16 v5, 0x105

    aput v5, v3, v4

    const/16 v4, 0x46

    const/16 v5, 0x89

    aput v5, v3, v4

    const/16 v4, 0x47

    const/16 v5, 0x16

    aput v5, v3, v4

    const/16 v4, 0x48

    const/16 v5, 0x20b

    aput v5, v3, v4

    const/16 v4, 0x11b

    aput v4, v3, v29

    const/16 v4, 0x12d

    aput v4, v3, v30

    const/16 v4, 0x4b

    const/16 v5, 0x41e

    aput v5, v3, v4

    const/16 v4, 0x4c

    const/16 v5, 0x224

    aput v5, v3, v4

    const/16 v4, 0x4d

    const/16 v5, 0x50

    aput v5, v3, v4

    const/16 v4, 0x4e

    const/16 v5, 0x92e

    aput v5, v3, v4

    const/16 v4, 0x4f

    const/16 v5, 0x46c

    aput v5, v3, v4

    move-object/from16 v31, v2

    move-object/from16 v37, v3

    invoke-direct/range {v31 .. v37}, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;-><init>(IIIII[I)V

    aput-object v2, v1, v23

    .line 911
    new-instance v2, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;

    const/16 v39, 0x33

    const/16 v41, 0x41

    const/16 v42, 0x19

    const/16 v3, 0x50

    new-array v3, v3, [I

    const/4 v4, 0x0

    const v5, -0x3ffffff0    # -2.0000038f

    aput v5, v3, v4

    const v4, -0x4bffffe4

    aput v4, v3, v10

    const v4, 0x3c000004

    aput v4, v3, v11

    const v4, -0x43ffffe6

    aput v4, v3, v12

    aput v18, v3, v13

    const/4 v4, 0x5

    const v5, 0x2400001c

    aput v5, v3, v4

    const/4 v4, 0x6

    const v5, -0x13ffffec

    aput v5, v3, v4

    const/4 v4, 0x7

    const v5, 0xc000002

    aput v5, v3, v4

    const v4, -0x3ffffff0    # -2.0000038f

    aput v4, v3, v15

    const v4, -0x4bffffe4

    aput v4, v3, v16

    const/16 v4, 0xa

    const v5, 0x2c000004

    aput v5, v3, v4

    const/16 v4, 0xb

    const v5, -0x43ffffe8

    aput v5, v3, v4

    const v4, -0x4ffffff0

    aput v4, v3, v17

    const/16 v4, 0xd

    aput v17, v3, v4

    const/16 v4, 0xe

    const v5, -0x47fffff0

    aput v5, v3, v4

    const/16 v4, 0xf

    const v5, 0x8000018

    aput v5, v3, v4

    const v4, 0x78000010

    aput v4, v3, v19

    const/16 v4, 0x11

    const v5, 0x8000014

    aput v5, v3, v4

    const v4, 0x70000010

    aput v4, v3, v21

    const/16 v4, 0x13

    const v5, -0x47ffffe4

    aput v5, v3, v4

    const/high16 v4, -0x18000000

    aput v4, v3, v22

    const/16 v4, 0x15

    const v5, -0x4ffffffc

    aput v5, v3, v4

    const/16 v4, 0x16

    const v5, 0x58000010

    aput v5, v3, v4

    const/16 v4, 0x17

    const v5, -0x4ffffff4

    aput v5, v3, v4

    const/high16 v4, 0x48000000    # 131072.0f

    aput v4, v3, v23

    const/16 v4, 0x19

    const/high16 v5, -0x50000000

    aput v5, v3, v4

    const/16 v4, 0x1a

    const v5, -0x47fffff0

    aput v5, v3, v4

    const/16 v4, 0x1b

    const v5, -0x67fffff0

    aput v5, v3, v4

    const/16 v4, 0x1c

    aput v25, v3, v4

    const/16 v4, 0x1f

    aput v26, v3, v4

    aput v24, v3, v0

    const/16 v4, 0x21

    aput v19, v3, v4

    const/16 v4, 0x23

    aput v18, v3, v4

    const/16 v4, 0x24

    aput v26, v3, v4

    const/16 v4, 0x25

    aput v19, v3, v4

    const/16 v4, 0x26

    aput v14, v3, v4

    const/16 v4, 0x27

    aput v23, v3, v4

    const/16 v4, 0x28

    const/high16 v5, -0x20000000

    aput v5, v3, v4

    const/16 v4, 0x29

    const/high16 v5, -0x70000000

    aput v5, v3, v4

    const/16 v4, 0x2a

    const v5, 0x30000010

    aput v5, v3, v4

    const/16 v4, 0x2b

    const/high16 v5, -0x50000000

    aput v5, v3, v4

    const/16 v4, 0x2c

    aput v26, v3, v4

    const/16 v4, 0x2d

    aput v26, v3, v4

    const/16 v4, 0x2e

    aput v25, v3, v4

    const/16 v4, 0x2f

    aput v19, v3, v4

    const/16 v4, 0x30

    aput v24, v3, v4

    const/16 v4, 0x31

    aput v26, v3, v4

    const/16 v4, 0x32

    aput v26, v3, v4

    const/16 v4, 0x33

    aput v26, v3, v4

    const/16 v4, 0x34

    aput v24, v3, v4

    const/16 v4, 0x35

    aput v19, v3, v4

    const/16 v4, 0x37

    aput v18, v3, v4

    const/16 v4, 0x38

    aput v25, v3, v4

    const/16 v4, 0x3a

    aput v26, v3, v4

    const/16 v4, 0x3b

    aput v26, v3, v4

    const/16 v4, 0x42

    aput v10, v3, v4

    const/16 v4, 0x43

    aput v0, v3, v4

    const/16 v4, 0x44

    aput v10, v3, v4

    const/16 v4, 0x45

    aput v27, v3, v4

    const/16 v4, 0x46

    const v5, 0x40000041    # 2.0000155f

    aput v5, v3, v4

    const/16 v4, 0x47

    const v5, 0x40000022    # 2.000008f

    aput v5, v3, v4

    const/16 v4, 0x48

    const v5, -0x7ffffffb

    aput v5, v3, v4

    const v4, -0x3fffff7e    # -2.000031f

    aput v4, v3, v29

    const v4, -0x3fffffba    # -2.0000167f

    aput v4, v3, v30

    const/16 v4, 0x4b

    const v5, 0x4000004b    # 2.000018f

    aput v5, v3, v4

    const/16 v4, 0x4c

    const v5, -0x7ffffef9

    aput v5, v3, v4

    const/16 v4, 0x4d

    const/16 v5, 0x89

    aput v5, v3, v4

    const/16 v4, 0x4e

    aput v22, v3, v4

    const/16 v4, 0x4f

    const v5, -0x7ffffdb5

    aput v5, v3, v4

    move-object/from16 v37, v2

    move-object/from16 v43, v3

    invoke-direct/range {v37 .. v43}, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;-><init>(IIIII[I)V

    const/16 v3, 0x19

    aput-object v2, v1, v3

    .line 928
    new-instance v2, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;

    const/16 v33, 0x33

    const/16 v36, 0x1a

    const/16 v3, 0x50

    new-array v3, v3, [I

    const/4 v4, 0x0

    const/16 v5, 0x43

    aput v5, v3, v4

    const v4, -0x2fffff8e

    aput v4, v3, v10

    const v4, -0xffffff0

    aput v4, v3, v11

    const v4, -0xfffff96

    aput v4, v3, v12

    const v4, -0x7fffffc0

    aput v4, v3, v13

    const/4 v4, 0x5

    const v5, -0x6fffff90

    aput v5, v3, v4

    const/4 v4, 0x6

    const v5, -0x4fffffad

    aput v5, v3, v4

    const/4 v4, 0x7

    const v5, 0x30000008

    aput v5, v3, v4

    const/16 v4, 0x43

    aput v4, v3, v15

    const v4, -0x2fffff8e

    aput v4, v3, v16

    const/16 v4, 0xa

    const v5, -0x4ffffff0

    aput v5, v3, v4

    const/16 v4, 0xb

    const v5, -0xfffff9e

    aput v5, v3, v4

    const v4, -0x3fffffbe    # -2.0000157f

    aput v4, v3, v17

    const/16 v4, 0xd

    const/16 v5, 0x30

    aput v5, v3, v4

    const/16 v4, 0xe

    const v5, -0x1fffffbe

    aput v5, v3, v4

    const/16 v4, 0xf

    const v5, 0x20000060

    aput v5, v3, v4

    const v4, -0x1fffffbf

    aput v4, v3, v19

    const/16 v4, 0x11

    const v5, 0x20000050

    aput v5, v3, v4

    const v4, -0x3fffffbf    # -2.0000155f

    aput v4, v3, v21

    const/16 v4, 0x13

    const v5, -0x1fffff8e

    aput v5, v3, v4

    const v4, -0x5ffffffd

    aput v4, v3, v22

    const/16 v4, 0x15

    const v5, -0x3fffffee    # -2.0000043f

    aput v5, v3, v4

    const/16 v4, 0x16

    const v5, 0x60000041

    aput v5, v3, v4

    const/16 v4, 0x17

    const v5, -0x3fffffce    # -2.000012f

    aput v5, v3, v4

    const v4, 0x20000001

    aput v4, v3, v23

    const/16 v4, 0x19

    const v5, -0x3ffffffe    # -2.0000005f

    aput v5, v3, v4

    const/16 v4, 0x1a

    const v5, -0x1fffffbe

    aput v5, v3, v4

    const/16 v4, 0x1b

    const v5, 0x60000042

    aput v5, v3, v4

    const/16 v4, 0x1c

    const v5, -0x7ffffffe

    aput v5, v3, v4

    const/16 v4, 0x1f

    aput v24, v3, v4

    aput v11, v3, v0

    const/16 v4, 0x21

    aput v28, v3, v4

    const/16 v4, 0x23

    const v5, -0x7fffffc0

    aput v5, v3, v4

    const/16 v4, 0x24

    aput v24, v3, v4

    const/16 v4, 0x25

    aput v28, v3, v4

    const/16 v4, 0x26

    const v5, -0x7fffffff

    aput v5, v3, v4

    const/16 v4, 0x27

    const/16 v5, 0x60

    aput v5, v3, v4

    const/16 v4, 0x28

    const v5, -0x7ffffffd

    aput v5, v3, v4

    const/16 v4, 0x29

    aput v27, v3, v4

    const/16 v4, 0x2a

    const v5, -0x3fffffc0    # -2.0000153f

    aput v5, v3, v4

    const/16 v4, 0x2b

    const v5, -0x3ffffffe    # -2.0000005f

    aput v5, v3, v4

    const/16 v4, 0x2c

    aput v24, v3, v4

    const/16 v4, 0x2d

    aput v24, v3, v4

    const/16 v4, 0x2e

    const v5, -0x7ffffffe

    aput v5, v3, v4

    const/16 v4, 0x2f

    aput v28, v3, v4

    const/16 v4, 0x30

    aput v11, v3, v4

    const/16 v4, 0x31

    aput v24, v3, v4

    const/16 v4, 0x32

    aput v24, v3, v4

    const/16 v4, 0x33

    aput v24, v3, v4

    const/16 v4, 0x34

    aput v11, v3, v4

    const/16 v4, 0x35

    aput v28, v3, v4

    const/16 v4, 0x37

    const v5, -0x7fffffc0

    aput v5, v3, v4

    const/16 v4, 0x38

    const v5, -0x7ffffffe

    aput v5, v3, v4

    const/16 v4, 0x3a

    aput v24, v3, v4

    const/16 v4, 0x3b

    aput v24, v3, v4

    const/16 v4, 0x42

    aput v13, v3, v4

    const/16 v4, 0x43

    const/16 v5, 0x80

    aput v5, v3, v4

    const/16 v4, 0x44

    aput v13, v3, v4

    const/16 v4, 0x45

    aput v16, v3, v4

    const/16 v4, 0x46

    const/16 v5, 0x105

    aput v5, v3, v4

    const/16 v4, 0x47

    const/16 v5, 0x89

    aput v5, v3, v4

    const/16 v4, 0x48

    const/16 v5, 0x16

    aput v5, v3, v4

    const/16 v4, 0x20b

    aput v4, v3, v29

    const/16 v4, 0x11b

    aput v4, v3, v30

    const/16 v4, 0x4b

    const/16 v5, 0x12d

    aput v5, v3, v4

    const/16 v4, 0x4c

    const/16 v5, 0x41e

    aput v5, v3, v4

    const/16 v4, 0x4d

    const/16 v5, 0x224

    aput v5, v3, v4

    const/16 v4, 0x4e

    const/16 v5, 0x50

    aput v5, v3, v4

    const/16 v4, 0x4f

    const/16 v5, 0x92e

    aput v5, v3, v4

    move-object/from16 v31, v2

    move-object/from16 v37, v3

    invoke-direct/range {v31 .. v37}, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;-><init>(IIIII[I)V

    const/16 v3, 0x1a

    aput-object v2, v1, v3

    .line 945
    new-instance v2, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;

    const/16 v33, 0x34

    const/16 v34, 0x0

    const/16 v36, 0x1b

    const/16 v3, 0x50

    new-array v3, v3, [I

    const/4 v4, 0x0

    const v5, 0xc000002

    aput v5, v3, v4

    const v4, -0x3ffffff0    # -2.0000038f

    aput v4, v3, v10

    const v4, -0x4bffffe4

    aput v4, v3, v11

    const v4, 0x3c000004

    aput v4, v3, v12

    const v4, -0x43ffffe6

    aput v4, v3, v13

    const/4 v4, 0x5

    aput v18, v3, v4

    const/4 v4, 0x6

    const v5, 0x2400001c

    aput v5, v3, v4

    const/4 v4, 0x7

    const v5, -0x13ffffec

    aput v5, v3, v4

    const v4, 0xc000002

    aput v4, v3, v15

    const v4, -0x3ffffff0    # -2.0000038f

    aput v4, v3, v16

    const/16 v4, 0xa

    const v5, -0x4bffffe4

    aput v5, v3, v4

    const/16 v4, 0xb

    const v5, 0x2c000004

    aput v5, v3, v4

    const v4, -0x43ffffe8

    aput v4, v3, v17

    const/16 v4, 0xd

    const v5, -0x4ffffff0

    aput v5, v3, v4

    const/16 v4, 0xe

    aput v17, v3, v4

    const/16 v4, 0xf

    const v5, -0x47fffff0

    aput v5, v3, v4

    const v4, 0x8000018

    aput v4, v3, v19

    const/16 v4, 0x11

    const v5, 0x78000010

    aput v5, v3, v4

    const v4, 0x8000014

    aput v4, v3, v21

    const/16 v4, 0x13

    const v5, 0x70000010

    aput v5, v3, v4

    const v4, -0x47ffffe4

    aput v4, v3, v22

    const/16 v4, 0x15

    const/high16 v5, -0x18000000

    aput v5, v3, v4

    const/16 v4, 0x16

    const v5, -0x4ffffffc

    aput v5, v3, v4

    const/16 v4, 0x17

    const v5, 0x58000010

    aput v5, v3, v4

    const v4, -0x4ffffff4

    aput v4, v3, v23

    const/16 v4, 0x19

    const/high16 v5, 0x48000000    # 131072.0f

    aput v5, v3, v4

    const/16 v4, 0x1a

    const/high16 v5, -0x50000000

    aput v5, v3, v4

    const/16 v4, 0x1b

    const v5, -0x47fffff0

    aput v5, v3, v4

    const/16 v4, 0x1c

    const v5, -0x67fffff0

    aput v5, v3, v4

    const/16 v4, 0x1d

    aput v25, v3, v4

    aput v26, v3, v0

    const/16 v4, 0x21

    aput v24, v3, v4

    const/16 v4, 0x22

    aput v19, v3, v4

    const/16 v4, 0x24

    aput v18, v3, v4

    const/16 v4, 0x25

    aput v26, v3, v4

    const/16 v4, 0x26

    aput v19, v3, v4

    const/16 v4, 0x27

    aput v14, v3, v4

    const/16 v4, 0x28

    aput v23, v3, v4

    const/16 v4, 0x29

    const/high16 v5, -0x20000000

    aput v5, v3, v4

    const/16 v4, 0x2a

    const/high16 v5, -0x70000000

    aput v5, v3, v4

    const/16 v4, 0x2b

    const v5, 0x30000010

    aput v5, v3, v4

    const/16 v4, 0x2c

    const/high16 v5, -0x50000000

    aput v5, v3, v4

    const/16 v4, 0x2d

    aput v26, v3, v4

    const/16 v4, 0x2e

    aput v26, v3, v4

    const/16 v4, 0x2f

    aput v25, v3, v4

    const/16 v4, 0x30

    aput v19, v3, v4

    const/16 v4, 0x31

    aput v24, v3, v4

    const/16 v4, 0x32

    aput v26, v3, v4

    const/16 v4, 0x33

    aput v26, v3, v4

    const/16 v4, 0x34

    aput v26, v3, v4

    const/16 v4, 0x35

    aput v24, v3, v4

    const/16 v4, 0x36

    aput v19, v3, v4

    const/16 v4, 0x38

    aput v18, v3, v4

    const/16 v4, 0x39

    aput v25, v3, v4

    const/16 v4, 0x3b

    aput v26, v3, v4

    const/16 v4, 0x3c

    aput v26, v3, v4

    const/16 v4, 0x43

    aput v10, v3, v4

    const/16 v4, 0x44

    aput v0, v3, v4

    const/16 v4, 0x45

    aput v10, v3, v4

    const/16 v4, 0x46

    aput v27, v3, v4

    const/16 v4, 0x47

    const v5, 0x40000041    # 2.0000155f

    aput v5, v3, v4

    const/16 v4, 0x48

    const v5, 0x40000022    # 2.000008f

    aput v5, v3, v4

    const v4, -0x7ffffffb

    aput v4, v3, v29

    const v4, -0x3fffff7e    # -2.000031f

    aput v4, v3, v30

    const/16 v4, 0x4b

    const v5, -0x3fffffba    # -2.0000167f

    aput v5, v3, v4

    const/16 v4, 0x4c

    const v5, 0x4000004b    # 2.000018f

    aput v5, v3, v4

    const/16 v4, 0x4d

    const v5, -0x7ffffef9

    aput v5, v3, v4

    const/16 v4, 0x4e

    const/16 v5, 0x89

    aput v5, v3, v4

    const/16 v4, 0x4f

    aput v22, v3, v4

    move-object/from16 v31, v2

    move-object/from16 v37, v3

    invoke-direct/range {v31 .. v37}, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;-><init>(IIIII[I)V

    const/16 v3, 0x1b

    aput-object v2, v1, v3

    .line 962
    new-instance v2, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;

    const/16 v33, 0x35

    const/16 v36, 0x1c

    const/16 v3, 0x50

    new-array v3, v3, [I

    const/4 v4, 0x0

    const v5, -0x33ffffec    # -3.355451E7f

    aput v5, v3, v4

    const v4, 0xc000002

    aput v4, v3, v10

    const v4, -0x3ffffff0    # -2.0000038f

    aput v4, v3, v11

    const v4, -0x4bffffe4

    aput v4, v3, v12

    const v4, 0x3c000004

    aput v4, v3, v13

    const/4 v4, 0x5

    const v5, -0x43ffffe6

    aput v5, v3, v4

    const/4 v4, 0x6

    aput v18, v3, v4

    const/4 v4, 0x7

    const v5, 0x2400001c

    aput v5, v3, v4

    const v4, -0x13ffffec

    aput v4, v3, v15

    const v4, 0xc000002

    aput v4, v3, v16

    const/16 v4, 0xa

    const v5, -0x3ffffff0    # -2.0000038f

    aput v5, v3, v4

    const/16 v4, 0xb

    const v5, -0x4bffffe4

    aput v5, v3, v4

    const v4, 0x2c000004

    aput v4, v3, v17

    const/16 v4, 0xd

    const v5, -0x43ffffe8

    aput v5, v3, v4

    const/16 v4, 0xe

    const v5, -0x4ffffff0

    aput v5, v3, v4

    const/16 v4, 0xf

    aput v17, v3, v4

    const v4, -0x47fffff0

    aput v4, v3, v19

    const/16 v4, 0x11

    const v5, 0x8000018

    aput v5, v3, v4

    const v4, 0x78000010

    aput v4, v3, v21

    const/16 v4, 0x13

    const v5, 0x8000014

    aput v5, v3, v4

    const v4, 0x70000010

    aput v4, v3, v22

    const/16 v4, 0x15

    const v5, -0x47ffffe4

    aput v5, v3, v4

    const/16 v4, 0x16

    const/high16 v5, -0x18000000

    aput v5, v3, v4

    const/16 v4, 0x17

    const v5, -0x4ffffffc

    aput v5, v3, v4

    const v4, 0x58000010

    aput v4, v3, v23

    const/16 v4, 0x19

    const v5, -0x4ffffff4

    aput v5, v3, v4

    const/16 v4, 0x1a

    const/high16 v5, 0x48000000    # 131072.0f

    aput v5, v3, v4

    const/16 v4, 0x1b

    const/high16 v5, -0x50000000

    aput v5, v3, v4

    const/16 v4, 0x1c

    const v5, -0x47fffff0

    aput v5, v3, v4

    const/16 v4, 0x1d

    const v5, -0x67fffff0

    aput v5, v3, v4

    const/16 v4, 0x1e

    aput v25, v3, v4

    const/16 v4, 0x21

    aput v26, v3, v4

    const/16 v4, 0x22

    aput v24, v3, v4

    const/16 v4, 0x23

    aput v19, v3, v4

    const/16 v4, 0x25

    aput v18, v3, v4

    const/16 v4, 0x26

    aput v26, v3, v4

    const/16 v4, 0x27

    aput v19, v3, v4

    const/16 v4, 0x28

    aput v14, v3, v4

    const/16 v4, 0x29

    aput v23, v3, v4

    const/16 v4, 0x2a

    const/high16 v5, -0x20000000

    aput v5, v3, v4

    const/16 v4, 0x2b

    const/high16 v5, -0x70000000

    aput v5, v3, v4

    const/16 v4, 0x2c

    const v5, 0x30000010

    aput v5, v3, v4

    const/16 v4, 0x2d

    const/high16 v5, -0x50000000

    aput v5, v3, v4

    const/16 v4, 0x2e

    aput v26, v3, v4

    const/16 v4, 0x2f

    aput v26, v3, v4

    const/16 v4, 0x30

    aput v25, v3, v4

    const/16 v4, 0x31

    aput v19, v3, v4

    const/16 v4, 0x32

    aput v24, v3, v4

    const/16 v4, 0x33

    aput v26, v3, v4

    const/16 v4, 0x34

    aput v26, v3, v4

    const/16 v4, 0x35

    aput v26, v3, v4

    const/16 v4, 0x36

    aput v24, v3, v4

    const/16 v4, 0x37

    aput v19, v3, v4

    const/16 v4, 0x39

    aput v18, v3, v4

    const/16 v4, 0x3a

    aput v25, v3, v4

    const/16 v4, 0x3c

    aput v26, v3, v4

    const/16 v4, 0x3d

    aput v26, v3, v4

    const/16 v4, 0x44

    aput v10, v3, v4

    const/16 v4, 0x45

    aput v0, v3, v4

    const/16 v4, 0x46

    aput v10, v3, v4

    const/16 v4, 0x47

    aput v27, v3, v4

    const/16 v4, 0x48

    const v5, 0x40000041    # 2.0000155f

    aput v5, v3, v4

    const v4, 0x40000022    # 2.000008f

    aput v4, v3, v29

    const v4, -0x7ffffffb

    aput v4, v3, v30

    const/16 v4, 0x4b

    const v5, -0x3fffff7e    # -2.000031f

    aput v5, v3, v4

    const/16 v4, 0x4c

    const v5, -0x3fffffba    # -2.0000167f

    aput v5, v3, v4

    const/16 v4, 0x4d

    const v5, 0x4000004b    # 2.000018f

    aput v5, v3, v4

    const/16 v4, 0x4e

    const v5, -0x7ffffef9

    aput v5, v3, v4

    const/16 v4, 0x4f

    const/16 v5, 0x89

    aput v5, v3, v4

    move-object/from16 v31, v2

    move-object/from16 v37, v3

    invoke-direct/range {v31 .. v37}, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;-><init>(IIIII[I)V

    const/16 v3, 0x1c

    aput-object v2, v1, v3

    .line 979
    new-instance v2, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;

    const/16 v33, 0x36

    const/16 v36, 0x1d

    const/16 v3, 0x50

    new-array v3, v3, [I

    const/4 v4, 0x0

    const v5, 0x400001c

    aput v5, v3, v4

    const v4, -0x33ffffec    # -3.355451E7f

    aput v4, v3, v10

    const v4, 0xc000002

    aput v4, v3, v11

    const v4, -0x3ffffff0    # -2.0000038f

    aput v4, v3, v12

    const v4, -0x4bffffe4

    aput v4, v3, v13

    const/4 v4, 0x5

    const v5, 0x3c000004

    aput v5, v3, v4

    const/4 v4, 0x6

    const v5, -0x43ffffe6

    aput v5, v3, v4

    const/4 v4, 0x7

    aput v18, v3, v4

    const v4, 0x2400001c

    aput v4, v3, v15

    const v4, -0x13ffffec

    aput v4, v3, v16

    const/16 v4, 0xa

    const v5, 0xc000002

    aput v5, v3, v4

    const/16 v4, 0xb

    const v5, -0x3ffffff0    # -2.0000038f

    aput v5, v3, v4

    const v4, -0x4bffffe4

    aput v4, v3, v17

    const/16 v4, 0xd

    const v5, 0x2c000004

    aput v5, v3, v4

    const/16 v4, 0xe

    const v5, -0x43ffffe8

    aput v5, v3, v4

    const/16 v4, 0xf

    const v5, -0x4ffffff0

    aput v5, v3, v4

    aput v17, v3, v19

    const/16 v4, 0x11

    const v5, -0x47fffff0

    aput v5, v3, v4

    const v4, 0x8000018

    aput v4, v3, v21

    const/16 v4, 0x13

    const v5, 0x78000010

    aput v5, v3, v4

    const v4, 0x8000014

    aput v4, v3, v22

    const/16 v4, 0x15

    const v5, 0x70000010

    aput v5, v3, v4

    const/16 v4, 0x16

    const v5, -0x47ffffe4

    aput v5, v3, v4

    const/16 v4, 0x17

    const/high16 v5, -0x18000000

    aput v5, v3, v4

    const v4, -0x4ffffffc

    aput v4, v3, v23

    const/16 v4, 0x19

    const v5, 0x58000010

    aput v5, v3, v4

    const/16 v4, 0x1a

    const v5, -0x4ffffff4

    aput v5, v3, v4

    const/16 v4, 0x1b

    const/high16 v5, 0x48000000    # 131072.0f

    aput v5, v3, v4

    const/16 v4, 0x1c

    const/high16 v5, -0x50000000

    aput v5, v3, v4

    const/16 v4, 0x1d

    const v5, -0x47fffff0

    aput v5, v3, v4

    const/16 v4, 0x1e

    const v5, -0x67fffff0

    aput v5, v3, v4

    const/16 v4, 0x1f

    aput v25, v3, v4

    const/16 v4, 0x22

    aput v26, v3, v4

    const/16 v4, 0x23

    aput v24, v3, v4

    const/16 v4, 0x24

    aput v19, v3, v4

    const/16 v4, 0x26

    aput v18, v3, v4

    const/16 v4, 0x27

    aput v26, v3, v4

    const/16 v4, 0x28

    aput v19, v3, v4

    const/16 v4, 0x29

    aput v14, v3, v4

    const/16 v4, 0x2a

    aput v23, v3, v4

    const/16 v4, 0x2b

    const/high16 v5, -0x20000000

    aput v5, v3, v4

    const/16 v4, 0x2c

    const/high16 v5, -0x70000000

    aput v5, v3, v4

    const/16 v4, 0x2d

    const v5, 0x30000010

    aput v5, v3, v4

    const/16 v4, 0x2e

    const/high16 v5, -0x50000000

    aput v5, v3, v4

    const/16 v4, 0x2f

    aput v26, v3, v4

    const/16 v4, 0x30

    aput v26, v3, v4

    const/16 v4, 0x31

    aput v25, v3, v4

    const/16 v4, 0x32

    aput v19, v3, v4

    const/16 v4, 0x33

    aput v24, v3, v4

    const/16 v4, 0x34

    aput v26, v3, v4

    const/16 v4, 0x35

    aput v26, v3, v4

    const/16 v4, 0x36

    aput v26, v3, v4

    const/16 v4, 0x37

    aput v24, v3, v4

    const/16 v4, 0x38

    aput v19, v3, v4

    const/16 v4, 0x3a

    aput v18, v3, v4

    const/16 v4, 0x3b

    aput v25, v3, v4

    const/16 v4, 0x3d

    aput v26, v3, v4

    const/16 v4, 0x3e

    aput v26, v3, v4

    const/16 v4, 0x45

    aput v10, v3, v4

    const/16 v4, 0x46

    aput v0, v3, v4

    const/16 v4, 0x47

    aput v10, v3, v4

    const/16 v4, 0x48

    aput v27, v3, v4

    const v4, 0x40000041    # 2.0000155f

    aput v4, v3, v29

    const v4, 0x40000022    # 2.000008f

    aput v4, v3, v30

    const/16 v4, 0x4b

    const v5, -0x7ffffffb

    aput v5, v3, v4

    const/16 v4, 0x4c

    const v5, -0x3fffff7e    # -2.000031f

    aput v5, v3, v4

    const/16 v4, 0x4d

    const v5, -0x3fffffba    # -2.0000167f

    aput v5, v3, v4

    const/16 v4, 0x4e

    const v5, 0x4000004b    # 2.000018f

    aput v5, v3, v4

    const/16 v4, 0x4f

    const v5, -0x7ffffef9

    aput v5, v3, v4

    move-object/from16 v31, v2

    move-object/from16 v37, v3

    invoke-direct/range {v31 .. v37}, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;-><init>(IIIII[I)V

    const/16 v3, 0x1d

    aput-object v2, v1, v3

    .line 996
    new-instance v2, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;

    const/16 v33, 0x37

    const/16 v36, 0x1e

    const/16 v3, 0x50

    new-array v3, v3, [I

    const/4 v4, 0x0

    aput v19, v3, v4

    const v4, 0x400001c

    aput v4, v3, v10

    const v4, -0x33ffffec    # -3.355451E7f

    aput v4, v3, v11

    const v4, 0xc000002

    aput v4, v3, v12

    const v4, -0x3ffffff0    # -2.0000038f

    aput v4, v3, v13

    const/4 v4, 0x5

    const v5, -0x4bffffe4

    aput v5, v3, v4

    const/4 v4, 0x6

    const v5, 0x3c000004

    aput v5, v3, v4

    const/4 v4, 0x7

    const v5, -0x43ffffe6

    aput v5, v3, v4

    aput v18, v3, v15

    const v4, 0x2400001c

    aput v4, v3, v16

    const/16 v4, 0xa

    const v5, -0x13ffffec

    aput v5, v3, v4

    const/16 v4, 0xb

    const v5, 0xc000002

    aput v5, v3, v4

    const v4, -0x3ffffff0    # -2.0000038f

    aput v4, v3, v17

    const/16 v4, 0xd

    const v5, -0x4bffffe4

    aput v5, v3, v4

    const/16 v4, 0xe

    const v5, 0x2c000004

    aput v5, v3, v4

    const/16 v4, 0xf

    const v5, -0x43ffffe8

    aput v5, v3, v4

    const v4, -0x4ffffff0

    aput v4, v3, v19

    const/16 v4, 0x11

    aput v17, v3, v4

    const v4, -0x47fffff0

    aput v4, v3, v21

    const/16 v4, 0x13

    const v5, 0x8000018

    aput v5, v3, v4

    const v4, 0x78000010

    aput v4, v3, v22

    const/16 v4, 0x15

    const v5, 0x8000014

    aput v5, v3, v4

    const/16 v4, 0x16

    const v5, 0x70000010

    aput v5, v3, v4

    const/16 v4, 0x17

    const v5, -0x47ffffe4

    aput v5, v3, v4

    const/high16 v4, -0x18000000

    aput v4, v3, v23

    const/16 v4, 0x19

    const v5, -0x4ffffffc

    aput v5, v3, v4

    const/16 v4, 0x1a

    const v5, 0x58000010

    aput v5, v3, v4

    const/16 v4, 0x1b

    const v5, -0x4ffffff4

    aput v5, v3, v4

    const/16 v4, 0x1c

    const/high16 v5, 0x48000000    # 131072.0f

    aput v5, v3, v4

    const/16 v4, 0x1d

    const/high16 v5, -0x50000000

    aput v5, v3, v4

    const/16 v4, 0x1e

    const v5, -0x47fffff0

    aput v5, v3, v4

    const/16 v4, 0x1f

    const v5, -0x67fffff0

    aput v5, v3, v4

    aput v25, v3, v0

    const/16 v4, 0x23

    aput v26, v3, v4

    const/16 v4, 0x24

    aput v24, v3, v4

    const/16 v4, 0x25

    aput v19, v3, v4

    const/16 v4, 0x27

    aput v18, v3, v4

    const/16 v4, 0x28

    aput v26, v3, v4

    const/16 v4, 0x29

    aput v19, v3, v4

    const/16 v4, 0x2a

    aput v14, v3, v4

    const/16 v4, 0x2b

    aput v23, v3, v4

    const/16 v4, 0x2c

    const/high16 v5, -0x20000000

    aput v5, v3, v4

    const/16 v4, 0x2d

    const/high16 v5, -0x70000000

    aput v5, v3, v4

    const/16 v4, 0x2e

    const v5, 0x30000010

    aput v5, v3, v4

    const/16 v4, 0x2f

    const/high16 v5, -0x50000000

    aput v5, v3, v4

    const/16 v4, 0x30

    aput v26, v3, v4

    const/16 v4, 0x31

    aput v26, v3, v4

    const/16 v4, 0x32

    aput v25, v3, v4

    const/16 v4, 0x33

    aput v19, v3, v4

    const/16 v4, 0x34

    aput v24, v3, v4

    const/16 v4, 0x35

    aput v26, v3, v4

    const/16 v4, 0x36

    aput v26, v3, v4

    const/16 v4, 0x37

    aput v26, v3, v4

    const/16 v4, 0x38

    aput v24, v3, v4

    const/16 v4, 0x39

    aput v19, v3, v4

    const/16 v4, 0x3b

    aput v18, v3, v4

    const/16 v4, 0x3c

    aput v25, v3, v4

    const/16 v4, 0x3e

    aput v26, v3, v4

    const/16 v4, 0x3f

    aput v26, v3, v4

    const/16 v4, 0x46

    aput v10, v3, v4

    const/16 v4, 0x47

    aput v0, v3, v4

    const/16 v4, 0x48

    aput v10, v3, v4

    aput v27, v3, v29

    const v4, 0x40000041    # 2.0000155f

    aput v4, v3, v30

    const/16 v4, 0x4b

    const v5, 0x40000022    # 2.000008f

    aput v5, v3, v4

    const/16 v4, 0x4c

    const v5, -0x7ffffffb

    aput v5, v3, v4

    const/16 v4, 0x4d

    const v5, -0x3fffff7e    # -2.000031f

    aput v5, v3, v4

    const/16 v4, 0x4e

    const v5, -0x3fffffba    # -2.0000167f

    aput v5, v3, v4

    const/16 v4, 0x4f

    const v5, 0x4000004b    # 2.000018f

    aput v5, v3, v4

    move-object/from16 v31, v2

    move-object/from16 v37, v3

    invoke-direct/range {v31 .. v37}, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;-><init>(IIIII[I)V

    const/16 v3, 0x1e

    aput-object v2, v1, v3

    .line 1013
    new-instance v2, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;

    const/16 v33, 0x38

    const/16 v36, 0x1f

    const/16 v3, 0x50

    new-array v3, v3, [I

    const/4 v4, 0x0

    const v5, 0x2600001a

    aput v5, v3, v4

    aput v19, v3, v10

    const v4, 0x400001c

    aput v4, v3, v11

    const v4, -0x33ffffec    # -3.355451E7f

    aput v4, v3, v12

    const v4, 0xc000002

    aput v4, v3, v13

    const/4 v4, 0x5

    const v5, -0x3ffffff0    # -2.0000038f

    aput v5, v3, v4

    const/4 v4, 0x6

    const v5, -0x4bffffe4

    aput v5, v3, v4

    const/4 v4, 0x7

    const v5, 0x3c000004

    aput v5, v3, v4

    const v4, -0x43ffffe6

    aput v4, v3, v15

    aput v18, v3, v16

    const/16 v4, 0xa

    const v5, 0x2400001c

    aput v5, v3, v4

    const/16 v4, 0xb

    const v5, -0x13ffffec

    aput v5, v3, v4

    const v4, 0xc000002

    aput v4, v3, v17

    const/16 v4, 0xd

    const v5, -0x3ffffff0    # -2.0000038f

    aput v5, v3, v4

    const/16 v4, 0xe

    const v5, -0x4bffffe4

    aput v5, v3, v4

    const/16 v4, 0xf

    const v5, 0x2c000004

    aput v5, v3, v4

    const v4, -0x43ffffe8

    aput v4, v3, v19

    const/16 v4, 0x11

    const v5, -0x4ffffff0

    aput v5, v3, v4

    aput v17, v3, v21

    const/16 v4, 0x13

    const v5, -0x47fffff0

    aput v5, v3, v4

    const v4, 0x8000018

    aput v4, v3, v22

    const/16 v4, 0x15

    const v5, 0x78000010

    aput v5, v3, v4

    const/16 v4, 0x16

    const v5, 0x8000014

    aput v5, v3, v4

    const/16 v4, 0x17

    const v5, 0x70000010

    aput v5, v3, v4

    const v4, -0x47ffffe4

    aput v4, v3, v23

    const/16 v4, 0x19

    const/high16 v5, -0x18000000

    aput v5, v3, v4

    const/16 v4, 0x1a

    const v5, -0x4ffffffc

    aput v5, v3, v4

    const/16 v4, 0x1b

    const v5, 0x58000010

    aput v5, v3, v4

    const/16 v4, 0x1c

    const v5, -0x4ffffff4

    aput v5, v3, v4

    const/16 v4, 0x1d

    const/high16 v5, 0x48000000    # 131072.0f

    aput v5, v3, v4

    const/16 v4, 0x1e

    const/high16 v5, -0x50000000

    aput v5, v3, v4

    const/16 v4, 0x1f

    const v5, -0x47fffff0

    aput v5, v3, v4

    const v4, -0x67fffff0

    aput v4, v3, v0

    const/16 v4, 0x21

    aput v25, v3, v4

    const/16 v4, 0x24

    aput v26, v3, v4

    const/16 v4, 0x25

    aput v24, v3, v4

    const/16 v4, 0x26

    aput v19, v3, v4

    const/16 v4, 0x28

    aput v18, v3, v4

    const/16 v4, 0x29

    aput v26, v3, v4

    const/16 v4, 0x2a

    aput v19, v3, v4

    const/16 v4, 0x2b

    aput v14, v3, v4

    const/16 v4, 0x2c

    aput v23, v3, v4

    const/16 v4, 0x2d

    const/high16 v5, -0x20000000

    aput v5, v3, v4

    const/16 v4, 0x2e

    const/high16 v5, -0x70000000

    aput v5, v3, v4

    const/16 v4, 0x2f

    const v5, 0x30000010

    aput v5, v3, v4

    const/16 v4, 0x30

    const/high16 v5, -0x50000000

    aput v5, v3, v4

    const/16 v4, 0x31

    aput v26, v3, v4

    const/16 v4, 0x32

    aput v26, v3, v4

    const/16 v4, 0x33

    aput v25, v3, v4

    const/16 v4, 0x34

    aput v19, v3, v4

    const/16 v4, 0x35

    aput v24, v3, v4

    const/16 v4, 0x36

    aput v26, v3, v4

    const/16 v4, 0x37

    aput v26, v3, v4

    const/16 v4, 0x38

    aput v26, v3, v4

    const/16 v4, 0x39

    aput v24, v3, v4

    const/16 v4, 0x3a

    aput v19, v3, v4

    const/16 v4, 0x3c

    aput v18, v3, v4

    const/16 v4, 0x3d

    aput v25, v3, v4

    const/16 v4, 0x3f

    aput v26, v3, v4

    aput v26, v3, v28

    const/16 v4, 0x47

    aput v10, v3, v4

    const/16 v4, 0x48

    aput v0, v3, v4

    aput v10, v3, v29

    aput v27, v3, v30

    const/16 v0, 0x4b

    const v4, 0x40000041    # 2.0000155f

    aput v4, v3, v0

    const/16 v0, 0x4c

    const v4, 0x40000022    # 2.000008f

    aput v4, v3, v0

    const/16 v0, 0x4d

    const v4, -0x7ffffffb

    aput v4, v3, v0

    const/16 v0, 0x4e

    const v4, -0x3fffff7e    # -2.000031f

    aput v4, v3, v0

    const/16 v0, 0x4f

    const v4, -0x3fffffba    # -2.0000167f

    aput v4, v3, v0

    move-object/from16 v31, v2

    move-object/from16 v37, v3

    invoke-direct/range {v31 .. v37}, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;-><init>(IIIII[I)V

    const/16 v0, 0x1f

    aput-object v2, v1, v0

    .line 485
    sput-object v1, Lorg/eclipse/jgit/util/sha1/UbcCheck;->DV:[Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;

    const/4 v0, 0x0

    .line 1034
    :goto_2ef5
    sget-object v1, Lorg/eclipse/jgit/util/sha1/UbcCheck;->DV:[Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;

    array-length v2, v1

    if-lt v0, v2, :cond_2efb

    return-void

    .line 1035
    :cond_2efb
    aget-object v1, v1, v0

    iget v1, v1, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;->maskb:I

    if-ne v0, v1, :cond_2f04

    add-int/lit8 v0, v0, 0x1

    goto :goto_2ef5

    .line 1036
    :cond_2f04
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "must be indexed by maskb"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private constructor <init>()V
    .registers 1

    .line 464
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static check([I)I
    .registers 35

    const/16 v0, 0x2c

    .line 94
    aget v0, p0, v0

    const/16 v1, 0x2d

    aget v1, p0, v1

    xor-int v2, v0, v1

    ushr-int/lit8 v2, v2, 0x1d

    and-int/lit8 v2, v2, 0x1

    add-int/lit8 v2, v2, -0x1

    const v3, -0x283a081

    or-int/2addr v2, v3

    and-int/lit8 v2, v2, -0x1

    const/16 v3, 0x31

    .line 97
    aget v3, p0, v3

    const/16 v4, 0x32

    aget v4, p0, v4

    xor-int v5, v3, v4

    ushr-int/lit8 v5, v5, 0x1d

    and-int/lit8 v5, v5, 0x1

    add-int/lit8 v5, v5, -0x1

    const v6, 0x3d7efff7

    or-int/2addr v5, v6

    and-int/2addr v2, v5

    const/16 v5, 0x30

    .line 100
    aget v5, p0, v5

    xor-int v6, v5, v3

    ushr-int/lit8 v6, v6, 0x1d

    and-int/lit8 v6, v6, 0x1

    add-int/lit8 v6, v6, -0x1

    const v7, -0x60a08005

    or-int/2addr v6, v7

    and-int/2addr v2, v6

    const/16 v6, 0x2f

    .line 103
    aget v6, p0, v6

    ushr-int/lit8 v7, v4, 0x19

    xor-int/2addr v7, v6

    and-int/lit8 v7, v7, 0x10

    add-int/lit8 v7, v7, -0x10

    const v8, 0x7dfedddf

    or-int/2addr v7, v8

    and-int/2addr v2, v7

    xor-int v7, v6, v5

    ushr-int/lit8 v7, v7, 0x1d

    and-int/lit8 v7, v7, 0x1

    add-int/lit8 v7, v7, -0x1

    const v8, -0x30302003

    or-int/2addr v7, v8

    and-int/2addr v2, v7

    const/16 v7, 0x2e

    .line 109
    aget v7, p0, v7

    ushr-int/lit8 v8, v7, 0x4

    ushr-int/lit8 v9, v3, 0x1d

    xor-int/2addr v8, v9

    and-int/lit8 v8, v8, 0x1

    add-int/lit8 v8, v8, -0x1

    const v9, -0x40808889

    or-int/2addr v8, v9

    and-int/2addr v2, v8

    xor-int v8, v7, v6

    ushr-int/lit8 v8, v8, 0x1d

    and-int/lit8 v8, v8, 0x1

    add-int/lit8 v8, v8, -0x1

    const v9, -0x18180802

    or-int/2addr v8, v9

    and-int/2addr v2, v8

    ushr-int/lit8 v8, v1, 0x4

    ushr-int/lit8 v9, v5, 0x1d

    xor-int/2addr v8, v9

    and-int/lit8 v8, v8, 0x1

    add-int/lit8 v8, v8, -0x1

    const v9, -0x20202225

    or-int/2addr v8, v9

    and-int/2addr v2, v8

    xor-int v8, v1, v7

    ushr-int/lit8 v8, v8, 0x1d

    and-int/lit8 v8, v8, 0x1

    add-int/lit8 v8, v8, -0x1

    const v9, -0xa0a8201

    or-int/2addr v8, v9

    and-int/2addr v2, v8

    ushr-int/lit8 v8, v0, 0x4

    ushr-int/lit8 v9, v6, 0x1d

    xor-int/2addr v8, v9

    and-int/lit8 v8, v8, 0x1

    add-int/lit8 v8, v8, -0x1

    const v9, -0x1010088b

    or-int/2addr v8, v9

    and-int/2addr v2, v8

    const/16 v8, 0x2b

    .line 124
    aget v8, p0, v8

    ushr-int/lit8 v9, v8, 0x4

    ushr-int/lit8 v10, v7, 0x1d

    xor-int/2addr v9, v10

    and-int/lit8 v9, v9, 0x1

    add-int/lit8 v9, v9, -0x1

    const v10, -0x8080226

    or-int/2addr v9, v10

    and-int/2addr v2, v9

    xor-int v9, v8, v0

    ushr-int/lit8 v9, v9, 0x1d

    and-int/lit8 v9, v9, 0x1

    add-int/lit8 v9, v9, -0x1

    const v10, -0xa12821

    or-int/2addr v9, v10

    and-int/2addr v2, v9

    const/16 v9, 0x2a

    .line 130
    aget v9, p0, v9

    ushr-int/lit8 v10, v9, 0x4

    ushr-int/lit8 v11, v1, 0x1d

    xor-int/2addr v10, v11

    and-int/lit8 v10, v10, 0x1

    add-int/lit8 v10, v10, -0x1

    const v11, -0x202808b

    or-int/2addr v10, v11

    and-int/2addr v2, v10

    const/16 v10, 0x29

    .line 133
    aget v10, p0, v10

    ushr-int/lit8 v11, v10, 0x4

    ushr-int/lit8 v12, v0, 0x1d

    xor-int/2addr v11, v12

    and-int/lit8 v11, v11, 0x1

    add-int/lit8 v11, v11, -0x1

    const v12, -0x812026

    or-int/2addr v11, v12

    and-int/2addr v2, v11

    const/16 v11, 0x28

    .line 136
    aget v11, p0, v11

    xor-int v12, v11, v10

    ushr-int/lit8 v12, v12, 0x1d

    and-int/lit8 v12, v12, 0x1

    add-int/lit8 v12, v12, -0x1

    const v13, 0x7ff5ff5d

    or-int/2addr v12, v13

    and-int/2addr v2, v12

    const/16 v12, 0x36

    .line 139
    aget v12, p0, v12

    const/16 v13, 0x37

    aget v13, p0, v13

    xor-int v14, v12, v13

    ushr-int/lit8 v14, v14, 0x1d

    and-int/lit8 v14, v14, 0x1

    add-int/lit8 v14, v14, -0x1

    const v15, 0x3f77dfff

    or-int/2addr v14, v15

    and-int/2addr v2, v14

    const/16 v14, 0x35

    .line 142
    aget v14, p0, v14

    xor-int v15, v14, v12

    ushr-int/lit8 v15, v15, 0x1d

    and-int/lit8 v15, v15, 0x1

    add-int/lit8 v15, v15, -0x1

    const v16, -0x60220801

    or-int v15, v15, v16

    and-int/2addr v2, v15

    const/16 v15, 0x34

    .line 145
    aget v15, p0, v15

    xor-int v16, v15, v14

    ushr-int/lit8 v16, v16, 0x1d

    and-int/lit8 v16, v16, 0x1

    add-int/lit8 v16, v16, -0x1

    const v17, -0x30110201

    or-int v16, v16, v17

    and-int v2, v2, v16

    ushr-int/lit8 v16, v14, 0x19

    xor-int v16, v4, v16

    and-int/lit8 v16, v16, 0x10

    add-int/lit8 v16, v16, -0x10

    const v17, -0x20128801

    or-int v16, v16, v17

    and-int v2, v2, v16

    const/16 v16, 0x33

    .line 151
    aget v16, p0, v16

    xor-int v17, v4, v16

    ushr-int/lit8 v17, v17, 0x1d

    and-int/lit8 v17, v17, 0x1

    add-int/lit8 v17, v17, -0x1

    const v18, 0x75fdffdf

    or-int v17, v17, v18

    and-int v2, v2, v17

    ushr-int/lit8 v17, v15, 0x19

    xor-int v17, v3, v17

    and-int/lit8 v17, v17, 0x10

    add-int/lit8 v17, v17, -0x10

    const v18, -0x10092201

    or-int v17, v17, v18

    and-int v2, v2, v17

    ushr-int/lit8 v17, v16, 0x19

    xor-int v17, v5, v17

    and-int/lit8 v17, v17, 0x10

    add-int/lit8 v17, v17, -0x10

    const v18, -0x8028881

    or-int v17, v17, v18

    and-int v2, v2, v17

    xor-int v17, v9, v8

    ushr-int/lit8 v17, v17, 0x1d

    and-int/lit8 v17, v17, 0x1

    add-int/lit8 v17, v17, -0x1

    const v18, -0x300a09

    or-int v17, v17, v18

    and-int v2, v2, v17

    xor-int v17, v10, v9

    ushr-int/lit8 v17, v17, 0x1d

    and-int/lit8 v17, v17, 0x1

    add-int/lit8 v17, v17, -0x1

    const v18, -0x180285

    or-int v17, v17, v18

    and-int v2, v2, v17

    ushr-int/lit8 v17, v11, 0x4

    ushr-int/lit8 v18, v8, 0x1d

    xor-int v17, v17, v18

    and-int/lit8 v17, v17, 0x1

    add-int/lit8 v17, v17, -0x1

    const v18, 0x7fdff7f5

    or-int v17, v17, v18

    and-int v2, v2, v17

    const/16 v17, 0x27

    .line 169
    aget v17, p0, v17

    ushr-int/lit8 v18, v17, 0x4

    ushr-int/lit8 v19, v9, 0x1d

    xor-int v18, v18, v19

    and-int/lit8 v18, v18, 0x1

    add-int/lit8 v18, v18, -0x1

    const v19, -0x40100206

    or-int v18, v18, v19

    and-int v2, v2, v18

    const v18, -0x5ff7ff7e

    and-int v18, v2, v18

    const/16 v19, 0x26

    if-eqz v18, :cond_1cf

    .line 174
    aget v18, p0, v19

    ushr-int/lit8 v18, v18, 0x4

    ushr-int/lit8 v20, v10, 0x1d

    xor-int v18, v18, v20

    and-int/lit8 v18, v18, 0x1

    add-int/lit8 v18, v18, -0x1

    const v20, 0x5ff7ff7d

    or-int v18, v18, v20

    and-int v2, v2, v18

    :cond_1cf
    const/16 v18, 0x25

    .line 177
    aget v18, p0, v18

    ushr-int/lit8 v20, v18, 0x4

    ushr-int/lit8 v21, v11, 0x1d

    xor-int v20, v20, v21

    and-int/lit8 v20, v20, 0x1

    add-int/lit8 v20, v20, -0x1

    const v21, -0x50020022

    or-int v20, v20, v21

    and-int v2, v2, v20

    const v20, -0x7def8000

    and-int v20, v2, v20

    const/16 v21, 0x38

    if-eqz v20, :cond_1fe

    .line 182
    aget v20, p0, v21

    xor-int v20, v13, v20

    ushr-int/lit8 v20, v20, 0x1d

    and-int/lit8 v20, v20, 0x1

    add-int/lit8 v20, v20, -0x1

    const v22, 0x7def7fff

    or-int v20, v20, v22

    and-int v2, v2, v20

    :cond_1fe
    const v20, -0x7f6f8000

    and-int v20, v2, v20

    if-eqz v20, :cond_214

    ushr-int/lit8 v20, v13, 0x19

    xor-int v20, v15, v20

    and-int/lit8 v20, v20, 0x10

    add-int/lit8 v20, v20, -0x10

    const v22, 0x7f6f7fff

    or-int v20, v20, v22

    and-int v2, v2, v20

    :cond_214
    const v20, 0x40282000

    and-int v20, v2, v20

    if-eqz v20, :cond_22a

    ushr-int/lit8 v20, v12, 0x19

    xor-int v20, v16, v20

    and-int/lit8 v20, v20, 0x10

    add-int/lit8 v20, v20, -0x10

    const v22, -0x40282001

    or-int v20, v20, v22

    and-int v2, v2, v20

    :cond_22a
    const v20, 0x18080080

    and-int v20, v2, v20

    if-eqz v20, :cond_240

    xor-int v20, v16, v15

    ushr-int/lit8 v20, v20, 0x1d

    and-int/lit8 v20, v20, 0x1

    add-int/lit8 v20, v20, -0x1

    const v22, -0x18080081

    or-int v20, v20, v22

    and-int v2, v2, v20

    :cond_240
    const v20, 0x110208

    and-int v20, v2, v20

    if-eqz v20, :cond_25c

    const/16 v20, 0x24

    .line 200
    aget v20, p0, v20

    ushr-int/lit8 v20, v20, 0x4

    ushr-int/lit8 v22, v11, 0x1d

    xor-int v20, v20, v22

    and-int/lit8 v20, v20, 0x1

    add-int/lit8 v20, v20, -0x1

    const v22, -0x110209

    or-int v20, v20, v22

    and-int v2, v2, v20

    :cond_25c
    const v20, 0x308000

    and-int v20, v2, v20

    if-eqz v20, :cond_274

    .line 204
    aget v20, p0, v21

    xor-int v20, v14, v20

    ushr-int/lit8 v20, v20, 0x1d

    and-int/lit8 v20, v20, 0x1

    rsub-int/lit8 v20, v20, 0x0

    const v22, -0x308001

    or-int v20, v20, v22

    and-int v2, v2, v20

    :cond_274
    const v20, 0xa0800

    and-int v20, v2, v20

    if-eqz v20, :cond_28a

    xor-int v20, v16, v12

    ushr-int/lit8 v20, v20, 0x1d

    and-int/lit8 v20, v20, 0x1

    rsub-int/lit8 v20, v20, 0x0

    const v22, -0xa0801

    or-int v20, v20, v22

    and-int v2, v2, v20

    :cond_28a
    const v20, 0x12200

    and-int v20, v2, v20

    if-eqz v20, :cond_2a0

    xor-int v20, v4, v15

    ushr-int/lit8 v20, v20, 0x1d

    and-int/lit8 v20, v20, 0x1

    rsub-int/lit8 v20, v20, 0x0

    const v22, -0x12201

    or-int v20, v20, v22

    and-int v2, v2, v20

    :cond_2a0
    const v20, 0x8880

    and-int v20, v2, v20

    if-eqz v20, :cond_2b6

    xor-int v20, v3, v16

    ushr-int/lit8 v20, v20, 0x1d

    and-int/lit8 v20, v20, 0x1

    rsub-int/lit8 v20, v20, 0x0

    const v22, -0x8881

    or-int v20, v20, v22

    and-int v2, v2, v20

    :cond_2b6
    move/from16 v20, v15

    and-int/lit16 v15, v2, 0x2220

    if-eqz v15, :cond_2c7

    xor-int v15, v5, v4

    ushr-int/lit8 v15, v15, 0x1d

    and-int/lit8 v15, v15, 0x1

    rsub-int/lit8 v15, v15, 0x0

    or-int/lit16 v15, v15, -0x2221

    and-int/2addr v2, v15

    :cond_2c7
    and-int/lit16 v15, v2, 0x888

    if-eqz v15, :cond_2d6

    xor-int v15, v6, v3

    ushr-int/lit8 v15, v15, 0x1d

    and-int/lit8 v15, v15, 0x1

    rsub-int/lit8 v15, v15, 0x0

    or-int/lit16 v15, v15, -0x889

    and-int/2addr v2, v15

    :cond_2d6
    and-int/lit16 v15, v2, 0x224

    if-eqz v15, :cond_2e5

    xor-int v15, v7, v5

    ushr-int/lit8 v15, v15, 0x1d

    and-int/lit8 v15, v15, 0x1

    rsub-int/lit8 v15, v15, 0x0

    or-int/lit16 v15, v15, -0x225

    and-int/2addr v2, v15

    :cond_2e5
    xor-int v15, v1, v6

    const/16 v22, 0x40

    and-int/lit8 v15, v15, 0x40

    add-int/lit8 v15, v15, -0x40

    or-int/lit16 v15, v15, -0x4441

    and-int/2addr v2, v15

    and-int/lit16 v15, v2, 0x8a

    if-eqz v15, :cond_2ff

    xor-int v15, v1, v6

    ushr-int/lit8 v15, v15, 0x1d

    and-int/lit8 v15, v15, 0x1

    rsub-int/lit8 v15, v15, 0x0

    or-int/lit16 v15, v15, -0x8b

    and-int/2addr v2, v15

    :cond_2ff
    xor-int v15, v0, v7

    ushr-int/lit8 v15, v15, 0x6

    and-int/lit8 v15, v15, 0x1

    add-int/lit8 v15, v15, -0x1

    or-int/lit16 v15, v15, -0x1111

    and-int/2addr v2, v15

    and-int/lit8 v15, v2, 0x25

    if-eqz v15, :cond_319

    xor-int v15, v0, v7

    ushr-int/lit8 v15, v15, 0x1d

    and-int/lit8 v15, v15, 0x1

    rsub-int/lit8 v15, v15, 0x0

    or-int/lit8 v15, v15, -0x26

    and-int/2addr v2, v15

    :cond_319
    ushr-int/lit8 v15, v9, 0x5

    xor-int/2addr v15, v10

    and-int/lit8 v15, v15, 0x2

    rsub-int/lit8 v15, v15, 0x0

    const v23, -0x4040101

    or-int v15, v15, v23

    and-int/2addr v2, v15

    ushr-int/lit8 v15, v10, 0x5

    xor-int/2addr v15, v11

    and-int/lit8 v15, v15, 0x2

    rsub-int/lit8 v15, v15, 0x0

    const v23, -0x1004041

    or-int v15, v15, v23

    and-int/2addr v2, v15

    const v15, -0x7ffffff6

    and-int/2addr v15, v2

    if-eqz v15, :cond_347

    xor-int v15, v11, v9

    ushr-int/lit8 v15, v15, 0x4

    and-int/lit8 v15, v15, 0x1

    rsub-int/lit8 v15, v15, 0x0

    const v23, 0x7ffffff5

    or-int v15, v15, v23

    and-int/2addr v2, v15

    :cond_347
    ushr-int/lit8 v15, v11, 0x5

    xor-int v15, v17, v15

    and-int/lit8 v15, v15, 0x2

    rsub-int/lit8 v15, v15, 0x0

    const v23, -0x401011

    or-int v15, v15, v23

    and-int/2addr v2, v15

    const v15, 0x40000005    # 2.0000012f

    and-int/2addr v15, v2

    if-eqz v15, :cond_369

    xor-int v15, v17, v10

    ushr-int/lit8 v15, v15, 0x4

    and-int/lit8 v15, v15, 0x1

    rsub-int/lit8 v15, v15, 0x0

    const v23, -0x40000006    # -1.9999993f

    or-int v15, v15, v23

    and-int/2addr v2, v15

    :cond_369
    const v15, -0x5ffffffe

    and-int/2addr v15, v2

    if-eqz v15, :cond_37e

    .line 247
    aget v15, p0, v19

    xor-int/2addr v15, v11

    ushr-int/lit8 v15, v15, 0x4

    and-int/lit8 v15, v15, 0x1

    rsub-int/lit8 v15, v15, 0x0

    const v23, 0x5ffffffd

    or-int v15, v15, v23

    and-int/2addr v2, v15

    :cond_37e
    const v15, 0x50000001

    and-int/2addr v15, v2

    if-eqz v15, :cond_392

    xor-int v15, v18, v17

    ushr-int/lit8 v15, v15, 0x4

    and-int/lit8 v15, v15, 0x1

    rsub-int/lit8 v15, v15, 0x0

    const v23, -0x50000002

    or-int v15, v15, v23

    and-int/2addr v2, v15

    :cond_392
    const/16 v15, 0x24

    .line 252
    aget v15, p0, v15

    ushr-int/lit8 v23, v18, 0x5

    xor-int v23, v15, v23

    and-int/lit8 v23, v23, 0x2

    rsub-int/lit8 v23, v23, 0x0

    const v24, -0x41041

    or-int v23, v23, v24

    and-int v2, v2, v23

    const v23, 0x80084

    and-int v23, v2, v23

    if-eqz v23, :cond_3c1

    const/16 v23, 0x23

    .line 255
    aget v23, p0, v23

    ushr-int/lit8 v23, v23, 0x4

    ushr-int/lit8 v24, v17, 0x1d

    xor-int v23, v23, v24

    and-int/lit8 v23, v23, 0x1

    add-int/lit8 v23, v23, -0x1

    const v24, -0x80085

    or-int v23, v23, v24

    and-int v2, v2, v23

    :cond_3c1
    const v23, 0x100080

    and-int v23, v2, v23

    const/16 v24, 0x3f

    if-eqz v23, :cond_3dd

    .line 258
    aget v23, p0, v24

    aget v25, p0, v22

    ushr-int/lit8 v25, v25, 0x5

    xor-int v23, v23, v25

    and-int/lit8 v23, v23, 0x1

    rsub-int/lit8 v23, v23, 0x0

    const v25, -0x100081

    or-int v23, v23, v25

    and-int v2, v2, v23

    :cond_3dd
    const v23, 0x10004

    and-int v23, v2, v23

    if-eqz v23, :cond_3f7

    .line 261
    aget v23, p0, v24

    aget v25, p0, v22

    ushr-int/lit8 v25, v25, 0x5

    xor-int v23, v23, v25

    and-int/lit8 v23, v23, 0x2

    rsub-int/lit8 v23, v23, 0x0

    const v25, -0x10005

    or-int v23, v23, v25

    and-int v2, v2, v23

    :cond_3f7
    const v23, 0x80020

    and-int v23, v2, v23

    const/16 v25, 0x3e

    if-eqz v23, :cond_413

    .line 264
    aget v23, p0, v25

    aget v26, p0, v24

    ushr-int/lit8 v26, v26, 0x5

    xor-int v23, v23, v26

    and-int/lit8 v23, v23, 0x1

    rsub-int/lit8 v23, v23, 0x0

    const v26, -0x80021

    or-int v23, v23, v26

    and-int v2, v2, v23

    :cond_413
    const v23, 0x20008

    and-int v23, v2, v23

    if-eqz v23, :cond_42f

    const/16 v23, 0x3d

    .line 267
    aget v23, p0, v23

    aget v26, p0, v25

    ushr-int/lit8 v26, v26, 0x5

    xor-int v23, v23, v26

    and-int/lit8 v23, v23, 0x1

    rsub-int/lit8 v23, v23, 0x0

    const v26, -0x20009

    or-int v23, v23, v26

    and-int v2, v2, v23

    :cond_42f
    const/16 v23, 0x3d

    .line 269
    aget v23, p0, v23

    aget v25, p0, v25

    ushr-int/lit8 v26, v25, 0x5

    xor-int v26, v23, v26

    and-int/lit8 v26, v26, 0x4

    rsub-int/lit8 v26, v26, 0x0

    const v27, -0x40011

    or-int v26, v26, v27

    and-int v2, v2, v26

    const v26, 0x10004

    and-int v26, v2, v26

    const/16 v27, 0x3c

    if-eqz v26, :cond_45e

    .line 272
    aget v26, p0, v27

    ushr-int/lit8 v28, v23, 0x5

    xor-int v26, v26, v28

    and-int/lit8 v26, v26, 0x1

    rsub-int/lit8 v26, v26, 0x0

    const v28, -0x10005

    or-int v26, v26, v28

    and-int v2, v2, v26

    :cond_45e
    const/high16 v26, 0x22000000

    and-int v26, v2, v26

    const/16 v28, 0x3b

    const/16 v29, 0x3a

    if-eqz v26, :cond_47b

    .line 275
    aget v26, p0, v29

    aget v30, p0, v28

    xor-int v26, v26, v30

    ushr-int/lit8 v26, v26, 0x1d

    and-int/lit8 v26, v26, 0x1

    add-int/lit8 v26, v26, -0x1

    const v30, -0x22000001

    or-int v26, v26, v30

    and-int v2, v2, v26

    :cond_47b
    const/high16 v26, 0x10800000

    and-int v26, v2, v26

    const/16 v30, 0x39

    if-eqz v26, :cond_496

    .line 278
    aget v26, p0, v30

    aget v31, p0, v29

    xor-int v26, v26, v31

    ushr-int/lit8 v26, v26, 0x1d

    and-int/lit8 v26, v26, 0x1

    add-int/lit8 v26, v26, -0x1

    const v31, -0x10800001

    or-int v26, v26, v31

    and-int v2, v2, v26

    :cond_496
    const/high16 v26, 0x28000000

    and-int v26, v2, v26

    if-eqz v26, :cond_4af

    .line 281
    aget v26, p0, v21

    aget v31, p0, v28

    ushr-int/lit8 v31, v31, 0x19

    xor-int v26, v26, v31

    and-int/lit8 v26, v26, 0x10

    add-int/lit8 v26, v26, -0x10

    const v31, -0x28000001

    or-int v26, v26, v31

    and-int v2, v2, v26

    :cond_4af
    const/high16 v26, 0xa000000

    and-int v26, v2, v26

    if-eqz v26, :cond_4c8

    .line 284
    aget v26, p0, v21

    aget v31, p0, v28

    xor-int v26, v26, v31

    ushr-int/lit8 v26, v26, 0x1d

    and-int/lit8 v26, v26, 0x1

    rsub-int/lit8 v26, v26, 0x0

    const v31, -0xa000001

    or-int v26, v26, v31

    and-int v2, v2, v26

    :cond_4c8
    const/high16 v26, 0x8200000

    and-int v26, v2, v26

    if-eqz v26, :cond_4e1

    .line 287
    aget v26, p0, v21

    aget v31, p0, v30

    xor-int v26, v26, v31

    ushr-int/lit8 v26, v26, 0x1d

    and-int/lit8 v26, v26, 0x1

    add-int/lit8 v26, v26, -0x1

    const v31, -0x8200001

    or-int v26, v26, v31

    and-int v2, v2, v26

    :cond_4e1
    const/high16 v26, 0x12000000

    and-int v26, v2, v26

    if-eqz v26, :cond_4f8

    .line 290
    aget v26, p0, v29

    ushr-int/lit8 v26, v26, 0x19

    xor-int v26, v13, v26

    and-int/lit8 v26, v26, 0x10

    add-int/lit8 v26, v26, -0x10

    const v31, -0x12000001

    or-int v26, v26, v31

    and-int v2, v2, v26

    :cond_4f8
    const/high16 v26, 0x8800000

    and-int v26, v2, v26

    if-eqz v26, :cond_50f

    .line 293
    aget v26, p0, v30

    ushr-int/lit8 v26, v26, 0x19

    xor-int v26, v12, v26

    and-int/lit8 v26, v26, 0x10

    add-int/lit8 v26, v26, -0x10

    const v31, -0x8800001

    or-int v26, v26, v31

    and-int v2, v2, v26

    :cond_50f
    const/high16 v26, 0x2200000

    and-int v26, v2, v26

    if-eqz v26, :cond_526

    .line 296
    aget v26, p0, v21

    ushr-int/lit8 v26, v26, 0x19

    xor-int v26, v14, v26

    and-int/lit8 v26, v26, 0x10

    add-int/lit8 v26, v26, -0x10

    const v31, -0x2200001

    or-int v26, v26, v31

    and-int v2, v2, v26

    :cond_526
    ushr-int/lit8 v26, v4, 0x5

    xor-int v26, v16, v26

    and-int/lit8 v26, v26, 0x2

    add-int/lit8 v26, v26, -0x2

    const v31, -0x41001

    or-int v26, v26, v31

    and-int v2, v2, v26

    xor-int v26, v5, v4

    and-int/lit8 v26, v26, 0x40

    add-int/lit8 v26, v26, -0x40

    or-int v26, v26, v31

    and-int v2, v2, v26

    const v26, 0xa000

    and-int v26, v2, v26

    if-eqz v26, :cond_555

    xor-int v26, v5, v13

    ushr-int/lit8 v26, v26, 0x1d

    and-int/lit8 v26, v26, 0x1

    rsub-int/lit8 v26, v26, 0x0

    const v31, -0xa001

    or-int v26, v26, v31

    and-int v2, v2, v26

    :cond_555
    xor-int v26, v6, v3

    and-int/lit8 v26, v26, 0x40

    move/from16 v31, v13

    add-int/lit8 v13, v26, -0x40

    or-int/lit16 v13, v13, -0x4401

    and-int/2addr v2, v13

    ushr-int/lit8 v13, v6, 0x5

    xor-int/2addr v13, v5

    and-int/lit8 v13, v13, 0x2

    add-int/lit8 v13, v13, -0x2

    const v26, -0x4000041

    or-int v13, v13, v26

    and-int/2addr v2, v13

    xor-int v13, v7, v5

    and-int/lit8 v13, v13, 0x40

    add-int/lit8 v13, v13, -0x40

    or-int/lit16 v13, v13, -0x1101

    and-int/2addr v2, v13

    ushr-int/lit8 v13, v7, 0x5

    xor-int/2addr v13, v6

    and-int/lit8 v13, v13, 0x2

    add-int/lit8 v13, v13, -0x2

    const v26, -0x1000011

    or-int v13, v13, v26

    and-int/2addr v2, v13

    ushr-int/lit8 v13, v1, 0x5

    xor-int/2addr v13, v0

    and-int/lit8 v13, v13, 0x2

    rsub-int/lit8 v13, v13, 0x0

    const v26, -0x404001

    or-int v13, v13, v26

    and-int/2addr v2, v13

    xor-int v13, v8, v1

    and-int/lit8 v13, v13, 0x40

    add-int/lit8 v13, v13, -0x40

    or-int/lit16 v13, v13, -0x441

    and-int/2addr v2, v13

    xor-int v13, v9, v0

    ushr-int/lit8 v13, v13, 0x6

    and-int/lit8 v13, v13, 0x1

    add-int/lit8 v13, v13, -0x1

    or-int/lit16 v13, v13, -0x111

    and-int/2addr v2, v13

    ushr-int/lit8 v13, v9, 0x5

    xor-int/2addr v13, v8

    and-int/lit8 v13, v13, 0x2

    add-int/lit8 v13, v13, -0x2

    const v26, -0x4040001

    or-int v13, v13, v26

    and-int/2addr v2, v13

    ushr-int/lit8 v13, v10, 0x5

    xor-int/2addr v13, v9

    and-int/lit8 v13, v13, 0x2

    add-int/lit8 v13, v13, -0x2

    const v26, -0x1004001

    or-int v13, v13, v26

    and-int/2addr v2, v13

    ushr-int/lit8 v13, v11, 0x5

    xor-int/2addr v13, v10

    and-int/lit8 v13, v13, 0x2

    add-int/lit8 v13, v13, -0x2

    const v26, -0x401001

    or-int v13, v13, v26

    and-int/2addr v2, v13

    const v13, 0x2008000

    and-int/2addr v13, v2

    if-eqz v13, :cond_5df

    ushr-int/lit8 v13, v8, 0x19

    xor-int v13, v17, v13

    and-int/lit8 v13, v13, 0x10

    add-int/lit8 v13, v13, -0x10

    const v26, -0x2008001

    or-int v13, v13, v26

    and-int/2addr v2, v13

    :cond_5df
    const v13, 0x802000

    and-int/2addr v13, v2

    if-eqz v13, :cond_5f5

    .line 329
    aget v13, p0, v19

    ushr-int/lit8 v26, v9, 0x19

    xor-int v13, v13, v26

    and-int/lit8 v13, v13, 0x10

    add-int/lit8 v13, v13, -0x10

    const v26, -0x802001

    or-int v13, v13, v26

    and-int/2addr v2, v13

    :cond_5f5
    and-int/lit16 v13, v2, 0x4100

    if-eqz v13, :cond_606

    .line 332
    aget v13, p0, v19

    ushr-int/lit8 v13, v13, 0x5

    xor-int v13, v18, v13

    and-int/lit8 v13, v13, 0x2

    rsub-int/lit8 v13, v13, 0x0

    or-int/lit16 v13, v13, -0x4101

    and-int/2addr v2, v13

    :cond_606
    const v13, 0x200800

    and-int/2addr v13, v2

    if-eqz v13, :cond_61a

    ushr-int/lit8 v13, v10, 0x19

    xor-int v13, v18, v13

    and-int/lit8 v13, v13, 0x10

    add-int/lit8 v13, v13, -0x10

    const v26, -0x200801

    or-int v13, v13, v26

    and-int/2addr v2, v13

    :cond_61a
    const/high16 v13, 0x28000000

    and-int/2addr v13, v2

    if-eqz v13, :cond_62c

    .line 338
    aget v13, p0, v19

    xor-int/2addr v13, v15

    and-int/lit8 v13, v13, 0x10

    rsub-int/lit8 v13, v13, 0x0

    const v26, -0x28000001

    or-int v13, v13, v26

    and-int/2addr v2, v13

    :cond_62c
    const/16 v13, 0x23

    .line 340
    aget v13, p0, v13

    ushr-int/lit8 v26, v15, 0x5

    xor-int v26, v13, v26

    and-int/lit8 v26, v26, 0x2

    move/from16 v32, v0

    rsub-int/lit8 v0, v26, 0x0

    or-int/lit16 v0, v0, -0x411

    and-int/2addr v0, v2

    const v2, 0x82000

    and-int/2addr v2, v0

    if-eqz v2, :cond_650

    ushr-int/lit8 v2, v17, 0x19

    xor-int/2addr v2, v13

    and-int/lit8 v2, v2, 0x8

    add-int/lit8 v2, v2, -0x8

    const v26, -0x82001

    or-int v2, v2, v26

    and-int/2addr v0, v2

    :cond_650
    if-nez v0, :cond_653

    return v0

    :cond_653
    and-int/lit8 v2, v0, 0x1

    if-eqz v2, :cond_677

    ushr-int/lit8 v2, v25, 0x5

    xor-int v2, v23, v2

    and-int/lit8 v2, v2, 0x2

    if-eqz v2, :cond_675

    .line 352
    aget v2, p0, v28

    aget v26, p0, v24

    ushr-int/lit8 v33, v26, 0x19

    xor-int v2, v2, v33

    and-int/lit8 v2, v2, 0x20

    if-nez v2, :cond_675

    .line 353
    aget v2, p0, v29

    ushr-int/lit8 v26, v26, 0x1e

    xor-int v2, v2, v26

    and-int/lit8 v2, v2, 0x1

    if-nez v2, :cond_677

    :cond_675
    and-int/lit8 v0, v0, -0x2

    :cond_677
    and-int/lit8 v2, v0, 0x2

    if-eqz v2, :cond_69d

    .line 356
    aget v2, p0, v24

    ushr-int/lit8 v2, v2, 0x5

    xor-int v2, v25, v2

    and-int/lit8 v2, v2, 0x2

    if-eqz v2, :cond_69b

    .line 357
    aget v2, p0, v27

    aget v26, p0, v22

    ushr-int/lit8 v33, v26, 0x19

    xor-int v2, v2, v33

    and-int/lit8 v2, v2, 0x20

    if-nez v2, :cond_69b

    .line 358
    aget v2, p0, v28

    ushr-int/lit8 v26, v26, 0x1e

    xor-int v2, v2, v26

    and-int/lit8 v2, v2, 0x1

    if-nez v2, :cond_69d

    :cond_69b
    and-int/lit8 v0, v0, -0x3

    :cond_69d
    and-int/lit8 v2, v0, 0x10

    if-eqz v2, :cond_6a9

    xor-int v2, v11, v9

    ushr-int/lit8 v2, v2, 0x2

    not-int v2, v2

    or-int/lit8 v2, v2, -0x11

    and-int/2addr v0, v2

    :cond_6a9
    and-int/lit8 v2, v0, 0x40

    if-eqz v2, :cond_6bf

    .line 363
    aget v2, p0, v24

    ushr-int/lit8 v2, v2, 0x5

    xor-int v2, v25, v2

    and-int/lit8 v2, v2, 0x4

    if-eqz v2, :cond_6bd

    xor-int v2, v10, v8

    and-int/lit8 v2, v2, 0x40

    if-eqz v2, :cond_6bf

    :cond_6bd
    and-int/lit8 v0, v0, -0x41

    :cond_6bf
    and-int/lit16 v2, v0, 0x100

    if-eqz v2, :cond_6d8

    .line 367
    aget v2, p0, v24

    aget v26, p0, v22

    ushr-int/lit8 v26, v26, 0x5

    xor-int v2, v2, v26

    and-int/lit8 v2, v2, 0x4

    if-eqz v2, :cond_6d6

    shl-int/lit8 v2, v3, 0x5

    xor-int/2addr v2, v5

    and-int/lit8 v2, v2, 0x40

    if-eqz v2, :cond_6d8

    :cond_6d6
    and-int/lit16 v0, v0, -0x101

    :cond_6d8
    and-int/lit16 v2, v0, 0x400

    if-eqz v2, :cond_6fa

    shl-int/lit8 v2, v4, 0x5

    xor-int/2addr v2, v3

    and-int/lit8 v2, v2, 0x40

    if-nez v2, :cond_6f8

    xor-int v2, v9, v4

    and-int/lit8 v2, v2, 0x2

    if-eqz v2, :cond_6f8

    shl-int/lit8 v2, v11, 0x5

    xor-int v2, v17, v2

    and-int/lit8 v2, v2, 0x40

    if-nez v2, :cond_6f8

    .line 374
    aget v2, p0, v19

    xor-int/2addr v2, v11

    and-int/lit8 v2, v2, 0x2

    if-nez v2, :cond_6fa

    :cond_6f8
    and-int/lit16 v0, v0, -0x401

    :cond_6fa
    and-int/lit16 v2, v0, 0x800

    if-eqz v2, :cond_705

    xor-int v2, v15, v18

    shl-int/lit8 v2, v2, 0x7

    or-int/lit16 v2, v2, -0x801

    and-int/2addr v0, v2

    :cond_705
    and-int/lit16 v2, v0, 0x1000

    if-eqz v2, :cond_710

    xor-int v2, v8, v16

    shl-int/lit8 v2, v2, 0xb

    or-int/lit16 v2, v2, -0x1001

    and-int/2addr v0, v2

    :cond_710
    and-int/lit16 v2, v0, 0x2000

    if-eqz v2, :cond_71d

    .line 381
    aget v2, p0, v19

    xor-int v2, v18, v2

    shl-int/lit8 v2, v2, 0x9

    or-int/lit16 v2, v2, -0x2001

    and-int/2addr v0, v2

    :cond_71d
    and-int/lit16 v2, v0, 0x4000

    if-eqz v2, :cond_740

    shl-int/lit8 v2, v20, 0x5

    xor-int v2, v16, v2

    and-int/lit8 v2, v2, 0x40

    if-nez v2, :cond_73e

    xor-int v2, v3, v16

    and-int/lit8 v2, v2, 0x40

    if-nez v2, :cond_73e

    ushr-int/lit8 v2, v18, 0x5

    xor-int v2, v18, v2

    and-int/lit8 v2, v2, 0x2

    if-nez v2, :cond_73e

    ushr-int/lit8 v2, v17, 0x19

    xor-int/2addr v2, v13

    and-int/lit8 v2, v2, 0x20

    if-eqz v2, :cond_740

    :cond_73e
    and-int/lit16 v0, v0, -0x4001

    :cond_740
    const v2, 0x8000

    and-int/2addr v2, v0

    if-eqz v2, :cond_751

    .line 389
    aget v2, p0, v19

    xor-int v2, v2, v17

    shl-int/lit8 v2, v2, 0xb

    const v3, -0x8001

    or-int/2addr v2, v3

    and-int/2addr v0, v2

    :cond_751
    const/high16 v2, 0x40000

    and-int/2addr v2, v0

    if-eqz v2, :cond_75f

    xor-int v2, v6, v16

    shl-int/lit8 v2, v2, 0x11

    const v3, -0x40001

    or-int/2addr v2, v3

    and-int/2addr v0, v2

    :cond_75f
    const/high16 v2, 0x100000

    and-int/2addr v2, v0

    const/high16 v3, 0x40000000    # 2.0f

    if-eqz v2, :cond_777

    ushr-int/lit8 v2, v11, 0x19

    xor-int/2addr v2, v15

    and-int/lit8 v2, v2, 0x8

    if-nez v2, :cond_773

    shl-int/lit8 v2, v11, 0x2

    xor-int/2addr v2, v13

    and-int/2addr v2, v3

    if-nez v2, :cond_777

    :cond_773
    const v2, -0x100001

    and-int/2addr v0, v2

    :cond_777
    const/high16 v2, 0x200000

    and-int/2addr v2, v0

    if-eqz v2, :cond_78e

    ushr-int/lit8 v2, v10, 0x19

    xor-int v2, v18, v2

    and-int/lit8 v2, v2, 0x8

    if-nez v2, :cond_78a

    shl-int/lit8 v2, v10, 0x2

    xor-int/2addr v2, v15

    and-int/2addr v2, v3

    if-nez v2, :cond_78e

    :cond_78a
    const v2, -0x200001

    and-int/2addr v0, v2

    :cond_78e
    const/high16 v2, 0x400000

    and-int/2addr v2, v0

    if-eqz v2, :cond_7c0

    shl-int/lit8 v2, v12, 0x5

    xor-int/2addr v2, v14

    and-int/lit8 v2, v2, 0x40

    if-nez v2, :cond_7bc

    xor-int v2, v16, v14

    and-int/lit8 v2, v2, 0x40

    if-nez v2, :cond_7bc

    xor-int v2, v4, v12

    and-int/lit8 v2, v2, 0x2

    if-eqz v2, :cond_7bc

    shl-int/lit8 v2, v7, 0x5

    xor-int/2addr v2, v1

    and-int/lit8 v2, v2, 0x40

    if-nez v2, :cond_7bc

    ushr-int/lit8 v2, v10, 0x19

    xor-int v2, v18, v2

    and-int/lit8 v2, v2, 0x20

    if-nez v2, :cond_7bc

    ushr-int/lit8 v2, v10, 0x1e

    xor-int/2addr v2, v15

    and-int/lit8 v2, v2, 0x1

    if-nez v2, :cond_7c0

    :cond_7bc
    const v2, -0x400001

    and-int/2addr v0, v2

    :cond_7c0
    const/high16 v2, 0x800000

    and-int/2addr v2, v0

    const/high16 v4, 0x20000000

    if-eqz v2, :cond_7e2

    .line 409
    aget v2, p0, v29

    xor-int v2, v31, v2

    and-int/2addr v2, v4

    if-eqz v2, :cond_7de

    .line 410
    aget v2, p0, v19

    ushr-int/lit8 v13, v9, 0x19

    xor-int/2addr v2, v13

    and-int/lit8 v2, v2, 0x8

    if-nez v2, :cond_7de

    shl-int/lit8 v2, v9, 0x2

    xor-int v2, v18, v2

    and-int/2addr v2, v3

    if-nez v2, :cond_7e2

    :cond_7de
    const v2, -0x800001

    and-int/2addr v0, v2

    :cond_7e2
    const/high16 v2, 0x1000000

    and-int/2addr v2, v0

    if-eqz v2, :cond_815

    shl-int/lit8 v2, v31, 0x5

    xor-int/2addr v2, v12

    and-int/lit8 v2, v2, 0x40

    if-nez v2, :cond_811

    xor-int v2, v20, v12

    and-int/lit8 v2, v2, 0x40

    if-nez v2, :cond_811

    xor-int v2, v16, v31

    and-int/lit8 v2, v2, 0x2

    if-eqz v2, :cond_811

    xor-int v2, v1, v6

    and-int/lit8 v2, v2, 0x2

    if-eqz v2, :cond_811

    .line 418
    aget v2, p0, v19

    ushr-int/lit8 v12, v9, 0x19

    xor-int/2addr v2, v12

    and-int/lit8 v2, v2, 0x20

    if-nez v2, :cond_811

    ushr-int/lit8 v2, v9, 0x1e

    xor-int v2, v18, v2

    and-int/lit8 v2, v2, 0x1

    if-nez v2, :cond_815

    :cond_811
    const v2, -0x1000001

    and-int/2addr v0, v2

    :cond_815
    const/high16 v2, 0x2000000

    and-int/2addr v2, v0

    if-eqz v2, :cond_82e

    ushr-int/lit8 v2, v8, 0x19

    xor-int v2, v17, v2

    and-int/lit8 v2, v2, 0x8

    if-nez v2, :cond_82a

    .line 423
    aget v2, p0, v19

    shl-int/lit8 v12, v8, 0x2

    xor-int/2addr v2, v12

    and-int/2addr v2, v3

    if-nez v2, :cond_82e

    :cond_82a
    const v2, -0x2000001

    and-int/2addr v0, v2

    :cond_82e
    const/high16 v2, 0x4000000

    and-int/2addr v2, v0

    if-eqz v2, :cond_864

    .line 426
    aget v2, p0, v21

    shl-int/lit8 v12, v2, 0x5

    xor-int v12, v31, v12

    and-int/lit8 v12, v12, 0x40

    if-nez v12, :cond_860

    xor-int v12, v14, v31

    and-int/lit8 v12, v12, 0x40

    if-nez v12, :cond_860

    xor-int v2, v20, v2

    and-int/lit8 v2, v2, 0x2

    if-eqz v2, :cond_860

    xor-int v2, v7, v5

    and-int/lit8 v2, v2, 0x2

    if-eqz v2, :cond_860

    ushr-int/lit8 v2, v8, 0x19

    xor-int v2, v17, v2

    and-int/lit8 v2, v2, 0x20

    if-nez v2, :cond_860

    .line 431
    aget v2, p0, v19

    ushr-int/lit8 v12, v8, 0x1e

    xor-int/2addr v2, v12

    and-int/lit8 v2, v2, 0x1

    if-nez v2, :cond_864

    :cond_860
    const v2, -0x4000001

    and-int/2addr v0, v2

    :cond_864
    const/high16 v2, 0x8000000

    and-int/2addr v2, v0

    if-eqz v2, :cond_88a

    .line 434
    aget v2, p0, v28

    aget v12, p0, v27

    xor-int/2addr v2, v12

    and-int/2addr v2, v4

    if-nez v2, :cond_886

    ushr-int/lit8 v2, v32, 0x19

    xor-int/2addr v2, v11

    and-int/lit8 v2, v2, 0x8

    if-nez v2, :cond_886

    ushr-int/lit8 v2, v32, 0x19

    xor-int/2addr v2, v11

    and-int/lit8 v2, v2, 0x10

    if-nez v2, :cond_886

    shl-int/lit8 v2, v32, 0x2

    xor-int v2, v17, v2

    and-int/2addr v2, v3

    if-nez v2, :cond_88a

    :cond_886
    const v2, -0x8000001

    and-int/2addr v0, v2

    :cond_88a
    const/high16 v2, 0x10000000

    and-int/2addr v2, v0

    if-eqz v2, :cond_8b1

    .line 440
    aget v2, p0, v29

    xor-int v2, v2, v23

    and-int/2addr v2, v4

    if-eqz v2, :cond_8ad

    .line 441
    aget v2, p0, v30

    ushr-int/lit8 v11, v23, 0x19

    xor-int/2addr v2, v11

    and-int/lit8 v2, v2, 0x10

    if-nez v2, :cond_8ad

    ushr-int/lit8 v2, v1, 0x19

    xor-int/2addr v2, v10

    and-int/lit8 v2, v2, 0x8

    if-nez v2, :cond_8ad

    ushr-int/lit8 v1, v1, 0x19

    xor-int/2addr v1, v10

    and-int/lit8 v1, v1, 0x10

    if-eqz v1, :cond_8b1

    :cond_8ad
    const v1, -0x10000001

    and-int/2addr v0, v1

    :cond_8b1
    and-int v1, v0, v4

    if-eqz v1, :cond_8d0

    .line 446
    aget v1, p0, v29

    ushr-int/lit8 v2, v25, 0x19

    xor-int/2addr v1, v2

    and-int/lit8 v1, v1, 0x10

    if-nez v1, :cond_8cc

    ushr-int/lit8 v1, v7, 0x19

    xor-int/2addr v1, v9

    and-int/lit8 v1, v1, 0x8

    if-nez v1, :cond_8cc

    ushr-int/lit8 v1, v7, 0x19

    xor-int/2addr v1, v9

    and-int/lit8 v1, v1, 0x10

    if-eqz v1, :cond_8d0

    :cond_8cc
    const v1, -0x20000001

    and-int/2addr v0, v1

    :cond_8d0
    and-int v1, v0, v3

    if-eqz v1, :cond_8fa

    .line 451
    aget v1, p0, v28

    aget v2, p0, v24

    ushr-int/lit8 v2, v2, 0x19

    xor-int/2addr v2, v1

    and-int/lit8 v2, v2, 0x10

    if-nez v2, :cond_8f6

    .line 452
    aget v2, p0, v30

    ushr-int/lit8 v1, v1, 0x19

    xor-int/2addr v1, v2

    and-int/lit8 v1, v1, 0x10

    if-nez v1, :cond_8f6

    ushr-int/lit8 v1, v6, 0x19

    xor-int/2addr v1, v8

    and-int/lit8 v1, v1, 0x8

    if-nez v1, :cond_8f6

    ushr-int/lit8 v1, v6, 0x19

    xor-int/2addr v1, v8

    and-int/lit8 v1, v1, 0x10

    if-eqz v1, :cond_8fa

    :cond_8f6
    const v1, -0x40000001    # -1.9999999f

    and-int/2addr v0, v1

    :cond_8fa
    const/high16 v1, -0x80000000

    and-int/2addr v1, v0

    if-eqz v1, :cond_91e

    .line 457
    aget v1, p0, v27

    aget v2, p0, v22

    ushr-int/lit8 v2, v2, 0x19

    xor-int/2addr v1, v2

    and-int/lit8 v1, v1, 0x10

    if-nez v1, :cond_91a

    ushr-int/lit8 v1, v5, 0x19

    xor-int v1, v32, v1

    and-int/lit8 v1, v1, 0x8

    if-nez v1, :cond_91a

    ushr-int/lit8 v1, v5, 0x19

    xor-int v1, v32, v1

    and-int/lit8 v1, v1, 0x10

    if-eqz v1, :cond_91e

    :cond_91a
    const v1, 0x7fffffff

    and-int/2addr v0, v1

    :cond_91e
    return v0
.end method

###### Class org.eclipse.jgit.util.sha1.UbcCheck.DvInfo (org.eclipse.jgit.util.sha1.UbcCheck$DvInfo)
.class final Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;
.super Ljava/lang/Object;
.source "UbcCheck.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/util/sha1/UbcCheck;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "DvInfo"
.end annotation


# instance fields
.field final dm:[I

.field final maskb:I

.field final testt:I


# direct methods
.method constructor <init>(IIIII[I)V
    .registers 7

    .line 473
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 474
    iput p4, p0, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;->testt:I

    .line 475
    iput p5, p0, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;->maskb:I

    .line 476
    iput-object p6, p0, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;->dm:[I

    const/16 p1, 0x3a

    if-eq p4, p1, :cond_18

    const/16 p1, 0x41

    if-ne p4, p1, :cond_12

    goto :goto_18

    .line 480
    :cond_12
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1

    :cond_18
    :goto_18
    return-void
.end method
