###### Class com.uc.crashsdk.b (com.uc.crashsdk.b)
.class public Lcom/uc/crashsdk/b;
.super Ljava/lang/Object;
.source "ProGuard"


# static fields
.field private static A:Z = false

.field private static B:Z = false

.field private static C:Z = false

.field private static D:Z = false

.field private static E:Z = false

.field private static F:Z = false

.field private static final G:Ljava/lang/Object;

.field private static H:Ljava/lang/String; = null

.field private static I:I = 0x0

.field private static J:Z = false

.field private static K:Z = false

.field private static L:Z = true

.field private static M:Ljava/io/RandomAccessFile; = null

.field private static N:Z = false

.field private static final O:Ljava/lang/Object;

.field private static P:Ljava/lang/String; = null

.field private static Q:Z = false

.field private static volatile R:[Ljava/lang/Object; = null

.field private static S:Ljava/lang/Runnable; = null

.field private static T:Z = false

.field private static U:J = 0x0L

.field private static final V:Ljava/lang/Object;

.field private static W:J = 0x0L

.field private static X:Z = false

.field private static Y:Z = false

.field private static Z:Z = false

.field public static a:Z = false

.field private static aa:J = 0x0L

.field private static final ab:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/app/Activity;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static ac:Z = false

.field private static ad:Ljava/lang/String; = null

.field private static ae:Z = false

.field private static af:Z = false

.field private static ag:Z = false

.field private static ah:Z = false

.field private static ai:Z = false

.field private static final aj:Ljava/lang/Object;

.field private static ak:Landroid/app/PendingIntent; = null

.field public static b:Z = false

.field public static c:Z = false

.field public static d:Z = false

.field public static final e:Ljava/lang/Object;

.field public static f:Z = false

.field public static g:Z = true

.field public static h:Z = false

.field static final synthetic i:Z = true

.field private static j:Ljava/lang/String; = null

.field private static k:Ljava/lang/String; = null

.field private static l:Ljava/lang/String; = null

.field private static m:Ljava/lang/String; = null

.field private static n:Ljava/lang/String; = null

.field private static o:Ljava/lang/String; = null

.field private static p:Ljava/lang/String; = null

.field private static q:Ljava/lang/String; = null

.field private static r:Ljava/lang/String; = null

.field private static s:Ljava/lang/String; = null

.field private static t:Ljava/lang/String; = null

.field private static u:Ljava/lang/String; = null

.field private static v:Ljava/lang/String; = null

.field private static w:Ljava/lang/String; = null

.field private static x:Z = false

.field private static y:Z = false

.field private static volatile z:Z = false


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 82
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/uc/crashsdk/b;->e:Ljava/lang/Object;

    .line 98
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/uc/crashsdk/b;->G:Ljava/lang/Object;

    .line 523
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/uc/crashsdk/b;->O:Ljava/lang/Object;

    .line 531
    new-instance v0, Lcom/uc/crashsdk/a/e;

    const/16 v1, 0x65

    invoke-direct {v0, v1}, Lcom/uc/crashsdk/a/e;-><init>(I)V

    sput-object v0, Lcom/uc/crashsdk/b;->S:Ljava/lang/Runnable;

    const/4 v0, 0x0

    .line 548
    sput-boolean v0, Lcom/uc/crashsdk/b;->T:Z

    const-wide/16 v1, 0x0

    .line 605
    sput-wide v1, Lcom/uc/crashsdk/b;->U:J

    .line 665
    new-instance v3, Ljava/lang/Object;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    sput-object v3, Lcom/uc/crashsdk/b;->V:Ljava/lang/Object;

    .line 666
    sput-wide v1, Lcom/uc/crashsdk/b;->W:J

    .line 709
    sput-boolean v0, Lcom/uc/crashsdk/b;->X:Z

    .line 719
    sput-boolean v0, Lcom/uc/crashsdk/b;->Y:Z

    .line 720
    sput-boolean v0, Lcom/uc/crashsdk/b;->Z:Z

    .line 721
    sput-wide v1, Lcom/uc/crashsdk/b;->aa:J

    .line 810
    new-instance v1, Ljava/util/WeakHashMap;

    invoke-direct {v1}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v1, Lcom/uc/crashsdk/b;->ab:Ljava/util/WeakHashMap;

    .line 812
    sput-boolean v0, Lcom/uc/crashsdk/b;->ac:Z

    const/4 v1, 0x0

    .line 814
    sput-object v1, Lcom/uc/crashsdk/b;->ad:Ljava/lang/String;

    .line 1124
    sput-boolean v0, Lcom/uc/crashsdk/b;->ae:Z

    .line 1125
    sput-boolean v0, Lcom/uc/crashsdk/b;->af:Z

    .line 1126
    sput-boolean v0, Lcom/uc/crashsdk/b;->ag:Z

    .line 1329
    sput-boolean v0, Lcom/uc/crashsdk/b;->ah:Z

    .line 1330
    sput-boolean v0, Lcom/uc/crashsdk/b;->ai:Z

    .line 1331
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/uc/crashsdk/b;->aj:Ljava/lang/Object;

    .line 1374
    sput-object v1, Lcom/uc/crashsdk/b;->ak:Landroid/app/PendingIntent;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static A()Z
    .registers 1

    .line 716
    sget-boolean v0, Lcom/uc/crashsdk/b;->Y:Z

    if-nez v0, :cond_d

    invoke-static {}, Lcom/uc/crashsdk/b;->ad()Z

    move-result v0

    if-nez v0, :cond_b

    goto :goto_d

    :cond_b
    const/4 v0, 0x0

    return v0

    :cond_d
    :goto_d
    const/4 v0, 0x1

    return v0
.end method

.method static B()Z
    .registers 1

    .line 803
    sget-boolean v0, Lcom/uc/crashsdk/b;->Y:Z

    if-eqz v0, :cond_a

    sget-boolean v0, Lcom/uc/crashsdk/b;->x:Z

    if-nez v0, :cond_a

    const/4 v0, 0x1

    return v0

    :cond_a
    const/4 v0, 0x0

    return v0
.end method

.method static C()V
    .registers 2

    .line 955
    new-instance v0, Lcom/uc/crashsdk/a/e;

    const/16 v1, 0x64

    invoke-direct {v0, v1}, Lcom/uc/crashsdk/a/e;-><init>(I)V

    const/4 v1, 0x2

    invoke-static {v1, v0}, Lcom/uc/crashsdk/a/f;->a(ILjava/lang/Runnable;)Z

    return-void
.end method

.method static D()V
    .registers 2

    .line 960
    sget-boolean v0, Lcom/uc/crashsdk/b;->d:Z

    if-eqz v0, :cond_d

    sget-object v0, Lcom/uc/crashsdk/b;->ad:Ljava/lang/String;

    if-eqz v0, :cond_d

    const/16 v1, 0x81

    .line 961
    invoke-static {v1, v0}, Lcom/uc/crashsdk/JNIBridge;->set(ILjava/lang/String;)J

    :cond_d
    return-void
.end method

.method static E()Ljava/lang/String;
    .registers 1

    .line 966
    sget-object v0, Lcom/uc/crashsdk/b;->ad:Ljava/lang/String;

    if-nez v0, :cond_6

    const-string v0, ""

    :cond_6
    return-object v0
.end method

.method public static F()Z
    .registers 3

    .line 1129
    sget-boolean v0, Lcom/uc/crashsdk/b;->ae:Z

    if-nez v0, :cond_2a

    .line 1130
    sget-object v0, Lcom/uc/crashsdk/a;->a:Ljava/lang/String;

    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_1b

    sget-object v0, Lcom/uc/crashsdk/a;->a:Ljava/lang/String;

    invoke-static {}, Lcom/uc/crashsdk/e;->h()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b

    move v0, v1

    goto :goto_1c

    :cond_1b
    const/4 v0, 0x0

    :goto_1c
    if-eqz v0, :cond_28

    sput-boolean v1, Lcom/uc/crashsdk/b;->af:Z

    sget-boolean v0, Lcom/uc/crashsdk/b;->d:Z

    if-eqz v0, :cond_28

    const/4 v0, 0x2

    invoke-static {v0, v1}, Lcom/uc/crashsdk/JNIBridge;->set(IZ)J

    .line 1131
    :cond_28
    sput-boolean v1, Lcom/uc/crashsdk/b;->ae:Z

    .line 1133
    :cond_2a
    sget-boolean v0, Lcom/uc/crashsdk/b;->af:Z

    return v0
.end method

.method static G()V
    .registers 2

    const/4 v0, 0x1

    .line 1151
    sput-boolean v0, Lcom/uc/crashsdk/b;->ag:Z

    .line 1152
    sget-boolean v1, Lcom/uc/crashsdk/b;->d:Z

    if-eqz v1, :cond_c

    const/16 v1, 0x22

    .line 1153
    invoke-static {v1, v0}, Lcom/uc/crashsdk/JNIBridge;->set(IZ)J

    :cond_c
    return-void
.end method

.method public static H()Z
    .registers 1

    .line 1158
    sget-boolean v0, Lcom/uc/crashsdk/b;->ag:Z

    return v0
.end method

.method public static I()I
    .registers 2

    .line 1162
    invoke-static {}, Lcom/uc/crashsdk/b;->U()Z

    move-result v0

    .line 1163
    invoke-static {}, Lcom/uc/crashsdk/b;->t()Z

    move-result v1

    if-eqz v1, :cond_10

    if-eqz v0, :cond_e

    const/4 v0, 0x3

    return v0

    :cond_e
    const/4 v0, 0x6

    return v0

    .line 1169
    :cond_10
    invoke-static {}, Lcom/uc/crashsdk/b;->s()Z

    move-result v1

    if-eqz v1, :cond_1c

    if-eqz v0, :cond_1a

    const/4 v0, 0x2

    return v0

    :cond_1a
    const/4 v0, 0x5

    return v0

    :cond_1c
    if-eqz v0, :cond_20

    const/4 v0, 0x4

    return v0

    :cond_20
    const/4 v0, 0x1

    return v0
.end method

.method public static J()I
    .registers 4

    .line 1183
    invoke-static {}, Lcom/uc/crashsdk/b;->V()Z

    move-result v0

    .line 1184
    invoke-static {}, Lcom/uc/crashsdk/b;->W()Z

    move-result v1

    .line 1185
    invoke-static {}, Lcom/uc/crashsdk/b;->X()Z

    move-result v2

    .line 1186
    invoke-static {}, Lcom/uc/crashsdk/b;->t()Z

    move-result v3

    if-eqz v3, :cond_24

    if-eqz v0, :cond_17

    const/16 v0, 0xc

    return v0

    :cond_17
    if-eqz v1, :cond_1c

    const/16 v0, 0xe

    return v0

    :cond_1c
    if-eqz v2, :cond_21

    const/16 v0, 0x10

    return v0

    :cond_21
    const/16 v0, 0x62

    return v0

    .line 1195
    :cond_24
    invoke-static {}, Lcom/uc/crashsdk/b;->s()Z

    move-result v3

    if-eqz v3, :cond_3c

    if-eqz v0, :cond_2f

    const/16 v0, 0xb

    return v0

    :cond_2f
    if-eqz v1, :cond_34

    const/16 v0, 0xd

    return v0

    :cond_34
    if-eqz v2, :cond_39

    const/16 v0, 0xf

    return v0

    :cond_39
    const/16 v0, 0x61

    return v0

    :cond_3c
    const/4 v0, 0x1

    return v0
.end method

.method static K()V
    .registers 5

    .line 1214
    sget-boolean v0, Lcom/uc/crashsdk/b;->d:Z

    if-eqz v0, :cond_16

    .line 1215
    sget v0, Lcom/uc/crashsdk/b;->I:I

    int-to-long v0, v0

    const-string v2, "12"

    const/4 v3, 0x0

    const/16 v4, 0x1b

    invoke-static {v4, v0, v1, v2, v3}, Lcom/uc/crashsdk/JNIBridge;->nativeSet(IJLjava/lang/String;[Ljava/lang/Object;)J

    const/16 v0, 0x1e

    .line 1217
    sget-boolean v1, Lcom/uc/crashsdk/b;->L:Z

    invoke-static {v0, v1}, Lcom/uc/crashsdk/JNIBridge;->set(IZ)J

    :cond_16
    return-void
.end method

.method public static L()Z
    .registers 2

    .line 1334
    sget-boolean v0, Lcom/uc/crashsdk/b;->ai:Z

    if-nez v0, :cond_19

    .line 1335
    sget-object v0, Lcom/uc/crashsdk/b;->aj:Ljava/lang/Object;

    monitor-enter v0

    .line 1336
    :try_start_7
    sget-boolean v1, Lcom/uc/crashsdk/b;->ai:Z

    if-nez v1, :cond_14

    .line 1337
    invoke-static {}, Lcom/uc/crashsdk/b;->ae()Z

    move-result v1

    sput-boolean v1, Lcom/uc/crashsdk/b;->ah:Z

    const/4 v1, 0x1

    .line 1338
    sput-boolean v1, Lcom/uc/crashsdk/b;->ai:Z

    .line 1340
    :cond_14
    monitor-exit v0

    goto :goto_19

    :catchall_16
    move-exception v1

    monitor-exit v0
    :try_end_18
    .catchall {:try_start_7 .. :try_end_18} :catchall_16

    throw v1

    .line 1342
    :cond_19
    :goto_19
    sget-boolean v0, Lcom/uc/crashsdk/b;->ah:Z

    return v0
.end method

.method public static M()V
    .registers 3

    .line 1377
    invoke-static {}, Lcom/uc/crashsdk/e;->F()Z

    move-result v0

    if-nez v0, :cond_3a

    invoke-static {}, Lcom/uc/crashsdk/b;->L()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_3a

    .line 1380
    :cond_d
    sget-object v0, Lcom/uc/crashsdk/b;->ak:Landroid/app/PendingIntent;

    if-eqz v0, :cond_12

    return-void

    .line 1384
    :cond_12
    invoke-static {}, Lcom/uc/crashsdk/g;->h()I

    move-result v0

    if-gez v0, :cond_19

    return-void

    .line 1392
    :cond_19
    :try_start_19
    invoke-static {}, Lcom/uc/crashsdk/a/g;->a()Landroid/content/Context;

    move-result-object v0

    .line 1393
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const/high16 v2, 0x14000000

    .line 1394
    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const/4 v2, 0x0

    .line 1395
    invoke-static {v0, v2, v1, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    sput-object v0, Lcom/uc/crashsdk/b;->ak:Landroid/app/PendingIntent;
    :try_end_35
    .catchall {:try_start_19 .. :try_end_35} :catchall_36

    return-void

    :catchall_36
    move-exception v0

    .line 1396
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    :cond_3a
    :goto_3a
    return-void
.end method

.method static N()Z
    .registers 6

    .line 1444
    sget-object v0, Lcom/uc/crashsdk/b;->ak:Landroid/app/PendingIntent;

    const/4 v1, 0x0

    if-nez v0, :cond_b

    const-string v0, "Restart intent is null!"

    .line 1445
    invoke-static {v0}, Lcom/uc/crashsdk/a/a;->b(Ljava/lang/String;)V

    return v1

    :cond_b
    :try_start_b
    const-string v0, "restarting ..."

    const-string v2, "crashsdk"

    .line 1449
    invoke-static {v2, v0}, Lcom/uc/crashsdk/a/a;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 1450
    invoke-static {}, Lcom/uc/crashsdk/a/g;->a()Landroid/content/Context;

    move-result-object v0

    const-string v2, "alarm"

    .line 1451
    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    .line 1452
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-wide/16 v4, 0xc8

    add-long/2addr v2, v4

    sget-object v4, Lcom/uc/crashsdk/b;->ak:Landroid/app/PendingIntent;

    const/4 v5, 0x1

    invoke-virtual {v0, v5, v2, v3, v4}, Landroid/app/AlarmManager;->set(IJLandroid/app/PendingIntent;)V
    :try_end_2b
    .catchall {:try_start_b .. :try_end_2b} :catchall_2c

    return v5

    :catchall_2c
    move-exception v0

    .line 1454
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    return v1
.end method

.method static synthetic O()Z
    .registers 1

    const/4 v0, 0x1

    .line 30
    sput-boolean v0, Lcom/uc/crashsdk/b;->ac:Z

    return v0
.end method

.method static synthetic P()Ljava/util/WeakHashMap;
    .registers 1

    .line 30
    sget-object v0, Lcom/uc/crashsdk/b;->ab:Ljava/util/WeakHashMap;

    return-object v0
.end method

.method private static Q()Ljava/lang/String;
    .registers 1

    .line 167
    sget-object v0, Lcom/uc/crashsdk/b;->j:Ljava/lang/String;

    if-nez v0, :cond_d

    const-string/jumbo v0, "ss"

    .line 168
    invoke-static {v0}, Lcom/uc/crashsdk/b;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/uc/crashsdk/b;->j:Ljava/lang/String;

    .line 170
    :cond_d
    sget-object v0, Lcom/uc/crashsdk/b;->j:Ljava/lang/String;

    return-object v0
.end method

.method private static R()Ljava/lang/String;
    .registers 1

    .line 181
    sget-object v0, Lcom/uc/crashsdk/b;->l:Ljava/lang/String;

    if-nez v0, :cond_c

    const-string v0, "ctn"

    .line 182
    invoke-static {v0}, Lcom/uc/crashsdk/b;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/uc/crashsdk/b;->l:Ljava/lang/String;

    .line 184
    :cond_c
    sget-object v0, Lcom/uc/crashsdk/b;->l:Ljava/lang/String;

    return-object v0
.end method

.method private static S()Ljava/lang/String;
    .registers 1

    .line 188
    sget-object v0, Lcom/uc/crashsdk/b;->m:Ljava/lang/String;

    if-nez v0, :cond_c

    const-string v0, "cta"

    .line 189
    invoke-static {v0}, Lcom/uc/crashsdk/b;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/uc/crashsdk/b;->m:Ljava/lang/String;

    .line 191
    :cond_c
    sget-object v0, Lcom/uc/crashsdk/b;->m:Ljava/lang/String;

    return-object v0
.end method

.method private static T()V
    .registers 5

    .line 320
    sget-boolean v0, Lcom/uc/crashsdk/b;->z:Z

    if-nez v0, :cond_80

    sget-boolean v0, Lcom/uc/crashsdk/b;->y:Z

    if-eqz v0, :cond_a

    goto/16 :goto_80

    .line 324
    :cond_a
    sget-object v0, Lcom/uc/crashsdk/b;->G:Ljava/lang/Object;

    monitor-enter v0

    .line 326
    :try_start_d
    sget-boolean v1, Lcom/uc/crashsdk/b;->z:Z

    if-eqz v1, :cond_13

    .line 327
    monitor-exit v0

    return-void

    .line 330
    :cond_13
    invoke-static {}, Lcom/uc/crashsdk/g;->W()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/uc/crashsdk/b;->f(Ljava/lang/String;)Z

    .line 332
    invoke-static {}, Lcom/uc/crashsdk/b;->p()Ljava/lang/String;

    move-result-object v1

    .line 333
    new-instance v2, Ljava/io/File;

    invoke-static {}, Lcom/uc/crashsdk/b;->b()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 334
    new-instance v3, Ljava/io/File;

    invoke-static {}, Lcom/uc/crashsdk/b;->R()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const-string v4, "f"

    .line 336
    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    sput-boolean v4, Lcom/uc/crashsdk/b;->A:Z

    const-string v4, "b"

    .line 337
    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    sput-boolean v1, Lcom/uc/crashsdk/b;->B:Z

    .line 339
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v1

    sput-boolean v1, Lcom/uc/crashsdk/b;->D:Z

    .line 340
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v1

    sput-boolean v1, Lcom/uc/crashsdk/b;->E:Z

    .line 342
    sget-boolean v2, Lcom/uc/crashsdk/b;->D:Z

    const/4 v3, 0x1

    if-nez v2, :cond_56

    if-eqz v1, :cond_54

    goto :goto_56

    :cond_54
    const/4 v1, 0x0

    goto :goto_57

    :cond_56
    :goto_56
    move v1, v3

    .line 343
    :goto_57
    sput-boolean v1, Lcom/uc/crashsdk/b;->C:Z

    if-nez v1, :cond_6b

    sget-boolean v1, Lcom/uc/crashsdk/b;->A:Z

    if-nez v1, :cond_63

    sget-boolean v1, Lcom/uc/crashsdk/b;->B:Z

    if-eqz v1, :cond_6b

    .line 345
    :cond_63
    invoke-static {}, Lcom/uc/crashsdk/b;->r()Z

    move-result v1

    .line 346
    sput-boolean v1, Lcom/uc/crashsdk/b;->F:Z

    sput-boolean v1, Lcom/uc/crashsdk/b;->C:Z
    :try_end_6b
    .catchall {:try_start_d .. :try_end_6b} :catchall_7d

    .line 354
    :cond_6b
    :try_start_6b
    invoke-static {}, Lcom/uc/crashsdk/b;->z()Z

    move-result v1

    if-eqz v1, :cond_79

    .line 355
    invoke-static {}, Lcom/uc/crashsdk/b;->Z()V
    :try_end_74
    .catchall {:try_start_6b .. :try_end_74} :catchall_75

    goto :goto_79

    :catchall_75
    move-exception v1

    .line 357
    :try_start_76
    invoke-static {v1}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    .line 360
    :cond_79
    :goto_79
    sput-boolean v3, Lcom/uc/crashsdk/b;->z:Z

    .line 361
    monitor-exit v0

    return-void

    :catchall_7d
    move-exception v1

    monitor-exit v0
    :try_end_7f
    .catchall {:try_start_76 .. :try_end_7f} :catchall_7d

    throw v1

    :cond_80
    :goto_80
    return-void
.end method

.method private static U()Z
    .registers 1

    .line 402
    invoke-static {}, Lcom/uc/crashsdk/b;->T()V

    .line 403
    sget-boolean v0, Lcom/uc/crashsdk/b;->C:Z

    return v0
.end method

.method private static V()Z
    .registers 1

    .line 407
    invoke-static {}, Lcom/uc/crashsdk/b;->T()V

    .line 408
    sget-boolean v0, Lcom/uc/crashsdk/b;->D:Z

    return v0
.end method

.method private static W()Z
    .registers 1

    .line 412
    invoke-static {}, Lcom/uc/crashsdk/b;->T()V

    .line 413
    sget-boolean v0, Lcom/uc/crashsdk/b;->E:Z

    return v0
.end method

.method private static X()Z
    .registers 1

    .line 417
    invoke-static {}, Lcom/uc/crashsdk/b;->T()V

    .line 418
    sget-boolean v0, Lcom/uc/crashsdk/b;->F:Z

    return v0
.end method

.method private static Y()V
    .registers 2

    .line 465
    sget-boolean v0, Lcom/uc/crashsdk/b;->d:Z

    if-eqz v0, :cond_b

    const/16 v0, 0x1a

    .line 466
    sget-boolean v1, Lcom/uc/crashsdk/b;->x:Z

    invoke-static {v0, v1}, Lcom/uc/crashsdk/JNIBridge;->set(IZ)J

    :cond_b
    return-void
.end method

.method private static Z()V
    .registers 4

    .line 551
    sget-boolean v0, Lcom/uc/crashsdk/b;->T:Z

    const/4 v1, 0x1

    if-nez v0, :cond_44

    .line 552
    sput-boolean v1, Lcom/uc/crashsdk/b;->T:Z

    .line 554
    :try_start_7
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lcom/uc/crashsdk/b;->b()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z
    :try_end_13
    .catchall {:try_start_7 .. :try_end_13} :catchall_14

    goto :goto_18

    :catchall_14
    move-exception v0

    .line 555
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    .line 559
    :goto_18
    :try_start_18
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lcom/uc/crashsdk/b;->R()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z
    :try_end_24
    .catchall {:try_start_18 .. :try_end_24} :catchall_25

    goto :goto_29

    :catchall_25
    move-exception v0

    .line 560
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    .line 567
    :goto_29
    :try_start_29
    sget-boolean v0, Lcom/uc/crashsdk/b;->d:Z

    if-eqz v0, :cond_33

    const/16 v0, 0x10

    .line 568
    invoke-static {v0}, Lcom/uc/crashsdk/JNIBridge;->cmd(I)J

    goto :goto_44

    .line 570
    :cond_33
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lcom/uc/crashsdk/b;->S()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z
    :try_end_3f
    .catchall {:try_start_29 .. :try_end_3f} :catchall_40

    goto :goto_44

    :catchall_40
    move-exception v0

    .line 572
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    .line 577
    :cond_44
    :goto_44
    invoke-static {}, Lcom/uc/crashsdk/b;->ab()[Ljava/lang/Object;

    move-result-object v0

    const/4 v2, 0x0

    .line 578
    aget-object v2, v0, v2

    sget-object v3, Lcom/uc/crashsdk/b;->P:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5c

    sget-object v2, Lcom/uc/crashsdk/b;->R:[Ljava/lang/Object;

    if-eqz v2, :cond_58

    goto :goto_5c

    .line 586
    :cond_58
    invoke-static {v0}, Lcom/uc/crashsdk/b;->a([Ljava/lang/Object;)V

    return-void

    .line 582
    :cond_5c
    :goto_5c
    sput-boolean v1, Lcom/uc/crashsdk/b;->Q:Z

    .line 583
    invoke-static {}, Lcom/uc/crashsdk/b;->aa()V

    return-void
.end method

.method private static a(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/Object;"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    :cond_4
    if-nez p1, :cond_a

    .line 1110
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    .line 1114
    :cond_a
    :try_start_a
    invoke-virtual {p1, p2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    const/4 p2, 0x1

    .line 1115
    invoke-virtual {p1, p2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 1116
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_16
    .catchall {:try_start_a .. :try_end_16} :catchall_17

    return-object p0

    :catchall_17
    move-exception p0

    .line 1117
    invoke-static {p0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    return-object v0
.end method

.method static a()Ljava/lang/String;
    .registers 8

    .line 111
    sget-object v0, Lcom/uc/crashsdk/b;->H:Ljava/lang/String;

    if-eqz v0, :cond_5

    return-object v0

    .line 115
    :cond_5
    invoke-static {}, Lcom/uc/crashsdk/e;->h()Ljava/lang/String;

    move-result-object v0

    .line 116
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_15

    const-string v0, "LLUN"

    .line 117
    sput-object v0, Lcom/uc/crashsdk/b;->H:Ljava/lang/String;

    goto/16 :goto_89

    .line 121
    :cond_15
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    const/16 v3, 0x30

    if-le v1, v3, :cond_28

    .line 122
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v3

    .line 123
    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    move v2, v1

    .line 126
    :cond_28
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 127
    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    .line 136
    array-length v4, v0

    add-int/lit8 v4, v4, -0x1

    :goto_34
    if-ltz v4, :cond_7a

    .line 137
    aget-byte v5, v0, v4

    const/16 v6, 0x2e

    if-ne v5, v6, :cond_40

    .line 139
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_77

    :cond_40
    const/16 v6, 0x3a

    if-ne v5, v6, :cond_4a

    const/16 v5, 0x31

    .line 141
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_77

    :cond_4a
    const/16 v6, 0x61

    if-lt v5, v6, :cond_5a

    const/16 v7, 0x7a

    if-gt v5, v7, :cond_5a

    add-int/lit8 v5, v5, 0x41

    sub-int/2addr v5, v6

    int-to-char v5, v5

    .line 143
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_77

    :cond_5a
    const/16 v6, 0x41

    if-lt v5, v6, :cond_67

    const/16 v6, 0x5a

    if-gt v5, v6, :cond_67

    int-to-char v5, v5

    .line 145
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_77

    :cond_67
    if-lt v5, v3, :cond_72

    const/16 v6, 0x39

    if-gt v5, v6, :cond_72

    int-to-char v5, v5

    .line 147
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_77

    :cond_72
    const/16 v5, 0x32

    .line 149
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_77
    add-int/lit8 v4, v4, -0x1

    goto :goto_34

    :cond_7a
    if-lez v2, :cond_83

    .line 153
    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 155
    :cond_83
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/uc/crashsdk/b;->H:Ljava/lang/String;

    .line 157
    :goto_89
    sget-object v0, Lcom/uc/crashsdk/b;->H:Ljava/lang/String;

    return-object v0
.end method

.method static a(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    const/4 v0, 0x0

    if-eqz p0, :cond_44

    .line 222
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-gtz v1, :cond_a

    goto :goto_44

    :cond_a
    const-string v1, ".st"

    .line 224
    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_13

    return-object v0

    .line 225
    :cond_13
    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    .line 226
    sget-boolean v2, Lcom/uc/crashsdk/b;->i:Z

    if-nez v2, :cond_24

    if-ltz v1, :cond_1e

    goto :goto_24

    :cond_1e
    new-instance p0, Ljava/lang/AssertionError;

    invoke-direct {p0}, Ljava/lang/AssertionError;-><init>()V

    throw p0

    :cond_24
    :goto_24
    const/4 v2, 0x0

    .line 227
    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 228
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-gtz v1, :cond_30

    return-object v0

    .line 229
    :cond_30
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ".stcb"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_44
    :goto_44
    return-object v0
.end method

.method public static a(I)V
    .registers 8

    const/4 v0, 0x0

    const/4 v1, 0x1

    packed-switch p0, :pswitch_data_dc

    .line 1006
    sget-boolean p0, Lcom/uc/crashsdk/b;->i:Z

    if-eqz p0, :cond_d6

    goto/16 :goto_d5

    .line 994
    :pswitch_b
    invoke-static {}, Lcom/uc/crashsdk/a/h;->d()V

    const/16 p0, 0x66

    .line 996
    invoke-static {p0}, Lcom/uc/crashsdk/f;->a(I)V

    .line 997
    invoke-static {}, Lcom/uc/crashsdk/b;->F()Z

    move-result p0

    if-eqz p0, :cond_d5

    .line 1001
    invoke-static {}, Lcom/uc/crashsdk/e;->C()V

    return-void

    .line 987
    :pswitch_1d
    :try_start_1d
    new-instance p0, Ljava/io/File;

    invoke-static {}, Lcom/uc/crashsdk/b;->S()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/uc/crashsdk/a/g;->a(Ljava/io/File;)Z
    :try_end_29
    .catchall {:try_start_1d .. :try_end_29} :catchall_2a

    return-void

    :catchall_2a
    move-exception p0

    .line 988
    invoke-static {p0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    return-void

    .line 981
    :pswitch_2f
    new-instance p0, Lcom/uc/crashsdk/a/e;

    const/16 v0, 0x67

    invoke-direct {p0, v0}, Lcom/uc/crashsdk/a/e;-><init>(I)V

    invoke-static {v1, p0}, Lcom/uc/crashsdk/a/f;->a(ILjava/lang/Runnable;)Z

    return-void

    .line 977
    :pswitch_3a
    :try_start_3a
    new-instance p0, Ljava/io/File;

    invoke-static {}, Lcom/uc/crashsdk/b;->Q()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_4a

    goto :goto_4b

    :cond_4a
    move v1, v0

    :goto_4b
    sput-boolean v1, Lcom/uc/crashsdk/b;->N:Z

    if-nez v1, :cond_53

    sget-boolean p0, Lcom/uc/crashsdk/b;->Q:Z

    if-eqz p0, :cond_5c

    :cond_53
    invoke-static {}, Lcom/uc/crashsdk/b;->ab()[Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lcom/uc/crashsdk/b;->a([Ljava/lang/Object;)V

    sput-boolean v0, Lcom/uc/crashsdk/b;->Q:Z
    :try_end_5c
    .catchall {:try_start_3a .. :try_end_5c} :catchall_5d

    :cond_5c
    return-void

    :catchall_5d
    move-exception p0

    invoke-static {p0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    return-void

    .line 973
    :pswitch_62
    invoke-static {}, Lcom/uc/crashsdk/b;->ac()Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_d5

    const-string v2, "mActivities"

    const/4 v3, 0x0

    invoke-static {p0, v3, v2}, Lcom/uc/crashsdk/b;->a(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_d5

    :try_start_71
    check-cast p0, Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    move v2, v0

    :goto_7c
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_cb

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_c9

    const-string v4, "activity"

    invoke-static {v0, v3, v4}, Lcom/uc/crashsdk/b;->a(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/app/Activity;

    if-eqz v4, :cond_c9

    const-string v5, "paused"

    invoke-static {v0, v3, v5}, Lcom/uc/crashsdk/b;->a(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    const-string/jumbo v6, "stopped"

    invoke-static {v0, v3, v6}, Lcom/uc/crashsdk/b;->a(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    sget-object v6, Lcom/uc/crashsdk/b;->ab:Ljava/util/WeakHashMap;

    monitor-enter v6
    :try_end_b4
    .catchall {:try_start_71 .. :try_end_b4} :catchall_d1

    if-nez v5, :cond_bc

    if-eqz v0, :cond_b9

    goto :goto_bc

    :cond_b9
    move v0, v1

    move v2, v0

    goto :goto_bd

    :cond_bc
    :goto_bc
    const/4 v0, 0x2

    :goto_bd
    :try_start_bd
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v6, v4, v0}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v6

    goto :goto_c9

    :catchall_c6
    move-exception p0

    monitor-exit v6
    :try_end_c8
    .catchall {:try_start_bd .. :try_end_c8} :catchall_c6

    :try_start_c8
    throw p0

    :cond_c9
    :goto_c9
    move v0, v1

    goto :goto_7c

    :cond_cb
    if-eqz v0, :cond_d0

    invoke-static {v2}, Lcom/uc/crashsdk/b;->b(Z)V
    :try_end_d0
    .catchall {:try_start_c8 .. :try_end_d0} :catchall_d1

    :cond_d0
    return-void

    :catchall_d1
    move-exception p0

    invoke-static {p0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    :cond_d5
    :goto_d5
    return-void

    .line 1006
    :cond_d6
    new-instance p0, Ljava/lang/AssertionError;

    invoke-direct {p0}, Ljava/lang/AssertionError;-><init>()V

    throw p0

    :pswitch_data_dc
    .packed-switch 0x64
        :pswitch_62
        :pswitch_3a
        :pswitch_2f
        :pswitch_1d
        :pswitch_b
    .end packed-switch
.end method

.method public static a(Z)V
    .registers 2

    .line 385
    sput-boolean p0, Lcom/uc/crashsdk/b;->L:Z

    .line 386
    sget-boolean v0, Lcom/uc/crashsdk/b;->d:Z

    if-eqz v0, :cond_b

    const/16 v0, 0x1e

    .line 387
    invoke-static {v0, p0}, Lcom/uc/crashsdk/JNIBridge;->set(IZ)J

    :cond_b
    return-void
.end method

.method private static a([Ljava/lang/Object;)V
    .registers 9

    .line 608
    sput-object p0, Lcom/uc/crashsdk/b;->R:[Ljava/lang/Object;

    .line 609
    sget-object v0, Lcom/uc/crashsdk/b;->O:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 610
    :try_start_6
    aget-object v2, p0, v1

    check-cast v2, Ljava/lang/String;

    const/4 v3, 0x1

    .line 611
    aget-object p0, p0, v3

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    .line 612
    sget-wide v6, Lcom/uc/crashsdk/b;->U:J

    cmp-long p0, v4, v6

    if-gez p0, :cond_39

    const-string p0, "crashsdk"

    .line 613
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v6, "Update state generation %d, last is: %d"

    const/4 v7, 0x2

    new-array v7, v7, [Ljava/lang/Object;

    .line 615
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    aput-object v4, v7, v1

    sget-wide v4, Lcom/uc/crashsdk/b;->U:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    aput-object v1, v7, v3

    .line 613
    invoke-static {v2, v6, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/uc/crashsdk/a/a;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 616
    monitor-exit v0

    return-void

    .line 618
    :cond_39
    sput-wide v4, Lcom/uc/crashsdk/b;->U:J

    .line 620
    invoke-static {}, Lcom/uc/crashsdk/b;->Q()Ljava/lang/String;

    move-result-object p0

    .line 622
    sget-boolean v3, Lcom/uc/crashsdk/b;->d:Z

    const/4 v4, 0x0

    if-eqz v3, :cond_6b

    .line 623
    sget-object v3, Lcom/uc/crashsdk/b;->M:Ljava/io/RandomAccessFile;

    if-eqz v3, :cond_4d

    .line 624
    invoke-static {v3}, Lcom/uc/crashsdk/a/g;->a(Ljava/io/Closeable;)V

    .line 625
    sput-object v4, Lcom/uc/crashsdk/b;->M:Ljava/io/RandomAccessFile;

    .line 627
    :cond_4d
    sget-boolean v3, Lcom/uc/crashsdk/b;->N:Z

    invoke-static {p0, v2, v3}, Lcom/uc/crashsdk/JNIBridge;->nativeChangeState(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    .line 629
    sput-boolean v1, Lcom/uc/crashsdk/b;->N:Z

    if-nez p0, :cond_a2

    .line 631
    new-instance p0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "write state failed: "

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/uc/crashsdk/a/a;->b(Ljava/lang/String;)V

    goto :goto_a2

    .line 634
    :cond_6b
    sget-object v3, Lcom/uc/crashsdk/b;->M:Ljava/io/RandomAccessFile;

    const-wide/16 v5, 0x0

    if-eqz v3, :cond_75

    sget-boolean v7, Lcom/uc/crashsdk/b;->N:Z

    if-eqz v7, :cond_8f

    :cond_75
    if-eqz v3, :cond_7c

    .line 636
    invoke-static {v3}, Lcom/uc/crashsdk/a/g;->a(Ljava/io/Closeable;)V

    .line 637
    sput-object v4, Lcom/uc/crashsdk/b;->M:Ljava/io/RandomAccessFile;
    :try_end_7c
    .catchall {:try_start_6 .. :try_end_7c} :catchall_a8

    .line 641
    :cond_7c
    :try_start_7c
    new-instance v3, Ljava/io/RandomAccessFile;

    const-string v7, "rw"

    invoke-direct {v3, p0, v7}, Ljava/io/RandomAccessFile;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 642
    sput-object v3, Lcom/uc/crashsdk/b;->M:Ljava/io/RandomAccessFile;

    invoke-virtual {v3, v5, v6}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 643
    sput-boolean v1, Lcom/uc/crashsdk/b;->N:Z
    :try_end_8a
    .catch Ljava/lang/Exception; {:try_start_7c .. :try_end_8a} :catch_8b
    .catchall {:try_start_7c .. :try_end_8a} :catchall_a8

    goto :goto_8f

    :catch_8b
    move-exception p0

    .line 644
    :try_start_8c
    invoke-static {p0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V
    :try_end_8f
    .catchall {:try_start_8c .. :try_end_8f} :catchall_a8

    .line 650
    :cond_8f
    :goto_8f
    :try_start_8f
    sget-object p0, Lcom/uc/crashsdk/b;->M:Ljava/io/RandomAccessFile;

    invoke-virtual {v2}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/io/RandomAccessFile;->write([B)V

    .line 652
    sget-object p0, Lcom/uc/crashsdk/b;->M:Ljava/io/RandomAccessFile;

    invoke-virtual {p0, v5, v6}, Ljava/io/RandomAccessFile;->seek(J)V
    :try_end_9d
    .catch Ljava/lang/Exception; {:try_start_8f .. :try_end_9d} :catch_9e
    .catchall {:try_start_8f .. :try_end_9d} :catchall_a8

    goto :goto_a2

    :catch_9e
    move-exception p0

    .line 653
    :try_start_9f
    invoke-static {p0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    .line 660
    :cond_a2
    :goto_a2
    sput-object v2, Lcom/uc/crashsdk/b;->P:Ljava/lang/String;

    .line 661
    monitor-exit v0
    :try_end_a5
    .catchall {:try_start_9f .. :try_end_a5} :catchall_a8

    .line 662
    sput-object v4, Lcom/uc/crashsdk/b;->R:[Ljava/lang/Object;

    return-void

    :catchall_a8
    move-exception p0

    .line 661
    :try_start_a9
    monitor-exit v0
    :try_end_aa
    .catchall {:try_start_a9 .. :try_end_aa} :catchall_a8

    throw p0
.end method

.method public static a(Landroid/content/Context;)Z
    .registers 2

    .line 817
    check-cast p0, Landroid/app/Application;

    .line 819
    :try_start_2
    new-instance v0, Lcom/uc/crashsdk/c;

    invoke-direct {v0}, Lcom/uc/crashsdk/c;-><init>()V

    invoke-virtual {p0, v0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V
    :try_end_a
    .catchall {:try_start_2 .. :try_end_a} :catchall_15

    .line 948
    invoke-static {}, Lcom/uc/crashsdk/g;->L()Z

    move-result p0

    if-eqz p0, :cond_13

    .line 949
    invoke-static {}, Lcom/uc/crashsdk/b;->C()V

    :cond_13
    const/4 p0, 0x1

    return p0

    :catchall_15
    move-exception p0

    .line 943
    invoke-static {p0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    return p0
.end method

.method public static a(Ljava/lang/Object;Ljava/lang/String;Lcom/uc/crashsdk/a/e;)Z
    .registers 7

    .line 1231
    monitor-enter p0

    .line 1232
    :try_start_1
    sget-boolean v0, Lcom/uc/crashsdk/b;->d:Z

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_42

    .line 1235
    invoke-static {p1}, Lcom/uc/crashsdk/JNIBridge;->nativeOpenFile(Ljava/lang/String;)I

    move-result v0

    if-gez v0, :cond_23

    .line 1237
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Can not open file: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "crashsdk"

    invoke-static {p2, p1, v1}, Lcom/uc/crashsdk/a/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1238
    monitor-exit p0
    :try_end_22
    .catchall {:try_start_1 .. :try_end_22} :catchall_a7

    return v2

    :cond_23
    const/4 p1, 0x1

    .line 1243
    :try_start_24
    invoke-static {v0, p1}, Lcom/uc/crashsdk/JNIBridge;->nativeLockFile(IZ)Z

    move-result p1
    :try_end_28
    .catchall {:try_start_24 .. :try_end_28} :catchall_3d

    .line 1245
    :try_start_28
    invoke-virtual {p2}, Lcom/uc/crashsdk/a/e;->a()Z

    move-result p2
    :try_end_2c
    .catchall {:try_start_28 .. :try_end_2c} :catchall_36

    if-eqz p1, :cond_31

    .line 1249
    :try_start_2e
    invoke-static {v0, v2}, Lcom/uc/crashsdk/JNIBridge;->nativeLockFile(IZ)Z
    :try_end_31
    .catchall {:try_start_2e .. :try_end_31} :catchall_3d

    :cond_31
    :try_start_31
    invoke-static {v0}, Lcom/uc/crashsdk/JNIBridge;->nativeCloseFile(I)V
    :try_end_34
    .catchall {:try_start_31 .. :try_end_34} :catchall_a7

    goto/16 :goto_a1

    :catchall_36
    move-exception p2

    if-eqz p1, :cond_3c

    :try_start_39
    invoke-static {v0, v2}, Lcom/uc/crashsdk/JNIBridge;->nativeLockFile(IZ)Z

    .line 1247
    :cond_3c
    throw p2
    :try_end_3d
    .catchall {:try_start_39 .. :try_end_3d} :catchall_3d

    :catchall_3d
    move-exception p1

    .line 1249
    :try_start_3e
    invoke-static {v0}, Lcom/uc/crashsdk/JNIBridge;->nativeCloseFile(I)V

    .line 1253
    throw p1

    .line 1255
    :cond_42
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1258
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p1
    :try_end_4b
    .catchall {:try_start_3e .. :try_end_4b} :catchall_a7

    if-nez p1, :cond_55

    .line 1260
    :try_start_4d
    invoke-virtual {v0}, Ljava/io/File;->createNewFile()Z
    :try_end_50
    .catch Ljava/lang/Exception; {:try_start_4d .. :try_end_50} :catch_51
    .catchall {:try_start_4d .. :try_end_50} :catchall_a7

    goto :goto_55

    :catch_51
    move-exception p1

    .line 1261
    :try_start_52
    invoke-static {p1}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V
    :try_end_55
    .catchall {:try_start_52 .. :try_end_55} :catchall_a7

    .line 1269
    :cond_55
    :goto_55
    :try_start_55
    new-instance p1, Ljava/io/RandomAccessFile;

    const-string v3, "rw"

    invoke-direct {p1, v0, v3}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object p1
    :try_end_60
    .catch Ljava/lang/Exception; {:try_start_55 .. :try_end_60} :catch_63
    .catchall {:try_start_55 .. :try_end_60} :catchall_61

    goto :goto_68

    :catchall_61
    move-exception p1

    goto :goto_a3

    :catch_63
    move-exception p1

    .line 1270
    :try_start_64
    invoke-static {p1}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V
    :try_end_67
    .catch Ljava/lang/Exception; {:try_start_64 .. :try_end_67} :catch_99
    .catchall {:try_start_64 .. :try_end_67} :catchall_61

    move-object p1, v1

    :goto_68
    if-eqz p1, :cond_7b

    .line 1277
    :try_start_6a
    invoke-virtual {p1}, Ljava/nio/channels/FileChannel;->lock()Ljava/nio/channels/FileLock;

    move-result-object v1
    :try_end_6e
    .catch Ljava/lang/Exception; {:try_start_6a .. :try_end_6e} :catch_73
    .catchall {:try_start_6a .. :try_end_6e} :catchall_6f

    goto :goto_7b

    :catchall_6f
    move-exception p2

    move-object v1, p1

    move-object p1, p2

    goto :goto_a3

    :catch_73
    move-exception v0

    .line 1279
    :try_start_74
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V
    :try_end_77
    .catch Ljava/lang/Exception; {:try_start_74 .. :try_end_77} :catch_78
    .catchall {:try_start_74 .. :try_end_77} :catchall_6f

    goto :goto_7b

    :catch_78
    move-exception p2

    move-object v1, p1

    goto :goto_9a

    .line 1284
    :cond_7b
    :goto_7b
    :try_start_7b
    invoke-virtual {p2}, Lcom/uc/crashsdk/a/e;->a()Z

    move-result v2
    :try_end_7f
    .catchall {:try_start_7b .. :try_end_7f} :catchall_8d

    if-eqz v1, :cond_89

    .line 1288
    :try_start_81
    invoke-virtual {v1}, Ljava/nio/channels/FileLock;->release()V
    :try_end_84
    .catch Ljava/lang/Exception; {:try_start_81 .. :try_end_84} :catch_85
    .catchall {:try_start_81 .. :try_end_84} :catchall_6f

    goto :goto_89

    :catch_85
    move-exception p2

    .line 1289
    :try_start_86
    invoke-static {p2}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V
    :try_end_89
    .catch Ljava/lang/Exception; {:try_start_86 .. :try_end_89} :catch_78
    .catchall {:try_start_86 .. :try_end_89} :catchall_6f

    .line 1291
    :cond_89
    :goto_89
    :try_start_89
    invoke-static {p1}, Lcom/uc/crashsdk/a/g;->a(Ljava/io/Closeable;)V
    :try_end_8c
    .catchall {:try_start_89 .. :try_end_8c} :catchall_a7

    goto :goto_a0

    :catchall_8d
    move-exception p2

    if-eqz v1, :cond_98

    .line 1288
    :try_start_90
    invoke-virtual {v1}, Ljava/nio/channels/FileLock;->release()V
    :try_end_93
    .catch Ljava/lang/Exception; {:try_start_90 .. :try_end_93} :catch_94
    .catchall {:try_start_90 .. :try_end_93} :catchall_6f

    goto :goto_98

    :catch_94
    move-exception v0

    .line 1289
    :try_start_95
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    .line 1286
    :cond_98
    :goto_98
    throw p2
    :try_end_99
    .catch Ljava/lang/Exception; {:try_start_95 .. :try_end_99} :catch_78
    .catchall {:try_start_95 .. :try_end_99} :catchall_6f

    :catch_99
    move-exception p2

    .line 1294
    :goto_9a
    :try_start_9a
    invoke-static {p2}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V
    :try_end_9d
    .catchall {:try_start_9a .. :try_end_9d} :catchall_61

    .line 1291
    :try_start_9d
    invoke-static {v1}, Lcom/uc/crashsdk/a/g;->a(Ljava/io/Closeable;)V

    :goto_a0
    move p2, v2

    .line 1300
    :goto_a1
    monitor-exit p0

    return p2

    .line 1291
    :goto_a3
    invoke-static {v1}, Lcom/uc/crashsdk/a/g;->a(Ljava/io/Closeable;)V

    .line 1297
    throw p1

    :catchall_a7
    move-exception p1

    .line 1300
    monitor-exit p0
    :try_end_a9
    .catchall {:try_start_9d .. :try_end_a9} :catchall_a7

    throw p1
.end method

.method private static aa()V
    .registers 4

    .line 591
    sget-object v0, Lcom/uc/crashsdk/b;->S:Ljava/lang/Runnable;

    invoke-static {v0}, Lcom/uc/crashsdk/a/f;->b(Ljava/lang/Runnable;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_f

    .line 592
    sget-object v0, Lcom/uc/crashsdk/b;->S:Ljava/lang/Runnable;

    invoke-static {v1, v0}, Lcom/uc/crashsdk/a/f;->a(ILjava/lang/Runnable;)Z

    return-void

    .line 597
    :cond_f
    sget-object v0, Lcom/uc/crashsdk/b;->R:[Ljava/lang/Object;

    if-eqz v0, :cond_22

    .line 598
    invoke-static {}, Lcom/uc/crashsdk/b;->ab()[Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x0

    aget-object v2, v2, v3

    aget-object v0, v0, v3

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2c

    .line 600
    :cond_22
    sget-object v0, Lcom/uc/crashsdk/b;->S:Ljava/lang/Runnable;

    invoke-static {v0}, Lcom/uc/crashsdk/a/f;->a(Ljava/lang/Runnable;)V

    .line 601
    sget-object v0, Lcom/uc/crashsdk/b;->S:Ljava/lang/Runnable;

    invoke-static {v1, v0}, Lcom/uc/crashsdk/a/f;->a(ILjava/lang/Runnable;)Z

    :cond_2c
    return-void
.end method

.method private static ab()[Ljava/lang/Object;
    .registers 7

    .line 669
    sget-object v0, Lcom/uc/crashsdk/b;->V:Ljava/lang/Object;

    monitor-enter v0

    .line 671
    :try_start_3
    sget-wide v1, Lcom/uc/crashsdk/b;->W:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    sput-wide v1, Lcom/uc/crashsdk/b;->W:J

    .line 673
    sget-boolean v3, Lcom/uc/crashsdk/b;->x:Z

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x2

    if-eqz v3, :cond_1f

    new-array v3, v6, [Ljava/lang/Object;

    const-string v6, "e"

    aput-object v6, v3, v5

    .line 674
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    aput-object v1, v3, v4

    monitor-exit v0

    return-object v3

    .line 675
    :cond_1f
    invoke-static {}, Lcom/uc/crashsdk/b;->B()Z

    move-result v1

    if-eqz v1, :cond_35

    new-array v1, v6, [Ljava/lang/Object;

    const-string v2, "f"

    aput-object v2, v1, v5

    .line 676
    sget-wide v2, Lcom/uc/crashsdk/b;->W:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    aput-object v2, v1, v4

    monitor-exit v0

    return-object v1

    :cond_35
    new-array v1, v6, [Ljava/lang/Object;

    const-string v2, "b"

    aput-object v2, v1, v5

    .line 678
    sget-wide v2, Lcom/uc/crashsdk/b;->W:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    aput-object v2, v1, v4

    monitor-exit v0

    return-object v1

    :catchall_45
    move-exception v1

    .line 679
    monitor-exit v0
    :try_end_47
    .catchall {:try_start_3 .. :try_end_47} :catchall_45

    throw v1
.end method

.method private static ac()Ljava/lang/Object;
    .registers 5

    .line 1079
    invoke-static {}, Lcom/uc/crashsdk/a/g;->a()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Application;

    .line 1080
    const-class v1, Landroid/app/Application;

    const-string v2, "mLoadedApk"

    invoke-static {v0, v1, v2}, Lcom/uc/crashsdk/b;->a(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1a

    const-string v2, "mActivityThread"

    .line 1082
    invoke-static {v0, v1, v2}, Lcom/uc/crashsdk/b;->a(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1a

    return-object v0

    :cond_1a
    :try_start_1a
    const-string v0, "android.app.ActivityThread"

    .line 1091
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    if-eqz v0, :cond_3c

    const-string v2, "currentActivityThread"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    .line 1093
    invoke-virtual {v0, v2, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    if-eqz v0, :cond_3c

    const/4 v2, 0x1

    .line 1095
    invoke-virtual {v0, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    new-array v2, v3, [Ljava/lang/Object;

    .line 1096
    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_37
    .catchall {:try_start_1a .. :try_end_37} :catchall_38

    return-object v0

    :catchall_38
    move-exception v0

    .line 1099
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    :cond_3c
    return-object v1
.end method

.method private static ad()Z
    .registers 3

    .line 1319
    new-instance v0, Ljava/io/File;

    const-string v1, "/proc/self/cgroup"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/16 v1, 0x200

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/uc/crashsdk/a/g;->a(Ljava/io/File;IZ)Ljava/lang/String;

    move-result-object v0

    .line 1322
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_15

    return v2

    :cond_15
    const-string v1, "/bg_non_interactive"

    .line 1325
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_27

    const-string v1, "/background"

    .line 1326
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_26

    goto :goto_27

    :cond_26
    return v2

    :cond_27
    :goto_27
    const/4 v0, 0x1

    return v0
.end method

.method private static ae()Z
    .registers 5

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 1346
    :try_start_2
    const-class v2, Landroid/os/Process;

    const-string v3, "isIsolated"

    new-array v4, v1, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    if-eqz v2, :cond_29

    .line 1350
    invoke-virtual {v2, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    new-array v3, v1, [Ljava/lang/Object;

    const/4 v4, 0x0

    .line 1351
    invoke-virtual {v2, v4, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_29

    .line 1352
    instance-of v3, v2, Ljava/lang/Boolean;

    if-eqz v3, :cond_29

    .line 1353
    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0
    :try_end_24
    .catchall {:try_start_2 .. :try_end_24} :catchall_25

    return v0

    :catchall_25
    move-exception v2

    .line 1356
    invoke-static {v2}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    .line 1362
    :cond_29
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v2

    const v3, 0x186a0

    .line 1364
    rem-int/2addr v2, v3

    const v3, 0x182b8

    if-lt v2, v3, :cond_3c

    const v3, 0x1869f

    if-gt v2, v3, :cond_3c

    return v0

    :cond_3c
    return v1
.end method

.method static b()Ljava/lang/String;
    .registers 1

    .line 174
    sget-object v0, Lcom/uc/crashsdk/b;->k:Ljava/lang/String;

    if-nez v0, :cond_c

    const-string v0, "ctj"

    .line 175
    invoke-static {v0}, Lcom/uc/crashsdk/b;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/uc/crashsdk/b;->k:Ljava/lang/String;

    .line 177
    :cond_c
    sget-object v0, Lcom/uc/crashsdk/b;->k:Ljava/lang/String;

    return-object v0
.end method

.method public static b(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 518
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "debug.crs."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static b(I)V
    .registers 1

    .line 1209
    sput p0, Lcom/uc/crashsdk/b;->I:I

    .line 1210
    invoke-static {}, Lcom/uc/crashsdk/b;->K()V

    return-void
.end method

.method static b(Landroid/content/Context;)V
    .registers 11

    const-string v0, "Restart APP"

    .line 1402
    invoke-static {v0}, Lcom/uc/crashsdk/a/a;->a(Ljava/lang/String;)V

    if-nez p0, :cond_8

    return-void

    .line 1407
    :cond_8
    new-instance p0, Ljava/io/File;

    sget-object v0, Lcom/uc/crashsdk/b;->p:Ljava/lang/String;

    if-nez v0, :cond_16

    const-string v0, "rt"

    invoke-static {v0}, Lcom/uc/crashsdk/b;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/uc/crashsdk/b;->p:Ljava/lang/String;

    :cond_16
    sget-object v0, Lcom/uc/crashsdk/b;->p:Ljava/lang/String;

    invoke-direct {p0, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1410
    :try_start_1b
    invoke-static {p0}, Lcom/uc/crashsdk/a/g;->d(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_23
    .catchall {:try_start_1b .. :try_end_23} :catchall_24

    goto :goto_2a

    :catchall_24
    move-exception v0

    .line 1411
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    const-wide/16 v0, -0x1

    .line 1416
    :goto_2a
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4

    .line 1418
    invoke-static {}, Lcom/uc/crashsdk/g;->h()I

    move-result v4

    const/4 v5, 0x1

    if-ltz v4, :cond_59

    const-wide/16 v6, 0x0

    cmp-long v4, v0, v6

    if-lez v4, :cond_49

    sub-long v6, v2, v0

    .line 1420
    invoke-static {}, Lcom/uc/crashsdk/g;->h()I

    move-result v4

    int-to-long v8, v4

    cmp-long v4, v6, v8

    if-lez v4, :cond_59

    .line 1421
    :cond_49
    invoke-static {}, Lcom/uc/crashsdk/g;->W()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/uc/crashsdk/b;->f(Ljava/lang/String;)Z

    .line 1422
    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v4

    invoke-static {p0, v4}, Lcom/uc/crashsdk/a/g;->a(Ljava/io/File;Ljava/lang/String;)Z

    move p0, v5

    goto :goto_5a

    :cond_59
    const/4 p0, 0x0

    .line 1427
    :goto_5a
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "lastTime: "

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", currentTime: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", needRestart: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/uc/crashsdk/a/a;->a(Ljava/lang/String;)V

    if-nez p0, :cond_83

    return-void

    .line 1435
    :cond_83
    :try_start_83
    invoke-static {v5}, Lcom/uc/crashsdk/d;->a(Z)V
    :try_end_86
    .catchall {:try_start_83 .. :try_end_86} :catchall_87

    goto :goto_8b

    :catchall_87
    move-exception p0

    .line 1436
    invoke-static {p0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    .line 1440
    :goto_8b
    invoke-static {}, Lcom/uc/crashsdk/b;->N()Z

    return-void
.end method

.method public static b(Z)V
    .registers 10

    .line 725
    invoke-static {}, Lcom/uc/crashsdk/e;->u()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    :cond_7
    const/4 v0, 0x0

    if-eqz p0, :cond_20

    .line 736
    sget-boolean v1, Lcom/uc/crashsdk/b;->x:Z

    if-eqz v1, :cond_20

    .line 737
    invoke-static {}, Lcom/uc/crashsdk/g;->O()Z

    move-result v1

    if-eqz v1, :cond_1b

    const-string v1, "crashsdk"

    const-string v2, "setForeground, reset sExited to false!!!"

    invoke-static {v1, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 738
    :cond_1b
    sput-boolean v0, Lcom/uc/crashsdk/b;->x:Z

    .line 739
    invoke-static {}, Lcom/uc/crashsdk/b;->Y()V

    .line 742
    :cond_20
    invoke-static {}, Lcom/uc/crashsdk/e;->F()Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_30

    .line 743
    invoke-static {}, Lcom/uc/crashsdk/b;->L()Z

    move-result v1

    if-eqz v1, :cond_2e

    goto :goto_30

    :cond_2e
    move v1, v0

    goto :goto_31

    :cond_30
    :goto_30
    move v1, v2

    .line 745
    :goto_31
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 747
    sget-boolean v5, Lcom/uc/crashsdk/b;->X:Z

    if-eqz v5, :cond_5e

    sget-boolean v5, Lcom/uc/crashsdk/b;->Y:Z

    if-nez v5, :cond_5e

    if-eqz p0, :cond_5e

    sget-wide v5, Lcom/uc/crashsdk/b;->aa:J

    const-wide/16 v7, 0x0

    cmp-long v7, v5, v7

    if-eqz v7, :cond_5e

    if-nez v1, :cond_5e

    sub-long v5, v3, v5

    const-wide/32 v7, 0x1b7740

    cmp-long v5, v5, v7

    if-lez v5, :cond_5e

    .line 751
    new-instance v5, Lcom/uc/crashsdk/a/e;

    const/16 v6, 0x68

    invoke-direct {v5, v6}, Lcom/uc/crashsdk/a/e;-><init>(I)V

    const-wide/16 v6, 0x3e8

    invoke-static {v2, v5, v6, v7}, Lcom/uc/crashsdk/a/f;->a(ILjava/lang/Runnable;J)Z

    .line 755
    :cond_5e
    sput-wide v3, Lcom/uc/crashsdk/b;->aa:J

    .line 762
    sput-boolean p0, Lcom/uc/crashsdk/b;->Y:Z

    if-eqz p0, :cond_66

    .line 763
    sput-boolean v2, Lcom/uc/crashsdk/b;->X:Z

    .line 765
    :cond_66
    sget-boolean v3, Lcom/uc/crashsdk/b;->d:Z

    if-eqz v3, :cond_6d

    .line 766
    invoke-static {p0}, Lcom/uc/crashsdk/JNIBridge;->nativeSetForeground(Z)V

    .line 769
    :cond_6d
    sget-boolean v3, Lcom/uc/crashsdk/b;->x:Z

    if-eqz v3, :cond_72

    return-void

    :cond_72
    if-eqz v1, :cond_75

    return-void

    .line 778
    :cond_75
    invoke-static {}, Lcom/uc/crashsdk/b;->T()V

    .line 779
    invoke-static {}, Lcom/uc/crashsdk/b;->Z()V

    if-eqz p0, :cond_89

    .line 783
    invoke-static {v0}, Lcom/uc/crashsdk/a;->a(Z)Z

    .line 786
    sget-boolean v0, Lcom/uc/crashsdk/b;->Z:Z

    if-nez v0, :cond_89

    .line 787
    invoke-static {}, Lcom/uc/crashsdk/e;->B()V

    .line 788
    sput-boolean v2, Lcom/uc/crashsdk/b;->Z:Z

    .line 795
    :cond_89
    sget-boolean v0, Lcom/uc/crashsdk/b;->N:Z

    if-nez v0, :cond_90

    .line 796
    invoke-static {}, Lcom/uc/crashsdk/b;->aa()V

    .line 799
    :cond_90
    invoke-static {p0}, Lcom/uc/crashsdk/e;->c(Z)V

    return-void
.end method

.method static c()Ljava/lang/String;
    .registers 1

    .line 195
    sget-object v0, Lcom/uc/crashsdk/b;->n:Ljava/lang/String;

    if-nez v0, :cond_d

    const-string/jumbo v0, "st"

    .line 196
    invoke-static {v0}, Lcom/uc/crashsdk/b;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/uc/crashsdk/b;->n:Ljava/lang/String;

    .line 198
    :cond_d
    sget-object v0, Lcom/uc/crashsdk/b;->n:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic c(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .line 30
    sput-object p0, Lcom/uc/crashsdk/b;->ad:Ljava/lang/String;

    return-object p0
.end method

.method public static c(I)Z
    .registers 2

    .line 1222
    sget v0, Lcom/uc/crashsdk/b;->I:I

    and-int/2addr p0, v0

    if-eqz p0, :cond_7

    const/4 p0, 0x1

    return p0

    :cond_7
    const/4 p0, 0x0

    return p0
.end method

.method private static d(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 162
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/uc/crashsdk/g;->W()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/uc/crashsdk/b;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static d()[Ljava/io/File;
    .registers 1

    const-string v0, ".st"

    .line 218
    invoke-static {v0}, Lcom/uc/crashsdk/b;->e(Ljava/lang/String;)[Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method static e()Ljava/lang/String;
    .registers 1

    .line 233
    sget-object v0, Lcom/uc/crashsdk/b;->o:Ljava/lang/String;

    if-nez v0, :cond_d

    const-string/jumbo v0, "stcb"

    .line 234
    invoke-static {v0}, Lcom/uc/crashsdk/b;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/uc/crashsdk/b;->o:Ljava/lang/String;

    .line 236
    :cond_d
    sget-object v0, Lcom/uc/crashsdk/b;->o:Ljava/lang/String;

    return-object v0
.end method

.method private static e(Ljava/lang/String;)[Ljava/io/File;
    .registers 7

    .line 202
    sget-boolean v0, Lcom/uc/crashsdk/b;->i:Z

    if-nez v0, :cond_11

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_b

    goto :goto_11

    :cond_b
    new-instance p0, Ljava/lang/AssertionError;

    invoke-direct {p0}, Ljava/lang/AssertionError;-><init>()V

    throw p0

    .line 203
    :cond_11
    :goto_11
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lcom/uc/crashsdk/g;->W()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 204
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_48

    .line 206
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 207
    array-length v2, v0

    const/4 v3, 0x0

    :goto_27
    if-ge v3, v2, :cond_3b

    aget-object v4, v0, v3

    .line 208
    invoke-virtual {v4}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, p0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_38

    .line 209
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_38
    add-int/lit8 v3, v3, 0x1

    goto :goto_27

    .line 212
    :cond_3b
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result p0

    new-array p0, p0, [Ljava/io/File;

    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/io/File;

    return-object p0

    :cond_48
    const/4 p0, 0x0

    return-object p0
.end method

.method private static f(Ljava/lang/String;)Z
    .registers 5

    .line 691
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 692
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_e

    .line 693
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 696
    :cond_e
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result p0

    const/4 v1, 0x1

    if-eqz p0, :cond_16

    return v1

    :cond_16
    const-string p0, "crashsdk"

    const/4 v2, 0x0

    const-string v3, "Crash log directory was placed by a file!"

    .line 701
    invoke-static {p0, v3, v2}, Lcom/uc/crashsdk/a/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 702
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result p0

    if-eqz p0, :cond_28

    .line 703
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    return v1

    :cond_28
    const/4 p0, 0x0

    return p0
.end method

.method static f()[Ljava/io/File;
    .registers 1

    const-string v0, ".stcb"

    .line 240
    invoke-static {v0}, Lcom/uc/crashsdk/b;->e(Ljava/lang/String;)[Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method static g()Ljava/lang/String;
    .registers 1

    .line 251
    sget-object v0, Lcom/uc/crashsdk/b;->v:Ljava/lang/String;

    if-nez v0, :cond_c

    const-string v0, "bati"

    .line 252
    invoke-static {v0}, Lcom/uc/crashsdk/b;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/uc/crashsdk/b;->v:Ljava/lang/String;

    .line 254
    :cond_c
    sget-object v0, Lcom/uc/crashsdk/b;->v:Ljava/lang/String;

    return-object v0
.end method

.method static h()Ljava/lang/String;
    .registers 1

    .line 258
    sget-object v0, Lcom/uc/crashsdk/b;->w:Ljava/lang/String;

    if-nez v0, :cond_c

    const-string v0, "hdr"

    .line 259
    invoke-static {v0}, Lcom/uc/crashsdk/b;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/uc/crashsdk/b;->w:Ljava/lang/String;

    .line 261
    :cond_c
    sget-object v0, Lcom/uc/crashsdk/b;->w:Ljava/lang/String;

    return-object v0
.end method

.method static i()Ljava/lang/String;
    .registers 2

    .line 265
    sget-object v0, Lcom/uc/crashsdk/b;->q:Ljava/lang/String;

    if-nez v0, :cond_1e

    .line 266
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/uc/crashsdk/g;->W()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v1, "up"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/uc/crashsdk/b;->q:Ljava/lang/String;

    .line 268
    :cond_1e
    sget-object v0, Lcom/uc/crashsdk/b;->q:Ljava/lang/String;

    return-object v0
.end method

.method public static j()Ljava/lang/String;
    .registers 2

    .line 272
    sget-object v0, Lcom/uc/crashsdk/b;->r:Ljava/lang/String;

    if-nez v0, :cond_1d

    .line 274
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/uc/crashsdk/g;->W()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "authu"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/uc/crashsdk/b;->r:Ljava/lang/String;

    .line 276
    :cond_1d
    sget-object v0, Lcom/uc/crashsdk/b;->r:Ljava/lang/String;

    return-object v0
.end method

.method public static k()Ljava/lang/String;
    .registers 2

    .line 280
    sget-object v0, Lcom/uc/crashsdk/b;->s:Ljava/lang/String;

    if-nez v0, :cond_1e

    .line 282
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/uc/crashsdk/g;->W()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v1, "statu"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/uc/crashsdk/b;->s:Ljava/lang/String;

    .line 284
    :cond_1e
    sget-object v0, Lcom/uc/crashsdk/b;->s:Ljava/lang/String;

    return-object v0
.end method

.method static l()Ljava/lang/String;
    .registers 2

    .line 288
    sget-object v0, Lcom/uc/crashsdk/b;->t:Ljava/lang/String;

    if-nez v0, :cond_1d

    .line 290
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/uc/crashsdk/g;->W()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "poli"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/uc/crashsdk/b;->t:Ljava/lang/String;

    .line 292
    :cond_1d
    sget-object v0, Lcom/uc/crashsdk/b;->t:Ljava/lang/String;

    return-object v0
.end method

.method static m()Ljava/lang/String;
    .registers 2

    .line 296
    sget-object v0, Lcom/uc/crashsdk/b;->u:Ljava/lang/String;

    if-nez v0, :cond_1e

    .line 297
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/uc/crashsdk/g;->W()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v1, "ver"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/uc/crashsdk/b;->u:Ljava/lang/String;

    .line 299
    :cond_1e
    sget-object v0, Lcom/uc/crashsdk/b;->u:Ljava/lang/String;

    return-object v0
.end method

.method public static n()Ljava/lang/String;
    .registers 2

    .line 303
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/uc/crashsdk/g;->W()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "bvu"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static o()Ljava/lang/String;
    .registers 2

    .line 307
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/uc/crashsdk/g;->W()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "fds"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static p()Ljava/lang/String;
    .registers 3

    .line 311
    invoke-static {}, Lcom/uc/crashsdk/b;->Q()Ljava/lang/String;

    move-result-object v0

    .line 312
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/16 v0, 0x8

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Lcom/uc/crashsdk/a/g;->a(Ljava/io/File;IZ)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static q()Z
    .registers 1

    .line 316
    sget-boolean v0, Lcom/uc/crashsdk/b;->y:Z

    return v0
.end method

.method static r()Z
    .registers 6

    .line 368
    sget-boolean v0, Lcom/uc/crashsdk/b;->J:Z

    if-nez v0, :cond_2c

    .line 371
    sget-boolean v0, Lcom/uc/crashsdk/b;->d:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_1b

    const/16 v0, 0xf

    .line 372
    invoke-static {v0}, Lcom/uc/crashsdk/JNIBridge;->cmd(I)J

    move-result-wide v2

    const-wide/16 v4, 0x1

    cmp-long v0, v2, v4

    if-nez v0, :cond_17

    move v0, v1

    goto :goto_18

    :cond_17
    const/4 v0, 0x0

    :goto_18
    sput-boolean v0, Lcom/uc/crashsdk/b;->K:Z

    goto :goto_2a

    .line 374
    :cond_1b
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lcom/uc/crashsdk/b;->S()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 375
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    sput-boolean v0, Lcom/uc/crashsdk/b;->K:Z

    .line 377
    :goto_2a
    sput-boolean v1, Lcom/uc/crashsdk/b;->J:Z

    .line 379
    :cond_2c
    sget-boolean v0, Lcom/uc/crashsdk/b;->K:Z

    return v0
.end method

.method static s()Z
    .registers 1

    .line 392
    invoke-static {}, Lcom/uc/crashsdk/b;->T()V

    .line 393
    sget-boolean v0, Lcom/uc/crashsdk/b;->A:Z

    return v0
.end method

.method static t()Z
    .registers 1

    .line 397
    invoke-static {}, Lcom/uc/crashsdk/b;->T()V

    .line 398
    sget-boolean v0, Lcom/uc/crashsdk/b;->B:Z

    return v0
.end method

.method static u()Z
    .registers 1

    .line 422
    sget-boolean v0, Lcom/uc/crashsdk/b;->x:Z

    return v0
.end method

.method public static v()V
    .registers 12

    .line 426
    invoke-static {}, Lcom/uc/crashsdk/g;->W()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/uc/crashsdk/b;->f(Ljava/lang/String;)Z

    const/4 v0, 0x1

    .line 428
    sput-boolean v0, Lcom/uc/crashsdk/b;->y:Z

    const/4 v1, 0x0

    .line 429
    sput-boolean v1, Lcom/uc/crashsdk/b;->A:Z

    .line 430
    sput-boolean v1, Lcom/uc/crashsdk/b;->B:Z

    .line 431
    sput-boolean v1, Lcom/uc/crashsdk/b;->C:Z

    .line 432
    sput-boolean v1, Lcom/uc/crashsdk/b;->D:Z

    .line 433
    sput-boolean v1, Lcom/uc/crashsdk/b;->E:Z

    .line 434
    sput-boolean v1, Lcom/uc/crashsdk/b;->F:Z

    const-string v2, ".st"

    const-string v3, ".wa"

    const-string v4, ".callback"

    const-string v5, ".ctn"

    const-string v6, ".ctj"

    const-string v7, ".cta"

    const-string v8, ".signal"

    .line 437
    filled-new-array/range {v2 .. v8}, [Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "statu"

    const-string v4, "poli"

    const-string/jumbo v5, "up"

    const-string v6, "authu"

    filled-new-array {v5, v6, v3, v4}, [Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/io/File;

    invoke-static {}, Lcom/uc/crashsdk/g;->W()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v4

    if-eqz v4, :cond_95

    array-length v5, v4

    move v6, v1

    :goto_48
    if-ge v6, v5, :cond_95

    aget-object v7, v4, v6

    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    move v9, v1

    :goto_51
    const/4 v10, 0x7

    if-ge v9, v10, :cond_61

    aget-object v10, v2, v9

    invoke-virtual {v8, v10}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_5e

    move v9, v0

    goto :goto_62

    :cond_5e
    add-int/lit8 v9, v9, 0x1

    goto :goto_51

    :cond_61
    move v9, v1

    :goto_62
    if-nez v9, :cond_75

    move v10, v1

    :goto_65
    const/4 v11, 0x4

    if-ge v10, v11, :cond_75

    aget-object v11, v3, v10

    invoke-virtual {v8, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_72

    move v9, v0

    goto :goto_75

    :cond_72
    add-int/lit8 v10, v10, 0x1

    goto :goto_65

    :cond_75
    :goto_75
    if-eqz v9, :cond_92

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "delete file: "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const-string v9, "crashsdk"

    invoke-static {v9, v8}, Lcom/uc/crashsdk/a/a;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v7}, Lcom/uc/crashsdk/a/g;->a(Ljava/io/File;)Z

    :cond_92
    add-int/lit8 v6, v6, 0x1

    goto :goto_48

    .line 442
    :cond_95
    invoke-static {}, Lcom/uc/crashsdk/b;->Z()V

    return-void
.end method

.method public static w()V
    .registers 1

    .line 446
    sget-boolean v0, Lcom/uc/crashsdk/b;->x:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    .line 450
    sput-boolean v0, Lcom/uc/crashsdk/b;->x:Z

    .line 451
    invoke-static {}, Lcom/uc/crashsdk/b;->L()Z

    move-result v0

    if-eqz v0, :cond_f

    return-void

    .line 455
    :cond_f
    invoke-static {}, Lcom/uc/crashsdk/e;->u()Z

    move-result v0

    if-eqz v0, :cond_16

    return-void

    .line 459
    :cond_16
    invoke-static {}, Lcom/uc/crashsdk/g;->W()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/uc/crashsdk/b;->f(Ljava/lang/String;)Z

    .line 460
    invoke-static {}, Lcom/uc/crashsdk/b;->Y()V

    .line 461
    invoke-static {}, Lcom/uc/crashsdk/b;->Z()V

    return-void
.end method

.method static x()Z
    .registers 1

    .line 683
    invoke-static {}, Lcom/uc/crashsdk/g;->W()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/uc/crashsdk/b;->f(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method static y()Z
    .registers 1

    .line 687
    invoke-static {}, Lcom/uc/crashsdk/g;->X()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/uc/crashsdk/b;->f(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method static z()Z
    .registers 1

    .line 712
    sget-boolean v0, Lcom/uc/crashsdk/b;->X:Z

    if-nez v0, :cond_d

    invoke-static {}, Lcom/uc/crashsdk/b;->ad()Z

    move-result v0

    if-nez v0, :cond_b

    goto :goto_d

    :cond_b
    const/4 v0, 0x0

    return v0

    :cond_d
    :goto_d
    const/4 v0, 0x1

    return v0
.end method
