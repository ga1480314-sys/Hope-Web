###### Class org.apache.tools.ant.taskdefs.Available (org.apache.tools.ant.taskdefs.Available)
.class public Lorg/apache/tools/ant/taskdefs/Available;
.super Lorg/apache/tools/ant/Task;
.source "Available.java"

# interfaces
.implements Lorg/apache/tools/ant/taskdefs/condition/Condition;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/taskdefs/Available$FileDir;
    }
.end annotation


# static fields
.field private static final FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;


# instance fields
.field private classname:Ljava/lang/String;

.field private classpath:Lorg/apache/tools/ant/types/Path;

.field private file:Ljava/io/File;

.field private filename:Ljava/lang/String;

.field private filepath:Lorg/apache/tools/ant/types/Path;

.field private ignoreSystemclasses:Z

.field private isTask:Z

.field private loader:Lorg/apache/tools/ant/AntClassLoader;

.field private property:Ljava/lang/String;

.field private resource:Ljava/lang/String;

.field private searchParents:Z

.field private type:Lorg/apache/tools/ant/taskdefs/Available$FileDir;

.field private value:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 44
    invoke-static {}, Lorg/apache/tools/ant/util/FileUtils;->getFileUtils()Lorg/apache/tools/ant/util/FileUtils;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/taskdefs/Available;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 43
    invoke-direct {p0}, Lorg/apache/tools/ant/Task;-><init>()V

    const-string v0, "true"

    .line 55
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Available;->value:Ljava/lang/Object;

    const/4 v0, 0x0

    .line 56
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Available;->isTask:Z

    .line 57
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Available;->ignoreSystemclasses:Z

    .line 58
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Available;->searchParents:Z

    return-void
.end method

.method private checkClass(Ljava/lang/String;)Z
    .registers 7

    const/4 v0, 0x4

    const/4 v1, 0x0

    .line 450
    :try_start_2
    iget-boolean v2, p0, Lorg/apache/tools/ant/taskdefs/Available;->ignoreSystemclasses:Z

    const/4 v3, 0x1

    if-eqz v2, :cond_22

    .line 451
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Available;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v2

    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/Available;->classpath:Lorg/apache/tools/ant/types/Path;

    invoke-virtual {v2, v4}, Lorg/apache/tools/ant/Project;->createClassLoader(Lorg/apache/tools/ant/types/Path;)Lorg/apache/tools/ant/AntClassLoader;

    move-result-object v2

    iput-object v2, p0, Lorg/apache/tools/ant/taskdefs/Available;->loader:Lorg/apache/tools/ant/AntClassLoader;

    .line 452
    invoke-virtual {v2, v1}, Lorg/apache/tools/ant/AntClassLoader;->setParentFirst(Z)V

    .line 453
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Available;->loader:Lorg/apache/tools/ant/AntClassLoader;

    invoke-virtual {v2}, Lorg/apache/tools/ant/AntClassLoader;->addJavaLibraries()V
    :try_end_1b
    .catch Ljava/lang/ClassNotFoundException; {:try_start_2 .. :try_end_1b} :catch_64
    .catch Ljava/lang/NoClassDefFoundError; {:try_start_2 .. :try_end_1b} :catch_3c

    .line 455
    :try_start_1b
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Available;->loader:Lorg/apache/tools/ant/AntClassLoader;

    invoke-virtual {v2, p1}, Lorg/apache/tools/ant/AntClassLoader;->findClass(Ljava/lang/String;)Ljava/lang/Class;
    :try_end_20
    .catch Ljava/lang/SecurityException; {:try_start_1b .. :try_end_20} :catch_21
    .catch Ljava/lang/ClassNotFoundException; {:try_start_1b .. :try_end_20} :catch_64
    .catch Ljava/lang/NoClassDefFoundError; {:try_start_1b .. :try_end_20} :catch_3c

    goto :goto_3b

    :catch_21
    return v3

    .line 462
    :cond_22
    :try_start_22
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Available;->loader:Lorg/apache/tools/ant/AntClassLoader;

    if-eqz v2, :cond_2a

    .line 463
    invoke-virtual {v2, p1}, Lorg/apache/tools/ant/AntClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    goto :goto_3b

    .line 465
    :cond_2a
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    if-eqz v2, :cond_38

    .line 469
    invoke-static {p1, v3, v2}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    goto :goto_3b

    .line 471
    :cond_38
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    :try_end_3b
    .catch Ljava/lang/ClassNotFoundException; {:try_start_22 .. :try_end_3b} :catch_64
    .catch Ljava/lang/NoClassDefFoundError; {:try_start_22 .. :try_end_3b} :catch_3c

    :goto_3b
    return v3

    :catch_3c
    move-exception v2

    .line 480
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Could not load dependent class \""

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/NoClassDefFoundError;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\" for class \""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, "\""

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, v0}, Lorg/apache/tools/ant/taskdefs/Available;->log(Ljava/lang/String;I)V

    return v1

    .line 476
    :catch_64
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "class \""

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, "\" was not found"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, v0}, Lorg/apache/tools/ant/taskdefs/Available;->log(Ljava/lang/String;I)V

    return v1
.end method

.method private checkFile()Z
    .registers 13

    .line 334
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Available;->filepath:Lorg/apache/tools/ant/types/Path;

    if-nez v0, :cond_d

    .line 335
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Available;->file:Ljava/io/File;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Available;->filename:Ljava/lang/String;

    invoke-direct {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/Available;->checkFile(Ljava/io/File;Ljava/lang/String;)Z

    move-result v0

    return v0

    .line 337
    :cond_d
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Path;->list()[Ljava/lang/String;

    move-result-object v0

    .line 338
    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_14
    if-ge v3, v1, :cond_155

    aget-object v4, v0, v3

    .line 339
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Searching "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x3

    invoke-virtual {p0, v5, v6}, Lorg/apache/tools/ant/taskdefs/Available;->log(Ljava/lang/String;I)V

    .line 340
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 344
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v7

    const-string v8, "Found directory: "

    const-string v9, "Found: "

    const/4 v10, 0x1

    if-eqz v7, :cond_a3

    iget-object v7, p0, Lorg/apache/tools/ant/taskdefs/Available;->filename:Ljava/lang/String;

    .line 345
    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4f

    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/Available;->filename:Ljava/lang/String;

    .line 346
    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_a3

    .line 347
    :cond_4f
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Available;->type:Lorg/apache/tools/ant/taskdefs/Available$FileDir;

    if-nez v0, :cond_64

    .line 348
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, v6}, Lorg/apache/tools/ant/taskdefs/Available;->log(Ljava/lang/String;I)V

    return v10

    .line 351
    :cond_64
    invoke-virtual {v0}, Lorg/apache/tools/ant/taskdefs/Available$FileDir;->isDir()Z

    move-result v0

    if-eqz v0, :cond_81

    .line 352
    invoke-virtual {v5}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_81

    .line 353
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, v6}, Lorg/apache/tools/ant/taskdefs/Available;->log(Ljava/lang/String;I)V

    return v10

    .line 356
    :cond_81
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Available;->type:Lorg/apache/tools/ant/taskdefs/Available$FileDir;

    invoke-virtual {v0}, Lorg/apache/tools/ant/taskdefs/Available$FileDir;->isFile()Z

    move-result v0

    if-eqz v0, :cond_a2

    .line 357
    invoke-virtual {v5}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_a2

    .line 358
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Found file: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, v6}, Lorg/apache/tools/ant/taskdefs/Available;->log(Ljava/lang/String;I)V

    return v10

    :cond_a2
    return v2

    .line 364
    :cond_a3
    invoke-virtual {v5}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v4

    if-eqz v4, :cond_e8

    .line 366
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v7

    if-eqz v7, :cond_e8

    iget-object v7, p0, Lorg/apache/tools/ant/taskdefs/Available;->filename:Ljava/lang/String;

    .line 367
    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v7, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_e8

    .line 368
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Available;->type:Lorg/apache/tools/ant/taskdefs/Available$FileDir;

    if-nez v0, :cond_d0

    .line 369
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, v6}, Lorg/apache/tools/ant/taskdefs/Available;->log(Ljava/lang/String;I)V

    return v10

    .line 372
    :cond_d0
    invoke-virtual {v0}, Lorg/apache/tools/ant/taskdefs/Available$FileDir;->isDir()Z

    move-result v0

    if-eqz v0, :cond_e7

    .line 373
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, v6}, Lorg/apache/tools/ant/taskdefs/Available;->log(Ljava/lang/String;I)V

    return v10

    :cond_e7
    return v2

    .line 380
    :cond_e8
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v6

    const-string v7, " in "

    if-eqz v6, :cond_11b

    invoke-virtual {v5}, Ljava/io/File;->isDirectory()Z

    move-result v6

    if-eqz v6, :cond_11b

    .line 381
    new-instance v6, Ljava/io/File;

    iget-object v8, p0, Lorg/apache/tools/ant/taskdefs/Available;->filename:Ljava/lang/String;

    invoke-direct {v6, v5, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v9, p0, Lorg/apache/tools/ant/taskdefs/Available;->filename:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v6, v5}, Lorg/apache/tools/ant/taskdefs/Available;->checkFile(Ljava/io/File;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_11b

    return v10

    .line 388
    :cond_11b
    :goto_11b
    iget-boolean v5, p0, Lorg/apache/tools/ant/taskdefs/Available;->searchParents:Z

    if-eqz v5, :cond_151

    if-eqz v4, :cond_151

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_151

    .line 389
    new-instance v5, Ljava/io/File;

    iget-object v6, p0, Lorg/apache/tools/ant/taskdefs/Available;->filename:Ljava/lang/String;

    invoke-direct {v5, v4, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, p0, Lorg/apache/tools/ant/taskdefs/Available;->filename:Ljava/lang/String;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v5, v6}, Lorg/apache/tools/ant/taskdefs/Available;->checkFile(Ljava/io/File;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_14c

    return v10

    .line 393
    :cond_14c
    invoke-virtual {v4}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v4

    goto :goto_11b

    :cond_151
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_14

    :cond_155
    return v2
.end method

.method private checkFile(Ljava/io/File;Ljava/lang/String;)Z
    .registers 6

    .line 403
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Available;->type:Lorg/apache/tools/ant/taskdefs/Available$FileDir;

    const/4 v1, 0x3

    if-eqz v0, :cond_4d

    .line 404
    invoke-virtual {v0}, Lorg/apache/tools/ant/taskdefs/Available$FileDir;->isDir()Z

    move-result v0

    if-eqz v0, :cond_28

    .line 405
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_23

    .line 406
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Found directory: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2, v1}, Lorg/apache/tools/ant/taskdefs/Available;->log(Ljava/lang/String;I)V

    .line 408
    :cond_23
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result p1

    return p1

    .line 410
    :cond_28
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Available;->type:Lorg/apache/tools/ant/taskdefs/Available$FileDir;

    invoke-virtual {v0}, Lorg/apache/tools/ant/taskdefs/Available$FileDir;->isFile()Z

    move-result v0

    if-eqz v0, :cond_4d

    .line 411
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_48

    .line 412
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Found file: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2, v1}, Lorg/apache/tools/ant/taskdefs/Available;->log(Ljava/lang/String;I)V

    .line 414
    :cond_48
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result p1

    return p1

    .line 417
    :cond_4d
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_65

    .line 418
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Found: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2, v1}, Lorg/apache/tools/ant/taskdefs/Available;->log(Ljava/lang/String;I)V

    .line 420
    :cond_65
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p1

    return p1
.end method

.method private checkResource(Ljava/lang/String;)Z
    .registers 3

    .line 429
    :try_start_0
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Available;->loader:Lorg/apache/tools/ant/AntClassLoader;

    if-eqz v0, :cond_9

    .line 430
    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/AntClassLoader;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    goto :goto_1c

    .line 432
    :cond_9
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    if-eqz v0, :cond_18

    .line 434
    invoke-virtual {v0, p1}, Ljava/lang/ClassLoader;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    goto :goto_1c

    .line 436
    :cond_18
    invoke-static {p1}, Ljava/lang/ClassLoader;->getSystemResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_1c
    .catchall {:try_start_0 .. :try_end_1c} :catchall_25

    :goto_1c
    if-eqz p1, :cond_20

    const/4 v0, 0x1

    goto :goto_21

    :cond_20
    const/4 v0, 0x0

    .line 441
    :goto_21
    invoke-static {p1}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/InputStream;)V

    return v0

    :catchall_25
    move-exception p1

    const/4 v0, 0x0

    invoke-static {v0}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/InputStream;)V

    .line 442
    throw p1
.end method


# virtual methods
.method public createClasspath()Lorg/apache/tools/ant/types/Path;
    .registers 3

    .line 87
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Available;->classpath:Lorg/apache/tools/ant/types/Path;

    if-nez v0, :cond_f

    .line 88
    new-instance v0, Lorg/apache/tools/ant/types/Path;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Available;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/types/Path;-><init>(Lorg/apache/tools/ant/Project;)V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Available;->classpath:Lorg/apache/tools/ant/types/Path;

    .line 90
    :cond_f
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Available;->classpath:Lorg/apache/tools/ant/types/Path;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Path;->createPath()Lorg/apache/tools/ant/types/Path;

    move-result-object v0

    return-object v0
.end method

.method public createFilepath()Lorg/apache/tools/ant/types/Path;
    .registers 3

    .line 119
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Available;->filepath:Lorg/apache/tools/ant/types/Path;

    if-nez v0, :cond_f

    .line 120
    new-instance v0, Lorg/apache/tools/ant/types/Path;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Available;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/types/Path;-><init>(Lorg/apache/tools/ant/Project;)V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Available;->filepath:Lorg/apache/tools/ant/types/Path;

    .line 122
    :cond_f
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Available;->filepath:Lorg/apache/tools/ant/types/Path;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Path;->createPath()Lorg/apache/tools/ant/types/Path;

    move-result-object v0

    return-object v0
.end method

.method public eval()Z
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    const-string v0, "Unable to load resource "

    const-string v1, "Unable to load class "

    const-string v2, " to set property "

    const/4 v3, 0x0

    .line 264
    :try_start_7
    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/Available;->classname:Ljava/lang/String;

    if-nez v4, :cond_20

    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/Available;->file:Ljava/io/File;

    if-nez v4, :cond_20

    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/Available;->resource:Ljava/lang/String;

    if-eqz v4, :cond_14

    goto :goto_20

    .line 265
    :cond_14
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "At least one of (classname|file|resource) is required"

    .line 267
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Available;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v0

    .line 269
    :cond_20
    :goto_20
    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/Available;->type:Lorg/apache/tools/ant/taskdefs/Available$FileDir;

    if-eqz v4, :cond_35

    .line 270
    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/Available;->file:Ljava/io/File;

    if-eqz v4, :cond_29

    goto :goto_35

    .line 271
    :cond_29
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "The type attribute is only valid when specifying the file attribute."

    .line 273
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Available;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v0

    .line 276
    :cond_35
    :goto_35
    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/Available;->classpath:Lorg/apache/tools/ant/types/Path;

    if-eqz v4, :cond_4c

    .line 277
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Available;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/apache/tools/ant/types/Path;->setProject(Lorg/apache/tools/ant/Project;)V

    .line 278
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Available;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v4

    iget-object v5, p0, Lorg/apache/tools/ant/taskdefs/Available;->classpath:Lorg/apache/tools/ant/types/Path;

    invoke-virtual {v4, v5}, Lorg/apache/tools/ant/Project;->createClassLoader(Lorg/apache/tools/ant/types/Path;)Lorg/apache/tools/ant/AntClassLoader;

    move-result-object v4

    iput-object v4, p0, Lorg/apache/tools/ant/taskdefs/Available;->loader:Lorg/apache/tools/ant/AntClassLoader;

    :cond_4c
    const-string v4, ""

    .line 281
    iget-boolean v5, p0, Lorg/apache/tools/ant/taskdefs/Available;->isTask:Z

    if-eqz v5, :cond_62

    .line 282
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Available;->property:Ljava/lang/String;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_67

    :cond_62
    const-string v2, "available"

    .line 284
    invoke-virtual {p0, v2}, Lorg/apache/tools/ant/taskdefs/Available;->setTaskName(Ljava/lang/String;)V

    .line 286
    :goto_67
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Available;->classname:Ljava/lang/String;

    const/4 v5, 0x0

    const/4 v6, 0x3

    if-eqz v2, :cond_9a

    invoke-direct {p0, v2}, Lorg/apache/tools/ant/taskdefs/Available;->checkClass(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_9a

    .line 287
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Available;->classname:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, v6}, Lorg/apache/tools/ant/taskdefs/Available;->log(Ljava/lang/String;I)V
    :try_end_89
    .catchall {:try_start_7 .. :try_end_89} :catchall_11c

    .line 306
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Available;->loader:Lorg/apache/tools/ant/AntClassLoader;

    if-eqz v0, :cond_92

    .line 307
    invoke-virtual {v0}, Lorg/apache/tools/ant/AntClassLoader;->cleanup()V

    .line 308
    iput-object v3, p0, Lorg/apache/tools/ant/taskdefs/Available;->loader:Lorg/apache/tools/ant/AntClassLoader;

    .line 310
    :cond_92
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Available;->isTask:Z

    if-nez v0, :cond_99

    .line 311
    invoke-virtual {p0, v3}, Lorg/apache/tools/ant/taskdefs/Available;->setTaskName(Ljava/lang/String;)V

    :cond_99
    return v5

    .line 291
    :cond_9a
    :try_start_9a
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Available;->file:Ljava/io/File;

    if-eqz v1, :cond_d9

    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Available;->checkFile()Z

    move-result v1

    if-nez v1, :cond_d9

    .line 292
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unable to find "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 293
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Available;->type:Lorg/apache/tools/ant/taskdefs/Available$FileDir;

    if-eqz v1, :cond_b8

    .line 294
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0x20

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 296
    :cond_b8
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Available;->filename:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 297
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, v6}, Lorg/apache/tools/ant/taskdefs/Available;->log(Ljava/lang/String;I)V
    :try_end_c8
    .catchall {:try_start_9a .. :try_end_c8} :catchall_11c

    .line 306
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Available;->loader:Lorg/apache/tools/ant/AntClassLoader;

    if-eqz v0, :cond_d1

    .line 307
    invoke-virtual {v0}, Lorg/apache/tools/ant/AntClassLoader;->cleanup()V

    .line 308
    iput-object v3, p0, Lorg/apache/tools/ant/taskdefs/Available;->loader:Lorg/apache/tools/ant/AntClassLoader;

    .line 310
    :cond_d1
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Available;->isTask:Z

    if-nez v0, :cond_d8

    .line 311
    invoke-virtual {p0, v3}, Lorg/apache/tools/ant/taskdefs/Available;->setTaskName(Ljava/lang/String;)V

    :cond_d8
    return v5

    .line 300
    :cond_d9
    :try_start_d9
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Available;->resource:Ljava/lang/String;

    if-eqz v1, :cond_10a

    invoke-direct {p0, v1}, Lorg/apache/tools/ant/taskdefs/Available;->checkResource(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_10a

    .line 301
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Available;->resource:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, v6}, Lorg/apache/tools/ant/taskdefs/Available;->log(Ljava/lang/String;I)V
    :try_end_f9
    .catchall {:try_start_d9 .. :try_end_f9} :catchall_11c

    .line 306
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Available;->loader:Lorg/apache/tools/ant/AntClassLoader;

    if-eqz v0, :cond_102

    .line 307
    invoke-virtual {v0}, Lorg/apache/tools/ant/AntClassLoader;->cleanup()V

    .line 308
    iput-object v3, p0, Lorg/apache/tools/ant/taskdefs/Available;->loader:Lorg/apache/tools/ant/AntClassLoader;

    .line 310
    :cond_102
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Available;->isTask:Z

    if-nez v0, :cond_109

    .line 311
    invoke-virtual {p0, v3}, Lorg/apache/tools/ant/taskdefs/Available;->setTaskName(Ljava/lang/String;)V

    :cond_109
    return v5

    .line 306
    :cond_10a
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Available;->loader:Lorg/apache/tools/ant/AntClassLoader;

    if-eqz v0, :cond_113

    .line 307
    invoke-virtual {v0}, Lorg/apache/tools/ant/AntClassLoader;->cleanup()V

    .line 308
    iput-object v3, p0, Lorg/apache/tools/ant/taskdefs/Available;->loader:Lorg/apache/tools/ant/AntClassLoader;

    .line 310
    :cond_113
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Available;->isTask:Z

    if-nez v0, :cond_11a

    .line 311
    invoke-virtual {p0, v3}, Lorg/apache/tools/ant/taskdefs/Available;->setTaskName(Ljava/lang/String;)V

    :cond_11a
    const/4 v0, 0x1

    return v0

    :catchall_11c
    move-exception v0

    .line 306
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Available;->loader:Lorg/apache/tools/ant/AntClassLoader;

    if-eqz v1, :cond_126

    .line 307
    invoke-virtual {v1}, Lorg/apache/tools/ant/AntClassLoader;->cleanup()V

    .line 308
    iput-object v3, p0, Lorg/apache/tools/ant/taskdefs/Available;->loader:Lorg/apache/tools/ant/AntClassLoader;

    .line 310
    :cond_126
    iget-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/Available;->isTask:Z

    if-nez v1, :cond_12d

    .line 311
    invoke-virtual {p0, v3}, Lorg/apache/tools/ant/taskdefs/Available;->setTaskName(Ljava/lang/String;)V

    .line 313
    :cond_12d
    throw v0
.end method

.method public execute()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 231
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Available;->property:Ljava/lang/String;

    if-eqz v0, :cond_3f

    const/4 v0, 0x1

    .line 236
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Available;->isTask:Z

    const/4 v1, 0x0

    .line 238
    :try_start_8
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Available;->eval()Z

    move-result v2

    if-eqz v2, :cond_38

    .line 239
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Available;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v2

    invoke-static {v2}, Lorg/apache/tools/ant/PropertyHelper;->getPropertyHelper(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/PropertyHelper;

    move-result-object v2

    .line 240
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/Available;->property:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lorg/apache/tools/ant/PropertyHelper;->getProperty(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_31

    .line 241
    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/Available;->value:Ljava/lang/Object;

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_31

    const-string v3, "DEPRECATED - <available> used to override an existing property.%n  Build file should not reuse the same property name for different values."

    new-array v4, v1, [Ljava/lang/Object;

    .line 242
    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3, v0}, Lorg/apache/tools/ant/taskdefs/Available;->log(Ljava/lang/String;I)V

    .line 248
    :cond_31
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/Available;->property:Ljava/lang/String;

    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/Available;->value:Ljava/lang/Object;

    invoke-virtual {v2, v3, v4, v0}, Lorg/apache/tools/ant/PropertyHelper;->setProperty(Ljava/lang/String;Ljava/lang/Object;Z)Z
    :try_end_38
    .catchall {:try_start_8 .. :try_end_38} :catchall_3b

    .line 251
    :cond_38
    iput-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/Available;->isTask:Z

    return-void

    :catchall_3b
    move-exception v0

    iput-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/Available;->isTask:Z

    .line 252
    throw v0

    .line 232
    :cond_3f
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "property attribute is required"

    .line 233
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Available;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v0
.end method

.method public setClassname(Ljava/lang/String;)V
    .registers 3

    .line 162
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_8

    .line 163
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Available;->classname:Ljava/lang/String;

    :cond_8
    return-void
.end method

.method public setClasspath(Lorg/apache/tools/ant/types/Path;)V
    .registers 3

    .line 78
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Available;->createClasspath()Lorg/apache/tools/ant/types/Path;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/Path;->append(Lorg/apache/tools/ant/types/Path;)V

    return-void
.end method

.method public setClasspathRef(Lorg/apache/tools/ant/types/Reference;)V
    .registers 3

    .line 100
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Available;->createClasspath()Lorg/apache/tools/ant/types/Path;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/Path;->setRefid(Lorg/apache/tools/ant/types/Reference;)V

    return-void
.end method

.method public setFile(Ljava/io/File;)V
    .registers 4

    .line 174
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Available;->file:Ljava/io/File;

    .line 175
    sget-object v0, Lorg/apache/tools/ant/taskdefs/Available;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Available;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-virtual {v1}, Lorg/apache/tools/ant/Project;->getBaseDir()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lorg/apache/tools/ant/util/FileUtils;->removeLeadingPath(Ljava/io/File;Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Available;->filename:Ljava/lang/String;

    return-void
.end method

.method public setFilepath(Lorg/apache/tools/ant/types/Path;)V
    .registers 3

    .line 109
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Available;->createFilepath()Lorg/apache/tools/ant/types/Path;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/Path;->append(Lorg/apache/tools/ant/types/Path;)V

    return-void
.end method

.method public setIgnoresystemclasses(Z)V
    .registers 2

    .line 221
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Available;->ignoreSystemclasses:Z

    return-void
.end method

.method public setProperty(Ljava/lang/String;)V
    .registers 2

    .line 132
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Available;->property:Ljava/lang/String;

    return-void
.end method

.method public setResource(Ljava/lang/String;)V
    .registers 2

    .line 184
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Available;->resource:Ljava/lang/String;

    return-void
.end method

.method public setSearchParents(Z)V
    .registers 2

    .line 69
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Available;->searchParents:Z

    return-void
.end method

.method public setType(Ljava/lang/String;)V
    .registers 4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const-string v0, "DEPRECATED - The setType(String) method has been deprecated. Use setType(Available.FileDir) instead."

    const/4 v1, 0x1

    .line 197
    invoke-virtual {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/Available;->log(Ljava/lang/String;I)V

    .line 199
    new-instance v0, Lorg/apache/tools/ant/taskdefs/Available$FileDir;

    invoke-direct {v0}, Lorg/apache/tools/ant/taskdefs/Available$FileDir;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Available;->type:Lorg/apache/tools/ant/taskdefs/Available$FileDir;

    .line 200
    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/taskdefs/Available$FileDir;->setValue(Ljava/lang/String;)V

    return-void
.end method

.method public setType(Lorg/apache/tools/ant/taskdefs/Available$FileDir;)V
    .registers 2

    .line 211
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Available;->type:Lorg/apache/tools/ant/taskdefs/Available$FileDir;

    return-void
.end method

.method public setValue(Ljava/lang/Object;)V
    .registers 2

    .line 142
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Available;->value:Ljava/lang/Object;

    return-void
.end method

.method public setValue(Ljava/lang/String;)V
    .registers 2

    .line 152
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/taskdefs/Available;->setValue(Ljava/lang/Object;)V

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.Available.FileDir (org.apache.tools.ant.taskdefs.Available$FileDir)
.class public Lorg/apache/tools/ant/taskdefs/Available$FileDir;
.super Lorg/apache/tools/ant/types/EnumeratedAttribute;
.source "Available.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/Available;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "FileDir"
.end annotation


# static fields
.field private static final VALUES:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const-string v0, "file"

    const-string v1, "dir"

    .line 493
    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/taskdefs/Available$FileDir;->VALUES:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 491
    invoke-direct {p0}, Lorg/apache/tools/ant/types/EnumeratedAttribute;-><init>()V

    return-void
.end method


# virtual methods
.method public getValues()[Ljava/lang/String;
    .registers 2

    .line 501
    sget-object v0, Lorg/apache/tools/ant/taskdefs/Available$FileDir;->VALUES:[Ljava/lang/String;

    return-object v0
.end method

.method public isDir()Z
    .registers 3

    const-string v0, "dir"

    .line 510
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Available$FileDir;->getValue()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public isFile()Z
    .registers 3

    const-string v0, "file"

    .line 519
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Available$FileDir;->getValue()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method
