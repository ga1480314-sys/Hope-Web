###### Class org.apache.tools.ant.taskdefs.Sync (org.apache.tools.ant.taskdefs.Sync)
.class public Lorg/apache/tools/ant/taskdefs/Sync;
.super Lorg/apache/tools/ant/Task;
.source "Sync.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;,
        Lorg/apache/tools/ant/taskdefs/Sync$SyncTarget;
    }
.end annotation


# instance fields
.field private myCopy:Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;

.field private resources:Lorg/apache/tools/ant/types/resources/Resources;

.field private syncTarget:Lorg/apache/tools/ant/taskdefs/Sync$SyncTarget;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 60
    invoke-direct {p0}, Lorg/apache/tools/ant/Task;-><init>()V

    const/4 v0, 0x0

    .line 68
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Sync;->resources:Lorg/apache/tools/ant/types/resources/Resources;

    return-void
.end method

.method static synthetic access$200(Ljava/lang/String;Z)V
    .registers 2

    .line 60
    invoke-static {p0, p1}, Lorg/apache/tools/ant/taskdefs/Sync;->assertTrue(Ljava/lang/String;Z)V

    return-void
.end method

.method private static assertTrue(Ljava/lang/String;Z)V
    .registers 4

    if-eqz p1, :cond_3

    return-void

    .line 601
    :cond_3
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Assertion Error: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private configureTask(Lorg/apache/tools/ant/Task;)V
    .registers 3

    .line 90
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Sync;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/apache/tools/ant/Task;->setProject(Lorg/apache/tools/ant/Project;)V

    .line 91
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Sync;->getTaskName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/apache/tools/ant/Task;->setTaskName(Ljava/lang/String;)V

    .line 92
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Sync;->getOwningTarget()Lorg/apache/tools/ant/Target;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/apache/tools/ant/Task;->setOwningTarget(Lorg/apache/tools/ant/Target;)V

    .line 93
    invoke-virtual {p1}, Lorg/apache/tools/ant/Task;->init()V

    return-void
.end method

.method private getExplicitPreserveEmptyDirs()Ljava/lang/Boolean;
    .registers 2

    .line 454
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Sync;->syncTarget:Lorg/apache/tools/ant/taskdefs/Sync$SyncTarget;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_a

    :cond_6
    invoke-virtual {v0}, Lorg/apache/tools/ant/taskdefs/Sync$SyncTarget;->getPreserveEmptyDirs()Ljava/lang/Boolean;

    move-result-object v0

    :goto_a
    return-object v0
.end method

.method private logRemovedCount(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    .line 159
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Sync;->myCopy:Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;

    invoke-virtual {v0}, Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;->getToDir()Ljava/io/File;

    move-result-object v0

    if-nez p2, :cond_a

    const-string p2, ""

    .line 162
    :cond_a
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const/4 v1, 0x2

    if-ge p1, v1, :cond_17

    goto :goto_18

    :cond_17
    move-object p3, p4

    :goto_18
    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    if-lez p1, :cond_49

    .line 165
    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "Removed "

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, " "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " from "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, v1}, Lorg/apache/tools/ant/taskdefs/Sync;->log(Ljava/lang/String;I)V

    goto :goto_66

    .line 168
    :cond_49
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "NO "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " to remove from "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x3

    invoke-virtual {p0, p1, p2}, Lorg/apache/tools/ant/taskdefs/Sync;->log(Ljava/lang/String;I)V

    :goto_66
    return-void
.end method

.method private removeEmptyDirectories(Ljava/io/File;ZLjava/util/Set;)I
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Z",
            "Ljava/util/Set<",
            "Ljava/io/File;",
            ">;)I"
        }
    .end annotation

    .line 293
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_51

    .line 294
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    const/4 v2, 0x1

    if-eqz v0, :cond_23

    .line 296
    array-length v3, v0

    move v4, v1

    :goto_10
    if-ge v1, v3, :cond_22

    aget-object v5, v0, v1

    .line 298
    invoke-virtual {v5}, Ljava/io/File;->isDirectory()Z

    move-result v6

    if-eqz v6, :cond_1f

    .line 299
    invoke-direct {p0, v5, v2, p3}, Lorg/apache/tools/ant/taskdefs/Sync;->removeEmptyDirectories(Ljava/io/File;ZLjava/util/Set;)I

    move-result v5

    add-int/2addr v4, v5

    :cond_1f
    add-int/lit8 v1, v1, 0x1

    goto :goto_10

    :cond_22
    move v1, v4

    :cond_23
    if-eqz v0, :cond_28

    .line 304
    array-length v3, v0

    if-lez v3, :cond_2c

    .line 307
    :cond_28
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    :cond_2c
    if-eqz v0, :cond_31

    .line 309
    array-length v0, v0

    if-ge v0, v2, :cond_51

    :cond_31
    if-eqz p2, :cond_51

    .line 310
    invoke-interface {p3, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_51

    .line 311
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Removing empty directory: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 p3, 0x4

    invoke-virtual {p0, p2, p3}, Lorg/apache/tools/ant/taskdefs/Sync;->log(Ljava/lang/String;I)V

    .line 312
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    add-int/lit8 v1, v1, 0x1

    :cond_51
    return v1
.end method

.method private removeEmptyDirectories(Ljava/util/Set;)I
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/io/File;",
            ">;)I"
        }
    .end annotation

    .line 334
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    :cond_5
    :goto_5
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_33

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    .line 335
    invoke-virtual {v1}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1a

    .line 336
    array-length v2, v2

    if-nez v2, :cond_5

    .line 337
    :cond_1a
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Removing empty directory: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x4

    invoke-virtual {p0, v2, v3}, Lorg/apache/tools/ant/taskdefs/Sync;->log(Ljava/lang/String;I)V

    .line 338
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    :cond_33
    return v0
.end method

.method private removeOrphanFiles(Ljava/util/Set;Ljava/io/File;Ljava/util/Set;)[I
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/io/File;",
            "Ljava/util/Set<",
            "Ljava/io/File;",
            ">;)[I"
        }
    .end annotation

    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 194
    fill-array-data v0, :array_138

    .line 196
    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result v1

    const/4 v2, 0x1

    add-int/2addr v1, v2

    new-array v1, v1, [Ljava/lang/String;

    invoke-interface {p1, v1}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    .line 198
    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result p1

    const-string v3, ""

    aput-object v3, v1, p1

    .line 201
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/Sync;->syncTarget:Lorg/apache/tools/ant/taskdefs/Sync$SyncTarget;

    const/4 v3, 0x0

    if-eqz p1, :cond_7c

    .line 202
    invoke-static {p1, v3}, Lorg/apache/tools/ant/taskdefs/Sync$SyncTarget;->access$100(Lorg/apache/tools/ant/taskdefs/Sync$SyncTarget;Z)Lorg/apache/tools/ant/types/FileSet;

    move-result-object p1

    .line 203
    invoke-virtual {p1, p2}, Lorg/apache/tools/ant/types/FileSet;->setDir(Ljava/io/File;)V

    .line 208
    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/Sync;->syncTarget:Lorg/apache/tools/ant/taskdefs/Sync$SyncTarget;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Sync;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/apache/tools/ant/taskdefs/Sync$SyncTarget;->mergePatterns(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/types/PatternSet;

    move-result-object v4

    .line 209
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Sync;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/apache/tools/ant/types/PatternSet;->getIncludePatterns(Lorg/apache/tools/ant/Project;)[Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Lorg/apache/tools/ant/types/FileSet;->appendExcludes([Ljava/lang/String;)V

    .line 210
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Sync;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/apache/tools/ant/types/PatternSet;->getExcludePatterns(Lorg/apache/tools/ant/Project;)[Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Lorg/apache/tools/ant/types/FileSet;->appendIncludes([Ljava/lang/String;)V

    .line 211
    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/Sync;->syncTarget:Lorg/apache/tools/ant/taskdefs/Sync$SyncTarget;

    invoke-virtual {v4}, Lorg/apache/tools/ant/taskdefs/Sync$SyncTarget;->getDefaultexcludes()Z

    move-result v4

    xor-int/2addr v4, v2

    invoke-virtual {p1, v4}, Lorg/apache/tools/ant/types/FileSet;->setDefaultexcludes(Z)V

    .line 216
    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/Sync;->syncTarget:Lorg/apache/tools/ant/taskdefs/Sync$SyncTarget;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Sync;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/apache/tools/ant/taskdefs/Sync$SyncTarget;->getSelectors(Lorg/apache/tools/ant/Project;)[Lorg/apache/tools/ant/types/selectors/FileSelector;

    move-result-object v4

    .line 217
    array-length v5, v4

    if-lez v5, :cond_73

    .line 218
    new-instance v5, Lorg/apache/tools/ant/types/selectors/NoneSelector;

    invoke-direct {v5}, Lorg/apache/tools/ant/types/selectors/NoneSelector;-><init>()V

    .line 219
    array-length v6, v4

    move v7, v3

    :goto_66
    if-ge v7, v6, :cond_70

    aget-object v8, v4, v7

    .line 220
    invoke-virtual {v5, v8}, Lorg/apache/tools/ant/types/selectors/NoneSelector;->appendSelector(Lorg/apache/tools/ant/types/selectors/FileSelector;)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_66

    .line 222
    :cond_70
    invoke-virtual {p1, v5}, Lorg/apache/tools/ant/types/FileSet;->appendSelector(Lorg/apache/tools/ant/types/selectors/FileSelector;)V

    .line 224
    :cond_73
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Sync;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v4

    invoke-virtual {p1, v4}, Lorg/apache/tools/ant/types/FileSet;->getDirectoryScanner(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/DirectoryScanner;

    move-result-object p1

    goto :goto_97

    .line 226
    :cond_7c
    new-instance p1, Lorg/apache/tools/ant/DirectoryScanner;

    invoke-direct {p1}, Lorg/apache/tools/ant/DirectoryScanner;-><init>()V

    .line 227
    invoke-virtual {p1, p2}, Lorg/apache/tools/ant/DirectoryScanner;->setBasedir(Ljava/io/File;)V

    .line 231
    invoke-virtual {p2}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v4

    invoke-static {v4}, Lorg/apache/tools/ant/util/FileUtils;->isCaseSensitiveFileSystem(Ljava/nio/file/Path;)Ljava/util/Optional;

    move-result-object v4

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lorg/apache/tools/ant/taskdefs/Sync$$ExternalSyntheticLambda0;

    invoke-direct {v5, p1}, Lorg/apache/tools/ant/taskdefs/Sync$$ExternalSyntheticLambda0;-><init>(Lorg/apache/tools/ant/DirectoryScanner;)V

    invoke-virtual {v4, v5}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 233
    :goto_97
    invoke-virtual {p1, v1}, Lorg/apache/tools/ant/DirectoryScanner;->addExcludes([Ljava/lang/String;)V

    .line 235
    invoke-virtual {p1}, Lorg/apache/tools/ant/DirectoryScanner;->scan()V

    .line 236
    invoke-virtual {p1}, Lorg/apache/tools/ant/DirectoryScanner;->getIncludedFiles()[Ljava/lang/String;

    move-result-object v1

    array-length v4, v1

    move v5, v3

    :goto_a3
    const/4 v6, 0x4

    if-ge v5, v4, :cond_ca

    aget-object v7, v1, v5

    .line 237
    new-instance v8, Ljava/io/File;

    invoke-direct {v8, p2, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 238
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v9, "Removing orphan file: "

    invoke-direct {v7, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0, v7, v6}, Lorg/apache/tools/ant/taskdefs/Sync;->log(Ljava/lang/String;I)V

    .line 239
    invoke-virtual {v8}, Ljava/io/File;->delete()Z

    aget v6, v0, v2

    add-int/2addr v6, v2

    aput v6, v0, v2

    add-int/lit8 v5, v5, 0x1

    goto :goto_a3

    .line 242
    :cond_ca
    invoke-virtual {p1}, Lorg/apache/tools/ant/DirectoryScanner;->getIncludedDirectories()[Ljava/lang/String;

    move-result-object p1

    .line 248
    array-length v1, p1

    sub-int/2addr v1, v2

    :goto_d0
    if-ltz v1, :cond_ff

    .line 249
    new-instance v4, Ljava/io/File;

    aget-object v5, p1, v1

    invoke-direct {v4, p2, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 250
    invoke-virtual {v4}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_e2

    .line 251
    array-length v5, v5

    if-ge v5, v2, :cond_fc

    .line 252
    :cond_e2
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v7, "Removing orphan directory: "

    invoke-direct {v5, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5, v6}, Lorg/apache/tools/ant/taskdefs/Sync;->log(Ljava/lang/String;I)V

    .line 253
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    aget v4, v0, v3

    add-int/2addr v4, v2

    aput v4, v0, v3

    :cond_fc
    add-int/lit8 v1, v1, -0x1

    goto :goto_d0

    .line 258
    :cond_ff
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Sync;->getExplicitPreserveEmptyDirs()Ljava/lang/Boolean;

    move-result-object p1

    if-eqz p1, :cond_137

    .line 259
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Sync;->myCopy:Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;

    invoke-virtual {v1}, Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;->getIncludeEmptyDirs()Z

    move-result v1

    if-eq p1, v1, :cond_137

    .line 260
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/Sync;->syncTarget:Lorg/apache/tools/ant/taskdefs/Sync$SyncTarget;

    invoke-static {p1, v2}, Lorg/apache/tools/ant/taskdefs/Sync$SyncTarget;->access$100(Lorg/apache/tools/ant/taskdefs/Sync$SyncTarget;Z)Lorg/apache/tools/ant/types/FileSet;

    move-result-object p1

    .line 261
    invoke-virtual {p1, p2}, Lorg/apache/tools/ant/types/FileSet;->setDir(Ljava/io/File;)V

    .line 263
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Sync;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-virtual {p1, v1}, Lorg/apache/tools/ant/types/FileSet;->getDirectoryScanner(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/DirectoryScanner;

    move-result-object p1

    invoke-virtual {p1}, Lorg/apache/tools/ant/DirectoryScanner;->getIncludedDirectories()[Ljava/lang/String;

    move-result-object p1

    .line 264
    array-length v1, p1

    sub-int/2addr v1, v2

    :goto_128
    if-ltz v1, :cond_137

    .line 265
    new-instance v2, Ljava/io/File;

    aget-object v3, p1, v1

    invoke-direct {v2, p2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-interface {p3, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, -0x1

    goto :goto_128

    :cond_137
    return-object v0

    :array_138
    .array-data 4
        0x0
        0x0
    .end array-data
.end method


# virtual methods
.method public add(Lorg/apache/tools/ant/types/ResourceCollection;)V
    .registers 4

    .line 403
    instance-of v0, p1, Lorg/apache/tools/ant/types/FileSet;

    if-eqz v0, :cond_10

    invoke-interface {p1}, Lorg/apache/tools/ant/types/ResourceCollection;->isFilesystemOnly()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 405
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Sync;->myCopy:Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;->add(Lorg/apache/tools/ant/types/ResourceCollection;)V

    goto :goto_35

    .line 407
    :cond_10
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Sync;->resources:Lorg/apache/tools/ant/types/resources/Resources;

    if-nez v0, :cond_30

    .line 408
    new-instance v0, Lorg/apache/tools/ant/types/resources/Restrict;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/resources/Restrict;-><init>()V

    .line 409
    new-instance v1, Lorg/apache/tools/ant/types/resources/selectors/Exists;

    invoke-direct {v1}, Lorg/apache/tools/ant/types/resources/selectors/Exists;-><init>()V

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/resources/Restrict;->add(Lorg/apache/tools/ant/types/resources/selectors/ResourceSelector;)V

    .line 410
    new-instance v1, Lorg/apache/tools/ant/types/resources/Resources;

    invoke-direct {v1}, Lorg/apache/tools/ant/types/resources/Resources;-><init>()V

    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/Sync;->resources:Lorg/apache/tools/ant/types/resources/Resources;

    .line 411
    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/resources/Restrict;->add(Lorg/apache/tools/ant/types/ResourceCollection;)V

    .line 412
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Sync;->myCopy:Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;

    invoke-virtual {v1, v0}, Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;->add(Lorg/apache/tools/ant/types/ResourceCollection;)V

    .line 414
    :cond_30
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Sync;->resources:Lorg/apache/tools/ant/types/resources/Resources;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/resources/Resources;->add(Lorg/apache/tools/ant/types/ResourceCollection;)V

    :goto_35
    return-void
.end method

.method public addFileset(Lorg/apache/tools/ant/types/FileSet;)V
    .registers 2

    .line 394
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/taskdefs/Sync;->add(Lorg/apache/tools/ant/types/ResourceCollection;)V

    return-void
.end method

.method public addPreserveInTarget(Lorg/apache/tools/ant/taskdefs/Sync$SyncTarget;)V
    .registers 3

    .line 440
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Sync;->syncTarget:Lorg/apache/tools/ant/taskdefs/Sync$SyncTarget;

    if-nez v0, :cond_7

    .line 444
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Sync;->syncTarget:Lorg/apache/tools/ant/taskdefs/Sync$SyncTarget;

    return-void

    .line 441
    :cond_7
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string/jumbo v0, "you must not specify multiple preserveintarget elements."

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public execute()V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 106
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Sync;->myCopy:Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;

    invoke-virtual {v0}, Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;->getToDir()Ljava/io/File;

    move-result-object v0

    .line 109
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Sync;->myCopy:Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;

    invoke-static {v1}, Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;->access$000(Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;)Ljava/util/Set;

    move-result-object v1

    .line 113
    invoke-virtual {v0}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v2

    .line 114
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v3, :cond_20

    if-eqz v2, :cond_20

    array-length v2, v2

    if-ge v2, v5, :cond_1e

    goto :goto_20

    :cond_1e
    move v2, v4

    goto :goto_21

    :cond_20
    :goto_20
    move v2, v5

    .line 118
    :goto_21
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v6, "PASS#1: Copying files to "

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v6, 0x4

    invoke-virtual {p0, v3, v6}, Lorg/apache/tools/ant/taskdefs/Sync;->log(Ljava/lang/String;I)V

    .line 119
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/Sync;->myCopy:Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;

    invoke-virtual {v3}, Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;->execute()V

    if-eqz v2, :cond_4e

    .line 123
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "NO removing necessary in "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, v6}, Lorg/apache/tools/ant/taskdefs/Sync;->log(Ljava/lang/String;I)V

    return-void

    .line 130
    :cond_4e
    new-instance v2, Ljava/util/LinkedHashSet;

    invoke-direct {v2}, Ljava/util/LinkedHashSet;-><init>()V

    .line 133
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v7, "PASS#2: Removing orphan files from "

    invoke-direct {v3, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3, v6}, Lorg/apache/tools/ant/taskdefs/Sync;->log(Ljava/lang/String;I)V

    .line 134
    invoke-direct {p0, v1, v0, v2}, Lorg/apache/tools/ant/taskdefs/Sync;->removeOrphanFiles(Ljava/util/Set;Ljava/io/File;Ljava/util/Set;)[I

    move-result-object v1

    .line 136
    aget v3, v1, v4

    const-string v7, "dangling director"

    const-string/jumbo v8, "y"

    const-string v9, "ies"

    invoke-direct {p0, v3, v7, v8, v9}, Lorg/apache/tools/ant/taskdefs/Sync;->logRemovedCount(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 137
    aget v1, v1, v5

    const-string v3, ""

    const-string v5, "s"

    const-string v7, "dangling file"

    invoke-direct {p0, v1, v7, v3, v5}, Lorg/apache/tools/ant/taskdefs/Sync;->logRemovedCount(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 140
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Sync;->myCopy:Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;

    invoke-virtual {v1}, Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;->getIncludeEmptyDirs()Z

    move-result v1

    if-eqz v1, :cond_90

    .line 141
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Sync;->getExplicitPreserveEmptyDirs()Ljava/lang/Boolean;

    move-result-object v1

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    if-ne v1, v3, :cond_b8

    .line 142
    :cond_90
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "PASS#3: Removing empty directories from "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1, v6}, Lorg/apache/tools/ant/taskdefs/Sync;->log(Ljava/lang/String;I)V

    .line 146
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Sync;->myCopy:Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;

    invoke-virtual {v1}, Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;->getIncludeEmptyDirs()Z

    move-result v1

    if-nez v1, :cond_af

    .line 148
    invoke-direct {p0, v0, v4, v2}, Lorg/apache/tools/ant/taskdefs/Sync;->removeEmptyDirectories(Ljava/io/File;ZLjava/util/Set;)I

    move-result v0

    goto :goto_b3

    .line 151
    :cond_af
    invoke-direct {p0, v2}, Lorg/apache/tools/ant/taskdefs/Sync;->removeEmptyDirectories(Ljava/util/Set;)I

    move-result v0

    :goto_b3
    const-string v1, "empty director"

    .line 153
    invoke-direct {p0, v0, v1, v8, v9}, Lorg/apache/tools/ant/taskdefs/Sync;->logRemovedCount(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_b8
    return-void
.end method

.method public init()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 80
    new-instance v0, Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;

    invoke-direct {v0}, Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Sync;->myCopy:Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;

    .line 81
    invoke-direct {p0, v0}, Lorg/apache/tools/ant/taskdefs/Sync;->configureTask(Lorg/apache/tools/ant/Task;)V

    .line 84
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Sync;->myCopy:Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;->setFiltering(Z)V

    .line 85
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Sync;->myCopy:Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;->setIncludeEmptyDirs(Z)V

    .line 86
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Sync;->myCopy:Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;->setPreserveLastModified(Z)V

    return-void
.end method

.method public setFailOnError(Z)V
    .registers 3

    .line 386
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Sync;->myCopy:Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;->setFailOnError(Z)V

    return-void
.end method

.method public setGranularity(J)V
    .registers 4

    .line 427
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Sync;->myCopy:Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;

    invoke-virtual {v0, p1, p2}, Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;->setGranularity(J)V

    return-void
.end method

.method public setIncludeEmptyDirs(Z)V
    .registers 3

    .line 378
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Sync;->myCopy:Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;->setIncludeEmptyDirs(Z)V

    return-void
.end method

.method public setOverwrite(Z)V
    .registers 3

    .line 370
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Sync;->myCopy:Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;->setOverwrite(Z)V

    return-void
.end method

.method public setTodir(Ljava/io/File;)V
    .registers 3

    .line 354
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Sync;->myCopy:Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;->setTodir(Ljava/io/File;)V

    return-void
.end method

.method public setVerbose(Z)V
    .registers 3

    .line 362
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Sync;->myCopy:Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;->setVerbose(Z)V

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.Sync.MyCopy (org.apache.tools.ant.taskdefs.Sync$MyCopy)
.class public Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;
.super Lorg/apache/tools/ant/taskdefs/Copy;
.source "Sync.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/Sync;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MyCopy"
.end annotation


# instance fields
.field private nonOrphans:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 460
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Copy;-><init>()V

    .line 464
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;->nonOrphans:Ljava/util/Set;

    return-void
.end method

.method static synthetic access$000(Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;)Ljava/util/Set;
    .registers 1

    .line 460
    iget-object p0, p0, Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;->nonOrphans:Ljava/util/Set;

    return-object p0
.end method


# virtual methods
.method public getIncludeEmptyDirs()Z
    .registers 2

    .line 507
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;->includeEmpty:Z

    return v0
.end method

.method public getToDir()Ljava/io/File;
    .registers 2

    .line 499
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;->destDir:Ljava/io/File;

    return-object v0
.end method

.method protected scan([Lorg/apache/tools/ant/types/Resource;Ljava/io/File;)Ljava/util/Map;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lorg/apache/tools/ant/types/Resource;",
            "Ljava/io/File;",
            ")",
            "Ljava/util/Map<",
            "Lorg/apache/tools/ant/types/Resource;",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 487
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;->mapperElement:Lorg/apache/tools/ant/types/Mapper;

    if-nez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    const-string v1, "No mapper"

    invoke-static {v1, v0}, Lorg/apache/tools/ant/taskdefs/Sync;->access$200(Ljava/lang/String;Z)V

    .line 489
    invoke-static {p1}, Ljava/util/stream/Stream;->of([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lorg/apache/tools/ant/taskdefs/Sync$MyCopy$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lorg/apache/tools/ant/taskdefs/Sync$MyCopy$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;->nonOrphans:Ljava/util/Set;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lorg/apache/tools/ant/taskdefs/Sync$MyCopy$$ExternalSyntheticLambda1;

    invoke-direct {v2, v1}, Lorg/apache/tools/ant/taskdefs/Sync$MyCopy$$ExternalSyntheticLambda1;-><init>(Ljava/util/Set;)V

    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    .line 491
    invoke-super {p0, p1, p2}, Lorg/apache/tools/ant/taskdefs/Copy;->scan([Lorg/apache/tools/ant/types/Resource;Ljava/io/File;)Ljava/util/Map;

    move-result-object p1

    return-object p1
.end method

.method protected scan(Ljava/io/File;Ljava/io/File;[Ljava/lang/String;[Ljava/lang/String;)V
    .registers 7

    .line 473
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;->mapperElement:Lorg/apache/tools/ant/types/Mapper;

    if-nez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    const-string v1, "No mapper"

    invoke-static {v1, v0}, Lorg/apache/tools/ant/taskdefs/Sync;->access$200(Ljava/lang/String;Z)V

    .line 475
    invoke-super {p0, p1, p2, p3, p4}, Lorg/apache/tools/ant/taskdefs/Copy;->scan(Ljava/io/File;Ljava/io/File;[Ljava/lang/String;[Ljava/lang/String;)V

    .line 477
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;->nonOrphans:Ljava/util/Set;

    invoke-static {p1, p3}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 478
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/Sync$MyCopy;->nonOrphans:Ljava/util/Set;

    invoke-static {p1, p4}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    return-void
.end method

.method protected supportsNonFileResources()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

###### Class org.apache.tools.ant.taskdefs.Sync.SyncTarget (org.apache.tools.ant.taskdefs.Sync$SyncTarget)
.class public Lorg/apache/tools/ant/taskdefs/Sync$SyncTarget;
.super Lorg/apache/tools/ant/types/AbstractFileSet;
.source "Sync.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/Sync;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SyncTarget"
.end annotation


# instance fields
.field private preserveEmptyDirs:Ljava/lang/Boolean;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 539
    invoke-direct {p0}, Lorg/apache/tools/ant/types/AbstractFileSet;-><init>()V

    return-void
.end method

.method static synthetic access$100(Lorg/apache/tools/ant/taskdefs/Sync$SyncTarget;Z)Lorg/apache/tools/ant/types/FileSet;
    .registers 2

    .line 528
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/taskdefs/Sync$SyncTarget;->toFileSet(Z)Lorg/apache/tools/ant/types/FileSet;

    move-result-object p0

    return-object p0
.end method

.method private toFileSet(Z)Lorg/apache/tools/ant/types/FileSet;
    .registers 6

    .line 577
    new-instance v0, Lorg/apache/tools/ant/types/FileSet;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/FileSet;-><init>()V

    .line 578
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Sync$SyncTarget;->isCaseSensitive()Z

    move-result v1

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/FileSet;->setCaseSensitive(Z)V

    .line 579
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Sync$SyncTarget;->isFollowSymlinks()Z

    move-result v1

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/FileSet;->setFollowSymlinks(Z)V

    .line 580
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Sync$SyncTarget;->getMaxLevelsOfSymlinks()I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/FileSet;->setMaxLevelsOfSymlinks(I)V

    .line 581
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Sync$SyncTarget;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/FileSet;->setProject(Lorg/apache/tools/ant/Project;)V

    if-eqz p1, :cond_5c

    .line 584
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Sync$SyncTarget;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/taskdefs/Sync$SyncTarget;->mergePatterns(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/types/PatternSet;

    move-result-object p1

    .line 585
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Sync$SyncTarget;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-virtual {p1, v1}, Lorg/apache/tools/ant/types/PatternSet;->getIncludePatterns(Lorg/apache/tools/ant/Project;)[Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/FileSet;->appendIncludes([Ljava/lang/String;)V

    .line 586
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Sync$SyncTarget;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-virtual {p1, v1}, Lorg/apache/tools/ant/types/PatternSet;->getExcludePatterns(Lorg/apache/tools/ant/Project;)[Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/FileSet;->appendExcludes([Ljava/lang/String;)V

    .line 587
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Sync$SyncTarget;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/taskdefs/Sync$SyncTarget;->getSelectors(Lorg/apache/tools/ant/Project;)[Lorg/apache/tools/ant/types/selectors/FileSelector;

    move-result-object p1

    array-length v1, p1

    const/4 v2, 0x0

    :goto_4b
    if-ge v2, v1, :cond_55

    aget-object v3, p1, v2

    .line 588
    invoke-virtual {v0, v3}, Lorg/apache/tools/ant/types/FileSet;->appendSelector(Lorg/apache/tools/ant/types/selectors/FileSelector;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_4b

    .line 590
    :cond_55
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Sync$SyncTarget;->getDefaultexcludes()Z

    move-result p1

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/FileSet;->setDefaultexcludes(Z)V

    :cond_5c
    return-object v0
.end method


# virtual methods
.method public getPreserveEmptyDirs()Ljava/lang/Boolean;
    .registers 2

    .line 573
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Sync$SyncTarget;->preserveEmptyDirs:Ljava/lang/Boolean;

    return-object v0
.end method

.method public setDir(Ljava/io/File;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 550
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "preserveintarget doesn\'t support the dir attribute"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setPreserveEmptyDirs(Z)V
    .registers 2

    .line 562
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Sync$SyncTarget;->preserveEmptyDirs:Ljava/lang/Boolean;

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.Sync$$ExternalSyntheticLambda0 (org.apache.tools.ant.taskdefs.Sync$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/Sync$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lorg/apache/tools/ant/DirectoryScanner;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/tools/ant/DirectoryScanner;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Sync$$ExternalSyntheticLambda0;->f$0:Lorg/apache/tools/ant/DirectoryScanner;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Sync$$ExternalSyntheticLambda0;->f$0:Lorg/apache/tools/ant/DirectoryScanner;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/DirectoryScanner;->setCaseSensitive(Z)V

    return-void
.end method
