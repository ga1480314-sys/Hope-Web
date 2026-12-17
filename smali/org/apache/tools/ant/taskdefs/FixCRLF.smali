###### Class org.apache.tools.ant.taskdefs.FixCRLF (org.apache.tools.ant.taskdefs.FixCRLF)
.class public Lorg/apache/tools/ant/taskdefs/FixCRLF;
.super Lorg/apache/tools/ant/taskdefs/MatchingTask;
.source "FixCRLF.java"

# interfaces
.implements Lorg/apache/tools/ant/filters/ChainableReader;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/taskdefs/FixCRLF$CrLf;,
        Lorg/apache/tools/ant/taskdefs/FixCRLF$AddAsisRemove;,
        Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner;
    }
.end annotation


# static fields
.field public static final ERROR_FILE_AND_SRCDIR:Ljava/lang/String; = "<fixcrlf> error: srcdir and file are mutually exclusive"

.field private static final FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

.field private static final FIXCRLF_ERROR:Ljava/lang/String; = "<fixcrlf> error: "


# instance fields
.field private destDir:Ljava/io/File;

.field private encoding:Ljava/lang/String;

.field private fcv:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector<",
            "Lorg/apache/tools/ant/types/FilterChain;",
            ">;"
        }
    .end annotation
.end field

.field private file:Ljava/io/File;

.field private filter:Lorg/apache/tools/ant/filters/FixCrLfFilter;

.field private outputEncoding:Ljava/lang/String;

.field private preserveLastModified:Z

.field private srcDir:Ljava/io/File;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 92
    invoke-static {}, Lorg/apache/tools/ant/util/FileUtils;->getFileUtils()Lorg/apache/tools/ant/util/FileUtils;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/taskdefs/FixCRLF;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .line 85
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/MatchingTask;-><init>()V

    const/4 v0, 0x0

    .line 94
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF;->preserveLastModified:Z

    const/4 v0, 0x0

    .line 96
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF;->destDir:Ljava/io/File;

    .line 98
    new-instance v1, Lorg/apache/tools/ant/filters/FixCrLfFilter;

    invoke-direct {v1}, Lorg/apache/tools/ant/filters/FixCrLfFilter;-><init>()V

    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF;->filter:Lorg/apache/tools/ant/filters/FixCrLfFilter;

    .line 99
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF;->fcv:Ljava/util/Vector;

    .line 104
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF;->encoding:Ljava/lang/String;

    .line 109
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF;->outputEncoding:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lorg/apache/tools/ant/taskdefs/FixCRLF;)Lorg/apache/tools/ant/filters/FixCrLfFilter;
    .registers 1

    .line 85
    iget-object p0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF;->filter:Lorg/apache/tools/ant/filters/FixCrLfFilter;

    return-object p0
.end method

.method static synthetic access$100(Lorg/apache/tools/ant/taskdefs/FixCRLF;)Ljava/lang/String;
    .registers 1

    .line 85
    iget-object p0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF;->encoding:Ljava/lang/String;

    return-object p0
.end method

.method private processFile(Ljava/lang/String;)V
    .registers 30
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const-string v2, "preserved lastModified for "

    const-string v3, "destFile "

    const-string v4, "error running fixcrlf on file "

    .line 347
    new-instance v15, Ljava/io/File;

    iget-object v5, v1, Lorg/apache/tools/ant/taskdefs/FixCRLF;->srcDir:Ljava/io/File;

    invoke-direct {v15, v5, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 348
    invoke-virtual {v15}, Ljava/io/File;->lastModified()J

    move-result-wide v13

    .line 349
    iget-object v5, v1, Lorg/apache/tools/ant/taskdefs/FixCRLF;->destDir:Ljava/io/File;

    if-nez v5, :cond_1b

    iget-object v5, v1, Lorg/apache/tools/ant/taskdefs/FixCRLF;->srcDir:Ljava/io/File;

    :cond_1b
    move-object v12, v5

    .line 351
    iget-object v5, v1, Lorg/apache/tools/ant/taskdefs/FixCRLF;->fcv:Ljava/util/Vector;

    const/4 v11, 0x1

    if-nez v5, :cond_35

    .line 352
    new-instance v5, Lorg/apache/tools/ant/types/FilterChain;

    invoke-direct {v5}, Lorg/apache/tools/ant/types/FilterChain;-><init>()V

    .line 353
    iget-object v6, v1, Lorg/apache/tools/ant/taskdefs/FixCRLF;->filter:Lorg/apache/tools/ant/filters/FixCrLfFilter;

    invoke-virtual {v5, v6}, Lorg/apache/tools/ant/types/FilterChain;->add(Lorg/apache/tools/ant/filters/ChainableReader;)V

    .line 354
    new-instance v6, Ljava/util/Vector;

    invoke-direct {v6, v11}, Ljava/util/Vector;-><init>(I)V

    iput-object v6, v1, Lorg/apache/tools/ant/taskdefs/FixCRLF;->fcv:Ljava/util/Vector;

    .line 355
    invoke-virtual {v6, v5}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 357
    :cond_35
    sget-object v10, Lorg/apache/tools/ant/taskdefs/FixCRLF;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    invoke-virtual/range {p0 .. p0}, Lorg/apache/tools/ant/taskdefs/FixCRLF;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v17

    const-string v18, "fixcrlf"

    const-string v19, ""

    const/16 v20, 0x0

    const/16 v21, 0x1

    const/16 v22, 0x1

    move-object/from16 v16, v10

    invoke-virtual/range {v16 .. v22}, Lorg/apache/tools/ant/util/FileUtils;->createTempFile(Lorg/apache/tools/ant/Project;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;ZZ)Ljava/io/File;

    move-result-object v9

    const/4 v8, 0x0

    .line 359
    :try_start_4c
    iget-object v7, v1, Lorg/apache/tools/ant/taskdefs/FixCRLF;->fcv:Ljava/util/Vector;

    const/16 v16, 0x1

    const/16 v17, 0x0

    iget-object v6, v1, Lorg/apache/tools/ant/taskdefs/FixCRLF;->encoding:Ljava/lang/String;

    .line 360
    iget-object v5, v1, Lorg/apache/tools/ant/taskdefs/FixCRLF;->outputEncoding:Ljava/lang/String;

    if-nez v5, :cond_5b

    move-object/from16 v18, v6

    goto :goto_5d

    :cond_5b
    move-object/from16 v18, v5

    .line 361
    :goto_5d
    invoke-virtual/range {p0 .. p0}, Lorg/apache/tools/ant/taskdefs/FixCRLF;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v19
    :try_end_61
    .catch Ljava/io/IOException; {:try_start_4c .. :try_end_61} :catch_10b
    .catchall {:try_start_4c .. :try_end_61} :catchall_108

    move-object v5, v10

    move-object/from16 v20, v6

    move-object v6, v15

    move-object/from16 v21, v7

    move-object v7, v9

    move-object/from16 v23, v9

    move-object/from16 v9, v21

    move-object/from16 v24, v10

    move/from16 v10, v16

    move/from16 v11, v17

    move-object/from16 v25, v12

    move-object/from16 v12, v20

    move-wide/from16 v26, v13

    move-object/from16 v13, v18

    move-object/from16 v14, v19

    .line 359
    :try_start_7c
    invoke-virtual/range {v5 .. v14}, Lorg/apache/tools/ant/util/FileUtils;->copyFile(Ljava/io/File;Ljava/io/File;Lorg/apache/tools/ant/types/FilterSetCollection;Ljava/util/Vector;ZZLjava/lang/String;Ljava/lang/String;Lorg/apache/tools/ant/Project;)V

    .line 363
    new-instance v5, Ljava/io/File;

    move-object/from16 v6, v25

    invoke-direct {v5, v6, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 366
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v6, 0x4

    if-eqz v0, :cond_cd

    .line 368
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " exists"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0, v6}, Lorg/apache/tools/ant/taskdefs/FixCRLF;->log(Ljava/lang/String;I)V
    :try_end_a3
    .catch Ljava/io/IOException; {:try_start_7c .. :try_end_a3} :catch_104
    .catchall {:try_start_7c .. :try_end_a3} :catchall_100

    move-object/from16 v3, v23

    move-object/from16 v0, v24

    .line 369
    :try_start_a7
    invoke-virtual {v0, v5, v3}, Lorg/apache/tools/ant/util/FileUtils;->contentEquals(Ljava/io/File;Ljava/io/File;)Z

    move-result v7

    if-nez v7, :cond_af

    const/4 v11, 0x1

    goto :goto_b1

    :cond_af
    const/4 v7, 0x0

    move v11, v7

    .line 370
    :goto_b1
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    if-eqz v11, :cond_bf

    const-string v8, " is being written"

    goto :goto_c1

    :cond_bf
    const-string v8, " is not written, as the contents are identical"

    .line 371
    :goto_c1
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 370
    invoke-virtual {v1, v7, v6}, Lorg/apache/tools/ant/taskdefs/FixCRLF;->log(Ljava/lang/String;I)V

    goto :goto_d2

    :cond_cd
    move-object/from16 v3, v23

    move-object/from16 v0, v24

    const/4 v11, 0x1

    :goto_d2
    if-eqz v11, :cond_f4

    const/4 v7, 0x1

    .line 375
    invoke-virtual {v0, v3, v5, v7}, Lorg/apache/tools/ant/util/FileUtils;->rename(Ljava/io/File;Ljava/io/File;Z)V

    .line 376
    iget-boolean v7, v1, Lorg/apache/tools/ant/taskdefs/FixCRLF;->preserveLastModified:Z

    if-eqz v7, :cond_f4

    .line 377
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v6}, Lorg/apache/tools/ant/taskdefs/FixCRLF;->log(Ljava/lang/String;I)V

    move-wide/from16 v6, v26

    .line 379
    invoke-virtual {v0, v5, v6, v7}, Lorg/apache/tools/ant/util/FileUtils;->setFileLastModified(Ljava/io/File;J)V
    :try_end_f1
    .catch Ljava/io/IOException; {:try_start_a7 .. :try_end_f1} :catch_f2
    .catchall {:try_start_a7 .. :try_end_f1} :catchall_120

    goto :goto_f4

    :catch_f2
    move-exception v0

    goto :goto_10d

    :cond_f4
    :goto_f4
    if-eqz v3, :cond_ff

    .line 385
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_ff

    .line 386
    invoke-virtual {v0, v3}, Lorg/apache/tools/ant/util/FileUtils;->tryHardToDelete(Ljava/io/File;)Z

    :cond_ff
    return-void

    :catchall_100
    move-exception v0

    move-object/from16 v3, v23

    goto :goto_121

    :catch_104
    move-exception v0

    move-object/from16 v3, v23

    goto :goto_10d

    :catchall_108
    move-exception v0

    move-object v3, v9

    goto :goto_121

    :catch_10b
    move-exception v0

    move-object v3, v9

    .line 383
    :goto_10d
    :try_start_10d
    new-instance v2, Lorg/apache/tools/ant/BuildException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v4, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2
    :try_end_120
    .catchall {:try_start_10d .. :try_end_120} :catchall_120

    :catchall_120
    move-exception v0

    :goto_121
    if-eqz v3, :cond_12e

    .line 385
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_12e

    .line 386
    sget-object v2, Lorg/apache/tools/ant/taskdefs/FixCRLF;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    invoke-virtual {v2, v3}, Lorg/apache/tools/ant/util/FileUtils;->tryHardToDelete(Ljava/io/File;)Z

    .line 388
    :cond_12e
    throw v0
.end method

.method private validate()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 312
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF;->file:Ljava/io/File;

    if-eqz v0, :cond_20

    .line 313
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF;->srcDir:Ljava/io/File;

    if-nez v0, :cond_18

    .line 317
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF;->fileset:Lorg/apache/tools/ant/types/FileSet;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF;->file:Ljava/io/File;

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/FileSet;->setFile(Ljava/io/File;)V

    .line 319
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF;->file:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF;->srcDir:Ljava/io/File;

    goto :goto_20

    .line 314
    :cond_18
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "<fixcrlf> error: srcdir and file are mutually exclusive"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 321
    :cond_20
    :goto_20
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF;->srcDir:Ljava/io/File;

    if-eqz v0, :cond_80

    .line 325
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_72

    .line 329
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF;->srcDir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_64

    .line 333
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF;->destDir:Ljava/io/File;

    if-eqz v0, :cond_63

    .line 334
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_55

    .line 338
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF;->destDir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_47

    goto :goto_63

    .line 339
    :cond_47
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-array v2, v2, [Ljava/lang/Object;

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF;->destDir:Ljava/io/File;

    aput-object v3, v2, v1

    const-string v1, "<fixcrlf> error: destdir is not a directory: \'%s\'"

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    .line 335
    :cond_55
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-array v2, v2, [Ljava/lang/Object;

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF;->destDir:Ljava/io/File;

    aput-object v3, v2, v1

    const-string v1, "<fixcrlf> error: destdir does not exist: \'%s\'"

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    :cond_63
    :goto_63
    return-void

    .line 330
    :cond_64
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-array v2, v2, [Ljava/lang/Object;

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF;->srcDir:Ljava/io/File;

    aput-object v3, v2, v1

    const-string v1, "<fixcrlf> error: srcdir is not a directory: \'%s\'"

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    .line 326
    :cond_72
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-array v2, v2, [Ljava/lang/Object;

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF;->srcDir:Ljava/io/File;

    aput-object v3, v2, v1

    const-string v1, "<fixcrlf> error: srcdir does not exist: \'%s\'"

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    .line 322
    :cond_80
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "<fixcrlf> error: srcdir attribute must be set!"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public final chain(Ljava/io/Reader;)Ljava/io/Reader;
    .registers 3

    .line 120
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF;->filter:Lorg/apache/tools/ant/filters/FixCrLfFilter;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/filters/FixCrLfFilter;->chain(Ljava/io/Reader;)Ljava/io/Reader;

    move-result-object p1

    return-object p1
.end method

.method public execute()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 290
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/FixCRLF;->validate()V

    .line 293
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF;->encoding:Ljava/lang/String;

    if-nez v0, :cond_9

    const-string v0, "default"

    .line 294
    :cond_9
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "options: eol="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF;->filter:Lorg/apache/tools/ant/filters/FixCrLfFilter;

    .line 295
    invoke-virtual {v2}, Lorg/apache/tools/ant/filters/FixCrLfFilter;->getEol()Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;

    move-result-object v2

    invoke-virtual {v2}, Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;->getValue()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " tab="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF;->filter:Lorg/apache/tools/ant/filters/FixCrLfFilter;

    .line 296
    invoke-virtual {v2}, Lorg/apache/tools/ant/filters/FixCrLfFilter;->getTab()Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;

    move-result-object v2

    invoke-virtual {v2}, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;->getValue()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " eof="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF;->filter:Lorg/apache/tools/ant/filters/FixCrLfFilter;

    .line 297
    invoke-virtual {v2}, Lorg/apache/tools/ant/filters/FixCrLfFilter;->getEof()Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;

    move-result-object v2

    invoke-virtual {v2}, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;->getValue()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " tablength="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF;->filter:Lorg/apache/tools/ant/filters/FixCrLfFilter;

    .line 298
    invoke-virtual {v2}, Lorg/apache/tools/ant/filters/FixCrLfFilter;->getTablength()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " encoding="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " outputencoding="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 301
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF;->outputEncoding:Ljava/lang/String;

    if-nez v2, :cond_6b

    goto :goto_6c

    :cond_6b
    move-object v0, v2

    :goto_6c
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x3

    .line 294
    invoke-virtual {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/FixCRLF;->log(Ljava/lang/String;I)V

    .line 304
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF;->srcDir:Ljava/io/File;

    invoke-super {p0, v0}, Lorg/apache/tools/ant/taskdefs/MatchingTask;->getDirectoryScanner(Ljava/io/File;)Lorg/apache/tools/ant/DirectoryScanner;

    move-result-object v0

    .line 306
    invoke-virtual {v0}, Lorg/apache/tools/ant/DirectoryScanner;->getIncludedFiles()[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_84
    if-ge v2, v1, :cond_8e

    aget-object v3, v0, v2

    .line 307
    invoke-direct {p0, v3}, Lorg/apache/tools/ant/taskdefs/FixCRLF;->processFile(Ljava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_84

    :cond_8e
    return-void
.end method

.method public setCr(Lorg/apache/tools/ant/taskdefs/FixCRLF$AddAsisRemove;)V
    .registers 4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const-string v0, "DEPRECATED: The cr attribute has been deprecated,"

    const/4 v1, 0x1

    .line 187
    invoke-virtual {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/FixCRLF;->log(Ljava/lang/String;I)V

    const-string v0, "Please use the eol attribute instead"

    .line 189
    invoke-virtual {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/FixCRLF;->log(Ljava/lang/String;I)V

    .line 190
    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/FixCRLF$AddAsisRemove;->getValue()Ljava/lang/String;

    move-result-object p1

    .line 191
    new-instance v0, Lorg/apache/tools/ant/taskdefs/FixCRLF$CrLf;

    invoke-direct {v0}, Lorg/apache/tools/ant/taskdefs/FixCRLF$CrLf;-><init>()V

    const-string v1, "remove"

    .line 192
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_22

    const-string p1, "lf"

    .line 193
    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/taskdefs/FixCRLF$CrLf;->setValue(Ljava/lang/String;)V

    goto :goto_33

    :cond_22
    const-string v1, "asis"

    .line 194
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2e

    .line 195
    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/taskdefs/FixCRLF$CrLf;->setValue(Ljava/lang/String;)V

    goto :goto_33

    :cond_2e
    const-string p1, "crlf"

    .line 198
    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/taskdefs/FixCRLF$CrLf;->setValue(Ljava/lang/String;)V

    .line 200
    :goto_33
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/taskdefs/FixCRLF;->setEol(Lorg/apache/tools/ant/taskdefs/FixCRLF$CrLf;)V

    return-void
.end method

.method public setDestdir(Ljava/io/File;)V
    .registers 2

    .line 137
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF;->destDir:Ljava/io/File;

    return-void
.end method

.method public setEncoding(Ljava/lang/String;)V
    .registers 2

    .line 253
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF;->encoding:Ljava/lang/String;

    return-void
.end method

.method public setEof(Lorg/apache/tools/ant/taskdefs/FixCRLF$AddAsisRemove;)V
    .registers 3

    .line 244
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF;->filter:Lorg/apache/tools/ant/filters/FixCrLfFilter;

    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/FixCRLF$AddAsisRemove;->getValue()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;->newInstance(Ljava/lang/String;)Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/filters/FixCrLfFilter;->setEof(Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;)V

    return-void
.end method

.method public setEol(Lorg/apache/tools/ant/taskdefs/FixCRLF$CrLf;)V
    .registers 3

    .line 169
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF;->filter:Lorg/apache/tools/ant/filters/FixCrLfFilter;

    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/FixCRLF$CrLf;->getValue()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;->newInstance(Ljava/lang/String;)Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/filters/FixCrLfFilter;->setEol(Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;)V

    return-void
.end method

.method public setFile(Ljava/io/File;)V
    .registers 2

    .line 154
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF;->file:Ljava/io/File;

    return-void
.end method

.method public setFixlast(Z)V
    .registers 3

    .line 271
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF;->filter:Lorg/apache/tools/ant/filters/FixCrLfFilter;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/filters/FixCrLfFilter;->setFixlast(Z)V

    return-void
.end method

.method public setJavafiles(Z)V
    .registers 3

    .line 145
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF;->filter:Lorg/apache/tools/ant/filters/FixCrLfFilter;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/filters/FixCrLfFilter;->setJavafiles(Z)V

    return-void
.end method

.method public setOutputEncoding(Ljava/lang/String;)V
    .registers 2

    .line 262
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF;->outputEncoding:Ljava/lang/String;

    return-void
.end method

.method public setPreserveLastModified(Z)V
    .registers 2

    .line 280
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF;->preserveLastModified:Z

    return-void
.end method

.method public setSrcdir(Ljava/io/File;)V
    .registers 2

    .line 128
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF;->srcDir:Ljava/io/File;

    return-void
.end method

.method public setTab(Lorg/apache/tools/ant/taskdefs/FixCRLF$AddAsisRemove;)V
    .registers 3

    .line 214
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF;->filter:Lorg/apache/tools/ant/filters/FixCrLfFilter;

    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/FixCRLF$AddAsisRemove;->getValue()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;->newInstance(Ljava/lang/String;)Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/filters/FixCrLfFilter;->setTab(Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;)V

    return-void
.end method

.method public setTablength(I)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 225
    :try_start_0
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF;->filter:Lorg/apache/tools/ant/filters/FixCrLfFilter;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/filters/FixCrLfFilter;->setTablength(I)V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception p1

    .line 229
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

###### Class org.apache.tools.ant.taskdefs.FixCRLF.AddAsisRemove (org.apache.tools.ant.taskdefs.FixCRLF$AddAsisRemove)
.class public Lorg/apache/tools/ant/taskdefs/FixCRLF$AddAsisRemove;
.super Lorg/apache/tools/ant/types/EnumeratedAttribute;
.source "FixCRLF.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/FixCRLF;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AddAsisRemove"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 678
    invoke-direct {p0}, Lorg/apache/tools/ant/types/EnumeratedAttribute;-><init>()V

    return-void
.end method


# virtual methods
.method public getValues()[Ljava/lang/String;
    .registers 4

    const-string v0, "asis"

    const-string v1, "remove"

    const-string v2, "add"

    .line 682
    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.apache.tools.ant.taskdefs.FixCRLF.CrLf (org.apache.tools.ant.taskdefs.FixCRLF$CrLf)
.class public Lorg/apache/tools/ant/taskdefs/FixCRLF$CrLf;
.super Lorg/apache/tools/ant/types/EnumeratedAttribute;
.source "FixCRLF.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/FixCRLF;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CrLf"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 689
    invoke-direct {p0}, Lorg/apache/tools/ant/types/EnumeratedAttribute;-><init>()V

    return-void
.end method


# virtual methods
.method public getValues()[Ljava/lang/String;
    .registers 8

    const-string v0, "asis"

    const-string v1, "cr"

    const-string v2, "lf"

    const-string v3, "crlf"

    const-string v4, "mac"

    const-string v5, "unix"

    const-string v6, "dos"

    .line 696
    filled-new-array/range {v0 .. v6}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.apache.tools.ant.taskdefs.FixCRLF.OneLiner (org.apache.tools.ant.taskdefs.FixCRLF$OneLiner)
.class public Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner;
.super Ljava/lang/Object;
.source "FixCRLF.java"

# interfaces
.implements Ljava/util/Enumeration;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/FixCRLF;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "OneLiner"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner$BufferLine;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Enumeration<",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# static fields
.field private static final CTRLZ:C = '\u001a'

.field private static final INBUFLEN:I = 0x2000

.field private static final LINEBUFLEN:I = 0xc8

.field private static final LOOKING:I = 0x1

.field private static final NOTJAVA:I = 0x0

.field private static final UNDEF:I = -0x1


# instance fields
.field private eofStr:Ljava/lang/StringBuffer;

.field private eolStr:Ljava/lang/StringBuffer;

.field private line:Ljava/lang/StringBuffer;

.field private reachedEof:Z

.field private reader:Ljava/io/BufferedReader;

.field private srcFile:Ljava/io/File;

.field private state:I

.field final synthetic this$0:Lorg/apache/tools/ant/taskdefs/FixCRLF;


# direct methods
.method public constructor <init>(Lorg/apache/tools/ant/taskdefs/FixCRLF;Ljava/io/File;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 420
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner;->this$0:Lorg/apache/tools/ant/taskdefs/FixCRLF;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 404
    invoke-static {p1}, Lorg/apache/tools/ant/taskdefs/FixCRLF;->access$000(Lorg/apache/tools/ant/taskdefs/FixCRLF;)Lorg/apache/tools/ant/filters/FixCrLfFilter;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/filters/FixCrLfFilter;->getJavafiles()Z

    move-result v0

    iput v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner;->state:I

    .line 406
    new-instance v0, Ljava/lang/StringBuffer;

    const/16 v1, 0xc8

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(I)V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner;->eolStr:Ljava/lang/StringBuffer;

    .line 407
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner;->eofStr:Ljava/lang/StringBuffer;

    .line 410
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner;->line:Ljava/lang/StringBuffer;

    const/4 v0, 0x0

    .line 411
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner;->reachedEof:Z

    .line 421
    iput-object p2, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner;->srcFile:Ljava/io/File;

    .line 423
    :try_start_2b
    new-instance v1, Ljava/io/BufferedReader;

    .line 424
    invoke-static {p1}, Lorg/apache/tools/ant/taskdefs/FixCRLF;->access$100(Lorg/apache/tools/ant/taskdefs/FixCRLF;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_39

    new-instance v0, Ljava/io/FileReader;

    invoke-direct {v0, p2}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    goto :goto_4d

    .line 425
    :cond_39
    new-instance v2, Ljava/io/InputStreamReader;

    .line 426
    invoke-virtual {p2}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v3

    new-array v0, v0, [Ljava/nio/file/OpenOption;

    invoke-static {v3, v0}, Ljava/nio/file/Files;->newInputStream(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/io/InputStream;

    move-result-object v0

    invoke-static {p1}, Lorg/apache/tools/ant/taskdefs/FixCRLF;->access$100(Lorg/apache/tools/ant/taskdefs/FixCRLF;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v0, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    move-object v0, v2

    :goto_4d
    const/16 v2, 0x2000

    invoke-direct {v1, v0, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner;->reader:Ljava/io/BufferedReader;

    .line 428
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner;->nextLine()V
    :try_end_57
    .catch Ljava/io/IOException; {:try_start_2b .. :try_end_57} :catch_58

    return-void

    :catch_58
    move-exception v0

    .line 430
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v2, ": "

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 431
    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/FixCRLF;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object p1

    invoke-direct {v1, p2, v0, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Lorg/apache/tools/ant/Location;)V

    throw v1
.end method


# virtual methods
.method public close()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 581
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner;->reader:Ljava/io/BufferedReader;

    if-eqz v0, :cond_7

    .line 582
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V

    :cond_7
    return-void
.end method

.method public getEofStr()Ljava/lang/String;
    .registers 3

    .line 532
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner;->eofStr:Ljava/lang/StringBuffer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->substring(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getState()I
    .registers 2

    .line 540
    iget v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner;->state:I

    return v0
.end method

.method public hasMoreElements()Z
    .registers 2

    .line 556
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner;->reachedEof:Z

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public nextElement()Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/util/NoSuchElementException;
        }
    .end annotation

    .line 567
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner;->hasMoreElements()Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 570
    new-instance v0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner$BufferLine;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner;->line:Ljava/lang/StringBuffer;

    .line 571
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner;->eolStr:Ljava/lang/StringBuffer;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, p0, v1, v2}, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner$BufferLine;-><init>(Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner;Ljava/lang/String;Ljava/lang/String;)V

    .line 572
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner;->nextLine()V

    return-object v0

    .line 568
    :cond_1c
    new-instance v0, Ljava/util/NoSuchElementException;

    const-string v1, "OneLiner"

    invoke-direct {v0, v1}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected nextLine()V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 444
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner;->eolStr:Ljava/lang/StringBuffer;

    .line 445
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner;->line:Ljava/lang/StringBuffer;

    .line 448
    :try_start_e
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner;->reader:Ljava/io/BufferedReader;

    invoke-virtual {v0}, Ljava/io/BufferedReader;->read()I

    move-result v0

    :goto_14
    const/16 v1, 0xd

    const/4 v2, -0x1

    const/16 v3, 0xa

    if-eq v0, v2, :cond_2c

    if-eq v0, v1, :cond_2c

    if-eq v0, v3, :cond_2c

    .line 450
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner;->line:Ljava/lang/StringBuffer;

    int-to-char v0, v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 451
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner;->reader:Ljava/io/BufferedReader;

    invoke-virtual {v0}, Ljava/io/BufferedReader;->read()I

    move-result v0

    goto :goto_14

    :cond_2c
    const/4 v4, 0x1

    if-ne v0, v2, :cond_3a

    .line 454
    iget-object v5, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner;->line:Ljava/lang/StringBuffer;

    invoke-virtual {v5}, Ljava/lang/StringBuffer;->length()I

    move-result v5

    if-nez v5, :cond_3a

    .line 456
    iput-boolean v4, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner;->reachedEof:Z

    return-void

    :cond_3a
    int-to-char v0, v0

    const/4 v5, 0x0

    if-eq v0, v3, :cond_7d

    if-eq v0, v1, :cond_42

    move v6, v5

    goto :goto_83

    .line 465
    :cond_42
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner;->eolStr:Ljava/lang/StringBuffer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 466
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner;->reader:Ljava/io/BufferedReader;

    const/4 v6, 0x2

    invoke-virtual {v0, v6}, Ljava/io/BufferedReader;->mark(I)V

    .line 467
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner;->reader:Ljava/io/BufferedReader;

    invoke-virtual {v0}, Ljava/io/BufferedReader;->read()I

    move-result v0

    if-eq v0, v2, :cond_82

    if-eq v0, v3, :cond_77

    if-eq v0, v1, :cond_5f

    .line 487
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner;->reader:Ljava/io/BufferedReader;

    invoke-virtual {v0}, Ljava/io/BufferedReader;->reset()V

    goto :goto_82

    .line 470
    :cond_5f
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner;->reader:Ljava/io/BufferedReader;

    invoke-virtual {v0}, Ljava/io/BufferedReader;->read()I

    move-result v0

    int-to-char v0, v0

    if-ne v0, v3, :cond_71

    .line 473
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner;->eolStr:Ljava/lang/StringBuffer;

    const-string v1, "\r\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const/4 v6, 0x3

    goto :goto_83

    .line 475
    :cond_71
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner;->reader:Ljava/io/BufferedReader;

    invoke-virtual {v0}, Ljava/io/BufferedReader;->reset()V

    goto :goto_82

    .line 480
    :cond_77
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner;->eolStr:Ljava/lang/StringBuffer;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    goto :goto_83

    .line 494
    :cond_7d
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner;->eolStr:Ljava/lang/StringBuffer;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    :cond_82
    :goto_82
    move v6, v4

    :goto_83
    if-nez v6, :cond_c2

    .line 503
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner;->line:Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    :goto_8b
    add-int/2addr v0, v2

    if-ltz v0, :cond_99

    .line 504
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner;->line:Ljava/lang/StringBuffer;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->charAt(I)C

    move-result v1

    const/16 v3, 0x1a

    if-ne v1, v3, :cond_99

    goto :goto_8b

    .line 507
    :cond_99
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner;->line:Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->length()I

    move-result v1

    sub-int/2addr v1, v4

    if-ge v0, v1, :cond_c2

    .line 510
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner;->eofStr:Ljava/lang/StringBuffer;

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner;->line:Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    add-int/lit8 v3, v0, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    if-gez v0, :cond_bd

    .line 512
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner;->line:Ljava/lang/StringBuffer;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->setLength(I)V

    .line 513
    iput-boolean v4, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner;->reachedEof:Z

    goto :goto_c2

    .line 515
    :cond_bd
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner;->line:Ljava/lang/StringBuffer;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->setLength(I)V
    :try_end_c2
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_c2} :catch_c3

    :cond_c2
    :goto_c2
    return-void

    :catch_c3
    move-exception v0

    .line 522
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner;->srcFile:Ljava/io/File;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ": "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner;->this$0:Lorg/apache/tools/ant/taskdefs/FixCRLF;

    .line 523
    invoke-virtual {v3}, Lorg/apache/tools/ant/taskdefs/FixCRLF;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v3

    invoke-direct {v1, v2, v0, v3}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Lorg/apache/tools/ant/Location;)V

    throw v1
.end method

.method public setState(I)V
    .registers 2

    .line 548
    iput p1, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner;->state:I

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.FixCRLF.OneLiner.BufferLine (org.apache.tools.ant.taskdefs.FixCRLF$OneLiner$BufferLine)
.class Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner$BufferLine;
.super Ljava/lang/Object;
.source "FixCRLF.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "BufferLine"
.end annotation


# instance fields
.field private column:I

.field private eolStr:Ljava/lang/String;

.field private line:Ljava/lang/String;

.field private lookahead:I

.field private next:I

.field final synthetic this$1:Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner;


# direct methods
.method public constructor <init>(Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 594
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner$BufferLine;->this$1:Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, -0x1

    .line 589
    iput p1, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner$BufferLine;->lookahead:I

    const/4 p1, 0x0

    .line 595
    iput p1, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner$BufferLine;->next:I

    .line 596
    iput p1, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner$BufferLine;->column:I

    .line 597
    iput-object p2, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner$BufferLine;->line:Ljava/lang/String;

    .line 598
    iput-object p3, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner$BufferLine;->eolStr:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getChar(I)C
    .registers 3

    .line 618
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner$BufferLine;->line:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->charAt(I)C

    move-result p1

    return p1
.end method

.method public getColumn()I
    .registers 2

    .line 630
    iget v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner$BufferLine;->column:I

    return v0
.end method

.method public getEol()Ljava/lang/String;
    .registers 2

    .line 654
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner$BufferLine;->eolStr:Ljava/lang/String;

    return-object v0
.end method

.method public getEolLength()I
    .registers 2

    .line 646
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner$BufferLine;->eolStr:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    return v0
.end method

.method public getLineString()Ljava/lang/String;
    .registers 2

    .line 650
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner$BufferLine;->line:Ljava/lang/String;

    return-object v0
.end method

.method public getLookahead()I
    .registers 2

    .line 610
    iget v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner$BufferLine;->lookahead:I

    return v0
.end method

.method public getNext()I
    .registers 2

    .line 602
    iget v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner$BufferLine;->next:I

    return v0
.end method

.method public getNextChar()C
    .registers 2

    .line 622
    iget v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner$BufferLine;->next:I

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner$BufferLine;->getChar(I)C

    move-result v0

    return v0
.end method

.method public getNextCharInc()C
    .registers 3

    .line 626
    iget v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner$BufferLine;->next:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner$BufferLine;->next:I

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner$BufferLine;->getChar(I)C

    move-result v0

    return v0
.end method

.method public getState()I
    .registers 2

    .line 670
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner$BufferLine;->this$1:Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner;

    invoke-virtual {v0}, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner;->getState()I

    move-result v0

    return v0
.end method

.method public incColumn()I
    .registers 3

    .line 638
    iget v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner$BufferLine;->column:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner$BufferLine;->column:I

    return v0
.end method

.method public length()I
    .registers 2

    .line 642
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner$BufferLine;->line:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    return v0
.end method

.method public setColumn(I)V
    .registers 2

    .line 634
    iput p1, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner$BufferLine;->column:I

    return-void
.end method

.method public setLookahead(I)V
    .registers 2

    .line 614
    iput p1, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner$BufferLine;->lookahead:I

    return-void
.end method

.method public setNext(I)V
    .registers 2

    .line 606
    iput p1, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner$BufferLine;->next:I

    return-void
.end method

.method public setState(I)V
    .registers 3

    .line 666
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner$BufferLine;->this$1:Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner;->setState(I)V

    return-void
.end method

.method public substring(I)Ljava/lang/String;
    .registers 3

    .line 658
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner$BufferLine;->line:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public substring(II)Ljava/lang/String;
    .registers 4

    .line 662
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/FixCRLF$OneLiner$BufferLine;->line:Ljava/lang/String;

    invoke-virtual {v0, p1, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
