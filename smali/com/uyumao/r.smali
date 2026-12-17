###### Class com.uyumao.r (com.uyumao.r)
.class public final Lcom/uyumao/r;
.super Ljava/lang/Object;
.source "UMAppScanTaskV2.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final a:Lorg/json/JSONObject;


# direct methods
.method public constructor <init>(Lorg/json/JSONObject;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/uyumao/r;->a:Lorg/json/JSONObject;

    return-void
.end method

.method public static synthetic a(Lcom/uyumao/r;)Lorg/json/JSONObject;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/uyumao/r;->a:Lorg/json/JSONObject;

    return-object p0
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 1
    iget-object v0, p0, Lcom/uyumao/r;->a:Lorg/json/JSONObject;

    if-nez v0, :cond_5

    return-void

    .line 2
    :cond_5
    :try_start_5
    sget-object v3, Lcom/uyumao/e;->a:Landroid/content/Context;

    .line 3
    invoke-static {v3}, Lcom/umeng/commonsdk/utils/UMUtils;->getAppkey(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v6

    .line 7
    iget-object v0, p0, Lcom/uyumao/r;->a:Lorg/json/JSONObject;

    const-string v1, "batch"

    const/16 v2, 0x12c

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    const/16 v1, 0x64

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 9
    iget-object v0, p0, Lcom/uyumao/r;->a:Lorg/json/JSONObject;

    const-string v1, "action"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    if-eq v4, v2, :cond_2a

    const/4 v0, 0x2

    if-eq v4, v0, :cond_2a

    return-void

    .line 18
    :cond_2a
    new-instance v0, Lcom/uyumao/r$a;

    move-object v1, v0

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lcom/uyumao/r$a;-><init>(Lcom/uyumao/r;Landroid/content/Context;IILjava/lang/String;)V

    .line 295
    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0x0

    invoke-static {v0, v2, v3, v1}, Lcom/uyumao/s;->a(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)V
    :try_end_38
    .catchall {:try_start_5 .. :try_end_38} :catchall_38

    :catchall_38
    return-void
.end method

###### Class com.uyumao.r.a (com.uyumao.r$a)
.class public Lcom/uyumao/r$a;
.super Ljava/lang/Object;
.source "UMAppScanTaskV2.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/uyumao/r;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroid/content/Context;

.field public final synthetic b:I

.field public final synthetic c:I

.field public final synthetic d:Ljava/lang/String;

.field public final synthetic e:Lcom/uyumao/r;


# direct methods
.method public constructor <init>(Lcom/uyumao/r;Landroid/content/Context;IILjava/lang/String;)V
    .registers 6

    .line 1
    iput-object p1, p0, Lcom/uyumao/r$a;->e:Lcom/uyumao/r;

    iput-object p2, p0, Lcom/uyumao/r$a;->a:Landroid/content/Context;

    iput p3, p0, Lcom/uyumao/r$a;->b:I

    iput p4, p0, Lcom/uyumao/r$a;->c:I

    iput-object p5, p0, Lcom/uyumao/r$a;->d:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 29

    move-object/from16 v1, p0

    const/4 v2, 0x0

    .line 1
    :try_start_3
    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    .line 8
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_7a5

    const/16 v4, 0xbb

    :try_start_f
    new-array v5, v4, [B

    const/16 v6, 0x12

    const/4 v7, 0x0

    aput-byte v6, v5, v7

    const/16 v6, -0x77

    const/4 v8, 0x1

    aput-byte v6, v5, v8

    const/16 v6, 0x1f

    const/4 v9, 0x2

    aput-byte v6, v5, v9

    const/4 v10, 0x3

    const/16 v11, 0x16

    aput-byte v11, v5, v10

    const/4 v10, 0x4

    const/16 v11, 0x8

    aput-byte v11, v5, v10

    const/16 v10, 0x2d

    const/4 v12, 0x5

    aput-byte v10, v5, v12

    const/4 v10, 0x6

    aput-byte v11, v5, v10

    const/4 v10, 0x7

    const/16 v13, 0x1a

    aput-byte v13, v5, v10

    aput-byte v12, v5, v11

    const/16 v10, 0x9

    const/16 v13, 0xa

    aput-byte v13, v5, v10

    const/16 v10, 0xa

    const/16 v13, 0x62

    aput-byte v13, v5, v10

    const/16 v10, 0xb

    const/16 v14, 0x4e

    aput-byte v14, v5, v10

    const/16 v10, -0x33

    const/16 v14, 0xc

    aput-byte v10, v5, v14

    const/16 v10, 0xd

    const/16 v15, 0x2f

    aput-byte v15, v5, v10

    const/16 v10, -0x7d

    const/16 v15, 0xe

    aput-byte v10, v5, v15

    const/16 v10, 0xf

    const/16 v16, 0x22

    aput-byte v16, v5, v10

    const/16 v10, 0x10

    const/16 v17, 0x11

    aput-byte v17, v5, v10

    const/16 v10, 0x11

    const/16 v17, 0x6c

    aput-byte v17, v5, v10

    const/16 v10, 0x12

    const/16 v17, -0x70

    aput-byte v17, v5, v10

    const/16 v10, 0x13

    const/16 v17, -0x68

    aput-byte v17, v5, v10

    const/16 v10, 0x14

    const/16 v17, 0x5f

    aput-byte v17, v5, v10

    const/16 v10, 0x15

    aput-byte v16, v5, v10

    const/16 v17, 0x16

    const/16 v18, 0x78

    aput-byte v18, v5, v17

    const/16 v17, 0x17

    const/16 v19, 0x3d

    aput-byte v19, v5, v17

    const/16 v17, 0x18

    const/16 v19, -0x34

    aput-byte v19, v5, v17

    const/16 v17, 0x19

    const/16 v19, -0x4d

    aput-byte v19, v5, v17

    const/16 v17, 0x1a

    aput-byte v11, v5, v17

    const/16 v17, 0x1b

    const/16 v19, 0x6b

    aput-byte v19, v5, v17

    const/16 v17, -0x4

    const/16 v19, 0x1c

    aput-byte v17, v5, v19

    const/16 v17, 0x38

    const/16 v20, 0x1d

    aput-byte v17, v5, v20

    const/16 v17, 0x1e

    const/16 v21, 0x52

    aput-byte v21, v5, v17

    const/16 v17, -0x31

    aput-byte v17, v5, v6

    const/16 v17, 0x20

    const/16 v22, -0x77

    aput-byte v22, v5, v17

    const/16 v17, 0x21

    const/16 v22, -0x12

    aput-byte v22, v5, v17

    const/16 v17, -0x6f

    aput-byte v17, v5, v16

    const/16 v17, -0x14

    const/16 v22, 0x23

    aput-byte v17, v5, v22

    const/16 v17, 0x24

    const/16 v23, 0x6e

    aput-byte v23, v5, v17

    const/16 v17, 0x25

    const/16 v23, -0x6c

    aput-byte v23, v5, v17

    const/16 v17, 0x26

    const/16 v24, -0x20

    aput-byte v24, v5, v17

    const/16 v17, 0x27

    const/16 v25, -0x1c

    aput-byte v25, v5, v17

    const/16 v17, 0x28

    const/16 v25, 0x58

    aput-byte v25, v5, v17

    const/16 v17, 0x29

    const/16 v26, -0x5

    aput-byte v26, v5, v17

    const/16 v17, 0x2a

    const/16 v26, 0x45

    aput-byte v26, v5, v17

    const/16 v17, 0x2b

    const/16 v26, -0x1a

    aput-byte v26, v5, v17

    const/16 v17, 0x2c

    aput-byte v18, v5, v17

    const/16 v17, 0x2d

    const/16 v26, -0x24

    aput-byte v26, v5, v17

    const/16 v17, 0x2e

    aput-byte v12, v5, v17

    const/16 v17, 0x2f

    const/16 v26, -0x4d

    aput-byte v26, v5, v17

    const/16 v17, 0x30

    const/16 v26, -0x2e

    aput-byte v26, v5, v17

    const/16 v17, 0x31

    aput-byte v20, v5, v17

    const/16 v17, 0x32

    const/16 v26, 0x18

    aput-byte v26, v5, v17

    const/16 v17, 0x33

    const/16 v26, -0x73

    aput-byte v26, v5, v17

    const/16 v17, 0x34

    const/16 v26, -0x76

    aput-byte v26, v5, v17

    const/16 v17, 0x35

    const/16 v26, -0x9

    aput-byte v26, v5, v17

    const/16 v17, 0x36

    aput-byte v23, v5, v17

    const/16 v17, 0x37

    const/16 v26, -0x56

    aput-byte v26, v5, v17

    const/16 v17, 0x38

    const/16 v27, -0x11

    aput-byte v27, v5, v17

    const/16 v17, 0x39

    aput-byte v16, v5, v17

    const/16 v16, 0x3a

    const/16 v17, 0x73

    aput-byte v17, v5, v16

    const/16 v16, 0x3b

    const/16 v17, -0x7b

    aput-byte v17, v5, v16

    const/16 v16, 0x3c

    const/16 v17, 0x5d

    aput-byte v17, v5, v16

    const/16 v16, 0x3d

    const/16 v17, 0x35

    aput-byte v17, v5, v16

    const/16 v16, 0x3e

    const/16 v17, 0x76

    aput-byte v17, v5, v16

    const/16 v16, 0x3f

    const/16 v17, 0x40

    aput-byte v17, v5, v16

    const/16 v16, 0x40

    const/16 v17, 0x30

    aput-byte v17, v5, v16

    const/16 v16, 0x41

    const/16 v17, -0x65

    aput-byte v17, v5, v16

    const/16 v16, 0x42

    const/16 v17, -0x53

    aput-byte v17, v5, v16

    const/16 v16, 0x43

    const/16 v17, -0x3b

    aput-byte v17, v5, v16

    const/16 v16, 0x44

    const/16 v17, -0x63

    aput-byte v17, v5, v16

    const/16 v16, 0x45

    const/16 v17, 0x24

    aput-byte v17, v5, v16

    const/16 v16, 0x46

    const/16 v17, 0x45

    aput-byte v17, v5, v16

    const/16 v16, 0x47

    const/16 v17, -0x68

    aput-byte v17, v5, v16

    const/16 v16, 0x48

    const/16 v17, 0x33

    aput-byte v17, v5, v16

    const/16 v16, 0x49

    const/16 v17, -0x7e

    aput-byte v17, v5, v16

    const/16 v16, 0x4a

    aput-byte v11, v5, v16

    const/16 v16, 0x4b

    const/16 v17, -0x12

    aput-byte v17, v5, v16

    const/16 v16, 0x4c

    const/16 v17, 0x4f

    aput-byte v17, v5, v16

    const/16 v16, 0x4d

    const/16 v17, -0x73

    aput-byte v17, v5, v16

    const/16 v16, 0x4e

    const/16 v17, -0x10

    aput-byte v17, v5, v16

    const/16 v16, 0x4f

    const/16 v17, 0x54

    aput-byte v17, v5, v16

    const/16 v16, 0x50

    const/16 v17, -0x31

    aput-byte v17, v5, v16

    const/16 v16, 0x51

    const/16 v17, 0x48

    aput-byte v17, v5, v16

    const/16 v16, 0x42

    aput-byte v16, v5, v21

    const/16 v16, 0x53

    const/16 v17, 0x31

    aput-byte v17, v5, v16

    const/16 v16, 0x54

    const/16 v17, 0x5d

    aput-byte v17, v5, v16

    const/16 v16, 0x55

    const/16 v17, -0x16

    aput-byte v17, v5, v16

    const/16 v16, 0x56

    const/16 v17, -0x7f

    aput-byte v17, v5, v16

    const/16 v16, 0x57

    const/16 v17, -0x2f

    aput-byte v17, v5, v16

    const/16 v16, -0x3b

    aput-byte v16, v5, v25

    const/16 v16, 0x59

    aput-byte v26, v5, v16

    const/16 v16, 0x5a

    aput-byte v15, v5, v16

    const/16 v16, 0x5b

    const/16 v17, -0xc

    aput-byte v17, v5, v16

    const/16 v16, 0x5c

    const/16 v17, -0x64

    aput-byte v17, v5, v16

    const/16 v16, 0x5d

    const/16 v27, -0xc

    aput-byte v27, v5, v16

    const/16 v16, 0x5e

    const/16 v27, 0x35

    aput-byte v27, v5, v16

    const/16 v16, 0x5f

    const/16 v27, 0x55

    aput-byte v27, v5, v16

    const/16 v16, 0x60

    const/16 v27, 0x25

    aput-byte v27, v5, v16

    const/16 v16, 0x61

    const/16 v27, -0x4b

    aput-byte v27, v5, v16

    const/16 v16, -0x1e

    aput-byte v16, v5, v13

    const/16 v16, 0x63

    aput-byte v6, v5, v16

    const/16 v6, 0x64

    const/16 v16, 0x2c

    aput-byte v16, v5, v6

    const/16 v6, 0x65

    const/16 v16, -0x53

    aput-byte v16, v5, v6

    const/16 v6, 0x66

    const/16 v16, 0x63

    aput-byte v16, v5, v6

    const/16 v6, 0x67

    aput-byte v23, v5, v6

    const/16 v6, 0x68

    const/16 v16, -0x5c

    aput-byte v16, v5, v6

    const/16 v6, 0x69

    const/16 v16, -0x7f

    aput-byte v16, v5, v6

    const/16 v6, 0x6a

    aput-byte v24, v5, v6

    const/16 v6, 0x6b

    const/16 v16, 0x57

    aput-byte v16, v5, v6

    const/16 v6, 0x6c

    const/16 v16, -0x3d

    aput-byte v16, v5, v6

    const/16 v6, 0x6d

    const/16 v16, -0x53

    aput-byte v16, v5, v6

    const/16 v6, 0x6e

    const/16 v16, -0x5a

    aput-byte v16, v5, v6

    const/16 v6, 0x6f

    const/16 v16, 0x7b

    aput-byte v16, v5, v6

    const/16 v6, 0x70

    const/16 v16, -0x62

    aput-byte v16, v5, v6

    const/16 v6, 0x71

    aput-byte v24, v5, v6

    const/16 v6, 0x72

    const/16 v16, -0x3c

    aput-byte v16, v5, v6

    const/16 v6, 0x73

    const/16 v16, 0x4d

    aput-byte v16, v5, v6

    const/16 v6, 0x74

    const/16 v16, 0x71

    aput-byte v16, v5, v6

    const/16 v6, 0x75

    const/16 v16, -0x3c

    aput-byte v16, v5, v6

    const/16 v6, 0x76

    const/16 v16, 0x65

    aput-byte v16, v5, v6

    const/16 v6, 0x77

    const/16 v16, 0x51

    aput-byte v16, v5, v6

    const/16 v6, 0x39

    aput-byte v6, v5, v18

    const/16 v6, 0x79

    const/16 v16, -0x48

    aput-byte v16, v5, v6

    const/16 v6, 0x7a

    aput-byte v26, v5, v6

    const/16 v6, 0x7b

    aput-byte v19, v5, v6

    const/16 v6, 0x7c

    const/16 v16, -0x4a

    aput-byte v16, v5, v6

    const/16 v6, 0x7d

    aput-byte v25, v5, v6

    const/16 v6, 0x7e

    aput-byte v22, v5, v6

    const/16 v6, 0x7f

    const/16 v16, -0x76

    aput-byte v16, v5, v6

    const/16 v6, 0x80

    const/16 v16, -0x16

    aput-byte v16, v5, v6

    const/16 v6, 0x81

    const/16 v16, -0x4a

    aput-byte v16, v5, v6

    const/16 v6, 0x82

    const/16 v16, -0x1d

    aput-byte v16, v5, v6

    const/16 v6, 0x83

    const/16 v16, -0x67

    aput-byte v16, v5, v6

    const/16 v6, 0x84

    aput-byte v26, v5, v6

    const/16 v6, 0x85

    const/16 v16, -0x19

    aput-byte v16, v5, v6

    const/16 v6, 0x86

    const/16 v16, 0x13

    aput-byte v16, v5, v6

    const/16 v6, 0x87

    const/16 v16, -0x4e

    aput-byte v16, v5, v6

    const/16 v6, 0x88

    const/16 v16, 0x3e

    aput-byte v16, v5, v6

    const/16 v6, 0x89

    aput-byte v19, v5, v6

    const/16 v6, 0x8a

    aput-byte v17, v5, v6

    const/16 v6, 0x8b

    const/16 v16, -0x44

    aput-byte v16, v5, v6

    const/16 v6, 0x8c

    aput-byte v8, v5, v6

    const/16 v6, 0x8d

    aput-byte v22, v5, v6

    const/16 v6, 0x8e

    const/16 v16, -0x44

    aput-byte v16, v5, v6

    const/16 v6, 0x8f

    const/16 v16, 0x3a

    aput-byte v16, v5, v6

    const/16 v6, 0x90

    aput-byte v17, v5, v6

    const/16 v6, 0x91

    aput-byte v20, v5, v6

    const/16 v6, 0x92

    aput-byte v12, v5, v6

    const/16 v6, 0x93

    const/16 v12, -0xa

    aput-byte v12, v5, v6

    const/16 v6, 0x94

    const/16 v12, -0x5f

    aput-byte v12, v5, v6

    const/16 v6, 0x95

    const/16 v12, 0x14

    aput-byte v12, v5, v6

    const/16 v6, 0x96

    aput-byte v13, v5, v6

    const/16 v6, 0x97

    const/16 v12, 0x7c

    aput-byte v12, v5, v6

    const/16 v6, 0x98

    const/16 v12, -0x28

    aput-byte v12, v5, v6

    const/16 v6, 0x99

    const/16 v12, 0x63

    aput-byte v12, v5, v6

    const/16 v6, 0x9a

    aput-byte v17, v5, v6

    const/16 v6, 0x9b

    aput-byte v11, v5, v6

    const/16 v6, 0x9c

    const/16 v11, -0x7e

    aput-byte v11, v5, v6

    const/16 v6, 0x9d

    const/16 v11, -0xa

    aput-byte v11, v5, v6

    const/16 v6, 0x9e

    const/16 v11, 0x4f

    aput-byte v11, v5, v6

    const/16 v6, 0x9f

    const/16 v11, -0x1f

    aput-byte v11, v5, v6

    const/16 v6, 0xa0

    const/16 v11, -0x2a

    aput-byte v11, v5, v6

    const/16 v6, 0xa1

    const/16 v11, -0x72

    aput-byte v11, v5, v6

    const/16 v6, 0xa2

    aput-byte v14, v5, v6

    const/16 v6, 0xa3

    const/16 v11, 0x1b

    aput-byte v11, v5, v6

    const/16 v6, 0xa4

    const/16 v11, -0x66

    aput-byte v11, v5, v6

    const/16 v6, 0xa5

    const/16 v11, 0x72

    aput-byte v11, v5, v6

    const/16 v6, 0xa6

    const/16 v11, -0x6b

    aput-byte v11, v5, v6

    const/16 v6, 0xa7

    const/16 v11, -0x23

    aput-byte v11, v5, v6

    const/16 v6, 0xa8

    aput-byte v21, v5, v6

    const/16 v6, 0xa9

    aput-byte v10, v5, v6

    const/16 v6, 0xaa

    const/16 v11, 0x61

    aput-byte v11, v5, v6

    const/16 v6, 0xab

    const/16 v11, -0x9

    aput-byte v11, v5, v6

    const/16 v6, 0xac

    const/16 v11, 0x27

    aput-byte v11, v5, v6

    const/16 v6, 0xad

    const/16 v11, -0x14

    aput-byte v11, v5, v6

    const/16 v6, 0xae

    const/16 v11, 0x7b

    aput-byte v11, v5, v6

    const/16 v6, 0xaf

    const/16 v11, -0x25

    aput-byte v11, v5, v6

    const/16 v6, 0xb0

    const/16 v11, -0x44

    aput-byte v11, v5, v6

    const/16 v6, 0xb1

    const/16 v11, -0x4e

    aput-byte v11, v5, v6

    const/16 v6, 0xb2

    const/16 v11, -0x59

    aput-byte v11, v5, v6

    const/16 v6, 0xb3

    const/16 v11, 0xd

    aput-byte v11, v5, v6

    const/16 v6, 0xb4

    const/4 v11, 0x3

    aput-byte v11, v5, v6

    const/16 v6, 0xb5

    aput-byte v10, v5, v6

    const/16 v6, 0xb6

    aput-byte v10, v5, v6

    const/16 v6, 0xb7

    aput-byte v14, v5, v6

    const/16 v6, 0xb8

    const/16 v10, 0x28

    aput-byte v10, v5, v6

    const/16 v6, 0xb9

    aput-byte v15, v5, v6

    const/16 v6, 0xba

    aput-byte v20, v5, v6

    const/16 v6, 0xb3

    .line 58
    invoke-static {v5, v6, v4}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v4

    .line 59
    invoke-static {v5, v6}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v5

    .line 60
    invoke-static {v5, v4}, Lcom/uyumao/e;->a([B[B)[B

    .line 61
    invoke-static {v5, v3}, Lcom/uyumao/e;->a([BLjava/io/OutputStream;)V

    .line 62
    new-instance v4, Lorg/json/JSONObject;

    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v5, "c"

    .line 66
    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "p"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iget-object v10, v1, Lcom/uyumao/r$a;->a:Landroid/content/Context;

    invoke-static {v5, v6, v2, v10, v2}, Lcom/uyumao/t;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 69
    iget v5, v1, Lcom/uyumao/r$a;->b:I

    if-ne v8, v5, :cond_4c8

    const-string v5, "i"

    .line 70
    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-array v6, v8, [Ljava/lang/Class;

    const-class v10, Ljava/lang/String;

    aput-object v10, v6, v7

    new-array v10, v8, [Ljava/lang/Object;

    const-string v11, "a"

    invoke-virtual {v4, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    aput-object v11, v10, v7

    invoke-static {v5, v6, v10}, Lcom/uyumao/t;->a(Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    const-string v6, "m"

    .line 71
    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v10, "q"

    invoke-virtual {v4, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    new-array v11, v9, [Ljava/lang/Class;

    const-string v12, "i"

    invoke-virtual {v4, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/uyumao/t;->a(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v12

    aput-object v12, v11, v7

    sget-object v12, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v8

    new-array v9, v9, [Ljava/lang/Object;

    aput-object v5, v9, v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v9, v8

    invoke-static {v6, v10, v11, v2, v9}, Lcom/uyumao/t;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 72
    instance-of v6, v5, Ljava/util/List;

    if-eqz v6, :cond_518

    const-string v6, "r"

    .line 73
    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v9, "s"

    invoke-virtual {v4, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v6, v9}, Lcom/uyumao/t;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v6

    const-string/jumbo v9, "t"

    .line 74
    invoke-virtual {v4, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v10, "n"

    invoke-virtual {v4, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v9, v4}, Lcom/uyumao/t;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    .line 75
    check-cast v5, Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_4ae
    :goto_4ae
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_518

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .line 76
    invoke-static {v6, v9}, Lcom/uyumao/t;->a(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    invoke-static {v4, v9}, Lcom/uyumao/t;->a(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    if-eqz v9, :cond_4ae

    .line 78
    check-cast v9, Ljava/lang/String;

    invoke-virtual {v0, v9}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    goto :goto_4ae

    :cond_4c8
    const-string v5, "m"

    .line 87
    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string/jumbo v6, "u"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-array v9, v8, [Ljava/lang/Class;

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v10, v9, v7

    new-array v10, v8, [Ljava/lang/Object;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    aput-object v11, v10, v7

    invoke-static {v5, v6, v9, v2, v10}, Lcom/uyumao/t;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 88
    instance-of v6, v5, Ljava/util/List;

    if-eqz v6, :cond_518

    const-string/jumbo v6, "v"

    .line 89
    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v9, "n"

    invoke-virtual {v4, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v6, v4}, Lcom/uyumao/t;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    .line 90
    check-cast v5, Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_502
    :goto_502
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_518

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 91
    invoke-static {v4, v6}, Lcom/uyumao/t;->a(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    if-eqz v6, :cond_502

    .line 93
    check-cast v6, Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    goto :goto_502

    .line 102
    :cond_518
    invoke-virtual {v0}, Ljava/util/TreeSet;->isEmpty()Z

    move-result v4
    :try_end_51c
    .catchall {:try_start_f .. :try_end_51c} :catchall_7a2

    if-eqz v4, :cond_522

    .line 269
    invoke-static {v3}, Lcom/uyumao/n;->a(Ljava/io/Closeable;)V

    return-void

    :cond_522
    if-nez v2, :cond_528

    invoke-static {v3}, Lcom/uyumao/n;->a(Ljava/io/Closeable;)V

    return-void

    .line 270
    :cond_528
    :try_start_528
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 272
    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V

    .line 273
    invoke-virtual {v0}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v6, v7

    :cond_537
    :goto_537
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_597

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 274
    invoke-static {v2, v9, v7}, Lcom/uyumao/n;->a(Ljava/lang/Object;Ljava/lang/String;I)Ljava/lang/Object;

    move-result-object v9

    if-nez v9, :cond_54a

    goto :goto_537

    .line 278
    :cond_54a
    new-instance v10, Lcom/uyumao/p;

    invoke-direct {v10, v2, v9}, Lcom/uyumao/p;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 279
    new-instance v9, Lorg/json/JSONObject;

    invoke-direct {v9}, Lorg/json/JSONObject;-><init>()V
    :try_end_554
    .catchall {:try_start_528 .. :try_end_554} :catchall_7a2

    const-string v11, "a"

    .line 280
    :try_start_556
    iget-object v12, v10, Lcom/uyumao/p;->b:Ljava/lang/String;

    invoke-virtual {v9, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_55b
    .catchall {:try_start_556 .. :try_end_55b} :catchall_7a2

    const-string v11, "p"

    .line 281
    :try_start_55d
    iget-object v12, v10, Lcom/uyumao/p;->a:Ljava/lang/String;

    invoke-virtual {v9, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_562
    .catchall {:try_start_55d .. :try_end_562} :catchall_7a2

    const-string/jumbo v11, "v"

    .line 282
    :try_start_565
    iget-object v12, v10, Lcom/uyumao/p;->c:Ljava/lang/String;

    invoke-virtual {v9, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_56a
    .catchall {:try_start_565 .. :try_end_56a} :catchall_7a2

    const-string/jumbo v11, "t"

    .line 283
    :try_start_56d
    iget v12, v10, Lcom/uyumao/p;->f:I

    invoke-virtual {v9, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_572
    .catchall {:try_start_56d .. :try_end_572} :catchall_7a2

    const-string v11, "i"

    .line 284
    :try_start_574
    iget-wide v12, v10, Lcom/uyumao/p;->d:J

    invoke-virtual {v9, v11, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_579
    .catchall {:try_start_574 .. :try_end_579} :catchall_7a2

    const-string/jumbo v11, "u"

    .line 285
    :try_start_57c
    iget-wide v12, v10, Lcom/uyumao/p;->e:J

    invoke-virtual {v9, v11, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 287
    invoke-virtual {v5, v9}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v6, v6, 0x1

    .line 289
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v9

    iget v10, v1, Lcom/uyumao/r$a;->c:I

    if-ne v9, v10, :cond_537

    .line 290
    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 291
    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V

    goto :goto_537

    .line 294
    :cond_597
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-lez v0, :cond_5a0

    .line 295
    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 307
    :cond_5a0
    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0
    :try_end_5a4
    .catchall {:try_start_57c .. :try_end_5a4} :catchall_7a2

    if-eqz v0, :cond_5aa

    .line 427
    invoke-static {v3}, Lcom/uyumao/n;->a(Ljava/io/Closeable;)V

    return-void

    .line 428
    :cond_5aa
    :try_start_5aa
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V
    :try_end_5af
    .catchall {:try_start_5aa .. :try_end_5af} :catchall_7a2

    const-string/jumbo v2, "zid"

    .line 429
    :try_start_5b2
    iget-object v5, v1, Lcom/uyumao/r$a;->a:Landroid/content/Context;

    invoke-static {v5}, Lcom/umeng/commonsdk/utils/UMUtils;->getZid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_5bb
    .catchall {:try_start_5b2 .. :try_end_5bb} :catchall_7a2

    const-string v2, "appkey"

    .line 430
    :try_start_5bd
    iget-object v5, v1, Lcom/uyumao/r$a;->d:Ljava/lang/String;

    invoke-virtual {v0, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_5c2
    .catchall {:try_start_5bd .. :try_end_5c2} :catchall_7a2

    const-string/jumbo v2, "umid"

    .line 431
    :try_start_5c5
    iget-object v5, v1, Lcom/uyumao/r$a;->a:Landroid/content/Context;

    invoke-static {v5}, Lcom/umeng/commonsdk/utils/UMUtils;->getUMId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string/jumbo v2, "v"

    const-string v5, "3.0"

    .line 435
    invoke-virtual {v0, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "sdk_v"

    const-string v5, "1.1.2"

    .line 436
    invoke-virtual {v0, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_5dd
    .catchall {:try_start_5c5 .. :try_end_5dd} :catchall_7a2

    const-string v2, "os_v"

    .line 437
    :try_start_5df
    sget-object v5, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v0, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_5e4
    .catchall {:try_start_5df .. :try_end_5e4} :catchall_7a2

    const-string v2, "brand"

    .line 438
    :try_start_5e6
    invoke-static {}, Lcom/uyumao/n;->b()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_5ed
    .catchall {:try_start_5e6 .. :try_end_5ed} :catchall_7a2

    const-string v2, "model"

    .line 439
    :try_start_5ef
    invoke-static {}, Lcom/uyumao/n;->c()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 440
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v5, "uuid"

    .line 441
    invoke-virtual {v0, v5, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string/jumbo v5, "smart_id"

    .line 442
    invoke-virtual {v0, v5, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string/jumbo v2, "src"

    const-string v5, "risk"

    .line 443
    invoke-virtual {v0, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_612
    .catchall {:try_start_5ef .. :try_end_612} :catchall_7a2

    const-string v2, "imei"

    .line 445
    :try_start_614
    iget-object v5, v1, Lcom/uyumao/r$a;->a:Landroid/content/Context;

    invoke-static {v5}, Lcom/umeng/commonsdk/statistics/common/DeviceConfig;->getImeiNew(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_61d
    .catchall {:try_start_614 .. :try_end_61d} :catchall_7a2

    const-string v2, "oaid"

    .line 447
    :try_start_61f
    iget-object v5, v1, Lcom/uyumao/r$a;->a:Landroid/content/Context;

    invoke-static {v5}, Lcom/umeng/commonsdk/statistics/common/DeviceConfig;->getOaid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_628
    .catchall {:try_start_61f .. :try_end_628} :catchall_628

    :catchall_628
    const-string v2, "idfa"

    .line 451
    :try_start_62a
    iget-object v5, v1, Lcom/uyumao/r$a;->a:Landroid/content/Context;

    invoke-static {v5}, Lcom/umeng/commonsdk/statistics/common/DeviceConfig;->getIdfa(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_633
    .catchall {:try_start_62a .. :try_end_633} :catchall_633

    :catchall_633
    const-string v2, "android_id"

    .line 454
    :try_start_635
    iget-object v5, v1, Lcom/uyumao/r$a;->a:Landroid/content/Context;

    invoke-static {v5}, Lcom/umeng/commonsdk/statistics/common/DeviceConfig;->getAndroidId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_63e
    .catchall {:try_start_635 .. :try_end_63e} :catchall_7a2

    const-string v2, "pkg"

    .line 457
    :try_start_640
    iget-object v5, v1, Lcom/uyumao/r$a;->a:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_649
    .catchall {:try_start_640 .. :try_end_649} :catchall_7a2

    const-string v2, "app_v"

    .line 458
    :try_start_64b
    iget-object v5, v1, Lcom/uyumao/r$a;->a:Landroid/content/Context;

    invoke-static {v5}, Lcom/umeng/commonsdk/utils/UMUtils;->getAppVersionName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_654
    .catchall {:try_start_64b .. :try_end_654} :catchall_7a2

    const-string v2, "board"

    .line 459
    :try_start_656
    invoke-static {}, Lcom/uyumao/n;->a()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_65d
    .catchall {:try_start_656 .. :try_end_65d} :catchall_7a2

    .line 461
    :try_start_65d
    iget-object v2, v1, Lcom/uyumao/r$a;->a:Landroid/content/Context;

    invoke-static {v2}, Lcom/umeng/commonsdk/utils/UMUtils;->getLocale(Landroid/content/Context;)Ljava/util/Locale;

    move-result-object v2
    :try_end_663
    .catchall {:try_start_65d .. :try_end_663} :catchall_66e

    if-eqz v2, :cond_66e

    const-string v5, "os_lang"

    .line 463
    :try_start_667
    invoke-virtual {v2}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v5, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_66e
    .catchall {:try_start_667 .. :try_end_66e} :catchall_66e

    :catchall_66e
    :cond_66e
    const-string v2, "c_ts"

    .line 467
    :try_start_670
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    invoke-virtual {v0, v2, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string/jumbo v2, "total"

    .line 468
    invoke-virtual {v0, v2, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_67d
    .catchall {:try_start_670 .. :try_end_67d} :catchall_7a2

    const-string v2, "os_i"

    .line 471
    :try_start_67f
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v0, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_684
    .catchall {:try_start_67f .. :try_end_684} :catchall_69c

    const-string v2, "os_t"

    .line 472
    :try_start_686
    iget-object v5, v1, Lcom/uyumao/r$a;->a:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v5

    iget v5, v5, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    invoke-virtual {v0, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_691
    .catchall {:try_start_686 .. :try_end_691} :catchall_69c

    const-string v2, "grant"

    .line 473
    :try_start_693
    iget-object v5, v1, Lcom/uyumao/r$a;->a:Landroid/content/Context;

    invoke-static {v5}, Lcom/uyumao/n;->a(Landroid/content/Context;)Z

    move-result v5

    invoke-virtual {v0, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_69c
    .catchall {:try_start_693 .. :try_end_69c} :catchall_69c

    :catchall_69c
    :try_start_69c
    const-string v2, "os"

    const-string v5, "Android"

    .line 478
    invoke-virtual {v0, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 479
    iget-object v2, v1, Lcom/uyumao/r$a;->a:Landroid/content/Context;

    invoke-static {v2}, Lcom/umeng/commonsdk/statistics/common/DeviceConfig;->getNetworkAccessMode(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v2
    :try_end_6a9
    .catchall {:try_start_69c .. :try_end_6a9} :catchall_6f3

    const-string v5, "Wi-Fi"

    .line 480
    :try_start_6ab
    aget-object v6, v2, v7

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6bc

    const-string v5, "access"

    const-string/jumbo v6, "wifi"

    .line 481
    invoke-virtual {v0, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_6bb
    .catchall {:try_start_6ab .. :try_end_6bb} :catchall_6f3

    goto :goto_6d6

    :cond_6bc
    const-string v5, "2G/3G"

    .line 483
    :try_start_6be
    aget-object v6, v2, v7

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6ce

    const-string v5, "access"

    const-string v6, "2G/3G"

    .line 484
    invoke-virtual {v0, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_6d6

    :cond_6ce
    const-string v5, "access"

    const-string/jumbo v6, "unknown"

    .line 487
    invoke-virtual {v0, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_6d6
    .catchall {:try_start_6be .. :try_end_6d6} :catchall_6f3

    :goto_6d6
    const-string v5, ""

    .line 489
    :try_start_6d8
    aget-object v6, v2, v8

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5
    :try_end_6de
    .catchall {:try_start_6d8 .. :try_end_6de} :catchall_6f3

    if-nez v5, :cond_6e8

    const-string/jumbo v5, "sub_access"

    .line 490
    :try_start_6e3
    aget-object v2, v2, v8

    invoke-virtual {v0, v5, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_6e8
    .catchall {:try_start_6e3 .. :try_end_6e8} :catchall_6f3

    :cond_6e8
    const-string v2, "display_name"

    .line 492
    :try_start_6ea
    iget-object v5, v1, Lcom/uyumao/r$a;->a:Landroid/content/Context;

    invoke-static {v5}, Lcom/umeng/commonsdk/statistics/common/DeviceConfig;->getAppName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_6f3
    .catchall {:try_start_6ea .. :try_end_6f3} :catchall_6f3

    .line 500
    :catchall_6f3
    :try_start_6f3
    iget-object v2, v1, Lcom/uyumao/r$a;->e:Lcom/uyumao/r;

    invoke-static {v2}, Lcom/uyumao/r;->a(Lcom/uyumao/r;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v5, "sdk"

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v5, ","

    invoke-virtual {v2, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 501
    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V

    move v6, v7

    .line 502
    :goto_70b
    array-length v9, v2

    if-ge v6, v9, :cond_716

    .line 503
    aget-object v9, v2, v6

    invoke-virtual {v5, v9}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v6, v6, 0x1

    goto :goto_70b

    :cond_716
    const-string v2, "sdk"

    .line 505
    invoke-virtual {v0, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_71b
    .catchall {:try_start_6f3 .. :try_end_71b} :catchall_767

    const-string v2, "hit_sdk"

    .line 507
    :try_start_71d
    iget-object v5, v1, Lcom/uyumao/r$a;->e:Lcom/uyumao/r;

    invoke-static {v5}, Lcom/uyumao/r;->a(Lcom/uyumao/r;)Lorg/json/JSONObject;

    move-result-object v5

    const-string v6, "hit_sdk"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_72c
    .catchall {:try_start_71d .. :try_end_72c} :catchall_767

    const-string v2, "local_hit_sdk"

    .line 509
    :try_start_72e
    iget-object v5, v1, Lcom/uyumao/r$a;->e:Lcom/uyumao/r;

    invoke-static {v5}, Lcom/uyumao/r;->a(Lcom/uyumao/r;)Lorg/json/JSONObject;

    move-result-object v5

    const-string v6, "local_hit_sdk"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 511
    iget-object v2, v1, Lcom/uyumao/r$a;->e:Lcom/uyumao/r;

    invoke-static {v2}, Lcom/uyumao/r;->a(Lcom/uyumao/r;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v5, "actionName"

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 513
    new-instance v5, Lorg/json/JSONArray;

    iget-object v6, v1, Lcom/uyumao/r$a;->e:Lcom/uyumao/r;

    invoke-static {v6}, Lcom/uyumao/r;->a(Lcom/uyumao/r;)Lorg/json/JSONObject;

    move-result-object v6

    const-string v9, "forbid_sdk"

    invoke-virtual {v6, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 514
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    .line 515
    invoke-virtual {v6, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "forbid_sdk"

    .line 516
    invoke-virtual {v0, v2, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_767
    .catchall {:try_start_72e .. :try_end_767} :catchall_767

    .line 525
    :catchall_767
    :try_start_767
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v2

    .line 527
    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_76f
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_79e

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/json/JSONArray;

    add-int/2addr v7, v8

    const-string v6, "batch"

    .line 528
    invoke-virtual {v0, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v6, "batch_num"

    .line 529
    invoke-virtual {v0, v6, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_786
    .catchall {:try_start_767 .. :try_end_786} :catchall_7a2

    const-string v6, "batch_pkg_num"

    .line 530
    :try_start_788
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v9

    invoke-virtual {v0, v6, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v6, "apl"

    .line 531
    invoke-virtual {v0, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_794
    .catchall {:try_start_788 .. :try_end_794} :catchall_7a2

    const-string v5, "https://yumao.puata.info/cc_info"

    .line 533
    :try_start_796
    iget-object v6, v1, Lcom/uyumao/r$a;->d:Ljava/lang/String;

    invoke-static {v0, v5, v6}, Lcom/uyumao/e;->a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_79b
    .catch Ljava/lang/Exception; {:try_start_796 .. :try_end_79b} :catch_79c
    .catchall {:try_start_796 .. :try_end_79b} :catchall_7a2

    goto :goto_76f

    :catch_79c
    move-exception v0

    .line 538
    :try_start_79d
    throw v0
    :try_end_79e
    .catchall {:try_start_79d .. :try_end_79e} :catchall_7a2

    .line 544
    :cond_79e
    invoke-static {v3}, Lcom/uyumao/n;->a(Ljava/io/Closeable;)V

    goto :goto_7ac

    :catchall_7a2
    move-exception v0

    move-object v2, v3

    goto :goto_7a6

    :catchall_7a5
    move-exception v0

    .line 545
    :goto_7a6
    :try_start_7a6
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;
    :try_end_7a9
    .catchall {:try_start_7a6 .. :try_end_7a9} :catchall_7ad

    .line 547
    invoke-static {v2}, Lcom/uyumao/n;->a(Ljava/io/Closeable;)V

    :goto_7ac
    return-void

    :catchall_7ad
    move-exception v0

    move-object v3, v0

    invoke-static {v2}, Lcom/uyumao/n;->a(Ljava/io/Closeable;)V

    .line 548
    throw v3
.end method
