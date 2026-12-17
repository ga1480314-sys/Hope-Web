###### Class org.apache.tools.ant.taskdefs.Replace (org.apache.tools.ant.taskdefs.Replace)
.class public Lorg/apache/tools/ant/taskdefs/Replace;
.super Lorg/apache/tools/ant/taskdefs/MatchingTask;
.source "Replace.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/taskdefs/Replace$NestedString;,
        Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;,
        Lorg/apache/tools/ant/taskdefs/Replace$FileInput;,
        Lorg/apache/tools/ant/taskdefs/Replace$FileOutput;
    }
.end annotation


# static fields
.field private static final FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;


# instance fields
.field private dir:Ljava/io/File;

.field private encoding:Ljava/lang/String;

.field private failOnNoReplacements:Z

.field private fileCount:I

.field private preserveLastModified:Z

.field private properties:Ljava/util/Properties;

.field private propertyResource:Lorg/apache/tools/ant/types/Resource;

.field private replaceCount:I

.field private replaceFilterResource:Lorg/apache/tools/ant/types/Resource;

.field private replacefilters:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;",
            ">;"
        }
    .end annotation
.end field

.field private resources:Lorg/apache/tools/ant/types/resources/Union;

.field private sourceFile:Ljava/io/File;

.field private summary:Z

.field private token:Lorg/apache/tools/ant/taskdefs/Replace$NestedString;

.field private value:Lorg/apache/tools/ant/taskdefs/Replace$NestedString;


# direct methods
.method public static synthetic $r8$lambda$2meHZb4xNfJvZgNK9a664xdOtcM(Ljava/lang/String;)I
    .registers 1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 62
    invoke-static {}, Lorg/apache/tools/ant/util/FileUtils;->getFileUtils()Lorg/apache/tools/ant/util/FileUtils;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/taskdefs/Replace;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .line 60
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/MatchingTask;-><init>()V

    const/4 v0, 0x0

    .line 64
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace;->sourceFile:Ljava/io/File;

    .line 65
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace;->token:Lorg/apache/tools/ant/taskdefs/Replace$NestedString;

    .line 66
    new-instance v1, Lorg/apache/tools/ant/taskdefs/Replace$NestedString;

    invoke-direct {v1, p0}, Lorg/apache/tools/ant/taskdefs/Replace$NestedString;-><init>(Lorg/apache/tools/ant/taskdefs/Replace;)V

    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/Replace;->value:Lorg/apache/tools/ant/taskdefs/Replace$NestedString;

    .line 68
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace;->propertyResource:Lorg/apache/tools/ant/types/Resource;

    .line 69
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace;->replaceFilterResource:Lorg/apache/tools/ant/types/Resource;

    .line 70
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace;->properties:Ljava/util/Properties;

    .line 71
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/Replace;->replacefilters:Ljava/util/List;

    .line 73
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace;->dir:Ljava/io/File;

    const/4 v1, 0x0

    .line 77
    iput-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/Replace;->summary:Z

    .line 80
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace;->encoding:Ljava/lang/String;

    .line 84
    iput-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/Replace;->preserveLastModified:Z

    .line 85
    iput-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/Replace;->failOnNoReplacements:Z

    return-void
.end method

.method static synthetic access$000(Lorg/apache/tools/ant/taskdefs/Replace;)Lorg/apache/tools/ant/types/Resource;
    .registers 1

    .line 60
    iget-object p0, p0, Lorg/apache/tools/ant/taskdefs/Replace;->propertyResource:Lorg/apache/tools/ant/types/Resource;

    return-object p0
.end method

.method static synthetic access$100(Lorg/apache/tools/ant/taskdefs/Replace;)Ljava/util/Properties;
    .registers 1

    .line 60
    iget-object p0, p0, Lorg/apache/tools/ant/taskdefs/Replace;->properties:Ljava/util/Properties;

    return-object p0
.end method

.method static synthetic access$200(Lorg/apache/tools/ant/taskdefs/Replace;)Lorg/apache/tools/ant/taskdefs/Replace$NestedString;
    .registers 1

    .line 60
    iget-object p0, p0, Lorg/apache/tools/ant/taskdefs/Replace;->value:Lorg/apache/tools/ant/taskdefs/Replace$NestedString;

    return-object p0
.end method

.method static synthetic access$304(Lorg/apache/tools/ant/taskdefs/Replace;)I
    .registers 2

    .line 60
    iget v0, p0, Lorg/apache/tools/ant/taskdefs/Replace;->replaceCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/apache/tools/ant/taskdefs/Replace;->replaceCount:I

    return v0
.end method

.method static synthetic access$400(Lorg/apache/tools/ant/taskdefs/Replace;)Ljava/lang/String;
    .registers 1

    .line 60
    iget-object p0, p0, Lorg/apache/tools/ant/taskdefs/Replace;->encoding:Ljava/lang/String;

    return-object p0
.end method

.method private buildFilterChain(Ljava/lang/StringBuffer;)Ljava/lang/StringBuffer;
    .registers 4

    .line 713
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace;->replacefilters:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;

    .line 714
    invoke-virtual {v1, p1}, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->setInputBuffer(Ljava/lang/StringBuffer;)V

    .line 715
    invoke-virtual {v1}, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->getOutputBuffer()Ljava/lang/StringBuffer;

    move-result-object p1

    goto :goto_6

    :cond_1a
    return-object p1
.end method

.method private createPrimaryfilter()Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;
    .registers 4

    .line 909
    new-instance v0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;

    invoke-direct {v0, p0}, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;-><init>(Lorg/apache/tools/ant/taskdefs/Replace;)V

    .line 910
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Replace;->replacefilters:Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v1, v2, v0}, Ljava/util/List;->add(ILjava/lang/Object;)V

    return-object v0
.end method

.method private flushFilterChain()V
    .registers 3

    .line 694
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace;->replacefilters:Ljava/util/List;

    new-instance v1, Lorg/apache/tools/ant/taskdefs/Replace$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lorg/apache/tools/ant/taskdefs/Replace$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    return-void
.end method

.method private getOrderedIterator(Ljava/util/Properties;)Ljava/util/Iterator;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Properties;",
            ")",
            "Ljava/util/Iterator<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 938
    new-instance v0, Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/Properties;->stringPropertyNames()Ljava/util/Set;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 939
    new-instance p1, Lorg/apache/tools/ant/taskdefs/Replace$$ExternalSyntheticLambda1;

    invoke-direct {p1}, Lorg/apache/tools/ant/taskdefs/Replace$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {p1}, Ljava/util/Comparator;->comparingInt(Ljava/util/function/ToIntFunction;)Ljava/util/Comparator;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Comparator;->reversed()Ljava/util/Comparator;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 940
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    return-object p1
.end method

.method private logFilterChain(Ljava/lang/String;)V
    .registers 4

    .line 725
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace;->replacefilters:Ljava/util/List;

    new-instance v1, Lorg/apache/tools/ant/taskdefs/Replace$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1}, Lorg/apache/tools/ant/taskdefs/Replace$$ExternalSyntheticLambda3;-><init>(Lorg/apache/tools/ant/taskdefs/Replace;Ljava/lang/String;)V

    .line 726
    invoke-interface {v0, v1}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    return-void
.end method

.method private processFile(Ljava/io/File;)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 643
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_e2

    .line 648
    iget v0, p0, Lorg/apache/tools/ant/taskdefs/Replace;->replaceCount:I

    .line 649
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/apache/tools/ant/taskdefs/Replace;->logFilterChain(Ljava/lang/String;)V

    .line 652
    :try_start_f
    sget-object v2, Lorg/apache/tools/ant/taskdefs/Replace;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Replace;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v3

    const-string v4, "rep"

    const-string v5, ".tmp"

    .line 653
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v6

    const/4 v7, 0x0

    const/4 v8, 0x1

    .line 652
    invoke-virtual/range {v2 .. v8}, Lorg/apache/tools/ant/util/FileUtils;->createTempFile(Lorg/apache/tools/ant/Project;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;ZZ)Ljava/io/File;

    move-result-object v1
    :try_end_23
    .catch Ljava/io/IOException; {:try_start_f .. :try_end_23} :catch_a8

    .line 655
    :try_start_23
    new-instance v2, Lorg/apache/tools/ant/taskdefs/Replace$FileInput;

    invoke-direct {v2, p0, p1}, Lorg/apache/tools/ant/taskdefs/Replace$FileInput;-><init>(Lorg/apache/tools/ant/taskdefs/Replace;Ljava/io/File;)V
    :try_end_28
    .catchall {:try_start_23 .. :try_end_28} :catchall_97

    .line 656
    :try_start_28
    new-instance v3, Lorg/apache/tools/ant/taskdefs/Replace$FileOutput;

    invoke-direct {v3, p0, v1}, Lorg/apache/tools/ant/taskdefs/Replace$FileOutput;-><init>(Lorg/apache/tools/ant/taskdefs/Replace;Ljava/io/File;)V
    :try_end_2d
    .catchall {:try_start_28 .. :try_end_2d} :catchall_8d

    .line 657
    :try_start_2d
    invoke-virtual {v2}, Lorg/apache/tools/ant/taskdefs/Replace$FileInput;->getOutputBuffer()Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-direct {p0, v4}, Lorg/apache/tools/ant/taskdefs/Replace;->buildFilterChain(Ljava/lang/StringBuffer;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v3, v4}, Lorg/apache/tools/ant/taskdefs/Replace$FileOutput;->setInputBuffer(Ljava/lang/StringBuffer;)V

    .line 659
    :cond_38
    :goto_38
    invoke-virtual {v2}, Lorg/apache/tools/ant/taskdefs/Replace$FileInput;->readChunk()Z

    move-result v4

    if-eqz v4, :cond_48

    .line 660
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Replace;->processFilterChain()Z

    move-result v4

    if-eqz v4, :cond_38

    .line 661
    invoke-virtual {v3}, Lorg/apache/tools/ant/taskdefs/Replace$FileOutput;->process()Z

    goto :goto_38

    .line 665
    :cond_48
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Replace;->flushFilterChain()V

    .line 667
    invoke-virtual {v3}, Lorg/apache/tools/ant/taskdefs/Replace$FileOutput;->flush()V
    :try_end_4e
    .catchall {:try_start_2d .. :try_end_4e} :catchall_83

    .line 668
    :try_start_4e
    invoke-virtual {v3}, Lorg/apache/tools/ant/taskdefs/Replace$FileOutput;->close()V
    :try_end_51
    .catchall {:try_start_4e .. :try_end_51} :catchall_8d

    :try_start_51
    invoke-virtual {v2}, Lorg/apache/tools/ant/taskdefs/Replace$FileInput;->close()V

    .line 669
    iget v2, p0, Lorg/apache/tools/ant/taskdefs/Replace;->replaceCount:I

    const/4 v3, 0x1

    if-eq v2, v0, :cond_5b

    move v0, v3

    goto :goto_5c

    :cond_5b
    const/4 v0, 0x0

    :goto_5c
    if-eqz v0, :cond_73

    .line 671
    iget v0, p0, Lorg/apache/tools/ant/taskdefs/Replace;->fileCount:I

    add-int/2addr v0, v3

    iput v0, p0, Lorg/apache/tools/ant/taskdefs/Replace;->fileCount:I

    .line 672
    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide v4

    .line 673
    sget-object v0, Lorg/apache/tools/ant/taskdefs/Replace;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    invoke-virtual {v0, v1, p1, v3}, Lorg/apache/tools/ant/util/FileUtils;->rename(Ljava/io/File;Ljava/io/File;Z)V

    .line 674
    iget-boolean v2, p0, Lorg/apache/tools/ant/taskdefs/Replace;->preserveLastModified:Z

    if-eqz v2, :cond_73

    .line 675
    invoke-virtual {v0, p1, v4, v5}, Lorg/apache/tools/ant/util/FileUtils;->setFileLastModified(Ljava/io/File;J)V
    :try_end_73
    .catchall {:try_start_51 .. :try_end_73} :catchall_97

    .line 679
    :cond_73
    :try_start_73
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_82

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    move-result v0

    if-nez v0, :cond_82

    .line 680
    invoke-virtual {v1}, Ljava/io/File;->deleteOnExit()V
    :try_end_82
    .catch Ljava/io/IOException; {:try_start_73 .. :try_end_82} :catch_a8

    :cond_82
    return-void

    :catchall_83
    move-exception v0

    .line 655
    :try_start_84
    invoke-virtual {v3}, Lorg/apache/tools/ant/taskdefs/Replace$FileOutput;->close()V
    :try_end_87
    .catchall {:try_start_84 .. :try_end_87} :catchall_88

    goto :goto_8c

    :catchall_88
    move-exception v3

    :try_start_89
    invoke-virtual {v0, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_8c
    throw v0
    :try_end_8d
    .catchall {:try_start_89 .. :try_end_8d} :catchall_8d

    :catchall_8d
    move-exception v0

    :try_start_8e
    invoke-virtual {v2}, Lorg/apache/tools/ant/taskdefs/Replace$FileInput;->close()V
    :try_end_91
    .catchall {:try_start_8e .. :try_end_91} :catchall_92

    goto :goto_96

    :catchall_92
    move-exception v2

    :try_start_93
    invoke-virtual {v0, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_96
    throw v0
    :try_end_97
    .catchall {:try_start_93 .. :try_end_97} :catchall_97

    :catchall_97
    move-exception v0

    .line 679
    :try_start_98
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_a7

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    move-result v2

    if-nez v2, :cond_a7

    .line 680
    invoke-virtual {v1}, Ljava/io/File;->deleteOnExit()V

    .line 682
    :cond_a7
    throw v0
    :try_end_a8
    .catch Ljava/io/IOException; {:try_start_98 .. :try_end_a8} :catch_a8

    :catch_a8
    move-exception v0

    .line 684
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "IOException in "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " - "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 685
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, ":"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 686
    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Replace;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v2

    invoke-direct {v1, p1, v0, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Lorg/apache/tools/ant/Location;)V

    throw v1

    .line 644
    :cond_e2
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Replace: source file "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " doesn\'t exist"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 645
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Replace;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v0
.end method

.method private processFilterChain()Z
    .registers 3

    .line 702
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace;->replacefilters:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lorg/apache/tools/ant/taskdefs/Replace$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Lorg/apache/tools/ant/taskdefs/Replace$$ExternalSyntheticLambda2;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->allMatch(Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method private stringReplace(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    .line 922
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 923
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    .line 924
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v2

    :goto_c
    if-ltz v0, :cond_19

    add-int v3, v0, v1

    .line 926
    invoke-virtual {p1, v0, v3, p3}, Ljava/lang/StringBuilder;->replace(IILjava/lang/String;)Ljava/lang/StringBuilder;

    add-int/2addr v0, v2

    .line 927
    invoke-virtual {p1, p2, v0}, Ljava/lang/StringBuilder;->indexOf(Ljava/lang/String;I)I

    move-result v0

    goto :goto_c

    :cond_19
    return-void
.end method


# virtual methods
.method public addConfigured(Lorg/apache/tools/ant/types/ResourceCollection;)V
    .registers 3

    .line 873
    invoke-interface {p1}, Lorg/apache/tools/ant/types/ResourceCollection;->isFilesystemOnly()Z

    move-result v0

    if-eqz v0, :cond_17

    .line 876
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace;->resources:Lorg/apache/tools/ant/types/resources/Union;

    if-nez v0, :cond_11

    .line 877
    new-instance v0, Lorg/apache/tools/ant/types/resources/Union;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/resources/Union;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace;->resources:Lorg/apache/tools/ant/types/resources/Union;

    .line 879
    :cond_11
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace;->resources:Lorg/apache/tools/ant/types/resources/Union;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/resources/Union;->add(Lorg/apache/tools/ant/types/ResourceCollection;)V

    return-void

    .line 874
    :cond_17
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "only filesystem resources are supported"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public createReplaceToken()Lorg/apache/tools/ant/taskdefs/Replace$NestedString;
    .registers 2

    .line 819
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace;->token:Lorg/apache/tools/ant/taskdefs/Replace$NestedString;

    if-nez v0, :cond_b

    .line 820
    new-instance v0, Lorg/apache/tools/ant/taskdefs/Replace$NestedString;

    invoke-direct {v0, p0}, Lorg/apache/tools/ant/taskdefs/Replace$NestedString;-><init>(Lorg/apache/tools/ant/taskdefs/Replace;)V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace;->token:Lorg/apache/tools/ant/taskdefs/Replace$NestedString;

    .line 822
    :cond_b
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace;->token:Lorg/apache/tools/ant/taskdefs/Replace$NestedString;

    return-object v0
.end method

.method public createReplaceValue()Lorg/apache/tools/ant/taskdefs/Replace$NestedString;
    .registers 2

    .line 830
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace;->value:Lorg/apache/tools/ant/taskdefs/Replace$NestedString;

    return-object v0
.end method

.method public createReplacefilter()Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;
    .registers 3

    .line 861
    new-instance v0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;

    invoke-direct {v0, p0}, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;-><init>(Lorg/apache/tools/ant/taskdefs/Replace;)V

    .line 862
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Replace;->replacefilters:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public execute()V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 493
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Replace;->replacefilters:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 495
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Replace;->properties:Ljava/util/Properties;

    if-nez v1, :cond_d

    const/4 v1, 0x0

    goto :goto_13

    :cond_d
    invoke-virtual {v1}, Ljava/util/Properties;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Properties;

    .line 497
    :goto_13
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Replace;->token:Lorg/apache/tools/ant/taskdefs/Replace$NestedString;

    if-eqz v2, :cond_57

    .line 501
    new-instance v2, Ljava/lang/StringBuilder;

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/Replace;->value:Lorg/apache/tools/ant/taskdefs/Replace$NestedString;

    invoke-virtual {v3}, Lorg/apache/tools/ant/taskdefs/Replace$NestedString;->getText()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "\r\n"

    const-string v4, "\n"

    .line 502
    invoke-direct {p0, v2, v3, v4}, Lorg/apache/tools/ant/taskdefs/Replace;->stringReplace(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 503
    invoke-static {}, Ljava/lang/System;->lineSeparator()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v2, v4, v5}, Lorg/apache/tools/ant/taskdefs/Replace;->stringReplace(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 504
    new-instance v5, Ljava/lang/StringBuilder;

    iget-object v6, p0, Lorg/apache/tools/ant/taskdefs/Replace;->token:Lorg/apache/tools/ant/taskdefs/Replace$NestedString;

    invoke-virtual {v6}, Lorg/apache/tools/ant/taskdefs/Replace$NestedString;->getText()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 505
    invoke-direct {p0, v5, v3, v4}, Lorg/apache/tools/ant/taskdefs/Replace;->stringReplace(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 506
    invoke-static {}, Ljava/lang/System;->lineSeparator()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v5, v4, v3}, Lorg/apache/tools/ant/taskdefs/Replace;->stringReplace(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 507
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Replace;->createPrimaryfilter()Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;

    move-result-object v3

    .line 508
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->setToken(Ljava/lang/String;)V

    .line 509
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->setValue(Ljava/lang/String;)V

    .line 513
    :cond_57
    :try_start_57
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Replace;->replaceFilterResource:Lorg/apache/tools/ant/types/Resource;

    if-eqz v2, :cond_6f

    .line 514
    invoke-virtual {p0, v2}, Lorg/apache/tools/ant/taskdefs/Replace;->getProperties(Lorg/apache/tools/ant/types/Resource;)Ljava/util/Properties;

    move-result-object v2

    .line 515
    invoke-direct {p0, v2}, Lorg/apache/tools/ant/taskdefs/Replace;->getOrderedIterator(Ljava/util/Properties;)Ljava/util/Iterator;

    move-result-object v3

    invoke-static {v3}, Lorg/apache/tools/ant/util/StreamUtils;->iteratorAsStream(Ljava/util/Iterator;)Ljava/util/stream/Stream;

    move-result-object v3

    new-instance v4, Lorg/apache/tools/ant/taskdefs/Replace$$ExternalSyntheticLambda5;

    invoke-direct {v4, p0, v2}, Lorg/apache/tools/ant/taskdefs/Replace$$ExternalSyntheticLambda5;-><init>(Lorg/apache/tools/ant/taskdefs/Replace;Ljava/util/Properties;)V

    invoke-interface {v3, v4}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    .line 522
    :cond_6f
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Replace;->validateAttributes()V

    .line 524
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Replace;->propertyResource:Lorg/apache/tools/ant/types/Resource;

    if-eqz v2, :cond_7c

    .line 525
    invoke-virtual {p0, v2}, Lorg/apache/tools/ant/taskdefs/Replace;->getProperties(Lorg/apache/tools/ant/types/Resource;)Ljava/util/Properties;

    move-result-object v2

    iput-object v2, p0, Lorg/apache/tools/ant/taskdefs/Replace;->properties:Ljava/util/Properties;

    .line 528
    :cond_7c
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Replace;->validateReplacefilters()V

    const/4 v2, 0x0

    .line 529
    iput v2, p0, Lorg/apache/tools/ant/taskdefs/Replace;->fileCount:I

    .line 530
    iput v2, p0, Lorg/apache/tools/ant/taskdefs/Replace;->replaceCount:I

    .line 532
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/Replace;->sourceFile:Ljava/io/File;

    if-eqz v3, :cond_8b

    .line 533
    invoke-direct {p0, v3}, Lorg/apache/tools/ant/taskdefs/Replace;->processFile(Ljava/io/File;)V

    .line 536
    :cond_8b
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/Replace;->dir:Ljava/io/File;

    if-eqz v3, :cond_a9

    .line 537
    invoke-super {p0, v3}, Lorg/apache/tools/ant/taskdefs/MatchingTask;->getDirectoryScanner(Ljava/io/File;)Lorg/apache/tools/ant/DirectoryScanner;

    move-result-object v3

    .line 538
    invoke-virtual {v3}, Lorg/apache/tools/ant/DirectoryScanner;->getIncludedFiles()[Ljava/lang/String;

    move-result-object v3

    array-length v4, v3

    :goto_98
    if-ge v2, v4, :cond_a9

    aget-object v5, v3, v2

    .line 539
    new-instance v6, Ljava/io/File;

    iget-object v7, p0, Lorg/apache/tools/ant/taskdefs/Replace;->dir:Ljava/io/File;

    invoke-direct {v6, v7, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 540
    invoke-direct {p0, v6}, Lorg/apache/tools/ant/taskdefs/Replace;->processFile(Ljava/io/File;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_98

    .line 544
    :cond_a9
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Replace;->resources:Lorg/apache/tools/ant/types/resources/Union;

    if-eqz v2, :cond_cd

    .line 545
    invoke-virtual {v2}, Lorg/apache/tools/ant/types/resources/Union;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_b1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_cd

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/apache/tools/ant/types/Resource;

    .line 546
    const-class v4, Lorg/apache/tools/ant/types/resources/FileProvider;

    invoke-virtual {v3, v4}, Lorg/apache/tools/ant/types/Resource;->as(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/apache/tools/ant/types/resources/FileProvider;

    invoke-interface {v3}, Lorg/apache/tools/ant/types/resources/FileProvider;->getFile()Ljava/io/File;

    move-result-object v3

    invoke-direct {p0, v3}, Lorg/apache/tools/ant/taskdefs/Replace;->processFile(Ljava/io/File;)V

    goto :goto_b1

    .line 550
    :cond_cd
    iget-boolean v2, p0, Lorg/apache/tools/ant/taskdefs/Replace;->summary:Z

    if-eqz v2, :cond_fc

    .line 551
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Replaced "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lorg/apache/tools/ant/taskdefs/Replace;->replaceCount:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " occurrences in "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lorg/apache/tools/ant/taskdefs/Replace;->fileCount:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " files."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x2

    invoke-virtual {p0, v2, v3}, Lorg/apache/tools/ant/taskdefs/Replace;->log(Ljava/lang/String;I)V

    .line 554
    :cond_fc
    iget-boolean v2, p0, Lorg/apache/tools/ant/taskdefs/Replace;->failOnNoReplacements:Z

    if-eqz v2, :cond_10d

    iget v2, p0, Lorg/apache/tools/ant/taskdefs/Replace;->replaceCount:I

    if-eqz v2, :cond_105

    goto :goto_10d

    .line 555
    :cond_105
    new-instance v2, Lorg/apache/tools/ant/BuildException;

    const-string v3, "didn\'t replace anything"

    invoke-direct {v2, v3}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_10d
    .catchall {:try_start_57 .. :try_end_10d} :catchall_112

    .line 558
    :cond_10d
    :goto_10d
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace;->replacefilters:Ljava/util/List;

    .line 559
    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/Replace;->properties:Ljava/util/Properties;

    return-void

    :catchall_112
    move-exception v2

    .line 558
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace;->replacefilters:Ljava/util/List;

    .line 559
    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/Replace;->properties:Ljava/util/Properties;

    .line 560
    throw v2
.end method

.method public getProperties(Ljava/io/File;)Ljava/util/Properties;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 611
    new-instance v0, Lorg/apache/tools/ant/types/resources/FileResource;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Replace;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lorg/apache/tools/ant/types/resources/FileResource;-><init>(Lorg/apache/tools/ant/Project;Ljava/io/File;)V

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/taskdefs/Replace;->getProperties(Lorg/apache/tools/ant/types/Resource;)Ljava/util/Properties;

    move-result-object p1

    return-object p1
.end method

.method public getProperties(Lorg/apache/tools/ant/types/Resource;)Ljava/util/Properties;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 623
    new-instance v0, Ljava/util/Properties;

    invoke-direct {v0}, Ljava/util/Properties;-><init>()V

    .line 625
    :try_start_5
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Resource;->getInputStream()Ljava/io/InputStream;

    move-result-object v1
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_9} :catch_1e

    .line 626
    :try_start_9
    invoke-virtual {v0, v1}, Ljava/util/Properties;->load(Ljava/io/InputStream;)V
    :try_end_c
    .catchall {:try_start_9 .. :try_end_c} :catchall_12

    if-eqz v1, :cond_11

    .line 627
    :try_start_e
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_11
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_11} :catch_1e

    :cond_11
    return-object v0

    :catchall_12
    move-exception v0

    if-eqz v1, :cond_1d

    .line 625
    :try_start_15
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_18
    .catchall {:try_start_15 .. :try_end_18} :catchall_19

    goto :goto_1d

    :catchall_19
    move-exception v1

    :try_start_1a
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1d
    :goto_1d
    throw v0
    :try_end_1e
    .catch Ljava/io/IOException; {:try_start_1a .. :try_end_1e} :catch_1e

    .line 628
    :catch_1e
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    .line 629
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Resource;->getName()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v1, v2

    const-string p1, "Property resource (%s) cannot be loaded."

    invoke-direct {v0, p1, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0
.end method

.method synthetic lambda$execute$0$org-apache-tools-ant-taskdefs-Replace(Ljava/util/Properties;Ljava/lang/String;)V
    .registers 4

    .line 516
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Replace;->createReplacefilter()Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;

    move-result-object v0

    .line 517
    invoke-virtual {v0, p2}, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->setToken(Ljava/lang/String;)V

    .line 518
    invoke-virtual {p1, p2}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->setValue(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$logFilterChain$1$org-apache-tools-ant-taskdefs-Replace(Ljava/lang/String;Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;)V
    .registers 5

    .line 727
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Replacing in "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ": "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 728
    invoke-virtual {p2}, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->getToken()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " --> "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 729
    invoke-virtual {p2}, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->getReplaceValue()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x3

    .line 727
    invoke-virtual {p0, p1, p2}, Lorg/apache/tools/ant/taskdefs/Replace;->log(Ljava/lang/String;I)V

    return-void
.end method

.method public setDir(Ljava/io/File;)V
    .registers 2

    .line 782
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Replace;->dir:Ljava/io/File;

    return-void
.end method

.method public setEncoding(Ljava/lang/String;)V
    .registers 2

    .line 811
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Replace;->encoding:Ljava/lang/String;

    return-void
.end method

.method public setFailOnNoReplacements(Z)V
    .registers 2

    .line 900
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Replace;->failOnNoReplacements:Z

    return-void
.end method

.method public setFile(Ljava/io/File;)V
    .registers 2

    .line 738
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Replace;->sourceFile:Ljava/io/File;

    return-void
.end method

.method public setPreserveLastModified(Z)V
    .registers 2

    .line 890
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Replace;->preserveLastModified:Z

    return-void
.end method

.method public setPropertyFile(Ljava/io/File;)V
    .registers 3

    .line 840
    new-instance v0, Lorg/apache/tools/ant/types/resources/FileResource;

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/types/resources/FileResource;-><init>(Ljava/io/File;)V

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/taskdefs/Replace;->setPropertyResource(Lorg/apache/tools/ant/types/Resource;)V

    return-void
.end method

.method public setPropertyResource(Lorg/apache/tools/ant/types/Resource;)V
    .registers 2

    .line 853
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Replace;->propertyResource:Lorg/apache/tools/ant/types/Resource;

    return-void
.end method

.method public setReplaceFilterFile(Ljava/io/File;)V
    .registers 4

    .line 761
    new-instance v0, Lorg/apache/tools/ant/types/resources/FileResource;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Replace;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lorg/apache/tools/ant/types/resources/FileResource;-><init>(Lorg/apache/tools/ant/Project;Ljava/io/File;)V

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/taskdefs/Replace;->setReplaceFilterResource(Lorg/apache/tools/ant/types/Resource;)V

    return-void
.end method

.method public setReplaceFilterResource(Lorg/apache/tools/ant/types/Resource;)V
    .registers 2

    .line 773
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Replace;->replaceFilterResource:Lorg/apache/tools/ant/types/Resource;

    return-void
.end method

.method public setSummary(Z)V
    .registers 2

    .line 750
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Replace;->summary:Z

    return-void
.end method

.method public setToken(Ljava/lang/String;)V
    .registers 3

    .line 792
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Replace;->createReplaceToken()Lorg/apache/tools/ant/taskdefs/Replace$NestedString;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/taskdefs/Replace$NestedString;->addText(Ljava/lang/String;)V

    return-void
.end method

.method public setValue(Ljava/lang/String;)V
    .registers 3

    .line 801
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Replace;->createReplaceValue()Lorg/apache/tools/ant/taskdefs/Replace$NestedString;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/taskdefs/Replace$NestedString;->addText(Ljava/lang/String;)V

    return-void
.end method

.method public validateAttributes()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 571
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace;->sourceFile:Ljava/io/File;

    if-nez v0, :cond_19

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace;->dir:Ljava/io/File;

    if-nez v0, :cond_19

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace;->resources:Lorg/apache/tools/ant/types/resources/Union;

    if-eqz v0, :cond_d

    goto :goto_19

    .line 572
    :cond_d
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Either the file or the dir attribute or nested resources must be specified"

    .line 574
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Replace;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v0

    .line 576
    :cond_19
    :goto_19
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace;->propertyResource:Lorg/apache/tools/ant/types/Resource;

    if-eqz v0, :cond_49

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Resource;->isExists()Z

    move-result v0

    if-eqz v0, :cond_24

    goto :goto_49

    .line 577
    :cond_24
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Property file "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Replace;->propertyResource:Lorg/apache/tools/ant/types/Resource;

    .line 578
    invoke-virtual {v2}, Lorg/apache/tools/ant/types/Resource;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " does not exist."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 579
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Replace;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v0

    .line 581
    :cond_49
    :goto_49
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace;->token:Lorg/apache/tools/ant/taskdefs/Replace$NestedString;

    if-nez v0, :cond_62

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace;->replacefilters:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_56

    goto :goto_62

    .line 582
    :cond_56
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Either token or a nested replacefilter must be specified"

    .line 584
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Replace;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v0

    .line 586
    :cond_62
    :goto_62
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace;->token:Lorg/apache/tools/ant/taskdefs/Replace$NestedString;

    if-eqz v0, :cond_7d

    invoke-virtual {v0}, Lorg/apache/tools/ant/taskdefs/Replace$NestedString;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_71

    goto :goto_7d

    .line 587
    :cond_71
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "The token attribute must not be an empty string."

    .line 589
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Replace;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v0

    :cond_7d
    :goto_7d
    return-void
.end method

.method public validateReplacefilters()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 601
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace;->replacefilters:Ljava/util/List;

    new-instance v1, Lorg/apache/tools/ant/taskdefs/Replace$$ExternalSyntheticLambda4;

    invoke-direct {v1}, Lorg/apache/tools/ant/taskdefs/Replace$$ExternalSyntheticLambda4;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.Replace.FileInput (org.apache.tools.ant.taskdefs.Replace$FileInput)
.class Lorg/apache/tools/ant/taskdefs/Replace$FileInput;
.super Ljava/lang/Object;
.source "Replace.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/Replace;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FileInput"
.end annotation


# static fields
.field private static final BUFF_SIZE:I = 0x1000


# instance fields
.field private buffer:[C

.field private final is:Ljava/io/InputStream;

.field private outputBuffer:Ljava/lang/StringBuffer;

.field private reader:Ljava/io/Reader;

.field final synthetic this$0:Lorg/apache/tools/ant/taskdefs/Replace;


# direct methods
.method constructor <init>(Lorg/apache/tools/ant/taskdefs/Replace;Ljava/io/File;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 365
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Replace$FileInput;->this$0:Lorg/apache/tools/ant/taskdefs/Replace;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 366
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$FileInput;->outputBuffer:Ljava/lang/StringBuffer;

    const/16 v0, 0x1000

    new-array v0, v0, [C

    .line 367
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$FileInput;->buffer:[C

    .line 368
    invoke-virtual {p2}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p2

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/nio/file/OpenOption;

    invoke-static {p2, v0}, Ljava/nio/file/Files;->newInputStream(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/io/InputStream;

    move-result-object p2

    iput-object p2, p0, Lorg/apache/tools/ant/taskdefs/Replace$FileInput;->is:Ljava/io/InputStream;

    .line 370
    :try_start_1f
    new-instance v0, Ljava/io/BufferedReader;

    .line 371
    invoke-static {p1}, Lorg/apache/tools/ant/taskdefs/Replace;->access$400(Lorg/apache/tools/ant/taskdefs/Replace;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_31

    new-instance v1, Ljava/io/InputStreamReader;

    invoke-static {p1}, Lorg/apache/tools/ant/taskdefs/Replace;->access$400(Lorg/apache/tools/ant/taskdefs/Replace;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p2, p1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    goto :goto_36

    .line 372
    :cond_31
    new-instance v1, Ljava/io/InputStreamReader;

    invoke-direct {v1, p2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    :goto_36
    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$FileInput;->reader:Ljava/io/Reader;
    :try_end_3b
    .catchall {:try_start_1f .. :try_end_3b} :catchall_3c

    return-void

    :catchall_3c
    move-exception p1

    .line 374
    iget-object p2, p0, Lorg/apache/tools/ant/taskdefs/Replace$FileInput;->reader:Ljava/io/Reader;

    if-nez p2, :cond_46

    .line 375
    iget-object p2, p0, Lorg/apache/tools/ant/taskdefs/Replace$FileInput;->is:Ljava/io/InputStream;

    invoke-virtual {p2}, Ljava/io/InputStream;->close()V

    .line 377
    :cond_46
    throw p1
.end method


# virtual methods
.method public close()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 409
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$FileInput;->is:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return-void
.end method

.method getOutputBuffer()Ljava/lang/StringBuffer;
    .registers 2

    .line 386
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$FileInput;->outputBuffer:Ljava/lang/StringBuffer;

    return-object v0
.end method

.method readChunk()Z
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 395
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$FileInput;->reader:Ljava/io/Reader;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Replace$FileInput;->buffer:[C

    invoke-virtual {v0, v1}, Ljava/io/Reader;->read([C)I

    move-result v0

    const/4 v1, 0x0

    if-gez v0, :cond_c

    return v1

    .line 399
    :cond_c
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Replace$FileInput;->outputBuffer:Ljava/lang/StringBuffer;

    new-instance v3, Ljava/lang/String;

    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/Replace$FileInput;->buffer:[C

    invoke-direct {v3, v4, v1, v0}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const/4 v0, 0x1

    return v0
.end method

###### Class org.apache.tools.ant.taskdefs.Replace.FileOutput (org.apache.tools.ant.taskdefs.Replace$FileOutput)
.class Lorg/apache/tools/ant/taskdefs/Replace$FileOutput;
.super Ljava/lang/Object;
.source "Replace.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/Replace;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FileOutput"
.end annotation


# instance fields
.field private inputBuffer:Ljava/lang/StringBuffer;

.field private final os:Ljava/io/OutputStream;

.field final synthetic this$0:Lorg/apache/tools/ant/taskdefs/Replace;

.field private writer:Ljava/io/Writer;


# direct methods
.method constructor <init>(Lorg/apache/tools/ant/taskdefs/Replace;Ljava/io/File;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 429
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Replace$FileOutput;->this$0:Lorg/apache/tools/ant/taskdefs/Replace;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 430
    invoke-virtual {p2}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p2

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/nio/file/OpenOption;

    invoke-static {p2, v0}, Ljava/nio/file/Files;->newOutputStream(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/io/OutputStream;

    move-result-object p2

    iput-object p2, p0, Lorg/apache/tools/ant/taskdefs/Replace$FileOutput;->os:Ljava/io/OutputStream;

    .line 432
    :try_start_12
    new-instance v0, Ljava/io/BufferedWriter;

    .line 433
    invoke-static {p1}, Lorg/apache/tools/ant/taskdefs/Replace;->access$400(Lorg/apache/tools/ant/taskdefs/Replace;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_24

    new-instance v1, Ljava/io/OutputStreamWriter;

    invoke-static {p1}, Lorg/apache/tools/ant/taskdefs/Replace;->access$400(Lorg/apache/tools/ant/taskdefs/Replace;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p2, p1}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/lang/String;)V

    goto :goto_29

    .line 434
    :cond_24
    new-instance v1, Ljava/io/OutputStreamWriter;

    invoke-direct {v1, p2}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;)V

    :goto_29
    invoke-direct {v0, v1}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$FileOutput;->writer:Ljava/io/Writer;
    :try_end_2e
    .catchall {:try_start_12 .. :try_end_2e} :catchall_2f

    return-void

    :catchall_2f
    move-exception p1

    .line 436
    iget-object p2, p0, Lorg/apache/tools/ant/taskdefs/Replace$FileOutput;->writer:Ljava/io/Writer;

    if-nez p2, :cond_39

    .line 437
    iget-object p2, p0, Lorg/apache/tools/ant/taskdefs/Replace$FileOutput;->os:Ljava/io/OutputStream;

    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V

    .line 439
    :cond_39
    throw p1
.end method


# virtual methods
.method public close()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 482
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$FileOutput;->os:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    return-void
.end method

.method flush()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 472
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Replace$FileOutput;->process()Z

    .line 473
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$FileOutput;->writer:Ljava/io/Writer;

    invoke-virtual {v0}, Ljava/io/Writer;->flush()V

    return-void
.end method

.method process()Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 462
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$FileOutput;->writer:Ljava/io/Writer;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Replace$FileOutput;->inputBuffer:Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 463
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$FileOutput;->inputBuffer:Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->length()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/StringBuffer;->delete(II)Ljava/lang/StringBuffer;

    return v2
.end method

.method setInputBuffer(Ljava/lang/StringBuffer;)V
    .registers 2

    .line 451
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Replace$FileOutput;->inputBuffer:Ljava/lang/StringBuffer;

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.Replace.NestedString (org.apache.tools.ant.taskdefs.Replace$NestedString)
.class public Lorg/apache/tools/ant/taskdefs/Replace$NestedString;
.super Ljava/lang/Object;
.source "Replace.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/Replace;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "NestedString"
.end annotation


# instance fields
.field private buf:Ljava/lang/StringBuffer;

.field private expandProperties:Z

.field final synthetic this$0:Lorg/apache/tools/ant/taskdefs/Replace;


# direct methods
.method public constructor <init>(Lorg/apache/tools/ant/taskdefs/Replace;)V
    .registers 2

    .line 90
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Replace$NestedString;->this$0:Lorg/apache/tools/ant/taskdefs/Replace;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 92
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Replace$NestedString;->expandProperties:Z

    .line 93
    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1}, Ljava/lang/StringBuffer;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Replace$NestedString;->buf:Ljava/lang/StringBuffer;

    return-void
.end method


# virtual methods
.method public addText(Ljava/lang/String;)V
    .registers 3

    .line 116
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$NestedString;->buf:Ljava/lang/StringBuffer;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    return-void
.end method

.method public getText()Ljava/lang/String;
    .registers 3

    .line 123
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$NestedString;->buf:Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    .line 124
    iget-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/Replace$NestedString;->expandProperties:Z

    if-eqz v1, :cond_14

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Replace$NestedString;->this$0:Lorg/apache/tools/ant/taskdefs/Replace;

    invoke-virtual {v1}, Lorg/apache/tools/ant/taskdefs/Replace;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/apache/tools/ant/Project;->replaceProperties(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_14
    return-object v0
.end method

.method public setExpandProperties(Z)V
    .registers 2

    .line 107
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Replace$NestedString;->expandProperties:Z

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.Replace.Replacefilter (org.apache.tools.ant.taskdefs.Replace$Replacefilter)
.class public Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;
.super Ljava/lang/Object;
.source "Replace.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/Replace;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "Replacefilter"
.end annotation


# instance fields
.field private inputBuffer:Ljava/lang/StringBuffer;

.field private outputBuffer:Ljava/lang/StringBuffer;

.field private property:Ljava/lang/String;

.field private replaceValue:Ljava/lang/String;

.field final synthetic this$0:Lorg/apache/tools/ant/taskdefs/Replace;

.field private token:Lorg/apache/tools/ant/taskdefs/Replace$NestedString;

.field private value:Lorg/apache/tools/ant/taskdefs/Replace$NestedString;


# direct methods
.method public constructor <init>(Lorg/apache/tools/ant/taskdefs/Replace;)V
    .registers 2

    .line 131
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->this$0:Lorg/apache/tools/ant/taskdefs/Replace;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 138
    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1}, Ljava/lang/StringBuffer;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->outputBuffer:Ljava/lang/StringBuffer;

    return-void
.end method

.method private replace()I
    .registers 8

    .line 332
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->getToken()Ljava/lang/String;

    move-result-object v0

    .line 333
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->inputBuffer:Ljava/lang/StringBuffer;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->indexOf(Ljava/lang/String;)I

    move-result v1

    .line 335
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    .line 336
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->replaceValue:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, -0x1

    :goto_15
    if-ltz v1, :cond_2e

    .line 338
    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->inputBuffer:Ljava/lang/StringBuffer;

    add-int v5, v1, v2

    iget-object v6, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->replaceValue:Ljava/lang/String;

    invoke-virtual {v4, v1, v5, v6}, Ljava/lang/StringBuffer;->replace(IILjava/lang/String;)Ljava/lang/StringBuffer;

    add-int v4, v1, v3

    .line 340
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->inputBuffer:Ljava/lang/StringBuffer;

    invoke-virtual {v1, v0, v4}, Ljava/lang/StringBuffer;->indexOf(Ljava/lang/String;I)I

    move-result v1

    .line 341
    iget-object v5, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->this$0:Lorg/apache/tools/ant/taskdefs/Replace;

    invoke-static {v5}, Lorg/apache/tools/ant/taskdefs/Replace;->access$304(Lorg/apache/tools/ant/taskdefs/Replace;)I

    goto :goto_15

    :cond_2e
    return v4
.end method


# virtual methods
.method public createReplaceToken()Lorg/apache/tools/ant/taskdefs/Replace$NestedString;
    .registers 3

    .line 256
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->token:Lorg/apache/tools/ant/taskdefs/Replace$NestedString;

    if-nez v0, :cond_d

    .line 257
    new-instance v0, Lorg/apache/tools/ant/taskdefs/Replace$NestedString;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->this$0:Lorg/apache/tools/ant/taskdefs/Replace;

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/taskdefs/Replace$NestedString;-><init>(Lorg/apache/tools/ant/taskdefs/Replace;)V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->token:Lorg/apache/tools/ant/taskdefs/Replace$NestedString;

    .line 259
    :cond_d
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->token:Lorg/apache/tools/ant/taskdefs/Replace$NestedString;

    return-object v0
.end method

.method public createReplaceValue()Lorg/apache/tools/ant/taskdefs/Replace$NestedString;
    .registers 3

    .line 268
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->value:Lorg/apache/tools/ant/taskdefs/Replace$NestedString;

    if-nez v0, :cond_d

    .line 269
    new-instance v0, Lorg/apache/tools/ant/taskdefs/Replace$NestedString;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->this$0:Lorg/apache/tools/ant/taskdefs/Replace;

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/taskdefs/Replace$NestedString;-><init>(Lorg/apache/tools/ant/taskdefs/Replace;)V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->value:Lorg/apache/tools/ant/taskdefs/Replace$NestedString;

    .line 271
    :cond_d
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->value:Lorg/apache/tools/ant/taskdefs/Replace$NestedString;

    return-object v0
.end method

.method flush()V
    .registers 4

    .line 321
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->replace()I

    .line 322
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->outputBuffer:Ljava/lang/StringBuffer;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->inputBuffer:Ljava/lang/StringBuffer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/StringBuffer;)Ljava/lang/StringBuffer;

    .line 323
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->inputBuffer:Ljava/lang/StringBuffer;

    const/4 v1, 0x0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->length()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuffer;->delete(II)Ljava/lang/StringBuffer;

    return-void
.end method

.method getOutputBuffer()Ljava/lang/StringBuffer;
    .registers 2

    .line 280
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->outputBuffer:Ljava/lang/StringBuffer;

    return-object v0
.end method

.method public getProperty()Ljava/lang/String;
    .registers 2

    .line 247
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->property:Ljava/lang/String;

    return-object v0
.end method

.method public getReplaceValue()Ljava/lang/String;
    .registers 3

    .line 186
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->property:Ljava/lang/String;

    if-eqz v0, :cond_11

    .line 187
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->this$0:Lorg/apache/tools/ant/taskdefs/Replace;

    invoke-static {v0}, Lorg/apache/tools/ant/taskdefs/Replace;->access$100(Lorg/apache/tools/ant/taskdefs/Replace;)Ljava/util/Properties;

    move-result-object v0

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->property:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 189
    :cond_11
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->value:Lorg/apache/tools/ant/taskdefs/Replace$NestedString;

    if-eqz v0, :cond_1a

    .line 190
    invoke-virtual {v0}, Lorg/apache/tools/ant/taskdefs/Replace$NestedString;->getText()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 192
    :cond_1a
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->this$0:Lorg/apache/tools/ant/taskdefs/Replace;

    invoke-static {v0}, Lorg/apache/tools/ant/taskdefs/Replace;->access$200(Lorg/apache/tools/ant/taskdefs/Replace;)Lorg/apache/tools/ant/taskdefs/Replace$NestedString;

    move-result-object v0

    if-eqz v0, :cond_2d

    .line 193
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->this$0:Lorg/apache/tools/ant/taskdefs/Replace;

    invoke-static {v0}, Lorg/apache/tools/ant/taskdefs/Replace;->access$200(Lorg/apache/tools/ant/taskdefs/Replace;)Lorg/apache/tools/ant/taskdefs/Replace$NestedString;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/taskdefs/Replace$NestedString;->getText()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_2d
    const-string v0, ""

    return-object v0
.end method

.method public getToken()Ljava/lang/String;
    .registers 2

    .line 212
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->token:Lorg/apache/tools/ant/taskdefs/Replace$NestedString;

    invoke-virtual {v0}, Lorg/apache/tools/ant/taskdefs/Replace$NestedString;->getText()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getValue()Ljava/lang/String;
    .registers 2

    .line 229
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->value:Lorg/apache/tools/ant/taskdefs/Replace$NestedString;

    invoke-virtual {v0}, Lorg/apache/tools/ant/taskdefs/Replace$NestedString;->getText()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method process()Z
    .registers 5

    .line 304
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->getToken()Ljava/lang/String;

    move-result-object v0

    .line 305
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->inputBuffer:Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->length()I

    move-result v1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x0

    if-le v1, v2, :cond_36

    .line 306
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->replace()I

    move-result v1

    .line 307
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->inputBuffer:Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->length()I

    move-result v2

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v2, v0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 308
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->outputBuffer:Ljava/lang/StringBuffer;

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->inputBuffer:Ljava/lang/StringBuffer;

    invoke-virtual {v2, v3, v0}, Ljava/lang/StringBuffer;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 309
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->inputBuffer:Ljava/lang/StringBuffer;

    invoke-virtual {v1, v3, v0}, Ljava/lang/StringBuffer;->delete(II)Ljava/lang/StringBuffer;

    const/4 v0, 0x1

    return v0

    :cond_36
    return v3
.end method

.method setInputBuffer(Ljava/lang/StringBuffer;)V
    .registers 2

    .line 292
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->inputBuffer:Ljava/lang/StringBuffer;

    return-void
.end method

.method public setProperty(Ljava/lang/String;)V
    .registers 2

    .line 238
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->property:Ljava/lang/String;

    return-void
.end method

.method public setToken(Ljava/lang/String;)V
    .registers 3

    .line 204
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->createReplaceToken()Lorg/apache/tools/ant/taskdefs/Replace$NestedString;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/taskdefs/Replace$NestedString;->addText(Ljava/lang/String;)V

    return-void
.end method

.method public setValue(Ljava/lang/String;)V
    .registers 3

    .line 221
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->createReplaceValue()Lorg/apache/tools/ant/taskdefs/Replace$NestedString;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/taskdefs/Replace$NestedString;->addText(Ljava/lang/String;)V

    return-void
.end method

.method public validate()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 146
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->token:Lorg/apache/tools/ant/taskdefs/Replace$NestedString;

    if-eqz v0, :cond_76

    .line 151
    invoke-virtual {v0}, Lorg/apache/tools/ant/taskdefs/Replace$NestedString;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_6e

    .line 157
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->value:Lorg/apache/tools/ant/taskdefs/Replace$NestedString;

    if-eqz v0, :cond_1f

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->property:Ljava/lang/String;

    if-nez v0, :cond_17

    goto :goto_1f

    .line 158
    :cond_17
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Either value or property can be specified, but a replacefilter element cannot have both."

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 162
    :cond_1f
    :goto_1f
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->property:Ljava/lang/String;

    if-eqz v0, :cond_67

    .line 164
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->this$0:Lorg/apache/tools/ant/taskdefs/Replace;

    invoke-static {v0}, Lorg/apache/tools/ant/taskdefs/Replace;->access$000(Lorg/apache/tools/ant/taskdefs/Replace;)Lorg/apache/tools/ant/types/Resource;

    move-result-object v0

    if-eqz v0, :cond_5f

    .line 170
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->this$0:Lorg/apache/tools/ant/taskdefs/Replace;

    invoke-static {v0}, Lorg/apache/tools/ant/taskdefs/Replace;->access$100(Lorg/apache/tools/ant/taskdefs/Replace;)Ljava/util/Properties;

    move-result-object v0

    if-eqz v0, :cond_42

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->this$0:Lorg/apache/tools/ant/taskdefs/Replace;

    .line 171
    invoke-static {v0}, Lorg/apache/tools/ant/taskdefs/Replace;->access$100(Lorg/apache/tools/ant/taskdefs/Replace;)Ljava/util/Properties;

    move-result-object v0

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->property:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_42

    goto :goto_67

    .line 172
    :cond_42
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->property:Ljava/lang/String;

    aput-object v3, v1, v2

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->this$0:Lorg/apache/tools/ant/taskdefs/Replace;

    .line 174
    invoke-static {v2}, Lorg/apache/tools/ant/taskdefs/Replace;->access$000(Lorg/apache/tools/ant/taskdefs/Replace;)Lorg/apache/tools/ant/types/Resource;

    move-result-object v2

    invoke-virtual {v2}, Lorg/apache/tools/ant/types/Resource;->getName()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v1, v3

    const-string v2, "property \"%s\" was not found in %s"

    invoke-direct {v0, v2, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    .line 165
    :cond_5f
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "The replacefilter\'s property attribute can only be used with the replacetask\'s propertyFile/Resource attribute."

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 178
    :cond_67
    :goto_67
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->getReplaceValue()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->replaceValue:Ljava/lang/String;

    return-void

    .line 152
    :cond_6e
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "The token must not be an empty string."

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 147
    :cond_76
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "token is a mandatory for replacefilter."

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

###### Class org.apache.tools.ant.taskdefs.Replace$$ExternalSyntheticLambda0 (org.apache.tools.ant.taskdefs.Replace$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/Replace$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;

    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->flush()V

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.Replace$$ExternalSyntheticLambda1 (org.apache.tools.ant.taskdefs.Replace$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/Replace$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/ToIntFunction;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final applyAsInt(Ljava/lang/Object;)I
    .registers 2

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lorg/apache/tools/ant/taskdefs/Replace;->$r8$lambda$2meHZb4xNfJvZgNK9a664xdOtcM(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

###### Class org.apache.tools.ant.taskdefs.Replace$$ExternalSyntheticLambda2 (org.apache.tools.ant.taskdefs.Replace$$ExternalSyntheticLambda2)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/Replace$$ExternalSyntheticLambda2;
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

    check-cast p1, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;

    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->process()Z

    move-result p1

    return p1
.end method

###### Class org.apache.tools.ant.taskdefs.Replace$$ExternalSyntheticLambda3 (org.apache.tools.ant.taskdefs.Replace$$ExternalSyntheticLambda3)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/Replace$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lorg/apache/tools/ant/taskdefs/Replace;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/tools/ant/taskdefs/Replace;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Replace$$ExternalSyntheticLambda3;->f$0:Lorg/apache/tools/ant/taskdefs/Replace;

    iput-object p2, p0, Lorg/apache/tools/ant/taskdefs/Replace$$ExternalSyntheticLambda3;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 4

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$$ExternalSyntheticLambda3;->f$0:Lorg/apache/tools/ant/taskdefs/Replace;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Replace$$ExternalSyntheticLambda3;->f$1:Ljava/lang/String;

    check-cast p1, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;

    invoke-virtual {v0, v1, p1}, Lorg/apache/tools/ant/taskdefs/Replace;->lambda$logFilterChain$1$org-apache-tools-ant-taskdefs-Replace(Ljava/lang/String;Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;)V

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.Replace$$ExternalSyntheticLambda4 (org.apache.tools.ant.taskdefs.Replace$$ExternalSyntheticLambda4)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/Replace$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;

    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->validate()V

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.Replace$$ExternalSyntheticLambda5 (org.apache.tools.ant.taskdefs.Replace$$ExternalSyntheticLambda5)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/Replace$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lorg/apache/tools/ant/taskdefs/Replace;

.field public final synthetic f$1:Ljava/util/Properties;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/tools/ant/taskdefs/Replace;Ljava/util/Properties;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Replace$$ExternalSyntheticLambda5;->f$0:Lorg/apache/tools/ant/taskdefs/Replace;

    iput-object p2, p0, Lorg/apache/tools/ant/taskdefs/Replace$$ExternalSyntheticLambda5;->f$1:Ljava/util/Properties;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 4

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$$ExternalSyntheticLambda5;->f$0:Lorg/apache/tools/ant/taskdefs/Replace;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Replace$$ExternalSyntheticLambda5;->f$1:Ljava/util/Properties;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lorg/apache/tools/ant/taskdefs/Replace;->lambda$execute$0$org-apache-tools-ant-taskdefs-Replace(Ljava/util/Properties;Ljava/lang/String;)V

    return-void
.end method
