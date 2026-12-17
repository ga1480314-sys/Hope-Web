###### Class org.eclipse.jgit.internal.storage.file.PackFile (org.eclipse.jgit.internal.storage.file.PackFile)
.class public Lorg/eclipse/jgit/internal/storage/file/PackFile;
.super Ljava/io/File;
.source "PackFile.java"


# static fields
.field private static final PREFIX:Ljava/lang/String; = "pack-"

.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private final base:Ljava/lang/String;

.field private final hasOldPrefix:Z

.field private final id:Ljava/lang/String;

.field private final packExt:Lorg/eclipse/jgit/internal/storage/pack/PackExt;


# direct methods
.method public constructor <init>(Ljava/io/File;)V
    .registers 3

    .line 51
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lorg/eclipse/jgit/internal/storage/file/PackFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/File;Ljava/lang/String;)V
    .registers 6

    .line 91
    invoke-direct {p0, p1, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/16 p1, 0x2e

    .line 92
    invoke-virtual {p2, p1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result p1

    const/4 v0, 0x0

    if-gez p1, :cond_14

    .line 95
    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/PackFile;->base:Ljava/lang/String;

    .line 96
    iput-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackFile;->hasOldPrefix:Z

    const/4 p1, 0x0

    .line 97
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackFile;->packExt:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    goto :goto_41

    .line 99
    :cond_14
    invoke-virtual {p2, v0, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackFile;->base:Ljava/lang/String;

    const/4 v1, 0x1

    add-int/2addr p1, v1

    .line 100
    invoke-virtual {p2, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 101
    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->getPackExt(Ljava/lang/String;)Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    move-result-object p2

    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/PackFile;->packExt:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    .line 103
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->getExtension()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    sub-int/2addr p2, v2

    .line 102
    invoke-virtual {p1, v0, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 104
    invoke-static {v1}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->getExtPrefix(Z)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    iput-boolean p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackFile;->hasOldPrefix:Z

    .line 107
    :goto_41
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackFile;->base:Ljava/lang/String;

    const-string p2, "pack-"

    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_53

    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackFile;->base:Ljava/lang/String;

    const/4 p2, 0x5

    invoke-virtual {p1, p2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_55

    :cond_53
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackFile;->base:Ljava/lang/String;

    :goto_55
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackFile;->id:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/io/File;Ljava/lang/String;Lorg/eclipse/jgit/internal/storage/pack/PackExt;)V
    .registers 4

    .line 79
    invoke-static {p2, p3}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->createName(Ljava/lang/String;Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/internal/storage/file/PackFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/File;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/internal/storage/pack/PackExt;)V
    .registers 4

    .line 65
    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/file/PackFile;-><init>(Ljava/io/File;Ljava/lang/String;Lorg/eclipse/jgit/internal/storage/pack/PackExt;)V

    return-void
.end method

.method private static createName(Ljava/lang/String;Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Ljava/lang/String;
    .registers 4

    .line 41
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "pack-"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 v0, 0x2e

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->getExtension()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getExtPrefix(Z)Ljava/lang/String;
    .registers 1

    if-eqz p0, :cond_5

    const-string p0, "old-"

    goto :goto_7

    :cond_5
    const-string p0, ""

    :goto_7
    return-object p0
.end method

.method private getExtension()Ljava/lang/String;
    .registers 2

    .line 171
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackFile;->packExt:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    if-nez v0, :cond_7

    const-string v0, ""

    goto :goto_b

    :cond_7
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->getExtension()Ljava/lang/String;

    move-result-object v0

    :goto_b
    return-object v0
.end method

.method private getName(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Ljava/lang/String;
    .registers 4

    .line 163
    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackFile;->base:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v1, 0x2e

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackFile;->hasOldPrefix:Z

    invoke-static {v1}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->getExtPrefix(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->getExtension()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private getName(Z)Ljava/lang/String;
    .registers 4

    .line 167
    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackFile;->base:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v1, 0x2e

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->getExtPrefix(Z)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->getExtension()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private static getPackExt(Ljava/lang/String;)Lorg/eclipse/jgit/internal/storage/pack/PackExt;
    .registers 7

    .line 179
    invoke-static {}, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->values()[Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_7
    if-ge v3, v1, :cond_19

    aget-object v4, v0, v3

    .line 180
    invoke-virtual {v4}, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->getExtension()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_16

    return-object v4

    :cond_16
    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    .line 184
    :cond_19
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 185
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->unrecognizedPackExtension:Ljava/lang/String;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    aput-object p0, v3, v2

    .line 184
    invoke-static {v1, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public create(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Lorg/eclipse/jgit/internal/storage/file/PackFile;
    .registers 4

    .line 136
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/PackFile;

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->getParentFile()Ljava/io/File;

    move-result-object v1

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->getName(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Lorg/eclipse/jgit/internal/storage/file/PackFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public createForDirectory(Ljava/io/File;)Lorg/eclipse/jgit/internal/storage/file/PackFile;
    .registers 4

    .line 147
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/PackFile;

    const/4 v1, 0x0

    invoke-direct {p0, v1}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->getName(Z)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Lorg/eclipse/jgit/internal/storage/file/PackFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public createPreservedForDirectory(Ljava/io/File;)Lorg/eclipse/jgit/internal/storage/file/PackFile;
    .registers 4

    .line 159
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/PackFile;

    const/4 v1, 0x1

    invoke-direct {p0, v1}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->getName(Z)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Lorg/eclipse/jgit/internal/storage/file/PackFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public getId()Ljava/lang/String;
    .registers 2

    .line 116
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackFile;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getPackExt()Lorg/eclipse/jgit/internal/storage/pack/PackExt;
    .registers 2

    .line 125
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackFile;->packExt:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    return-object v0
.end method
