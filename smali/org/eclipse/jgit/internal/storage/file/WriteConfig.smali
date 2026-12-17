###### Class org.eclipse.jgit.internal.storage.file.WriteConfig (org.eclipse.jgit.internal.storage.file.WriteConfig)
.class Lorg/eclipse/jgit/internal/storage/file/WriteConfig;
.super Ljava/lang/Object;
.source "WriteConfig.java"


# static fields
.field static final KEY:Lorg/eclipse/jgit/lib/Config$SectionParser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/lib/Config$SectionParser<",
            "Lorg/eclipse/jgit/internal/storage/file/WriteConfig;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final compression:I

.field private final fsyncObjectFiles:Z

.field private final fsyncRefFiles:Z


# direct methods
.method public static synthetic $r8$lambda$WzFlZiRvupL_T86zQGSKjdmgdmU(Lorg/eclipse/jgit/lib/Config;)Lorg/eclipse/jgit/internal/storage/file/WriteConfig;
    .registers 2

    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/WriteConfig;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/internal/storage/file/WriteConfig;-><init>(Lorg/eclipse/jgit/lib/Config;)V

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 19
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/WriteConfig$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/eclipse/jgit/internal/storage/file/WriteConfig$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/internal/storage/file/WriteConfig;->KEY:Lorg/eclipse/jgit/lib/Config$SectionParser;

    return-void
.end method

.method private constructor <init>(Lorg/eclipse/jgit/lib/Config;)V
    .registers 5

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    sget-object v0, Lorg/eclipse/jgit/lib/CoreConfig;->KEY:Lorg/eclipse/jgit/lib/Config$SectionParser;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/lib/Config;->get(Lorg/eclipse/jgit/lib/Config$SectionParser;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/lib/CoreConfig;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/CoreConfig;->getCompression()I

    move-result v0

    iput v0, p0, Lorg/eclipse/jgit/internal/storage/file/WriteConfig;->compression:I

    const-string v0, "core"

    const-string v1, "fsyncobjectfiles"

    const/4 v2, 0x0

    .line 29
    invoke-virtual {p1, v0, v1, v2}, Lorg/eclipse/jgit/lib/Config;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lorg/eclipse/jgit/internal/storage/file/WriteConfig;->fsyncObjectFiles:Z

    const-string v1, "fsyncreffiles"

    .line 30
    invoke-virtual {p1, v0, v1, v2}, Lorg/eclipse/jgit/lib/Config;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lorg/eclipse/jgit/internal/storage/file/WriteConfig;->fsyncRefFiles:Z

    return-void
.end method


# virtual methods
.method getCompression()I
    .registers 2

    .line 34
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/file/WriteConfig;->compression:I

    return v0
.end method

.method getFSyncObjectFiles()Z
    .registers 2

    .line 38
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/file/WriteConfig;->fsyncObjectFiles:Z

    return v0
.end method

.method getFSyncRefFiles()Z
    .registers 2

    .line 42
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/file/WriteConfig;->fsyncRefFiles:Z

    return v0
.end method

###### Class org.eclipse.jgit.internal.storage.file.WriteConfig$$ExternalSyntheticLambda0 (org.eclipse.jgit.internal.storage.file.WriteConfig$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/file/WriteConfig$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/eclipse/jgit/lib/Config$SectionParser;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final parse(Lorg/eclipse/jgit/lib/Config;)Ljava/lang/Object;
    .registers 2

    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/file/WriteConfig;->$r8$lambda$WzFlZiRvupL_T86zQGSKjdmgdmU(Lorg/eclipse/jgit/lib/Config;)Lorg/eclipse/jgit/internal/storage/file/WriteConfig;

    move-result-object p1

    return-object p1
.end method
