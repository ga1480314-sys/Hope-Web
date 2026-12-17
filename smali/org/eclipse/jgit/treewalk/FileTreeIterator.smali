###### Class org.eclipse.jgit.treewalk.FileTreeIterator (org.eclipse.jgit.treewalk.FileTreeIterator)
.class public Lorg/eclipse/jgit/treewalk/FileTreeIterator;
.super Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;
.source "FileTreeIterator.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/treewalk/FileTreeIterator$DefaultFileModeStrategy;,
        Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileEntry;,
        Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileModeStrategy;,
        Lorg/eclipse/jgit/treewalk/FileTreeIterator$NoGitlinksStrategy;
    }
.end annotation


# instance fields
.field protected final directory:Ljava/io/File;

.field protected final fileModeStrategy:Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileModeStrategy;

.field protected final fs:Lorg/eclipse/jgit/util/FS;


# direct methods
.method public constructor <init>(Ljava/io/File;Lorg/eclipse/jgit/util/FS;Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;)V
    .registers 5

    .line 106
    sget-object v0, Lorg/eclipse/jgit/treewalk/FileTreeIterator$DefaultFileModeStrategy;->INSTANCE:Lorg/eclipse/jgit/treewalk/FileTreeIterator$DefaultFileModeStrategy;

    invoke-direct {p0, p1, p2, p3, v0}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;-><init>(Ljava/io/File;Lorg/eclipse/jgit/util/FS;Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileModeStrategy;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/File;Lorg/eclipse/jgit/util/FS;Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileModeStrategy;)V
    .registers 5

    .line 127
    invoke-direct {p0, p3}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;-><init>(Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;)V

    .line 128
    iput-object p1, p0, Lorg/eclipse/jgit/treewalk/FileTreeIterator;->directory:Ljava/io/File;

    .line 129
    iput-object p2, p0, Lorg/eclipse/jgit/treewalk/FileTreeIterator;->fs:Lorg/eclipse/jgit/util/FS;

    .line 130
    iput-object p4, p0, Lorg/eclipse/jgit/treewalk/FileTreeIterator;->fileModeStrategy:Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileModeStrategy;

    .line 131
    invoke-direct {p0}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;->entries()[Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;->init([Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;)V

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 4

    .line 71
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v0

    sget-object v1, Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;->KEY:Lorg/eclipse/jgit/lib/Config$SectionParser;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/StoredConfig;->get(Lorg/eclipse/jgit/lib/Config$SectionParser;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;->isDirNoGitLinks()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 72
    sget-object v0, Lorg/eclipse/jgit/treewalk/FileTreeIterator$NoGitlinksStrategy;->INSTANCE:Lorg/eclipse/jgit/treewalk/FileTreeIterator$NoGitlinksStrategy;

    goto :goto_17

    .line 73
    :cond_15
    sget-object v0, Lorg/eclipse/jgit/treewalk/FileTreeIterator$DefaultFileModeStrategy;->INSTANCE:Lorg/eclipse/jgit/treewalk/FileTreeIterator$DefaultFileModeStrategy;

    :goto_17
    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileModeStrategy;)V

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileModeStrategy;)V
    .registers 7

    .line 87
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->getWorkTree()Ljava/io/File;

    move-result-object v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->getFS()Lorg/eclipse/jgit/util/FS;

    move-result-object v1

    .line 88
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v2

    sget-object v3, Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;->KEY:Lorg/eclipse/jgit/lib/Config$SectionParser;

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/lib/StoredConfig;->get(Lorg/eclipse/jgit/lib/Config$SectionParser;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;

    .line 89
    invoke-direct {p0, v0, v1, v2, p2}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;-><init>(Ljava/io/File;Lorg/eclipse/jgit/util/FS;Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileModeStrategy;)V

    .line 90
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;->initRootIterator(Lorg/eclipse/jgit/lib/Repository;)V

    return-void
.end method

.method protected constructor <init>(Lorg/eclipse/jgit/treewalk/FileTreeIterator;Ljava/io/File;Lorg/eclipse/jgit/util/FS;)V
    .registers 5

    .line 149
    iget-object v0, p1, Lorg/eclipse/jgit/treewalk/FileTreeIterator;->fileModeStrategy:Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileModeStrategy;

    invoke-direct {p0, p1, p2, p3, v0}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;-><init>(Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;Ljava/io/File;Lorg/eclipse/jgit/util/FS;Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileModeStrategy;)V

    return-void
.end method

.method protected constructor <init>(Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;Ljava/io/File;Lorg/eclipse/jgit/util/FS;Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileModeStrategy;)V
    .registers 5

    .line 171
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;-><init>(Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;)V

    .line 172
    iput-object p2, p0, Lorg/eclipse/jgit/treewalk/FileTreeIterator;->directory:Ljava/io/File;

    .line 173
    iput-object p3, p0, Lorg/eclipse/jgit/treewalk/FileTreeIterator;->fs:Lorg/eclipse/jgit/util/FS;

    .line 174
    iput-object p4, p0, Lorg/eclipse/jgit/treewalk/FileTreeIterator;->fileModeStrategy:Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileModeStrategy;

    .line 175
    invoke-direct {p0}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;->entries()[Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;->init([Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;)V

    return-void
.end method

.method private entries()[Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;
    .registers 4

    .line 212
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/FileTreeIterator;->fs:Lorg/eclipse/jgit/util/FS;

    iget-object v1, p0, Lorg/eclipse/jgit/treewalk/FileTreeIterator;->directory:Ljava/io/File;

    iget-object v2, p0, Lorg/eclipse/jgit/treewalk/FileTreeIterator;->fileModeStrategy:Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileModeStrategy;

    invoke-virtual {v0, v1, v2}, Lorg/eclipse/jgit/util/FS;->list(Ljava/io/File;Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileModeStrategy;)[Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public createSubtreeIterator(Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 182
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;->walksIgnoredDirectories()Z

    move-result p1

    if-nez p1, :cond_18

    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;->isEntryIgnored()Z

    move-result p1

    if-eqz p1, :cond_18

    .line 183
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;->getDirCacheIterator()Lorg/eclipse/jgit/dircache/DirCacheIterator;

    move-result-object p1

    if-nez p1, :cond_18

    .line 185
    new-instance p1, Lorg/eclipse/jgit/treewalk/EmptyTreeIterator;

    invoke-direct {p1, p0}, Lorg/eclipse/jgit/treewalk/EmptyTreeIterator;-><init>(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)V

    return-object p1

    .line 192
    :cond_18
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;->enterSubtree()Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object p1

    return-object p1
.end method

.method protected enterSubtree()Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;
    .registers 5

    .line 207
    new-instance v0, Lorg/eclipse/jgit/treewalk/FileTreeIterator;

    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;->current()Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileEntry;

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileEntry;->getFile()Ljava/io/File;

    move-result-object v1

    iget-object v2, p0, Lorg/eclipse/jgit/treewalk/FileTreeIterator;->fs:Lorg/eclipse/jgit/util/FS;

    .line 208
    iget-object v3, p0, Lorg/eclipse/jgit/treewalk/FileTreeIterator;->fileModeStrategy:Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileModeStrategy;

    .line 207
    invoke-direct {v0, p0, v1, v2, v3}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;-><init>(Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;Ljava/io/File;Lorg/eclipse/jgit/util/FS;Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileModeStrategy;)V

    return-object v0
.end method

.method public getDirectory()Ljava/io/File;
    .registers 2

    .line 414
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/FileTreeIterator;->directory:Ljava/io/File;

    return-object v0
.end method

.method public getEntryFile()Ljava/io/File;
    .registers 2

    .line 425
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;->current()Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileEntry;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileEntry;->getFile()Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method protected idSubmodule(Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;)[B
    .registers 3

    .line 431
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;->getDirectory()Ljava/io/File;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;->idSubmodule(Ljava/io/File;Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;)[B

    move-result-object p1

    return-object p1
.end method

.method protected readSymlinkTarget(Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;)Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 437
    iget-object p1, p0, Lorg/eclipse/jgit/treewalk/FileTreeIterator;->fs:Lorg/eclipse/jgit/util/FS;

    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;->getEntryFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/util/FS;->readSymLink(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class org.eclipse.jgit.treewalk.FileTreeIterator.DefaultFileModeStrategy (org.eclipse.jgit.treewalk.FileTreeIterator$DefaultFileModeStrategy)
.class public Lorg/eclipse/jgit/treewalk/FileTreeIterator$DefaultFileModeStrategy;
.super Ljava/lang/Object;
.source "FileTreeIterator.java"

# interfaces
.implements Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileModeStrategy;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/treewalk/FileTreeIterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DefaultFileModeStrategy"
.end annotation


# static fields
.field public static final INSTANCE:Lorg/eclipse/jgit/treewalk/FileTreeIterator$DefaultFileModeStrategy;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 246
    new-instance v0, Lorg/eclipse/jgit/treewalk/FileTreeIterator$DefaultFileModeStrategy;

    invoke-direct {v0}, Lorg/eclipse/jgit/treewalk/FileTreeIterator$DefaultFileModeStrategy;-><init>()V

    .line 245
    sput-object v0, Lorg/eclipse/jgit/treewalk/FileTreeIterator$DefaultFileModeStrategy;->INSTANCE:Lorg/eclipse/jgit/treewalk/FileTreeIterator$DefaultFileModeStrategy;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 241
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getMode(Ljava/io/File;Lorg/eclipse/jgit/util/FS$Attributes;)Lorg/eclipse/jgit/lib/FileMode;
    .registers 4

    .line 250
    invoke-virtual {p2}, Lorg/eclipse/jgit/util/FS$Attributes;->isSymbolicLink()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 251
    sget-object p1, Lorg/eclipse/jgit/lib/FileMode;->SYMLINK:Lorg/eclipse/jgit/lib/FileMode;

    return-object p1

    .line 252
    :cond_9
    invoke-virtual {p2}, Lorg/eclipse/jgit/util/FS$Attributes;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_22

    .line 253
    new-instance p2, Ljava/io/File;

    const-string v0, ".git"

    invoke-direct {p2, p1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_1f

    .line 254
    sget-object p1, Lorg/eclipse/jgit/lib/FileMode;->GITLINK:Lorg/eclipse/jgit/lib/FileMode;

    return-object p1

    .line 256
    :cond_1f
    sget-object p1, Lorg/eclipse/jgit/lib/FileMode;->TREE:Lorg/eclipse/jgit/lib/FileMode;

    return-object p1

    .line 257
    :cond_22
    invoke-virtual {p2}, Lorg/eclipse/jgit/util/FS$Attributes;->isExecutable()Z

    move-result p1

    if-eqz p1, :cond_2b

    .line 258
    sget-object p1, Lorg/eclipse/jgit/lib/FileMode;->EXECUTABLE_FILE:Lorg/eclipse/jgit/lib/FileMode;

    return-object p1

    .line 260
    :cond_2b
    sget-object p1, Lorg/eclipse/jgit/lib/FileMode;->REGULAR_FILE:Lorg/eclipse/jgit/lib/FileMode;

    return-object p1
.end method

###### Class org.eclipse.jgit.treewalk.FileTreeIterator.FileEntry (org.eclipse.jgit.treewalk.FileTreeIterator$FileEntry)
.class public Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileEntry;
.super Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;
.source "FileTreeIterator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/treewalk/FileTreeIterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "FileEntry"
.end annotation


# instance fields
.field private attributes:Lorg/eclipse/jgit/util/FS$Attributes;

.field private fs:Lorg/eclipse/jgit/util/FS;

.field private final mode:Lorg/eclipse/jgit/lib/FileMode;


# direct methods
.method public constructor <init>(Ljava/io/File;Lorg/eclipse/jgit/util/FS;)V
    .registers 4

    .line 314
    sget-object v0, Lorg/eclipse/jgit/treewalk/FileTreeIterator$DefaultFileModeStrategy;->INSTANCE:Lorg/eclipse/jgit/treewalk/FileTreeIterator$DefaultFileModeStrategy;

    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileEntry;-><init>(Ljava/io/File;Lorg/eclipse/jgit/util/FS;Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileModeStrategy;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/File;Lorg/eclipse/jgit/util/FS;Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileModeStrategy;)V
    .registers 4

    .line 330
    invoke-direct {p0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;-><init>()V

    .line 331
    iput-object p2, p0, Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileEntry;->fs:Lorg/eclipse/jgit/util/FS;

    .line 332
    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/util/FS;->normalize(Ljava/io/File;)Ljava/io/File;

    move-result-object p1

    .line 333
    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/util/FS;->getAttributes(Ljava/io/File;)Lorg/eclipse/jgit/util/FS$Attributes;

    move-result-object p2

    iput-object p2, p0, Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileEntry;->attributes:Lorg/eclipse/jgit/util/FS$Attributes;

    .line 334
    invoke-interface {p3, p1, p2}, Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileModeStrategy;->getMode(Ljava/io/File;Lorg/eclipse/jgit/util/FS$Attributes;)Lorg/eclipse/jgit/lib/FileMode;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileEntry;->mode:Lorg/eclipse/jgit/lib/FileMode;

    return-void
.end method

.method public constructor <init>(Ljava/io/File;Lorg/eclipse/jgit/util/FS;Lorg/eclipse/jgit/util/FS$Attributes;Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileModeStrategy;)V
    .registers 5

    .line 352
    invoke-direct {p0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;-><init>()V

    .line 354
    iput-object p2, p0, Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileEntry;->fs:Lorg/eclipse/jgit/util/FS;

    .line 355
    iput-object p3, p0, Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileEntry;->attributes:Lorg/eclipse/jgit/util/FS$Attributes;

    .line 356
    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/util/FS;->normalize(Ljava/io/File;)Ljava/io/File;

    move-result-object p1

    .line 357
    invoke-interface {p4, p1, p3}, Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileModeStrategy;->getMode(Ljava/io/File;Lorg/eclipse/jgit/util/FS$Attributes;)Lorg/eclipse/jgit/lib/FileMode;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileEntry;->mode:Lorg/eclipse/jgit/lib/FileMode;

    return-void
.end method


# virtual methods
.method public getFile()Ljava/io/File;
    .registers 2

    .line 404
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileEntry;->attributes:Lorg/eclipse/jgit/util/FS$Attributes;

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/FS$Attributes;->getFile()Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method public getLastModified()J
    .registers 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 378
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileEntry;->attributes:Lorg/eclipse/jgit/util/FS$Attributes;

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/FS$Attributes;->getLastModifiedInstant()Ljava/time/Instant;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v0

    return-wide v0
.end method

.method public getLastModifiedInstant()Ljava/time/Instant;
    .registers 2

    .line 386
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileEntry;->attributes:Lorg/eclipse/jgit/util/FS$Attributes;

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/FS$Attributes;->getLastModifiedInstant()Ljava/time/Instant;

    move-result-object v0

    return-object v0
.end method

.method public getLength()J
    .registers 3

    .line 372
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileEntry;->attributes:Lorg/eclipse/jgit/util/FS$Attributes;

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/FS$Attributes;->getLength()J

    move-result-wide v0

    return-wide v0
.end method

.method public getMode()Lorg/eclipse/jgit/lib/FileMode;
    .registers 2

    .line 362
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileEntry;->mode:Lorg/eclipse/jgit/lib/FileMode;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 367
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileEntry;->attributes:Lorg/eclipse/jgit/util/FS$Attributes;

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/FS$Attributes;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public openInputStream()Ljava/io/InputStream;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 391
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileEntry;->attributes:Lorg/eclipse/jgit/util/FS$Attributes;

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/FS$Attributes;->isSymbolicLink()Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 392
    new-instance v0, Ljava/io/ByteArrayInputStream;

    iget-object v1, p0, Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileEntry;->fs:Lorg/eclipse/jgit/util/FS;

    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileEntry;->getFile()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/util/FS;->readSymLink(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    .line 393
    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    .line 392
    invoke-direct {v0, v1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    return-object v0

    .line 395
    :cond_1e
    new-instance v0, Ljava/io/FileInputStream;

    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileEntry;->getFile()Ljava/io/File;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    return-object v0
.end method

###### Class org.eclipse.jgit.treewalk.FileTreeIterator.FileModeStrategy (org.eclipse.jgit.treewalk.FileTreeIterator$FileModeStrategy)
.class public interface abstract Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileModeStrategy;
.super Ljava/lang/Object;
.source "FileTreeIterator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/treewalk/FileTreeIterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "FileModeStrategy"
.end annotation


# virtual methods
.method public abstract getMode(Ljava/io/File;Lorg/eclipse/jgit/util/FS$Attributes;)Lorg/eclipse/jgit/lib/FileMode;
.end method

###### Class org.eclipse.jgit.treewalk.FileTreeIterator.NoGitlinksStrategy (org.eclipse.jgit.treewalk.FileTreeIterator$NoGitlinksStrategy)
.class public Lorg/eclipse/jgit/treewalk/FileTreeIterator$NoGitlinksStrategy;
.super Ljava/lang/Object;
.source "FileTreeIterator.java"

# interfaces
.implements Lorg/eclipse/jgit/treewalk/FileTreeIterator$FileModeStrategy;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/treewalk/FileTreeIterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "NoGitlinksStrategy"
.end annotation


# static fields
.field public static final INSTANCE:Lorg/eclipse/jgit/treewalk/FileTreeIterator$NoGitlinksStrategy;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 278
    new-instance v0, Lorg/eclipse/jgit/treewalk/FileTreeIterator$NoGitlinksStrategy;

    invoke-direct {v0}, Lorg/eclipse/jgit/treewalk/FileTreeIterator$NoGitlinksStrategy;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/treewalk/FileTreeIterator$NoGitlinksStrategy;->INSTANCE:Lorg/eclipse/jgit/treewalk/FileTreeIterator$NoGitlinksStrategy;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 273
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getMode(Ljava/io/File;Lorg/eclipse/jgit/util/FS$Attributes;)Lorg/eclipse/jgit/lib/FileMode;
    .registers 3

    .line 282
    invoke-virtual {p2}, Lorg/eclipse/jgit/util/FS$Attributes;->isSymbolicLink()Z

    move-result p1

    if-eqz p1, :cond_9

    .line 283
    sget-object p1, Lorg/eclipse/jgit/lib/FileMode;->SYMLINK:Lorg/eclipse/jgit/lib/FileMode;

    return-object p1

    .line 284
    :cond_9
    invoke-virtual {p2}, Lorg/eclipse/jgit/util/FS$Attributes;->isDirectory()Z

    move-result p1

    if-eqz p1, :cond_12

    .line 285
    sget-object p1, Lorg/eclipse/jgit/lib/FileMode;->TREE:Lorg/eclipse/jgit/lib/FileMode;

    return-object p1

    .line 286
    :cond_12
    invoke-virtual {p2}, Lorg/eclipse/jgit/util/FS$Attributes;->isExecutable()Z

    move-result p1

    if-eqz p1, :cond_1b

    .line 287
    sget-object p1, Lorg/eclipse/jgit/lib/FileMode;->EXECUTABLE_FILE:Lorg/eclipse/jgit/lib/FileMode;

    return-object p1

    .line 289
    :cond_1b
    sget-object p1, Lorg/eclipse/jgit/lib/FileMode;->REGULAR_FILE:Lorg/eclipse/jgit/lib/FileMode;

    return-object p1
.end method
