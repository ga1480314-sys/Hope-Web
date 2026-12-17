###### Class com.efs.sdk.base.core.b.a (com.efs.sdk.base.core.b.a)
.class public final Lcom/efs/sdk/base/core/b/a;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/efs/sdk/base/core/b/a$a;,
        Lcom/efs/sdk/base/core/b/a$b;
    }
.end annotation


# instance fields
.field public a:Z

.field public b:Z

.field public c:Lcom/efs/sdk/base/core/b/b;

.field public d:Lcom/efs/sdk/base/core/b/a$a;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 45
    iput-boolean v0, p0, Lcom/efs/sdk/base/core/b/a;->a:Z

    const/4 v0, 0x1

    .line 50
    iput-boolean v0, p0, Lcom/efs/sdk/base/core/b/a;->b:Z

    .line 60
    new-instance v0, Lcom/efs/sdk/base/core/b/b;

    invoke-direct {v0}, Lcom/efs/sdk/base/core/b/b;-><init>()V

    iput-object v0, p0, Lcom/efs/sdk/base/core/b/a;->c:Lcom/efs/sdk/base/core/b/b;

    .line 61
    new-instance v0, Lcom/efs/sdk/base/core/b/a$a;

    invoke-direct {v0}, Lcom/efs/sdk/base/core/b/a$a;-><init>()V

    iput-object v0, p0, Lcom/efs/sdk/base/core/b/a;->d:Lcom/efs/sdk/base/core/b/a$a;

    return-void
.end method

.method synthetic constructor <init>(B)V
    .registers 2

    .line 33
    invoke-direct {p0}, Lcom/efs/sdk/base/core/b/a;-><init>()V

    return-void
.end method

.method static a(Ljava/lang/String;)Z
    .registers 6

    const/4 v0, 0x1

    :try_start_1
    const-string v1, "_"

    .line 248
    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 249
    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v1
    :try_end_10
    .catchall {:try_start_1 .. :try_end_10} :catchall_26

    .line 254
    invoke-static {}, Lcom/efs/sdk/base/core/a/a;->a()Lcom/efs/sdk/base/core/a/a;

    invoke-static {}, Lcom/efs/sdk/base/core/a/a;->b()J

    move-result-wide v3

    sub-long/2addr v3, v1

    invoke-static {v3, v4}, Ljava/lang/Math;->abs(J)J

    move-result-wide v1

    const-wide/32 v3, 0x240c8400

    cmp-long p0, v1, v3

    if-ltz p0, :cond_24

    return v0

    :cond_24
    const/4 p0, 0x0

    return p0

    :catchall_26
    return v0
.end method

.method static b(Ljava/io/File;)V
    .registers 3

    .line 298
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "wa_"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_16

    .line 3053
    invoke-static {}, Lcom/efs/sdk/base/core/f/f$a;->a()Lcom/efs/sdk/base/core/f/f;

    move-result-object v0

    .line 3159
    iget-object v0, v0, Lcom/efs/sdk/base/core/f/f;->c:Lcom/efs/sdk/base/core/f/d;

    invoke-virtual {v0}, Lcom/efs/sdk/base/core/f/d;->e()V

    .line 301
    :cond_16
    invoke-static {p0}, Lcom/efs/sdk/base/core/util/b;->b(Ljava/io/File;)V

    return-void
.end method

.method static c(Ljava/io/File;)V
    .registers 4

    .line 322
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "file is expire: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", now is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/efs/sdk/base/core/a/a;->a()Lcom/efs/sdk/base/core/a/a;

    invoke-static {}, Lcom/efs/sdk/base/core/a/a;->b()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "efs.cache"

    invoke-static {v1, v0}, Lcom/efs/sdk/base/core/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 324
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "wa_"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3f

    .line 4053
    invoke-static {}, Lcom/efs/sdk/base/core/f/f$a;->a()Lcom/efs/sdk/base/core/f/f;

    move-result-object v0

    .line 4152
    iget-object v0, v0, Lcom/efs/sdk/base/core/f/f;->c:Lcom/efs/sdk/base/core/f/d;

    invoke-virtual {v0}, Lcom/efs/sdk/base/core/f/d;->d()V

    .line 327
    :cond_3f
    invoke-static {p0}, Lcom/efs/sdk/base/core/util/b;->b(Ljava/io/File;)V

    return-void
.end method


# virtual methods
.method public final a(Ljava/io/File;)Lcom/efs/sdk/base/core/d/b;
    .registers 6

    const/4 v0, 0x0

    .line 260
    :try_start_1
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_8

    return-object v0

    .line 265
    :cond_8
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/efs/sdk/base/core/b/a;->a(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_16

    .line 266
    invoke-static {p1}, Lcom/efs/sdk/base/core/b/a;->c(Ljava/io/File;)V

    return-object v0

    .line 270
    :cond_16
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/efs/sdk/base/core/util/b;->b(Ljava/lang/String;)Lcom/efs/sdk/base/core/d/b;

    move-result-object v1

    if-nez v1, :cond_24

    .line 273
    invoke-static {p1}, Lcom/efs/sdk/base/core/b/a;->b(Ljava/io/File;)V

    return-object v0

    .line 277
    :cond_24
    iget-object v2, p0, Lcom/efs/sdk/base/core/b/a;->c:Lcom/efs/sdk/base/core/b/b;

    .line 2140
    iget-object v3, v1, Lcom/efs/sdk/base/core/d/b;->a:Lcom/efs/sdk/base/core/d/a;

    iget-byte v3, v3, Lcom/efs/sdk/base/core/d/a;->b:B

    .line 277
    invoke-virtual {v2, v3}, Lcom/efs/sdk/base/core/b/b;->a(B)Lcom/efs/sdk/base/core/b/e;

    move-result-object v2

    if-nez v2, :cond_34

    .line 280
    invoke-static {p1}, Lcom/efs/sdk/base/core/b/a;->b(Ljava/io/File;)V

    return-object v0

    .line 283
    :cond_34
    invoke-interface {v2, p1, v1}, Lcom/efs/sdk/base/core/b/e;->a(Ljava/io/File;Lcom/efs/sdk/base/core/d/b;)Z

    move-result v2

    if-nez v2, :cond_3e

    .line 286
    invoke-static {p1}, Lcom/efs/sdk/base/core/b/a;->b(Ljava/io/File;)V
    :try_end_3d
    .catchall {:try_start_1 .. :try_end_3d} :catchall_3f

    return-object v0

    :cond_3e
    return-object v1

    :catchall_3f
    move-exception v1

    const-string v2, "efs.cache"

    .line 291
    invoke-static {v2, v1}, Lcom/efs/sdk/base/core/util/Log;->w(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 292
    invoke-static {p1}, Lcom/efs/sdk/base/core/b/a;->b(Ljava/io/File;)V

    return-object v0
.end method

.method public final a()V
    .registers 10

    .line 183
    invoke-static {}, Lcom/efs/sdk/base/core/controller/ControllerCenter;->getGlobalEnvStruct()Lcom/efs/sdk/base/core/config/GlobalEnvStruct;

    move-result-object v0

    iget-object v0, v0, Lcom/efs/sdk/base/core/config/GlobalEnvStruct;->mAppContext:Landroid/content/Context;

    invoke-static {}, Lcom/efs/sdk/base/core/controller/ControllerCenter;->getGlobalEnvStruct()Lcom/efs/sdk/base/core/config/GlobalEnvStruct;

    move-result-object v1

    invoke-virtual {v1}, Lcom/efs/sdk/base/core/config/GlobalEnvStruct;->getAppid()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/efs/sdk/base/core/util/a;->d(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 185
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_91

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_20

    goto/16 :goto_91

    .line 189
    :cond_20
    invoke-virtual {v0}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_91

    .line 191
    array-length v2, v1

    if-gtz v2, :cond_2a

    goto :goto_91

    .line 195
    :cond_2a
    array-length v2, v1

    const/4 v3, 0x0

    :goto_2c
    if-ge v3, v2, :cond_91

    aget-object v4, v1, v3

    .line 197
    invoke-static {}, Lcom/efs/sdk/base/core/controller/ControllerCenter;->getGlobalEnvStruct()Lcom/efs/sdk/base/core/config/GlobalEnvStruct;

    move-result-object v5

    iget-object v5, v5, Lcom/efs/sdk/base/core/config/GlobalEnvStruct;->mAppContext:Landroid/content/Context;

    invoke-static {v5, v4}, Lcom/efs/sdk/base/core/util/ProcessUtil;->isProcessExist(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_8e

    .line 202
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 203
    invoke-static {v5}, Lcom/efs/sdk/base/core/util/b;->d(Ljava/io/File;)Ljava/util/List;

    move-result-object v4

    .line 206
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_8b

    .line 211
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_4f
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_8b

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/io/File;

    .line 213
    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/efs/sdk/base/core/b/a;->a(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_69

    .line 214
    invoke-static {v6}, Lcom/efs/sdk/base/core/b/a;->c(Ljava/io/File;)V

    goto :goto_4f

    .line 218
    :cond_69
    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/efs/sdk/base/core/util/b;->b(Ljava/lang/String;)Lcom/efs/sdk/base/core/d/b;

    move-result-object v7

    if-nez v7, :cond_77

    .line 221
    invoke-static {v6}, Lcom/efs/sdk/base/core/b/a;->b(Ljava/io/File;)V

    goto :goto_4f

    .line 225
    :cond_77
    iget-object v8, p0, Lcom/efs/sdk/base/core/b/a;->c:Lcom/efs/sdk/base/core/b/b;

    .line 1140
    iget-object v7, v7, Lcom/efs/sdk/base/core/d/b;->a:Lcom/efs/sdk/base/core/d/a;

    iget-byte v7, v7, Lcom/efs/sdk/base/core/d/a;->b:B

    .line 225
    invoke-virtual {v8, v7}, Lcom/efs/sdk/base/core/b/b;->a(B)Lcom/efs/sdk/base/core/b/e;

    move-result-object v7

    if-nez v7, :cond_87

    .line 228
    invoke-static {v6}, Lcom/efs/sdk/base/core/b/a;->b(Ljava/io/File;)V

    goto :goto_4f

    .line 231
    :cond_87
    invoke-interface {v7, v6}, Lcom/efs/sdk/base/core/b/e;->a(Ljava/io/File;)V

    goto :goto_4f

    .line 235
    :cond_8b
    invoke-static {v5}, Lcom/efs/sdk/base/core/util/b;->b(Ljava/io/File;)V

    :cond_8e
    add-int/lit8 v3, v3, 0x1

    goto :goto_2c

    :cond_91
    :goto_91
    return-void
.end method

###### Class com.efs.sdk.base.core.b.a.C0010a (com.efs.sdk.base.core.b.a$a)
.class public final Lcom/efs/sdk/base/core/b/a$a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/efs/sdk/base/core/b/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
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
.method public constructor <init>()V
    .registers 1

    .line 330
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 5

    .line 330
    check-cast p1, Ljava/io/File;

    check-cast p2, Ljava/io/File;

    .line 1334
    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    invoke-virtual {p2}, Ljava/io/File;->lastModified()J

    move-result-wide p1

    sub-long/2addr v0, p1

    const-wide/16 p1, 0x0

    cmp-long p1, v0, p1

    if-lez p1, :cond_15

    const/4 p1, 0x1

    return p1

    :cond_15
    if-nez p1, :cond_19

    const/4 p1, 0x0

    return p1

    :cond_19
    const/4 p1, -0x1

    return p1
.end method

###### Class com.efs.sdk.base.core.b.a.b (com.efs.sdk.base.core.b.a$b)
.class public final Lcom/efs/sdk/base/core/b/a$b;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/efs/sdk/base/core/b/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# static fields
.field private static final a:Lcom/efs/sdk/base/core/b/a;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 68
    new-instance v0, Lcom/efs/sdk/base/core/b/a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/efs/sdk/base/core/b/a;-><init>(B)V

    sput-object v0, Lcom/efs/sdk/base/core/b/a$b;->a:Lcom/efs/sdk/base/core/b/a;

    return-void
.end method

.method public static synthetic a()Lcom/efs/sdk/base/core/b/a;
    .registers 1

    .line 67
    sget-object v0, Lcom/efs/sdk/base/core/b/a$b;->a:Lcom/efs/sdk/base/core/b/a;

    return-object v0
.end method
