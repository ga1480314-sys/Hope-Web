###### Class org.apache.tools.ant.taskdefs.optional.depend.Depend (org.apache.tools.ant.taskdefs.optional.depend.Depend)
.class public Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;
.super Lorg/apache/tools/ant/taskdefs/MatchingTask;
.source "Depend.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;
    }
.end annotation


# static fields
.field private static final CACHE_FILE_NAME:Ljava/lang/String; = "dependencies.txt"

.field private static final CLASSNAME_PREPEND:Ljava/lang/String; = "||:"

.field private static final ONE_SECOND:I = 0x3e8


# instance fields
.field private affectedClassMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;",
            ">;>;"
        }
    .end annotation
.end field

.field private cache:Ljava/io/File;

.field private classFileInfoMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;",
            ">;"
        }
    .end annotation
.end field

.field private classpathDependencies:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/io/File;",
            ">;>;"
        }
    .end annotation
.end field

.field private closure:Z

.field private dependClasspath:Lorg/apache/tools/ant/types/Path;

.field private destPath:Lorg/apache/tools/ant/types/Path;

.field private dump:Z

.field private outOfDateClasses:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private srcPath:Lorg/apache/tools/ant/types/Path;

.field private warnOnRmiStubs:Z


# direct methods
.method public static synthetic $r8$lambda$6KInwb2njN8ZbuO3yJ-dbUIbg0M(Ljava/io/File;)Z
    .registers 1

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$jD2K7IXAmC7HxhMqiKf7JqJKi14(Ljava/lang/Object;)Z
    .registers 1

    invoke-static {p0}, Ljava/util/Objects;->nonNull(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$jPHVNM93A8yJxI0M6WKJ_dGDEF0(Ljava/io/File;)Z
    .registers 1

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result p0

    return p0
.end method

.method public constructor <init>()V
    .registers 3

    .line 58
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/MatchingTask;-><init>()V

    const/4 v0, 0x0

    .line 111
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->closure:Z

    const/4 v1, 0x1

    .line 116
    iput-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->warnOnRmiStubs:Z

    .line 122
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->dump:Z

    return-void
.end method

.method private addClassFiles(Ljava/util/List;Ljava/io/File;Ljava/io/File;)V
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;",
            ">;",
            "Ljava/io/File;",
            "Ljava/io/File;",
            ")V"
        }
    .end annotation

    .line 751
    invoke-virtual {p2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p2

    if-nez p2, :cond_7

    return-void

    .line 757
    :cond_7
    invoke-virtual {p3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    .line 759
    array-length v1, p2

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v4, v2

    :goto_13
    if-ge v3, v1, :cond_57

    aget-object v5, p2, v3

    .line 760
    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    const-string v7, ".class"

    invoke-virtual {v6, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_51

    .line 761
    new-instance v6, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;

    invoke-direct {v6, v2}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;-><init>(Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$1;)V

    .line 762
    invoke-static {v6, v5}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;->access$102(Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;Ljava/io/File;)Ljava/io/File;

    .line 764
    invoke-virtual {v5}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v7

    add-int/lit8 v8, v0, 0x1

    .line 765
    invoke-virtual {v5}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    add-int/lit8 v5, v5, -0x6

    .line 764
    invoke-virtual {v7, v8, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 768
    invoke-static {v5}, Lorg/apache/tools/ant/taskdefs/optional/depend/ClassFileUtils;->convertSlashName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 767
    invoke-static {v6, v7}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;->access$002(Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;Ljava/lang/String;)Ljava/lang/String;

    .line 770
    invoke-direct {p0, v5, v4}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->findSourceFile(Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v4

    .line 769
    invoke-static {v6, v4}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;->access$202(Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;Ljava/io/File;)Ljava/io/File;

    .line 771
    invoke-interface {p1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_54

    .line 773
    :cond_51
    invoke-direct {p0, p1, v5, p3}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->addClassFiles(Ljava/util/List;Ljava/io/File;Ljava/io/File;)V

    :goto_54
    add-int/lit8 v3, v3, 0x1

    goto :goto_13

    :cond_57
    return-void
.end method

.method private deleteAffectedFiles(Ljava/lang/String;)I
    .registers 10

    .line 453
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->affectedClassMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    const/4 v1, 0x0

    if-nez v0, :cond_c

    return v1

    .line 457
    :cond_c
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v2, v1

    :cond_15
    :goto_15
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_e7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 458
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 459
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;

    .line 461
    invoke-static {v3}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;->access$100(Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;)Ljava/io/File;

    move-result-object v5

    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v5

    if-nez v5, :cond_38

    goto :goto_15

    .line 465
    :cond_38
    invoke-static {v3}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;->access$200(Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;)Ljava/io/File;

    move-result-object v5

    if-nez v5, :cond_42

    .line 466
    invoke-direct {p0, v3, v4, p1}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->warnOutOfDateButNotDeleted(Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_15

    .line 470
    :cond_42
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Deleting file "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v3}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;->access$100(Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;)Ljava/io/File;

    move-result-object v7

    invoke-virtual {v7}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, " since "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, " out of date"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v7, 0x3

    invoke-virtual {p0, v5, v7}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->log(Ljava/lang/String;I)V

    .line 473
    invoke-static {v3}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;->access$100(Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;)Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    add-int/lit8 v2, v2, 0x1

    .line 475
    iget-boolean v3, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->closure:Z

    if-eqz v3, :cond_80

    .line 476
    invoke-direct {p0, v4}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->deleteAffectedFiles(Ljava/lang/String;)I

    move-result v3

    :goto_7e
    add-int/2addr v2, v3

    goto :goto_15

    :cond_80
    const-string v3, "$"

    .line 481
    invoke-virtual {v4, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_89

    goto :goto_15

    .line 485
    :cond_89
    invoke-virtual {v4, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v4, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 486
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Top level class = "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4, v7}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->log(Ljava/lang/String;I)V

    .line 488
    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->classFileInfoMap:Ljava/util/Map;

    .line 489
    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;

    if-eqz v4, :cond_15

    .line 491
    invoke-static {v4}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;->access$100(Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;)Ljava/io/File;

    move-result-object v5

    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_15

    .line 492
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 493
    invoke-static {v4}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;->access$100(Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;)Ljava/io/File;

    move-result-object v6

    invoke-virtual {v6}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " since one of its inner classes was removed"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 492
    invoke-virtual {p0, v5, v7}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->log(Ljava/lang/String;I)V

    .line 496
    invoke-static {v4}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;->access$100(Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;)Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    add-int/lit8 v2, v2, 0x1

    .line 498
    iget-boolean v4, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->closure:Z

    if-eqz v4, :cond_15

    .line 499
    invoke-direct {p0, v3}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->deleteAffectedFiles(Ljava/lang/String;)I

    move-result v3

    goto :goto_7e

    :cond_e7
    return v2
.end method

.method private deleteAllAffectedFiles()I
    .registers 6

    .line 428
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->outOfDateClasses:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :cond_b
    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_44

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 429
    invoke-direct {p0, v2}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->deleteAffectedFiles(Ljava/lang/String;)I

    move-result v3

    add-int/2addr v1, v3

    .line 430
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->classFileInfoMap:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;

    if-eqz v3, :cond_b

    .line 431
    invoke-static {v3}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;->access$100(Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;)Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_b

    .line 432
    invoke-static {v3}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;->access$200(Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;)Ljava/io/File;

    move-result-object v4

    if-nez v4, :cond_3a

    .line 433
    invoke-direct {p0, v3, v2, v2}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->warnOutOfDateButNotDeleted(Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_b

    .line 435
    :cond_3a
    invoke-static {v3}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;->access$100(Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;)Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    :cond_44
    return v1
.end method

.method private determineDependencies()V
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 284
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->affectedClassMap:Ljava/util/Map;

    .line 285
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->classFileInfoMap:Ljava/util/Map;

    .line 288
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 294
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->cache:Ljava/io/File;

    const/4 v2, 0x1

    if-eqz v1, :cond_30

    .line 295
    new-instance v1, Ljava/io/File;

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->cache:Ljava/io/File;

    const-string v4, "dependencies.txt"

    invoke-direct {v1, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 296
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v3

    .line 297
    invoke-virtual {v1}, Ljava/io/File;->lastModified()J

    move-result-wide v4

    if-eqz v3, :cond_36

    .line 299
    invoke-direct {p0, v1}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->readCachedDependencies(Ljava/io/File;)Ljava/util/Map;

    move-result-object v0

    goto :goto_36

    :cond_30
    const-wide v4, 0x7fffffffffffffffL

    move v3, v2

    .line 302
    :cond_36
    :goto_36
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->getClassFiles()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v6, 0x0

    move v7, v6

    :cond_40
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    const/4 v9, 0x0

    const/4 v10, 0x4

    if-eqz v8, :cond_fa

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;

    .line 303
    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "Adding class info for "

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v8}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;->access$000(Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {p0, v11, v10}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->log(Ljava/lang/String;I)V

    .line 304
    iget-object v11, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->classFileInfoMap:Ljava/util/Map;

    invoke-static {v8}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;->access$000(Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;)Ljava/lang/String;

    move-result-object v12

    invoke-interface {v11, v12, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 308
    iget-object v11, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->cache:Ljava/io/File;

    if-eqz v11, :cond_89

    if-eqz v3, :cond_89

    .line 312
    invoke-static {v8}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;->access$100(Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;)Ljava/io/File;

    move-result-object v11

    invoke-virtual {v11}, Ljava/io/File;->lastModified()J

    move-result-wide v11

    cmp-long v11, v4, v11

    if-lez v11, :cond_89

    .line 315
    invoke-static {v8}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;->access$000(Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;)Ljava/lang/String;

    move-result-object v9

    invoke-interface {v0, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    :cond_89
    if-nez v9, :cond_b7

    .line 321
    new-instance v7, Lorg/apache/tools/ant/taskdefs/optional/depend/AntAnalyzer;

    invoke-direct {v7}, Lorg/apache/tools/ant/taskdefs/optional/depend/AntAnalyzer;-><init>()V

    .line 322
    invoke-static {v8}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;->access$000(Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;)Ljava/lang/String;

    move-result-object v9

    invoke-interface {v7, v9}, Lorg/apache/tools/ant/util/depend/DependencyAnalyzer;->addRootClass(Ljava/lang/String;)V

    .line 323
    iget-object v9, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->destPath:Lorg/apache/tools/ant/types/Path;

    invoke-interface {v7, v9}, Lorg/apache/tools/ant/util/depend/DependencyAnalyzer;->addClassPath(Lorg/apache/tools/ant/types/Path;)V

    .line 324
    invoke-interface {v7, v6}, Lorg/apache/tools/ant/util/depend/DependencyAnalyzer;->setClosure(Z)V

    .line 325
    invoke-interface {v7}, Lorg/apache/tools/ant/util/depend/DependencyAnalyzer;->getClassDependencies()Ljava/util/Enumeration;

    move-result-object v7

    invoke-static {v7}, Ljava/util/Collections;->list(Ljava/util/Enumeration;)Ljava/util/ArrayList;

    move-result-object v9

    .line 326
    new-instance v7, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda2;

    invoke-direct {v7, p0, v8}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda2;-><init>(Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;)V

    invoke-interface {v9, v7}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 329
    invoke-static {v8}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;->access$000(Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v0, v7, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move v7, v2

    .line 334
    :cond_b7
    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_bb
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_40

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    .line 335
    iget-object v12, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->affectedClassMap:Ljava/util/Map;

    new-instance v13, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda3;

    invoke-direct {v13}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda3;-><init>()V

    .line 336
    invoke-interface {v12, v11, v13}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/Map;

    .line 337
    invoke-static {v8}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;->access$000(Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;)Ljava/lang/String;

    move-result-object v13

    invoke-interface {v12, v13, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 338
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " affects "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-static {v8}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;->access$000(Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {p0, v11, v10}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->log(Ljava/lang/String;I)V

    goto :goto_bb

    .line 343
    :cond_fa
    iput-object v9, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->classpathDependencies:Ljava/util/Map;

    .line 344
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->getCheckClassPath()Lorg/apache/tools/ant/types/Path;

    move-result-object v1

    if-eqz v1, :cond_2af

    .line 347
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->classpathDependencies:Ljava/util/Map;

    .line 348
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v2

    invoke-virtual {v2, v1}, Lorg/apache/tools/ant/Project;->createClassLoader(Lorg/apache/tools/ant/types/Path;)Lorg/apache/tools/ant/AntClassLoader;

    move-result-object v1

    .line 350
    :try_start_111
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 351
    new-instance v3, Ljava/lang/Object;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 352
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_123
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_29d

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    .line 353
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 354
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Determining classpath dependencies for "

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {p0, v9, v10}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->log(Ljava/lang/String;I)V

    .line 356
    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 357
    new-instance v9, Ljava/util/HashSet;

    invoke-direct {v9}, Ljava/util/HashSet;-><init>()V

    .line 358
    iget-object v11, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->classpathDependencies:Ljava/util/Map;

    invoke-interface {v11, v8, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 359
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_15f
    :goto_15f
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_123

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    .line 360
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "Looking for "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {p0, v12, v10}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->log(Ljava/lang/String;I)V

    .line 362
    invoke-interface {v2, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    if-nez v12, :cond_27e

    const-string v12, "java."

    .line 366
    invoke-virtual {v11, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_264

    const-string v12, "javax."

    .line 367
    invoke-virtual {v11, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_264

    .line 368
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v13, 0x2e

    const/16 v14, 0x2f

    .line 369
    invoke-virtual {v11, v13, v14}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, ".class"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v1, v12}, Lorg/apache/tools/ant/AntClassLoader;->getResource(Ljava/lang/String;)Ljava/net/URL;

    move-result-object v12

    .line 370
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "URL is "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {p0, v13, v10}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->log(Ljava/lang/String;I)V

    if-eqz v12, :cond_261

    const-string v13, "jar"

    .line 372
    invoke-virtual {v12}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_217

    .line 373
    invoke-virtual {v12}, Ljava/net/URL;->getFile()Ljava/lang/String;

    move-result-object v12

    const/16 v13, 0x21

    .line 374
    invoke-virtual {v12, v13}, Ljava/lang/String;->indexOf(I)I

    move-result v13

    .line 375
    invoke-virtual {v12, v6, v13}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v12

    const-string v13, "file:"

    .line 376
    invoke-virtual {v12, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_1fe

    .line 377
    new-instance v13, Ljava/io/File;

    .line 378
    invoke-static {}, Lorg/apache/tools/ant/util/FileUtils;->getFileUtils()Lorg/apache/tools/ant/util/FileUtils;

    move-result-object v14

    .line 379
    invoke-virtual {v14, v12}, Lorg/apache/tools/ant/util/FileUtils;->fromURI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-direct {v13, v12}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    goto :goto_236

    .line 381
    :cond_1fe
    new-instance v0, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Bizarre nested path in jar: protocol: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_217
    const-string v13, "file"

    .line 385
    invoke-virtual {v12}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_235

    .line 386
    new-instance v13, Ljava/io/File;

    .line 387
    invoke-static {}, Lorg/apache/tools/ant/util/FileUtils;->getFileUtils()Lorg/apache/tools/ant/util/FileUtils;

    move-result-object v14

    .line 388
    invoke-virtual {v12}, Ljava/net/URL;->toExternalForm()Ljava/lang/String;

    move-result-object v12

    .line 387
    invoke-virtual {v14, v12}, Lorg/apache/tools/ant/util/FileUtils;->fromURI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-direct {v13, v12}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    goto :goto_236

    :cond_235
    move-object v13, v3

    .line 390
    :goto_236
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Class "

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v14, " depends on "

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v14, " due to "

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {p0, v12, v10}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->log(Ljava/lang/String;I)V

    goto :goto_262

    :cond_261
    move-object v13, v3

    :goto_262
    move-object v12, v13

    goto :goto_27b

    .line 395
    :cond_264
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "Ignoring base classlib dependency "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {p0, v12, v10}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->log(Ljava/lang/String;I)V

    move-object v12, v3

    .line 398
    :goto_27b
    invoke-interface {v2, v11, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_27e
    if-eq v12, v3, :cond_15f

    .line 402
    check-cast v12, Ljava/io/File;

    .line 403
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "Adding a classpath dependency on "

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {p0, v11, v10}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->log(Ljava/lang/String;I)V

    .line 405
    invoke-interface {v9, v12}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_29b
    .catchall {:try_start_111 .. :try_end_29b} :catchall_2a3

    goto/16 :goto_15f

    :cond_29d
    if-eqz v1, :cond_2b4

    .line 409
    invoke-virtual {v1}, Lorg/apache/tools/ant/AntClassLoader;->close()V

    goto :goto_2b4

    :catchall_2a3
    move-exception v0

    if-eqz v1, :cond_2ae

    .line 348
    :try_start_2a6
    invoke-virtual {v1}, Lorg/apache/tools/ant/AntClassLoader;->close()V
    :try_end_2a9
    .catchall {:try_start_2a6 .. :try_end_2a9} :catchall_2aa

    goto :goto_2ae

    :catchall_2aa
    move-exception v1

    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2ae
    :goto_2ae
    throw v0

    :cond_2af
    const-string v1, "No classpath to check"

    .line 411
    invoke-virtual {p0, v1, v10}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->log(Ljava/lang/String;I)V

    .line 415
    :cond_2b4
    :goto_2b4
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->cache:Ljava/io/File;

    if-eqz v1, :cond_2bd

    if-eqz v7, :cond_2bd

    .line 416
    invoke-direct {p0, v0}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->writeCachedDependencies(Ljava/util/Map;)V

    :cond_2bd
    return-void
.end method

.method private determineOutOfDateClasses()V
    .registers 10

    .line 580
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->outOfDateClasses:Ljava/util/Map;

    .line 581
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->srcPath:Lorg/apache/tools/ant/types/Path;

    invoke-direct {p0, v0}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->directories(Lorg/apache/tools/ant/types/ResourceCollection;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda9;-><init>(Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;)V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    .line 587
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->classpathDependencies:Ljava/util/Map;

    if-nez v0, :cond_1a

    return-void

    .line 591
    :cond_1a
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_22
    :goto_22
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_90

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 592
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 593
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->outOfDateClasses:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3d

    goto :goto_22

    .line 596
    :cond_3d
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->classFileInfoMap:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;

    if-eqz v3, :cond_22

    .line 601
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_51
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_22

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/io/File;

    .line 602
    invoke-virtual {v4}, Ljava/io/File;->lastModified()J

    move-result-wide v5

    invoke-static {v3}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;->access$100(Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;)Ljava/io/File;

    move-result-object v7

    .line 603
    invoke-virtual {v7}, Ljava/io/File;->lastModified()J

    move-result-wide v7

    cmp-long v5, v5, v7

    if-lez v5, :cond_51

    .line 604
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Class "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " is out of date with respect to "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x4

    invoke-virtual {p0, v1, v3}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->log(Ljava/lang/String;I)V

    .line 607
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->outOfDateClasses:Ljava/util/Map;

    invoke-interface {v1, v2, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_22

    :cond_90
    return-void
.end method

.method private directories(Lorg/apache/tools/ant/types/ResourceCollection;)Ljava/util/stream/Stream;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/tools/ant/types/ResourceCollection;",
            ")",
            "Ljava/util/stream/Stream<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .line 828
    invoke-interface {p1}, Lorg/apache/tools/ant/types/ResourceCollection;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda12;

    invoke-direct {v0}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda12;-><init>()V

    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda13;

    invoke-direct {v0}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda13;-><init>()V

    .line 829
    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lorg/apache/tools/ant/taskdefs/ImportTask$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/apache/tools/ant/taskdefs/ImportTask$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda14;

    invoke-direct {v0}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda14;-><init>()V

    .line 830
    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p1

    return-object p1
.end method

.method private dumpDependencies()V
    .registers 4

    .line 559
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Reverse Dependency Dump for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->affectedClassMap:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " classes:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->log(Ljava/lang/String;I)V

    .line 562
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->affectedClassMap:Ljava/util/Map;

    new-instance v2, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda7;

    invoke-direct {v2, p0}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda7;-><init>(Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;)V

    invoke-interface {v0, v2}, Ljava/util/Map;->forEach(Ljava/util/function/BiConsumer;)V

    .line 569
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->classpathDependencies:Ljava/util/Map;

    if-eqz v0, :cond_3c

    const-string v0, "Classpath file dependencies (Forward):"

    .line 570
    invoke-virtual {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->log(Ljava/lang/String;I)V

    .line 572
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->classpathDependencies:Ljava/util/Map;

    new-instance v1, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda8;-><init>(Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;)V

    invoke-interface {v0, v1}, Ljava/util/Map;->forEach(Ljava/util/function/BiConsumer;)V

    :cond_3c
    return-void
.end method

.method private findSourceFile(Ljava/lang/String;Ljava/io/File;)Ljava/io/File;
    .registers 7

    const/16 v0, 0x24

    .line 725
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v1, -0x1

    const-string v2, ".java"

    if-eq v0, v1, :cond_22

    .line 727
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x0

    invoke-virtual {p1, v3, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_33

    .line 729
    :cond_22
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 732
    :goto_33
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->srcPath:Lorg/apache/tools/ant/types/Path;

    invoke-direct {p0, v0}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->directories(Lorg/apache/tools/ant/types/ResourceCollection;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda10;

    invoke-direct {v1, p1}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda10;-><init>(Ljava/lang/String;)V

    .line 733
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p1

    .line 734
    invoke-static {p2}, Ljava/util/function/Predicate;->isEqual(Ljava/lang/Object;)Ljava/util/function/Predicate;

    move-result-object p2

    new-instance v0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda11;

    invoke-direct {v0}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda11;-><init>()V

    invoke-interface {p2, v0}, Ljava/util/function/Predicate;->or(Ljava/util/function/Predicate;)Ljava/util/function/Predicate;

    move-result-object p2

    .line 733
    invoke-interface {p1, p2}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p1

    .line 735
    invoke-interface {p1}, Ljava/util/stream/Stream;->findFirst()Ljava/util/Optional;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/File;

    return-object p1
.end method

.method private getCheckClassPath()Lorg/apache/tools/ant/types/Path;
    .registers 5

    .line 245
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->dependClasspath:Lorg/apache/tools/ant/types/Path;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return-object v1

    .line 249
    :cond_6
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 250
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->dependClasspath:Lorg/apache/tools/ant/types/Path;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda4;

    invoke-direct {v3, v0}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda4;-><init>(Ljava/util/Set;)V

    invoke-virtual {v2, v3}, Lorg/apache/tools/ant/types/Path;->forEach(Ljava/util/function/Consumer;)V

    .line 251
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->destPath:Lorg/apache/tools/ant/types/Path;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda5;

    invoke-direct {v3, v0}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda5;-><init>(Ljava/util/Set;)V

    invoke-virtual {v2, v3}, Lorg/apache/tools/ant/types/Path;->forEach(Ljava/util/function/Consumer;)V

    .line 254
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2c

    goto :goto_40

    .line 257
    :cond_2c
    new-instance v1, Lorg/apache/tools/ant/types/Path;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/apache/tools/ant/types/Path;-><init>(Lorg/apache/tools/ant/Project;)V

    .line 258
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda6;

    invoke-direct {v2, v1}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda6;-><init>(Lorg/apache/tools/ant/types/Path;)V

    invoke-interface {v0, v2}, Ljava/util/Set;->forEach(Ljava/util/function/Consumer;)V

    .line 261
    :goto_40
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Classpath without dest dir is "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x4

    invoke-virtual {p0, v0, v2}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->log(Ljava/lang/String;I)V

    return-object v1
.end method

.method private getClassFiles()Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;",
            ">;"
        }
    .end annotation

    .line 708
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 710
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->destPath:Lorg/apache/tools/ant/types/Path;

    invoke-direct {p0, v1}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->directories(Lorg/apache/tools/ant/types/ResourceCollection;)Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda16;

    invoke-direct {v2, p0, v0}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda16;-><init>(Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;Ljava/util/List;)V

    .line 711
    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    return-object v0
.end method

.method private isRmiStub(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    const-string v0, "_Stub"

    .line 545
    invoke-direct {p0, p1, p2, v0}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->isStub(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1f

    const-string v1, "_Skel"

    .line 546
    invoke-direct {p0, p1, p2, v1}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->isStub(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1f

    .line 547
    invoke-direct {p0, p1, p2, v0}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->isStub(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1f

    .line 548
    invoke-direct {p0, p1, p2, v1}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->isStub(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1d

    goto :goto_1f

    :cond_1d
    const/4 p1, 0x0

    goto :goto_20

    :cond_1f
    :goto_1f
    const/4 p1, 0x1

    :goto_20
    return p1
.end method

.method private isStub(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    .line 552
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method static synthetic lambda$determineDependencies$2(Ljava/lang/String;)Ljava/util/Map;
    .registers 1

    .line 336
    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    return-object p0
.end method

.method static synthetic lambda$directories$10(Lorg/apache/tools/ant/types/Resource;)Lorg/apache/tools/ant/types/resources/FileProvider;
    .registers 2

    .line 828
    const-class v0, Lorg/apache/tools/ant/types/resources/FileProvider;

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/Resource;->as(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/apache/tools/ant/types/resources/FileProvider;

    return-object p0
.end method

.method static synthetic lambda$findSourceFile$9(Ljava/lang/String;Ljava/io/File;)Ljava/io/File;
    .registers 3

    .line 733
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method static synthetic lambda$readCachedDependencies$0(Ljava/lang/String;)Ljava/util/List;
    .registers 1

    .line 205
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method private readCachedDependencies(Ljava/io/File;)Ljava/util/Map;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 194
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 198
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/FileReader;

    invoke-direct {v2, p1}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    const/4 p1, 0x0

    .line 201
    :cond_10
    :goto_10
    :try_start_10
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_36

    const-string/jumbo v3, "||:"

    .line 202
    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_30

    const/4 p1, 0x3

    .line 203
    invoke-virtual {v2, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 204
    new-instance v2, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda1;

    invoke-direct {v2}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {v0, p1, v2}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    goto :goto_10

    :cond_30
    if-eqz p1, :cond_10

    .line 207
    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_35
    .catchall {:try_start_10 .. :try_end_35} :catchall_3a

    goto :goto_10

    .line 210
    :cond_36
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    return-object v0

    :catchall_3a
    move-exception p1

    .line 198
    :try_start_3b
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_3e
    .catchall {:try_start_3b .. :try_end_3e} :catchall_3f

    goto :goto_43

    :catchall_3f
    move-exception v0

    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_43
    throw p1
.end method

.method private warnOutOfDateButNotDeleted(Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    .line 518
    invoke-static {p1}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;->access$300(Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;)Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 522
    :cond_7
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->warnOnRmiStubs:Z

    const/4 v1, 0x1

    if-nez v0, :cond_14

    .line 526
    invoke-direct {p0, p2, p3}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->isRmiStub(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_14

    const/4 v0, 0x3

    goto :goto_15

    :cond_14
    move v0, v1

    .line 530
    :goto_15
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "The class "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v2, " in file "

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    .line 531
    invoke-static {p1}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;->access$100(Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;)Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v2, " is out of date due to "

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " but has not been deleted because its source file could not be determined"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 530
    invoke-virtual {p0, p2, v0}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->log(Ljava/lang/String;I)V

    .line 535
    invoke-static {p1, v1}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;->access$302(Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;Z)Z

    return-void
.end method

.method private writeCachedDependencies(Ljava/util/Map;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 222
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->cache:Ljava/io/File;

    if-eqz v0, :cond_72

    .line 223
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 224
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->cache:Ljava/io/File;

    const-string v2, "dependencies.txt"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 225
    new-instance v1, Ljava/io/BufferedWriter;

    new-instance v2, Ljava/io/FileWriter;

    invoke-direct {v2, v0}, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V

    .line 228
    :try_start_1a
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    .line 227
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_22
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_64

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    const-string v2, "%s%s%n"

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const-string/jumbo v4, "||:"

    const/4 v5, 0x0

    aput-object v4, v3, v5

    .line 229
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    const/4 v5, 0x1

    aput-object v4, v3, v5

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 230
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_51
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_22

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 231
    invoke-virtual {v1, v2}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 232
    invoke-virtual {v1}, Ljava/io/BufferedWriter;->newLine()V
    :try_end_63
    .catchall {:try_start_1a .. :try_end_63} :catchall_68

    goto :goto_51

    .line 235
    :cond_64
    invoke-virtual {v1}, Ljava/io/BufferedWriter;->close()V

    goto :goto_72

    :catchall_68
    move-exception p1

    .line 225
    :try_start_69
    invoke-virtual {v1}, Ljava/io/BufferedWriter;->close()V
    :try_end_6c
    .catchall {:try_start_69 .. :try_end_6c} :catchall_6d

    goto :goto_71

    :catchall_6d
    move-exception v0

    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_71
    throw p1

    :cond_72
    :goto_72
    return-void
.end method


# virtual methods
.method public createClasspath()Lorg/apache/tools/ant/types/Path;
    .registers 3

    .line 161
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->dependClasspath:Lorg/apache/tools/ant/types/Path;

    if-nez v0, :cond_f

    .line 162
    new-instance v0, Lorg/apache/tools/ant/types/Path;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/types/Path;-><init>(Lorg/apache/tools/ant/Project;)V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->dependClasspath:Lorg/apache/tools/ant/types/Path;

    .line 164
    :cond_f
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->dependClasspath:Lorg/apache/tools/ant/types/Path;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Path;->createPath()Lorg/apache/tools/ant/types/Path;

    move-result-object v0

    return-object v0
.end method

.method public execute()V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    const-string v0, "Deleted "

    .line 623
    :try_start_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 624
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->srcPath:Lorg/apache/tools/ant/types/Path;

    if-eqz v3, :cond_95

    .line 629
    invoke-direct {p0, v3}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->directories(Lorg/apache/tools/ant/types/ResourceCollection;)Ljava/util/stream/Stream;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/stream/Stream;->findAny()Ljava/util/Optional;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/Optional;->isPresent()Z

    move-result v3

    if-eqz v3, :cond_89

    .line 634
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->destPath:Lorg/apache/tools/ant/types/Path;

    if-nez v3, :cond_20

    .line 635
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->srcPath:Lorg/apache/tools/ant/types/Path;

    iput-object v3, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->destPath:Lorg/apache/tools/ant/types/Path;

    .line 638
    :cond_20
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->cache:Ljava/io/File;

    if-eqz v3, :cond_3b

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_3b

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->cache:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_33

    goto :goto_3b

    .line 639
    :cond_33
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "The cache, if specified, must point to a directory"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 643
    :cond_3b
    :goto_3b
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->cache:Ljava/io/File;

    if-eqz v3, :cond_4a

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_4a

    .line 644
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->cache:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    .line 647
    :cond_4a
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->determineDependencies()V

    .line 648
    iget-boolean v3, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->dump:Z

    if-eqz v3, :cond_54

    .line 649
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->dumpDependencies()V

    .line 651
    :cond_54
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->determineOutOfDateClasses()V

    .line 652
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->deleteAllAffectedFiles()I

    move-result v3

    .line 654
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v1

    const-wide/16 v1, 0x3e8

    div-long/2addr v4, v1

    if-lez v3, :cond_67

    const/4 v1, 0x2

    goto :goto_68

    :cond_67
    const/4 v1, 0x4

    .line 663
    :goto_68
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " out of date files in "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " seconds"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->log(Ljava/lang/String;I)V

    return-void

    .line 630
    :cond_89
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "srcdir attribute must be non-empty"

    .line 631
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v0

    .line 625
    :cond_95
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "srcdir attribute must be set"

    .line 626
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v0
    :try_end_a1
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_a1} :catch_a1

    :catch_a1
    move-exception v0

    .line 666
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public getClasspath()Lorg/apache/tools/ant/types/Path;
    .registers 2

    .line 152
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->dependClasspath:Lorg/apache/tools/ant/types/Path;

    return-object v0
.end method

.method synthetic lambda$determineDependencies$1$org-apache-tools-ant-taskdefs-optional-depend-Depend(Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;Ljava/lang/String;)V
    .registers 5

    .line 326
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Class "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;->access$000(Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " depends on "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x4

    invoke-virtual {p0, p1, p2}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->log(Ljava/lang/String;I)V

    return-void
.end method

.method synthetic lambda$determineOutOfDateClasses$7$org-apache-tools-ant-taskdefs-optional-depend-Depend(Ljava/io/File;)V
    .registers 3

    .line 582
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->getDirectoryScanner(Ljava/io/File;)Lorg/apache/tools/ant/DirectoryScanner;

    move-result-object v0

    .line 583
    invoke-virtual {v0}, Lorg/apache/tools/ant/DirectoryScanner;->getIncludedFiles()[Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->scanDir(Ljava/io/File;[Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$dumpDependencies$3$org-apache-tools-ant-taskdefs-optional-depend-Depend(Ljava/lang/String;Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;)V
    .registers 5

    .line 564
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "    "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " in "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 565
    invoke-static {p2}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;->access$100(Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;)Ljava/io/File;

    move-result-object p2

    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x4

    .line 564
    invoke-virtual {p0, p1, p2}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->log(Ljava/lang/String;I)V

    return-void
.end method

.method synthetic lambda$dumpDependencies$4$org-apache-tools-ant-taskdefs-optional-depend-Depend(Ljava/lang/String;Ljava/util/Map;)V
    .registers 5

    .line 563
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " Class "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " affects:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x4

    invoke-virtual {p0, p1, v0}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->log(Ljava/lang/String;I)V

    .line 564
    new-instance p1, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda15;

    invoke-direct {p1, p0}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda15;-><init>(Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;)V

    invoke-interface {p2, p1}, Ljava/util/Map;->forEach(Ljava/util/function/BiConsumer;)V

    return-void
.end method

.method synthetic lambda$dumpDependencies$5$org-apache-tools-ant-taskdefs-optional-depend-Depend(Ljava/io/File;)V
    .registers 4

    .line 574
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "    "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x4

    invoke-virtual {p0, p1, v0}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->log(Ljava/lang/String;I)V

    return-void
.end method

.method synthetic lambda$dumpDependencies$6$org-apache-tools-ant-taskdefs-optional-depend-Depend(Ljava/lang/String;Ljava/util/Set;)V
    .registers 5

    .line 573
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " Class "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " depends on:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x4

    invoke-virtual {p0, p1, v0}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->log(Ljava/lang/String;I)V

    .line 574
    new-instance p1, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda0;-><init>(Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;)V

    invoke-interface {p2, p1}, Ljava/util/Set;->forEach(Ljava/util/function/Consumer;)V

    return-void
.end method

.method synthetic lambda$getClassFiles$8$org-apache-tools-ant-taskdefs-optional-depend-Depend(Ljava/util/List;Ljava/io/File;)V
    .registers 3

    .line 711
    invoke-direct {p0, p1, p2, p2}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->addClassFiles(Ljava/util/List;Ljava/io/File;Ljava/io/File;)V

    return-void
.end method

.method protected scanDir(Ljava/io/File;[Ljava/lang/String;)V
    .registers 10

    .line 680
    array-length v0, p2

    const/4 v1, 0x0

    :goto_2
    if-ge v1, v0, :cond_57

    aget-object v2, p2, v1

    .line 681
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v4, ".java"

    .line 682
    invoke-virtual {v2, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_54

    .line 683
    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    .line 685
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    add-int/lit8 v4, v4, 0x1

    .line 686
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v5

    add-int/lit8 v5, v5, -0x5

    .line 685
    invoke-virtual {v2, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 687
    invoke-static {v2}, Lorg/apache/tools/ant/taskdefs/optional/depend/ClassFileUtils;->convertSlashName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 688
    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->classFileInfoMap:Ljava/util/Map;

    .line 689
    invoke-interface {v4, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;

    if-nez v4, :cond_3f

    .line 692
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->outOfDateClasses:Ljava/util/Map;

    invoke-interface {v3, v2, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_54

    .line 693
    :cond_3f
    invoke-virtual {v3}, Ljava/io/File;->lastModified()J

    move-result-wide v5

    invoke-static {v4}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;->access$100(Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;)Ljava/io/File;

    move-result-object v3

    .line 694
    invoke-virtual {v3}, Ljava/io/File;->lastModified()J

    move-result-wide v3

    cmp-long v3, v5, v3

    if-lez v3, :cond_54

    .line 695
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->outOfDateClasses:Ljava/util/Map;

    invoke-interface {v3, v2, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_54
    :goto_54
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_57
    return-void
.end method

.method public setCache(Ljava/io/File;)V
    .registers 2

    .line 802
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->cache:Ljava/io/File;

    return-void
.end method

.method public setClasspath(Lorg/apache/tools/ant/types/Path;)V
    .registers 3

    .line 139
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->dependClasspath:Lorg/apache/tools/ant/types/Path;

    if-nez v0, :cond_7

    .line 140
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->dependClasspath:Lorg/apache/tools/ant/types/Path;

    goto :goto_a

    .line 142
    :cond_7
    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/Path;->append(Lorg/apache/tools/ant/types/Path;)V

    :goto_a
    return-void
.end method

.method public setClasspathRef(Lorg/apache/tools/ant/types/Reference;)V
    .registers 3

    .line 174
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->createClasspath()Lorg/apache/tools/ant/types/Path;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/Path;->setRefid(Lorg/apache/tools/ant/types/Reference;)V

    return-void
.end method

.method public setClosure(Z)V
    .registers 2

    .line 814
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->closure:Z

    return-void
.end method

.method public setDestDir(Lorg/apache/tools/ant/types/Path;)V
    .registers 2

    .line 793
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->destPath:Lorg/apache/tools/ant/types/Path;

    return-void
.end method

.method public setDump(Z)V
    .registers 2

    .line 824
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->dump:Z

    return-void
.end method

.method public setSrcdir(Lorg/apache/tools/ant/types/Path;)V
    .registers 2

    .line 784
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->srcPath:Lorg/apache/tools/ant/types/Path;

    return-void
.end method

.method public setWarnOnRmiStubs(Z)V
    .registers 2

    .line 184
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->warnOnRmiStubs:Z

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.optional.depend.Depend.AnonymousClass1 (org.apache.tools.ant.taskdefs.optional.depend.Depend$1)
.class synthetic Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$1;
.super Ljava/lang/Object;
.source "Depend.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation

###### Class org.apache.tools.ant.taskdefs.optional.depend.Depend.ClassFileInfo (org.apache.tools.ant.taskdefs.optional.depend.Depend$ClassFileInfo)
.class Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;
.super Ljava/lang/Object;
.source "Depend.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ClassFileInfo"
.end annotation


# instance fields
.field private absoluteFile:Ljava/io/File;

.field private className:Ljava/lang/String;

.field private isUserWarned:Z

.field private sourceFile:Ljava/io/File;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 76
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;->isUserWarned:Z

    return-void
.end method

.method synthetic constructor <init>(Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$1;)V
    .registers 2

    .line 65
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;)Ljava/lang/String;
    .registers 1

    .line 65
    iget-object p0, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;->className:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$002(Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 65
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;->className:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$100(Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;)Ljava/io/File;
    .registers 1

    .line 65
    iget-object p0, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;->absoluteFile:Ljava/io/File;

    return-object p0
.end method

.method static synthetic access$102(Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;Ljava/io/File;)Ljava/io/File;
    .registers 2

    .line 65
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;->absoluteFile:Ljava/io/File;

    return-object p1
.end method

.method static synthetic access$200(Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;)Ljava/io/File;
    .registers 1

    .line 65
    iget-object p0, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;->sourceFile:Ljava/io/File;

    return-object p0
.end method

.method static synthetic access$202(Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;Ljava/io/File;)Ljava/io/File;
    .registers 2

    .line 65
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;->sourceFile:Ljava/io/File;

    return-object p1
.end method

.method static synthetic access$300(Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;)Z
    .registers 1

    .line 65
    iget-boolean p0, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;->isUserWarned:Z

    return p0
.end method

.method static synthetic access$302(Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;Z)Z
    .registers 2

    .line 65
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;->isUserWarned:Z

    return p1
.end method

###### Class org.apache.tools.ant.taskdefs.optional.depend.Depend$$ExternalSyntheticLambda0 (org.apache.tools.ant.taskdefs.optional.depend.Depend$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda0;->f$0:Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda0;->f$0:Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;

    check-cast p1, Ljava/io/File;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->lambda$dumpDependencies$5$org-apache-tools-ant-taskdefs-optional-depend-Depend(Ljava/io/File;)V

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.optional.depend.Depend$$ExternalSyntheticLambda1 (org.apache.tools.ant.taskdefs.optional.depend.Depend$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->lambda$readCachedDependencies$0(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.taskdefs.optional.depend.Depend$$ExternalSyntheticLambda10 (org.apache.tools.ant.taskdefs.optional.depend.Depend$$ExternalSyntheticLambda10)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda10;->f$0:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda10;->f$0:Ljava/lang/String;

    check-cast p1, Ljava/io/File;

    invoke-static {v0, p1}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->lambda$findSourceFile$9(Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.taskdefs.optional.depend.Depend$$ExternalSyntheticLambda11 (org.apache.tools.ant.taskdefs.optional.depend.Depend$$ExternalSyntheticLambda11)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    check-cast p1, Ljava/io/File;

    invoke-static {p1}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->$r8$lambda$6KInwb2njN8ZbuO3yJ-dbUIbg0M(Ljava/io/File;)Z

    move-result p1

    return p1
.end method

###### Class org.apache.tools.ant.taskdefs.optional.depend.Depend$$ExternalSyntheticLambda12 (org.apache.tools.ant.taskdefs.optional.depend.Depend$$ExternalSyntheticLambda12)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    check-cast p1, Lorg/apache/tools/ant/types/Resource;

    invoke-static {p1}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->lambda$directories$10(Lorg/apache/tools/ant/types/Resource;)Lorg/apache/tools/ant/types/resources/FileProvider;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.taskdefs.optional.depend.Depend$$ExternalSyntheticLambda13 (org.apache.tools.ant.taskdefs.optional.depend.Depend$$ExternalSyntheticLambda13)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda13;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    check-cast p1, Lorg/apache/tools/ant/types/resources/FileProvider;

    invoke-static {p1}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->$r8$lambda$jD2K7IXAmC7HxhMqiKf7JqJKi14(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

###### Class org.apache.tools.ant.taskdefs.optional.depend.Depend$$ExternalSyntheticLambda14 (org.apache.tools.ant.taskdefs.optional.depend.Depend$$ExternalSyntheticLambda14)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda14;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    check-cast p1, Ljava/io/File;

    invoke-static {p1}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->$r8$lambda$jPHVNM93A8yJxI0M6WKJ_dGDEF0(Ljava/io/File;)Z

    move-result p1

    return p1
.end method

###### Class org.apache.tools.ant.taskdefs.optional.depend.Depend$$ExternalSyntheticLambda15 (org.apache.tools.ant.taskdefs.optional.depend.Depend$$ExternalSyntheticLambda15)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda15;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BiConsumer;


# instance fields
.field public final synthetic f$0:Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda15;->f$0:Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda15;->f$0:Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;

    check-cast p1, Ljava/lang/String;

    check-cast p2, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;

    invoke-virtual {v0, p1, p2}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->lambda$dumpDependencies$3$org-apache-tools-ant-taskdefs-optional-depend-Depend(Ljava/lang/String;Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;)V

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.optional.depend.Depend$$ExternalSyntheticLambda16 (org.apache.tools.ant.taskdefs.optional.depend.Depend$$ExternalSyntheticLambda16)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda16;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;

.field public final synthetic f$1:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;Ljava/util/List;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda16;->f$0:Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;

    iput-object p2, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda16;->f$1:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 4

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda16;->f$0:Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda16;->f$1:Ljava/util/List;

    check-cast p1, Ljava/io/File;

    invoke-virtual {v0, v1, p1}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->lambda$getClassFiles$8$org-apache-tools-ant-taskdefs-optional-depend-Depend(Ljava/util/List;Ljava/io/File;)V

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.optional.depend.Depend$$ExternalSyntheticLambda2 (org.apache.tools.ant.taskdefs.optional.depend.Depend$$ExternalSyntheticLambda2)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;

.field public final synthetic f$1:Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda2;->f$0:Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;

    iput-object p2, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda2;->f$1:Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 4

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda2;->f$0:Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda2;->f$1:Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->lambda$determineDependencies$1$org-apache-tools-ant-taskdefs-optional-depend-Depend(Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$ClassFileInfo;Ljava/lang/String;)V

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.optional.depend.Depend$$ExternalSyntheticLambda3 (org.apache.tools.ant.taskdefs.optional.depend.Depend$$ExternalSyntheticLambda3)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->lambda$determineDependencies$2(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.taskdefs.optional.depend.Depend$$ExternalSyntheticLambda4 (org.apache.tools.ant.taskdefs.optional.depend.Depend$$ExternalSyntheticLambda4)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Ljava/util/Set;


# direct methods
.method public synthetic constructor <init>(Ljava/util/Set;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda4;->f$0:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda4;->f$0:Ljava/util/Set;

    check-cast p1, Lorg/apache/tools/ant/types/Resource;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.optional.depend.Depend$$ExternalSyntheticLambda5 (org.apache.tools.ant.taskdefs.optional.depend.Depend$$ExternalSyntheticLambda5)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Ljava/util/Set;


# direct methods
.method public synthetic constructor <init>(Ljava/util/Set;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda5;->f$0:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda5;->f$0:Ljava/util/Set;

    check-cast p1, Lorg/apache/tools/ant/types/Resource;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.optional.depend.Depend$$ExternalSyntheticLambda6 (org.apache.tools.ant.taskdefs.optional.depend.Depend$$ExternalSyntheticLambda6)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lorg/apache/tools/ant/types/Path;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/tools/ant/types/Path;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda6;->f$0:Lorg/apache/tools/ant/types/Path;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda6;->f$0:Lorg/apache/tools/ant/types/Path;

    check-cast p1, Lorg/apache/tools/ant/types/Resource;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/Path;->add(Lorg/apache/tools/ant/types/ResourceCollection;)V

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.optional.depend.Depend$$ExternalSyntheticLambda7 (org.apache.tools.ant.taskdefs.optional.depend.Depend$$ExternalSyntheticLambda7)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BiConsumer;


# instance fields
.field public final synthetic f$0:Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda7;->f$0:Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda7;->f$0:Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;

    check-cast p1, Ljava/lang/String;

    check-cast p2, Ljava/util/Map;

    invoke-virtual {v0, p1, p2}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->lambda$dumpDependencies$4$org-apache-tools-ant-taskdefs-optional-depend-Depend(Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.optional.depend.Depend$$ExternalSyntheticLambda8 (org.apache.tools.ant.taskdefs.optional.depend.Depend$$ExternalSyntheticLambda8)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BiConsumer;


# instance fields
.field public final synthetic f$0:Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda8;->f$0:Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda8;->f$0:Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;

    check-cast p1, Ljava/lang/String;

    check-cast p2, Ljava/util/Set;

    invoke-virtual {v0, p1, p2}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->lambda$dumpDependencies$6$org-apache-tools-ant-taskdefs-optional-depend-Depend(Ljava/lang/String;Ljava/util/Set;)V

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.optional.depend.Depend$$ExternalSyntheticLambda9 (org.apache.tools.ant.taskdefs.optional.depend.Depend$$ExternalSyntheticLambda9)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda9;->f$0:Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend$$ExternalSyntheticLambda9;->f$0:Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;

    check-cast p1, Ljava/io/File;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/taskdefs/optional/depend/Depend;->lambda$determineOutOfDateClasses$7$org-apache-tools-ant-taskdefs-optional-depend-Depend(Ljava/io/File;)V

    return-void
.end method
