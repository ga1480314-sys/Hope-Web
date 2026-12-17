###### Class com.uc.crashsdk.e (com.uc.crashsdk.e)
.class public Lcom/uc/crashsdk/e;
.super Ljava/lang/Object;
.source "ProGuard"

# interfaces
.implements Ljava/lang/Thread$UncaughtExceptionHandler;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/uc/crashsdk/e$c;,
        Lcom/uc/crashsdk/e$d;,
        Lcom/uc/crashsdk/e$b;,
        Lcom/uc/crashsdk/e$a;
    }
.end annotation


# static fields
.field private static A:Ljava/util/Map; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static B:Ljava/lang/String; = null

.field private static C:I = 0x0

.field private static D:I = 0x0

.field private static E:I = 0x0

.field private static F:I = 0x0

.field private static G:I = 0x0

.field private static H:I = 0x0

.field private static I:I = 0x0

.field private static J:Ljava/lang/String; = null

.field private static K:Z = false

.field private static L:Z = false

.field private static M:I = 0x0

.field private static N:I = 0x0

.field private static O:Z = false

.field private static P:Lcom/uc/crashsdk/a/e; = null

.field private static Q:Lcom/uc/crashsdk/e$c; = null

.field private static R:Z = false

.field private static final S:Lcom/uc/crashsdk/a/e;

.field private static T:Ljava/lang/Thread$UncaughtExceptionHandler; = null

.field private static U:Ljava/lang/Throwable; = null

.field private static V:Z = false

.field private static W:Z = false

.field private static X:Ljava/lang/Runnable; = null

.field private static final Y:Ljava/lang/Object;

.field private static Z:I = 0x0

.field static final synthetic a:Z = true

.field private static aa:Ljava/lang/Runnable;

.field private static final ab:Ljava/lang/Object;

.field private static volatile ac:Z

.field private static ad:Ljava/lang/Object;

.field private static ae:Landroid/os/ParcelFileDescriptor;

.field private static af:Z

.field private static ag:Z

.field private static b:J

.field private static final c:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private static d:Z

.field private static f:J

.field private static g:J

.field private static h:Z

.field private static i:Ljava/lang/String;

.field private static j:Ljava/lang/String;

.field private static k:Ljava/lang/String;

.field private static l:Ljava/lang/String;

.field private static m:Ljava/lang/String;

.field private static final n:Ljava/lang/Object;

.field private static final o:Landroid/os/ConditionVariable;

.field private static final p:Ljava/lang/Object;

.field private static final q:Ljava/lang/Object;

.field private static final r:Ljava/lang/Object;

.field private static final s:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static t:I

.field private static u:Ljava/lang/String;

.field private static v:Z

.field private static w:Ljava/lang/String;

.field private static x:Ljava/lang/String;

.field private static final y:Ljava/lang/Object;

.field private static final z:Ljava/lang/Object;


# instance fields
.field private final e:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/io/FileInputStream;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 71
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lcom/uc/crashsdk/e;->c:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 73
    sput-boolean v1, Lcom/uc/crashsdk/e;->d:Z

    const-wide/16 v2, 0x0

    .line 114
    sput-wide v2, Lcom/uc/crashsdk/e;->f:J

    const-wide/16 v2, -0x1

    .line 141
    sput-wide v2, Lcom/uc/crashsdk/e;->g:J

    const/4 v0, 0x1

    .line 150
    sput-boolean v0, Lcom/uc/crashsdk/e;->h:Z

    const-string v0, ""

    .line 705
    sput-object v0, Lcom/uc/crashsdk/e;->j:Ljava/lang/String;

    const/4 v0, 0x0

    .line 789
    sput-object v0, Lcom/uc/crashsdk/e;->k:Ljava/lang/String;

    .line 790
    sput-object v0, Lcom/uc/crashsdk/e;->l:Ljava/lang/String;

    .line 1588
    sput-object v0, Lcom/uc/crashsdk/e;->m:Ljava/lang/String;

    .line 2248
    new-instance v2, Ljava/lang/Object;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    sput-object v2, Lcom/uc/crashsdk/e;->n:Ljava/lang/Object;

    .line 2250
    new-instance v2, Landroid/os/ConditionVariable;

    invoke-direct {v2}, Landroid/os/ConditionVariable;-><init>()V

    sput-object v2, Lcom/uc/crashsdk/e;->o:Landroid/os/ConditionVariable;

    .line 2351
    new-instance v2, Ljava/lang/Object;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    sput-object v2, Lcom/uc/crashsdk/e;->p:Ljava/lang/Object;

    .line 2651
    new-instance v2, Ljava/lang/Object;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    sput-object v2, Lcom/uc/crashsdk/e;->q:Ljava/lang/Object;

    .line 2773
    new-instance v2, Ljava/lang/Object;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    sput-object v2, Lcom/uc/crashsdk/e;->r:Ljava/lang/Object;

    .line 2914
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    sput-object v2, Lcom/uc/crashsdk/e;->s:Ljava/util/ArrayList;

    .line 2915
    sput v1, Lcom/uc/crashsdk/e;->t:I

    .line 2916
    sput-object v0, Lcom/uc/crashsdk/e;->u:Ljava/lang/String;

    .line 2918
    sput-boolean v1, Lcom/uc/crashsdk/e;->v:Z

    .line 2919
    sput-object v0, Lcom/uc/crashsdk/e;->w:Ljava/lang/String;

    .line 3084
    sput-object v0, Lcom/uc/crashsdk/e;->x:Ljava/lang/String;

    .line 3086
    new-instance v2, Ljava/lang/Object;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    sput-object v2, Lcom/uc/crashsdk/e;->y:Ljava/lang/Object;

    .line 3116
    new-instance v2, Ljava/lang/Object;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    sput-object v2, Lcom/uc/crashsdk/e;->z:Ljava/lang/Object;

    .line 3126
    sput-object v0, Lcom/uc/crashsdk/e;->A:Ljava/util/Map;

    .line 3346
    sput-object v0, Lcom/uc/crashsdk/e;->B:Ljava/lang/String;

    const/4 v2, -0x1

    .line 3429
    sput v2, Lcom/uc/crashsdk/e;->C:I

    .line 3430
    sput v2, Lcom/uc/crashsdk/e;->D:I

    .line 3431
    sput v2, Lcom/uc/crashsdk/e;->E:I

    .line 3432
    sput v2, Lcom/uc/crashsdk/e;->F:I

    .line 3433
    sput v2, Lcom/uc/crashsdk/e;->G:I

    .line 3434
    sput v2, Lcom/uc/crashsdk/e;->H:I

    .line 3435
    sput v2, Lcom/uc/crashsdk/e;->I:I

    const-string v2, "?"

    .line 3436
    sput-object v2, Lcom/uc/crashsdk/e;->J:Ljava/lang/String;

    .line 3437
    sput-boolean v1, Lcom/uc/crashsdk/e;->K:Z

    .line 3440
    sput-boolean v1, Lcom/uc/crashsdk/e;->L:Z

    .line 3441
    sput v1, Lcom/uc/crashsdk/e;->M:I

    .line 3559
    sput v1, Lcom/uc/crashsdk/e;->N:I

    .line 3561
    sput-boolean v1, Lcom/uc/crashsdk/e;->O:Z

    .line 3711
    new-instance v2, Lcom/uc/crashsdk/a/e;

    const/16 v3, 0x195

    invoke-direct {v2, v3}, Lcom/uc/crashsdk/a/e;-><init>(I)V

    sput-object v2, Lcom/uc/crashsdk/e;->P:Lcom/uc/crashsdk/a/e;

    .line 3742
    new-instance v2, Lcom/uc/crashsdk/e$c;

    invoke-direct {v2, v1}, Lcom/uc/crashsdk/e$c;-><init>(B)V

    sput-object v2, Lcom/uc/crashsdk/e;->Q:Lcom/uc/crashsdk/e$c;

    .line 3743
    sput-boolean v1, Lcom/uc/crashsdk/e;->R:Z

    .line 3772
    new-instance v2, Lcom/uc/crashsdk/a/e;

    const/16 v3, 0x19c

    invoke-direct {v2, v3}, Lcom/uc/crashsdk/a/e;-><init>(I)V

    sput-object v2, Lcom/uc/crashsdk/e;->S:Lcom/uc/crashsdk/a/e;

    .line 3805
    sput-object v0, Lcom/uc/crashsdk/e;->T:Ljava/lang/Thread$UncaughtExceptionHandler;

    .line 3825
    sput-object v0, Lcom/uc/crashsdk/e;->U:Ljava/lang/Throwable;

    .line 3826
    sput-boolean v1, Lcom/uc/crashsdk/e;->V:Z

    .line 4062
    sput-boolean v1, Lcom/uc/crashsdk/e;->W:Z

    .line 4063
    sput-object v0, Lcom/uc/crashsdk/e;->X:Ljava/lang/Runnable;

    .line 4064
    new-instance v2, Ljava/lang/Object;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    sput-object v2, Lcom/uc/crashsdk/e;->Y:Ljava/lang/Object;

    const/16 v2, 0x65

    .line 4066
    sput v2, Lcom/uc/crashsdk/e;->Z:I

    .line 4120
    new-instance v2, Lcom/uc/crashsdk/a/e;

    const/16 v3, 0x197

    invoke-direct {v2, v3}, Lcom/uc/crashsdk/a/e;-><init>(I)V

    sput-object v2, Lcom/uc/crashsdk/e;->aa:Ljava/lang/Runnable;

    .line 4340
    new-instance v2, Ljava/lang/Object;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    sput-object v2, Lcom/uc/crashsdk/e;->ab:Ljava/lang/Object;

    .line 4341
    sput-boolean v1, Lcom/uc/crashsdk/e;->ac:Z

    .line 4569
    new-instance v2, Ljava/lang/Object;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    sput-object v2, Lcom/uc/crashsdk/e;->ad:Ljava/lang/Object;

    .line 4570
    sput-object v0, Lcom/uc/crashsdk/e;->ae:Landroid/os/ParcelFileDescriptor;

    .line 4571
    sput-boolean v1, Lcom/uc/crashsdk/e;->af:Z

    .line 4595
    sput-boolean v1, Lcom/uc/crashsdk/e;->ag:Z

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 83
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/uc/crashsdk/e;->e:Ljava/util/List;

    .line 77
    :try_start_a
    invoke-direct {p0}, Lcom/uc/crashsdk/e;->M()V
    :try_end_d
    .catchall {:try_start_a .. :try_end_d} :catchall_e

    return-void

    :catchall_e
    move-exception v0

    .line 78
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public static A()V
    .registers 4

    .line 4331
    invoke-static {}, Lcom/uc/crashsdk/g;->q()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 4335
    :cond_7
    new-instance v0, Lcom/uc/crashsdk/a/e;

    const/16 v1, 0x193

    invoke-direct {v0, v1}, Lcom/uc/crashsdk/a/e;-><init>(I)V

    const-wide/16 v1, 0x2710

    const/4 v3, 0x0

    invoke-static {v3, v0, v1, v2}, Lcom/uc/crashsdk/a/f;->a(ILjava/lang/Runnable;J)Z

    return-void
.end method

.method public static B()V
    .registers 4

    .line 4344
    sget-boolean v0, Lcom/uc/crashsdk/e;->ac:Z

    if-eqz v0, :cond_5

    return-void

    .line 4347
    :cond_5
    invoke-static {}, Lcom/uc/crashsdk/b;->L()Z

    move-result v0

    if-eqz v0, :cond_c

    return-void

    .line 4350
    :cond_c
    new-instance v0, Lcom/uc/crashsdk/a/e;

    const/16 v1, 0x198

    invoke-direct {v0, v1}, Lcom/uc/crashsdk/a/e;-><init>(I)V

    const-wide/16 v1, 0x3e8

    const/4 v3, 0x1

    invoke-static {v3, v0, v1, v2}, Lcom/uc/crashsdk/a/f;->a(ILjava/lang/Runnable;J)Z

    return-void
.end method

.method static C()V
    .registers 4

    .line 4451
    new-instance v0, Lcom/uc/crashsdk/a/e;

    const/16 v1, 0x199

    invoke-direct {v0, v1}, Lcom/uc/crashsdk/a/e;-><init>(I)V

    const-wide/16 v1, 0x1b58

    const/4 v3, 0x1

    invoke-static {v3, v0, v1, v2}, Lcom/uc/crashsdk/a/f;->a(ILjava/lang/Runnable;J)Z

    return-void
.end method

.method public static D()V
    .registers 12

    .line 4524
    invoke-static {}, Lcom/uc/crashsdk/g;->N()I

    move-result v0

    const/4 v1, 0x4

    const/4 v2, 0x3

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v0, :cond_13

    if-eq v0, v2, :cond_13

    if-ne v0, v1, :cond_f

    goto :goto_13

    :cond_f
    if-ne v0, v4, :cond_3f

    :cond_11
    move v4, v3

    goto :goto_3f

    .line 4528
    :cond_13
    :goto_13
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x19

    if-gt v5, v6, :cond_3f

    if-nez v0, :cond_1d

    move v5, v3

    goto :goto_1e

    :cond_1d
    move v5, v4

    :goto_1e
    const-wide/16 v6, 0x0

    if-ne v0, v2, :cond_30

    .line 4533
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    const-wide/16 v10, 0xa

    rem-long/2addr v8, v10

    cmp-long v2, v8, v6

    if-nez v2, :cond_2f

    move v5, v4

    goto :goto_30

    :cond_2f
    move v5, v3

    :cond_30
    :goto_30
    if-ne v0, v1, :cond_3e

    .line 4537
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v8, 0x3

    rem-long/2addr v0, v8

    cmp-long v0, v0, v6

    if-nez v0, :cond_11

    goto :goto_3f

    :cond_3e
    move v4, v5

    :cond_3f
    :goto_3f
    if-nez v4, :cond_48

    const-string v0, "crashsdk"

    const-string v1, "SIG 3 is disabled by settings"

    .line 4545
    invoke-static {v0, v1}, Lcom/uc/crashsdk/a/a;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 4550
    :cond_48
    invoke-static {}, Lcom/uc/crashsdk/b;->L()Z

    move-result v0

    .line 4553
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v2

    if-eq v1, v2, :cond_64

    if-eqz v4, :cond_64

    .line 4558
    new-instance v1, Lcom/uc/crashsdk/a/e;

    const/16 v2, 0x19d

    invoke-direct {v1, v2}, Lcom/uc/crashsdk/a/e;-><init>(I)V

    const/4 v2, 0x2

    invoke-static {v2, v1}, Lcom/uc/crashsdk/a/f;->a(ILjava/lang/Runnable;)Z

    goto :goto_65

    :cond_64
    move v3, v4

    :goto_65
    const/4 v1, 0x7

    int-to-long v4, v0

    const/4 v0, 0x0

    .line 4562
    invoke-static {v1, v4, v5, v0, v0}, Lcom/uc/crashsdk/JNIBridge;->nativeCmd(IJLjava/lang/String;[Ljava/lang/Object;)J

    if-eqz v3, :cond_72

    const/16 v0, 0x8

    .line 4565
    invoke-static {v0}, Lcom/uc/crashsdk/JNIBridge;->cmd(I)J

    :cond_72
    return-void
.end method

.method public static E()Landroid/os/ParcelFileDescriptor;
    .registers 4

    .line 4574
    sget-boolean v0, Lcom/uc/crashsdk/b;->d:Z

    const/4 v1, 0x0

    if-nez v0, :cond_d

    const-string v0, "crashsdk"

    const-string v2, "Crash so is not loaded!"

    .line 4575
    invoke-static {v0, v2}, Lcom/uc/crashsdk/a/a;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    .line 4580
    :cond_d
    sget-object v0, Lcom/uc/crashsdk/e;->ad:Ljava/lang/Object;

    monitor-enter v0

    .line 4581
    :try_start_10
    sget-object v2, Lcom/uc/crashsdk/e;->ae:Landroid/os/ParcelFileDescriptor;

    if-eqz v2, :cond_16

    .line 4582
    monitor-exit v0

    return-object v2

    :cond_16
    const/16 v2, 0xe

    .line 4585
    invoke-static {v2}, Lcom/uc/crashsdk/JNIBridge;->cmd(I)J

    move-result-wide v2

    long-to-int v2, v2

    const/4 v3, -0x1

    if-ne v2, v3, :cond_22

    .line 4587
    monitor-exit v0

    return-object v1

    .line 4589
    :cond_22
    invoke-static {v2}, Landroid/os/ParcelFileDescriptor;->adoptFd(I)Landroid/os/ParcelFileDescriptor;

    move-result-object v1

    sput-object v1, Lcom/uc/crashsdk/e;->ae:Landroid/os/ParcelFileDescriptor;

    const/4 v2, 0x1

    .line 4590
    sput-boolean v2, Lcom/uc/crashsdk/e;->af:Z

    .line 4591
    monitor-exit v0

    return-object v1

    :catchall_2d
    move-exception v1

    .line 4592
    monitor-exit v0
    :try_end_2f
    .catchall {:try_start_10 .. :try_end_2f} :catchall_2d

    throw v1
.end method

.method public static F()Z
    .registers 1

    .line 4622
    sget-boolean v0, Lcom/uc/crashsdk/e;->ag:Z

    return v0
.end method

.method public static G()V
    .registers 6

    .line 4626
    invoke-static {}, Lcom/uc/crashsdk/g;->X()Ljava/lang/String;

    move-result-object v0

    .line 4627
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 4628
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_50

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_16

    goto :goto_50

    .line 4632
    :cond_16
    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    if-nez v1, :cond_2f

    .line 4634
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Ucebu can not list folder: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/uc/crashsdk/a/a;->b(Ljava/lang/String;)V

    return-void

    .line 4638
    :cond_2f
    array-length v0, v1

    const/4 v2, 0x0

    move v3, v2

    :goto_32
    if-ge v3, v0, :cond_50

    aget-object v4, v1, v3

    .line 4639
    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v5

    if-eqz v5, :cond_4d

    .line 4640
    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    const-string/jumbo v5, "ucebu"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_4d

    .line 4643
    invoke-static {v2, v2}, Lcom/uc/crashsdk/e;->a(ZZ)Z

    return-void

    :cond_4d
    add-int/lit8 v3, v3, 0x1

    goto :goto_32

    :cond_50
    :goto_50
    return-void
.end method

.method static synthetic H()Z
    .registers 1

    .line 60
    sget-boolean v0, Lcom/uc/crashsdk/e;->h:Z

    return v0
.end method

.method static synthetic I()Z
    .registers 1

    .line 60
    invoke-static {}, Lcom/uc/crashsdk/e;->O()Z

    move-result v0

    return v0
.end method

.method static synthetic J()I
    .registers 1

    .line 60
    sget v0, Lcom/uc/crashsdk/e;->M:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/uc/crashsdk/e;->M:I

    return v0
.end method

.method static synthetic K()V
    .registers 2

    .line 60
    sget-boolean v0, Lcom/uc/crashsdk/b;->d:Z

    if-eqz v0, :cond_13

    invoke-static {}, Lcom/uc/crashsdk/e;->Y()Ljava/lang/StringBuilder;

    move-result-object v0

    if-eqz v0, :cond_13

    const/16 v1, 0x7d

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/uc/crashsdk/JNIBridge;->set(ILjava/lang/String;)J

    :cond_13
    const/4 v0, 0x1

    sput-boolean v0, Lcom/uc/crashsdk/e;->L:Z

    invoke-static {}, Lcom/uc/crashsdk/e;->Z()V

    return-void
.end method

.method static synthetic L()I
    .registers 1

    const/4 v0, 0x0

    .line 60
    sput v0, Lcom/uc/crashsdk/e;->M:I

    return v0
.end method

.method private M()V
    .registers 5

    .line 88
    invoke-static {}, Lcom/uc/crashsdk/g;->I()I

    move-result v0

    const/4 v1, 0x0

    :goto_5
    if-ge v1, v0, :cond_1a

    .line 91
    :try_start_7
    new-instance v2, Ljava/io/FileInputStream;

    const-string v3, "/dev/null"

    invoke-direct {v2, v3}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    .line 92
    iget-object v3, p0, Lcom/uc/crashsdk/e;->e:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_13} :catch_16

    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :catch_16
    move-exception v0

    .line 93
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    :cond_1a
    return-void
.end method

.method private N()V
    .registers 3

    .line 101
    iget-object v0, p0, Lcom/uc/crashsdk/e;->e:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/FileInputStream;

    .line 102
    invoke-static {v1}, Lcom/uc/crashsdk/a/g;->a(Ljava/io/Closeable;)V

    goto :goto_6

    .line 104
    :cond_16
    iget-object v0, p0, Lcom/uc/crashsdk/e;->e:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method private static O()Z
    .registers 1

    .line 108
    invoke-static {}, Lcom/uc/crashsdk/g;->P()Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    return v0

    .line 111
    :cond_8
    invoke-static {}, Lcom/uc/crashsdk/e;->a()Z

    move-result v0

    return v0
.end method

.method private static P()Ljava/lang/String;
    .registers 2

    .line 288
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/uc/crashsdk/g;->e()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static Q()Ljava/lang/String;
    .registers 1

    .line 316
    invoke-static {}, Lcom/uc/crashsdk/b;->B()Z

    move-result v0

    if-eqz v0, :cond_9

    const-string v0, "fg"

    return-object v0

    :cond_9
    const-string v0, "bg"

    return-object v0
.end method

.method private static R()[B
    .registers 3

    const/4 v0, 0x0

    const/16 v1, 0x400

    :cond_3
    :goto_3
    if-nez v0, :cond_10

    if-lez v1, :cond_10

    .line 337
    :try_start_7
    new-array v0, v1, [B
    :try_end_9
    .catchall {:try_start_7 .. :try_end_9} :catchall_a

    goto :goto_3

    .line 340
    :catchall_a
    div-int/lit8 v1, v1, 0x2

    const/16 v2, 0x10

    if-ge v1, v2, :cond_3

    :cond_10
    return-object v0
.end method

.method private static S()Ljava/lang/String;
    .registers 1

    .line 480
    invoke-static {}, Lcom/uc/crashsdk/b;->F()Z

    move-result v0

    if-eqz v0, :cond_e

    sget-boolean v0, Lcom/uc/crashsdk/e;->d:Z

    if-nez v0, :cond_e

    const-string/jumbo v0, "ucebujava"

    return-object v0

    :cond_e
    const-string v0, "java"

    return-object v0
.end method

.method private static T()V
    .registers 9

    const-string v0, "-"

    .line 811
    :try_start_2
    sget-object v1, Landroid/os/Build;->HARDWARE:Ljava/lang/String;
    :try_end_4
    .catchall {:try_start_2 .. :try_end_4} :catchall_5

    goto :goto_a

    :catchall_5
    move-exception v1

    .line 812
    invoke-static {v1}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    move-object v1, v0

    :goto_a
    const/4 v2, 0x0

    .line 819
    :try_start_b
    new-instance v3, Ljava/io/FileReader;

    new-instance v4, Ljava/io/File;

    const-string v5, "/proc/cpuinfo"

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v3, v4}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V
    :try_end_17
    .catchall {:try_start_b .. :try_end_17} :catchall_65

    .line 820
    :try_start_17
    new-instance v4, Ljava/io/BufferedReader;

    const/16 v5, 0x200

    invoke-direct {v4, v3, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V
    :try_end_1e
    .catchall {:try_start_17 .. :try_end_1e} :catchall_60

    const/4 v2, 0x0

    .line 823
    :cond_1f
    :try_start_1f
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_5a

    const-string v6, "Hardware"

    .line 824
    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6
    :try_end_2b
    .catchall {:try_start_1f .. :try_end_2b} :catchall_5e

    const-string v7, ":"

    if-eqz v6, :cond_40

    .line 825
    :try_start_2f
    invoke-virtual {v5, v7}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v6

    add-int/lit8 v6, v6, 0x1

    .line 826
    invoke-virtual {v5, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    :goto_3d
    add-int/lit8 v2, v2, 0x1

    goto :goto_57

    :cond_40
    const-string v6, "Processor"

    .line 828
    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_57

    .line 829
    invoke-virtual {v5, v7}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v6

    add-int/lit8 v6, v6, 0x1

    .line 830
    invoke-virtual {v5, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0
    :try_end_56
    .catchall {:try_start_2f .. :try_end_56} :catchall_5e

    goto :goto_3d

    :cond_57
    :goto_57
    const/4 v5, 0x2

    if-lt v2, v5, :cond_1f

    .line 834
    :cond_5a
    invoke-static {v3}, Lcom/uc/crashsdk/a/g;->a(Ljava/io/Closeable;)V

    goto :goto_6f

    :catchall_5e
    move-exception v2

    goto :goto_69

    :catchall_60
    move-exception v4

    move-object v8, v4

    move-object v4, v2

    move-object v2, v8

    goto :goto_69

    :catchall_65
    move-exception v3

    move-object v4, v2

    move-object v2, v3

    move-object v3, v4

    .line 837
    :goto_69
    :try_start_69
    invoke-static {v2}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V
    :try_end_6c
    .catchall {:try_start_69 .. :try_end_6c} :catchall_77

    .line 840
    invoke-static {v3}, Lcom/uc/crashsdk/a/g;->a(Ljava/io/Closeable;)V

    .line 841
    :goto_6f
    invoke-static {v4}, Lcom/uc/crashsdk/a/g;->a(Ljava/io/Closeable;)V

    .line 844
    sput-object v1, Lcom/uc/crashsdk/e;->k:Ljava/lang/String;

    .line 845
    sput-object v0, Lcom/uc/crashsdk/e;->l:Ljava/lang/String;

    return-void

    :catchall_77
    move-exception v0

    .line 840
    invoke-static {v3}, Lcom/uc/crashsdk/a/g;->a(Ljava/io/Closeable;)V

    .line 841
    invoke-static {v4}, Lcom/uc/crashsdk/a/g;->a(Ljava/io/Closeable;)V

    throw v0
.end method

.method private static U()Ljava/lang/String;
    .registers 2

    .line 2344
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/uc/crashsdk/g;->W()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "bytes"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static V()Z
    .registers 2

    .line 3500
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-ge v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method private static W()V
    .registers 1

    .line 3552
    sget-boolean v0, Lcom/uc/crashsdk/e;->O:Z

    if-nez v0, :cond_15

    .line 3553
    invoke-static {}, Lcom/uc/crashsdk/b;->F()Z

    move-result v0

    if-nez v0, :cond_15

    invoke-static {}, Lcom/uc/crashsdk/b;->L()Z

    move-result v0

    if-nez v0, :cond_15

    const/16 v0, 0x12

    .line 3554
    invoke-static {v0}, Lcom/uc/crashsdk/JNIBridge;->cmd(I)J

    :cond_15
    return-void
.end method

.method private static X()V
    .registers 4

    .line 3600
    new-instance v0, Lcom/uc/crashsdk/a/e;

    const/16 v1, 0x19e

    invoke-direct {v0, v1}, Lcom/uc/crashsdk/a/e;-><init>(I)V

    const-wide/16 v1, 0x3e8

    const/4 v3, 0x3

    invoke-static {v3, v0, v1, v2}, Lcom/uc/crashsdk/a/f;->a(ILjava/lang/Runnable;J)Z

    return-void
.end method

.method private static Y()Ljava/lang/StringBuilder;
    .registers 13

    const-string v0, "\nbattery low: "

    const-string v1, "\ntechnology: "

    const-string v2, "\ntemperature: "

    const-string v3, "\nvoltage: "

    const-string v4, "\nstatus: "

    const-string v5, "\npluged: "

    const-string v6, "\nhealth: "

    const-string v7, "\nscale: "

    .line 3619
    :try_start_10
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "level: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    sget v10, Lcom/uc/crashsdk/e;->C:I

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v7, Lcom/uc/crashsdk/e;->D:I

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v6, Lcom/uc/crashsdk/e;->F:I
    :try_end_2f
    .catchall {:try_start_10 .. :try_end_2f} :catchall_c8

    const-string v7, " (Unknown)"

    const-string v9, " (?)"

    packed-switch v6, :pswitch_data_ce

    move-object v10, v9

    goto :goto_4b

    :pswitch_38
    :try_start_38
    const-string v10, " (Cold)"

    goto :goto_4b

    :pswitch_3b
    const-string v10, " (Unspecified failure)"

    goto :goto_4b

    :pswitch_3e
    const-string v10, " (Over voltage)"

    goto :goto_4b

    :pswitch_41
    const-string v10, " (Dead)"

    goto :goto_4b

    :pswitch_44
    const-string v10, " (Overheat)"

    goto :goto_4b

    :pswitch_47
    const-string v10, " (Good)"

    goto :goto_4b

    :pswitch_4a
    move-object v10, v7

    :goto_4b
    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v5, Lcom/uc/crashsdk/e;->G:I

    const/4 v6, 0x4

    const/4 v10, 0x2

    const/4 v11, 0x1

    if-eqz v5, :cond_6e

    if-eq v5, v11, :cond_6b

    if-eq v5, v10, :cond_68

    if-eq v5, v6, :cond_65

    move-object v12, v9

    goto :goto_70

    :cond_65
    const-string v12, " (Wireless)"

    goto :goto_70

    :cond_68
    const-string v12, " (USB port)"

    goto :goto_70

    :cond_6b
    const-string v12, " (AC charger)"

    goto :goto_70

    :cond_6e
    const-string v12, " (None)"

    :goto_70
    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v4, Lcom/uc/crashsdk/e;->H:I

    if-eq v4, v11, :cond_96

    if-eq v4, v10, :cond_94

    const/4 v5, 0x3

    if-eq v4, v5, :cond_91

    if-eq v4, v6, :cond_8e

    const/4 v5, 0x5

    if-eq v4, v5, :cond_8b

    move-object v7, v9

    goto :goto_96

    :cond_8b
    const-string v7, " (Full)"

    goto :goto_96

    :cond_8e
    const-string v7, " (Not charging)"

    goto :goto_96

    :cond_91
    const-string v7, " (Discharging)"

    goto :goto_96

    :cond_94
    const-string v7, " (Charging)"

    :cond_96
    :goto_96
    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v3, Lcom/uc/crashsdk/e;->E:I

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v2, Lcom/uc/crashsdk/e;->I:I

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/uc/crashsdk/e;->J:Ljava/lang/String;

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v0, Lcom/uc/crashsdk/e;->K:Z

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_c7
    .catchall {:try_start_38 .. :try_end_c7} :catchall_c8

    return-object v8

    :catchall_c8
    move-exception v0

    .line 3620
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    const/4 v0, 0x0

    return-object v0

    :pswitch_data_ce
    .packed-switch 0x1
        :pswitch_4a
        :pswitch_47
        :pswitch_44
        :pswitch_41
        :pswitch_3e
        :pswitch_3b
        :pswitch_38
    .end packed-switch
.end method

.method private static Z()V
    .registers 4

    .line 3715
    sget-boolean v0, Lcom/uc/crashsdk/b;->c:Z

    if-eqz v0, :cond_1e

    sget-boolean v0, Lcom/uc/crashsdk/e;->L:Z

    if-eqz v0, :cond_1e

    sget-boolean v0, Lcom/uc/crashsdk/a;->c:Z

    if-eqz v0, :cond_1e

    const/4 v0, 0x0

    .line 3717
    sput-boolean v0, Lcom/uc/crashsdk/e;->L:Z

    .line 3718
    sget-object v1, Lcom/uc/crashsdk/e;->P:Lcom/uc/crashsdk/a/e;

    invoke-static {v1}, Lcom/uc/crashsdk/a/f;->b(Ljava/lang/Runnable;)Z

    move-result v1

    if-nez v1, :cond_1e

    .line 3719
    sget-object v1, Lcom/uc/crashsdk/e;->P:Lcom/uc/crashsdk/a/e;

    const-wide/16 v2, 0x7d0

    invoke-static {v0, v1, v2, v3}, Lcom/uc/crashsdk/a/f;->a(ILjava/lang/Runnable;J)Z

    :cond_1e
    return-void
.end method

.method static a(Ljava/io/OutputStream;Ljava/lang/String;I)I
    .registers 8

    const/4 v0, 0x0

    if-nez p1, :cond_7

    .line 1476
    invoke-static {p0}, Lcom/uc/crashsdk/e;->a(Ljava/io/OutputStream;)V

    return v0

    .line 1482
    :cond_7
    :try_start_7
    invoke-static {p1}, Lcom/uc/crashsdk/a/b;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_22

    .line 1484
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "file: \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\' not found or decode failed!"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1487
    :cond_22
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result p1
    :try_end_26
    .catchall {:try_start_7 .. :try_end_26} :catchall_67

    add-int/lit8 v2, p2, 0x20

    if-le p1, v2, :cond_2b

    goto :goto_2c

    :cond_2b
    move p2, p1

    :goto_2c
    const-string p1, "UTF-8"

    if-lez p2, :cond_40

    .line 1493
    :try_start_30
    invoke-virtual {v1, p1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v2

    invoke-virtual {p0, v2, v0, p2}, Ljava/io/OutputStream;->write([BII)V

    const-string v2, "\n"

    .line 1494
    invoke-virtual {v2, p1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/io/OutputStream;->write([B)V

    .line 1497
    :cond_40
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge p2, v2, :cond_6c

    .line 1498
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v3, "(truncated %d bytes)\n"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    .line 1499
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, p2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v4, v0

    .line 1498
    invoke-static {v2, v3, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 1499
    invoke-virtual {v0, p1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    .line 1498
    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write([B)V
    :try_end_63
    .catchall {:try_start_30 .. :try_end_63} :catchall_64

    goto :goto_6c

    :catchall_64
    move-exception p1

    move v0, p2

    goto :goto_68

    :catchall_67
    move-exception p1

    .line 1501
    :goto_68
    invoke-static {p1, p0}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Throwable;Ljava/io/OutputStream;)V

    move p2, v0

    .line 1505
    :cond_6c
    :goto_6c
    invoke-static {p0}, Lcom/uc/crashsdk/e;->a(Ljava/io/OutputStream;)V

    return p2
.end method

.method private static a(Landroid/os/StatFs;Ljava/lang/String;Ljava/lang/String;)J
    .registers 7

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 1161
    :try_start_2
    const-class v2, Landroid/os/StatFs;

    new-array v3, v1, [Ljava/lang/Class;

    invoke-virtual {v2, p1, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 1162
    invoke-virtual {p1, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    new-array v2, v1, [Ljava/lang/Object;

    .line 1163
    invoke-virtual {p1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_20

    .line 1164
    instance-of v2, p1, Ljava/lang/Long;

    if-eqz v2, :cond_20

    .line 1165
    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide p0
    :try_end_1f
    .catchall {:try_start_2 .. :try_end_1f} :catchall_20

    return-wide p0

    .line 1172
    :catchall_20
    :cond_20
    :try_start_20
    const-class p1, Landroid/os/StatFs;

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {p1, p2, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 1173
    invoke-virtual {p1, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    new-array p2, v1, [Ljava/lang/Object;

    .line 1174
    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_43

    .line 1175
    instance-of p1, p0, Ljava/lang/Integer;

    if-eqz p1, :cond_43

    .line 1176
    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_3d
    .catchall {:try_start_20 .. :try_end_3d} :catchall_3f

    int-to-long p0, p0

    return-wide p0

    :catchall_3f
    move-exception p0

    .line 1178
    invoke-static {p0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    :cond_43
    const-wide/16 p0, 0x0

    return-wide p0
.end method

.method private static a(Ljava/io/InputStreamReader;)Ljava/io/BufferedReader;
    .registers 4

    const/4 v0, 0x0

    const/16 v1, 0x2000

    :cond_3
    :goto_3
    if-nez v0, :cond_14

    if-lez v1, :cond_14

    .line 928
    :try_start_7
    new-instance v2, Ljava/io/BufferedReader;

    invoke-direct {v2, p0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V
    :try_end_c
    .catchall {:try_start_7 .. :try_end_c} :catchall_e

    move-object v0, v2

    goto :goto_3

    .line 931
    :catchall_e
    div-int/lit8 v1, v1, 0x2

    const/16 v2, 0x200

    if-ge v1, v2, :cond_3

    :cond_14
    return-object v0
.end method

.method static a(I)Ljava/lang/String;
    .registers 6

    .line 1592
    :try_start_0
    new-instance v0, Ljava/io/File;

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v2, "/proc/%d/cmdline"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    .line 1593
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const/4 v4, 0x0

    aput-object p0, v3, v4

    .line 1592
    invoke-static {v1, v2, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/16 p0, 0x80

    .line 1594
    invoke-static {v0, p0, v4}, Lcom/uc/crashsdk/a/g;->a(Ljava/io/File;IZ)Ljava/lang/String;

    move-result-object p0

    .line 1595
    invoke-static {p0}, Lcom/uc/crashsdk/a/g;->b(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 1596
    invoke-static {p0}, Lcom/uc/crashsdk/e;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_27
    .catchall {:try_start_0 .. :try_end_27} :catchall_28

    return-object p0

    :catchall_28
    move-exception p0

    .line 1598
    invoke-static {p0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    :cond_2c
    const-string/jumbo p0, "unknown"

    return-object p0
.end method

.method private static a(Ljava/io/File;)Ljava/lang/String;
    .registers 3

    .line 1099
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v0
    :try_end_4
    .catchall {:try_start_0 .. :try_end_4} :catchall_5

    goto :goto_6

    :catchall_5
    const/4 v0, 0x0

    .line 1102
    :goto_6
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_10

    .line 1103
    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    :cond_10
    return-object v0
.end method

.method static a(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 1916
    invoke-static {}, Lcom/uc/crashsdk/g;->x()Z

    move-result v0

    if-nez v0, :cond_7

    return-object p0

    :cond_7
    const/16 v0, 0x2f

    .line 1920
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    if-gtz v0, :cond_10

    return-object p0

    :cond_10
    const/16 v1, 0x5f

    .line 1924
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->indexOf(II)I

    move-result v2

    if-gt v2, v0, :cond_19

    return-object p0

    :cond_19
    add-int/lit8 v3, v2, 0x1

    .line 1928
    invoke-virtual {p0, v1, v3}, Ljava/lang/String;->indexOf(II)I

    move-result v1

    if-gt v1, v2, :cond_22

    return-object p0

    .line 1934
    :cond_22
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "CrashSDK"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    .line 1935
    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1936
    invoke-virtual {p0, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1937
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_46

    return-object p0

    .line 1942
    :cond_46
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1943
    invoke-static {v1}, Lcom/uc/crashsdk/a/g;->e(Ljava/io/File;)[B

    move-result-object v2

    if-eqz v2, :cond_b2

    .line 1944
    array-length v3, v2

    if-gtz v3, :cond_55

    goto :goto_b2

    :cond_55
    const/4 v3, 0x0

    const/16 v4, 0x10

    .line 1950
    :try_start_58
    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-static {v2, v0}, Lcom/uc/crashsdk/a/c;->b([B[B)[B

    move-result-object v0
    :try_end_64
    .catchall {:try_start_58 .. :try_end_64} :catchall_65

    goto :goto_6a

    :catchall_65
    move-exception v0

    .line 1951
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    const/4 v0, 0x0

    :goto_6a
    if-nez v0, :cond_6d

    return-object p0

    .line 1959
    :cond_6d
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".ec"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1960
    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ".tmp"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1961
    invoke-static {v3, v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/io/File;[B)Z

    move-result v0

    if-nez v0, :cond_9f

    return-object p0

    .line 1965
    :cond_9f
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_ae

    .line 1966
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    return-object p0

    .line 1969
    :cond_ae
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    return-object v2

    :cond_b2
    :goto_b2
    return-object p0
.end method

.method static a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 10

    .line 886
    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_2
    .catchall {:try_start_0 .. :try_end_2} :catchall_79

    const/16 v1, 0x1a

    const-string v2, "ps"

    if-lt v0, v1, :cond_f

    :try_start_8
    const-string v0, "-ef"

    .line 889
    filled-new-array {v2, v0}, [Ljava/lang/String;

    move-result-object v0

    goto :goto_13

    .line 891
    :cond_f
    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v0

    .line 893
    :goto_13
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/Runtime;->exec([Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v0

    .line 894
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    .line 895
    invoke-virtual {v0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 897
    invoke-static {p0}, Lcom/uc/crashsdk/a/g;->b(Ljava/lang/String;)Z

    move-result v0

    .line 898
    invoke-static {p1}, Lcom/uc/crashsdk/a/g;->b(Ljava/lang/String;)Z

    move-result v2

    .line 900
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 902
    :cond_36
    :goto_36
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v4
    :try_end_3a
    .catchall {:try_start_8 .. :try_end_3a} :catchall_79

    const-string v5, "UTF-8"

    if-eqz v4, :cond_74

    const/4 v6, 0x1

    if-eqz v0, :cond_47

    .line 904
    :try_start_41
    invoke-virtual {v4, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_61

    :cond_47
    if-eqz v2, :cond_50

    .line 905
    invoke-virtual {v4, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_50

    goto :goto_61

    :cond_50
    const/16 v7, 0x2f

    .line 907
    invoke-virtual {v4, v7}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    if-gez v7, :cond_60

    const/16 v7, 0x2e

    invoke-virtual {v4, v7}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    if-gtz v7, :cond_61

    :cond_60
    const/4 v6, 0x0

    :cond_61
    :goto_61
    if-eqz v6, :cond_36

    .line 911
    invoke-virtual {v4, v5}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/io/ByteArrayOutputStream;->write([B)V

    const-string v4, "\n"

    .line 912
    invoke-virtual {v4, v5}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/io/ByteArrayOutputStream;->write([B)V

    goto :goto_36

    .line 915
    :cond_74
    invoke-virtual {v3, v5}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_78
    .catchall {:try_start_41 .. :try_end_78} :catchall_79

    return-object p0

    :catchall_79
    move-exception p0

    .line 916
    invoke-static {p0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    const-string p0, "exception exists."

    return-object p0
.end method

.method private static a(Ljava/lang/Throwable;Ljava/lang/String;JZ)Ljava/lang/String;
    .registers 31

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-wide/from16 v3, p2

    const-string v5, "\n"

    const-string v6, "\'\n"

    const-string v7, "--- --- --- --- --- --- --- --- --- --- --- --- --- --- --- ---\n"

    const-string v8, "UTF-8"

    const-string/jumbo v9, "su permission: "

    const-string v10, "build tags: "

    const-string v11, "memory info:\n"

    const-wide/16 v12, 0x0

    .line 1676
    :try_start_17
    invoke-static {}, Lcom/uc/crashsdk/b;->L()Z

    move-result v0
    :try_end_1b
    .catchall {:try_start_17 .. :try_end_1b} :catchall_4b7

    const/4 v15, 0x1

    if-nez v0, :cond_2b

    .line 1677
    :try_start_1e
    invoke-static {}, Lcom/uc/crashsdk/g;->a()V

    .line 1678
    invoke-static {v15}, Lcom/uc/crashsdk/e;->a(Z)V

    goto :goto_2b

    :catchall_25
    move-exception v0

    const/4 v14, 0x0

    const/16 v18, 0x0

    goto/16 :goto_4bc

    :cond_2b
    :goto_2b
    cmp-long v16, v3, v12

    if-nez v16, :cond_36

    .line 1683
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V
    :try_end_34
    .catchall {:try_start_1e .. :try_end_34} :catchall_25

    move-object v12, v0

    goto :goto_37

    :cond_36
    const/4 v12, 0x0

    .line 1685
    :goto_37
    :try_start_37
    new-instance v13, Lcom/uc/crashsdk/e$a;

    invoke-direct {v13, v3, v4, v12}, Lcom/uc/crashsdk/e$a;-><init>(JLjava/io/OutputStream;)V
    :try_end_3c
    .catchall {:try_start_37 .. :try_end_3c} :catchall_4b1

    .line 1688
    :try_start_3c
    sget-boolean v0, Lcom/uc/crashsdk/b;->d:Z

    if-eqz v0, :cond_4a

    const/16 v0, 0x7e

    .line 1689
    invoke-static {v0, v2}, Lcom/uc/crashsdk/JNIBridge;->set(ILjava/lang/String;)J
    :try_end_45
    .catchall {:try_start_3c .. :try_end_45} :catchall_46

    goto :goto_4a

    :catchall_46
    move-exception v0

    .line 1691
    :try_start_47
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    .line 1696
    :cond_4a
    :goto_4a
    invoke-static {}, Lcom/uc/crashsdk/e;->S()Ljava/lang/String;

    move-result-object v0

    invoke-static {v13, v2, v0}, Lcom/uc/crashsdk/e;->b(Ljava/io/OutputStream;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_51
    .catchall {:try_start_47 .. :try_end_51} :catchall_4ac

    if-eqz p4, :cond_5d

    .line 1700
    :try_start_53
    invoke-virtual {v13}, Lcom/uc/crashsdk/e$a;->flush()V
    :try_end_56
    .catchall {:try_start_53 .. :try_end_56} :catchall_57

    goto :goto_5d

    :catchall_57
    move-exception v0

    move-object/from16 v17, v0

    .line 1701
    :try_start_5a
    invoke-static/range {v17 .. v17}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V
    :try_end_5d
    .catchall {:try_start_5a .. :try_end_5d} :catchall_4ac

    .line 1707
    :cond_5d
    :goto_5d
    :try_start_5d
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v14, "Process Name: \'"

    invoke-direct {v0, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/uc/crashsdk/e;->h()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v13, v0}, Ljava/io/OutputStream;->write([B)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v14, "Thread Name: \'"

    invoke-direct {v0, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v13, v0}, Ljava/io/OutputStream;->write([B)V
    :try_end_9d
    .catchall {:try_start_5d .. :try_end_9d} :catchall_9e

    goto :goto_a2

    :catchall_9e
    move-exception v0

    :try_start_9f
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V
    :try_end_a2
    .catchall {:try_start_9f .. :try_end_a2} :catchall_4ac

    :goto_a2
    :try_start_a2
    const-string v0, "Back traces starts.\n"

    .line 1711
    invoke-virtual {v0, v8}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v13, v0}, Lcom/uc/crashsdk/e$a;->write([B)V
    :try_end_ab
    .catchall {:try_start_a2 .. :try_end_ab} :catchall_f9

    .line 1712
    :try_start_ab
    const-class v0, Ljava/lang/Throwable;

    const-string v6, "detailMessage"

    invoke-virtual {v0, v6}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, v15}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    if-eqz v6, :cond_ce

    check-cast v6, Ljava/lang/String;

    const-string v14, "\n\t"

    const-string v15, "\n->  "

    invoke-virtual {v6, v14, v15}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v1, v6}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_c9
    .catchall {:try_start_ab .. :try_end_c9} :catchall_ca

    goto :goto_ce

    :catchall_ca
    move-exception v0

    :try_start_cb
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    .line 1716
    :cond_ce
    :goto_ce
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_fd

    .line 1717
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Throwable;->getLocalizedMessage()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_fd

    .line 1718
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v14, "Message: "

    invoke-direct {v6, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v13, v0}, Lcom/uc/crashsdk/e$a;->write([B)V
    :try_end_f8
    .catchall {:try_start_cb .. :try_end_f8} :catchall_f9

    goto :goto_fd

    :catchall_f9
    move-exception v0

    .line 1720
    :try_start_fa
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V
    :try_end_fd
    .catchall {:try_start_fa .. :try_end_fd} :catchall_4ac

    .line 1724
    :cond_fd
    :goto_fd
    :try_start_fd
    new-instance v0, Ljava/io/PrintStream;

    invoke-direct {v0, v13}, Ljava/io/PrintStream;-><init>(Ljava/io/OutputStream;)V

    .line 1725
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintStream;)V
    :try_end_105
    .catchall {:try_start_fd .. :try_end_105} :catchall_106

    goto :goto_10a

    :catchall_106
    move-exception v0

    .line 1726
    :try_start_107
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V
    :try_end_10a
    .catchall {:try_start_107 .. :try_end_10a} :catchall_4ac

    :goto_10a
    :try_start_10a
    const-string v0, "Back traces ends.\n"

    .line 1730
    invoke-virtual {v0, v8}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v13, v0}, Lcom/uc/crashsdk/e$a;->write([B)V
    :try_end_113
    .catchall {:try_start_10a .. :try_end_113} :catchall_114

    goto :goto_118

    :catchall_114
    move-exception v0

    .line 1731
    :try_start_115
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    .line 1734
    :goto_118
    invoke-static {v13}, Lcom/uc/crashsdk/e;->a(Ljava/io/OutputStream;)V
    :try_end_11b
    .catchall {:try_start_115 .. :try_end_11b} :catchall_4ac

    .line 1737
    :try_start_11b
    invoke-virtual {v13}, Lcom/uc/crashsdk/e$a;->flush()V
    :try_end_11e
    .catchall {:try_start_11b .. :try_end_11e} :catchall_11f

    goto :goto_124

    :catchall_11f
    move-exception v0

    move-object v1, v0

    .line 1738
    :try_start_121
    invoke-static {v1}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V
    :try_end_124
    .catchall {:try_start_121 .. :try_end_124} :catchall_4ac

    .line 1744
    :goto_124
    :try_start_124
    invoke-static {v13, v8, v7}, Lcom/uc/crashsdk/a;->a(Ljava/io/OutputStream;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_127
    .catchall {:try_start_124 .. :try_end_127} :catchall_128

    goto :goto_12d

    :catchall_128
    move-exception v0

    move-object v1, v0

    .line 1745
    :try_start_12a
    invoke-static {v1}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V
    :try_end_12d
    .catchall {:try_start_12a .. :try_end_12d} :catchall_4ac

    :goto_12d
    if-eqz p4, :cond_138

    .line 1751
    :try_start_12f
    invoke-virtual {v13}, Lcom/uc/crashsdk/e$a;->flush()V
    :try_end_132
    .catchall {:try_start_12f .. :try_end_132} :catchall_133

    goto :goto_138

    :catchall_133
    move-exception v0

    move-object v1, v0

    .line 1752
    :try_start_135
    invoke-static {v1}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V
    :try_end_138
    .catchall {:try_start_135 .. :try_end_138} :catchall_4ac

    :cond_138
    :goto_138
    const/16 v1, 0x2800

    :try_start_13a
    const-string v0, "/proc/meminfo"

    const-string v6, "meminfo:\n"

    .line 1758
    invoke-virtual {v6, v8}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v6

    invoke-virtual {v13, v6}, Ljava/io/OutputStream;->write([B)V

    invoke-static {v13, v0, v1}, Lcom/uc/crashsdk/e;->b(Ljava/io/OutputStream;Ljava/lang/String;I)I
    :try_end_148
    .catchall {:try_start_13a .. :try_end_148} :catchall_149

    goto :goto_14d

    :catchall_149
    move-exception v0

    :try_start_14a
    invoke-static {v0, v13}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Throwable;Ljava/io/OutputStream;)V
    :try_end_14d
    .catchall {:try_start_14a .. :try_end_14d} :catchall_4ac

    :goto_14d
    const/4 v6, 0x0

    :try_start_14e
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v14, "/proc/%d/status"

    const/4 v15, 0x1

    new-array v1, v15, [Ljava/lang/Object;

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v15

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    aput-object v15, v1, v6

    invoke-static {v0, v14, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "status:\n"

    invoke-virtual {v1, v8}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    invoke-virtual {v13, v1}, Ljava/io/OutputStream;->write([B)V

    const/16 v1, 0x2800

    invoke-static {v13, v0, v1}, Lcom/uc/crashsdk/e;->b(Ljava/io/OutputStream;Ljava/lang/String;I)I
    :try_end_172
    .catchall {:try_start_14e .. :try_end_172} :catchall_173

    goto :goto_177

    :catchall_173
    move-exception v0

    :try_start_174
    invoke-static {v0, v13}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Throwable;Ljava/io/OutputStream;)V
    :try_end_177
    .catchall {:try_start_174 .. :try_end_177} :catchall_4ac

    :goto_177
    :try_start_177
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/uc/crashsdk/e;->g()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v13, v0}, Ljava/io/OutputStream;->write([B)V
    :try_end_18f
    .catchall {:try_start_177 .. :try_end_18f} :catchall_190

    goto :goto_194

    :catchall_190
    move-exception v0

    :try_start_191
    invoke-static {v0, v13}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Throwable;Ljava/io/OutputStream;)V

    :goto_194
    invoke-static {v13}, Lcom/uc/crashsdk/e;->a(Ljava/io/OutputStream;)V

    .line 1761
    invoke-static {v13}, Lcom/uc/crashsdk/e;->f(Ljava/io/OutputStream;)V
    :try_end_19a
    .catchall {:try_start_191 .. :try_end_19a} :catchall_4ac

    const/4 v1, 0x0

    .line 1764
    :try_start_19b
    invoke-static {v13, v8, v1}, Lcom/uc/crashsdk/a;->a(Ljava/io/OutputStream;Ljava/lang/String;Ljava/util/ArrayList;)V
    :try_end_19e
    .catchall {:try_start_19b .. :try_end_19e} :catchall_19f

    goto :goto_1a4

    :catchall_19f
    move-exception v0

    move-object v1, v0

    :try_start_1a1
    invoke-static {v1, v13}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Throwable;Ljava/io/OutputStream;)V

    :goto_1a4
    sget-boolean v0, Lcom/uc/crashsdk/e;->ag:Z

    if-eqz v0, :cond_1bf

    sput-boolean v6, Lcom/uc/crashsdk/e;->h:Z
    :try_end_1aa
    .catchall {:try_start_1a1 .. :try_end_1aa} :catchall_4ac

    :try_start_1aa
    const-string v0, "JAVADUMPFILES"

    invoke-static {v0}, Lcom/uc/crashsdk/e;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v13, v0}, Ljava/io/OutputStream;->write([B)V
    :try_end_1b7
    .catchall {:try_start_1aa .. :try_end_1b7} :catchall_1b8

    goto :goto_1bc

    :catchall_1b8
    move-exception v0

    :try_start_1b9
    invoke-static {v0, v13}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Throwable;Ljava/io/OutputStream;)V

    :goto_1bc
    const/4 v1, 0x1

    sput-boolean v1, Lcom/uc/crashsdk/e;->h:Z
    :try_end_1bf
    .catchall {:try_start_1b9 .. :try_end_1bf} :catchall_4ac

    .line 1767
    :cond_1bf
    :try_start_1bf
    invoke-virtual {v13}, Lcom/uc/crashsdk/e$a;->flush()V
    :try_end_1c2
    .catchall {:try_start_1bf .. :try_end_1c2} :catchall_1c3

    goto :goto_1c8

    :catchall_1c3
    move-exception v0

    move-object v1, v0

    .line 1768
    :try_start_1c5
    invoke-static {v1}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    .line 1773
    :goto_1c8
    invoke-static {v13}, Lcom/uc/crashsdk/e;->b(Ljava/io/OutputStream;)V
    :try_end_1cb
    .catchall {:try_start_1c5 .. :try_end_1cb} :catchall_4ac

    .line 1776
    :try_start_1cb
    invoke-virtual {v13}, Lcom/uc/crashsdk/e$a;->flush()V
    :try_end_1ce
    .catchall {:try_start_1cb .. :try_end_1ce} :catchall_1cf

    goto :goto_1d4

    :catchall_1cf
    move-exception v0

    move-object v1, v0

    .line 1777
    :try_start_1d1
    invoke-static {v1}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V
    :try_end_1d4
    .catchall {:try_start_1d1 .. :try_end_1d4} :catchall_4ac

    :goto_1d4
    :try_start_1d4
    const-string v0, "battery info:\n"

    .line 1782
    invoke-virtual {v0, v8}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v13, v0}, Ljava/io/OutputStream;->write([B)V
    :try_end_1dd
    .catchall {:try_start_1d4 .. :try_end_1dd} :catchall_1de

    goto :goto_1e2

    :catchall_1de
    move-exception v0

    :try_start_1df
    invoke-static {v0, v13}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Throwable;Ljava/io/OutputStream;)V
    :try_end_1e2
    .catchall {:try_start_1df .. :try_end_1e2} :catchall_4ac

    :goto_1e2
    :try_start_1e2
    sget-boolean v0, Lcom/uc/crashsdk/e;->ag:Z

    if-eqz v0, :cond_1f9

    sput-boolean v6, Lcom/uc/crashsdk/e;->h:Z

    const-string v0, "BATTERYINFO"

    invoke-static {v0}, Lcom/uc/crashsdk/e;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v13, v0}, Ljava/io/OutputStream;->write([B)V

    const/4 v1, 0x1

    sput-boolean v1, Lcom/uc/crashsdk/e;->h:Z

    goto :goto_20f

    :cond_1f9
    invoke-static {}, Lcom/uc/crashsdk/e;->Y()Ljava/lang/StringBuilder;

    move-result-object v0

    if-eqz v0, :cond_20f

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v13, v0}, Ljava/io/OutputStream;->write([B)V
    :try_end_20a
    .catchall {:try_start_1e2 .. :try_end_20a} :catchall_20b

    goto :goto_20f

    :catchall_20b
    move-exception v0

    :try_start_20c
    invoke-static {v0, v13}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Throwable;Ljava/io/OutputStream;)V

    :cond_20f
    :goto_20f
    invoke-static {v13}, Lcom/uc/crashsdk/e;->a(Ljava/io/OutputStream;)V
    :try_end_212
    .catchall {:try_start_20c .. :try_end_212} :catchall_4ac

    :try_start_212
    const-string v0, "disk info:\n"

    .line 1785
    invoke-virtual {v0, v8}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v13, v0}, Ljava/io/OutputStream;->write([B)V
    :try_end_21b
    .catchall {:try_start_212 .. :try_end_21b} :catchall_21c

    goto :goto_220

    :catchall_21c
    move-exception v0

    :try_start_21d
    invoke-static {v0, v13}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Throwable;Ljava/io/OutputStream;)V

    :goto_220
    sget-boolean v0, Lcom/uc/crashsdk/e;->ag:Z

    if-eqz v0, :cond_246

    sput-boolean v6, Lcom/uc/crashsdk/e;->h:Z
    :try_end_226
    .catchall {:try_start_21d .. :try_end_226} :catchall_4ac

    :try_start_226
    const-string v0, "FSSTAT"

    invoke-static {v0}, Lcom/uc/crashsdk/e;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v13, v0}, Ljava/io/OutputStream;->write([B)V
    :try_end_233
    .catchall {:try_start_226 .. :try_end_233} :catchall_234

    goto :goto_238

    :catchall_234
    move-exception v0

    :try_start_235
    invoke-static {v0, v13}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Throwable;Ljava/io/OutputStream;)V

    :goto_238
    const/4 v1, 0x1

    sput-boolean v1, Lcom/uc/crashsdk/e;->h:Z
    :try_end_23b
    .catchall {:try_start_235 .. :try_end_23b} :catchall_4ac

    :catchall_23b
    :cond_23b
    :goto_23b
    move-object/from16 v21, v5

    move-object/from16 v19, v7

    move-object/from16 v20, v9

    move-object v4, v10

    move-object/from16 v18, v12

    goto/16 :goto_368

    :cond_246
    :try_start_246
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    new-instance v1, Ljava/io/File;

    invoke-static {}, Lcom/uc/crashsdk/a/g;->b()Ljava/lang/String;

    move-result-object v11

    invoke-direct {v1, v11}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Lcom/uc/crashsdk/e;->a(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_23b

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_23b

    const-string v11, "/storage/emulated"

    invoke-virtual {v1, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_26d

    goto :goto_23b

    :cond_26d
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_270
    .catchall {:try_start_246 .. :try_end_270} :catchall_35b

    :try_start_270
    new-instance v0, Landroid/os/StatFs;

    invoke-direct {v0, v1}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V
    :try_end_275
    .catchall {:try_start_270 .. :try_end_275} :catchall_23b

    :try_start_275
    const-string v11, "getBlockCountLong"

    const-string v14, "getBlockCount"

    invoke-static {v0, v11, v14}, Lcom/uc/crashsdk/e;->a(Landroid/os/StatFs;Ljava/lang/String;Ljava/lang/String;)J

    move-result-wide v14

    const-string v11, "getBlockSizeLong"

    const-string v6, "getBlockSize"

    invoke-static {v0, v11, v6}, Lcom/uc/crashsdk/e;->a(Landroid/os/StatFs;Ljava/lang/String;Ljava/lang/String;)J

    move-result-wide v2

    const-wide/16 v18, 0x400

    div-long v18, v14, v18

    mul-long v18, v18, v2

    const-wide/16 v20, 0x2800

    cmp-long v4, v18, v20

    if-ltz v4, :cond_23b

    const-string v4, "getAvailableBlocksLong"

    const-string v6, "getAvailableBlocks"
    :try_end_295
    .catchall {:try_start_275 .. :try_end_295} :catchall_35b

    move-object/from16 v18, v12

    :try_start_297
    invoke-static {v0, v4, v6}, Lcom/uc/crashsdk/e;->a(Landroid/os/StatFs;Ljava/lang/String;Ljava/lang/String;)J

    move-result-wide v11

    const-string v4, "getFreeBlocksLong"

    const-string v6, "getFreeBlocks"
    :try_end_29f
    .catchall {:try_start_297 .. :try_end_29f} :catchall_352

    move-object/from16 v19, v7

    :try_start_2a1
    invoke-static {v0, v4, v6}, Lcom/uc/crashsdk/e;->a(Landroid/os/StatFs;Ljava/lang/String;Ljava/lang/String;)J

    move-result-wide v6
    :try_end_2a5
    .catchall {:try_start_2a1 .. :try_end_2a5} :catchall_34e

    :try_start_2a5
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v4, "%s:\n"
    :try_end_2a9
    .catchall {:try_start_2a5 .. :try_end_2a9} :catchall_342

    move-object/from16 v21, v5

    move-object/from16 v20, v9

    const/4 v9, 0x1

    :try_start_2ae
    new-array v5, v9, [Ljava/lang/Object;

    const/4 v9, 0x0

    aput-object v1, v5, v9

    invoke-static {v0, v4, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v13, v0}, Ljava/io/OutputStream;->write([B)V

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v1, "  total:      %d kB\n"

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/Object;
    :try_end_2c5
    .catchall {:try_start_2ae .. :try_end_2c5} :catchall_340

    long-to-double v14, v14

    const-wide/high16 v22, 0x3ff0000000000000L    # 1.0

    mul-double v14, v14, v22

    move-object v4, v10

    long-to-double v9, v2

    mul-double/2addr v14, v9

    const-wide/high16 v24, 0x4090000000000000L    # 1024.0

    div-double v14, v14, v24

    double-to-long v14, v14

    :try_start_2d2
    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    const/4 v15, 0x0

    aput-object v14, v5, v15

    invoke-static {v0, v1, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v13, v0}, Ljava/io/OutputStream;->write([B)V

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v1, "  available:  %d kB\n"

    const/4 v5, 0x1

    new-array v14, v5, [Ljava/lang/Object;

    long-to-double v11, v11

    mul-double v11, v11, v22

    mul-double/2addr v11, v9

    div-double v11, v11, v24

    double-to-long v11, v11

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    const/4 v11, 0x0

    aput-object v5, v14, v11

    invoke-static {v0, v1, v14}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v13, v0}, Ljava/io/OutputStream;->write([B)V

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v1, "  free:       %d kB\n"

    const/4 v5, 0x1

    new-array v11, v5, [Ljava/lang/Object;

    long-to-double v5, v6

    mul-double v5, v5, v22

    mul-double/2addr v5, v9

    div-double v5, v5, v24

    double-to-long v5, v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    const/4 v6, 0x0

    aput-object v5, v11, v6

    invoke-static {v0, v1, v11}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v13, v0}, Ljava/io/OutputStream;->write([B)V

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v1, "  block size: %d B\n\n"

    const/4 v5, 0x1

    new-array v6, v5, [Ljava/lang/Object;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v6, v3

    invoke-static {v0, v1, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v13, v0}, Ljava/io/OutputStream;->write([B)V
    :try_end_33d
    .catchall {:try_start_2d2 .. :try_end_33d} :catchall_33e

    goto :goto_368

    :catchall_33e
    move-exception v0

    goto :goto_348

    :catchall_340
    move-exception v0

    goto :goto_347

    :catchall_342
    move-exception v0

    move-object/from16 v21, v5

    move-object/from16 v20, v9

    :goto_347
    move-object v4, v10

    :goto_348
    :try_start_348
    invoke-static {v0, v13}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Throwable;Ljava/io/OutputStream;)V
    :try_end_34b
    .catchall {:try_start_348 .. :try_end_34b} :catchall_34c

    goto :goto_368

    :catchall_34c
    move-exception v0

    goto :goto_365

    :catchall_34e
    move-exception v0

    move-object/from16 v21, v5

    goto :goto_357

    :catchall_352
    move-exception v0

    move-object/from16 v21, v5

    move-object/from16 v19, v7

    :goto_357
    move-object/from16 v20, v9

    move-object v4, v10

    goto :goto_365

    :catchall_35b
    move-exception v0

    move-object/from16 v21, v5

    move-object/from16 v19, v7

    move-object/from16 v20, v9

    move-object v4, v10

    move-object/from16 v18, v12

    :goto_365
    :try_start_365
    invoke-static {v0, v13}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Throwable;Ljava/io/OutputStream;)V

    :goto_368
    invoke-static {v13}, Lcom/uc/crashsdk/e;->a(Ljava/io/OutputStream;)V
    :try_end_36b
    .catchall {:try_start_365 .. :try_end_36b} :catchall_4aa

    :try_start_36b
    const-string v0, "device status:\n"

    .line 1788
    invoke-virtual {v0, v8}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v13, v0}, Ljava/io/OutputStream;->write([B)V
    :try_end_374
    .catchall {:try_start_36b .. :try_end_374} :catchall_375

    goto :goto_379

    :catchall_375
    move-exception v0

    :try_start_376
    invoke-static {v0, v13}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Throwable;Ljava/io/OutputStream;)V

    :goto_379
    sget-boolean v0, Lcom/uc/crashsdk/e;->ag:Z
    :try_end_37b
    .catchall {:try_start_376 .. :try_end_37b} :catchall_4aa

    if-eqz v0, :cond_398

    const/4 v1, 0x0

    :try_start_37e
    sput-boolean v1, Lcom/uc/crashsdk/e;->h:Z

    const-string v0, "DEVICESTATUS"

    invoke-static {v0}, Lcom/uc/crashsdk/e;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v13, v0}, Ljava/io/OutputStream;->write([B)V

    const/4 v1, 0x1

    sput-boolean v1, Lcom/uc/crashsdk/e;->h:Z
    :try_end_390
    .catchall {:try_start_37e .. :try_end_390} :catchall_392

    goto/16 :goto_432

    :catchall_392
    move-exception v0

    :goto_393
    :try_start_393
    invoke-static {v0, v13}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Throwable;Ljava/io/OutputStream;)V
    :try_end_396
    .catchall {:try_start_393 .. :try_end_396} :catchall_4aa

    goto/16 :goto_432

    :cond_398
    :try_start_398
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v1, "has root: %s\n"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    invoke-static {}, Lcom/uc/crashsdk/a/g;->e()Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const/4 v5, 0x0

    aput-object v2, v3, v5

    invoke-static {v0, v1, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v13, v0}, Ljava/io/OutputStream;->write([B)V

    const-string v0, ""

    sget-object v1, Landroid/os/Build;->TAGS:Ljava/lang/String;

    if-eqz v1, :cond_3bd

    sget-object v0, Landroid/os/Build;->TAGS:Ljava/lang/String;

    :cond_3bd
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/uc/crashsdk/a/g;->f()Z

    move-result v0

    if-eqz v0, :cond_3d0

    const-string v0, " (default root)"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_3d0
    move-object/from16 v2, v21

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v13, v0}, Ljava/io/OutputStream;->write([B)V

    invoke-static {}, Lcom/uc/crashsdk/a/g;->h()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->b(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_432

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string/jumbo v2, "su binary: %s\n"

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v4, v3

    invoke-static {v1, v2, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v13, v0}, Ljava/io/OutputStream;->write([B)V

    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v1, v20

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/uc/crashsdk/a/g;->g()Z

    move-result v1

    if-eqz v1, :cond_414

    const-string/jumbo v1, "valid ("

    :goto_410
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_417

    :cond_414
    const-string v1, "invalid ("

    goto :goto_410

    :goto_417
    invoke-static {}, Lcom/uc/crashsdk/a/g;->i()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v13, v0}, Ljava/io/OutputStream;->write([B)V
    :try_end_42e
    .catchall {:try_start_398 .. :try_end_42e} :catchall_42f

    goto :goto_432

    :catchall_42f
    move-exception v0

    goto/16 :goto_393

    :cond_432
    :goto_432
    :try_start_432
    invoke-static {v13}, Lcom/uc/crashsdk/e;->a(Ljava/io/OutputStream;)V

    .line 1791
    invoke-static {v13}, Lcom/uc/crashsdk/e;->c(Ljava/io/OutputStream;)V

    .line 1794
    invoke-static {v13}, Lcom/uc/crashsdk/e;->d(Ljava/io/OutputStream;)V
    :try_end_43b
    .catchall {:try_start_432 .. :try_end_43b} :catchall_4aa

    move-object/from16 v1, v19

    const/4 v2, 0x0

    .line 1797
    :try_start_43e
    invoke-static {v13, v8, v1, v2}, Lcom/uc/crashsdk/a;->b(Ljava/io/OutputStream;Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;)V
    :try_end_441
    .catchall {:try_start_43e .. :try_end_441} :catchall_442

    goto :goto_447

    :catchall_442
    move-exception v0

    move-object v2, v0

    :try_start_444
    invoke-static {v2, v13}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Throwable;Ljava/io/OutputStream;)V

    :goto_447
    sget-boolean v0, Lcom/uc/crashsdk/e;->ag:Z

    if-eqz v0, :cond_463

    const/4 v2, 0x0

    sput-boolean v2, Lcom/uc/crashsdk/e;->h:Z
    :try_end_44e
    .catchall {:try_start_444 .. :try_end_44e} :catchall_4aa

    :try_start_44e
    const-string v0, "JAVACACHEDINFOS"

    invoke-static {v0}, Lcom/uc/crashsdk/e;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v13, v0}, Ljava/io/OutputStream;->write([B)V
    :try_end_45b
    .catchall {:try_start_44e .. :try_end_45b} :catchall_45c

    goto :goto_460

    :catchall_45c
    move-exception v0

    :try_start_45d
    invoke-static {v0, v13}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Throwable;Ljava/io/OutputStream;)V

    :goto_460
    const/4 v2, 0x1

    sput-boolean v2, Lcom/uc/crashsdk/e;->h:Z
    :try_end_463
    .catchall {:try_start_45d .. :try_end_463} :catchall_4aa

    .line 1800
    :cond_463
    :try_start_463
    invoke-virtual {v13}, Lcom/uc/crashsdk/e$a;->flush()V
    :try_end_466
    .catchall {:try_start_463 .. :try_end_466} :catchall_467

    goto :goto_46c

    :catchall_467
    move-exception v0

    move-object v2, v0

    .line 1801
    :try_start_469
    invoke-static {v2}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V
    :try_end_46c
    .catchall {:try_start_469 .. :try_end_46c} :catchall_4aa

    :goto_46c
    const/4 v2, 0x0

    .line 1806
    :try_start_46d
    invoke-static {v13, v8, v1, v2}, Lcom/uc/crashsdk/a;->a(Ljava/io/OutputStream;Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;)V
    :try_end_470
    .catchall {:try_start_46d .. :try_end_470} :catchall_471

    goto :goto_476

    :catchall_471
    move-exception v0

    move-object v1, v0

    :try_start_473
    invoke-static {v1, v13}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Throwable;Ljava/io/OutputStream;)V

    :goto_476
    sget-boolean v0, Lcom/uc/crashsdk/e;->ag:Z

    if-eqz v0, :cond_492

    const/4 v1, 0x0

    sput-boolean v1, Lcom/uc/crashsdk/e;->h:Z
    :try_end_47d
    .catchall {:try_start_473 .. :try_end_47d} :catchall_4aa

    :try_start_47d
    const-string v0, "JAVACALLBACKINFOS"

    invoke-static {v0}, Lcom/uc/crashsdk/e;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v13, v0}, Ljava/io/OutputStream;->write([B)V
    :try_end_48a
    .catchall {:try_start_47d .. :try_end_48a} :catchall_48b

    goto :goto_48f

    :catchall_48b
    move-exception v0

    :try_start_48c
    invoke-static {v0, v13}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Throwable;Ljava/io/OutputStream;)V

    :goto_48f
    const/4 v1, 0x1

    sput-boolean v1, Lcom/uc/crashsdk/e;->h:Z

    .line 1809
    :cond_492
    invoke-virtual {v13}, Lcom/uc/crashsdk/e$a;->a()V

    .line 1810
    invoke-static {v13}, Lcom/uc/crashsdk/e;->a(Lcom/uc/crashsdk/e$a;)V
    :try_end_498
    .catchall {:try_start_48c .. :try_end_498} :catchall_4aa

    .line 1813
    :try_start_498
    invoke-virtual {v13}, Lcom/uc/crashsdk/e$a;->flush()V
    :try_end_49b
    .catchall {:try_start_498 .. :try_end_49b} :catchall_49c

    goto :goto_4a1

    :catchall_49c
    move-exception v0

    move-object v1, v0

    .line 1814
    :try_start_49e
    invoke-static {v1}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V
    :try_end_4a1
    .catchall {:try_start_49e .. :try_end_4a1} :catchall_4aa

    :goto_4a1
    if-eqz v16, :cond_4a6

    .line 1821
    invoke-static {v13}, Lcom/uc/crashsdk/e;->b(Lcom/uc/crashsdk/e$a;)V

    .line 1823
    :cond_4a6
    invoke-static {v13}, Lcom/uc/crashsdk/a/g;->a(Ljava/io/Closeable;)V

    goto :goto_4cb

    :catchall_4aa
    move-exception v0

    goto :goto_4af

    :catchall_4ac
    move-exception v0

    move-object/from16 v18, v12

    :goto_4af
    move-object v14, v13

    goto :goto_4bc

    :catchall_4b1
    move-exception v0

    move-object/from16 v18, v12

    const/4 v2, 0x0

    move-object v14, v2

    goto :goto_4bc

    :catchall_4b7
    move-exception v0

    const/4 v2, 0x0

    move-object v14, v2

    move-object/from16 v18, v14

    .line 1817
    :goto_4bc
    :try_start_4bc
    invoke-static {v0, v14}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Throwable;Ljava/io/OutputStream;)V
    :try_end_4bf
    .catchall {:try_start_4bc .. :try_end_4bf} :catchall_4ef

    const-wide/16 v1, 0x0

    cmp-long v0, p2, v1

    if-eqz v0, :cond_4c8

    .line 1821
    invoke-static {v14}, Lcom/uc/crashsdk/e;->b(Lcom/uc/crashsdk/e$a;)V

    .line 1823
    :cond_4c8
    invoke-static {v14}, Lcom/uc/crashsdk/a/g;->a(Ljava/io/Closeable;)V

    .line 1824
    :goto_4cb
    invoke-static/range {v18 .. v18}, Lcom/uc/crashsdk/a/g;->a(Ljava/io/Closeable;)V

    .line 1827
    sget-boolean v0, Lcom/uc/crashsdk/e;->ag:Z

    if-nez v0, :cond_4d5

    .line 1829
    invoke-static/range {p1 .. p1}, Lcom/uc/crashsdk/e;->r(Ljava/lang/String;)V

    .line 1834
    :cond_4d5
    :try_start_4d5
    sget-boolean v0, Lcom/uc/crashsdk/e;->ag:Z

    if-nez v0, :cond_4e2

    .line 1836
    invoke-static/range {p1 .. p1}, Lcom/uc/crashsdk/e;->m(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1837
    invoke-static {v0}, Lcom/uc/crashsdk/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_4e4

    :cond_4e2
    move-object/from16 v0, p1

    :goto_4e4
    const-string v1, "java"

    .line 1841
    invoke-static {v0, v1}, Lcom/uc/crashsdk/e;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4e9
    .catchall {:try_start_4d5 .. :try_end_4e9} :catchall_4ea

    goto :goto_4ee

    :catchall_4ea
    move-exception v0

    .line 1842
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    :goto_4ee
    return-object p1

    :catchall_4ef
    move-exception v0

    move-object v1, v0

    const-wide/16 v2, 0x0

    cmp-long v0, p2, v2

    if-eqz v0, :cond_4fa

    .line 1821
    invoke-static {v14}, Lcom/uc/crashsdk/e;->b(Lcom/uc/crashsdk/e$a;)V

    .line 1823
    :cond_4fa
    invoke-static {v14}, Lcom/uc/crashsdk/a/g;->a(Ljava/io/Closeable;)V

    .line 1824
    invoke-static/range {v18 .. v18}, Lcom/uc/crashsdk/a/g;->a(Ljava/io/Closeable;)V

    throw v1
.end method

.method private static a(Ljava/util/Date;)Ljava/lang/String;
    .registers 5

    .line 3300
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const/4 v1, 0x6

    new-array v1, v1, [Ljava/lang/Object;

    .line 3301
    invoke-virtual {p0}, Ljava/util/Date;->getYear()I

    move-result v2

    add-int/lit16 v2, v2, 0x76c

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-virtual {p0}, Ljava/util/Date;->getMonth()I

    move-result v2

    const/4 v3, 0x1

    add-int/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v3

    invoke-virtual {p0}, Ljava/util/Date;->getDate()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x2

    aput-object v2, v1, v3

    .line 3302
    invoke-virtual {p0}, Ljava/util/Date;->getHours()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x3

    aput-object v2, v1, v3

    invoke-virtual {p0}, Ljava/util/Date;->getMinutes()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x4

    aput-object v2, v1, v3

    invoke-virtual {p0}, Ljava/util/Date;->getSeconds()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const/4 v2, 0x5

    aput-object p0, v1, v2

    const-string p0, "%d%02d%02d%02d%02d%02d"

    .line 3300
    invoke-static {v0, p0, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static a([Ljava/lang/StackTraceElement;Ljava/lang/String;)Ljava/lang/StringBuilder;
    .registers 11

    .line 4492
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    if-eqz p0, :cond_44

    .line 4494
    array-length v2, p0

    if-lez v2, :cond_44

    const/4 v2, 0x1

    if-nez p1, :cond_10

    move v3, v2

    goto :goto_11

    :cond_10
    move v3, v1

    .line 4496
    :goto_11
    array-length v4, p0

    move v5, v1

    move v6, v5

    :goto_14
    if-ge v5, v4, :cond_43

    aget-object v7, p0, v5

    add-int/lit8 v6, v6, 0x1

    const-string v8, "  at "

    .line 4498
    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4499
    invoke-virtual {v7}, Ljava/lang/StackTraceElement;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "\n"

    .line 4500
    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez v3, :cond_40

    .line 4502
    invoke-virtual {v7}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_40

    .line 4506
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    invoke-virtual {v0, v1, v3}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    move v6, v1

    move v3, v2

    :cond_40
    add-int/lit8 v5, v5, 0x1

    goto :goto_14

    :cond_43
    move v1, v6

    :cond_44
    if-nez v1, :cond_4b

    const-string p0, "  (no java stack)\n"

    .line 4511
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_4b
    return-object v0
.end method

.method public static a(I[Ljava/lang/Object;)V
    .registers 9

    const/16 v0, 0x1d

    const/4 v1, 0x0

    const/16 v2, 0xa

    const/4 v3, 0x0

    const/4 v4, 0x1

    packed-switch p0, :pswitch_data_220

    .line 451
    :pswitch_a
    sget-boolean p0, Lcom/uc/crashsdk/e;->a:Z

    if-eqz p0, :cond_21a

    return-void

    .line 441
    :pswitch_f
    sget-boolean p0, Lcom/uc/crashsdk/e;->a:Z

    if-nez p0, :cond_1c

    if-eqz p1, :cond_16

    goto :goto_1c

    :cond_16
    new-instance p0, Ljava/lang/AssertionError;

    invoke-direct {p0}, Ljava/lang/AssertionError;-><init>()V

    throw p0

    .line 442
    :cond_1c
    :goto_1c
    aget-object p0, p1, v3

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide p0

    .line 443
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v1

    cmp-long p0, v1, p0

    if-ltz p0, :cond_42

    invoke-static {}, Lcom/uc/crashsdk/a/h;->g()V

    const/16 p0, 0x64

    invoke-static {p0}, Lcom/uc/crashsdk/f;->a(I)V

    invoke-static {v4}, Lcom/uc/crashsdk/e;->d(Z)V

    invoke-static {v4}, Lcom/uc/crashsdk/f;->a(Z)I

    invoke-static {}, Lcom/uc/crashsdk/a/h;->b()V

    goto :goto_4b

    :cond_42
    invoke-static {}, Lcom/uc/crashsdk/a/h;->h()V

    invoke-static {}, Lcom/uc/crashsdk/a/h;->i()V

    invoke-static {}, Lcom/uc/crashsdk/a/h;->c()V

    :goto_4b
    invoke-static {v0}, Lcom/uc/crashsdk/e;->a(Ljava/util/Calendar;)V

    .line 447
    :pswitch_4e
    invoke-static {}, Lcom/uc/crashsdk/e;->W()V

    return-void

    .line 437
    :pswitch_52
    :try_start_52
    invoke-static {}, Lcom/uc/crashsdk/a/g;->a()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/uc/crashsdk/e;->d(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_5d

    return-void

    :cond_5d
    sget p0, Lcom/uc/crashsdk/e;->N:I

    add-int/2addr p0, v4

    sput p0, Lcom/uc/crashsdk/e;->N:I

    if-lt p0, v2, :cond_70

    sget-boolean p0, Lcom/uc/crashsdk/b;->d:Z

    if-eqz p0, :cond_6f

    const-string p0, "(get failed)"

    const/16 p1, 0x82

    invoke-static {p1, p0}, Lcom/uc/crashsdk/JNIBridge;->set(ILjava/lang/String;)J

    :cond_6f
    return-void

    :cond_70
    invoke-static {}, Lcom/uc/crashsdk/e;->X()V
    :try_end_73
    .catchall {:try_start_52 .. :try_end_73} :catchall_74

    return-void

    :catchall_74
    move-exception p0

    invoke-static {p0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    return-void

    :pswitch_79
    const/16 p0, 0x8

    .line 433
    invoke-static {p0}, Lcom/uc/crashsdk/JNIBridge;->cmd(I)J

    return-void

    .line 429
    :pswitch_7f
    sget-boolean p0, Lcom/uc/crashsdk/e;->R:Z

    if-nez p0, :cond_97

    invoke-static {}, Lcom/uc/crashsdk/b;->B()Z

    move-result p0

    if-eqz p0, :cond_97

    invoke-static {}, Lcom/uc/crashsdk/g;->M()Z

    move-result p0

    if-eqz p0, :cond_97

    invoke-static {}, Lcom/uc/crashsdk/a/g;->a()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/uc/crashsdk/e;->b(Landroid/content/Context;)V

    return-void

    :cond_97
    sget-boolean p0, Lcom/uc/crashsdk/e;->R:Z

    if-eqz p0, :cond_b7

    invoke-static {}, Lcom/uc/crashsdk/b;->B()Z

    move-result p0

    if-eqz p0, :cond_a7

    invoke-static {}, Lcom/uc/crashsdk/g;->M()Z

    move-result p0

    if-nez p0, :cond_b7

    :cond_a7
    invoke-static {}, Lcom/uc/crashsdk/a/g;->a()Landroid/content/Context;

    move-result-object p0

    :try_start_ab
    sget-object p1, Lcom/uc/crashsdk/e;->Q:Lcom/uc/crashsdk/e$c;

    invoke-virtual {p0, p1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    sput-boolean v3, Lcom/uc/crashsdk/e;->R:Z
    :try_end_b2
    .catchall {:try_start_ab .. :try_end_b2} :catchall_b3

    return-void

    :catchall_b3
    move-exception p0

    invoke-static {p0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    :cond_b7
    return-void

    .line 425
    :pswitch_b8
    sget-boolean p0, Lcom/uc/crashsdk/b;->d:Z

    if-eqz p0, :cond_d0

    const-string p0, "jni"

    invoke-static {p0}, Lcom/uc/crashsdk/e;->d(Ljava/lang/String;)Z

    move-result p0

    const/16 p1, 0x1c

    invoke-static {p1, p0}, Lcom/uc/crashsdk/JNIBridge;->set(IZ)J

    const-string p0, "anr"

    invoke-static {p0}, Lcom/uc/crashsdk/e;->d(Ljava/lang/String;)Z

    move-result p0

    invoke-static {v0, p0}, Lcom/uc/crashsdk/JNIBridge;->set(IZ)J

    :cond_d0
    return-void

    .line 421
    :pswitch_d1
    invoke-static {v3, v4}, Lcom/uc/crashsdk/e;->a(ZZ)Z

    return-void

    .line 414
    :pswitch_d5
    invoke-static {v3}, Lcom/uc/crashsdk/e;->d(Z)V

    return-void

    .line 413
    :pswitch_d9
    sget-object p0, Lcom/uc/crashsdk/e;->ab:Ljava/lang/Object;

    monitor-enter p0

    :try_start_dc
    sget-boolean p1, Lcom/uc/crashsdk/e;->ac:Z

    if-nez p1, :cond_110

    invoke-static {}, Lcom/uc/crashsdk/g;->Q()Z

    move-result p1

    if-eqz p1, :cond_110

    invoke-static {}, Lcom/uc/crashsdk/b;->z()Z

    move-result p1

    if-nez p1, :cond_ed

    goto :goto_110

    :cond_ed
    invoke-static {}, Lcom/uc/crashsdk/b;->s()Z

    invoke-static {}, Lcom/uc/crashsdk/a/h;->f()V

    invoke-static {}, Lcom/uc/crashsdk/f;->c()V

    invoke-static {}, Lcom/uc/crashsdk/b;->F()Z

    move-result p1

    if-eqz p1, :cond_ff

    invoke-static {}, Lcom/uc/crashsdk/e;->C()V

    :cond_ff
    invoke-static {}, Lcom/uc/crashsdk/g;->Q()Z

    move-result p1

    if-eqz p1, :cond_10c

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p1

    invoke-static {p1}, Lcom/uc/crashsdk/e;->a(Ljava/util/Calendar;)V

    :cond_10c
    sput-boolean v4, Lcom/uc/crashsdk/e;->ac:Z

    monitor-exit p0

    return-void

    :cond_110
    :goto_110
    monitor-exit p0

    return-void

    :catchall_112
    move-exception p1

    monitor-exit p0
    :try_end_114
    .catchall {:try_start_dc .. :try_end_114} :catchall_112

    throw p1

    .line 406
    :pswitch_115
    :try_start_115
    invoke-static {}, Lcom/uc/crashsdk/a;->d()V
    :try_end_118
    .catchall {:try_start_115 .. :try_end_118} :catchall_119

    return-void

    :catchall_119
    move-exception p0

    .line 407
    invoke-static {p0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    return-void

    .line 396
    :pswitch_11e
    sget-boolean p0, Lcom/uc/crashsdk/e;->a:Z

    if-nez p0, :cond_12b

    if-eqz p1, :cond_125

    goto :goto_12b

    :cond_125
    new-instance p0, Ljava/lang/AssertionError;

    invoke-direct {p0}, Ljava/lang/AssertionError;-><init>()V

    throw p0

    .line 397
    :cond_12b
    :goto_12b
    aget-object p0, p1, v3

    check-cast p0, Ljava/lang/String;

    .line 398
    aget-object v0, p1, v4

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    const/4 v1, 0x2

    .line 399
    aget-object p1, p1, v1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    .line 400
    invoke-static {p0, v0, p1}, Lcom/uc/crashsdk/e;->a(Ljava/lang/String;ZZ)V

    return-void

    .line 392
    :pswitch_144
    sput-boolean v3, Lcom/uc/crashsdk/e;->L:Z

    invoke-static {}, Lcom/uc/crashsdk/e;->Y()Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {}, Lcom/uc/crashsdk/b;->g()Ljava/lang/String;

    move-result-object p1

    if-eqz p0, :cond_15c

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/uc/crashsdk/a/g;->a(Ljava/io/File;Ljava/lang/String;)Z

    :cond_15c
    return-void

    .line 388
    :pswitch_15d
    invoke-static {}, Lcom/uc/crashsdk/e;->ab()V

    return-void

    .line 384
    :pswitch_161
    sget-object p0, Lcom/uc/crashsdk/e;->Y:Ljava/lang/Object;

    monitor-enter p0

    :try_start_164
    sget-object p1, Lcom/uc/crashsdk/e;->X:Ljava/lang/Runnable;

    if-nez p1, :cond_16a

    monitor-exit p0

    return-void

    :cond_16a
    sput-boolean v4, Lcom/uc/crashsdk/e;->W:Z

    monitor-exit p0
    :try_end_16d
    .catchall {:try_start_164 .. :try_end_16d} :catchall_1f5

    invoke-static {}, Lcom/uc/crashsdk/b;->q()Z

    move-result p1

    if-nez p1, :cond_1f4

    invoke-static {}, Lcom/uc/crashsdk/a/d;->e()Z

    move-result p1

    if-nez p1, :cond_183

    const-string p0, "DEBUG"

    invoke-static {}, Lcom/uc/crashsdk/a/d;->b()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/uc/crashsdk/a/a;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_183
    const-string/jumbo p1, "unexp"

    invoke-static {p1}, Lcom/uc/crashsdk/e;->d(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_195

    const-string p0, "DEBUG"

    const-string/jumbo p1, "unexp sample miss"

    invoke-static {p0, p1}, Lcom/uc/crashsdk/a/a;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_195
    invoke-static {}, Lcom/uc/crashsdk/g;->o()I

    move-result p1

    int-to-long v5, p1

    invoke-static {}, Lcom/uc/crashsdk/g;->p()I

    move-result p1

    invoke-static {v5, v6, p1}, Lcom/uc/crashsdk/JNIBridge;->nativeGenerateUnexpLog(JI)I

    move-result p1

    if-eqz p1, :cond_1ec

    const/16 v3, 0xb

    invoke-static {v3}, Lcom/uc/crashsdk/f;->a(I)V

    and-int/lit16 v3, p1, 0x1100

    if-eqz v3, :cond_1b7

    const/16 p1, 0x69

    sput p1, Lcom/uc/crashsdk/e;->Z:I

    const/16 p1, 0x1e

    :goto_1b3
    invoke-static {p1}, Lcom/uc/crashsdk/f;->a(I)V

    goto :goto_1e9

    :cond_1b7
    and-int/lit16 v3, p1, 0x2100

    if-eqz v3, :cond_1c2

    const/16 p1, 0x68

    sput p1, Lcom/uc/crashsdk/e;->Z:I

    const/16 p1, 0x1f

    goto :goto_1b3

    :cond_1c2
    and-int/lit16 v3, p1, 0x4100

    if-eqz v3, :cond_1cd

    const/16 p1, 0x6a

    sput p1, Lcom/uc/crashsdk/e;->Z:I

    const/16 p1, 0x20

    goto :goto_1b3

    :cond_1cd
    and-int/lit16 v3, p1, 0x500

    if-eqz v3, :cond_1d9

    const/16 p1, 0x67

    sput p1, Lcom/uc/crashsdk/e;->Z:I

    invoke-static {v2}, Lcom/uc/crashsdk/f;->a(I)V

    goto :goto_1e9

    :cond_1d9
    and-int/lit16 p1, p1, 0x900

    if-eqz p1, :cond_1e5

    const/16 p1, 0x6b

    sput p1, Lcom/uc/crashsdk/e;->Z:I

    invoke-static {v0}, Lcom/uc/crashsdk/f;->a(I)V

    goto :goto_1e9

    :cond_1e5
    const/16 p1, 0x66

    sput p1, Lcom/uc/crashsdk/e;->Z:I

    :goto_1e9
    invoke-static {v4}, Lcom/uc/crashsdk/e;->a(Z)V

    :cond_1ec
    monitor-enter p0

    :try_start_1ed
    sput-object v1, Lcom/uc/crashsdk/e;->X:Ljava/lang/Runnable;

    monitor-exit p0

    return-void

    :catchall_1f1
    move-exception p1

    monitor-exit p0
    :try_end_1f3
    .catchall {:try_start_1ed .. :try_end_1f3} :catchall_1f1

    throw p1

    :cond_1f4
    return-void

    :catchall_1f5
    move-exception p1

    :try_start_1f6
    monitor-exit p0
    :try_end_1f7
    .catchall {:try_start_1f6 .. :try_end_1f7} :catchall_1f5

    throw p1

    .line 380
    :pswitch_1f8
    invoke-static {}, Lcom/uc/crashsdk/b;->I()I

    move-result p0

    const/4 p1, 0x5

    if-ne p0, p1, :cond_201

    move p0, v4

    goto :goto_202

    :cond_201
    move p0, v3

    :goto_202
    if-eqz p0, :cond_207

    const-wide/16 p0, 0x1

    goto :goto_209

    :cond_207
    const-wide/16 p0, 0x0

    :goto_209
    invoke-static {v2, p0, p1, v1, v1}, Lcom/uc/crashsdk/JNIBridge;->nativeCmd(IJLjava/lang/String;[Ljava/lang/Object;)J

    sput-boolean v4, Lcom/uc/crashsdk/a;->c:Z

    invoke-static {v3}, Lcom/uc/crashsdk/a;->a(Z)Z

    sput-boolean v4, Lcom/uc/crashsdk/e;->L:Z

    invoke-static {}, Lcom/uc/crashsdk/e;->Z()V

    invoke-static {}, Lcom/uc/crashsdk/e;->y()V

    return-void

    .line 451
    :cond_21a
    new-instance p0, Ljava/lang/AssertionError;

    invoke-direct {p0}, Ljava/lang/AssertionError;-><init>()V

    throw p0

    :pswitch_data_220
    .packed-switch 0x191
        :pswitch_1f8
        :pswitch_161
        :pswitch_15d
        :pswitch_a
        :pswitch_144
        :pswitch_11e
        :pswitch_115
        :pswitch_d9
        :pswitch_d5
        :pswitch_d1
        :pswitch_b8
        :pswitch_7f
        :pswitch_79
        :pswitch_52
        :pswitch_f
        :pswitch_4e
    .end packed-switch
.end method

.method public static a(Landroid/content/Context;)V
    .registers 5

    .line 3505
    :try_start_0
    invoke-static {}, Lcom/uc/crashsdk/e;->V()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 3509
    :cond_7
    new-instance v0, Lcom/uc/crashsdk/e$c;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/uc/crashsdk/e$c;-><init>(B)V

    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.ANR"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x3

    .line 3511
    invoke-static {v2}, Lcom/uc/crashsdk/a/f;->a(I)Landroid/os/Handler;

    move-result-object v2

    const/4 v3, 0x0

    .line 3509
    invoke-virtual {p0, v0, v1, v3, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;
    :try_end_1d
    .catchall {:try_start_0 .. :try_end_1d} :catchall_1e

    return-void

    :catchall_1e
    move-exception p0

    .line 3512
    invoke-static {p0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method private static a(Lcom/uc/crashsdk/e$a;)V
    .registers 6

    .line 1454
    :try_start_0
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v1, "log end: %s\n"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    .line 1455
    invoke-static {}, Lcom/uc/crashsdk/e;->n()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    .line 1454
    invoke-static {v0, v1, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 1456
    invoke-virtual {p0, v0}, Lcom/uc/crashsdk/e$a;->a(Ljava/lang/String;)V
    :try_end_15
    .catchall {:try_start_0 .. :try_end_15} :catchall_16

    return-void

    :catchall_16
    move-exception v0

    .line 1457
    invoke-static {v0, p0}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Throwable;Ljava/io/OutputStream;)V

    return-void
.end method

.method private static a(Lcom/uc/crashsdk/e$a;Ljava/lang/String;J)V
    .registers 8

    const-string v0, "UTF-8"

    .line 2859
    sget-boolean v1, Lcom/uc/crashsdk/b;->d:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_51

    .line 2862
    :try_start_7
    invoke-virtual {p0}, Lcom/uc/crashsdk/e$a;->flush()V
    :try_end_a
    .catchall {:try_start_7 .. :try_end_a} :catchall_b

    goto :goto_f

    :catchall_b
    move-exception v1

    .line 2863
    invoke-static {v1}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    .line 2868
    :goto_f
    invoke-static {p1, p2, p3}, Lcom/uc/crashsdk/JNIBridge;->nativeDumpThreads(Ljava/lang/String;J)Ljava/lang/String;

    move-result-object p1

    .line 2869
    sget-boolean p2, Lcom/uc/crashsdk/e;->ag:Z

    if-nez p2, :cond_4f

    if-eqz p1, :cond_4f

    .line 2870
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    const/16 p3, 0x200

    if-ge p2, p3, :cond_4f

    const-string p2, "/"

    .line 2871
    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_4f

    const/16 p2, 0xa

    .line 2872
    invoke-virtual {p1, p2}, Ljava/lang/String;->indexOf(I)I

    move-result p2

    if-gez p2, :cond_4f

    .line 2874
    new-instance p2, Ljava/io/File;

    invoke-direct {p2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 2877
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result p2

    if-nez p2, :cond_4b

    .line 2878
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Can not found "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_4b
    move-object v3, v2

    move-object v2, p1

    move-object p1, v3

    goto :goto_53

    :cond_4f
    move-object v2, p1

    goto :goto_53

    :cond_51
    const-string p1, "Native not initialized, skip dump!"

    :goto_53
    if-eqz p1, :cond_6e

    .line 2891
    :try_start_55
    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/uc/crashsdk/e$a;->write([B)V

    const-string p1, "\n"

    .line 2892
    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/uc/crashsdk/e$a;->write([B)V
    :try_end_65
    .catchall {:try_start_55 .. :try_end_65} :catchall_66

    goto :goto_6a

    :catchall_66
    move-exception p1

    .line 2893
    invoke-static {p1}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    .line 2896
    :goto_6a
    invoke-static {p0}, Lcom/uc/crashsdk/e;->a(Ljava/io/OutputStream;)V

    goto :goto_87

    :cond_6e
    if-eqz v2, :cond_87

    .line 2897
    sget-boolean p1, Lcom/uc/crashsdk/e;->ag:Z

    if-nez p1, :cond_87

    const/high16 p1, 0x100000

    .line 2899
    invoke-static {p0, v2, p1}, Lcom/uc/crashsdk/e;->b(Ljava/io/OutputStream;Ljava/lang/String;I)I

    .line 2901
    new-instance p1, Ljava/io/File;

    invoke-direct {p1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 2902
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p2

    if-eqz p2, :cond_87

    .line 2903
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 2908
    :cond_87
    :goto_87
    :try_start_87
    invoke-virtual {p0}, Lcom/uc/crashsdk/e$a;->flush()V
    :try_end_8a
    .catchall {:try_start_87 .. :try_end_8a} :catchall_8b

    return-void

    :catchall_8b
    move-exception p0

    .line 2909
    invoke-static {p0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method private static a(Ljava/io/OutputStream;)V
    .registers 3

    :try_start_0
    const-string v0, "--- --- --- --- --- --- --- --- --- --- --- --- --- --- --- ---\n"

    const-string v1, "UTF-8"

    .line 942
    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/io/OutputStream;->write([B)V
    :try_end_b
    .catchall {:try_start_0 .. :try_end_b} :catchall_c

    return-void

    :catchall_c
    move-exception v0

    .line 943
    invoke-static {v0, p0}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Throwable;Ljava/io/OutputStream;)V

    return-void
.end method

.method static a(Ljava/io/OutputStream;Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    const/4 v0, 0x0

    .line 3419
    sput-boolean v0, Lcom/uc/crashsdk/e;->h:Z

    const/4 v1, 0x1

    .line 3421
    :try_start_4
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v3, "$^%s`%s^$"

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    aput-object p1, v4, v0

    aput-object p2, v4, v1

    invoke-static {v2, v3, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "UTF-8"

    .line 3422
    invoke-virtual {p1, p2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    .line 3421
    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write([B)V
    :try_end_1c
    .catchall {:try_start_4 .. :try_end_1c} :catchall_1d

    goto :goto_21

    :catchall_1d
    move-exception p0

    .line 3423
    invoke-static {p0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    .line 3426
    :goto_21
    sput-boolean v1, Lcom/uc/crashsdk/e;->h:Z

    return-void
.end method

.method static a(Ljava/io/OutputStream;Ljava/lang/String;Ljava/lang/String;IZZ)V
    .registers 11

    const/4 v0, 0x0

    .line 3405
    sput-boolean v0, Lcom/uc/crashsdk/e;->h:Z

    const/4 v1, 0x1

    .line 3407
    :try_start_4
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v3, "$^%s`%s`%d`%d,%d^$"

    const/4 v4, 0x5

    new-array v4, v4, [Ljava/lang/Object;

    aput-object p1, v4, v0

    aput-object p2, v4, v1

    .line 3408
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 p2, 0x2

    aput-object p1, v4, p2

    if-eqz p4, :cond_1a

    move p1, v1

    goto :goto_1b

    :cond_1a
    move p1, v0

    :goto_1b
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 p2, 0x3

    aput-object p1, v4, p2

    if-eqz p5, :cond_25

    move v0, v1

    .line 3409
    :cond_25
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 p2, 0x4

    aput-object p1, v4, p2

    .line 3407
    invoke-static {v2, v3, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "UTF-8"

    .line 3409
    invoke-virtual {p1, p2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    .line 3407
    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write([B)V
    :try_end_39
    .catchall {:try_start_4 .. :try_end_39} :catchall_3a

    goto :goto_3e

    :catchall_3a
    move-exception p1

    .line 3410
    invoke-static {p1}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    .line 3413
    :goto_3e
    sput-boolean v1, Lcom/uc/crashsdk/e;->h:Z

    .line 3414
    invoke-static {p0}, Lcom/uc/crashsdk/e;->a(Ljava/io/OutputStream;)V

    return-void
.end method

.method private static a(Ljava/lang/String;ZZ)V
    .registers 33

    const-string v0, "crashsdk uploading logs"

    const-string v1, "crashsdk"

    .line 1988
    invoke-static {v1, v0}, Lcom/uc/crashsdk/a/a;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 1989
    sget-object v1, Lcom/uc/crashsdk/e;->n:Ljava/lang/Object;

    monitor-enter v1

    .line 1991
    :try_start_a
    invoke-static/range {p0 .. p0}, Lcom/uc/crashsdk/a/g;->b(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_43e

    .line 1992
    invoke-static {}, Lcom/uc/crashsdk/g;->X()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_35

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Folder not exist: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "crashsdk"

    invoke-static {v2, v0}, Lcom/uc/crashsdk/a/a;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_446

    :cond_35
    invoke-virtual {v2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v2

    if-nez v2, :cond_4f

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "List folder failed: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/uc/crashsdk/a/a;->b(Ljava/lang/String;)V

    goto/16 :goto_446

    :cond_4f
    array-length v3, v2

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    :goto_5d
    if-ge v5, v3, :cond_3e4

    aget-object v4, v2, v5

    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_6f

    invoke-static {v4}, Lcom/uc/crashsdk/a/g;->a(Ljava/io/File;)Z

    move-object/from16 v18, v2

    :cond_6c
    move/from16 v21, v3

    goto :goto_aa

    :cond_6f
    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v18, v2

    const-string v2, ".tmp"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    const-wide/16 v19, 0x3e8

    if-eqz v2, :cond_b3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v21

    invoke-virtual {v4}, Ljava/io/File;->lastModified()J

    move-result-wide v23

    sub-long v21, v21, v23

    div-long v21, v21, v19

    const-wide/16 v19, 0x1e

    cmp-long v2, v21, v19

    if-lez v2, :cond_6c

    new-instance v2, Ljava/lang/StringBuilder;

    move/from16 v21, v3

    const-string v3, "delete legacy tmp file: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/uc/crashsdk/a/a;->b(Ljava/lang/String;)V

    add-int/lit8 v7, v7, 0x1

    invoke-static {v4}, Lcom/uc/crashsdk/a/g;->a(Ljava/io/File;)Z

    :goto_aa
    move/from16 v20, v11

    move/from16 v22, v14

    :goto_ae
    const/4 v14, 0x0

    move-object/from16 v11, p0

    goto/16 :goto_3d8

    :cond_b3
    move/from16 v21, v3

    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v2

    move/from16 v22, v14

    move/from16 v23, v15

    const-wide/16 v14, 0x0

    cmp-long v0, v2, v14

    if-nez v0, :cond_cd

    add-int/lit8 v6, v6, 0x1

    invoke-static {v4}, Lcom/uc/crashsdk/a/g;->a(Ljava/io/File;)Z

    :goto_c8
    move/from16 v20, v11

    move/from16 v15, v23

    goto :goto_ae

    :cond_cd
    const/4 v2, 0x3

    if-eqz p1, :cond_126

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v25

    invoke-virtual {v4}, Ljava/io/File;->lastModified()J

    move-result-wide v27

    sub-long v25, v25, v27

    div-long v25, v25, v19

    cmp-long v0, v25, v14

    if-ltz v0, :cond_fb

    const-wide/16 v19, 0x2

    cmp-long v0, v25, v19

    if-gez v0, :cond_e8

    :goto_e6
    const/4 v0, 0x0

    goto :goto_fc

    :cond_e8
    const-wide/16 v19, 0x5

    cmp-long v0, v25, v19

    if-gez v0, :cond_fb

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v14, ".log"

    invoke-virtual {v0, v14}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_fb

    goto :goto_e6

    :cond_fb
    const/4 v0, 0x1

    :goto_fc
    sget-object v14, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v15, "file: %s, modify interval: %d s, safe upload: %s"

    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v28

    const/16 v17, 0x0

    aput-object v28, v3, v17

    invoke-static/range {v25 .. v26}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v25

    const/16 v26, 0x1

    aput-object v25, v3, v26

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v25

    const/16 v24, 0x2

    aput-object v25, v3, v24

    invoke-static {v14, v15, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/uc/crashsdk/a/a;->a(Ljava/lang/String;)V
    :try_end_121
    .catchall {:try_start_a .. :try_end_121} :catchall_44e

    if-nez v0, :cond_126

    add-int/lit8 v8, v8, 0x1

    goto :goto_c8

    :cond_126
    :try_start_126
    invoke-static {}, Lcom/uc/crashsdk/g;->k()Z

    move-result v0

    if-eqz v0, :cond_1bf

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v3, "([^_]+)_([^_]+)_([^_]+)\\.crashsdk"

    invoke-static {v3}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v3

    if-eqz v3, :cond_1bf

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v14

    const/4 v3, 0x2

    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v2, "%s%s_%s_%s.%s"
    :try_end_152
    .catchall {:try_start_126 .. :try_end_152} :catchall_1c8

    move/from16 v26, v8

    const/4 v8, 0x5

    :try_start_155
    new-array v8, v8, [Ljava/lang/Object;

    invoke-static {v15}, Lcom/uc/crashsdk/e;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    const/16 v17, 0x0

    aput-object v15, v8, v17

    invoke-static {}, Lcom/uc/crashsdk/e;->n()Ljava/lang/String;

    move-result-object v15

    const/16 v27, 0x1

    aput-object v15, v8, v27

    invoke-static {}, Lcom/uc/crashsdk/e;->Q()Ljava/lang/String;

    move-result-object v15

    const/16 v24, 0x2

    aput-object v15, v8, v24

    const/4 v15, 0x3

    aput-object v14, v8, v15

    const/4 v14, 0x4

    aput-object v0, v8, v14

    invoke-static {v3, v2, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/uc/crashsdk/g;->X()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "File "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " matches, rename to "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "crashsdk"

    invoke-static {v3, v0}, Lcom/uc/crashsdk/a/a;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z
    :try_end_1bc
    .catchall {:try_start_155 .. :try_end_1bc} :catchall_1bd

    goto :goto_1c2

    :catchall_1bd
    move-exception v0

    goto :goto_1cb

    :cond_1bf
    move/from16 v26, v8

    move-object v2, v4

    :goto_1c2
    if-eq v2, v4, :cond_1c6

    add-int/lit8 v12, v12, 0x1

    :cond_1c6
    move-object v4, v2

    goto :goto_1ce

    :catchall_1c8
    move-exception v0

    move/from16 v26, v8

    :goto_1cb
    :try_start_1cb
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    :goto_1ce
    invoke-virtual {v4}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/uc/crashsdk/e;->n(Ljava/lang/String;)[Z

    move-result-object v2

    const/4 v3, 0x0

    aget-boolean v8, v2, v3

    const/4 v14, 0x1

    aget-boolean v15, v2, v14

    invoke-static {v0, v8, v15}, Lcom/uc/crashsdk/e;->b(Ljava/lang/String;ZZ)Ljava/lang/String;

    move-result-object v8

    if-eq v0, v8, :cond_1f4

    aget-boolean v0, v2, v3

    if-eqz v0, :cond_1e8

    add-int/lit8 v11, v11, 0x1

    :cond_1e8
    const/4 v3, 0x1

    aget-boolean v0, v2, v3

    if-eqz v0, :cond_1ef

    add-int/lit8 v9, v9, 0x1

    :cond_1ef
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v8}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    :cond_1f4
    invoke-static {v4}, Lcom/uc/crashsdk/d;->a(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    const/4 v2, 0x0

    if-nez v0, :cond_1fd

    move-object v0, v2

    goto :goto_216

    :cond_1fd
    if-eq v4, v0, :cond_216

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_216

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_216

    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    :cond_216
    :goto_216
    if-nez v0, :cond_22f

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "onBeforeUploadLog return null, skip upload: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/uc/crashsdk/a/a;->b(Ljava/lang/String;)V

    goto :goto_243

    :cond_22f
    invoke-static {}, Lcom/uc/crashsdk/g;->B()I

    move-result v3

    if-lez v3, :cond_24b

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v14

    int-to-long v3, v3

    cmp-long v3, v14, v3

    if-ltz v3, :cond_24b

    add-int/lit8 v10, v10, 0x1

    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/io/File;)Z

    :goto_243
    move/from16 v20, v11

    move/from16 v15, v23

    move/from16 v8, v26

    goto/16 :goto_ae

    :cond_24b
    new-instance v3, Lcom/uc/crashsdk/e$d;

    const/4 v4, 0x0

    invoke-direct {v3, v4}, Lcom/uc/crashsdk/e$d;-><init>(B)V

    const-wide/16 v14, 0x0

    iput-wide v14, v3, Lcom/uc/crashsdk/e$d;->b:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    iput-wide v14, v3, Lcom/uc/crashsdk/e$d;->a:J

    invoke-static {}, Lcom/uc/crashsdk/e;->U()Ljava/lang/String;

    move-result-object v4

    new-instance v8, Ljava/io/File;

    invoke-direct {v8, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8}, Ljava/io/File;->exists()Z

    move-result v8

    if-eqz v8, :cond_27d

    new-instance v8, Lcom/uc/crashsdk/a/e;

    const/4 v14, 0x2

    new-array v15, v14, [Ljava/lang/Object;

    const/4 v14, 0x0

    aput-object v4, v15, v14

    const/4 v14, 0x1

    aput-object v3, v15, v14

    const/16 v14, 0x1c3

    invoke-direct {v8, v14, v15}, Lcom/uc/crashsdk/a/e;-><init>(I[Ljava/lang/Object;)V

    invoke-static {v4, v8}, Lcom/uc/crashsdk/e;->a(Ljava/lang/String;Lcom/uc/crashsdk/a/e;)Z

    :cond_27d
    invoke-static {}, Lcom/uc/crashsdk/g;->C()J

    move-result-wide v14

    invoke-static {}, Lcom/uc/crashsdk/g;->D()I

    move-result v4

    invoke-static {}, Lcom/uc/crashsdk/g;->E()I

    move-result v8

    const-wide/16 v19, 0x0

    cmp-long v19, v14, v19

    if-ltz v19, :cond_2b5

    move/from16 v20, v11

    move/from16 v19, v12

    iget-wide v11, v3, Lcom/uc/crashsdk/e$d;->b:J

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v28

    add-long v11, v11, v28

    cmp-long v11, v11, v14

    if-lez v11, :cond_2b9

    const/4 v11, 0x1

    iput-boolean v11, v3, Lcom/uc/crashsdk/e$d;->e:Z

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v8, "Reach max upload bytes: "

    invoke-direct {v4, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_2b1
    invoke-static {v4}, Lcom/uc/crashsdk/a/a;->b(Ljava/lang/String;)V

    goto :goto_2f7

    :cond_2b5
    move/from16 v20, v11

    move/from16 v19, v12

    :cond_2b9
    invoke-static {}, Lcom/uc/crashsdk/g;->f()Z

    move-result v11

    if-nez v11, :cond_2f7

    invoke-static {v0}, Lcom/uc/crashsdk/e;->b(Ljava/io/File;)Z

    move-result v11

    if-eqz v11, :cond_2de

    if-ltz v4, :cond_2f7

    iget v8, v3, Lcom/uc/crashsdk/e$d;->c:I

    if-lt v8, v4, :cond_2f7

    const/4 v8, 0x1

    iput-boolean v8, v3, Lcom/uc/crashsdk/e$d;->g:Z

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v11, "Reach max upload builtin log count: "

    invoke-direct {v8, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_2b1

    :cond_2de
    if-ltz v8, :cond_2f7

    iget v4, v3, Lcom/uc/crashsdk/e$d;->d:I

    if-lt v4, v8, :cond_2f7

    const/4 v4, 0x1

    iput-boolean v4, v3, Lcom/uc/crashsdk/e$d;->f:Z

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v11, "Reach max upload custom log count: "

    invoke-direct {v4, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_2b1

    :cond_2f7
    :goto_2f7
    iget-boolean v4, v3, Lcom/uc/crashsdk/e$d;->e:Z

    if-eqz v4, :cond_308

    move-object/from16 v11, p0

    move/from16 v12, v19

    move/from16 v15, v23

    move/from16 v8, v26

    const/4 v14, 0x0

    const/16 v22, 0x1

    goto/16 :goto_3d8

    :cond_308
    iget-boolean v4, v3, Lcom/uc/crashsdk/e$d;->g:Z

    if-eqz v4, :cond_316

    move-object/from16 v11, p0

    move/from16 v12, v19

    move/from16 v8, v26

    const/4 v14, 0x0

    const/4 v15, 0x1

    goto/16 :goto_3d8

    :cond_316
    iget-boolean v4, v3, Lcom/uc/crashsdk/e$d;->f:Z

    if-eqz v4, :cond_327

    move-object/from16 v11, p0

    move/from16 v12, v19

    move/from16 v15, v23

    move/from16 v8, v26

    const/4 v14, 0x0

    const/16 v16, 0x1

    goto/16 :goto_3d8

    :cond_327
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-static {}, Lcom/uc/crashsdk/e;->P()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_346

    const-string v8, "_"

    const/16 v11, 0xa

    invoke-virtual {v4, v8, v11}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v4

    array-length v8, v4

    const/16 v11, 0x9

    if-ne v8, v11, :cond_346

    const/4 v8, 0x1

    aget-object v4, v4, v8

    goto :goto_347

    :cond_346
    move-object v4, v2

    :goto_347
    if-eqz v4, :cond_355

    invoke-static {}, Lcom/uc/crashsdk/g;->T()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_355

    const/4 v4, 0x1

    goto :goto_356

    :cond_355
    const/4 v4, 0x0

    :goto_356
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    move-object/from16 v11, p0

    invoke-static {v0, v8, v11}, Lcom/uc/crashsdk/a/c;->a(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_3b9

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v12, "Uploaded log: "

    invoke-direct {v8, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const-string v12, "crashsdk"

    invoke-static {v12, v8, v2}, Lcom/uc/crashsdk/a/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    if-eqz v4, :cond_381

    const/16 v4, 0xd

    invoke-static {v4}, Lcom/uc/crashsdk/f;->a(I)V

    :cond_381
    iget-wide v12, v3, Lcom/uc/crashsdk/e$d;->b:J

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v14

    add-long/2addr v12, v14

    iput-wide v12, v3, Lcom/uc/crashsdk/e$d;->b:J

    invoke-static {v0}, Lcom/uc/crashsdk/e;->b(Ljava/io/File;)Z

    move-result v4

    if-eqz v4, :cond_397

    iget v4, v3, Lcom/uc/crashsdk/e$d;->c:I

    const/4 v8, 0x1

    add-int/2addr v4, v8

    iput v4, v3, Lcom/uc/crashsdk/e$d;->c:I

    goto :goto_39d

    :cond_397
    const/4 v8, 0x1

    iget v4, v3, Lcom/uc/crashsdk/e$d;->d:I

    add-int/2addr v4, v8

    iput v4, v3, Lcom/uc/crashsdk/e$d;->d:I

    :goto_39d
    invoke-static {}, Lcom/uc/crashsdk/e;->U()Ljava/lang/String;

    move-result-object v4

    new-instance v8, Lcom/uc/crashsdk/a/e;

    const/4 v12, 0x2

    new-array v12, v12, [Ljava/lang/Object;

    const/4 v14, 0x0

    aput-object v4, v12, v14

    const/4 v13, 0x1

    aput-object v3, v12, v13

    const/16 v3, 0x1c4

    invoke-direct {v8, v3, v12}, Lcom/uc/crashsdk/a/e;-><init>(I[Ljava/lang/Object;)V

    invoke-static {v4, v8}, Lcom/uc/crashsdk/e;->a(Ljava/lang/String;Lcom/uc/crashsdk/a/e;)Z

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move v13, v14

    goto :goto_3c3

    :cond_3b9
    const/4 v14, 0x0

    add-int/lit8 v13, v13, 0x1

    if-eqz v4, :cond_3c3

    const/16 v0, 0xe

    invoke-static {v0}, Lcom/uc/crashsdk/f;->a(I)V

    :cond_3c3
    :goto_3c3
    const/4 v3, 0x3

    if-lt v13, v3, :cond_3d2

    const-string v0, "Upload failed 3 times continuously, abort upload!"

    const-string v3, "crashsdk"

    invoke-static {v3, v0, v2}, Lcom/uc/crashsdk/a/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    move/from16 v12, v19

    move/from16 v11, v20

    goto :goto_3ea

    :cond_3d2
    move/from16 v12, v19

    move/from16 v15, v23

    move/from16 v8, v26

    :goto_3d8
    add-int/lit8 v5, v5, 0x1

    move-object/from16 v2, v18

    move/from16 v11, v20

    move/from16 v3, v21

    move/from16 v14, v22

    goto/16 :goto_5d

    :cond_3e4
    move/from16 v26, v8

    move/from16 v22, v14

    move/from16 v23, v15

    :goto_3ea
    if-lez v7, :cond_3f1

    const/16 v0, 0xc8

    invoke-static {v0, v7}, Lcom/uc/crashsdk/f;->a(II)V

    :cond_3f1
    if-lez v6, :cond_3f8

    const/16 v0, 0xf

    invoke-static {v0, v6}, Lcom/uc/crashsdk/f;->a(II)V

    :cond_3f8
    if-lez v10, :cond_3ff

    const/16 v0, 0x11

    invoke-static {v0, v10}, Lcom/uc/crashsdk/f;->a(II)V

    :cond_3ff
    if-eqz v22, :cond_406

    const/16 v0, 0x13

    invoke-static {v0}, Lcom/uc/crashsdk/f;->a(I)V

    :cond_406
    if-eqz v23, :cond_40d

    const/16 v0, 0x14

    invoke-static {v0}, Lcom/uc/crashsdk/f;->a(I)V

    :cond_40d
    if-eqz v16, :cond_414

    const/16 v0, 0x15

    invoke-static {v0}, Lcom/uc/crashsdk/f;->a(I)V

    :cond_414
    if-nez v22, :cond_41a

    if-nez v23, :cond_41a

    if-eqz v16, :cond_41f

    :cond_41a
    const/16 v0, 0x12

    invoke-static {v0}, Lcom/uc/crashsdk/f;->a(I)V

    :cond_41f
    if-lez v11, :cond_426

    const/16 v0, 0x18

    invoke-static {v0, v11}, Lcom/uc/crashsdk/f;->a(II)V

    :cond_426
    if-lez v9, :cond_42d

    const/16 v0, 0xc9

    invoke-static {v0, v9}, Lcom/uc/crashsdk/f;->a(II)V

    :cond_42d
    if-lez v12, :cond_434

    const/16 v0, 0x19

    invoke-static {v0, v12}, Lcom/uc/crashsdk/f;->a(II)V

    :cond_434
    if-lez v26, :cond_446

    const/16 v0, 0x1a

    move/from16 v4, v26

    invoke-static {v0, v4}, Lcom/uc/crashsdk/f;->a(II)V

    goto :goto_446

    :cond_43e
    const-string/jumbo v0, "upload url is empty!"

    const-string v2, "crashsdk"

    .line 1994
    invoke-static {v2, v0}, Lcom/uc/crashsdk/a/a;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_446
    .catchall {:try_start_1cb .. :try_end_446} :catchall_44e

    :cond_446
    :goto_446
    if-eqz p2, :cond_457

    .line 1999
    :try_start_448
    sget-object v0, Lcom/uc/crashsdk/e;->o:Landroid/os/ConditionVariable;

    :goto_44a
    invoke-virtual {v0}, Landroid/os/ConditionVariable;->open()V
    :try_end_44d
    .catchall {:try_start_448 .. :try_end_44d} :catchall_459

    goto :goto_457

    :catchall_44e
    move-exception v0

    .line 1996
    :try_start_44f
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V
    :try_end_452
    .catchall {:try_start_44f .. :try_end_452} :catchall_45b

    if-eqz p2, :cond_457

    .line 1999
    :try_start_454
    sget-object v0, Lcom/uc/crashsdk/e;->o:Landroid/os/ConditionVariable;

    goto :goto_44a

    .line 2001
    :cond_457
    :goto_457
    monitor-exit v1

    return-void

    :catchall_459
    move-exception v0

    goto :goto_465

    :catchall_45b
    move-exception v0

    move-object v2, v0

    if-eqz p2, :cond_464

    .line 1999
    sget-object v0, Lcom/uc/crashsdk/e;->o:Landroid/os/ConditionVariable;

    invoke-virtual {v0}, Landroid/os/ConditionVariable;->open()V

    :cond_464
    throw v2

    .line 2001
    :goto_465
    monitor-exit v1
    :try_end_466
    .catchall {:try_start_454 .. :try_end_466} :catchall_459

    throw v0
.end method

.method private static a(Ljava/lang/Throwable;)V
    .registers 2

    .line 4029
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object p0

    const/4 v0, 0x0

    .line 4030
    invoke-static {p0, v0}, Lcom/uc/crashsdk/e;->a([Ljava/lang/StackTraceElement;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "DEBUG"

    .line 4031
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/uc/crashsdk/a/a;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_12
    .catchall {:try_start_0 .. :try_end_12} :catchall_12

    :catchall_12
    return-void
.end method

.method static a(Ljava/lang/Throwable;Ljava/io/OutputStream;)V
    .registers 4

    const-string v0, "UTF-8"

    if-eqz p1, :cond_23

    :try_start_4
    const-string v1, "[DEBUG] CrashHandler occurred new exception:\n"

    .line 1976
    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/OutputStream;->write([B)V

    .line 1977
    new-instance v1, Ljava/io/PrintStream;

    invoke-direct {v1, p1}, Ljava/io/PrintStream;-><init>(Ljava/io/OutputStream;)V

    .line 1978
    invoke-virtual {p0, v1}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintStream;)V

    const-string v1, "\n\n"

    .line 1979
    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write([B)V
    :try_end_1e
    .catchall {:try_start_4 .. :try_end_1e} :catchall_1f

    goto :goto_23

    :catchall_1f
    move-exception p1

    .line 1980
    invoke-static {p1}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    .line 1984
    :cond_23
    :goto_23
    invoke-static {p0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method private static a(Ljava/util/Calendar;)V
    .registers 10

    .line 4388
    invoke-static {}, Lcom/uc/crashsdk/g;->S()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 4392
    :cond_7
    invoke-virtual {p0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v0

    const/4 v2, 0x5

    const/4 v3, 0x1

    .line 4393
    invoke-virtual {p0, v2, v3}, Ljava/util/Calendar;->add(II)V

    const/16 v2, 0xb

    const/4 v4, 0x0

    .line 4394
    invoke-virtual {p0, v2, v4}, Ljava/util/Calendar;->set(II)V

    const/16 v2, 0xc

    .line 4395
    invoke-virtual {p0, v2, v4}, Ljava/util/Calendar;->set(II)V

    const/16 v2, 0xd

    .line 4396
    invoke-virtual {p0, v2, v4}, Ljava/util/Calendar;->set(II)V

    .line 4397
    invoke-virtual {p0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v5

    sub-long v0, v5, v0

    const-wide/32 v7, 0x36ee80

    cmp-long p0, v0, v7

    if-lez p0, :cond_2e

    goto :goto_31

    :cond_2e
    const-wide/16 v7, 0x3e8

    add-long/2addr v7, v0

    .line 4410
    :goto_31
    new-instance p0, Lcom/uc/crashsdk/a/e;

    new-array v0, v3, [Ljava/lang/Object;

    .line 4412
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    aput-object v1, v0, v4

    const/16 v1, 0x19f

    invoke-direct {p0, v1, v0}, Lcom/uc/crashsdk/a/e;-><init>(I[Ljava/lang/Object;)V

    .line 4410
    invoke-static {v4, p0, v7, v8}, Lcom/uc/crashsdk/a/f;->a(ILjava/lang/Runnable;J)Z

    return-void
.end method

.method static a(Z)V
    .registers 11

    .line 498
    :try_start_0
    invoke-static {}, Lcom/uc/crashsdk/b;->y()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 502
    :cond_7
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lcom/uc/crashsdk/g;->X()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 503
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_17

    return-void

    .line 508
    :cond_17
    invoke-static {}, Lcom/uc/crashsdk/g;->l()I

    move-result v1

    .line 509
    invoke-static {}, Lcom/uc/crashsdk/g;->m()I

    move-result v2

    .line 510
    array-length v3, v0

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v4

    if-ge v3, v4, :cond_27

    return-void

    .line 517
    :cond_27
    array-length v3, v0

    const/4 v4, 0x0

    move v5, v4

    move v6, v5

    move v7, v6

    :goto_2c
    if-ge v5, v3, :cond_3e

    aget-object v8, v0, v5

    .line 518
    invoke-static {v8}, Lcom/uc/crashsdk/e;->b(Ljava/io/File;)Z

    move-result v8

    if-eqz v8, :cond_39

    add-int/lit8 v6, v6, 0x1

    goto :goto_3b

    :cond_39
    add-int/lit8 v7, v7, 0x1

    :goto_3b
    add-int/lit8 v5, v5, 0x1

    goto :goto_2c

    :cond_3e
    if-eqz p0, :cond_46

    if-lt v6, v1, :cond_46

    sub-int/2addr v6, v1

    add-int/lit8 v6, v6, 0x1

    goto :goto_47

    :cond_46
    move v6, v4

    :goto_47
    if-nez p0, :cond_4f

    if-lt v7, v2, :cond_4f

    sub-int/2addr v7, v2

    add-int/lit8 v7, v7, 0x1

    goto :goto_50

    :cond_4f
    move v7, v4

    :goto_50
    if-nez v6, :cond_55

    if-nez v7, :cond_55

    return-void

    .line 540
    :cond_55
    new-instance p0, Lcom/uc/crashsdk/e$b;

    invoke-direct {p0, v4}, Lcom/uc/crashsdk/e$b;-><init>(B)V

    invoke-static {v0, p0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 544
    array-length p0, v0

    move v1, v6

    move v2, v7

    :goto_60
    if-ge v4, p0, :cond_b0

    aget-object v3, v0, v4

    .line 545
    invoke-static {v3}, Lcom/uc/crashsdk/e;->b(Ljava/io/File;)Z

    move-result v5
    :try_end_68
    .catchall {:try_start_0 .. :try_end_68} :catchall_c6

    const-string v8, "crashsdk"

    if-eqz v5, :cond_8a

    if-lez v1, :cond_8a

    .line 547
    :try_start_6e
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v9, "Delete oldest crash log: "

    invoke-direct {v5, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v8, v5}, Lcom/uc/crashsdk/a/a;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 548
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    add-int/lit8 v1, v1, -0x1

    goto :goto_a9

    :cond_8a
    if-nez v5, :cond_a9

    if-lez v2, :cond_a9

    .line 551
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v9, "Delete oldest custom log: "

    invoke-direct {v5, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v8, v5}, Lcom/uc/crashsdk/a/a;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 552
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    add-int/lit8 v2, v2, -0x1

    :cond_a9
    :goto_a9
    if-nez v1, :cond_ad

    if-eqz v2, :cond_b0

    :cond_ad
    add-int/lit8 v4, v4, 0x1

    goto :goto_60

    :cond_b0
    const/16 p0, 0x10

    add-int v0, v6, v7

    .line 560
    invoke-static {p0, v0}, Lcom/uc/crashsdk/f;->a(II)V

    if-lez v6, :cond_be

    const/16 p0, 0x16

    .line 563
    invoke-static {p0, v6}, Lcom/uc/crashsdk/f;->a(II)V

    :cond_be
    if-lez v7, :cond_c5

    const/16 p0, 0x17

    .line 567
    invoke-static {p0, v7}, Lcom/uc/crashsdk/f;->a(II)V
    :try_end_c5
    .catchall {:try_start_6e .. :try_end_c5} :catchall_c6

    :cond_c5
    return-void

    :catchall_c6
    move-exception p0

    .line 570
    invoke-static {p0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public static a()Z
    .registers 5

    .line 117
    sget-wide v0, Lcom/uc/crashsdk/e;->f:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    const-wide/16 v1, 0x1

    if-nez v0, :cond_1e

    const-wide/16 v3, 0x2

    .line 118
    sput-wide v3, Lcom/uc/crashsdk/e;->f:J

    const-string v0, "logs"

    .line 119
    invoke-static {v0}, Lcom/uc/crashsdk/b;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/uc/crashsdk/e;->h(Ljava/lang/String;)J

    move-result-wide v3

    cmp-long v0, v3, v1

    if-nez v0, :cond_1e

    .line 120
    sput-wide v1, Lcom/uc/crashsdk/e;->f:J

    .line 123
    :cond_1e
    sget-wide v3, Lcom/uc/crashsdk/e;->f:J

    cmp-long v0, v3, v1

    if-nez v0, :cond_26

    const/4 v0, 0x1

    return v0

    :cond_26
    const/4 v0, 0x0

    return v0
.end method

.method public static a(Landroid/os/ParcelFileDescriptor;)Z
    .registers 6

    .line 4598
    sget-boolean v0, Lcom/uc/crashsdk/e;->af:Z

    const-string v1, "crashsdk"

    const/4 v2, 0x0

    if-eqz v0, :cond_d

    const-string p0, "Can not call setHostFd and getHostFd in the same process!"

    .line 4599
    invoke-static {v1, p0}, Lcom/uc/crashsdk/a/a;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v2

    .line 4603
    :cond_d
    sget-boolean v0, Lcom/uc/crashsdk/b;->d:Z

    if-nez v0, :cond_17

    const-string p0, "Crash so is not loaded!"

    .line 4604
    invoke-static {v1, p0}, Lcom/uc/crashsdk/a/a;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v2

    .line 4608
    :cond_17
    sget-object v0, Lcom/uc/crashsdk/e;->ae:Landroid/os/ParcelFileDescriptor;

    if-eqz v0, :cond_20

    const-string v0, "Has already set host fd!"

    .line 4609
    invoke-static {v1, v0}, Lcom/uc/crashsdk/a/a;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 4612
    :cond_20
    sput-object p0, Lcom/uc/crashsdk/e;->ae:Landroid/os/ParcelFileDescriptor;

    .line 4614
    invoke-virtual {p0}, Landroid/os/ParcelFileDescriptor;->getFd()I

    move-result p0

    const/16 v0, 0xd

    int-to-long v3, p0

    const/4 v1, 0x0

    .line 4615
    invoke-static {v0, v3, v4, v1, v1}, Lcom/uc/crashsdk/JNIBridge;->nativeCmd(IJLjava/lang/String;[Ljava/lang/Object;)J

    move-result-wide v0

    long-to-int v0, v0

    const/4 v1, 0x1

    const/4 v3, -0x1

    if-eq v0, v3, :cond_35

    move v4, v1

    goto :goto_36

    :cond_35
    move v4, v2

    .line 4617
    :goto_36
    sput-boolean v4, Lcom/uc/crashsdk/e;->ag:Z

    if-eq p0, v3, :cond_3e

    if-eq v0, v3, :cond_3d

    goto :goto_3e

    :cond_3d
    return v2

    :cond_3e
    :goto_3e
    return v1
.end method

.method private static a(Ljava/lang/String;JLjava/lang/StringBuffer;Ljava/lang/String;JLjava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/lang/String;)Z
    .registers 28
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "J",
            "Ljava/lang/StringBuffer;",
            "Ljava/lang/String;",
            "J",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")Z"
        }
    .end annotation

    move-object/from16 v1, p0

    move-wide/from16 v2, p1

    move-object/from16 v4, p7

    move-object/from16 v5, p8

    move-object/from16 v6, p9

    move-object/from16 v7, p10

    const-wide/16 v8, 0x0

    cmp-long v10, v2, v8

    const/4 v11, 0x0

    if-nez v10, :cond_1e

    .line 2929
    :try_start_13
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V
    :try_end_18
    .catchall {:try_start_13 .. :try_end_18} :catchall_1a

    move-object v12, v0

    goto :goto_1f

    :catchall_1a
    move-exception v0

    move-object v12, v11

    move-object v13, v12

    goto :goto_3d

    :cond_1e
    move-object v12, v11

    .line 2931
    :goto_1f
    :try_start_1f
    new-instance v13, Lcom/uc/crashsdk/e$a;

    invoke-direct {v13, v2, v3, v12}, Lcom/uc/crashsdk/e$a;-><init>(JLjava/io/OutputStream;)V
    :try_end_24
    .catchall {:try_start_1f .. :try_end_24} :catchall_3b

    .line 2932
    :try_start_24
    sget-object v14, Lcom/uc/crashsdk/e;->s:Ljava/util/ArrayList;

    monitor-enter v14
    :try_end_27
    .catchall {:try_start_24 .. :try_end_27} :catchall_39

    .line 2933
    :try_start_27
    sput-object v1, Lcom/uc/crashsdk/e;->u:Ljava/lang/String;

    .line 2934
    sget-boolean v0, Lcom/uc/crashsdk/b;->d:Z

    if-eqz v0, :cond_34

    .line 2935
    sget-object v0, Lcom/uc/crashsdk/e;->u:Ljava/lang/String;

    const/16 v15, 0x7e

    invoke-static {v15, v0}, Lcom/uc/crashsdk/JNIBridge;->set(ILjava/lang/String;)J

    .line 2937
    :cond_34
    monitor-exit v14

    goto :goto_40

    :catchall_36
    move-exception v0

    monitor-exit v14
    :try_end_38
    .catchall {:try_start_27 .. :try_end_38} :catchall_36

    :try_start_38
    throw v0
    :try_end_39
    .catchall {:try_start_38 .. :try_end_39} :catchall_39

    :catchall_39
    move-exception v0

    goto :goto_3d

    :catchall_3b
    move-exception v0

    move-object v13, v11

    .line 2940
    :goto_3d
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    :goto_40
    const/4 v14, 0x0

    if-nez v13, :cond_4a

    .line 2943
    invoke-static {v13}, Lcom/uc/crashsdk/a/g;->a(Ljava/io/Closeable;)V

    .line 2944
    invoke-static {v12}, Lcom/uc/crashsdk/a/g;->a(Ljava/io/Closeable;)V

    return v14

    :cond_4a
    const-wide/16 v15, 0x1

    and-long v15, p5, v15

    cmp-long v0, v15, v8

    if-eqz v0, :cond_5b

    move-object/from16 v15, p4

    .line 2951
    :try_start_54
    invoke-static {v13, v1, v15}, Lcom/uc/crashsdk/e;->b(Ljava/io/OutputStream;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_57
    .catchall {:try_start_54 .. :try_end_57} :catchall_58

    goto :goto_5b

    :catchall_58
    move-exception v0

    goto/16 :goto_13a

    .line 2956
    :cond_5b
    :goto_5b
    :try_start_5b
    invoke-virtual/range {p3 .. p3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-virtual {v13, v0}, Lcom/uc/crashsdk/e$a;->write([B)V

    const-string v0, "\n"

    const-string v1, "UTF-8"

    .line 2957
    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v13, v0}, Lcom/uc/crashsdk/e$a;->write([B)V

    .line 2958
    invoke-virtual {v13}, Lcom/uc/crashsdk/e$a;->flush()V
    :try_end_74
    .catchall {:try_start_5b .. :try_end_74} :catchall_75

    goto :goto_79

    :catchall_75
    move-exception v0

    .line 2959
    :try_start_76
    invoke-static {v0, v13}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Throwable;Ljava/io/OutputStream;)V

    .line 2962
    :goto_79
    invoke-static {v13}, Lcom/uc/crashsdk/e;->a(Ljava/io/OutputStream;)V

    const-wide/16 v0, 0x4

    and-long v0, p5, v0

    cmp-long v0, v0, v8

    if-eqz v0, :cond_90

    .line 2966
    invoke-static {v13}, Lcom/uc/crashsdk/e;->b(Ljava/io/OutputStream;)V
    :try_end_87
    .catchall {:try_start_76 .. :try_end_87} :catchall_58

    .line 2968
    :try_start_87
    invoke-virtual {v13}, Lcom/uc/crashsdk/e$a;->flush()V
    :try_end_8a
    .catchall {:try_start_87 .. :try_end_8a} :catchall_8b

    goto :goto_90

    :catchall_8b
    move-exception v0

    move-object v1, v0

    .line 2969
    :try_start_8d
    invoke-static {v1}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    :cond_90
    :goto_90
    if-eqz v4, :cond_9d

    .line 2975
    invoke-virtual/range {p7 .. p7}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_9d

    const-string v0, "UTF-8"

    .line 2976
    invoke-static {v13, v0, v4}, Lcom/uc/crashsdk/a;->a(Ljava/io/OutputStream;Ljava/lang/String;Ljava/util/ArrayList;)V

    :cond_9d
    if-eqz v5, :cond_ac

    .line 2980
    invoke-virtual/range {p8 .. p8}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_ac

    const-string v0, "UTF-8"

    const-string v1, "--- --- --- --- --- --- --- --- --- --- --- --- --- --- --- ---\n"

    .line 2981
    invoke-static {v13, v0, v1, v5}, Lcom/uc/crashsdk/a;->a(Ljava/io/OutputStream;Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;)V

    :cond_ac
    if-eqz v6, :cond_bb

    .line 2985
    invoke-virtual/range {p9 .. p9}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_bb

    const-string v0, "UTF-8"

    const-string v1, "--- --- --- --- --- --- --- --- --- --- --- --- --- --- --- ---\n"

    .line 2986
    invoke-static {v13, v0, v1, v6}, Lcom/uc/crashsdk/a;->b(Ljava/io/OutputStream;Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;)V
    :try_end_bb
    .catchall {:try_start_8d .. :try_end_bb} :catchall_58

    :cond_bb
    if-eqz v7, :cond_e9

    .line 2992
    :try_start_bd
    invoke-virtual {v13}, Lcom/uc/crashsdk/e$a;->flush()V
    :try_end_c0
    .catchall {:try_start_bd .. :try_end_c0} :catchall_c1

    goto :goto_c6

    :catchall_c1
    move-exception v0

    move-object v1, v0

    .line 2993
    :try_start_c3
    invoke-static {v1, v13}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Throwable;Ljava/io/OutputStream;)V
    :try_end_c6
    .catchall {:try_start_c3 .. :try_end_c6} :catchall_58

    :goto_c6
    :try_start_c6
    const-string/jumbo v0, "threads dump:\n"

    const-string v1, "UTF-8"

    .line 2998
    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v13, v0}, Lcom/uc/crashsdk/e$a;->write([B)V
    :try_end_d2
    .catchall {:try_start_c6 .. :try_end_d2} :catchall_d3

    goto :goto_d7

    :catchall_d3
    move-exception v0

    .line 2999
    :try_start_d4
    invoke-static {v0, v13}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Throwable;Ljava/io/OutputStream;)V

    .line 3003
    :goto_d7
    sput-boolean v14, Lcom/uc/crashsdk/e;->h:Z

    .line 3004
    sput-object v7, Lcom/uc/crashsdk/e;->w:Ljava/lang/String;
    :try_end_db
    .catchall {:try_start_d4 .. :try_end_db} :catchall_58

    .line 3006
    :try_start_db
    invoke-static {v13, v7, v2, v3}, Lcom/uc/crashsdk/e;->a(Lcom/uc/crashsdk/e$a;Ljava/lang/String;J)V
    :try_end_de
    .catchall {:try_start_db .. :try_end_de} :catchall_df

    goto :goto_e4

    :catchall_df
    move-exception v0

    move-object v1, v0

    .line 3007
    :try_start_e1
    invoke-static {v1, v13}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Throwable;Ljava/io/OutputStream;)V

    .line 3010
    :goto_e4
    sput-object v11, Lcom/uc/crashsdk/e;->w:Ljava/lang/String;

    const/4 v1, 0x1

    .line 3011
    sput-boolean v1, Lcom/uc/crashsdk/e;->h:Z
    :try_end_e9
    .catchall {:try_start_e1 .. :try_end_e9} :catchall_58

    :cond_e9
    const-wide/16 v0, 0x8

    and-long v0, p5, v0

    cmp-long v0, v0, v8

    if-eqz v0, :cond_11b

    if-nez v10, :cond_11b

    .line 3017
    :try_start_f3
    invoke-virtual {v13}, Lcom/uc/crashsdk/e$a;->flush()V
    :try_end_f6
    .catchall {:try_start_f3 .. :try_end_f6} :catchall_f7

    goto :goto_fc

    :catchall_f7
    move-exception v0

    move-object v1, v0

    .line 3018
    :try_start_f9
    invoke-static {v1, v13}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Throwable;Ljava/io/OutputStream;)V
    :try_end_fc
    .catchall {:try_start_f9 .. :try_end_fc} :catchall_58

    :goto_fc
    :try_start_fc
    const-string v0, "all threads dump:\n"

    const-string v1, "UTF-8"

    .line 3023
    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v13, v0}, Lcom/uc/crashsdk/e$a;->write([B)V
    :try_end_107
    .catchall {:try_start_fc .. :try_end_107} :catchall_108

    goto :goto_10c

    :catchall_108
    move-exception v0

    .line 3024
    :try_start_109
    invoke-static {v0, v13}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Throwable;Ljava/io/OutputStream;)V

    :goto_10c
    const/4 v1, 0x1

    .line 3028
    sput-boolean v1, Lcom/uc/crashsdk/e;->v:Z
    :try_end_10f
    .catchall {:try_start_109 .. :try_end_10f} :catchall_58

    :try_start_10f
    const-string v0, "all"

    .line 3030
    invoke-static {v13, v0, v8, v9}, Lcom/uc/crashsdk/e;->a(Lcom/uc/crashsdk/e$a;Ljava/lang/String;J)V
    :try_end_114
    .catchall {:try_start_10f .. :try_end_114} :catchall_115

    goto :goto_119

    :catchall_115
    move-exception v0

    .line 3031
    :try_start_116
    invoke-static {v0, v13}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Throwable;Ljava/io/OutputStream;)V

    .line 3034
    :goto_119
    sput-boolean v14, Lcom/uc/crashsdk/e;->v:Z

    :cond_11b
    const-wide/16 v0, 0x10

    and-long v0, p5, v0

    cmp-long v0, v0, v8

    if-eqz v0, :cond_126

    .line 3039
    invoke-static {v13}, Lcom/uc/crashsdk/e;->e(Ljava/io/OutputStream;)V

    :cond_126
    const-wide/16 v0, 0x2

    and-long v0, p5, v0

    cmp-long v0, v0, v8

    if-eqz v0, :cond_134

    .line 3044
    invoke-virtual {v13}, Lcom/uc/crashsdk/e$a;->a()V

    .line 3045
    invoke-static {v13}, Lcom/uc/crashsdk/e;->a(Lcom/uc/crashsdk/e$a;)V

    :cond_134
    if-eqz v10, :cond_13d

    .line 3049
    invoke-static {v13}, Lcom/uc/crashsdk/e;->b(Lcom/uc/crashsdk/e$a;)V
    :try_end_139
    .catchall {:try_start_116 .. :try_end_139} :catchall_58

    goto :goto_13d

    .line 3051
    :goto_13a
    :try_start_13a
    invoke-static {v0, v13}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Throwable;Ljava/io/OutputStream;)V
    :try_end_13d
    .catchall {:try_start_13a .. :try_end_13d} :catchall_181

    .line 3054
    :cond_13d
    :goto_13d
    invoke-static {v13}, Lcom/uc/crashsdk/a/g;->a(Ljava/io/Closeable;)V

    .line 3055
    invoke-static {v12}, Lcom/uc/crashsdk/a/g;->a(Ljava/io/Closeable;)V

    .line 3059
    :try_start_143
    sget-object v1, Lcom/uc/crashsdk/e;->s:Ljava/util/ArrayList;

    monitor-enter v1
    :try_end_146
    .catchall {:try_start_143 .. :try_end_146} :catchall_17b

    .line 3060
    :try_start_146
    sget v0, Lcom/uc/crashsdk/e;->t:I

    const/4 v2, 0x1

    add-int/2addr v0, v2

    sput v0, Lcom/uc/crashsdk/e;->t:I

    .line 3061
    sget-object v0, Lcom/uc/crashsdk/e;->u:Ljava/lang/String;

    if-eqz v0, :cond_16a

    .line 3062
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 3063
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v2, 0x3

    if-le v0, v2, :cond_15d

    .line 3064
    invoke-virtual {v1, v14}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 3067
    :cond_15d
    sget-boolean v0, Lcom/uc/crashsdk/b;->d:Z

    if-eqz v0, :cond_168

    .line 3068
    sget-object v0, Lcom/uc/crashsdk/e;->u:Ljava/lang/String;

    const/16 v2, 0x7f

    invoke-static {v2, v0}, Lcom/uc/crashsdk/JNIBridge;->set(ILjava/lang/String;)J

    .line 3070
    :cond_168
    sput-object v11, Lcom/uc/crashsdk/e;->u:Ljava/lang/String;

    .line 3073
    :cond_16a
    sget-boolean v0, Lcom/uc/crashsdk/b;->d:Z

    if-eqz v0, :cond_176

    .line 3074
    sget v0, Lcom/uc/crashsdk/e;->t:I

    int-to-long v2, v0

    const/16 v0, 0x19

    invoke-static {v0, v2, v3}, Lcom/uc/crashsdk/JNIBridge;->set(IJ)J

    .line 3076
    :cond_176
    monitor-exit v1

    goto :goto_17f

    :catchall_178
    move-exception v0

    monitor-exit v1
    :try_end_17a
    .catchall {:try_start_146 .. :try_end_17a} :catchall_178

    :try_start_17a
    throw v0
    :try_end_17b
    .catchall {:try_start_17a .. :try_end_17b} :catchall_17b

    :catchall_17b
    move-exception v0

    .line 3079
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    :goto_17f
    const/4 v1, 0x1

    return v1

    :catchall_181
    move-exception v0

    move-object v1, v0

    .line 3054
    invoke-static {v13}, Lcom/uc/crashsdk/a/g;->a(Ljava/io/Closeable;)V

    .line 3055
    invoke-static {v12}, Lcom/uc/crashsdk/a/g;->a(Ljava/io/Closeable;)V

    throw v1
.end method

.method private static a(Ljava/lang/String;Lcom/uc/crashsdk/a/e;)Z
    .registers 7

    .line 2356
    sget-object v0, Lcom/uc/crashsdk/e;->p:Ljava/lang/Object;

    monitor-enter v0

    .line 2358
    :try_start_3
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 2359
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_66

    if-nez p0, :cond_16

    .line 2361
    :try_start_e
    invoke-virtual {v1}, Ljava/io/File;->createNewFile()Z
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_11} :catch_12
    .catchall {:try_start_e .. :try_end_11} :catchall_66

    goto :goto_16

    :catch_12
    move-exception p0

    .line 2362
    :try_start_13
    invoke-static {p0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V
    :try_end_16
    .catchall {:try_start_13 .. :try_end_16} :catchall_66

    :cond_16
    :goto_16
    const/4 p0, 0x0

    const/4 v2, 0x0

    .line 2370
    :try_start_18
    new-instance v3, Ljava/io/RandomAccessFile;

    const-string v4, "rw"

    invoke-direct {v3, v1, v4}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v1
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_23} :catch_26
    .catchall {:try_start_18 .. :try_end_23} :catchall_24

    goto :goto_2b

    :catchall_24
    move-exception p1

    goto :goto_62

    :catch_26
    move-exception v1

    .line 2371
    :try_start_27
    invoke-static {v1}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V
    :try_end_2a
    .catch Ljava/lang/Exception; {:try_start_27 .. :try_end_2a} :catch_57
    .catchall {:try_start_27 .. :try_end_2a} :catchall_24

    move-object v1, p0

    :goto_2b
    if-eqz v1, :cond_39

    .line 2378
    :try_start_2d
    invoke-virtual {v1}, Ljava/nio/channels/FileChannel;->lock()Ljava/nio/channels/FileLock;

    move-result-object p0
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_2d .. :try_end_31} :catch_32
    .catchall {:try_start_2d .. :try_end_31} :catchall_60

    goto :goto_39

    :catch_32
    move-exception v3

    .line 2380
    :try_start_33
    invoke-static {v3}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V
    :try_end_36
    .catch Ljava/lang/Exception; {:try_start_33 .. :try_end_36} :catch_37
    .catchall {:try_start_33 .. :try_end_36} :catchall_60

    goto :goto_39

    :catch_37
    move-exception p0

    goto :goto_5a

    .line 2385
    :cond_39
    :goto_39
    :try_start_39
    invoke-virtual {p1}, Lcom/uc/crashsdk/a/e;->a()Z

    move-result v2
    :try_end_3d
    .catchall {:try_start_39 .. :try_end_3d} :catchall_4b

    if-eqz p0, :cond_47

    .line 2389
    :try_start_3f
    invoke-virtual {p0}, Ljava/nio/channels/FileLock;->release()V
    :try_end_42
    .catch Ljava/lang/Exception; {:try_start_3f .. :try_end_42} :catch_43
    .catchall {:try_start_3f .. :try_end_42} :catchall_60

    goto :goto_47

    :catch_43
    move-exception p0

    .line 2390
    :try_start_44
    invoke-static {p0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V
    :try_end_47
    .catch Ljava/lang/Exception; {:try_start_44 .. :try_end_47} :catch_37
    .catchall {:try_start_44 .. :try_end_47} :catchall_60

    .line 2398
    :cond_47
    :goto_47
    :try_start_47
    invoke-static {v1}, Lcom/uc/crashsdk/a/g;->a(Ljava/io/Closeable;)V
    :try_end_4a
    .catchall {:try_start_47 .. :try_end_4a} :catchall_66

    goto :goto_5e

    :catchall_4b
    move-exception p1

    if-eqz p0, :cond_56

    .line 2389
    :try_start_4e
    invoke-virtual {p0}, Ljava/nio/channels/FileLock;->release()V
    :try_end_51
    .catch Ljava/lang/Exception; {:try_start_4e .. :try_end_51} :catch_52
    .catchall {:try_start_4e .. :try_end_51} :catchall_60

    goto :goto_56

    :catch_52
    move-exception p0

    .line 2390
    :try_start_53
    invoke-static {p0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    .line 2392
    :cond_56
    :goto_56
    throw p1
    :try_end_57
    .catch Ljava/lang/Exception; {:try_start_53 .. :try_end_57} :catch_37
    .catchall {:try_start_53 .. :try_end_57} :catchall_60

    :catch_57
    move-exception p1

    move-object v1, p0

    move-object p0, p1

    .line 2395
    :goto_5a
    :try_start_5a
    invoke-static {p0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V
    :try_end_5d
    .catchall {:try_start_5a .. :try_end_5d} :catchall_60

    goto :goto_47

    .line 2400
    :goto_5e
    :try_start_5e
    monitor-exit v0

    return v2

    :catchall_60
    move-exception p1

    move-object p0, v1

    .line 2398
    :goto_62
    invoke-static {p0}, Lcom/uc/crashsdk/a/g;->a(Ljava/io/Closeable;)V

    throw p1

    :catchall_66
    move-exception p0

    .line 2400
    monitor-exit v0
    :try_end_68
    .catchall {:try_start_5e .. :try_end_68} :catchall_66

    throw p0
.end method

.method private static a(Ljava/lang/String;Lcom/uc/crashsdk/e$d;)Z
    .registers 9

    .line 2456
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/16 p0, 0x40

    const/4 v1, 0x0

    .line 2457
    invoke-static {v0, p0, v1}, Lcom/uc/crashsdk/a/g;->a(Ljava/io/File;IZ)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_f

    return v1

    :cond_f
    const/4 v0, 0x1

    :try_start_10
    const-string v1, "(\\d+)\\s+(\\d+)\\s+(\\d+)\\s+(\\d+)"

    .line 2462
    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 2463
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_5c

    .line 2464
    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v1

    .line 2466
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sub-long/2addr v3, v1

    const-wide/32 v5, 0x5265c00

    cmp-long v3, v3, v5

    if-gez v3, :cond_5c

    const/4 v3, 0x2

    .line 2467
    invoke-virtual {p0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v3

    iput-wide v3, p1, Lcom/uc/crashsdk/e$d;->b:J

    const/4 v3, 0x3

    .line 2468
    invoke-virtual {p0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    iput v3, p1, Lcom/uc/crashsdk/e$d;->c:I

    const/4 v3, 0x4

    .line 2469
    invoke-virtual {p0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    iput p0, p1, Lcom/uc/crashsdk/e$d;->d:I

    .line 2470
    iput-wide v1, p1, Lcom/uc/crashsdk/e$d;->a:J
    :try_end_57
    .catchall {:try_start_10 .. :try_end_57} :catchall_58

    goto :goto_5c

    :catchall_58
    move-exception p0

    .line 2473
    invoke-static {p0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    :cond_5c
    :goto_5c
    return v0
.end method

.method static a(Ljava/lang/String;Ljava/lang/String;Z)Z
    .registers 5

    .line 2759
    invoke-static {p1}, Lcom/uc/crashsdk/e;->o(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1b

    const/4 v0, 0x1

    .line 2760
    invoke-static {p0, p1, v0, p2}, Lcom/uc/crashsdk/a/h;->a(Ljava/lang/String;Ljava/lang/String;ZZ)Z

    .line 2761
    sget-object p0, Ljava/util/Locale;->US:Ljava/util/Locale;

    new-array p2, v0, [Ljava/lang/Object;

    aput-object p1, p2, v1

    const-string p1, "Custom log \'%s\' has reach max count!"

    invoke-static {p0, p1, p2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/uc/crashsdk/a/a;->b(Ljava/lang/String;)V

    return v0

    :cond_1b
    return v1
.end method

.method public static a(Ljava/lang/StringBuffer;Ljava/lang/String;JLjava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/lang/String;)Z
    .registers 29
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/StringBuffer;",
            "Ljava/lang/String;",
            "J",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")Z"
        }
    .end annotation

    move-object/from16 v0, p1

    .line 2657
    sget-object v1, Lcom/uc/crashsdk/e;->c:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    const/4 v12, 0x0

    if-eqz v1, :cond_1e

    .line 2658
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Processing java crash, skip generate custom log: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/uc/crashsdk/a/a;->b(Ljava/lang/String;)V

    return v12

    .line 2662
    :cond_1e
    sget-boolean v1, Lcom/uc/crashsdk/e;->ag:Z

    if-nez v1, :cond_2b

    invoke-static {}, Lcom/uc/crashsdk/b;->L()Z

    move-result v1

    if-eqz v1, :cond_29

    goto :goto_2b

    :cond_29
    move v14, v12

    goto :goto_2c

    :cond_2b
    :goto_2b
    const/4 v14, 0x1

    :goto_2c
    if-nez v14, :cond_3e

    .line 2663
    invoke-static {}, Lcom/uc/crashsdk/a/d;->e()Z

    move-result v1

    if-nez v1, :cond_3e

    const-string v0, "DEBUG"

    .line 2664
    invoke-static {}, Lcom/uc/crashsdk/a/d;->b()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/uc/crashsdk/a/a;->c(Ljava/lang/String;Ljava/lang/String;)V

    return v12

    .line 2668
    :cond_3e
    invoke-static/range {p1 .. p1}, Lcom/uc/crashsdk/e;->d(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_59

    const-string v1, "DEBUG"

    .line 2669
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "custom log sample miss: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/uc/crashsdk/a/a;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v12

    .line 2673
    :cond_59
    invoke-static {}, Lcom/uc/crashsdk/e;->aa()Z

    move-result v1

    if-eqz v1, :cond_72

    .line 2674
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Processing native crash, skip generate custom log: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/uc/crashsdk/a/a;->b(Ljava/lang/String;)V

    return v12

    :cond_72
    if-eqz p0, :cond_131

    if-nez v0, :cond_78

    goto/16 :goto_131

    .line 2682
    :cond_78
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/uc/crashsdk/g;->X()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 2683
    invoke-static/range {p1 .. p1}, Lcom/uc/crashsdk/e;->k(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    const-wide/16 v1, 0x20

    and-long v1, p2, v1

    const-wide/16 v16, 0x0

    cmp-long v1, v1, v16

    if-eqz v1, :cond_9d

    const/4 v11, 0x1

    goto :goto_9e

    :cond_9d
    move v11, v12

    :goto_9e
    if-eqz v14, :cond_c9

    .line 2687
    sget-boolean v1, Lcom/uc/crashsdk/b;->d:Z

    if-eqz v1, :cond_ab

    const-string v1, "custom"

    .line 2692
    invoke-static {v15, v1, v0, v11}, Lcom/uc/crashsdk/JNIBridge;->nativeClientCreateConnection(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)J

    move-result-wide v1

    goto :goto_ad

    :cond_ab
    move-wide/from16 v1, v16

    :goto_ad
    cmp-long v3, v1, v16

    if-nez v3, :cond_c6

    const-string v1, "DEBUG"

    .line 2697
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "skip custom log: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/uc/crashsdk/a/a;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v12

    :cond_c6
    move-wide/from16 v18, v1

    goto :goto_dc

    .line 2701
    :cond_c9
    invoke-static {}, Lcom/uc/crashsdk/e;->h()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0, v11}, Lcom/uc/crashsdk/e;->a(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_d4

    return v12

    .line 2705
    :cond_d4
    invoke-static {}, Lcom/uc/crashsdk/g;->a()V

    .line 2706
    invoke-static {v12}, Lcom/uc/crashsdk/e;->a(Z)V

    move-wide/from16 v18, v16

    .line 2710
    :goto_dc
    sget-object v20, Lcom/uc/crashsdk/e;->q:Ljava/lang/Object;

    monitor-enter v20

    move-object v1, v15

    move-wide/from16 v2, v18

    move-object/from16 v4, p0

    move-object/from16 v5, p1

    move-wide/from16 v6, p2

    move-object/from16 v8, p4

    move-object/from16 v9, p5

    move-object/from16 v10, p6

    move v13, v11

    move-object/from16 v11, p7

    .line 2714
    :try_start_f1
    invoke-static/range {v1 .. v11}, Lcom/uc/crashsdk/e;->a(Ljava/lang/String;JLjava/lang/StringBuffer;Ljava/lang/String;JLjava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/lang/String;)Z

    move-result v1

    .line 2717
    monitor-exit v20
    :try_end_f6
    .catchall {:try_start_f1 .. :try_end_f6} :catchall_12e

    if-eqz v1, :cond_101

    if-nez v14, :cond_101

    .line 2720
    invoke-static {}, Lcom/uc/crashsdk/e;->h()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v0, v13}, Lcom/uc/crashsdk/e;->b(Ljava/lang/String;Ljava/lang/String;Z)V

    :cond_101
    cmp-long v2, v18, v16

    if-eqz v2, :cond_108

    .line 2724
    invoke-static/range {v18 .. v19}, Lcom/uc/crashsdk/JNIBridge;->nativeClientCloseConnection(J)V

    :cond_108
    if-nez v1, :cond_10b

    return v12

    :cond_10b
    if-nez v14, :cond_110

    .line 2733
    invoke-static {v15}, Lcom/uc/crashsdk/e;->r(Ljava/lang/String;)V

    :cond_110
    if-nez v14, :cond_11a

    .line 2739
    invoke-static {v15}, Lcom/uc/crashsdk/e;->m(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2740
    invoke-static {v1}, Lcom/uc/crashsdk/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 2743
    :cond_11a
    invoke-static {v15, v0}, Lcom/uc/crashsdk/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v13, :cond_12c

    if-nez v14, :cond_12c

    const/4 v1, 0x1

    .line 2748
    :try_start_122
    invoke-static {v1, v12}, Lcom/uc/crashsdk/e;->a(ZZ)Z
    :try_end_125
    .catchall {:try_start_122 .. :try_end_125} :catchall_126

    goto :goto_12d

    :catchall_126
    move-exception v0

    move-object v2, v0

    .line 2749
    invoke-static {v2}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    goto :goto_12d

    :cond_12c
    const/4 v1, 0x1

    :goto_12d
    return v1

    :catchall_12e
    move-exception v0

    .line 2717
    :try_start_12f
    monitor-exit v20
    :try_end_130
    .catchall {:try_start_12f .. :try_end_130} :catchall_12e

    throw v0

    :cond_131
    :goto_131
    return v12
.end method

.method public static a(ZZ)Z
    .registers 8

    .line 2256
    sget-boolean v0, Lcom/uc/crashsdk/e;->d:Z

    const/4 v1, 0x1

    if-nez v0, :cond_e

    .line 2257
    sget-boolean v0, Lcom/uc/crashsdk/b;->d:Z

    if-eqz v0, :cond_c

    .line 2258
    invoke-static {v1, v1}, Lcom/uc/crashsdk/JNIBridge;->set(IZ)J

    .line 2260
    :cond_c
    sput-boolean v1, Lcom/uc/crashsdk/e;->d:Z

    :cond_e
    const/4 v0, 0x0

    .line 2264
    :try_start_f
    invoke-static {}, Lcom/uc/crashsdk/e;->k()Ljava/lang/String;

    move-result-object v2

    .line 2265
    invoke-static {v2}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/String;)Z

    move-result v3
    :try_end_17
    .catchall {:try_start_f .. :try_end_17} :catchall_58

    const-string v4, "crashsdk"

    if-eqz v3, :cond_21

    :try_start_1b
    const-string p0, "CrashHandler url is empty!"

    .line 2266
    invoke-static {v4, p0}, Lcom/uc/crashsdk/a/a;->a(Ljava/lang/String;Ljava/lang/String;)V

    return v0

    .line 2270
    :cond_21
    new-instance v3, Lcom/uc/crashsdk/a/e;

    const/4 v5, 0x3

    new-array v5, v5, [Ljava/lang/Object;

    aput-object v2, v5, v0

    .line 2272
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    aput-object p1, v5, v1

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const/4 v2, 0x2

    aput-object p1, v5, v2

    const/16 p1, 0x196

    invoke-direct {v3, p1, v5}, Lcom/uc/crashsdk/a/e;-><init>(I[Ljava/lang/Object;)V

    .line 2277
    invoke-static {p0, v3}, Lcom/uc/crashsdk/a/f;->a(ILjava/lang/Runnable;)Z

    move-result p1

    if-eqz p1, :cond_57

    if-eqz p0, :cond_57

    .line 2280
    sget-object p0, Lcom/uc/crashsdk/e;->o:Landroid/os/ConditionVariable;

    invoke-virtual {p0}, Landroid/os/ConditionVariable;->close()V

    const-wide/16 v2, 0xbb8

    .line 2281
    invoke-virtual {p0, v2, v3}, Landroid/os/ConditionVariable;->block(J)Z

    move-result p0

    xor-int/2addr p0, v1

    if-eqz p0, :cond_57

    const-string/jumbo p0, "timeout to wait for uploading"

    .line 2283
    invoke-static {v4, p0}, Lcom/uc/crashsdk/a/a;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_56
    .catchall {:try_start_1b .. :try_end_56} :catchall_58

    return v0

    :cond_57
    return v1

    :catchall_58
    move-exception p0

    .line 2288
    invoke-static {p0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    return v0
.end method

.method private static aa()Z
    .registers 1

    .line 3833
    sget-boolean v0, Lcom/uc/crashsdk/b;->d:Z

    if-eqz v0, :cond_c

    invoke-static {}, Lcom/uc/crashsdk/JNIBridge;->nativeIsCrashing()Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x1

    return v0

    :cond_c
    const/4 v0, 0x0

    return v0
.end method

.method private static ab()V
    .registers 16

    .line 4268
    invoke-static {}, Lcom/uc/crashsdk/g;->Y()Ljava/lang/String;

    move-result-object v0

    .line 4269
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 4270
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_10

    return-void

    .line 4275
    :cond_10
    :try_start_10
    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    if-nez v1, :cond_17

    return-void

    .line 4279
    :cond_17
    array-length v2, v1

    const/16 v3, 0x96

    if-gt v2, v3, :cond_1d

    return-void

    .line 4283
    :cond_1d
    new-instance v2, Lcom/uc/crashsdk/e$b;

    const/4 v4, 0x0

    invoke-direct {v2, v4}, Lcom/uc/crashsdk/e$b;-><init>(B)V

    invoke-static {v1, v2}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 4285
    array-length v2, v1

    sub-int/2addr v2, v3

    if-gez v2, :cond_2b

    move v2, v4

    .line 4293
    :cond_2b
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    move v3, v4

    move v7, v3

    move v8, v7

    .line 4294
    :goto_32
    array-length v9, v1

    if-ge v3, v9, :cond_61

    .line 4295
    aget-object v9, v1, v3

    const/4 v10, 0x1

    if-ge v3, v2, :cond_3c

    move v11, v10

    goto :goto_3d

    :cond_3c
    move v11, v4

    :goto_3d
    if-nez v11, :cond_4d

    .line 4299
    invoke-virtual {v9}, Ljava/io/File;->lastModified()J

    move-result-wide v12
    :try_end_43
    .catchall {:try_start_10 .. :try_end_43} :catchall_7e

    sub-long v12, v5, v12

    const-wide/32 v14, 0x19bfcc00

    cmp-long v12, v12, v14

    if-ltz v12, :cond_4d

    move v11, v10

    :cond_4d
    if-eqz v11, :cond_61

    .line 4306
    :try_start_4f
    invoke-virtual {v9}, Ljava/io/File;->delete()Z
    :try_end_52
    .catchall {:try_start_4f .. :try_end_52} :catchall_56

    add-int/lit8 v7, v7, 0x1

    move v8, v4

    goto :goto_5b

    :catchall_56
    move-exception v9

    add-int/2addr v8, v10

    .line 4315
    :try_start_58
    invoke-static {v9}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    :goto_5b
    const/4 v9, 0x3

    if-ge v8, v9, :cond_61

    add-int/lit8 v3, v3, 0x1

    goto :goto_32

    .line 4324
    :cond_61
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Removed "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " logs in "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/uc/crashsdk/a/a;->a(Ljava/lang/String;)V
    :try_end_7d
    .catchall {:try_start_58 .. :try_end_7d} :catchall_7e

    return-void

    :catchall_7e
    move-exception v0

    .line 4325
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method static b(Ljava/io/OutputStream;Ljava/lang/String;I)I
    .registers 13

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 1514
    :try_start_2
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1515
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3
    :try_end_b
    .catchall {:try_start_2 .. :try_end_b} :catchall_9f

    const/4 v4, 0x1

    const-string v5, "UTF-8"

    if-eqz v3, :cond_57

    .line 1516
    :try_start_10
    invoke-static {}, Lcom/uc/crashsdk/e;->R()[B

    move-result-object p1

    if-nez p1, :cond_23

    const-string p1, "(alloc buffer failed!)\n"

    .line 1518
    invoke-virtual {p1, v5}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write([B)V
    :try_end_1f
    .catchall {:try_start_10 .. :try_end_1f} :catchall_9f

    .line 1519
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/io/Closeable;)V

    return v1

    .line 1521
    :cond_23
    :try_start_23
    new-instance v3, Ljava/io/DataInputStream;

    new-instance v6, Ljava/io/FileInputStream;

    invoke-direct {v6, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v3, v6}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_2d
    .catchall {:try_start_23 .. :try_end_2d} :catchall_9f

    move v0, v1

    move v2, v0

    move v6, v2

    .line 1525
    :cond_30
    :goto_30
    :try_start_30
    invoke-virtual {v3, p1}, Ljava/io/DataInputStream;->read([B)I

    move-result v7

    const/4 v8, -0x1

    if-eq v7, v8, :cond_76

    add-int/2addr v0, v7

    sub-int v8, p2, v2

    add-int/lit8 v9, v8, 0x20

    if-le v7, v9, :cond_3f

    goto :goto_40

    :cond_3f
    move v8, v7

    :goto_40
    if-lez v8, :cond_48

    if-nez v6, :cond_48

    .line 1532
    invoke-virtual {p0, p1, v1, v8}, Ljava/io/OutputStream;->write([BII)V
    :try_end_47
    .catchall {:try_start_30 .. :try_end_47} :catchall_53

    add-int/2addr v2, v8

    :cond_48
    if-nez v6, :cond_30

    if-lt v8, v7, :cond_51

    if-lt v2, p2, :cond_4f

    goto :goto_51

    :cond_4f
    move v6, v1

    goto :goto_30

    :cond_51
    :goto_51
    move v6, v4

    goto :goto_30

    :catchall_53
    move-exception p1

    move v1, v2

    move-object v0, v3

    goto :goto_a0

    .line 1540
    :cond_57
    :try_start_57
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v2, "file: \'"

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\' not exists!\n"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v5}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write([B)V
    :try_end_73
    .catchall {:try_start_57 .. :try_end_73} :catchall_9f

    move-object v3, v0

    move v0, v1

    move v2, v0

    :cond_76
    if-lez v2, :cond_81

    :try_start_78
    const-string p1, "\n"

    .line 1543
    invoke-virtual {p1, v5}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write([B)V

    :cond_81
    if-ge v2, v0, :cond_9b

    .line 1547
    sget-object p1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string p2, "(truncated %d bytes)\n"

    new-array v4, v4, [Ljava/lang/Object;

    sub-int/2addr v0, v2

    .line 1548
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v4, v1

    .line 1547
    invoke-static {p1, p2, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 1548
    invoke-virtual {p1, v5}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    .line 1547
    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write([B)V
    :try_end_9b
    .catchall {:try_start_78 .. :try_end_9b} :catchall_53

    .line 1553
    :cond_9b
    invoke-static {v3}, Lcom/uc/crashsdk/a/g;->a(Ljava/io/Closeable;)V

    goto :goto_a7

    :catchall_9f
    move-exception p1

    .line 1550
    :goto_a0
    :try_start_a0
    invoke-static {p1, p0}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Throwable;Ljava/io/OutputStream;)V
    :try_end_a3
    .catchall {:try_start_a0 .. :try_end_a3} :catchall_ab

    .line 1553
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/io/Closeable;)V

    move v2, v1

    .line 1555
    :goto_a7
    invoke-static {p0}, Lcom/uc/crashsdk/e;->a(Ljava/io/OutputStream;)V

    return v2

    :catchall_ab
    move-exception p0

    .line 1553
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/io/Closeable;)V

    throw p0
.end method

.method static b()J
    .registers 4

    .line 144
    sget-wide v0, Lcom/uc/crashsdk/e;->g:J

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-nez v0, :cond_14

    const-string v0, "local"

    .line 145
    invoke-static {v0}, Lcom/uc/crashsdk/b;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/uc/crashsdk/e;->h(Ljava/lang/String;)J

    move-result-wide v0

    sput-wide v0, Lcom/uc/crashsdk/e;->g:J

    .line 147
    :cond_14
    sget-wide v0, Lcom/uc/crashsdk/e;->g:J

    return-wide v0
.end method

.method private static b(Ljava/lang/String;ZZ)Ljava/lang/String;
    .registers 3

    if-eqz p1, :cond_b

    .line 2606
    :try_start_2
    invoke-static {p0}, Lcom/uc/crashsdk/e;->m(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_6
    .catchall {:try_start_2 .. :try_end_6} :catchall_7

    goto :goto_b

    :catchall_7
    move-exception p1

    .line 2607
    invoke-static {p1}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    :cond_b
    :goto_b
    if-eqz p2, :cond_16

    .line 2613
    :try_start_d
    invoke-static {p0}, Lcom/uc/crashsdk/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_11
    .catchall {:try_start_d .. :try_end_11} :catchall_12

    goto :goto_16

    :catchall_12
    move-exception p1

    .line 2614
    invoke-static {p1}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    :cond_16
    :goto_16
    return-object p0
.end method

.method public static b(I)V
    .registers 4

    .line 4256
    new-instance v0, Lcom/uc/crashsdk/a/e;

    const/16 v1, 0x19a

    invoke-direct {v0, v1}, Lcom/uc/crashsdk/a/e;-><init>(I)V

    mul-int/lit16 p0, p0, 0x3e8

    int-to-long v1, p0

    const/4 p0, 0x0

    invoke-static {p0, v0, v1, v2}, Lcom/uc/crashsdk/a/f;->a(ILjava/lang/Runnable;J)Z

    return-void
.end method

.method public static b(Landroid/content/Context;)V
    .registers 6

    .line 3746
    invoke-static {}, Lcom/uc/crashsdk/g;->M()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 3751
    :cond_7
    :try_start_7
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.intent.action.BATTERY_CHANGED"

    .line 3752
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.BATTERY_LOW"

    .line 3753
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.BATTERY_OKAY"

    .line 3754
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 3755
    sget-object v1, Lcom/uc/crashsdk/e;->Q:Lcom/uc/crashsdk/e$c;

    const/4 v2, 0x1

    .line 3756
    invoke-static {v2}, Lcom/uc/crashsdk/a/f;->a(I)Landroid/os/Handler;

    move-result-object v3

    const/4 v4, 0x0

    .line 3755
    invoke-virtual {p0, v1, v0, v4, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 3757
    sput-boolean v2, Lcom/uc/crashsdk/e;->R:Z
    :try_end_28
    .catchall {:try_start_7 .. :try_end_28} :catchall_29

    return-void

    :catchall_29
    move-exception p0

    .line 3758
    invoke-static {p0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method private static b(Lcom/uc/crashsdk/e$a;)V
    .registers 3

    const/4 v0, 0x0

    .line 1463
    sput-boolean v0, Lcom/uc/crashsdk/e;->h:Z

    .line 1465
    :try_start_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "LOG_END"

    invoke-static {v1}, Lcom/uc/crashsdk/e;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UTF-8"

    .line 1466
    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/uc/crashsdk/e$a;->write([B)V
    :try_end_25
    .catchall {:try_start_3 .. :try_end_25} :catchall_26

    goto :goto_2a

    :catchall_26
    move-exception p0

    .line 1467
    invoke-static {p0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    :goto_2a
    const/4 p0, 0x1

    .line 1470
    sput-boolean p0, Lcom/uc/crashsdk/e;->h:Z

    return-void
.end method

.method private static b(Ljava/io/OutputStream;)V
    .registers 12

    const-string v0, "-b"

    const-string v1, "UTF-8"

    const/4 v2, 0x1

    const/4 v3, 0x0

    :try_start_6
    const-string v4, "logcat:\n"

    .line 952
    invoke-virtual {v4, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v4

    invoke-virtual {p0, v4}, Ljava/io/OutputStream;->write([B)V

    .line 953
    invoke-static {}, Lcom/uc/crashsdk/g;->n()I

    move-result v4
    :try_end_13
    .catchall {:try_start_6 .. :try_end_13} :catchall_e6

    if-gtz v4, :cond_2a

    :try_start_15
    const-string v0, "[DEBUG] custom java logcat lines count is 0!\n"

    .line 955
    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/io/OutputStream;->write([B)V
    :try_end_1e
    .catchall {:try_start_15 .. :try_end_1e} :catchall_1f

    goto :goto_23

    :catchall_1f
    move-exception v0

    .line 956
    :try_start_20
    invoke-static {v0, p0}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Throwable;Ljava/io/OutputStream;)V

    .line 959
    :goto_23
    invoke-static {p0}, Lcom/uc/crashsdk/e;->a(Ljava/io/OutputStream;)V
    :try_end_26
    .catchall {:try_start_20 .. :try_end_26} :catchall_e6

    .line 1014
    invoke-static {v3}, Lcom/uc/crashsdk/a/g;->a(Ljava/io/Closeable;)V

    return-void

    .line 963
    :cond_2a
    :try_start_2a
    invoke-static {}, Lcom/uc/crashsdk/g;->n()I

    move-result v4

    .line 966
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v5

    const/16 v6, 0xa

    new-array v6, v6, [Ljava/lang/String;

    const-string v7, "logcat"

    const/4 v8, 0x0

    aput-object v7, v6, v8

    const-string v7, "-d"

    aput-object v7, v6, v2

    const/4 v7, 0x2

    aput-object v0, v6, v7

    const-string v9, "events"

    const/4 v10, 0x3

    aput-object v9, v6, v10

    const/4 v9, 0x4

    aput-object v0, v6, v9

    const-string v0, "main"

    const/4 v9, 0x5

    aput-object v0, v6, v9

    const-string v0, "-v"

    const/4 v9, 0x6

    aput-object v0, v6, v9

    const-string/jumbo v0, "threadtime"

    const/4 v9, 0x7

    aput-object v0, v6, v9

    const-string v0, "-t"

    const/16 v9, 0x8

    aput-object v0, v6, v9

    .line 968
    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    const/16 v9, 0x9

    aput-object v0, v6, v9

    .line 966
    invoke-virtual {v5, v6}, Ljava/lang/Runtime;->exec([Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v0

    .line 969
    new-instance v5, Ljava/io/InputStreamReader;

    invoke-virtual {v0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-direct {v5, v0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    .line 970
    invoke-static {v5}, Lcom/uc/crashsdk/e;->a(Ljava/io/InputStreamReader;)Ljava/io/BufferedReader;

    move-result-object v3
    :try_end_79
    .catchall {:try_start_2a .. :try_end_79} :catchall_e6

    if-nez v3, :cond_90

    :try_start_7b
    const-string v0, "[DEBUG] alloc buffer failed!\n"

    .line 973
    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/io/OutputStream;->write([B)V
    :try_end_84
    .catchall {:try_start_7b .. :try_end_84} :catchall_85

    goto :goto_89

    :catchall_85
    move-exception v0

    .line 974
    :try_start_86
    invoke-static {v0, p0}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Throwable;Ljava/io/OutputStream;)V

    .line 977
    :goto_89
    invoke-static {p0}, Lcom/uc/crashsdk/e;->a(Ljava/io/OutputStream;)V
    :try_end_8c
    .catchall {:try_start_86 .. :try_end_8c} :catchall_e6

    .line 1014
    invoke-static {v3}, Lcom/uc/crashsdk/a/g;->a(Ljava/io/Closeable;)V

    return-void

    .line 982
    :cond_90
    :try_start_90
    sput-boolean v8, Lcom/uc/crashsdk/e;->h:Z

    move v0, v8

    move v5, v0

    .line 986
    :cond_94
    :goto_94
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_c1

    add-int/lit8 v0, v0, 0x1

    if-ge v5, v4, :cond_94

    const-string v9, " I auditd "

    .line 991
    invoke-virtual {v6, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_94

    const-string v9, " I liblog "

    .line 992
    invoke-virtual {v6, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_94

    .line 993
    invoke-virtual {v6, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v6

    invoke-virtual {p0, v6}, Ljava/io/OutputStream;->write([B)V

    const-string v6, "\n"

    .line 994
    invoke-virtual {v6, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v6

    invoke-virtual {p0, v6}, Ljava/io/OutputStream;->write([B)V
    :try_end_be
    .catchall {:try_start_90 .. :try_end_be} :catchall_e6

    add-int/lit8 v5, v5, 0x1

    goto :goto_94

    .line 999
    :cond_c1
    :try_start_c1
    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v6, "[DEBUG] Read %d lines, wrote %d lines.\n"

    new-array v7, v7, [Ljava/lang/Object;

    .line 1001
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v7, v8

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v7, v2

    .line 999
    invoke-static {v4, v6, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 1001
    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    .line 999
    invoke-virtual {p0, v0}, Ljava/io/OutputStream;->write([B)V
    :try_end_de
    .catchall {:try_start_c1 .. :try_end_de} :catchall_df

    goto :goto_e3

    :catchall_df
    move-exception v0

    .line 1002
    :try_start_e0
    invoke-static {v0, p0}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Throwable;Ljava/io/OutputStream;)V

    .line 1005
    :goto_e3
    sput-boolean v2, Lcom/uc/crashsdk/e;->h:Z
    :try_end_e5
    .catchall {:try_start_e0 .. :try_end_e5} :catchall_e6

    goto :goto_ec

    :catchall_e6
    move-exception v0

    .line 1011
    :try_start_e7
    sput-boolean v2, Lcom/uc/crashsdk/e;->h:Z

    .line 1012
    invoke-static {v0, p0}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Throwable;Ljava/io/OutputStream;)V
    :try_end_ec
    .catchall {:try_start_e7 .. :try_end_ec} :catchall_f3

    .line 1014
    :goto_ec
    invoke-static {v3}, Lcom/uc/crashsdk/a/g;->a(Ljava/io/Closeable;)V

    .line 1017
    invoke-static {p0}, Lcom/uc/crashsdk/e;->a(Ljava/io/OutputStream;)V

    return-void

    :catchall_f3
    move-exception p0

    .line 1014
    invoke-static {v3}, Lcom/uc/crashsdk/a/g;->a(Ljava/io/Closeable;)V

    throw p0
.end method

.method private static b(Ljava/io/OutputStream;Ljava/lang/String;Ljava/lang/String;)V
    .registers 19

    move-object/from16 v1, p0

    const-string v2, "\n"

    const-string v3, "UTF-8"

    :try_start_6
    const-string v0, "*** *** *** *** *** *** *** *** *** *** *** *** *** *** *** ***\n"

    .line 592
    invoke-virtual {v0, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/OutputStream;->write([B)V
    :try_end_f
    .catchall {:try_start_6 .. :try_end_f} :catchall_10

    goto :goto_14

    :catchall_10
    move-exception v0

    .line 593
    invoke-static {v0, v1}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Throwable;Ljava/io/OutputStream;)V

    :goto_14
    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x0

    const/4 v7, 0x1

    .line 600
    :try_start_18
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v8, "Basic Information: \'pid: %d/tid: %d/time: %s\'\n"

    new-array v9, v4, [Ljava/lang/Object;

    .line 602
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    aput-object v10, v9, v6

    .line 603
    invoke-static {}, Landroid/os/Process;->myTid()I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    aput-object v10, v9, v7

    .line 604
    invoke-static {}, Lcom/uc/crashsdk/e;->n()Ljava/lang/String;

    move-result-object v10

    aput-object v10, v9, v5

    .line 600
    invoke-static {v0, v8, v9}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 605
    invoke-virtual {v0, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/OutputStream;->write([B)V

    .line 607
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v8, "Cpu Information: \'abi: %s/processor: %s/hardware: %s\'\n"

    new-array v9, v4, [Ljava/lang/Object;

    .line 609
    invoke-static {}, Lcom/uc/crashsdk/e;->e()Ljava/lang/String;

    move-result-object v10

    aput-object v10, v9, v6

    sget-object v10, Lcom/uc/crashsdk/e;->l:Ljava/lang/String;

    invoke-static {v10}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_5a

    invoke-static {}, Lcom/uc/crashsdk/e;->T()V

    :cond_5a
    sget-object v10, Lcom/uc/crashsdk/e;->l:Ljava/lang/String;

    aput-object v10, v9, v7

    invoke-static {}, Lcom/uc/crashsdk/e;->f()Ljava/lang/String;

    move-result-object v10

    aput-object v10, v9, v5

    .line 607
    invoke-static {v0, v8, v9}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 610
    invoke-virtual {v0, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/OutputStream;->write([B)V
    :try_end_6f
    .catchall {:try_start_18 .. :try_end_6f} :catchall_70

    goto :goto_74

    :catchall_70
    move-exception v0

    .line 611
    invoke-static {v0, v1}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Throwable;Ljava/io/OutputStream;)V

    :goto_74
    const/4 v8, 0x4

    .line 616
    :try_start_75
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v9, "Mobile Information: \'model: %s/version: %s/sdk: %d\'\n"

    new-array v10, v4, [Ljava/lang/Object;

    sget-object v11, Landroid/os/Build;->MODEL:Ljava/lang/String;

    aput-object v11, v10, v6

    sget-object v11, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    aput-object v11, v10, v7

    sget v11, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 618
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    aput-object v11, v10, v5

    .line 616
    invoke-static {v0, v9, v10}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 619
    invoke-virtual {v0, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/OutputStream;->write([B)V

    .line 621
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v9, "Build fingerprint: \'"

    invoke-direct {v0, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v9, Landroid/os/Build;->FINGERPRINT:Ljava/lang/String;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v9, "\'\n"

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 622
    invoke-virtual {v0, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/OutputStream;->write([B)V

    .line 624
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v9, "Runtime Information: \'start: %s/maxheap: %s/primaryabi: %s/ground: %s\'\n"

    new-array v10, v8, [Ljava/lang/Object;

    new-instance v11, Ljava/util/Date;

    sget-wide v12, Lcom/uc/crashsdk/e;->b:J

    invoke-direct {v11, v12, v13}, Ljava/util/Date;-><init>(J)V

    .line 626
    invoke-static {v11}, Lcom/uc/crashsdk/e;->a(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v11

    aput-object v11, v10, v6

    .line 627
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Runtime;->maxMemory()J

    move-result-wide v11

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    aput-object v11, v10, v7

    .line 628
    invoke-static {}, Lcom/uc/crashsdk/a/g;->d()Ljava/lang/String;

    move-result-object v11

    aput-object v11, v10, v5

    .line 629
    invoke-static {}, Lcom/uc/crashsdk/b;->B()Z

    move-result v11

    if-eqz v11, :cond_e4

    const-string v11, "fg"

    goto :goto_e6

    :cond_e4
    const-string v11, "bg"

    :goto_e6
    aput-object v11, v10, v4

    .line 624
    invoke-static {v0, v9, v10}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 630
    invoke-virtual {v0, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/OutputStream;->write([B)V
    :try_end_f3
    .catchall {:try_start_75 .. :try_end_f3} :catchall_f4

    goto :goto_f8

    :catchall_f4
    move-exception v0

    .line 631
    invoke-static {v0, v1}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Throwable;Ljava/io/OutputStream;)V

    .line 636
    :goto_f8
    :try_start_f8
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v9, "Application Information: \'version: %s/subversion: %s/buildseq: %s/versioncode: %d\'\n"

    new-array v10, v8, [Ljava/lang/Object;

    .line 638
    invoke-static {}, Lcom/uc/crashsdk/g;->T()Ljava/lang/String;

    move-result-object v11

    aput-object v11, v10, v6

    invoke-static {}, Lcom/uc/crashsdk/g;->U()Ljava/lang/String;

    move-result-object v11

    aput-object v11, v10, v7

    .line 639
    invoke-static {}, Lcom/uc/crashsdk/g;->V()Ljava/lang/String;

    move-result-object v11

    aput-object v11, v10, v5

    invoke-static {}, Lcom/uc/crashsdk/a;->c()I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    aput-object v11, v10, v4

    .line 636
    invoke-static {v0, v9, v10}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 640
    invoke-virtual {v0, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/OutputStream;->write([B)V

    const-string v0, "0"

    .line 644
    sget-boolean v9, Lcom/uc/crashsdk/b;->d:Z
    :try_end_129
    .catchall {:try_start_f8 .. :try_end_129} :catchall_18a

    const-string v10, ""

    if-eqz v9, :cond_13c

    const/4 v0, 0x0

    const-wide/16 v11, 0x0

    .line 645
    :try_start_130
    invoke-static {v7, v11, v12, v0}, Lcom/uc/crashsdk/JNIBridge;->nativeGet(IJLjava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 646
    invoke-static {v5, v11, v12, v0}, Lcom/uc/crashsdk/JNIBridge;->nativeGet(IJLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v15, v9

    move-object v9, v0

    move-object v0, v15

    goto :goto_13d

    :cond_13c
    move-object v9, v10

    .line 648
    :goto_13d
    sget-object v11, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v12, "CrashSDK Information: \'version: %s/nativeseq: %s/javaseq: %s/arch: %s/target: %s\'\n"

    const/4 v13, 0x5

    new-array v13, v13, [Ljava/lang/Object;

    const-string v14, "3.3.2.2"

    aput-object v14, v13, v6

    aput-object v0, v13, v7

    const-string v0, "211215141717"

    aput-object v0, v13, v5

    aput-object v9, v13, v4

    const-string v0, "release"

    aput-object v0, v13, v8

    invoke-static {v11, v12, v13}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 652
    invoke-virtual {v0, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/OutputStream;->write([B)V

    if-nez p1, :cond_162

    goto :goto_164

    :cond_162
    move-object/from16 v10, p1

    :goto_164
    const/16 v0, 0x2f

    .line 655
    invoke-virtual {v10, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    add-int/2addr v0, v7

    .line 656
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Report Name: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 657
    invoke-virtual {v0, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/OutputStream;->write([B)V
    :try_end_189
    .catchall {:try_start_130 .. :try_end_189} :catchall_18a

    goto :goto_18e

    :catchall_18a
    move-exception v0

    .line 658
    invoke-static {v0, v1}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Throwable;Ljava/io/OutputStream;)V

    .line 663
    :goto_18e
    :try_start_18e
    sget-boolean v0, Lcom/uc/crashsdk/e;->ag:Z

    if-eqz v0, :cond_199

    const-string v0, "UUID"

    .line 665
    invoke-static {v0}, Lcom/uc/crashsdk/e;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_19b

    .line 667
    :cond_199
    sget-object v0, Lcom/uc/crashsdk/e;->B:Ljava/lang/String;

    :goto_19b
    const-string v4, "UUID: %s\n"

    new-array v5, v7, [Ljava/lang/Object;

    aput-object v0, v5, v6

    .line 669
    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/OutputStream;->write([B)V

    .line 671
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "Log Type: "

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v4, p2

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 672
    invoke-virtual {v0, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/OutputStream;->write([B)V
    :try_end_1c8
    .catchall {:try_start_18e .. :try_end_1c8} :catchall_1c9

    goto :goto_1cd

    :catchall_1c9
    move-exception v0

    .line 673
    invoke-static {v0, v1}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Throwable;Ljava/io/OutputStream;)V

    .line 678
    :goto_1cd
    :try_start_1cd
    invoke-static {}, Lcom/uc/crashsdk/b;->E()Ljava/lang/String;

    move-result-object v0

    .line 679
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1d9

    const-string v0, "(none)"

    .line 682
    :cond_1d9
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Activity: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 683
    invoke-virtual {v0, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/OutputStream;->write([B)V
    :try_end_1f3
    .catchall {:try_start_1cd .. :try_end_1f3} :catchall_1f4

    goto :goto_1f8

    :catchall_1f4
    move-exception v0

    .line 684
    invoke-static {v0, v1}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Throwable;Ljava/io/OutputStream;)V

    .line 688
    :goto_1f8
    invoke-static/range {p0 .. p0}, Lcom/uc/crashsdk/e;->a(Ljava/io/OutputStream;)V

    .line 692
    :try_start_1fb
    invoke-static {v1, v3}, Lcom/uc/crashsdk/a;->a(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 694
    sget-boolean v0, Lcom/uc/crashsdk/e;->ag:Z

    if-eqz v0, :cond_218

    .line 695
    sput-boolean v6, Lcom/uc/crashsdk/e;->h:Z

    const-string v0, "HEADER"

    .line 696
    invoke-static {v0}, Lcom/uc/crashsdk/e;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/OutputStream;->write([B)V

    .line 697
    sput-boolean v7, Lcom/uc/crashsdk/e;->h:Z
    :try_end_213
    .catchall {:try_start_1fb .. :try_end_213} :catchall_214

    goto :goto_218

    :catchall_214
    move-exception v0

    .line 699
    invoke-static {v0, v1}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Throwable;Ljava/io/OutputStream;)V

    .line 702
    :cond_218
    :goto_218
    invoke-static/range {p0 .. p0}, Lcom/uc/crashsdk/e;->a(Ljava/io/OutputStream;)V

    return-void
.end method

.method public static b(Ljava/lang/String;)V
    .registers 3

    .line 3102
    sget-object v0, Lcom/uc/crashsdk/e;->y:Ljava/lang/Object;

    monitor-enter v0

    .line 3103
    :try_start_3
    sput-object p0, Lcom/uc/crashsdk/e;->x:Ljava/lang/String;

    .line 3104
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "\n"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 3106
    invoke-static {}, Lcom/uc/crashsdk/b;->i()Ljava/lang/String;

    move-result-object v1

    .line 3105
    invoke-static {v1, p0}, Lcom/uc/crashsdk/a/b;->a(Ljava/lang/String;Ljava/lang/String;)Z

    .line 3107
    monitor-exit v0

    return-void

    :catchall_21
    move-exception p0

    monitor-exit v0
    :try_end_23
    .catchall {:try_start_3 .. :try_end_23} :catchall_21

    throw p0
.end method

.method private static b(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 3340
    :try_start_0
    invoke-static {}, Lcom/uc/crashsdk/e;->h()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, p1}, Lcom/uc/crashsdk/d;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_7
    .catchall {:try_start_0 .. :try_end_7} :catchall_8

    return-void

    :catchall_8
    move-exception p0

    .line 3341
    invoke-static {p0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method static b(Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 4

    const/4 v0, 0x0

    .line 2770
    invoke-static {p0, p1, v0, p2}, Lcom/uc/crashsdk/a/h;->a(Ljava/lang/String;Ljava/lang/String;ZZ)Z

    return-void
.end method

.method static b(Z)V
    .registers 4

    .line 2306
    :try_start_0
    invoke-static {}, Lcom/uc/crashsdk/g;->r()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_14

    .line 2307
    invoke-static {}, Lcom/uc/crashsdk/b;->F()Z

    move-result v0

    if-eqz v0, :cond_14

    sget-boolean v0, Lcom/uc/crashsdk/e;->d:Z

    if-nez v0, :cond_14

    move v0, v1

    goto :goto_15

    :cond_14
    move v0, v2

    :goto_15
    if-nez v0, :cond_1b

    .line 2310
    invoke-static {}, Lcom/uc/crashsdk/g;->s()Z

    move-result v0

    :cond_1b
    if-nez v0, :cond_1e

    return-void

    :cond_1e
    if-eqz p0, :cond_31

    .line 2319
    invoke-static {}, Lcom/uc/crashsdk/e;->k()Ljava/lang/String;

    move-result-object p0

    .line 2320
    invoke-static {p0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_30

    .line 2321
    invoke-static {}, Lcom/uc/crashsdk/e;->j()V

    .line 2322
    invoke-static {p0, v2, v2}, Lcom/uc/crashsdk/e;->a(Ljava/lang/String;ZZ)V

    :cond_30
    return-void

    .line 2325
    :cond_31
    invoke-static {v1, v2}, Lcom/uc/crashsdk/e;->a(ZZ)Z
    :try_end_34
    .catchall {:try_start_0 .. :try_end_34} :catchall_35

    return-void

    :catchall_35
    move-exception p0

    .line 2327
    invoke-static {p0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public static b(I[Ljava/lang/Object;)Z
    .registers 8

    const/16 v0, 0x1c3

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eq p0, v0, :cond_65

    const/16 v0, 0x1c4

    if-eq p0, v0, :cond_15

    .line 473
    sget-boolean p0, Lcom/uc/crashsdk/e;->a:Z

    if-eqz p0, :cond_f

    return v2

    :cond_f
    new-instance p0, Ljava/lang/AssertionError;

    invoke-direct {p0}, Ljava/lang/AssertionError;-><init>()V

    throw p0

    .line 466
    :cond_15
    sget-boolean p0, Lcom/uc/crashsdk/e;->a:Z

    if-nez p0, :cond_22

    if-eqz p1, :cond_1c

    goto :goto_22

    :cond_1c
    new-instance p0, Ljava/lang/AssertionError;

    invoke-direct {p0}, Ljava/lang/AssertionError;-><init>()V

    throw p0

    .line 467
    :cond_22
    :goto_22
    aget-object p0, p1, v2

    check-cast p0, Ljava/lang/String;

    .line 468
    aget-object p1, p1, v1

    check-cast p1, Lcom/uc/crashsdk/e$d;

    .line 469
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const/4 v3, 0x4

    new-array v3, v3, [Ljava/lang/Object;

    iget-wide v4, p1, Lcom/uc/crashsdk/e$d;->a:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    aput-object v4, v3, v2

    iget-wide v4, p1, Lcom/uc/crashsdk/e$d;->b:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    aput-object v2, v3, v1

    iget v1, p1, Lcom/uc/crashsdk/e$d;->c:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v3, v2

    iget p1, p1, Lcom/uc/crashsdk/e$d;->d:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v1, 0x3

    aput-object p1, v3, v1

    const-string p1, "%d %d %d %d"

    invoke-static {v0, p1, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p0

    invoke-static {v0, p0}, Lcom/uc/crashsdk/a/g;->a(Ljava/io/File;[B)Z

    move-result p0

    return p0

    .line 459
    :cond_65
    sget-boolean p0, Lcom/uc/crashsdk/e;->a:Z

    if-nez p0, :cond_72

    if-eqz p1, :cond_6c

    goto :goto_72

    :cond_6c
    new-instance p0, Ljava/lang/AssertionError;

    invoke-direct {p0}, Ljava/lang/AssertionError;-><init>()V

    throw p0

    .line 460
    :cond_72
    :goto_72
    aget-object p0, p1, v2

    check-cast p0, Ljava/lang/String;

    .line 461
    aget-object p1, p1, v1

    check-cast p1, Lcom/uc/crashsdk/e$d;

    .line 462
    invoke-static {p0, p1}, Lcom/uc/crashsdk/e;->a(Ljava/lang/String;Lcom/uc/crashsdk/e$d;)Z

    move-result p0

    return p0
.end method

.method private static b(Ljava/io/File;)Z
    .registers 5

    .line 2480
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x5f

    .line 2483
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    const/4 v1, 0x0

    if-gtz v0, :cond_e

    return v1

    :cond_e
    const/16 v2, 0x2e

    .line 2487
    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->indexOf(II)I

    move-result v2

    if-gtz v2, :cond_17

    return v1

    :cond_17
    const/4 v3, 0x1

    add-int/2addr v0, v3

    .line 2492
    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    const-string v0, "java"

    .line 2493
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_52

    const-string/jumbo v0, "ucebujava"

    .line 2494
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_52

    const-string v0, "jni"

    .line 2495
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_52

    const-string/jumbo v0, "ucebujni"

    .line 2496
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_52

    const-string/jumbo v0, "unexp"

    .line 2497
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_52

    const-string v0, "anr"

    .line 2498
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_51

    goto :goto_52

    :cond_51
    return v1

    :cond_52
    :goto_52
    return v3
.end method

.method static synthetic c(I)I
    .registers 1

    .line 60
    sput p0, Lcom/uc/crashsdk/e;->C:I

    return p0
.end method

.method static c()V
    .registers 1

    const/4 v0, 0x0

    .line 292
    sput-object v0, Lcom/uc/crashsdk/e;->i:Ljava/lang/String;

    return-void
.end method

.method private static c(Ljava/io/OutputStream;)V
    .registers 10

    const-string v0, "UTF-8"

    .line 1242
    sget-boolean v1, Lcom/uc/crashsdk/b;->d:Z

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_3d

    .line 1243
    invoke-static {}, Lcom/uc/crashsdk/b;->o()Ljava/lang/String;

    move-result-object v0

    .line 1244
    sput-boolean v2, Lcom/uc/crashsdk/e;->h:Z

    const/16 v1, 0x11

    .line 1245
    invoke-static {v1, v0}, Lcom/uc/crashsdk/JNIBridge;->cmd(ILjava/lang/String;)J

    move-result-wide v1

    const-wide/16 v4, 0x1

    cmp-long v1, v4, v1

    if-nez v1, :cond_3a

    .line 1246
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1248
    :try_start_1f
    invoke-static {v1}, Lcom/uc/crashsdk/a/g;->e(Ljava/io/File;)[B

    move-result-object v0

    if-eqz v0, :cond_2d

    .line 1250
    invoke-virtual {p0, v0}, Ljava/io/OutputStream;->write([B)V
    :try_end_28
    .catchall {:try_start_1f .. :try_end_28} :catchall_29

    goto :goto_2d

    :catchall_29
    move-exception v0

    .line 1252
    invoke-static {v0, p0}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Throwable;Ljava/io/OutputStream;)V

    .line 1256
    :cond_2d
    :goto_2d
    :try_start_2d
    invoke-virtual {v1}, Ljava/io/File;->delete()Z
    :try_end_30
    .catchall {:try_start_2d .. :try_end_30} :catchall_31

    goto :goto_35

    :catchall_31
    move-exception v0

    .line 1257
    invoke-static {v0, p0}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Throwable;Ljava/io/OutputStream;)V

    .line 1260
    :goto_35
    sput-boolean v3, Lcom/uc/crashsdk/e;->h:Z

    .line 1261
    invoke-static {p0}, Lcom/uc/crashsdk/e;->a(Ljava/io/OutputStream;)V

    .line 1263
    :cond_3a
    sput-boolean v3, Lcom/uc/crashsdk/e;->h:Z

    return-void

    :cond_3d
    const/4 v1, 0x0

    .line 1270
    :try_start_3e
    invoke-static {}, Lcom/uc/crashsdk/g;->J()I

    move-result v4
    :try_end_42
    .catchall {:try_start_3e .. :try_end_42} :catchall_7b

    .line 1271
    :try_start_42
    new-instance v5, Ljava/io/File;

    const-string v6, "/proc/self/fd"

    invoke-direct {v5, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1272
    invoke-virtual {v5}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_6f

    .line 1274
    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v6, "opened file count: %d, write limit: %d.\n"

    const/4 v7, 0x2

    new-array v7, v7, [Ljava/lang/Object;

    array-length v8, v1

    .line 1276
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v7, v2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v7, v3

    .line 1274
    invoke-static {v5, v6, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 1276
    invoke-virtual {v3, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v3

    .line 1274
    invoke-virtual {p0, v3}, Ljava/io/OutputStream;->write([B)V

    goto :goto_81

    :cond_6f
    const-string v3, "[DEBUG] listFiles failed!\n"

    .line 1278
    invoke-virtual {v3, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v3

    invoke-virtual {p0, v3}, Ljava/io/OutputStream;->write([B)V
    :try_end_78
    .catchall {:try_start_42 .. :try_end_78} :catchall_79

    goto :goto_81

    :catchall_79
    move-exception v3

    goto :goto_7e

    :catchall_7b
    move-exception v3

    const/16 v4, 0x384

    .line 1280
    :goto_7e
    invoke-static {v3, p0}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Throwable;Ljava/io/OutputStream;)V

    :goto_81
    if-eqz v1, :cond_c8

    .line 1286
    :try_start_83
    array-length v3, v1

    if-lt v3, v4, :cond_c8

    const-string v3, "opened files:\n"

    .line 1287
    invoke-virtual {v3, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v3

    invoke-virtual {p0, v3}, Ljava/io/OutputStream;->write([B)V

    .line 1289
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_94
    .catchall {:try_start_83 .. :try_end_94} :catchall_c4

    .line 1291
    :try_start_94
    array-length v4, v1

    :goto_95
    if-ge v2, v4, :cond_b8

    aget-object v5, v1, v2

    .line 1292
    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " -> "

    .line 1293
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1294
    invoke-virtual {v5}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\n"

    .line 1295
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_b1
    .catchall {:try_start_94 .. :try_end_b1} :catchall_b4

    add-int/lit8 v2, v2, 0x1

    goto :goto_95

    :catchall_b4
    move-exception v1

    .line 1297
    :try_start_b5
    invoke-static {v1, p0}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Throwable;Ljava/io/OutputStream;)V

    .line 1300
    :cond_b8
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/io/OutputStream;->write([B)V
    :try_end_c3
    .catchall {:try_start_b5 .. :try_end_c3} :catchall_c4

    goto :goto_c8

    :catchall_c4
    move-exception v0

    .line 1302
    invoke-static {v0, p0}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Throwable;Ljava/io/OutputStream;)V

    .line 1306
    :cond_c8
    :goto_c8
    invoke-static {p0}, Lcom/uc/crashsdk/e;->a(Ljava/io/OutputStream;)V

    return-void
.end method

.method public static c(Ljava/lang/String;)V
    .registers 4

    .line 3119
    sget-object v0, Lcom/uc/crashsdk/e;->z:Ljava/lang/Object;

    monitor-enter v0

    .line 3121
    :try_start_3
    invoke-static {}, Lcom/uc/crashsdk/b;->l()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, "\n"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 3120
    invoke-static {v1, p0}, Lcom/uc/crashsdk/a/b;->a(Ljava/lang/String;Ljava/lang/String;)Z

    .line 3123
    monitor-exit v0

    return-void

    :catchall_1f
    move-exception p0

    monitor-exit v0
    :try_end_21
    .catchall {:try_start_3 .. :try_end_21} :catchall_1f

    throw p0
.end method

.method static c(Z)V
    .registers 4

    .line 3777
    sget-boolean v0, Lcom/uc/crashsdk/e;->R:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_f

    if-eqz p0, :cond_19

    .line 3778
    invoke-static {}, Lcom/uc/crashsdk/g;->M()Z

    move-result p0

    if-nez p0, :cond_18

    goto :goto_19

    :cond_f
    if-eqz p0, :cond_18

    .line 3781
    invoke-static {}, Lcom/uc/crashsdk/g;->M()Z

    move-result p0

    if-eqz p0, :cond_18

    goto :goto_19

    :cond_18
    move v1, v2

    :cond_19
    :goto_19
    if-eqz v1, :cond_2b

    .line 3787
    sget-object p0, Lcom/uc/crashsdk/e;->S:Lcom/uc/crashsdk/a/e;

    invoke-static {p0}, Lcom/uc/crashsdk/a/f;->b(Ljava/lang/Runnable;)Z

    move-result v0

    if-eqz v0, :cond_26

    .line 3788
    invoke-static {p0}, Lcom/uc/crashsdk/a/f;->a(Ljava/lang/Runnable;)V

    :cond_26
    const-wide/16 v0, 0xbb8

    .line 3790
    invoke-static {v2, p0, v0, v1}, Lcom/uc/crashsdk/a/f;->a(ILjava/lang/Runnable;J)Z

    :cond_2b
    return-void
.end method

.method static synthetic c(Landroid/content/Context;)Z
    .registers 1

    .line 60
    invoke-static {p0}, Lcom/uc/crashsdk/e;->d(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method static synthetic d(I)I
    .registers 1

    .line 60
    sput p0, Lcom/uc/crashsdk/e;->D:I

    return p0
.end method

.method static d()Ljava/lang/String;
    .registers 1

    .line 296
    sget-object v0, Lcom/uc/crashsdk/e;->i:Ljava/lang/String;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    const/4 v0, 0x0

    .line 299
    invoke-static {v0}, Lcom/uc/crashsdk/e;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 300
    sput-object v0, Lcom/uc/crashsdk/e;->i:Ljava/lang/String;

    return-object v0
.end method

.method private static d(Ljava/io/OutputStream;)V
    .registers 13

    const-string v0, "UTF-8"

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 1314
    :try_start_4
    invoke-static {}, Lcom/uc/crashsdk/g;->K()I

    move-result v3
    :try_end_8
    .catchall {:try_start_4 .. :try_end_8} :catchall_1c

    .line 1315
    :try_start_8
    new-instance v4, Ljava/io/File;

    const-string v5, "/proc/self/task"

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1316
    invoke-virtual {v4}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    if-nez v1, :cond_16

    return-void

    .line 1321
    :cond_16
    array-length v4, v1
    :try_end_17
    .catchall {:try_start_8 .. :try_end_17} :catchall_1a

    if-ge v4, v3, :cond_23

    return-void

    :catchall_1a
    move-exception v4

    goto :goto_1f

    :catchall_1c
    move-exception v4

    const/16 v3, 0x12c

    .line 1325
    :goto_1f
    invoke-static {v4}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    move v4, v2

    :cond_23
    if-nez v1, :cond_26

    return-void

    :cond_26
    :try_start_26
    const-string/jumbo v5, "threads info:\n"

    .line 1334
    invoke-virtual {v5, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v5

    invoke-virtual {p0, v5}, Ljava/io/OutputStream;->write([B)V

    .line 1335
    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string/jumbo v6, "threads count: %d, dump limit: %d.\n"

    const/4 v7, 0x2

    new-array v8, v7, [Ljava/lang/Object;

    .line 1337
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v8, v2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x1

    aput-object v3, v8, v4

    .line 1335
    invoke-static {v5, v6, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 1337
    invoke-virtual {v3, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v3

    .line 1335
    invoke-virtual {p0, v3}, Ljava/io/OutputStream;->write([B)V

    const-string v3, " tid     name\n"

    .line 1339
    invoke-virtual {v3, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v3

    invoke-virtual {p0, v3}, Ljava/io/OutputStream;->write([B)V

    .line 1340
    array-length v3, v1

    move v5, v2

    :goto_5b
    if-ge v5, v3, :cond_94

    aget-object v6, v1, v5

    .line 1341
    new-instance v8, Ljava/io/File;

    invoke-virtual {v6}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v9

    const-string v10, "comm"

    invoke-direct {v8, v9, v10}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v9, 0x80

    .line 1342
    invoke-static {v8, v9, v2}, Lcom/uc/crashsdk/a/g;->a(Ljava/io/File;IZ)Ljava/lang/String;

    move-result-object v8

    .line 1343
    invoke-static {v8}, Lcom/uc/crashsdk/e;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 1344
    sget-object v9, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v10, "%5s %s\n"

    new-array v11, v7, [Ljava/lang/Object;

    .line 1345
    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v11, v2

    aput-object v8, v11, v4

    .line 1344
    invoke-static {v9, v10, v11}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    .line 1346
    invoke-virtual {v6, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v6

    invoke-virtual {p0, v6}, Ljava/io/OutputStream;->write([B)V
    :try_end_8d
    .catchall {:try_start_26 .. :try_end_8d} :catchall_90

    add-int/lit8 v5, v5, 0x1

    goto :goto_5b

    :catchall_90
    move-exception v0

    .line 1348
    invoke-static {v0, p0}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Throwable;Ljava/io/OutputStream;)V

    .line 1352
    :cond_94
    invoke-static {p0}, Lcom/uc/crashsdk/e;->a(Ljava/io/OutputStream;)V

    return-void
.end method

.method public static d(Z)V
    .registers 2

    const/4 v0, 0x0

    .line 4458
    invoke-static {v0}, Lcom/uc/crashsdk/f;->d(Z)V

    if-eqz p0, :cond_11

    .line 4463
    invoke-static {}, Lcom/uc/crashsdk/b;->c()Ljava/lang/String;

    move-result-object p0

    .line 4462
    invoke-static {p0, v0}, Lcom/uc/crashsdk/f;->a(Ljava/lang/String;Z)Z

    .line 4464
    invoke-static {}, Lcom/uc/crashsdk/a/h;->i()V

    return-void

    .line 4466
    :cond_11
    invoke-static {}, Lcom/uc/crashsdk/f;->a()I

    .line 4467
    invoke-static {}, Lcom/uc/crashsdk/a/h;->i()V

    return-void
.end method

.method private static d(Landroid/content/Context;)Z
    .registers 6

    const-string v0, "activity"

    .line 3518
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/ActivityManager;

    const/4 v0, 0x0

    if-nez p0, :cond_c

    return v0

    .line 3522
    :cond_c
    invoke-virtual {p0}, Landroid/app/ActivityManager;->getProcessesInErrorState()Ljava/util/List;

    move-result-object p0

    if-nez p0, :cond_13

    return v0

    .line 3526
    :cond_13
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v1

    .line 3528
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1b
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_56

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/ActivityManager$ProcessErrorStateInfo;

    .line 3529
    iget v4, v2, Landroid/app/ActivityManager$ProcessErrorStateInfo;->pid:I

    if-ne v4, v1, :cond_1b

    .line 3530
    sput-boolean v3, Lcom/uc/crashsdk/e;->O:Z

    .line 3534
    invoke-static {}, Lcom/uc/crashsdk/e;->O()Z

    move-result p0

    if-eqz p0, :cond_4a

    .line 3535
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "ANR occurred in process: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v2, Landroid/app/ActivityManager$ProcessErrorStateInfo;->processName:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "crashsdk"

    invoke-static {v0, p0}, Lcom/uc/crashsdk/a/a;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 3539
    :cond_4a
    sget-boolean p0, Lcom/uc/crashsdk/b;->d:Z

    if-eqz p0, :cond_55

    const/16 p0, 0x82

    .line 3540
    iget-object v0, v2, Landroid/app/ActivityManager$ProcessErrorStateInfo;->longMsg:Ljava/lang/String;

    invoke-static {p0, v0}, Lcom/uc/crashsdk/JNIBridge;->set(ILjava/lang/String;)J

    :cond_55
    move v0, v3

    :cond_56
    if-nez v0, :cond_5f

    .line 3544
    sget-boolean p0, Lcom/uc/crashsdk/b;->d:Z

    if-eqz p0, :cond_5f

    .line 3546
    invoke-static {}, Lcom/uc/crashsdk/e;->W()V

    :cond_5f
    return v3
.end method

.method static d(Ljava/lang/String;)Z
    .registers 3

    .line 3129
    sget-boolean v0, Lcom/uc/crashsdk/e;->ag:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_6

    return v1

    .line 3135
    :cond_6
    :try_start_6
    invoke-static {p0}, Lcom/uc/crashsdk/e;->p(Ljava/lang/String;)Z

    move-result p0
    :try_end_a
    .catchall {:try_start_6 .. :try_end_a} :catchall_b

    return p0

    :catchall_b
    move-exception p0

    .line 3136
    invoke-static {p0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    return v1
.end method

.method static synthetic e(I)I
    .registers 1

    .line 60
    sput p0, Lcom/uc/crashsdk/e;->E:I

    return p0
.end method

.method public static e(Z)I
    .registers 1

    .line 4472
    invoke-static {p0}, Lcom/uc/crashsdk/f;->a(Z)I

    move-result p0

    return p0
.end method

.method public static e()Ljava/lang/String;
    .registers 10

    const-string v0, ","

    .line 708
    sget-object v1, Lcom/uc/crashsdk/e;->j:Ljava/lang/String;

    invoke-static {v1}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_d

    .line 709
    sget-object v0, Lcom/uc/crashsdk/e;->j:Ljava/lang/String;

    return-object v0

    :cond_d
    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 715
    :try_start_10
    const-class v4, Landroid/os/Build;

    const-string v5, "SUPPORTED_ABIS"

    invoke-virtual {v4, v5}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    .line 716
    invoke-virtual {v4, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 717
    invoke-virtual {v4, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_45

    .line 718
    instance-of v5, v4, [Ljava/lang/String;

    if-eqz v5, :cond_45

    .line 719
    check-cast v4, [Ljava/lang/String;

    .line 720
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 722
    array-length v6, v4

    move v7, v1

    move v8, v2

    :goto_2f
    if-ge v7, v6, :cond_3f

    aget-object v9, v4, v7

    if-nez v8, :cond_38

    .line 724
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 726
    :cond_38
    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v7, v7, 0x1

    move v8, v1

    goto :goto_2f

    .line 729
    :cond_3f
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    sput-object v4, Lcom/uc/crashsdk/e;->j:Ljava/lang/String;
    :try_end_45
    .catchall {:try_start_10 .. :try_end_45} :catchall_45

    .line 736
    :catchall_45
    :cond_45
    sget-object v4, Lcom/uc/crashsdk/e;->j:Ljava/lang/String;

    invoke-static {v4}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_92

    .line 740
    :try_start_4d
    sget-object v4, Landroid/os/Build;->CPU_ABI:Ljava/lang/String;
    :try_end_4f
    .catchall {:try_start_4d .. :try_end_4f} :catchall_52

    .line 741
    :try_start_4f
    sget-object v5, Landroid/os/Build;->CPU_ABI2:Ljava/lang/String;
    :try_end_51
    .catchall {:try_start_4f .. :try_end_51} :catchall_53

    goto :goto_54

    :catchall_52
    move-object v4, v3

    :catchall_53
    move-object v5, v3

    .line 745
    :goto_54
    invoke-static {v4}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/String;)Z

    move-result v6

    xor-int/2addr v6, v2

    if-eqz v6, :cond_5d

    .line 747
    sput-object v4, Lcom/uc/crashsdk/e;->j:Ljava/lang/String;

    .line 749
    :cond_5d
    invoke-static {v5}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_92

    if-eqz v6, :cond_90

    .line 751
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v6, Lcom/uc/crashsdk/e;->j:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    sput-object v4, Lcom/uc/crashsdk/e;->j:Ljava/lang/String;

    .line 752
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v6, Lcom/uc/crashsdk/e;->j:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    sput-object v4, Lcom/uc/crashsdk/e;->j:Ljava/lang/String;

    goto :goto_92

    .line 754
    :cond_90
    sput-object v5, Lcom/uc/crashsdk/e;->j:Ljava/lang/String;

    :cond_92
    :goto_92
    :try_start_92
    const-string v4, "android.os.SystemProperties"

    .line 763
    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    const-string v5, "get"

    const/4 v6, 0x2

    new-array v7, v6, [Ljava/lang/Class;

    .line 764
    const-class v8, Ljava/lang/String;

    aput-object v8, v7, v1

    const-class v8, Ljava/lang/String;

    aput-object v8, v7, v2

    invoke-virtual {v4, v5, v7}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    if-eqz v4, :cond_cd

    .line 767
    invoke-virtual {v4, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    new-array v5, v6, [Ljava/lang/Object;

    const-string v7, "ro.product.cpu.abi"

    aput-object v7, v5, v1

    aput-object v3, v5, v2

    .line 768
    invoke-virtual {v4, v3, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;
    :try_end_bc
    .catchall {:try_start_92 .. :try_end_bc} :catchall_cf

    :try_start_bc
    new-array v6, v6, [Ljava/lang/Object;

    const-string v7, "ro.product.cpu.abi2"

    aput-object v7, v6, v1

    aput-object v3, v6, v2

    .line 769
    invoke-virtual {v4, v3, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;
    :try_end_ca
    .catchall {:try_start_bc .. :try_end_ca} :catchall_cb

    goto :goto_d5

    :catchall_cb
    move-exception v1

    goto :goto_d1

    :cond_cd
    move-object v1, v3

    goto :goto_d6

    :catchall_cf
    move-exception v1

    move-object v5, v3

    .line 771
    :goto_d1
    invoke-static {v1}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    move-object v1, v3

    :goto_d5
    move-object v3, v5

    .line 775
    :goto_d6
    :try_start_d6
    invoke-static {v3}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_10e

    sget-object v2, Lcom/uc/crashsdk/e;->j:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_10e

    .line 776
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lcom/uc/crashsdk/e;->j:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/uc/crashsdk/e;->j:Ljava/lang/String;

    .line 777
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lcom/uc/crashsdk/e;->j:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/uc/crashsdk/e;->j:Ljava/lang/String;

    .line 779
    :cond_10e
    invoke-static {v1}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_14b

    sget-object v2, Lcom/uc/crashsdk/e;->j:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_14b

    .line 780
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/uc/crashsdk/e;->j:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/uc/crashsdk/e;->j:Ljava/lang/String;

    .line 781
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/uc/crashsdk/e;->j:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/uc/crashsdk/e;->j:Ljava/lang/String;
    :try_end_146
    .catchall {:try_start_d6 .. :try_end_146} :catchall_147

    goto :goto_14b

    :catchall_147
    move-exception v0

    .line 783
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    .line 786
    :cond_14b
    :goto_14b
    sget-object v0, Lcom/uc/crashsdk/e;->j:Ljava/lang/String;

    return-object v0
.end method

.method private static e(Ljava/io/OutputStream;)V
    .registers 12

    const-string v0, "UTF-8"

    .line 1392
    sget-boolean v1, Lcom/uc/crashsdk/b;->d:Z

    if-nez v1, :cond_7

    return-void

    :cond_7
    :try_start_7
    const-string/jumbo v1, "solib build id:\n"

    .line 1397
    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/io/OutputStream;->write([B)V
    :try_end_11
    .catchall {:try_start_7 .. :try_end_11} :catchall_12

    goto :goto_16

    :catchall_12
    move-exception v1

    .line 1398
    invoke-static {v1, p0}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Throwable;Ljava/io/OutputStream;)V

    :goto_16
    const/4 v1, 0x0

    .line 1405
    :try_start_17
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 1406
    new-instance v3, Ljava/io/FileReader;

    new-instance v4, Ljava/io/File;

    const-string v5, "/proc/self/maps"

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v3, v4}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V
    :try_end_28
    .catchall {:try_start_17 .. :try_end_28} :catchall_c6

    .line 1407
    :try_start_28
    new-instance v4, Ljava/io/BufferedReader;

    const/16 v5, 0x200

    invoke-direct {v4, v3, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V
    :try_end_2f
    .catchall {:try_start_28 .. :try_end_2f} :catchall_c2

    .line 1408
    :cond_2f
    :goto_2f
    :try_start_2f
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_bc

    const-string v5, ".so"

    .line 1410
    invoke-virtual {v1, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2f

    const/16 v5, 0x2f

    .line 1411
    invoke-virtual {v1, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    const/4 v6, -0x1

    if-eq v5, v6, :cond_2f

    .line 1415
    invoke-virtual {v1, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    const-string v5, "/data/"

    .line 1419
    invoke-virtual {v1, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-nez v5, :cond_5f

    sget-object v5, Lcom/uc/crashsdk/a;->a:Ljava/lang/String;

    .line 1420
    invoke-virtual {v1, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_5d

    goto :goto_5f

    :cond_5d
    move v5, v6

    goto :goto_60

    :cond_5f
    :goto_5f
    move v5, v7

    :goto_60
    if-eqz v5, :cond_2f

    .line 1422
    invoke-interface {v2, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2f

    .line 1426
    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1430
    sget-boolean v5, Lcom/uc/crashsdk/e;->ag:Z
    :try_end_6d
    .catchall {:try_start_2f .. :try_end_6d} :catchall_c0

    const/4 v8, 0x2

    if-eqz v5, :cond_9e

    .line 1432
    :try_start_70
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "SOBUILDID"

    const-string v10, "$^%s`%s^$"

    new-array v8, v8, [Ljava/lang/Object;

    aput-object v9, v8, v6

    aput-object v1, v8, v7

    invoke-static {v10, v8}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, "\n"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1433
    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/io/OutputStream;->write([B)V
    :try_end_98
    .catchall {:try_start_70 .. :try_end_98} :catchall_99

    goto :goto_2f

    :catchall_99
    move-exception v1

    .line 1434
    :try_start_9a
    invoke-static {v1, p0}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Throwable;Ljava/io/OutputStream;)V

    goto :goto_2f

    :cond_9e
    const/4 v5, 0x3

    const-wide/16 v9, 0x0

    .line 1438
    invoke-static {v5, v9, v10, v1}, Lcom/uc/crashsdk/JNIBridge;->nativeGet(IJLjava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 1439
    sget-object v9, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v10, "%s: %s\n"

    new-array v8, v8, [Ljava/lang/Object;

    aput-object v1, v8, v6

    aput-object v5, v8, v7

    invoke-static {v9, v10, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 1440
    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    .line 1439
    invoke-virtual {p0, v1}, Ljava/io/OutputStream;->write([B)V
    :try_end_ba
    .catchall {:try_start_9a .. :try_end_ba} :catchall_c0

    goto/16 :goto_2f

    .line 1446
    :cond_bc
    invoke-static {v3}, Lcom/uc/crashsdk/a/g;->a(Ljava/io/Closeable;)V

    goto :goto_ce

    :catchall_c0
    move-exception v0

    goto :goto_c4

    :catchall_c2
    move-exception v0

    move-object v4, v1

    :goto_c4
    move-object v1, v3

    goto :goto_c8

    :catchall_c6
    move-exception v0

    move-object v4, v1

    .line 1443
    :goto_c8
    :try_start_c8
    invoke-static {v0, p0}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Throwable;Ljava/io/OutputStream;)V
    :try_end_cb
    .catchall {:try_start_c8 .. :try_end_cb} :catchall_d5

    .line 1446
    invoke-static {v1}, Lcom/uc/crashsdk/a/g;->a(Ljava/io/Closeable;)V

    .line 1447
    :goto_ce
    invoke-static {v4}, Lcom/uc/crashsdk/a/g;->a(Ljava/io/Closeable;)V

    .line 1449
    invoke-static {p0}, Lcom/uc/crashsdk/e;->a(Ljava/io/OutputStream;)V

    return-void

    :catchall_d5
    move-exception p0

    .line 1446
    invoke-static {v1}, Lcom/uc/crashsdk/a/g;->a(Ljava/io/Closeable;)V

    .line 1447
    invoke-static {v4}, Lcom/uc/crashsdk/a/g;->a(Ljava/io/Closeable;)V

    throw p0
.end method

.method public static e(Ljava/lang/String;)Z
    .registers 3

    .line 4230
    :try_start_0
    invoke-static {p0}, Lcom/uc/crashsdk/a/g;->b(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_29

    const-string v0, "lib"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_29

    const-string v0, ".so"

    .line 4231
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_29

    .line 4232
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x3

    sub-int/2addr v0, v1

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 4233
    invoke-static {p0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V
    :try_end_23
    .catchall {:try_start_0 .. :try_end_23} :catchall_25

    const/4 p0, 0x1

    return p0

    :catchall_25
    move-exception p0

    .line 4236
    invoke-static {p0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    :cond_29
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic f(I)I
    .registers 1

    .line 60
    sput p0, Lcom/uc/crashsdk/e;->F:I

    return p0
.end method

.method public static f(Z)I
    .registers 2

    if-eqz p0, :cond_10

    .line 4478
    invoke-static {}, Lcom/uc/crashsdk/b;->c()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/uc/crashsdk/f;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    goto :goto_14

    :cond_e
    const/4 v0, 0x0

    goto :goto_14

    .line 4482
    :cond_10
    invoke-static {}, Lcom/uc/crashsdk/f;->b()I

    move-result v0

    .line 4485
    :goto_14
    invoke-static {p0}, Lcom/uc/crashsdk/f;->b(Z)I

    move-result p0

    if-le p0, v0, :cond_1b

    return p0

    :cond_1b
    return v0
.end method

.method public static f()Ljava/lang/String;
    .registers 1

    .line 793
    sget-object v0, Lcom/uc/crashsdk/e;->k:Ljava/lang/String;

    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 794
    invoke-static {}, Lcom/uc/crashsdk/e;->T()V

    .line 796
    :cond_b
    sget-object v0, Lcom/uc/crashsdk/e;->k:Ljava/lang/String;

    return-object v0
.end method

.method static f(Ljava/lang/String;)Ljava/lang/StringBuilder;
    .registers 2

    .line 4518
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    .line 4519
    invoke-static {v0, p0}, Lcom/uc/crashsdk/e;->a([Ljava/lang/StackTraceElement;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    return-object p0
.end method

.method private static f(Ljava/io/OutputStream;)V
    .registers 9

    :try_start_0
    const-string v0, "recent status:\n"

    const-string v1, "UTF-8"

    .line 1851
    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/io/OutputStream;->write([B)V
    :try_end_b
    .catchall {:try_start_0 .. :try_end_b} :catchall_c

    goto :goto_10

    :catchall_c
    move-exception v0

    .line 1852
    invoke-static {v0, p0}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Throwable;Ljava/io/OutputStream;)V

    :goto_10
    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 1858
    :try_start_12
    sget-boolean v2, Lcom/uc/crashsdk/e;->ag:Z

    if-eqz v2, :cond_1d

    const-string v2, "LASTVER"

    .line 1859
    invoke-static {v2}, Lcom/uc/crashsdk/e;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_21

    .line 1861
    :cond_1d
    invoke-static {}, Lcom/uc/crashsdk/a;->m()Ljava/lang/String;

    move-result-object v2

    .line 1863
    :goto_21
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v4, "last version: \'%s\'\n"

    new-array v5, v1, [Ljava/lang/Object;

    aput-object v2, v5, v0

    invoke-static {v3, v4, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "UTF-8"

    .line 1864
    invoke-virtual {v2, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v2

    .line 1863
    invoke-virtual {p0, v2}, Ljava/io/OutputStream;->write([B)V
    :try_end_36
    .catchall {:try_start_12 .. :try_end_36} :catchall_37

    goto :goto_3b

    :catchall_37
    move-exception v2

    .line 1865
    invoke-static {v2, p0}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Throwable;Ljava/io/OutputStream;)V

    .line 1870
    :goto_3b
    :try_start_3b
    sget-object v2, Lcom/uc/crashsdk/e;->s:Ljava/util/ArrayList;

    monitor-enter v2
    :try_end_3e
    .catchall {:try_start_3b .. :try_end_3e} :catchall_df

    .line 1871
    :try_start_3e
    sget-object v3, Lcom/uc/crashsdk/e;->u:Ljava/lang/String;

    if-eqz v3, :cond_59

    .line 1872
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v4, "generating log: %s\n"

    new-array v5, v1, [Ljava/lang/Object;

    sget-object v6, Lcom/uc/crashsdk/e;->u:Ljava/lang/String;

    aput-object v6, v5, v0

    invoke-static {v3, v4, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "UTF-8"

    .line 1873
    invoke-virtual {v3, v4}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v3

    .line 1872
    invoke-virtual {p0, v3}, Ljava/io/OutputStream;->write([B)V

    .line 1876
    :cond_59
    sget v3, Lcom/uc/crashsdk/e;->t:I

    if-gtz v3, :cond_63

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-lez v3, :cond_a4

    .line 1877
    :cond_63
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v4, "generated %d logs, recent are:\n"

    new-array v5, v1, [Ljava/lang/Object;

    sget v6, Lcom/uc/crashsdk/e;->t:I

    .line 1879
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v0

    .line 1877
    invoke-static {v3, v4, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "UTF-8"

    .line 1879
    invoke-virtual {v3, v4}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v3

    .line 1877
    invoke-virtual {p0, v3}, Ljava/io/OutputStream;->write([B)V

    .line 1880
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_82
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_a4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 1881
    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v6, "* %s\n"

    new-array v7, v1, [Ljava/lang/Object;

    aput-object v4, v7, v0

    invoke-static {v5, v6, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "UTF-8"

    .line 1882
    invoke-virtual {v4, v5}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v4

    .line 1881
    invoke-virtual {p0, v4}, Ljava/io/OutputStream;->write([B)V

    goto :goto_82

    .line 1885
    :cond_a4
    monitor-exit v2
    :try_end_a5
    .catchall {:try_start_3e .. :try_end_a5} :catchall_dc

    .line 1887
    :try_start_a5
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v3, "dumping all threads: %s\n"

    new-array v4, v1, [Ljava/lang/Object;

    sget-boolean v5, Lcom/uc/crashsdk/e;->v:Z

    .line 1888
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    aput-object v5, v4, v0

    .line 1887
    invoke-static {v2, v3, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "UTF-8"

    .line 1888
    invoke-virtual {v2, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v2

    .line 1887
    invoke-virtual {p0, v2}, Ljava/io/OutputStream;->write([B)V

    .line 1889
    sget-object v2, Lcom/uc/crashsdk/e;->w:Ljava/lang/String;

    if-eqz v2, :cond_e3

    .line 1890
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v3, "dumping threads: %s\n"

    new-array v1, v1, [Ljava/lang/Object;

    sget-object v4, Lcom/uc/crashsdk/e;->w:Ljava/lang/String;

    aput-object v4, v1, v0

    invoke-static {v2, v3, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "UTF-8"

    .line 1891
    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    .line 1890
    invoke-virtual {p0, v0}, Ljava/io/OutputStream;->write([B)V
    :try_end_db
    .catchall {:try_start_a5 .. :try_end_db} :catchall_df

    goto :goto_e3

    :catchall_dc
    move-exception v0

    .line 1885
    :try_start_dd
    monitor-exit v2
    :try_end_de
    .catchall {:try_start_dd .. :try_end_de} :catchall_dc

    :try_start_de
    throw v0
    :try_end_df
    .catchall {:try_start_de .. :try_end_df} :catchall_df

    :catchall_df
    move-exception v0

    .line 1893
    invoke-static {v0, p0}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Throwable;Ljava/io/OutputStream;)V

    .line 1897
    :cond_e3
    :goto_e3
    invoke-static {p0}, Lcom/uc/crashsdk/e;->a(Ljava/io/OutputStream;)V

    return-void
.end method

.method static synthetic g(I)I
    .registers 1

    .line 60
    sput p0, Lcom/uc/crashsdk/e;->G:I

    return p0
.end method

.method static g()Ljava/lang/String;
    .registers 12

    const-string v0, " kB\n"

    const-string v1, " kB\nNativeFree: "

    const-string v2, " kB\nNativeAllocated: "

    const-string v3, " kB\nNativeHeap: "

    const-string v4, " kB\nJavaFree:   "

    const-string v5, " kB\nJavaTotal:  "

    const-string v6, "JavaMax:    "

    .line 850
    :try_start_e
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 851
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Runtime;->maxMemory()J

    move-result-wide v8

    const-wide/16 v10, 0x400

    div-long/2addr v8, v10

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 852
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Runtime;->totalMemory()J

    move-result-wide v5

    div-long/2addr v5, v10

    invoke-virtual {v7, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 853
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Runtime;->freeMemory()J

    move-result-wide v4

    div-long/2addr v4, v10

    invoke-virtual {v7, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 854
    invoke-static {}, Landroid/os/Debug;->getNativeHeapSize()J

    move-result-wide v3

    div-long/2addr v3, v10

    invoke-virtual {v7, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 859
    invoke-static {}, Landroid/os/Debug;->getNativeHeapAllocatedSize()J

    move-result-wide v2

    div-long/2addr v2, v10

    invoke-virtual {v7, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 860
    invoke-static {}, Landroid/os/Debug;->getNativeHeapFreeSize()J

    move-result-wide v1

    div-long/2addr v1, v10

    invoke-virtual {v7, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_69
    .catchall {:try_start_e .. :try_end_69} :catchall_bb

    .line 864
    :try_start_69
    invoke-static {}, Lcom/uc/crashsdk/a/g;->a()Landroid/content/Context;

    move-result-object v1

    const-string v2, "activity"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/ActivityManager;

    if-eqz v1, :cond_b6

    .line 866
    new-instance v2, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v2}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    .line 867
    invoke-virtual {v1, v2}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    const-string v1, "availMem:   "

    .line 868
    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v3, v2, Landroid/app/ActivityManager$MemoryInfo;->availMem:J

    div-long/2addr v3, v10

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v1, "threshold:  "

    .line 870
    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v3, v2, Landroid/app/ActivityManager$MemoryInfo;->threshold:J

    div-long/2addr v3, v10

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "lowMemory:  "

    .line 871
    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, v2, Landroid/app/ActivityManager$MemoryInfo;->lowMemory:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_b1
    .catchall {:try_start_69 .. :try_end_b1} :catchall_b2

    goto :goto_b6

    :catchall_b2
    move-exception v0

    .line 873
    :try_start_b3
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    .line 877
    :cond_b6
    :goto_b6
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_ba
    .catchall {:try_start_b3 .. :try_end_ba} :catchall_bb

    return-object v0

    :catchall_bb
    move-exception v0

    .line 878
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    const-string v0, ""

    return-object v0
.end method

.method static synthetic g(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .line 60
    sput-object p0, Lcom/uc/crashsdk/e;->J:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic g(Z)Z
    .registers 1

    .line 60
    sput-boolean p0, Lcom/uc/crashsdk/e;->K:Z

    return p0
.end method

.method static synthetic h(I)I
    .registers 1

    .line 60
    sput p0, Lcom/uc/crashsdk/e;->H:I

    return p0
.end method

.method private static h(Ljava/lang/String;)J
    .registers 10

    const-wide/16 v0, 0x0

    :try_start_2
    const-string v2, "android.os.SystemProperties"

    .line 128
    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "getLong"

    const/4 v4, 0x2

    new-array v5, v4, [Ljava/lang/Class;

    .line 129
    const-class v6, Ljava/lang/String;

    const/4 v7, 0x0

    aput-object v6, v5, v7

    sget-object v6, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const/4 v8, 0x1

    aput-object v6, v5, v8

    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    if-eqz v2, :cond_3a

    .line 132
    invoke-virtual {v2, v8}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    new-array v3, v4, [Ljava/lang/Object;

    aput-object p0, v3, v7

    .line 133
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    aput-object p0, v3, v8

    const/4 p0, 0x0

    invoke-virtual {v2, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0
    :try_end_35
    .catchall {:try_start_2 .. :try_end_35} :catchall_36

    return-wide v0

    :catchall_36
    move-exception p0

    .line 135
    invoke-static {p0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    :cond_3a
    return-wide v0
.end method

.method public static h()Ljava/lang/String;
    .registers 1

    .line 1616
    sget-object v0, Lcom/uc/crashsdk/e;->m:Ljava/lang/String;

    if-eqz v0, :cond_5

    return-object v0

    .line 1620
    :cond_5
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Lcom/uc/crashsdk/e;->a(I)Ljava/lang/String;

    move-result-object v0

    .line 1621
    sput-object v0, Lcom/uc/crashsdk/e;->m:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic i(I)I
    .registers 1

    .line 60
    sput p0, Lcom/uc/crashsdk/e;->I:I

    return p0
.end method

.method private static i(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    :try_start_0
    const-string v0, "[^0-9a-zA-Z-.]"

    const-string v1, "-"

    .line 277
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_8
    .catchall {:try_start_0 .. :try_end_8} :catchall_9

    goto :goto_c

    :catchall_9
    const-string/jumbo p0, "unknown"

    :goto_c
    return-object p0
.end method

.method static i()Z
    .registers 1

    .line 2245
    sget-boolean v0, Lcom/uc/crashsdk/e;->d:Z

    return v0
.end method

.method private static j(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    if-nez p0, :cond_26

    .line 306
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p0

    .line 307
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    const/high16 v1, 0x10000

    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 309
    :cond_26
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const/4 v1, 0x6

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    .line 310
    invoke-static {}, Lcom/uc/crashsdk/e;->P()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x1

    invoke-static {}, Lcom/uc/crashsdk/g;->T()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x2

    .line 311
    invoke-static {}, Lcom/uc/crashsdk/g;->V()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    sget-object v2, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-static {v2}, Lcom/uc/crashsdk/e;->i(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x3

    aput-object v2, v1, v3

    sget-object v2, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    .line 312
    invoke-static {v2}, Lcom/uc/crashsdk/e;->i(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x4

    aput-object v2, v1, v3

    const/4 v2, 0x5

    aput-object p0, v1, v2

    const-string p0, "%s%s_%s_%s_%s_%s_"

    .line 309
    invoke-static {v0, p0, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static j()V
    .registers 2

    .line 2335
    :try_start_0
    invoke-static {}, Landroid/os/StrictMode;->getThreadPolicy()Landroid/os/StrictMode$ThreadPolicy;

    move-result-object v0

    .line 2336
    new-instance v1, Landroid/os/StrictMode$ThreadPolicy$Builder;

    invoke-direct {v1, v0}, Landroid/os/StrictMode$ThreadPolicy$Builder;-><init>(Landroid/os/StrictMode$ThreadPolicy;)V

    invoke-virtual {v1}, Landroid/os/StrictMode$ThreadPolicy$Builder;->permitNetwork()Landroid/os/StrictMode$ThreadPolicy$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/StrictMode$ThreadPolicy$Builder;->build()Landroid/os/StrictMode$ThreadPolicy;

    move-result-object v0

    .line 2337
    invoke-static {v0}, Landroid/os/StrictMode;->setThreadPolicy(Landroid/os/StrictMode$ThreadPolicy;)V
    :try_end_14
    .catchall {:try_start_0 .. :try_end_14} :catchall_15

    return-void

    :catchall_15
    move-exception v0

    .line 2338
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public static k()Ljava/lang/String;
    .registers 4

    .line 3089
    sget-object v0, Lcom/uc/crashsdk/e;->x:Ljava/lang/String;

    .line 3090
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1f

    .line 3091
    sget-object v1, Lcom/uc/crashsdk/e;->y:Ljava/lang/Object;

    monitor-enter v1

    .line 3093
    :try_start_b
    invoke-static {}, Lcom/uc/crashsdk/b;->i()Ljava/lang/String;

    move-result-object v0

    .line 3094
    invoke-static {}, Lcom/uc/crashsdk/g;->y()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    .line 3092
    invoke-static {v0, v2, v3}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    .line 3095
    sput-object v0, Lcom/uc/crashsdk/e;->x:Ljava/lang/String;

    .line 3096
    monitor-exit v1

    goto :goto_1f

    :catchall_1c
    move-exception v0

    monitor-exit v1
    :try_end_1e
    .catchall {:try_start_b .. :try_end_1e} :catchall_1c

    throw v0

    :cond_1f
    :goto_1f
    return-object v0
.end method

.method private static k(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 369
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const/4 v1, 0x4

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    .line 370
    invoke-static {}, Lcom/uc/crashsdk/e;->d()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x1

    invoke-static {}, Lcom/uc/crashsdk/e;->n()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x2

    .line 371
    invoke-static {}, Lcom/uc/crashsdk/e;->Q()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x3

    aput-object p0, v1, v2

    const-string p0, "%s%s_%s_%s.log"

    .line 369
    invoke-static {v0, p0, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static l(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 1605
    invoke-static {p0}, Lcom/uc/crashsdk/a/g;->b(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_16

    const/4 v0, 0x0

    .line 1606
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-ltz v1, :cond_11

    .line 1608
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 1610
    :cond_11
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_16
    const-string p0, ""

    return-object p0
.end method

.method public static l()V
    .registers 2

    .line 3111
    sget-object v0, Lcom/uc/crashsdk/e;->y:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 3112
    :try_start_4
    sput-object v1, Lcom/uc/crashsdk/e;->x:Ljava/lang/String;

    .line 3113
    monitor-exit v0

    return-void

    :catchall_8
    move-exception v1

    monitor-exit v0
    :try_end_a
    .catchall {:try_start_4 .. :try_end_a} :catchall_8

    throw v1
.end method

.method private static m(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 1902
    invoke-static {}, Lcom/uc/crashsdk/g;->w()Ljava/lang/String;

    move-result-object v0

    .line 1903
    invoke-static {}, Lcom/uc/crashsdk/g;->v()Z

    move-result v1

    .line 1901
    invoke-static {p0, v0, v1}, Lcom/uc/crashsdk/a/b;->a(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    .line 1906
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_20

    .line 1907
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1908
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_20

    .line 1909
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    :cond_20
    return-object v0
.end method

.method public static m()V
    .registers 4

    .line 3277
    sget-boolean v0, Lcom/uc/crashsdk/e;->ag:Z

    if-eqz v0, :cond_5

    return-void

    .line 3280
    :cond_5
    new-instance v0, Lcom/uc/crashsdk/a/e;

    const/16 v1, 0x19b

    invoke-direct {v0, v1}, Lcom/uc/crashsdk/a/e;-><init>(I)V

    const-wide/16 v1, 0x3e8

    const/4 v3, 0x1

    invoke-static {v3, v0, v1, v2}, Lcom/uc/crashsdk/a/f;->a(ILjava/lang/Runnable;J)Z

    return-void
.end method

.method static n()Ljava/lang/String;
    .registers 1

    .line 3296
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    invoke-static {v0}, Lcom/uc/crashsdk/e;->a(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static n(Ljava/lang/String;)[Z
    .registers 8

    .line 2534
    invoke-static {}, Lcom/uc/crashsdk/g;->v()Z

    move-result v0

    .line 2535
    invoke-static {}, Lcom/uc/crashsdk/g;->x()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v0, :cond_d

    if-eqz v1, :cond_6f

    :cond_d
    const-string v3, ".tmp"

    .line 2539
    invoke-virtual {p0, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_6d

    const-string v3, ".ec"

    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1e

    goto :goto_6d

    .line 2552
    :cond_1e
    sget-char v3, Ljava/io/File;->separatorChar:C

    invoke-virtual {p0, v3}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v3

    if-gez v3, :cond_29

    move v3, v2

    move v4, v3

    goto :goto_2a

    :cond_29
    move v4, v2

    :cond_2a
    :goto_2a
    const/16 v5, 0x5f

    .line 2557
    invoke-virtual {p0, v5, v3}, Ljava/lang/String;->indexOf(II)I

    move-result v3

    if-ltz v3, :cond_36

    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v3, v3, 0x1

    :cond_36
    if-gez v3, :cond_2a

    const/16 v3, 0x8

    if-eq v4, v3, :cond_3d

    goto :goto_6d

    .line 2571
    :cond_3d
    invoke-static {}, Lcom/uc/crashsdk/g;->w()Ljava/lang/String;

    move-result-object v3

    const-string v4, ".log"

    .line 2572
    invoke-virtual {p0, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_56

    .line 2574
    invoke-static {v3}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_6d

    invoke-virtual {p0, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_5c

    goto :goto_6d

    .line 2583
    :cond_56
    invoke-static {v3}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_5e

    :cond_5c
    :goto_5c
    move v0, v2

    goto :goto_6f

    .line 2590
    :cond_5e
    invoke-virtual {p0, v5}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v3

    .line 2591
    invoke-virtual {p0, v4, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v3

    .line 2592
    invoke-virtual {p0, v4}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result p0

    if-eq v3, p0, :cond_6f

    goto :goto_5c

    :cond_6d
    :goto_6d
    move v0, v2

    move v1, v0

    :cond_6f
    :goto_6f
    const/4 p0, 0x2

    new-array p0, p0, [Z

    aput-boolean v0, p0, v2

    const/4 v0, 0x1

    aput-boolean v1, p0, v0

    return-object p0
.end method

.method public static o()V
    .registers 2

    .line 3306
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/uc/crashsdk/e;->b:J

    return-void
.end method

.method private static o(Ljava/lang/String;)Z
    .registers 18

    move-object/from16 v1, p0

    .line 2782
    sget-object v2, Lcom/uc/crashsdk/e;->r:Ljava/lang/Object;

    monitor-enter v2

    .line 2783
    :try_start_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/uc/crashsdk/g;->W()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "customlog"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2784
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/16 v0, 0x400

    const/4 v4, 0x0

    .line 2785
    invoke-static {v3, v0, v4}, Lcom/uc/crashsdk/a/g;->a(Ljava/io/File;IZ)Ljava/lang/String;

    move-result-object v0

    .line 2787
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    .line 2788
    new-instance v7, Ljava/lang/StringBuffer;

    invoke-direct {v7}, Ljava/lang/StringBuffer;-><init>()V

    const/4 v8, 0x2

    const/4 v9, 0x1

    if-eqz v0, :cond_ad

    .line 2791
    invoke-virtual {v7, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v0, "([^\\n\\r\\t\\s]+) (\\d+) (\\d+)"

    .line 2792
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 2795
    invoke-virtual {v0, v7}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v10

    move v0, v4

    .line 2796
    :goto_43
    invoke-virtual {v10, v0}, Ljava/util/regex/Matcher;->find(I)Z

    move-result v0

    if-eqz v0, :cond_ad

    .line 2797
    invoke-virtual {v10, v9}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    .line 2798
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_58

    .line 2799
    invoke-virtual {v10}, Ljava/util/regex/Matcher;->end()I

    move-result v0

    goto :goto_43

    .line 2803
    :cond_58
    invoke-virtual {v10, v8}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v11
    :try_end_60
    .catchall {:try_start_5 .. :try_end_60} :catchall_f1

    sub-long v13, v5, v11

    const-wide/32 v15, 0x5265c00

    cmp-long v0, v13, v15

    const/4 v13, 0x3

    if-gez v0, :cond_79

    .line 2808
    :try_start_6a
    invoke-virtual {v10, v13}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_72
    .catch Ljava/lang/Exception; {:try_start_6a .. :try_end_72} :catch_73
    .catchall {:try_start_6a .. :try_end_72} :catchall_f1

    goto :goto_7b

    :catch_73
    move-exception v0

    .line 2809
    :try_start_74
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    move v0, v4

    goto :goto_7b

    :cond_79
    move v0, v4

    move-wide v11, v5

    .line 2816
    :goto_7b
    invoke-static {}, Lcom/uc/crashsdk/g;->F()I

    move-result v14

    if-ltz v14, :cond_85

    if-lt v0, v14, :cond_85

    move v14, v9

    goto :goto_86

    :cond_85
    move v14, v4

    :goto_86
    add-int/2addr v0, v9

    .line 2824
    sget-object v15, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v8, "%s %d %d"

    new-array v13, v13, [Ljava/lang/Object;

    aput-object v1, v13, v4

    .line 2825
    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    aput-object v11, v13, v9

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v11, 0x2

    aput-object v0, v13, v11

    .line 2824
    invoke-static {v15, v8, v13}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 2826
    invoke-virtual {v10}, Ljava/util/regex/Matcher;->start()I

    move-result v8

    invoke-virtual {v10}, Ljava/util/regex/Matcher;->end()I

    move-result v10

    invoke-virtual {v7, v8, v10, v0}, Ljava/lang/StringBuffer;->replace(IILjava/lang/String;)Ljava/lang/StringBuffer;

    move v0, v9

    goto :goto_af

    :cond_ad
    move v0, v4

    move v14, v0

    :goto_af
    if-nez v0, :cond_c7

    .line 2834
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v8, "%s %d 1\n"

    const/4 v10, 0x2

    new-array v10, v10, [Ljava/lang/Object;

    aput-object v1, v10, v4

    .line 2835
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    aput-object v1, v10, v9

    .line 2834
    invoke-static {v0, v8, v10}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 2836
    invoke-virtual {v7, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    :try_end_c7
    .catchall {:try_start_74 .. :try_end_c7} :catchall_f1

    :cond_c7
    const/4 v1, 0x0

    .line 2841
    :try_start_c8
    new-instance v5, Ljava/io/FileWriter;

    invoke-direct {v5, v3}, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V
    :try_end_cd
    .catch Ljava/lang/Exception; {:try_start_c8 .. :try_end_cd} :catch_e4
    .catchall {:try_start_c8 .. :try_end_cd} :catchall_e2

    .line 2842
    :try_start_cd
    invoke-virtual {v7}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2843
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {v5, v0, v4, v1}, Ljava/io/FileWriter;->write(Ljava/lang/String;II)V
    :try_end_d8
    .catch Ljava/lang/Exception; {:try_start_cd .. :try_end_d8} :catch_df
    .catchall {:try_start_cd .. :try_end_d8} :catchall_dc

    .line 2847
    :try_start_d8
    invoke-static {v5}, Lcom/uc/crashsdk/a/g;->a(Ljava/io/Closeable;)V
    :try_end_db
    .catchall {:try_start_d8 .. :try_end_db} :catchall_f1

    goto :goto_eb

    :catchall_dc
    move-exception v0

    move-object v1, v5

    goto :goto_ed

    :catch_df
    move-exception v0

    move-object v1, v5

    goto :goto_e5

    :catchall_e2
    move-exception v0

    goto :goto_ed

    :catch_e4
    move-exception v0

    .line 2844
    :goto_e5
    :try_start_e5
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V
    :try_end_e8
    .catchall {:try_start_e5 .. :try_end_e8} :catchall_e2

    .line 2847
    :try_start_e8
    invoke-static {v1}, Lcom/uc/crashsdk/a/g;->a(Ljava/io/Closeable;)V

    .line 2849
    :goto_eb
    monitor-exit v2

    return v14

    .line 2847
    :goto_ed
    invoke-static {v1}, Lcom/uc/crashsdk/a/g;->a(Ljava/io/Closeable;)V

    throw v0

    :catchall_f1
    move-exception v0

    .line 2849
    monitor-exit v2
    :try_end_f3
    .catchall {:try_start_e8 .. :try_end_f3} :catchall_f1

    throw v0
.end method

.method public static p()V
    .registers 5

    .line 3352
    sget-object v0, Lcom/uc/crashsdk/e;->B:Ljava/lang/String;

    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    :cond_9
    const/4 v0, 0x0

    .line 3359
    :try_start_a
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/uc/crashsdk/g;->W()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string/jumbo v3, "unique"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 3360
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_4f

    const/16 v2, 0x30

    const/4 v3, 0x0

    .line 3361
    invoke-static {v1, v2, v3}, Lcom/uc/crashsdk/a/g;->a(Ljava/io/File;IZ)Ljava/lang/String;

    move-result-object v2
    :try_end_34
    .catchall {:try_start_a .. :try_end_34} :catchall_6e

    if-eqz v2, :cond_4e

    .line 3365
    :try_start_36
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v4, 0x24

    if-eq v3, v4, :cond_3f

    goto :goto_4f

    :cond_3f
    const-string v0, "[^0-9a-zA-Z-]"

    const-string v3, "-"

    .line 3369
    invoke-virtual {v2, v0, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_47
    .catch Ljava/lang/Exception; {:try_start_36 .. :try_end_47} :catch_4a
    .catchall {:try_start_36 .. :try_end_47} :catchall_48

    goto :goto_4f

    :catchall_48
    move-exception v0

    goto :goto_71

    :catch_4a
    move-exception v0

    .line 3371
    :try_start_4b
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V
    :try_end_4e
    .catchall {:try_start_4b .. :try_end_4e} :catchall_48

    :cond_4e
    move-object v0, v2

    .line 3377
    :cond_4f
    :goto_4f
    :try_start_4f
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_75

    .line 3378
    invoke-static {}, Lcom/uc/crashsdk/b;->G()V

    .line 3379
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3380
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_75

    .line 3381
    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    invoke-static {v1, v2}, Lcom/uc/crashsdk/a/g;->a(Ljava/io/File;[B)Z
    :try_end_6d
    .catchall {:try_start_4f .. :try_end_6d} :catchall_6e

    goto :goto_75

    :catchall_6e
    move-exception v1

    move-object v2, v0

    move-object v0, v1

    .line 3384
    :goto_71
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    move-object v0, v2

    .line 3388
    :cond_75
    :goto_75
    sput-object v0, Lcom/uc/crashsdk/e;->B:Ljava/lang/String;

    return-void
.end method

.method private static p(Ljava/lang/String;)Z
    .registers 15

    .line 3143
    sget-object v0, Lcom/uc/crashsdk/e;->z:Ljava/lang/Object;

    monitor-enter v0

    .line 3144
    :try_start_3
    sget-object v1, Lcom/uc/crashsdk/e;->A:Ljava/util/Map;

    const/4 v2, 0x0

    if-nez v1, :cond_18

    .line 3146
    invoke-static {}, Lcom/uc/crashsdk/b;->l()Ljava/lang/String;

    move-result-object v1

    const-string v3, "all:1"

    .line 3145
    invoke-static {v1, v3, v2}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v1

    .line 3148
    invoke-static {v1}, Lcom/uc/crashsdk/e;->q(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    sput-object v1, Lcom/uc/crashsdk/e;->A:Ljava/util/Map;

    .line 3151
    :cond_18
    sget-object v1, Lcom/uc/crashsdk/e;->A:Ljava/util/Map;

    const-string v3, "all"

    invoke-interface {v1, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    const/4 v3, 0x1

    if-eqz v1, :cond_33

    sget-object p0, Lcom/uc/crashsdk/e;->A:Ljava/util/Map;

    const-string v1, "all"

    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    :goto_2d
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    goto/16 :goto_ad

    :cond_33
    sget-object v1, Lcom/uc/crashsdk/e;->A:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_44

    sget-object v1, Lcom/uc/crashsdk/e;->A:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    goto :goto_2d

    :cond_44
    const-string v1, "java"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_68

    const-string v1, "jni"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_68

    const-string v1, "anr"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_68

    const-string/jumbo v1, "unexp"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_66

    goto :goto_68

    :cond_66
    move p0, v2

    goto :goto_69

    :cond_68
    :goto_68
    move p0, v3

    :goto_69
    if-eqz p0, :cond_80

    sget-object v1, Lcom/uc/crashsdk/e;->A:Ljava/util/Map;

    const-string v4, "crash"

    invoke-interface {v1, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_80

    sget-object p0, Lcom/uc/crashsdk/e;->A:Ljava/util/Map;

    const-string v1, "crash"

    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    goto :goto_2d

    :cond_80
    if-nez p0, :cond_97

    sget-object p0, Lcom/uc/crashsdk/e;->A:Ljava/util/Map;

    const-string v1, "nocrash"

    invoke-interface {p0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_97

    sget-object p0, Lcom/uc/crashsdk/e;->A:Ljava/util/Map;

    const-string v1, "nocrash"

    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    goto :goto_2d

    :cond_97
    sget-object p0, Lcom/uc/crashsdk/e;->A:Ljava/util/Map;

    const-string v1, "other"

    invoke-interface {p0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_ac

    sget-object p0, Lcom/uc/crashsdk/e;->A:Ljava/util/Map;

    const-string v1, "other"

    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    goto :goto_2d

    :cond_ac
    move p0, v3

    :goto_ad
    if-eqz p0, :cond_107

    int-to-long v4, p0

    const-wide/16 v6, 0x0

    cmp-long p0, v4, v6

    const-wide/16 v8, 0x1

    if-gez p0, :cond_f2

    const-wide/16 v10, -0x2

    cmp-long p0, v4, v10

    if-nez p0, :cond_c1

    const-wide/16 v4, 0x7

    goto :goto_d5

    :cond_c1
    const-wide/16 v10, -0x3

    cmp-long p0, v4, v10

    if-nez p0, :cond_ca

    const-wide/16 v4, 0xf

    goto :goto_d5

    :cond_ca
    const-wide/16 v10, -0x4

    cmp-long p0, v4, v10

    if-nez p0, :cond_d3

    const-wide/16 v4, 0x3c

    goto :goto_d5

    :cond_d3
    const-wide/16 v4, 0x1e

    .line 3152
    :goto_d5
    invoke-static {}, Lcom/uc/crashsdk/a;->b()J

    move-result-wide v10

    cmp-long p0, v10, v6

    if-nez p0, :cond_e0

    const-wide/16 v10, -0x1

    goto :goto_ea

    :cond_e0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    sub-long/2addr v12, v10

    const-wide/32 v10, 0x5265c00

    div-long v10, v12, v10

    :goto_ea
    cmp-long p0, v10, v4

    if-gtz p0, :cond_f0

    move-wide v4, v8

    goto :goto_f2

    :cond_f0
    sub-long v4, v10, v4

    :cond_f2
    :goto_f2
    cmp-long p0, v4, v8

    if-nez p0, :cond_f8

    :goto_f6
    move v2, v3

    goto :goto_107

    :cond_f8
    cmp-long p0, v4, v6

    if-gtz p0, :cond_fd

    goto :goto_f6

    :cond_fd
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    rem-long/2addr v8, v4

    cmp-long p0, v8, v6

    if-nez p0, :cond_107

    goto :goto_f6

    :cond_107
    :goto_107
    monitor-exit v0

    return v2

    :catchall_109
    move-exception p0

    .line 3153
    monitor-exit v0
    :try_end_10b
    .catchall {:try_start_3 .. :try_end_10b} :catchall_109

    throw p0
.end method

.method public static q()Ljava/lang/String;
    .registers 1

    .line 3392
    sget-object v0, Lcom/uc/crashsdk/e;->B:Ljava/lang/String;

    return-object v0
.end method

.method private static q(Ljava/lang/String;)Ljava/util/Map;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 3157
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "\\|"

    const/16 v2, 0x1e

    .line 3159
    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    .line 3160
    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_10
    if-ge v3, v1, :cond_47

    aget-object v4, p0, v3

    const-string v5, ":"

    const/4 v6, 0x3

    .line 3161
    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v4

    .line 3162
    array-length v5, v4

    const/4 v6, 0x2

    if-ne v5, v6, :cond_44

    .line 3163
    aget-object v5, v4, v2

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 3167
    invoke-static {v5}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_44

    const/4 v6, 0x1

    .line 3173
    :try_start_2c
    aget-object v4, v4, v6

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    const/16 v7, 0xa

    invoke-static {v4, v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v6
    :try_end_38
    .catchall {:try_start_2c .. :try_end_38} :catchall_39

    goto :goto_3d

    :catchall_39
    move-exception v4

    .line 3174
    invoke-static {v4}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    .line 3178
    :goto_3d
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v0, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_44
    add-int/lit8 v3, v3, 0x1

    goto :goto_10

    :cond_47
    return-object v0
.end method

.method static r()V
    .registers 5

    const/4 v0, 0x0

    .line 3564
    sput-boolean v0, Lcom/uc/crashsdk/e;->O:Z

    .line 3565
    invoke-static {}, Lcom/uc/crashsdk/b;->B()Z

    move-result v1

    if-nez v1, :cond_16

    .line 3567
    new-instance v1, Lcom/uc/crashsdk/a/e;

    const/16 v2, 0x1a0

    invoke-direct {v1, v2}, Lcom/uc/crashsdk/a/e;-><init>(I)V

    const-wide/16 v2, 0x2af8

    const/4 v4, 0x3

    invoke-static {v4, v1, v2, v3}, Lcom/uc/crashsdk/a/f;->a(ILjava/lang/Runnable;J)Z

    .line 3572
    :cond_16
    invoke-static {}, Lcom/uc/crashsdk/e;->V()Z

    move-result v1

    if-eqz v1, :cond_1d

    return-void

    .line 3577
    :cond_1d
    sput v0, Lcom/uc/crashsdk/e;->N:I

    .line 3578
    invoke-static {}, Lcom/uc/crashsdk/e;->X()V

    return-void
.end method

.method private static r(Ljava/lang/String;)V
    .registers 4

    .line 3310
    invoke-static {}, Lcom/uc/crashsdk/g;->q()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 3315
    :cond_7
    :try_start_7
    invoke-static {}, Lcom/uc/crashsdk/e;->ab()V
    :try_end_a
    .catchall {:try_start_7 .. :try_end_a} :catchall_b

    goto :goto_f

    :catchall_b
    move-exception v0

    .line 3316
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    :goto_f
    if-eqz p0, :cond_4d

    const-string v0, ""

    .line 3320
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    goto :goto_4d

    .line 3325
    :cond_1a
    :try_start_1a
    invoke-static {}, Lcom/uc/crashsdk/g;->Y()Ljava/lang/String;

    move-result-object v0

    .line 3326
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 3327
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_2c

    .line 3328
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 3331
    :cond_2c
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "copy log to: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "crashsdk"

    invoke-static {v2, v0}, Lcom/uc/crashsdk/a/a;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 3332
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v1}, Lcom/uc/crashsdk/a/g;->a(Ljava/io/File;Ljava/io/File;)V
    :try_end_48
    .catchall {:try_start_1a .. :try_end_48} :catchall_49

    return-void

    :catchall_49
    move-exception p0

    .line 3333
    invoke-static {p0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    :cond_4d
    :goto_4d
    return-void
.end method

.method private static s(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    const-string p0, "$^%s^$"

    .line 3396
    invoke-static {p0, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static s()V
    .registers 1

    .line 3808
    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v0

    sput-object v0, Lcom/uc/crashsdk/e;->T:Ljava/lang/Thread$UncaughtExceptionHandler;

    .line 3809
    new-instance v0, Lcom/uc/crashsdk/e;

    invoke-direct {v0}, Lcom/uc/crashsdk/e;-><init>()V

    invoke-static {v0}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    return-void
.end method

.method public static t()V
    .registers 1

    .line 3813
    sget-object v0, Lcom/uc/crashsdk/e;->T:Ljava/lang/Thread$UncaughtExceptionHandler;

    invoke-static {v0}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    return-void
.end method

.method static u()Z
    .registers 1

    .line 3837
    sget-object v0, Lcom/uc/crashsdk/e;->c:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_11

    invoke-static {}, Lcom/uc/crashsdk/e;->aa()Z

    move-result v0

    if-eqz v0, :cond_f

    goto :goto_11

    :cond_f
    const/4 v0, 0x0

    return v0

    :cond_11
    :goto_11
    const/4 v0, 0x1

    return v0
.end method

.method public static v()Ljava/lang/Throwable;
    .registers 1

    .line 4037
    sget-object v0, Lcom/uc/crashsdk/e;->U:Ljava/lang/Throwable;

    return-object v0
.end method

.method public static w()I
    .registers 2

    .line 4069
    invoke-static {}, Lcom/uc/crashsdk/b;->I()I

    move-result v0

    const/4 v1, 0x5

    if-ne v0, v1, :cond_a

    .line 4070
    sget v0, Lcom/uc/crashsdk/e;->Z:I

    return v0

    :cond_a
    const/16 v0, 0x64

    return v0
.end method

.method public static x()V
    .registers 6

    .line 4076
    invoke-static {}, Lcom/uc/crashsdk/g;->o()I

    move-result v0

    int-to-long v0, v0

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-gez v2, :cond_c

    return-void

    .line 4084
    :cond_c
    invoke-static {}, Lcom/uc/crashsdk/b;->I()I

    move-result v2

    const/4 v3, 0x5

    const/4 v4, 0x0

    if-ne v2, v3, :cond_16

    const/4 v2, 0x1

    goto :goto_17

    :cond_16
    move v2, v4

    .line 4087
    :goto_17
    new-instance v3, Lcom/uc/crashsdk/a/e;

    const/16 v5, 0x191

    invoke-direct {v3, v5}, Lcom/uc/crashsdk/a/e;-><init>(I)V

    invoke-static {v4, v3}, Lcom/uc/crashsdk/a/f;->a(ILjava/lang/Runnable;)Z

    if-nez v2, :cond_24

    return-void

    .line 4096
    :cond_24
    new-instance v2, Lcom/uc/crashsdk/a/e;

    const/16 v3, 0x192

    invoke-direct {v2, v3}, Lcom/uc/crashsdk/a/e;-><init>(I)V

    sput-object v2, Lcom/uc/crashsdk/e;->X:Ljava/lang/Runnable;

    .line 4097
    invoke-static {v4, v2, v0, v1}, Lcom/uc/crashsdk/a/f;->a(ILjava/lang/Runnable;J)Z

    return-void
.end method

.method static y()V
    .registers 4

    .line 4124
    sget-boolean v0, Lcom/uc/crashsdk/b;->c:Z

    if-eqz v0, :cond_18

    sget-boolean v0, Lcom/uc/crashsdk/a;->c:Z

    if-eqz v0, :cond_18

    .line 4127
    sget-object v0, Lcom/uc/crashsdk/e;->aa:Ljava/lang/Runnable;

    invoke-static {v0}, Lcom/uc/crashsdk/a/f;->b(Ljava/lang/Runnable;)Z

    move-result v0

    if-nez v0, :cond_18

    .line 4128
    sget-object v0, Lcom/uc/crashsdk/e;->aa:Ljava/lang/Runnable;

    const-wide/16 v1, 0x3e8

    const/4 v3, 0x0

    invoke-static {v3, v0, v1, v2}, Lcom/uc/crashsdk/a/f;->a(ILjava/lang/Runnable;J)Z

    :cond_18
    return-void
.end method

.method public static z()Z
    .registers 3

    .line 4192
    sget-object v0, Lcom/uc/crashsdk/e;->Y:Ljava/lang/Object;

    monitor-enter v0

    .line 4193
    :try_start_3
    sget-object v1, Lcom/uc/crashsdk/e;->X:Ljava/lang/Runnable;

    if-eqz v1, :cond_14

    sget-boolean v2, Lcom/uc/crashsdk/e;->W:Z

    if-nez v2, :cond_14

    .line 4194
    invoke-static {v1}, Lcom/uc/crashsdk/a/f;->a(Ljava/lang/Runnable;)V

    const/4 v1, 0x0

    .line 4195
    sput-object v1, Lcom/uc/crashsdk/e;->X:Ljava/lang/Runnable;

    .line 4196
    monitor-exit v0

    const/4 v0, 0x1

    return v0

    .line 4198
    :cond_14
    monitor-exit v0

    const/4 v0, 0x0

    return v0

    :catchall_17
    move-exception v1

    monitor-exit v0
    :try_end_19
    .catchall {:try_start_3 .. :try_end_19} :catchall_17

    throw v1
.end method


# virtual methods
.method public final a(Ljava/lang/Thread;Ljava/lang/Throwable;Z)V
    .registers 23

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const-string v3, "original exception is: "

    const-string v4, "crashsdk"

    const-string v5, "Call java default handler: "

    const-string v6, "DEBUG"

    .line 3844
    sget-boolean v0, Lcom/uc/crashsdk/e;->ag:Z

    const/4 v7, 0x1

    const/4 v8, 0x0

    if-eqz v0, :cond_16

    sget-boolean v0, Lcom/uc/crashsdk/b;->d:Z

    if-nez v0, :cond_1c

    .line 3845
    :cond_16
    invoke-static {}, Lcom/uc/crashsdk/b;->L()Z

    move-result v0

    if-eqz v0, :cond_1e

    :cond_1c
    move v9, v7

    goto :goto_1f

    :cond_1e
    move v9, v8

    .line 3848
    :goto_1f
    :try_start_1f
    sget-object v0, Lcom/uc/crashsdk/e;->c:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v7}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    move-result v0

    const/4 v12, 0x4

    if-eqz v0, :cond_c6

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    if-lez v0, :cond_c6

    const-string v0, "another thread is generating java report!"

    .line 3850
    invoke-static {v6, v0}, Lcom/uc/crashsdk/a/a;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "current thread exception is:"

    .line 3851
    invoke-static {v6, v0}, Lcom/uc/crashsdk/a/a;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 3852
    invoke-static/range {p2 .. p2}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Throwable;)V

    move v13, v8

    .line 3856
    :cond_3c
    sget-boolean v0, Lcom/uc/crashsdk/e;->V:Z
    :try_end_3e
    .catchall {:try_start_1f .. :try_end_3e} :catchall_53d

    if-nez v0, :cond_4e

    const-wide/16 v14, 0x3e8

    .line 3858
    :try_start_42
    invoke-static {v14, v15}, Ljava/lang/Thread;->sleep(J)V
    :try_end_45
    .catchall {:try_start_42 .. :try_end_45} :catchall_46

    goto :goto_4b

    :catchall_46
    move-exception v0

    move-object v14, v0

    .line 3859
    :try_start_48
    invoke-static {v14}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    :goto_4b
    add-int/2addr v13, v7

    if-lt v13, v12, :cond_3c

    .line 3863
    :cond_4e
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V
    :try_end_55
    .catchall {:try_start_48 .. :try_end_55} :catchall_53d

    if-eqz p3, :cond_6d

    .line 3983
    :try_start_57
    invoke-static {}, Lcom/uc/crashsdk/g;->r()Z

    move-result v0
    :try_end_5b
    .catchall {:try_start_57 .. :try_end_5b} :catchall_67

    if-eqz v0, :cond_6d

    if-nez v9, :cond_6d

    .line 3986
    :try_start_5f
    invoke-static {v7, v8}, Lcom/uc/crashsdk/e;->a(ZZ)Z
    :try_end_62
    .catchall {:try_start_5f .. :try_end_62} :catchall_64

    move v3, v7

    goto :goto_6e

    :catchall_64
    move-exception v0

    move v3, v7

    goto :goto_69

    :catchall_67
    move-exception v0

    move v3, v8

    .line 3988
    :goto_69
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    goto :goto_6e

    :cond_6d
    move v3, v8

    :goto_6e
    if-nez v3, :cond_75

    if-nez v9, :cond_75

    .line 3993
    invoke-static {v8}, Lcom/uc/crashsdk/e;->b(Z)V

    .line 3996
    :cond_75
    :try_start_75
    invoke-static {v8}, Lcom/uc/crashsdk/f;->c(Z)V
    :try_end_78
    .catchall {:try_start_75 .. :try_end_78} :catchall_79

    goto :goto_7e

    :catchall_79
    move-exception v0

    move-object v3, v0

    .line 3997
    invoke-static {v3}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    .line 4002
    :goto_7e
    :try_start_7e
    invoke-static {}, Lcom/uc/crashsdk/g;->i()Z

    move-result v0

    .line 4003
    invoke-static {}, Lcom/uc/crashsdk/a/d;->e()Z

    move-result v3

    if-nez v3, :cond_89

    move v0, v7

    .line 4006
    :cond_89
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Lcom/uc/crashsdk/a/a;->a(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v0, :cond_a2

    .line 4007
    sget-object v0, Lcom/uc/crashsdk/e;->T:Ljava/lang/Thread$UncaughtExceptionHandler;

    if-eqz v0, :cond_a2

    .line 4008
    invoke-interface {v0, v1, v2}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    .line 4013
    :cond_a2
    invoke-static {}, Lcom/uc/crashsdk/b;->B()Z

    move-result v0

    if-eqz v0, :cond_b6

    if-nez v9, :cond_b6

    .line 4014
    invoke-static {}, Lcom/uc/crashsdk/a/g;->a()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/uc/crashsdk/b;->b(Landroid/content/Context;)V
    :try_end_b1
    .catchall {:try_start_7e .. :try_end_b1} :catchall_b2

    goto :goto_b6

    :catchall_b2
    move-exception v0

    .line 4016
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    .line 4020
    :cond_b6
    :goto_b6
    sput-boolean v7, Lcom/uc/crashsdk/e;->V:Z

    .line 4021
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    if-lez v0, :cond_c5

    .line 4022
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    :cond_c5
    return-void

    .line 3870
    :cond_c6
    :try_start_c6
    sput-object v2, Lcom/uc/crashsdk/e;->U:Ljava/lang/Throwable;

    if-nez v9, :cond_148

    .line 3872
    invoke-static {}, Lcom/uc/crashsdk/a/d;->e()Z

    move-result v0

    if-nez v0, :cond_148

    .line 3873
    invoke-static {}, Lcom/uc/crashsdk/a/d;->b()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Lcom/uc/crashsdk/a/a;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_d7
    .catchall {:try_start_c6 .. :try_end_d7} :catchall_53d

    if-eqz p3, :cond_ef

    .line 3983
    :try_start_d9
    invoke-static {}, Lcom/uc/crashsdk/g;->r()Z

    move-result v0
    :try_end_dd
    .catchall {:try_start_d9 .. :try_end_dd} :catchall_e9

    if-eqz v0, :cond_ef

    if-nez v9, :cond_ef

    .line 3986
    :try_start_e1
    invoke-static {v7, v8}, Lcom/uc/crashsdk/e;->a(ZZ)Z
    :try_end_e4
    .catchall {:try_start_e1 .. :try_end_e4} :catchall_e6

    move v3, v7

    goto :goto_f0

    :catchall_e6
    move-exception v0

    move v3, v7

    goto :goto_eb

    :catchall_e9
    move-exception v0

    move v3, v8

    .line 3988
    :goto_eb
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    goto :goto_f0

    :cond_ef
    move v3, v8

    :goto_f0
    if-nez v3, :cond_f7

    if-nez v9, :cond_f7

    .line 3993
    invoke-static {v8}, Lcom/uc/crashsdk/e;->b(Z)V

    .line 3996
    :cond_f7
    :try_start_f7
    invoke-static {v8}, Lcom/uc/crashsdk/f;->c(Z)V
    :try_end_fa
    .catchall {:try_start_f7 .. :try_end_fa} :catchall_fb

    goto :goto_100

    :catchall_fb
    move-exception v0

    move-object v3, v0

    .line 3997
    invoke-static {v3}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    .line 4002
    :goto_100
    :try_start_100
    invoke-static {}, Lcom/uc/crashsdk/g;->i()Z

    move-result v0

    .line 4003
    invoke-static {}, Lcom/uc/crashsdk/a/d;->e()Z

    move-result v3

    if-nez v3, :cond_10b

    move v0, v7

    .line 4006
    :cond_10b
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Lcom/uc/crashsdk/a/a;->a(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v0, :cond_124

    .line 4007
    sget-object v0, Lcom/uc/crashsdk/e;->T:Ljava/lang/Thread$UncaughtExceptionHandler;

    if-eqz v0, :cond_124

    .line 4008
    invoke-interface {v0, v1, v2}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    .line 4013
    :cond_124
    invoke-static {}, Lcom/uc/crashsdk/b;->B()Z

    move-result v0

    if-eqz v0, :cond_138

    if-nez v9, :cond_138

    .line 4014
    invoke-static {}, Lcom/uc/crashsdk/a/g;->a()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/uc/crashsdk/b;->b(Landroid/content/Context;)V
    :try_end_133
    .catchall {:try_start_100 .. :try_end_133} :catchall_134

    goto :goto_138

    :catchall_134
    move-exception v0

    .line 4016
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    .line 4020
    :cond_138
    :goto_138
    sput-boolean v7, Lcom/uc/crashsdk/e;->V:Z

    .line 4021
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    if-lez v0, :cond_147

    .line 4022
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    :cond_147
    return-void

    .line 3877
    :cond_148
    :try_start_148
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v13, "encryptLog: "

    invoke-direct {v0, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/uc/crashsdk/g;->x()Z

    move-result v13

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v13, ", zipCrashLog: "

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 3878
    invoke-static {}, Lcom/uc/crashsdk/g;->x()Z

    move-result v13

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3877
    invoke-static {v6, v0}, Lcom/uc/crashsdk/a/a;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 3879
    sget-object v0, Lcom/uc/crashsdk/g;->a:Ljava/lang/RuntimeException;

    if-eqz v0, :cond_17b

    const-string/jumbo v0, "the set zip log to false stack is:"

    .line 3880
    invoke-static {v6, v0}, Lcom/uc/crashsdk/a/a;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 3881
    sget-object v0, Lcom/uc/crashsdk/g;->a:Ljava/lang/RuntimeException;

    invoke-virtual {v0}, Ljava/lang/RuntimeException;->printStackTrace()V

    .line 3883
    :cond_17b
    sget-object v0, Lcom/uc/crashsdk/g;->b:Ljava/lang/RuntimeException;

    if-eqz v0, :cond_18a

    const-string/jumbo v0, "the set encrypt to true stack is:"

    .line 3884
    invoke-static {v6, v0}, Lcom/uc/crashsdk/a/a;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 3885
    sget-object v0, Lcom/uc/crashsdk/g;->b:Ljava/lang/RuntimeException;

    invoke-virtual {v0}, Ljava/lang/RuntimeException;->printStackTrace()V

    :cond_18a
    const-string v0, "begin to generate java report"

    .line 3887
    invoke-static {v6, v0}, Lcom/uc/crashsdk/a/a;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_18f
    .catchall {:try_start_148 .. :try_end_18f} :catchall_53d

    .line 3892
    :try_start_18f
    invoke-direct/range {p0 .. p0}, Lcom/uc/crashsdk/e;->N()V
    :try_end_192
    .catchall {:try_start_18f .. :try_end_192} :catchall_193

    goto :goto_198

    :catchall_193
    move-exception v0

    move-object v13, v0

    .line 3893
    :try_start_195
    invoke-static {v13}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V
    :try_end_198
    .catchall {:try_start_195 .. :try_end_198} :catchall_53d

    .line 3900
    :goto_198
    :try_start_198
    invoke-static {}, Lcom/uc/crashsdk/g;->t()Z

    move-result v14
    :try_end_19c
    .catchall {:try_start_198 .. :try_end_19c} :catchall_1cc

    .line 3901
    :try_start_19c
    invoke-static {}, Lcom/uc/crashsdk/g;->g()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1aa

    const-string v15, ""

    invoke-virtual {v0, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_1b2

    :cond_1aa
    invoke-static {}, Lcom/uc/crashsdk/e;->S()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/uc/crashsdk/e;->k(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_1b2
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/uc/crashsdk/g;->X()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_1c7
    .catchall {:try_start_19c .. :try_end_1c7} :catchall_1ca

    move-object v10, v0

    move v11, v8

    goto :goto_1f8

    :catchall_1ca
    move-exception v0

    goto :goto_1ce

    :catchall_1cc
    move-exception v0

    move v14, v8

    .line 3903
    :goto_1ce
    :try_start_1ce
    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "get java log name failed: "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v6, v10}, Lcom/uc/crashsdk/a/a;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 3904
    invoke-static {v0}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Throwable;)V

    .line 3906
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Lcom/uc/crashsdk/a/a;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 3907
    invoke-static/range {p2 .. p2}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Throwable;)V
    :try_end_1f6
    .catchall {:try_start_1ce .. :try_end_1f6} :catchall_53d

    move v11, v7

    const/4 v10, 0x0

    :goto_1f8
    const-string v15, "omit java crash"

    const-string v13, "java"

    if-nez v9, :cond_320

    .line 3913
    :try_start_1fe
    invoke-static {}, Lcom/uc/crashsdk/g;->a()V
    :try_end_201
    .catchall {:try_start_1fe .. :try_end_201} :catchall_215

    .line 3914
    :try_start_201
    invoke-static {}, Lcom/uc/crashsdk/b;->B()Z

    move-result v0

    if-eqz v0, :cond_20c

    const/4 v0, 0x3

    invoke-static {v0}, Lcom/uc/crashsdk/f;->a(I)V

    goto :goto_219

    :cond_20c
    invoke-static {v12}, Lcom/uc/crashsdk/f;->a(I)V
    :try_end_20f
    .catchall {:try_start_201 .. :try_end_20f} :catchall_210

    goto :goto_219

    :catchall_210
    move-exception v0

    :try_start_211
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V
    :try_end_214
    .catchall {:try_start_211 .. :try_end_214} :catchall_215

    goto :goto_219

    :catchall_215
    move-exception v0

    .line 3915
    :try_start_216
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V
    :try_end_219
    .catchall {:try_start_216 .. :try_end_219} :catchall_53b

    .line 3919
    :goto_219
    :try_start_219
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lcom/uc/crashsdk/b;->b()Ljava/lang/String;

    move-result-object v12

    invoke-direct {v0, v12}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 3920
    invoke-virtual {v0}, Ljava/io/File;->createNewFile()Z
    :try_end_225
    .catchall {:try_start_219 .. :try_end_225} :catchall_226

    goto :goto_22a

    :catchall_226
    move-exception v0

    .line 3921
    :try_start_227
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    :goto_22a
    if-eqz v14, :cond_2a0

    .line 3926
    invoke-static {v6, v15}, Lcom/uc/crashsdk/a/a;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_22f
    .catchall {:try_start_227 .. :try_end_22f} :catchall_53b

    if-eqz p3, :cond_247

    .line 3983
    :try_start_231
    invoke-static {}, Lcom/uc/crashsdk/g;->r()Z

    move-result v0
    :try_end_235
    .catchall {:try_start_231 .. :try_end_235} :catchall_241

    if-eqz v0, :cond_247

    if-nez v9, :cond_247

    .line 3986
    :try_start_239
    invoke-static {v7, v8}, Lcom/uc/crashsdk/e;->a(ZZ)Z
    :try_end_23c
    .catchall {:try_start_239 .. :try_end_23c} :catchall_23e

    move v3, v7

    goto :goto_248

    :catchall_23e
    move-exception v0

    move v3, v7

    goto :goto_243

    :catchall_241
    move-exception v0

    move v3, v8

    .line 3988
    :goto_243
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    goto :goto_248

    :cond_247
    move v3, v8

    :goto_248
    if-nez v3, :cond_24f

    if-nez v9, :cond_24f

    .line 3993
    invoke-static {v8}, Lcom/uc/crashsdk/e;->b(Z)V

    .line 3996
    :cond_24f
    :try_start_24f
    invoke-static {v8}, Lcom/uc/crashsdk/f;->c(Z)V
    :try_end_252
    .catchall {:try_start_24f .. :try_end_252} :catchall_253

    goto :goto_258

    :catchall_253
    move-exception v0

    move-object v3, v0

    .line 3997
    invoke-static {v3}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    .line 4002
    :goto_258
    :try_start_258
    invoke-static {}, Lcom/uc/crashsdk/g;->i()Z

    move-result v0

    .line 4003
    invoke-static {}, Lcom/uc/crashsdk/a/d;->e()Z

    move-result v3

    if-nez v3, :cond_263

    move v0, v7

    .line 4006
    :cond_263
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Lcom/uc/crashsdk/a/a;->a(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v0, :cond_27c

    .line 4007
    sget-object v0, Lcom/uc/crashsdk/e;->T:Ljava/lang/Thread$UncaughtExceptionHandler;

    if-eqz v0, :cond_27c

    .line 4008
    invoke-interface {v0, v1, v2}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    .line 4013
    :cond_27c
    invoke-static {}, Lcom/uc/crashsdk/b;->B()Z

    move-result v0

    if-eqz v0, :cond_290

    if-nez v9, :cond_290

    .line 4014
    invoke-static {}, Lcom/uc/crashsdk/a/g;->a()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/uc/crashsdk/b;->b(Landroid/content/Context;)V
    :try_end_28b
    .catchall {:try_start_258 .. :try_end_28b} :catchall_28c

    goto :goto_290

    :catchall_28c
    move-exception v0

    .line 4016
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    .line 4020
    :cond_290
    :goto_290
    sput-boolean v7, Lcom/uc/crashsdk/e;->V:Z

    .line 4021
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    if-lez v0, :cond_29f

    .line 4022
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    :cond_29f
    return-void

    .line 3931
    :cond_2a0
    :try_start_2a0
    invoke-static {v13}, Lcom/uc/crashsdk/e;->d(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_31c

    const-string v0, "java log sample miss"

    .line 3932
    invoke-static {v6, v0}, Lcom/uc/crashsdk/a/a;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2ab
    .catchall {:try_start_2a0 .. :try_end_2ab} :catchall_53b

    if-eqz p3, :cond_2c3

    .line 3983
    :try_start_2ad
    invoke-static {}, Lcom/uc/crashsdk/g;->r()Z

    move-result v0
    :try_end_2b1
    .catchall {:try_start_2ad .. :try_end_2b1} :catchall_2bd

    if-eqz v0, :cond_2c3

    if-nez v9, :cond_2c3

    .line 3986
    :try_start_2b5
    invoke-static {v7, v8}, Lcom/uc/crashsdk/e;->a(ZZ)Z
    :try_end_2b8
    .catchall {:try_start_2b5 .. :try_end_2b8} :catchall_2ba

    move v3, v7

    goto :goto_2c4

    :catchall_2ba
    move-exception v0

    move v3, v7

    goto :goto_2bf

    :catchall_2bd
    move-exception v0

    move v3, v8

    .line 3988
    :goto_2bf
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    goto :goto_2c4

    :cond_2c3
    move v3, v8

    :goto_2c4
    if-nez v3, :cond_2cb

    if-nez v9, :cond_2cb

    .line 3993
    invoke-static {v8}, Lcom/uc/crashsdk/e;->b(Z)V

    .line 3996
    :cond_2cb
    :try_start_2cb
    invoke-static {v8}, Lcom/uc/crashsdk/f;->c(Z)V
    :try_end_2ce
    .catchall {:try_start_2cb .. :try_end_2ce} :catchall_2cf

    goto :goto_2d4

    :catchall_2cf
    move-exception v0

    move-object v3, v0

    .line 3997
    invoke-static {v3}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    .line 4002
    :goto_2d4
    :try_start_2d4
    invoke-static {}, Lcom/uc/crashsdk/g;->i()Z

    move-result v0

    .line 4003
    invoke-static {}, Lcom/uc/crashsdk/a/d;->e()Z

    move-result v3

    if-nez v3, :cond_2df

    move v0, v7

    .line 4006
    :cond_2df
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Lcom/uc/crashsdk/a/a;->a(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v0, :cond_2f8

    .line 4007
    sget-object v0, Lcom/uc/crashsdk/e;->T:Ljava/lang/Thread$UncaughtExceptionHandler;

    if-eqz v0, :cond_2f8

    .line 4008
    invoke-interface {v0, v1, v2}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    .line 4013
    :cond_2f8
    invoke-static {}, Lcom/uc/crashsdk/b;->B()Z

    move-result v0

    if-eqz v0, :cond_30c

    if-nez v9, :cond_30c

    .line 4014
    invoke-static {}, Lcom/uc/crashsdk/a/g;->a()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/uc/crashsdk/b;->b(Landroid/content/Context;)V
    :try_end_307
    .catchall {:try_start_2d4 .. :try_end_307} :catchall_308

    goto :goto_30c

    :catchall_308
    move-exception v0

    .line 4016
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    .line 4020
    :cond_30c
    :goto_30c
    sput-boolean v7, Lcom/uc/crashsdk/e;->V:Z

    .line 4021
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    if-lez v0, :cond_31b

    .line 4022
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    :cond_31b
    return-void

    :cond_31c
    const-wide/16 v12, 0x0

    goto/16 :goto_437

    :cond_320
    if-eqz v14, :cond_327

    :try_start_322
    const-string v10, "omit"

    .line 3938
    invoke-static {v6, v15}, Lcom/uc/crashsdk/a/a;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 3941
    :cond_327
    sget-boolean v0, Lcom/uc/crashsdk/b;->d:Z

    if-eqz v0, :cond_331

    const/4 v12, 0x0

    .line 3942
    invoke-static {v10, v13, v12, v8}, Lcom/uc/crashsdk/JNIBridge;->nativeClientCreateConnection(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)J

    move-result-wide v12
    :try_end_330
    .catchall {:try_start_322 .. :try_end_330} :catchall_53b

    goto :goto_333

    :cond_331
    const-wide/16 v12, 0x0

    :goto_333
    const-wide/16 v15, 0x0

    cmp-long v0, v12, v15

    if-nez v0, :cond_3bb

    :try_start_339
    const-string v10, "skip java crash:"

    .line 3947
    invoke-static {v6, v10}, Lcom/uc/crashsdk/a/a;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 3948
    invoke-static/range {p2 .. p2}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Throwable;)V
    :try_end_341
    .catchall {:try_start_339 .. :try_end_341} :catchall_539

    if-eqz v0, :cond_34a

    .line 4024
    sget-boolean v0, Lcom/uc/crashsdk/b;->d:Z

    if-eqz v0, :cond_34a

    .line 3978
    invoke-static {v12, v13}, Lcom/uc/crashsdk/JNIBridge;->nativeClientCloseConnection(J)V

    :cond_34a
    if-eqz p3, :cond_362

    .line 3983
    :try_start_34c
    invoke-static {}, Lcom/uc/crashsdk/g;->r()Z

    move-result v0
    :try_end_350
    .catchall {:try_start_34c .. :try_end_350} :catchall_35c

    if-eqz v0, :cond_362

    if-nez v9, :cond_362

    .line 3986
    :try_start_354
    invoke-static {v7, v8}, Lcom/uc/crashsdk/e;->a(ZZ)Z
    :try_end_357
    .catchall {:try_start_354 .. :try_end_357} :catchall_359

    move v3, v7

    goto :goto_363

    :catchall_359
    move-exception v0

    move v3, v7

    goto :goto_35e

    :catchall_35c
    move-exception v0

    move v3, v8

    .line 3988
    :goto_35e
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    goto :goto_363

    :cond_362
    move v3, v8

    :goto_363
    if-nez v3, :cond_36a

    if-nez v9, :cond_36a

    .line 3993
    invoke-static {v8}, Lcom/uc/crashsdk/e;->b(Z)V

    .line 3996
    :cond_36a
    :try_start_36a
    invoke-static {v8}, Lcom/uc/crashsdk/f;->c(Z)V
    :try_end_36d
    .catchall {:try_start_36a .. :try_end_36d} :catchall_36e

    goto :goto_373

    :catchall_36e
    move-exception v0

    move-object v3, v0

    .line 3997
    invoke-static {v3}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    .line 4002
    :goto_373
    :try_start_373
    invoke-static {}, Lcom/uc/crashsdk/g;->i()Z

    move-result v0

    .line 4003
    invoke-static {}, Lcom/uc/crashsdk/a/d;->e()Z

    move-result v3

    if-nez v3, :cond_37e

    move v0, v7

    .line 4006
    :cond_37e
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Lcom/uc/crashsdk/a/a;->a(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v0, :cond_397

    .line 4007
    sget-object v0, Lcom/uc/crashsdk/e;->T:Ljava/lang/Thread$UncaughtExceptionHandler;

    if-eqz v0, :cond_397

    .line 4008
    invoke-interface {v0, v1, v2}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    .line 4013
    :cond_397
    invoke-static {}, Lcom/uc/crashsdk/b;->B()Z

    move-result v0

    if-eqz v0, :cond_3ab

    if-nez v9, :cond_3ab

    .line 4014
    invoke-static {}, Lcom/uc/crashsdk/a/g;->a()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/uc/crashsdk/b;->b(Landroid/content/Context;)V
    :try_end_3a6
    .catchall {:try_start_373 .. :try_end_3a6} :catchall_3a7

    goto :goto_3ab

    :catchall_3a7
    move-exception v0

    .line 4016
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    .line 4020
    :cond_3ab
    :goto_3ab
    sput-boolean v7, Lcom/uc/crashsdk/e;->V:Z

    .line 4021
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    if-lez v0, :cond_3ba

    .line 4022
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    :cond_3ba
    return-void

    :cond_3bb
    if-eqz v14, :cond_437

    if-eqz v0, :cond_3c6

    .line 4024
    sget-boolean v0, Lcom/uc/crashsdk/b;->d:Z

    if-eqz v0, :cond_3c6

    .line 3978
    invoke-static {v12, v13}, Lcom/uc/crashsdk/JNIBridge;->nativeClientCloseConnection(J)V

    :cond_3c6
    if-eqz p3, :cond_3de

    .line 3983
    :try_start_3c8
    invoke-static {}, Lcom/uc/crashsdk/g;->r()Z

    move-result v0
    :try_end_3cc
    .catchall {:try_start_3c8 .. :try_end_3cc} :catchall_3d8

    if-eqz v0, :cond_3de

    if-nez v9, :cond_3de

    .line 3986
    :try_start_3d0
    invoke-static {v7, v8}, Lcom/uc/crashsdk/e;->a(ZZ)Z
    :try_end_3d3
    .catchall {:try_start_3d0 .. :try_end_3d3} :catchall_3d5

    move v3, v7

    goto :goto_3df

    :catchall_3d5
    move-exception v0

    move v3, v7

    goto :goto_3da

    :catchall_3d8
    move-exception v0

    move v3, v8

    .line 3988
    :goto_3da
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    goto :goto_3df

    :cond_3de
    move v3, v8

    :goto_3df
    if-nez v3, :cond_3e6

    if-nez v9, :cond_3e6

    .line 3993
    invoke-static {v8}, Lcom/uc/crashsdk/e;->b(Z)V

    .line 3996
    :cond_3e6
    :try_start_3e6
    invoke-static {v8}, Lcom/uc/crashsdk/f;->c(Z)V
    :try_end_3e9
    .catchall {:try_start_3e6 .. :try_end_3e9} :catchall_3ea

    goto :goto_3ef

    :catchall_3ea
    move-exception v0

    move-object v3, v0

    .line 3997
    invoke-static {v3}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    .line 4002
    :goto_3ef
    :try_start_3ef
    invoke-static {}, Lcom/uc/crashsdk/g;->i()Z

    move-result v0

    .line 4003
    invoke-static {}, Lcom/uc/crashsdk/a/d;->e()Z

    move-result v3

    if-nez v3, :cond_3fa

    move v0, v7

    .line 4006
    :cond_3fa
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Lcom/uc/crashsdk/a/a;->a(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v0, :cond_413

    .line 4007
    sget-object v0, Lcom/uc/crashsdk/e;->T:Ljava/lang/Thread$UncaughtExceptionHandler;

    if-eqz v0, :cond_413

    .line 4008
    invoke-interface {v0, v1, v2}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    .line 4013
    :cond_413
    invoke-static {}, Lcom/uc/crashsdk/b;->B()Z

    move-result v0

    if-eqz v0, :cond_427

    if-nez v9, :cond_427

    .line 4014
    invoke-static {}, Lcom/uc/crashsdk/a/g;->a()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/uc/crashsdk/b;->b(Landroid/content/Context;)V
    :try_end_422
    .catchall {:try_start_3ef .. :try_end_422} :catchall_423

    goto :goto_427

    :catchall_423
    move-exception v0

    .line 4016
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    .line 4020
    :cond_427
    :goto_427
    sput-boolean v7, Lcom/uc/crashsdk/e;->V:Z

    .line 4021
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    if-lez v0, :cond_436

    .line 4022
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    :cond_436
    return-void

    .line 3957
    :cond_437
    :goto_437
    :try_start_437
    instance-of v0, v2, Ljava/lang/OutOfMemoryError;

    .line 3958
    invoke-static {v2, v10, v12, v13, v0}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Throwable;Ljava/lang/String;JZ)Ljava/lang/String;

    const-string v14, "generate java report finished"

    .line 3960
    invoke-static {v6, v14}, Lcom/uc/crashsdk/a/a;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 3962
    invoke-static {}, Lcom/uc/crashsdk/b;->L()Z

    move-result v14

    if-nez v14, :cond_4b7

    if-eqz v0, :cond_4b7

    .line 3963
    invoke-static {}, Lcom/uc/crashsdk/g;->j()Z

    move-result v0

    if-eqz v0, :cond_4b7

    .line 3964
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v10}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 3965
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/uc/crashsdk/g;->Y()Ljava/lang/String;

    move-result-object v10

    new-instance v14, Ljava/io/File;

    invoke-direct {v14, v10}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14}, Ljava/io/File;->exists()Z

    move-result v15

    if-nez v15, :cond_46a

    invoke-virtual {v14}, Ljava/io/File;->mkdirs()Z

    :cond_46a
    sget-object v14, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v15, "%s%s.hprof"

    const/4 v7, 0x2

    new-array v7, v7, [Ljava/lang/Object;

    aput-object v10, v7, v8

    const/4 v10, 0x1

    aput-object v0, v7, v10

    invoke-static {v14, v15, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v10, "begin dump hprof: "

    invoke-direct {v7, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/uc/crashsdk/a/a;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14
    :try_end_490
    .catchall {:try_start_437 .. :try_end_490} :catchall_539

    :try_start_490
    invoke-static {v0}, Landroid/os/Debug;->dumpHprofData(Ljava/lang/String;)V
    :try_end_493
    .catchall {:try_start_490 .. :try_end_493} :catchall_494

    goto :goto_499

    :catchall_494
    move-exception v0

    move-object v7, v0

    :try_start_496
    invoke-static {v7}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    :goto_499
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v7, "end dump hprof, use "

    invoke-direct {v0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v17

    sub-long v14, v17, v14

    invoke-virtual {v0, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, " ms"

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Lcom/uc/crashsdk/a/a;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4b7
    .catchall {:try_start_496 .. :try_end_4b7} :catchall_539

    :cond_4b7
    const-wide/16 v6, 0x0

    cmp-long v0, v12, v6

    if-eqz v0, :cond_4c4

    .line 4024
    sget-boolean v0, Lcom/uc/crashsdk/b;->d:Z

    if-eqz v0, :cond_4c4

    .line 3978
    invoke-static {v12, v13}, Lcom/uc/crashsdk/JNIBridge;->nativeClientCloseConnection(J)V

    :cond_4c4
    if-eqz p3, :cond_4df

    .line 3983
    :try_start_4c6
    invoke-static {}, Lcom/uc/crashsdk/g;->r()Z

    move-result v0
    :try_end_4ca
    .catchall {:try_start_4c6 .. :try_end_4ca} :catchall_4d8

    if-eqz v0, :cond_4df

    if-nez v9, :cond_4df

    const/4 v3, 0x1

    .line 3986
    :try_start_4cf
    invoke-static {v3, v8}, Lcom/uc/crashsdk/e;->a(ZZ)Z
    :try_end_4d2
    .catchall {:try_start_4cf .. :try_end_4d2} :catchall_4d4

    const/4 v0, 0x1

    goto :goto_4e0

    :catchall_4d4
    move-exception v0

    move-object v3, v0

    const/4 v0, 0x1

    goto :goto_4db

    :catchall_4d8
    move-exception v0

    move-object v3, v0

    move v0, v8

    .line 3988
    :goto_4db
    invoke-static {v3}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    goto :goto_4e0

    :cond_4df
    move v0, v8

    :goto_4e0
    if-nez v0, :cond_4e7

    if-nez v9, :cond_4e7

    .line 3993
    invoke-static {v8}, Lcom/uc/crashsdk/e;->b(Z)V

    .line 3996
    :cond_4e7
    :try_start_4e7
    invoke-static {v8}, Lcom/uc/crashsdk/f;->c(Z)V
    :try_end_4ea
    .catchall {:try_start_4e7 .. :try_end_4ea} :catchall_4eb

    goto :goto_4f0

    :catchall_4eb
    move-exception v0

    move-object v3, v0

    .line 3997
    invoke-static {v3}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    .line 4002
    :goto_4f0
    :try_start_4f0
    invoke-static {}, Lcom/uc/crashsdk/g;->i()Z

    move-result v0

    .line 4003
    invoke-static {}, Lcom/uc/crashsdk/a/d;->e()Z

    move-result v3

    if-nez v3, :cond_4fb

    const/4 v0, 0x1

    .line 4006
    :cond_4fb
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Lcom/uc/crashsdk/a/a;->a(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v0, :cond_514

    .line 4007
    sget-object v0, Lcom/uc/crashsdk/e;->T:Ljava/lang/Thread$UncaughtExceptionHandler;

    if-eqz v0, :cond_514

    .line 4008
    invoke-interface {v0, v1, v2}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    .line 4013
    :cond_514
    invoke-static {}, Lcom/uc/crashsdk/b;->B()Z

    move-result v0

    if-eqz v0, :cond_528

    if-nez v9, :cond_528

    .line 4014
    invoke-static {}, Lcom/uc/crashsdk/a/g;->a()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/uc/crashsdk/b;->b(Landroid/content/Context;)V
    :try_end_523
    .catchall {:try_start_4f0 .. :try_end_523} :catchall_524

    goto :goto_528

    :catchall_524
    move-exception v0

    .line 4016
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    :cond_528
    :goto_528
    const/4 v1, 0x1

    .line 4020
    sput-boolean v1, Lcom/uc/crashsdk/e;->V:Z

    .line 4021
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    if-lez v0, :cond_538

    .line 4022
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    :cond_538
    return-void

    :catchall_539
    move-exception v0

    goto :goto_541

    :catchall_53b
    move-exception v0

    goto :goto_53f

    :catchall_53d
    move-exception v0

    move v11, v8

    :goto_53f
    const-wide/16 v12, 0x0

    .line 3968
    :goto_541
    :try_start_541
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v10, "exception occurs while java log: "

    invoke-direct {v7, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/uc/crashsdk/a/a;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 3969
    invoke-static {v0}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Throwable;)V

    if-nez v11, :cond_56b

    .line 3972
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Lcom/uc/crashsdk/a/a;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 3973
    invoke-static/range {p2 .. p2}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Throwable;)V
    :try_end_56b
    .catchall {:try_start_541 .. :try_end_56b} :catchall_5ed

    :cond_56b
    const-wide/16 v6, 0x0

    cmp-long v0, v12, v6

    if-eqz v0, :cond_578

    .line 4024
    sget-boolean v0, Lcom/uc/crashsdk/b;->d:Z

    if-eqz v0, :cond_578

    .line 3978
    invoke-static {v12, v13}, Lcom/uc/crashsdk/JNIBridge;->nativeClientCloseConnection(J)V

    :cond_578
    if-eqz p3, :cond_593

    .line 3983
    :try_start_57a
    invoke-static {}, Lcom/uc/crashsdk/g;->r()Z

    move-result v0
    :try_end_57e
    .catchall {:try_start_57a .. :try_end_57e} :catchall_58c

    if-eqz v0, :cond_593

    if-nez v9, :cond_593

    const/4 v3, 0x1

    .line 3986
    :try_start_583
    invoke-static {v3, v8}, Lcom/uc/crashsdk/e;->a(ZZ)Z
    :try_end_586
    .catchall {:try_start_583 .. :try_end_586} :catchall_588

    const/4 v0, 0x1

    goto :goto_594

    :catchall_588
    move-exception v0

    move-object v3, v0

    const/4 v0, 0x1

    goto :goto_58f

    :catchall_58c
    move-exception v0

    move-object v3, v0

    move v0, v8

    .line 3988
    :goto_58f
    invoke-static {v3}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    goto :goto_594

    :cond_593
    move v0, v8

    :goto_594
    if-nez v0, :cond_59b

    if-nez v9, :cond_59b

    .line 3993
    invoke-static {v8}, Lcom/uc/crashsdk/e;->b(Z)V

    .line 3996
    :cond_59b
    :try_start_59b
    invoke-static {v8}, Lcom/uc/crashsdk/f;->c(Z)V
    :try_end_59e
    .catchall {:try_start_59b .. :try_end_59e} :catchall_59f

    goto :goto_5a4

    :catchall_59f
    move-exception v0

    move-object v3, v0

    .line 3997
    invoke-static {v3}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    .line 4002
    :goto_5a4
    :try_start_5a4
    invoke-static {}, Lcom/uc/crashsdk/g;->i()Z

    move-result v0

    .line 4003
    invoke-static {}, Lcom/uc/crashsdk/a/d;->e()Z

    move-result v3

    if-nez v3, :cond_5af

    const/4 v0, 0x1

    .line 4006
    :cond_5af
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Lcom/uc/crashsdk/a/a;->a(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v0, :cond_5c8

    .line 4007
    sget-object v0, Lcom/uc/crashsdk/e;->T:Ljava/lang/Thread$UncaughtExceptionHandler;

    if-eqz v0, :cond_5c8

    .line 4008
    invoke-interface {v0, v1, v2}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    .line 4013
    :cond_5c8
    invoke-static {}, Lcom/uc/crashsdk/b;->B()Z

    move-result v0

    if-eqz v0, :cond_5dc

    if-nez v9, :cond_5dc

    .line 4014
    invoke-static {}, Lcom/uc/crashsdk/a/g;->a()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/uc/crashsdk/b;->b(Landroid/content/Context;)V
    :try_end_5d7
    .catchall {:try_start_5a4 .. :try_end_5d7} :catchall_5d8

    goto :goto_5dc

    :catchall_5d8
    move-exception v0

    .line 4016
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    :cond_5dc
    :goto_5dc
    const/4 v1, 0x1

    .line 4020
    sput-boolean v1, Lcom/uc/crashsdk/e;->V:Z

    .line 4021
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    if-lez v0, :cond_5ec

    .line 4022
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    :cond_5ec
    return-void

    :catchall_5ed
    move-exception v0

    move-object v3, v0

    const-wide/16 v6, 0x0

    cmp-long v0, v12, v6

    if-eqz v0, :cond_5fc

    .line 4024
    sget-boolean v0, Lcom/uc/crashsdk/b;->d:Z

    if-eqz v0, :cond_5fc

    .line 3978
    invoke-static {v12, v13}, Lcom/uc/crashsdk/JNIBridge;->nativeClientCloseConnection(J)V

    :cond_5fc
    if-eqz p3, :cond_615

    .line 3983
    :try_start_5fe
    invoke-static {}, Lcom/uc/crashsdk/g;->r()Z

    move-result v0
    :try_end_602
    .catchall {:try_start_5fe .. :try_end_602} :catchall_60f

    if-eqz v0, :cond_615

    if-nez v9, :cond_615

    const/4 v6, 0x1

    .line 3986
    :try_start_607
    invoke-static {v6, v8}, Lcom/uc/crashsdk/e;->a(ZZ)Z
    :try_end_60a
    .catchall {:try_start_607 .. :try_end_60a} :catchall_60c

    const/4 v10, 0x1

    goto :goto_616

    :catchall_60c
    move-exception v0

    const/4 v10, 0x1

    goto :goto_611

    :catchall_60f
    move-exception v0

    move v10, v8

    .line 3988
    :goto_611
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    goto :goto_616

    :cond_615
    move v10, v8

    :goto_616
    if-nez v10, :cond_61d

    if-nez v9, :cond_61d

    .line 3993
    invoke-static {v8}, Lcom/uc/crashsdk/e;->b(Z)V

    .line 3996
    :cond_61d
    :try_start_61d
    invoke-static {v8}, Lcom/uc/crashsdk/f;->c(Z)V
    :try_end_620
    .catchall {:try_start_61d .. :try_end_620} :catchall_621

    goto :goto_626

    :catchall_621
    move-exception v0

    move-object v6, v0

    .line 3997
    invoke-static {v6}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    .line 4002
    :goto_626
    :try_start_626
    invoke-static {}, Lcom/uc/crashsdk/g;->i()Z

    move-result v10

    .line 4003
    invoke-static {}, Lcom/uc/crashsdk/a/d;->e()Z

    move-result v0

    if-nez v0, :cond_631

    const/4 v10, 0x1

    .line 4006
    :cond_631
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Lcom/uc/crashsdk/a/a;->a(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v10, :cond_64a

    .line 4007
    sget-object v0, Lcom/uc/crashsdk/e;->T:Ljava/lang/Thread$UncaughtExceptionHandler;

    if-eqz v0, :cond_64a

    .line 4008
    invoke-interface {v0, v1, v2}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    .line 4013
    :cond_64a
    invoke-static {}, Lcom/uc/crashsdk/b;->B()Z

    move-result v0

    if-eqz v0, :cond_65e

    if-nez v9, :cond_65e

    .line 4014
    invoke-static {}, Lcom/uc/crashsdk/a/g;->a()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/uc/crashsdk/b;->b(Landroid/content/Context;)V
    :try_end_659
    .catchall {:try_start_626 .. :try_end_659} :catchall_65a

    goto :goto_65e

    :catchall_65a
    move-exception v0

    .line 4016
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    :cond_65e
    :goto_65e
    const/4 v1, 0x1

    .line 4020
    sput-boolean v1, Lcom/uc/crashsdk/e;->V:Z

    .line 4021
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    if-lez v0, :cond_66e

    .line 4022
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    .line 3977
    :cond_66e
    throw v3
.end method

.method public uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .registers 4

    const/4 v0, 0x0

    .line 3822
    invoke-virtual {p0, p1, p2, v0}, Lcom/uc/crashsdk/e;->a(Ljava/lang/Thread;Ljava/lang/Throwable;Z)V

    return-void
.end method

###### Class com.uc.crashsdk.e.a (com.uc.crashsdk.e$a)
.class final Lcom/uc/crashsdk/e$a;
.super Ljava/io/OutputStream;
.source "ProGuard"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/uc/crashsdk/e;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# instance fields
.field private final a:J

.field private final b:Ljava/io/OutputStream;

.field private c:I

.field private d:I

.field private e:Z


# direct methods
.method constructor <init>(JLjava/io/OutputStream;)V
    .registers 5

    .line 159
    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    const/4 v0, 0x0

    .line 155
    iput v0, p0, Lcom/uc/crashsdk/e$a;->c:I

    .line 156
    iput v0, p0, Lcom/uc/crashsdk/e$a;->d:I

    .line 157
    iput-boolean v0, p0, Lcom/uc/crashsdk/e$a;->e:Z

    .line 160
    iput-wide p1, p0, Lcom/uc/crashsdk/e$a;->a:J

    .line 161
    iput-object p3, p0, Lcom/uc/crashsdk/e$a;->b:Ljava/io/OutputStream;

    return-void
.end method

.method private a([BII)I
    .registers 9

    .line 166
    iget v0, p0, Lcom/uc/crashsdk/e$a;->d:I

    add-int/2addr v0, p3

    iput v0, p0, Lcom/uc/crashsdk/e$a;->d:I

    .line 167
    iget-boolean v0, p0, Lcom/uc/crashsdk/e$a;->e:Z

    if-eqz v0, :cond_b

    const/4 p1, 0x0

    return p1

    .line 172
    :cond_b
    invoke-static {}, Lcom/uc/crashsdk/g;->A()I

    move-result v0

    if-lez v0, :cond_19

    .line 173
    iget v1, p0, Lcom/uc/crashsdk/e$a;->c:I

    add-int v2, v1, p3

    if-le v2, v0, :cond_19

    sub-int/2addr v0, v1

    goto :goto_1a

    :cond_19
    move v0, p3

    .line 176
    :goto_1a
    iget v1, p0, Lcom/uc/crashsdk/e$a;->c:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/uc/crashsdk/e$a;->c:I

    .line 177
    iget-wide v1, p0, Lcom/uc/crashsdk/e$a;->a:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-eqz v1, :cond_30

    .line 178
    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, p1, p2, v0}, Ljava/lang/String;-><init>([BII)V

    invoke-direct {p0, v1}, Lcom/uc/crashsdk/e$a;->b(Ljava/lang/String;)V

    goto :goto_35

    .line 180
    :cond_30
    iget-object v1, p0, Lcom/uc/crashsdk/e$a;->b:Ljava/io/OutputStream;

    invoke-virtual {v1, p1, p2, v0}, Ljava/io/OutputStream;->write([BII)V

    :goto_35
    if-ge v0, p3, :cond_3a

    const/4 p1, 0x1

    .line 184
    iput-boolean p1, p0, Lcom/uc/crashsdk/e$a;->e:Z

    :cond_3a
    return v0
.end method

.method private b(Ljava/lang/String;)V
    .registers 4

    .line 261
    sget-boolean v0, Lcom/uc/crashsdk/b;->d:Z

    if-eqz v0, :cond_9

    .line 262
    iget-wide v0, p0, Lcom/uc/crashsdk/e$a;->a:J

    invoke-static {v0, v1, p1}, Lcom/uc/crashsdk/JNIBridge;->nativeClientWriteData(JLjava/lang/String;)I

    :cond_9
    return-void
.end method


# virtual methods
.method final a()V
    .registers 7

    .line 191
    :try_start_0
    iget v0, p0, Lcom/uc/crashsdk/e$a;->d:I

    iget v1, p0, Lcom/uc/crashsdk/e$a;->c:I

    sub-int/2addr v0, v1

    if-lez v0, :cond_11

    const-string v0, "\n"

    .line 192
    invoke-virtual {p0, v0}, Lcom/uc/crashsdk/e$a;->a(Ljava/lang/String;)V

    const-string v0, "--- --- --- --- --- --- --- --- --- --- --- --- --- --- --- ---\n"

    .line 193
    invoke-virtual {p0, v0}, Lcom/uc/crashsdk/e$a;->a(Ljava/lang/String;)V

    .line 196
    :cond_11
    invoke-static {}, Lcom/uc/crashsdk/g;->A()I

    move-result v0

    .line 197
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v2, "Full: %d bytes, write: %d bytes, limit: %d bytes, reject: %d bytes.\n"

    const/4 v3, 0x4

    new-array v3, v3, [Ljava/lang/Object;

    iget v4, p0, Lcom/uc/crashsdk/e$a;->d:I

    .line 199
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    iget v4, p0, Lcom/uc/crashsdk/e$a;->c:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x1

    aput-object v4, v3, v5

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v4, 0x2

    aput-object v0, v3, v4

    iget v0, p0, Lcom/uc/crashsdk/e$a;->d:I

    iget v4, p0, Lcom/uc/crashsdk/e$a;->c:I

    sub-int/2addr v0, v4

    .line 200
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v4, 0x3

    aput-object v0, v3, v4

    .line 197
    invoke-static {v1, v2, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 201
    invoke-virtual {p0, v0}, Lcom/uc/crashsdk/e$a;->a(Ljava/lang/String;)V
    :try_end_48
    .catchall {:try_start_0 .. :try_end_48} :catchall_49

    return-void

    :catchall_49
    move-exception v0

    .line 202
    invoke-static {v0}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method final a(Ljava/lang/String;)V
    .registers 6

    .line 208
    invoke-static {}, Lcom/uc/crashsdk/e;->H()Z

    move-result v0

    if-eqz v0, :cond_11

    invoke-static {}, Lcom/uc/crashsdk/e;->I()Z

    move-result v0

    if-eqz v0, :cond_11

    const-string v0, "DEBUG"

    .line 209
    invoke-static {v0, p1}, Lcom/uc/crashsdk/a/a;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 211
    :cond_11
    iget-wide v0, p0, Lcom/uc/crashsdk/e$a;->a:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1d

    .line 212
    invoke-direct {p0, p1}, Lcom/uc/crashsdk/e$a;->b(Ljava/lang/String;)V

    return-void

    .line 214
    :cond_1d
    iget-object v0, p0, Lcom/uc/crashsdk/e$a;->b:Ljava/io/OutputStream;

    const-string v1, "UTF-8"

    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write([B)V

    return-void
.end method

.method public final write(I)V
    .registers 10

    .line 220
    invoke-static {}, Lcom/uc/crashsdk/e;->H()Z

    move-result v0

    const/4 v1, 0x0

    const-string v2, "%c"

    const/4 v3, 0x1

    if-eqz v0, :cond_23

    invoke-static {}, Lcom/uc/crashsdk/e;->I()Z

    move-result v0

    if-eqz v0, :cond_23

    .line 221
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    new-array v4, v3, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v1

    invoke-static {v0, v2, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v4, "DEBUG"

    invoke-static {v4, v0}, Lcom/uc/crashsdk/a/a;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 223
    :cond_23
    iget-wide v4, p0, Lcom/uc/crashsdk/e$a;->a:J

    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    if-eqz v0, :cond_3d

    .line 224
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    new-array v4, v3, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v4, v1

    invoke-static {v0, v2, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/uc/crashsdk/e$a;->b(Ljava/lang/String;)V

    goto :goto_42

    .line 226
    :cond_3d
    iget-object v0, p0, Lcom/uc/crashsdk/e$a;->b:Ljava/io/OutputStream;

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write(I)V

    .line 228
    :goto_42
    iget p1, p0, Lcom/uc/crashsdk/e$a;->c:I

    add-int/2addr p1, v3

    iput p1, p0, Lcom/uc/crashsdk/e$a;->c:I

    .line 229
    iget p1, p0, Lcom/uc/crashsdk/e$a;->d:I

    add-int/2addr p1, v3

    iput p1, p0, Lcom/uc/crashsdk/e$a;->d:I

    return-void
.end method

.method public final write([B)V
    .registers 5

    .line 249
    invoke-static {}, Lcom/uc/crashsdk/e;->H()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_21

    invoke-static {}, Lcom/uc/crashsdk/e;->I()Z

    move-result v0

    if-eqz v0, :cond_21

    .line 251
    array-length v0, p1

    const/4 v2, 0x1

    if-ne v0, v2, :cond_17

    aget-byte v0, p1, v1

    const/16 v2, 0xa

    if-eq v0, v2, :cond_21

    .line 253
    :cond_17
    :try_start_17
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p1}, Ljava/lang/String;-><init>([B)V

    const-string v2, "DEBUG"

    invoke-static {v2, v0}, Lcom/uc/crashsdk/a/a;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_21
    .catchall {:try_start_17 .. :try_end_21} :catchall_21

    .line 257
    :catchall_21
    :cond_21
    array-length v0, p1

    invoke-direct {p0, p1, v1, v0}, Lcom/uc/crashsdk/e$a;->a([BII)I

    return-void
.end method

.method public final write([BII)V
    .registers 7

    .line 235
    invoke-static {}, Lcom/uc/crashsdk/e;->H()Z

    move-result v0

    if-eqz v0, :cond_25

    invoke-static {}, Lcom/uc/crashsdk/e;->I()Z

    move-result v0

    if-eqz v0, :cond_25

    .line 236
    new-array v0, p3, [B

    const/4 v1, 0x0

    .line 237
    invoke-static {p1, p2, v0, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/4 v2, 0x1

    if-ne p3, v2, :cond_1b

    .line 238
    aget-byte v1, v0, v1

    const/16 v2, 0xa

    if-eq v1, v2, :cond_25

    .line 240
    :cond_1b
    :try_start_1b
    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, v0}, Ljava/lang/String;-><init>([B)V

    const-string v0, "DEBUG"

    invoke-static {v0, v1}, Lcom/uc/crashsdk/a/a;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_25
    .catchall {:try_start_1b .. :try_end_25} :catchall_25

    .line 244
    :catchall_25
    :cond_25
    invoke-direct {p0, p1, p2, p3}, Lcom/uc/crashsdk/e$a;->a([BII)I

    return-void
.end method

###### Class com.uc.crashsdk.e.b (com.uc.crashsdk.e$b)
.class final Lcom/uc/crashsdk/e$b;
.super Ljava/lang/Object;
.source "ProGuard"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/uc/crashsdk/e;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Ljava/io/File;",
        ">;"
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 575
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(B)V
    .registers 2

    .line 575
    invoke-direct {p0}, Lcom/uc/crashsdk/e$b;-><init>()V

    return-void
.end method


# virtual methods
.method public final synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 7

    .line 575
    check-cast p1, Ljava/io/File;

    check-cast p2, Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    invoke-virtual {p2}, Ljava/io/File;->lastModified()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-lez v0, :cond_12

    const/4 p1, 0x1

    return p1

    :cond_12
    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    invoke-virtual {p2}, Ljava/io/File;->lastModified()J

    move-result-wide p1

    cmp-long p1, v0, p1

    if-gez p1, :cond_20

    const/4 p1, -0x1

    return p1

    :cond_20
    const/4 p1, 0x0

    return p1
.end method

###### Class com.uc.crashsdk.e.c (com.uc.crashsdk.e$c)
.class final Lcom/uc/crashsdk/e$c;
.super Landroid/content/BroadcastReceiver;
.source "ProGuard"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/uc/crashsdk/e;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "c"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 3445
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(B)V
    .registers 2

    .line 3445
    invoke-direct {p0}, Lcom/uc/crashsdk/e$c;-><init>()V

    return-void
.end method


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5

    .line 3450
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.intent.action.BATTERY_CHANGED"

    .line 3454
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_67

    const-string p1, "level"

    const/4 v0, -0x1

    .line 3455
    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    invoke-static {p1}, Lcom/uc/crashsdk/e;->c(I)I

    const-string p1, "scale"

    .line 3456
    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    invoke-static {p1}, Lcom/uc/crashsdk/e;->d(I)I

    const-string/jumbo p1, "voltage"

    .line 3458
    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    invoke-static {p1}, Lcom/uc/crashsdk/e;->e(I)I

    const-string p1, "health"

    .line 3459
    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    invoke-static {p1}, Lcom/uc/crashsdk/e;->f(I)I

    const-string p1, "plugged"

    .line 3460
    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    invoke-static {p1}, Lcom/uc/crashsdk/e;->g(I)I

    const-string/jumbo p1, "status"

    .line 3461
    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    invoke-static {p1}, Lcom/uc/crashsdk/e;->h(I)I

    const-string/jumbo p1, "temperature"

    .line 3462
    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    invoke-static {p1}, Lcom/uc/crashsdk/e;->i(I)I

    const-string/jumbo p1, "technology"

    .line 3464
    invoke-virtual {p2, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/uc/crashsdk/e;->g(Ljava/lang/String;)Ljava/lang/String;

    .line 3474
    invoke-static {}, Lcom/uc/crashsdk/e;->J()I

    move-result p1

    const/4 p2, 0x2

    if-lt p1, p2, :cond_88

    .line 3475
    invoke-static {}, Lcom/uc/crashsdk/e;->K()V

    .line 3476
    invoke-static {}, Lcom/uc/crashsdk/e;->L()I

    return-void

    :cond_67
    const-string p2, "android.intent.action.BATTERY_LOW"

    .line 3478
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_89

    const-string v1, "android.intent.action.BATTERY_OKAY"

    .line 3479
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_78

    goto :goto_89

    :cond_78
    const-string p2, "android.intent.action.ANR"

    .line 3487
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_88

    .line 3489
    :try_start_80
    invoke-static {p1}, Lcom/uc/crashsdk/e;->c(Landroid/content/Context;)Z
    :try_end_83
    .catchall {:try_start_80 .. :try_end_83} :catchall_84

    return-void

    :catchall_84
    move-exception p1

    .line 3490
    invoke-static {p1}, Lcom/uc/crashsdk/a/g;->a(Ljava/lang/Throwable;)V

    :cond_88
    return-void

    .line 3480
    :cond_89
    :goto_89
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    invoke-static {p1}, Lcom/uc/crashsdk/e;->g(Z)Z

    .line 3486
    invoke-static {}, Lcom/uc/crashsdk/e;->K()V

    return-void
.end method

###### Class com.uc.crashsdk.e.d (com.uc.crashsdk.e$d)
.class final Lcom/uc/crashsdk/e$d;
.super Ljava/lang/Object;
.source "ProGuard"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/uc/crashsdk/e;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "d"
.end annotation


# instance fields
.field a:J

.field b:J

.field c:I

.field d:I

.field e:Z

.field f:Z

.field g:Z


# direct methods
.method private constructor <init>()V
    .registers 3

    .line 2404
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 2405
    iput-wide v0, p0, Lcom/uc/crashsdk/e$d;->a:J

    .line 2406
    iput-wide v0, p0, Lcom/uc/crashsdk/e$d;->b:J

    const/4 v0, 0x0

    .line 2407
    iput v0, p0, Lcom/uc/crashsdk/e$d;->c:I

    .line 2408
    iput v0, p0, Lcom/uc/crashsdk/e$d;->d:I

    .line 2410
    iput-boolean v0, p0, Lcom/uc/crashsdk/e$d;->e:Z

    .line 2411
    iput-boolean v0, p0, Lcom/uc/crashsdk/e$d;->f:Z

    .line 2412
    iput-boolean v0, p0, Lcom/uc/crashsdk/e$d;->g:Z

    return-void
.end method

.method synthetic constructor <init>(B)V
    .registers 2

    .line 2404
    invoke-direct {p0}, Lcom/uc/crashsdk/e$d;-><init>()V

    return-void
.end method
