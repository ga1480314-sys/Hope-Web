###### Class org.apache.tools.ant.taskdefs.Get (org.apache.tools.ant.taskdefs.Get)
.class public Lorg/apache/tools/ant/taskdefs/Get;
.super Lorg/apache/tools/ant/Task;
.source "Get.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/taskdefs/Get$VerboseProgress;,
        Lorg/apache/tools/ant/taskdefs/Get$DownloadProgress;,
        Lorg/apache/tools/ant/taskdefs/Get$NullProgress;,
        Lorg/apache/tools/ant/taskdefs/Get$GetThread;,
        Lorg/apache/tools/ant/taskdefs/Get$Base64Converter;
    }
.end annotation


# static fields
.field private static final BIG_BUFFER_SIZE:I = 0x19000

.field private static final DEFAULT_AGENT_PREFIX:Ljava/lang/String; = "Apache Ant"

.field private static final DOTS_PER_LINE:I = 0x32

.field private static final FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

.field private static final GZIP_CONTENT_ENCODING:Ljava/lang/String; = "gzip"

.field private static final HTTP:Ljava/lang/String; = "http"

.field private static final HTTPS:Ljava/lang/String; = "https"

.field private static final HTTP_MOVED_TEMP:I = 0x133

.field private static final NUMBER_RETRIES:I = 0x3

.field private static final REDIRECT_LIMIT:I = 0x19


# instance fields
.field private authenticateOnRedirect:Z

.field private destination:Ljava/io/File;

.field private headers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private httpUseCaches:Z

.field private ignoreErrors:Z

.field private mapperElement:Lorg/apache/tools/ant/types/Mapper;

.field private maxTime:J

.field private numberRetries:I

.field private pword:Ljava/lang/String;

.field private quiet:Z

.field private skipExisting:Z

.field private final sources:Lorg/apache/tools/ant/types/resources/Resources;

.field private tryGzipEncoding:Z

.field private uname:Ljava/lang/String;

.field private useTimestamp:Z

.field private userAgent:Ljava/lang/String;

.field private verbose:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 65
    invoke-static {}, Lorg/apache/tools/ant/util/FileUtils;->getFileUtils()Lorg/apache/tools/ant/util/FileUtils;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/taskdefs/Get;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    return-void
.end method

.method public constructor <init>()V
    .registers 5

    .line 61
    invoke-direct {p0}, Lorg/apache/tools/ant/Task;-><init>()V

    .line 77
    new-instance v0, Lorg/apache/tools/ant/types/resources/Resources;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/resources/Resources;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Get;->sources:Lorg/apache/tools/ant/types/resources/Resources;

    const/4 v0, 0x0

    .line 79
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Get;->verbose:Z

    .line 80
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Get;->quiet:Z

    .line 81
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Get;->useTimestamp:Z

    .line 82
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Get;->ignoreErrors:Z

    const/4 v1, 0x0

    .line 83
    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/Get;->uname:Ljava/lang/String;

    .line 84
    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/Get;->pword:Ljava/lang/String;

    .line 85
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Get;->authenticateOnRedirect:Z

    const-wide/16 v2, 0x0

    .line 86
    iput-wide v2, p0, Lorg/apache/tools/ant/taskdefs/Get;->maxTime:J

    const/4 v2, 0x3

    .line 87
    iput v2, p0, Lorg/apache/tools/ant/taskdefs/Get;->numberRetries:I

    .line 88
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Get;->skipExisting:Z

    const/4 v2, 0x1

    .line 89
    iput-boolean v2, p0, Lorg/apache/tools/ant/taskdefs/Get;->httpUseCaches:Z

    .line 90
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Get;->tryGzipEncoding:Z

    .line 91
    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/Get;->mapperElement:Lorg/apache/tools/ant/types/Mapper;

    .line 92
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Apache Ant/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 95
    invoke-static {}, Lorg/apache/tools/ant/Main;->getShortAntVersion()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ant.http.agent"

    .line 93
    invoke-static {v1, v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Get;->userAgent:Ljava/lang/String;

    .line 98
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Get;->headers:Ljava/util/Map;

    return-void
.end method

.method static synthetic access$000(Lorg/apache/tools/ant/taskdefs/Get;)Ljava/lang/String;
    .registers 1

    .line 61
    iget-object p0, p0, Lorg/apache/tools/ant/taskdefs/Get;->uname:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$100(Lorg/apache/tools/ant/taskdefs/Get;)Ljava/lang/String;
    .registers 1

    .line 61
    iget-object p0, p0, Lorg/apache/tools/ant/taskdefs/Get;->pword:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1000()Lorg/apache/tools/ant/util/FileUtils;
    .registers 1

    .line 61
    sget-object v0, Lorg/apache/tools/ant/taskdefs/Get;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    return-object v0
.end method

.method static synthetic access$200(Lorg/apache/tools/ant/taskdefs/Get;)Z
    .registers 1

    .line 61
    iget-boolean p0, p0, Lorg/apache/tools/ant/taskdefs/Get;->useTimestamp:Z

    return p0
.end method

.method static synthetic access$300(Lorg/apache/tools/ant/taskdefs/Get;)Z
    .registers 1

    .line 61
    iget-boolean p0, p0, Lorg/apache/tools/ant/taskdefs/Get;->ignoreErrors:Z

    return p0
.end method

.method static synthetic access$400(Lorg/apache/tools/ant/taskdefs/Get;)Z
    .registers 1

    .line 61
    iget-boolean p0, p0, Lorg/apache/tools/ant/taskdefs/Get;->tryGzipEncoding:Z

    return p0
.end method

.method static synthetic access$500(Lorg/apache/tools/ant/taskdefs/Get;)Ljava/util/Map;
    .registers 1

    .line 61
    iget-object p0, p0, Lorg/apache/tools/ant/taskdefs/Get;->headers:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$600(Lorg/apache/tools/ant/taskdefs/Get;)Z
    .registers 1

    .line 61
    iget-boolean p0, p0, Lorg/apache/tools/ant/taskdefs/Get;->httpUseCaches:Z

    return p0
.end method

.method static synthetic access$700(Lorg/apache/tools/ant/taskdefs/Get;)Z
    .registers 1

    .line 61
    iget-boolean p0, p0, Lorg/apache/tools/ant/taskdefs/Get;->authenticateOnRedirect:Z

    return p0
.end method

.method static synthetic access$800(Lorg/apache/tools/ant/taskdefs/Get;)I
    .registers 1

    .line 61
    iget p0, p0, Lorg/apache/tools/ant/taskdefs/Get;->numberRetries:I

    return p0
.end method

.method static synthetic access$900(Lorg/apache/tools/ant/taskdefs/Get;)Z
    .registers 1

    .line 61
    iget-boolean p0, p0, Lorg/apache/tools/ant/taskdefs/Get;->verbose:Z

    return p0
.end method

.method private checkAttributes()V
    .registers 4

    .line 277
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Get;->userAgent:Ljava/lang/String;

    if-eqz v0, :cond_c5

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_c5

    .line 281
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Get;->sources:Lorg/apache/tools/ant/types/resources/Resources;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/Resources;->size()I

    move-result v0

    if-eqz v0, :cond_b9

    .line 285
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Get;->sources:Lorg/apache/tools/ant/types/resources/Resources;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/Resources;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/apache/tools/ant/types/Resource;

    .line 286
    const-class v2, Lorg/apache/tools/ant/types/resources/URLProvider;

    invoke-virtual {v1, v2}, Lorg/apache/tools/ant/types/Resource;->as(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/apache/tools/ant/types/resources/URLProvider;

    if-eqz v1, :cond_33

    goto :goto_1c

    .line 288
    :cond_33
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Only URLProvider resources are supported"

    .line 289
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Get;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v0

    .line 293
    :cond_3f
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Get;->destination:Ljava/io/File;

    if-eqz v0, :cond_ad

    .line 297
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_67

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Get;->sources:Lorg/apache/tools/ant/types/resources/Resources;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/Resources;->size()I

    move-result v0

    if-le v0, v1, :cond_67

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Get;->destination:Ljava/io/File;

    .line 298
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_5b

    goto :goto_67

    .line 299
    :cond_5b
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "The specified destination is not a directory"

    .line 300
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Get;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v0

    .line 303
    :cond_67
    :goto_67
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Get;->destination:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_97

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Get;->destination:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->canWrite()Z

    move-result v0

    if-eqz v0, :cond_78

    goto :goto_97

    .line 304
    :cond_78
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Can\'t write to "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Get;->destination:Ljava/io/File;

    .line 305
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 306
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Get;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v0

    .line 309
    :cond_97
    :goto_97
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Get;->sources:Lorg/apache/tools/ant/types/resources/Resources;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/Resources;->size()I

    move-result v0

    if-le v0, v1, :cond_ac

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Get;->destination:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_ac

    .line 310
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Get;->destination:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    :cond_ac
    return-void

    .line 294
    :cond_ad
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "dest attribute is required"

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Get;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v0

    .line 282
    :cond_b9
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "at least one source is required"

    .line 283
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Get;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v0

    .line 278
    :cond_c5
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "userAgent may not be null or empty"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static isMoved(I)Z
    .registers 2

    const/16 v0, 0x12d

    if-eq p0, v0, :cond_13

    const/16 v0, 0x12e

    if-eq p0, v0, :cond_13

    const/16 v0, 0x12f

    if-eq p0, v0, :cond_13

    const/16 v0, 0x133

    if-ne p0, v0, :cond_11

    goto :goto_13

    :cond_11
    const/4 p0, 0x0

    goto :goto_14

    :cond_13
    :goto_13
    const/4 p0, 0x1

    :goto_14
    return p0
.end method


# virtual methods
.method public add(Lorg/apache/tools/ant/types/ResourceCollection;)V
    .registers 3

    .line 329
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Get;->sources:Lorg/apache/tools/ant/types/resources/Resources;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/resources/Resources;->add(Lorg/apache/tools/ant/types/ResourceCollection;)V

    return-void
.end method

.method public add(Lorg/apache/tools/ant/util/FileNameMapper;)V
    .registers 3

    .line 537
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Get;->createMapper()Lorg/apache/tools/ant/types/Mapper;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/Mapper;->add(Lorg/apache/tools/ant/util/FileNameMapper;)V

    return-void
.end method

.method public addConfiguredHeader(Lorg/apache/tools/ant/taskdefs/email/Header;)V
    .registers 4

    if-eqz p1, :cond_1b

    .line 508
    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/email/Header;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/apache/tools/ant/util/StringUtils;->trimToNull(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 509
    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/email/Header;->getValue()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/apache/tools/ant/util/StringUtils;->trimToNull(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz v0, :cond_1b

    if-eqz p1, :cond_1b

    .line 511
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Get;->headers:Ljava/util/Map;

    invoke-interface {v1, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1b
    return-void
.end method

.method public createMapper()Lorg/apache/tools/ant/types/Mapper;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 523
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Get;->mapperElement:Lorg/apache/tools/ant/types/Mapper;

    if-nez v0, :cond_10

    .line 527
    new-instance v0, Lorg/apache/tools/ant/types/Mapper;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Get;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/types/Mapper;-><init>(Lorg/apache/tools/ant/Project;)V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Get;->mapperElement:Lorg/apache/tools/ant/types/Mapper;

    return-object v0

    .line 524
    :cond_10
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Cannot define more than one mapper"

    .line 525
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Get;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v0
.end method

.method public doGet(ILorg/apache/tools/ant/taskdefs/Get$DownloadProgress;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 183
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Get;->checkAttributes()V

    .line 184
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Get;->sources:Lorg/apache/tools/ant/types/resources/Resources;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/Resources;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/Resource;

    const-class v1, Lorg/apache/tools/ant/types/resources/URLProvider;

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/Resource;->as(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/resources/URLProvider;

    invoke-interface {v0}, Lorg/apache/tools/ant/types/resources/URLProvider;->getURL()Ljava/net/URL;

    move-result-object v0

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Get;->destination:Ljava/io/File;

    invoke-virtual {p0, v0, v1, p1, p2}, Lorg/apache/tools/ant/taskdefs/Get;->doGet(Ljava/net/URL;Ljava/io/File;ILorg/apache/tools/ant/taskdefs/Get$DownloadProgress;)Z

    move-result p1

    return p1
.end method

.method public doGet(Ljava/net/URL;Ljava/io/File;ILorg/apache/tools/ant/taskdefs/Get$DownloadProgress;)Z
    .registers 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object v10, p0

    move/from16 v8, p3

    .line 210
    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v11, 0x1

    if-eqz v0, :cond_25

    iget-boolean v0, v10, Lorg/apache/tools/ant/taskdefs/Get;->skipExisting:Z

    if-eqz v0, :cond_25

    .line 211
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Destination already exists (skipping): "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 212
    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 211
    invoke-virtual {p0, v0, v8}, Lorg/apache/tools/ant/taskdefs/Get;->log(Ljava/lang/String;I)V

    return v11

    :cond_25
    if-nez p4, :cond_2e

    .line 218
    new-instance v0, Lorg/apache/tools/ant/taskdefs/Get$NullProgress;

    invoke-direct {v0}, Lorg/apache/tools/ant/taskdefs/Get$NullProgress;-><init>()V

    move-object v7, v0

    goto :goto_30

    :cond_2e
    move-object/from16 v7, p4

    .line 220
    :goto_30
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Getting: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object v2, p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, v8}, Lorg/apache/tools/ant/taskdefs/Get;->log(Ljava/lang/String;I)V

    .line 221
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "To: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, v8}, Lorg/apache/tools/ant/taskdefs/Get;->log(Ljava/lang/String;I)V

    .line 227
    iget-boolean v0, v10, Lorg/apache/tools/ant/taskdefs/Get;->useTimestamp:Z

    const/4 v12, 0x0

    if-eqz v0, :cond_8a

    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_8a

    .line 228
    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    .line 229
    iget-boolean v3, v10, Lorg/apache/tools/ant/taskdefs/Get;->verbose:Z

    if-eqz v3, :cond_87

    .line 230
    new-instance v3, Ljava/util/Date;

    invoke-direct {v3, v0, v1}, Ljava/util/Date;-><init>(J)V

    .line 231
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "local file date : "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/util/Date;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3, v8}, Lorg/apache/tools/ant/taskdefs/Get;->log(Ljava/lang/String;I)V

    :cond_87
    move-wide v5, v0

    move v4, v11

    goto :goto_8e

    :cond_8a
    const-wide/16 v0, 0x0

    move-wide v5, v0

    move v4, v12

    .line 236
    :goto_8e
    new-instance v13, Lorg/apache/tools/ant/taskdefs/Get$GetThread;

    iget-object v9, v10, Lorg/apache/tools/ant/taskdefs/Get;->userAgent:Ljava/lang/String;

    move-object v0, v13

    move-object v1, p0

    move-object v2, p1

    move-object/from16 v3, p2

    move/from16 v8, p3

    invoke-direct/range {v0 .. v9}, Lorg/apache/tools/ant/taskdefs/Get$GetThread;-><init>(Lorg/apache/tools/ant/taskdefs/Get;Ljava/net/URL;Ljava/io/File;ZJLorg/apache/tools/ant/taskdefs/Get$DownloadProgress;ILjava/lang/String;)V

    .line 239
    invoke-virtual {v13, v11}, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->setDaemon(Z)V

    .line 240
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Get;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    invoke-virtual {v0, v13, p0}, Lorg/apache/tools/ant/Project;->registerThreadTask(Ljava/lang/Thread;Lorg/apache/tools/ant/Task;)V

    .line 241
    invoke-virtual {v13}, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->start()V

    .line 243
    :try_start_a9
    iget-wide v0, v10, Lorg/apache/tools/ant/taskdefs/Get;->maxTime:J

    const-wide/16 v2, 0x3e8

    mul-long/2addr v0, v2

    invoke-virtual {v13, v0, v1}, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->join(J)V
    :try_end_b1
    .catch Ljava/lang/InterruptedException; {:try_start_a9 .. :try_end_b1} :catch_b2

    goto :goto_b8

    :catch_b2
    const-string v0, "interrupted waiting for GET to finish"

    const/4 v1, 0x3

    .line 245
    invoke-virtual {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/Get;->log(Ljava/lang/String;I)V

    .line 249
    :goto_b8
    invoke-virtual {v13}, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_ea

    .line 250
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "The GET operation took longer than "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, v10, Lorg/apache/tools/ant/taskdefs/Get;->maxTime:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " seconds, stopping it."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 252
    iget-boolean v1, v10, Lorg/apache/tools/ant/taskdefs/Get;->ignoreErrors:Z

    if-eqz v1, :cond_dc

    .line 253
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/taskdefs/Get;->log(Ljava/lang/String;)V

    .line 255
    :cond_dc
    invoke-virtual {v13}, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->closeStreams()V

    .line 256
    iget-boolean v1, v10, Lorg/apache/tools/ant/taskdefs/Get;->ignoreErrors:Z

    if-eqz v1, :cond_e4

    return v12

    .line 257
    :cond_e4
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 262
    :cond_ea
    invoke-virtual {v13}, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->wasSuccessful()Z

    move-result v0

    return v0
.end method

.method public execute()V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 107
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Get;->checkAttributes()V

    .line 109
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Get;->sources:Lorg/apache/tools/ant/types/resources/Resources;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/Resources;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_102

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/apache/tools/ant/types/Resource;

    .line 110
    const-class v2, Lorg/apache/tools/ant/types/resources/URLProvider;

    invoke-virtual {v1, v2}, Lorg/apache/tools/ant/types/Resource;->as(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/apache/tools/ant/types/resources/URLProvider;

    .line 111
    invoke-interface {v2}, Lorg/apache/tools/ant/types/resources/URLProvider;->getURL()Ljava/net/URL;

    move-result-object v2

    .line 113
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/Get;->destination:Ljava/io/File;

    .line 114
    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_c2

    .line 115
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/Get;->mapperElement:Lorg/apache/tools/ant/types/Mapper;

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-nez v3, :cond_5b

    .line 116
    invoke-virtual {v2}, Ljava/net/URL;->getPath()Ljava/lang/String;

    move-result-object v1

    const-string v3, "/"

    .line 117
    invoke-virtual {v1, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_44

    .line 118
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    sub-int/2addr v3, v5

    invoke-virtual {v1, v4, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    :cond_44
    const/16 v3, 0x2f

    .line 120
    invoke-virtual {v1, v3}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v3

    const/4 v4, -0x1

    if-le v3, v4, :cond_53

    add-int/lit8 v3, v3, 0x1

    .line 122
    invoke-virtual {v1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 124
    :cond_53
    new-instance v3, Ljava/io/File;

    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/Get;->destination:Ljava/io/File;

    invoke-direct {v3, v4, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    goto :goto_c2

    .line 126
    :cond_5b
    invoke-virtual {v3}, Lorg/apache/tools/ant/types/Mapper;->getImplementation()Lorg/apache/tools/ant/util/FileNameMapper;

    move-result-object v3

    .line 127
    invoke-virtual {v2}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v3, v6}, Lorg/apache/tools/ant/util/FileNameMapper;->mapFileName(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    const-string v6, "skipping "

    if-nez v3, :cond_82

    .line 129
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " - mapper can\'t handle it"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1, v5}, Lorg/apache/tools/ant/taskdefs/Get;->log(Ljava/lang/String;I)V

    goto :goto_9

    .line 133
    :cond_82
    array-length v7, v3

    if-nez v7, :cond_9d

    .line 134
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " - mapper returns no file name"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1, v5}, Lorg/apache/tools/ant/taskdefs/Get;->log(Ljava/lang/String;I)V

    goto/16 :goto_9

    .line 138
    :cond_9d
    array-length v7, v3

    if-le v7, v5, :cond_b8

    .line 139
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " - mapper returns multiple file names"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1, v5}, Lorg/apache/tools/ant/taskdefs/Get;->log(Ljava/lang/String;I)V

    goto/16 :goto_9

    .line 143
    :cond_b8
    new-instance v1, Ljava/io/File;

    iget-object v5, p0, Lorg/apache/tools/ant/taskdefs/Get;->destination:Ljava/io/File;

    aget-object v3, v3, v4

    invoke-direct {v1, v5, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v3, v1

    .line 150
    :cond_c2
    :goto_c2
    iget-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/Get;->verbose:Z

    if-eqz v1, :cond_ce

    .line 151
    new-instance v1, Lorg/apache/tools/ant/taskdefs/Get$VerboseProgress;

    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-direct {v1, v4}, Lorg/apache/tools/ant/taskdefs/Get$VerboseProgress;-><init>(Ljava/io/PrintStream;)V

    goto :goto_cf

    :cond_ce
    const/4 v1, 0x0

    :goto_cf
    const/4 v4, 0x2

    .line 156
    :try_start_d0
    invoke-virtual {p0, v2, v3, v4, v1}, Lorg/apache/tools/ant/taskdefs/Get;->doGet(Ljava/net/URL;Ljava/io/File;ILorg/apache/tools/ant/taskdefs/Get$DownloadProgress;)Z
    :try_end_d3
    .catch Ljava/io/IOException; {:try_start_d0 .. :try_end_d3} :catch_d5

    goto/16 :goto_9

    :catch_d5
    move-exception v1

    .line 158
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Error getting "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " to "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lorg/apache/tools/ant/taskdefs/Get;->log(Ljava/lang/String;)V

    .line 159
    iget-boolean v2, p0, Lorg/apache/tools/ant/taskdefs/Get;->ignoreErrors:Z

    if-eqz v2, :cond_f8

    goto/16 :goto_9

    .line 160
    :cond_f8
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Get;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;Lorg/apache/tools/ant/Location;)V

    throw v0

    :cond_102
    return-void
.end method

.method public log(Ljava/lang/String;I)V
    .registers 4

    .line 267
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Get;->quiet:Z

    if-eqz v0, :cond_6

    if-gtz p2, :cond_9

    .line 268
    :cond_6
    invoke-super {p0, p1, p2}, Lorg/apache/tools/ant/Task;->log(Ljava/lang/String;I)V

    :cond_9
    return-void
.end method

.method public setAuthenticateOnRedirect(Z)V
    .registers 2

    .line 416
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Get;->authenticateOnRedirect:Z

    return-void
.end method

.method public setDest(Ljava/io/File;)V
    .registers 2

    .line 338
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Get;->destination:Ljava/io/File;

    return-void
.end method

.method public setHttpUseCaches(Z)V
    .registers 2

    .line 484
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Get;->httpUseCaches:Z

    return-void
.end method

.method public setIgnoreErrors(Z)V
    .registers 2

    .line 366
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Get;->ignoreErrors:Z

    return-void
.end method

.method public setMaxTime(J)V
    .registers 3

    .line 427
    iput-wide p1, p0, Lorg/apache/tools/ant/taskdefs/Get;->maxTime:J

    return-void
.end method

.method public setPassword(Ljava/lang/String;)V
    .registers 2

    .line 406
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Get;->pword:Ljava/lang/String;

    return-void
.end method

.method public setQuiet(Z)V
    .registers 2

    .line 357
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Get;->quiet:Z

    return-void
.end method

.method public setRetries(I)V
    .registers 4

    if-gtz p1, :cond_1b

    .line 442
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Setting retries to "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " will make the task not even try to reach the URI at all"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/Get;->log(Ljava/lang/String;I)V

    .line 446
    :cond_1b
    iput p1, p0, Lorg/apache/tools/ant/taskdefs/Get;->numberRetries:I

    return-void
.end method

.method public setSkipExisting(Z)V
    .registers 2

    .line 456
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Get;->skipExisting:Z

    return-void
.end method

.method public setSrc(Ljava/net/URL;)V
    .registers 3

    .line 320
    new-instance v0, Lorg/apache/tools/ant/types/resources/URLResource;

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/types/resources/URLResource;-><init>(Ljava/net/URL;)V

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/taskdefs/Get;->add(Lorg/apache/tools/ant/types/ResourceCollection;)V

    return-void
.end method

.method public setTryGzipEncoding(Z)V
    .registers 2

    .line 498
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Get;->tryGzipEncoding:Z

    return-void
.end method

.method public setUseTimestamp(Z)V
    .registers 2

    .line 388
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Get;->useTimestamp:Z

    return-void
.end method

.method public setUserAgent(Ljava/lang/String;)V
    .registers 2

    .line 469
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Get;->userAgent:Ljava/lang/String;

    return-void
.end method

.method public setUsername(Ljava/lang/String;)V
    .registers 2

    .line 397
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Get;->uname:Ljava/lang/String;

    return-void
.end method

.method public setVerbose(Z)V
    .registers 2

    .line 347
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Get;->verbose:Z

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.Get.Base64Converter (org.apache.tools.ant.taskdefs.Get$Base64Converter)
.class public Lorg/apache/tools/ant/taskdefs/Get$Base64Converter;
.super Lorg/apache/tools/ant/util/Base64Converter;
.source "Get.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/Get;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xc
    name = "Base64Converter"
.end annotation


# direct methods
.method protected constructor <init>()V
    .registers 1

    .line 543
    invoke-direct {p0}, Lorg/apache/tools/ant/util/Base64Converter;-><init>()V

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.Get.DownloadProgress (org.apache.tools.ant.taskdefs.Get$DownloadProgress)
.class public interface abstract Lorg/apache/tools/ant/taskdefs/Get$DownloadProgress;
.super Ljava/lang/Object;
.source "Get.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/Get;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "DownloadProgress"
.end annotation


# virtual methods
.method public abstract beginDownload()V
.end method

.method public abstract endDownload()V
.end method

.method public abstract onTick()V
.end method

###### Class org.apache.tools.ant.taskdefs.Get.GetThread (org.apache.tools.ant.taskdefs.Get$GetThread)
.class Lorg/apache/tools/ant/taskdefs/Get$GetThread;
.super Ljava/lang/Thread;
.source "Get.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/Get;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "GetThread"
.end annotation


# instance fields
.field private connection:Ljava/net/URLConnection;

.field private final dest:Ljava/io/File;

.field private exception:Lorg/apache/tools/ant/BuildException;

.field private final hasTimestamp:Z

.field private ioexception:Ljava/io/IOException;

.field private is:Ljava/io/InputStream;

.field private final logLevel:I

.field private os:Ljava/io/OutputStream;

.field private final progress:Lorg/apache/tools/ant/taskdefs/Get$DownloadProgress;

.field private redirections:I

.field private final source:Ljava/net/URL;

.field private success:Z

.field final synthetic this$0:Lorg/apache/tools/ant/taskdefs/Get;

.field private final timestamp:J

.field private userAgent:Ljava/lang/String;


# direct methods
.method constructor <init>(Lorg/apache/tools/ant/taskdefs/Get;Ljava/net/URL;Ljava/io/File;ZJLorg/apache/tools/ant/taskdefs/Get$DownloadProgress;ILjava/lang/String;)V
    .registers 11

    .line 676
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->this$0:Lorg/apache/tools/ant/taskdefs/Get;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    const/4 p1, 0x0

    .line 666
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->success:Z

    const/4 v0, 0x0

    .line 667
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->ioexception:Ljava/io/IOException;

    .line 668
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->exception:Lorg/apache/tools/ant/BuildException;

    .line 669
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->is:Ljava/io/InputStream;

    .line 670
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->os:Ljava/io/OutputStream;

    .line 672
    iput p1, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->redirections:I

    .line 677
    iput-object p2, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->source:Ljava/net/URL;

    .line 678
    iput-object p3, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->dest:Ljava/io/File;

    .line 679
    iput-boolean p4, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->hasTimestamp:Z

    .line 680
    iput-wide p5, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->timestamp:J

    .line 681
    iput-object p7, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->progress:Lorg/apache/tools/ant/taskdefs/Get$DownloadProgress;

    .line 682
    iput p8, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->logLevel:I

    .line 683
    iput-object p9, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->userAgent:Ljava/lang/String;

    return-void
.end method

.method private downloadFile()Z
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    .line 845
    :goto_2
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->this$0:Lorg/apache/tools/ant/taskdefs/Get;

    invoke-static {v2}, Lorg/apache/tools/ant/taskdefs/Get;->access$800(Lorg/apache/tools/ant/taskdefs/Get;)I

    move-result v2

    if-ge v1, v2, :cond_2d

    .line 850
    :try_start_a
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->connection:Ljava/net/URLConnection;

    invoke-virtual {v2}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    iput-object v2, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->is:Ljava/io/InputStream;
    :try_end_12
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_12} :catch_13

    goto :goto_2d

    :catch_13
    move-exception v2

    .line 853
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->this$0:Lorg/apache/tools/ant/taskdefs/Get;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Error opening connection "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget v4, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->logLevel:I

    invoke-virtual {v3, v2, v4}, Lorg/apache/tools/ant/taskdefs/Get;->log(Ljava/lang/String;I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 856
    :cond_2d
    :goto_2d
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->is:Ljava/io/InputStream;

    if-nez v1, :cond_83

    .line 857
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->this$0:Lorg/apache/tools/ant/taskdefs/Get;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Can\'t get "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->source:Ljava/net/URL;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " to "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v5, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->dest:Ljava/io/File;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget v5, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->logLevel:I

    invoke-virtual {v1, v2, v5}, Lorg/apache/tools/ant/taskdefs/Get;->log(Ljava/lang/String;I)V

    .line 858
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->this$0:Lorg/apache/tools/ant/taskdefs/Get;

    invoke-static {v1}, Lorg/apache/tools/ant/taskdefs/Get;->access$300(Lorg/apache/tools/ant/taskdefs/Get;)Z

    move-result v1

    if-eqz v1, :cond_5e

    return v0

    .line 861
    :cond_5e
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->source:Ljava/net/URL;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->dest:Ljava/io/File;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->this$0:Lorg/apache/tools/ant/taskdefs/Get;

    .line 862
    invoke-virtual {v2}, Lorg/apache/tools/ant/taskdefs/Get;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v0

    .line 865
    :cond_83
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->this$0:Lorg/apache/tools/ant/taskdefs/Get;

    invoke-static {v1}, Lorg/apache/tools/ant/taskdefs/Get;->access$400(Lorg/apache/tools/ant/taskdefs/Get;)Z

    move-result v1

    if-eqz v1, :cond_a2

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->connection:Ljava/net/URLConnection;

    .line 866
    invoke-virtual {v1}, Ljava/net/URLConnection;->getContentEncoding()Ljava/lang/String;

    move-result-object v1

    const-string v2, "gzip"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a2

    .line 867
    new-instance v1, Ljava/util/zip/GZIPInputStream;

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->is:Ljava/io/InputStream;

    invoke-direct {v1, v2}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V

    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->is:Ljava/io/InputStream;

    .line 870
    :cond_a2
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->dest:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v1

    new-array v2, v0, [Ljava/nio/file/OpenOption;

    invoke-static {v1, v2}, Ljava/nio/file/Files;->newOutputStream(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/io/OutputStream;

    move-result-object v1

    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->os:Ljava/io/OutputStream;

    .line 871
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->progress:Lorg/apache/tools/ant/taskdefs/Get$DownloadProgress;

    invoke-interface {v1}, Lorg/apache/tools/ant/taskdefs/Get$DownloadProgress;->beginDownload()V

    const v1, 0x19000

    :try_start_b8
    new-array v1, v1, [B

    .line 876
    :goto_ba
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->isInterrupted()Z

    move-result v2

    if-nez v2, :cond_d3

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->is:Ljava/io/InputStream;

    invoke-virtual {v2, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-ltz v2, :cond_d3

    .line 877
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->os:Ljava/io/OutputStream;

    invoke-virtual {v3, v1, v0, v2}, Ljava/io/OutputStream;->write([BII)V

    .line 878
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->progress:Lorg/apache/tools/ant/taskdefs/Get$DownloadProgress;

    invoke-interface {v2}, Lorg/apache/tools/ant/taskdefs/Get$DownloadProgress;->onTick()V

    goto :goto_ba

    .line 880
    :cond_d3
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->isInterrupted()Z

    move-result v0
    :try_end_d7
    .catchall {:try_start_b8 .. :try_end_d7} :catchall_f0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    .line 882
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->os:Ljava/io/OutputStream;

    invoke-static {v2}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/OutputStream;)V

    .line 883
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->is:Ljava/io/InputStream;

    invoke-static {v2}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/InputStream;)V

    if-nez v0, :cond_ea

    .line 889
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->dest:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 892
    :cond_ea
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->progress:Lorg/apache/tools/ant/taskdefs/Get$DownloadProgress;

    invoke-interface {v0}, Lorg/apache/tools/ant/taskdefs/Get$DownloadProgress;->endDownload()V

    return v1

    :catchall_f0
    move-exception v0

    .line 882
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->os:Ljava/io/OutputStream;

    invoke-static {v1}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/OutputStream;)V

    .line 883
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->is:Ljava/io/InputStream;

    invoke-static {v1}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/InputStream;)V

    .line 889
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->dest:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 891
    throw v0
.end method

.method private get()Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 699
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->source:Ljava/net/URL;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->this$0:Lorg/apache/tools/ant/taskdefs/Get;

    invoke-static {v1}, Lorg/apache/tools/ant/taskdefs/Get;->access$000(Lorg/apache/tools/ant/taskdefs/Get;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->this$0:Lorg/apache/tools/ant/taskdefs/Get;

    invoke-static {v2}, Lorg/apache/tools/ant/taskdefs/Get;->access$100(Lorg/apache/tools/ant/taskdefs/Get;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v0, v1, v2}, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->openConnection(Ljava/net/URL;Ljava/lang/String;Ljava/lang/String;)Ljava/net/URLConnection;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->connection:Ljava/net/URLConnection;

    if-nez v0, :cond_18

    const/4 v0, 0x0

    return v0

    .line 705
    :cond_18
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->downloadFile()Z

    move-result v0

    if-eqz v0, :cond_29

    .line 710
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->this$0:Lorg/apache/tools/ant/taskdefs/Get;

    invoke-static {v1}, Lorg/apache/tools/ant/taskdefs/Get;->access$200(Lorg/apache/tools/ant/taskdefs/Get;)Z

    move-result v1

    if-eqz v1, :cond_29

    .line 711
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->updateTimeStamp()V

    :cond_29
    return v0
.end method

.method private openConnection(Ljava/net/URL;Ljava/lang/String;Ljava/lang/String;)Ljava/net/URLConnection;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 753
    invoke-virtual {p1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    .line 756
    iget-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->hasTimestamp:Z

    if-eqz v1, :cond_d

    .line 757
    iget-wide v1, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->timestamp:J

    invoke-virtual {v0, v1, v2}, Ljava/net/URLConnection;->setIfModifiedSince(J)V

    :cond_d
    const-string v1, "User-Agent"

    .line 760
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->userAgent:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/net/URLConnection;->addRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    if-nez p2, :cond_18

    if-eqz p3, :cond_50

    .line 764
    :cond_18
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 769
    new-instance v2, Lorg/apache/tools/ant/taskdefs/Get$Base64Converter;

    invoke-direct {v2}, Lorg/apache/tools/ant/taskdefs/Get$Base64Converter;-><init>()V

    .line 770
    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    invoke-virtual {v2, v1}, Lorg/apache/tools/ant/taskdefs/Get$Base64Converter;->encode([B)Ljava/lang/String;

    move-result-object v1

    .line 771
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Basic "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Authorization"

    invoke-virtual {v0, v2, v1}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 774
    :cond_50
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->this$0:Lorg/apache/tools/ant/taskdefs/Get;

    invoke-static {v1}, Lorg/apache/tools/ant/taskdefs/Get;->access$400(Lorg/apache/tools/ant/taskdefs/Get;)Z

    move-result v1

    if-eqz v1, :cond_5f

    const-string v1, "Accept-Encoding"

    const-string v2, "gzip"

    .line 775
    invoke-virtual {v0, v1, v2}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 778
    :cond_5f
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->this$0:Lorg/apache/tools/ant/taskdefs/Get;

    invoke-static {v1}, Lorg/apache/tools/ant/taskdefs/Get;->access$500(Lorg/apache/tools/ant/taskdefs/Get;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_6d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_9e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 780
    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->this$0:Lorg/apache/tools/ant/taskdefs/Get;

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Object;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    aput-object v6, v5, v3

    const-string v3, "Adding header \'%s\' "

    invoke-static {v3, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Lorg/apache/tools/ant/taskdefs/Get;->log(Ljava/lang/String;)V

    .line 781
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v3, v2}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_6d

    .line 784
    :cond_9e
    instance-of v1, v0, Ljava/net/HttpURLConnection;

    if-eqz v1, :cond_b1

    .line 785
    move-object v2, v0

    check-cast v2, Ljava/net/HttpURLConnection;

    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 786
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->this$0:Lorg/apache/tools/ant/taskdefs/Get;

    invoke-static {v2}, Lorg/apache/tools/ant/taskdefs/Get;->access$600(Lorg/apache/tools/ant/taskdefs/Get;)Z

    move-result v2

    invoke-virtual {v0, v2}, Ljava/net/URLConnection;->setUseCaches(Z)V

    .line 790
    :cond_b1
    :try_start_b1
    invoke-virtual {v0}, Ljava/net/URLConnection;->connect()V
    :try_end_b4
    .catch Ljava/lang/NullPointerException; {:try_start_b1 .. :try_end_b4} :catch_15a

    if-eqz v1, :cond_159

    .line 798
    move-object v1, v0

    check-cast v1, Ljava/net/HttpURLConnection;

    .line 799
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v2

    .line 800
    invoke-static {v2}, Lorg/apache/tools/ant/taskdefs/Get;->isMoved(I)Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_11a

    const-string v0, "Location"

    .line 801
    invoke-virtual {v1, v0}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 802
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v3, 0x12d

    if-ne v2, v3, :cond_da

    const-string v2, " permanently"

    goto :goto_dc

    :cond_da
    const-string v2, ""

    .line 804
    :goto_dc
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " moved to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 805
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->this$0:Lorg/apache/tools/ant/taskdefs/Get;

    iget v3, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->logLevel:I

    invoke-virtual {v2, v1, v3}, Lorg/apache/tools/ant/taskdefs/Get;->log(Ljava/lang/String;I)V

    .line 806
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p1, v0}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    .line 807
    invoke-direct {p0, p1, v1}, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->redirectionAllowed(Ljava/net/URL;Ljava/net/URL;)Z

    move-result p1

    if-nez p1, :cond_101

    return-object v4

    .line 811
    :cond_101
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->this$0:Lorg/apache/tools/ant/taskdefs/Get;

    invoke-static {p1}, Lorg/apache/tools/ant/taskdefs/Get;->access$700(Lorg/apache/tools/ant/taskdefs/Get;)Z

    move-result p1

    if-eqz p1, :cond_10a

    goto :goto_10b

    :cond_10a
    move-object p2, v4

    .line 812
    :goto_10b
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->this$0:Lorg/apache/tools/ant/taskdefs/Get;

    invoke-static {p1}, Lorg/apache/tools/ant/taskdefs/Get;->access$700(Lorg/apache/tools/ant/taskdefs/Get;)Z

    move-result p1

    if-eqz p1, :cond_114

    goto :goto_115

    :cond_114
    move-object p3, v4

    .line 810
    :goto_115
    invoke-direct {p0, v1, p2, p3}, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->openConnection(Ljava/net/URL;Ljava/lang/String;Ljava/lang/String;)Ljava/net/URLConnection;

    move-result-object p1

    return-object p1

    .line 815
    :cond_11a
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getLastModified()J

    move-result-wide p1

    const/16 p3, 0x130

    if-eq v2, p3, :cond_14f

    const-wide/16 v5, 0x0

    cmp-long p3, p1, v5

    if-eqz p3, :cond_133

    .line 816
    iget-boolean p3, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->hasTimestamp:Z

    if-eqz p3, :cond_133

    iget-wide v5, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->timestamp:J

    cmp-long p1, v5, p1

    if-ltz p1, :cond_133

    goto :goto_14f

    :cond_133
    const/16 p1, 0x191

    if-ne v2, p1, :cond_159

    .line 828
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->this$0:Lorg/apache/tools/ant/taskdefs/Get;

    invoke-static {p1}, Lorg/apache/tools/ant/taskdefs/Get;->access$300(Lorg/apache/tools/ant/taskdefs/Get;)Z

    move-result p1

    const-string p2, "HTTP Authorization failure"

    if-eqz p1, :cond_149

    .line 829
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->this$0:Lorg/apache/tools/ant/taskdefs/Get;

    iget p3, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->logLevel:I

    invoke-virtual {p1, p2, p3}, Lorg/apache/tools/ant/taskdefs/Get;->log(Ljava/lang/String;I)V

    return-object v4

    .line 832
    :cond_149
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    invoke-direct {p1, p2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 822
    :cond_14f
    :goto_14f
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->this$0:Lorg/apache/tools/ant/taskdefs/Get;

    const-string p2, "Not modified - so not downloaded"

    iget p3, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->logLevel:I

    invoke-virtual {p1, p2, p3}, Lorg/apache/tools/ant/taskdefs/Get;->log(Ljava/lang/String;I)V

    return-object v4

    :cond_159
    return-object v0

    :catch_15a
    move-exception p1

    .line 793
    new-instance p2, Lorg/apache/tools/ant/BuildException;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Failed to parse "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->source:Ljava/net/URL;

    invoke-virtual {v0}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p2, p3, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2
.end method

.method private redirectionAllowed(Ljava/net/URL;Ljava/net/URL;)Z
    .registers 6

    .line 719
    invoke-virtual {p1}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_64

    const-string v0, "http"

    .line 720
    invoke-virtual {p1}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_27

    const-string v0, "https"

    .line 721
    invoke-virtual {p2}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v2

    .line 720
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_64

    .line 722
    :cond_27
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Redirection detected from "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 723
    invoke-virtual {p1}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " to "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p2}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ". Protocol switch unsafe, not allowed."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 725
    iget-object p2, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->this$0:Lorg/apache/tools/ant/taskdefs/Get;

    invoke-static {p2}, Lorg/apache/tools/ant/taskdefs/Get;->access$300(Lorg/apache/tools/ant/taskdefs/Get;)Z

    move-result p2

    if-eqz p2, :cond_5e

    .line 726
    iget-object p2, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->this$0:Lorg/apache/tools/ant/taskdefs/Get;

    iget v0, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->logLevel:I

    invoke-virtual {p2, p1, v0}, Lorg/apache/tools/ant/taskdefs/Get;->log(Ljava/lang/String;I)V

    return v1

    .line 729
    :cond_5e
    new-instance p2, Lorg/apache/tools/ant/BuildException;

    invoke-direct {p2, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 733
    :cond_64
    iget p1, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->redirections:I

    const/4 p2, 0x1

    add-int/2addr p1, p2

    iput p1, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->redirections:I

    const/16 v0, 0x19

    if-le p1, v0, :cond_86

    .line 737
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->this$0:Lorg/apache/tools/ant/taskdefs/Get;

    invoke-static {p1}, Lorg/apache/tools/ant/taskdefs/Get;->access$300(Lorg/apache/tools/ant/taskdefs/Get;)Z

    move-result p1

    const-string p2, "More than 25 times redirected, giving up"

    if-eqz p1, :cond_80

    .line 738
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->this$0:Lorg/apache/tools/ant/taskdefs/Get;

    iget v0, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->logLevel:I

    invoke-virtual {p1, p2, v0}, Lorg/apache/tools/ant/taskdefs/Get;->log(Ljava/lang/String;I)V

    return v1

    .line 741
    :cond_80
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    invoke-direct {p1, p2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_86
    return p2
.end method

.method private updateTimeStamp()V
    .registers 9

    .line 897
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->connection:Ljava/net/URLConnection;

    invoke-virtual {v0}, Ljava/net/URLConnection;->getLastModified()J

    move-result-wide v0

    .line 898
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->this$0:Lorg/apache/tools/ant/taskdefs/Get;

    invoke-static {v2}, Lorg/apache/tools/ant/taskdefs/Get;->access$900(Lorg/apache/tools/ant/taskdefs/Get;)Z

    move-result v2

    const-wide/16 v3, 0x0

    if-eqz v2, :cond_3c

    .line 899
    new-instance v2, Ljava/util/Date;

    invoke-direct {v2, v0, v1}, Ljava/util/Date;-><init>(J)V

    .line 900
    iget-object v5, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->this$0:Lorg/apache/tools/ant/taskdefs/Get;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "last modified = "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/util/Date;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    cmp-long v6, v0, v3

    if-nez v6, :cond_2d

    const-string v6, " - using current time instead"

    goto :goto_2f

    :cond_2d
    const-string v6, ""

    .line 901
    :goto_2f
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget v6, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->logLevel:I

    .line 900
    invoke-virtual {v5, v2, v6}, Lorg/apache/tools/ant/taskdefs/Get;->log(Ljava/lang/String;I)V

    :cond_3c
    cmp-long v2, v0, v3

    if-eqz v2, :cond_49

    .line 904
    invoke-static {}, Lorg/apache/tools/ant/taskdefs/Get;->access$1000()Lorg/apache/tools/ant/util/FileUtils;

    move-result-object v2

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->dest:Ljava/io/File;

    invoke-virtual {v2, v3, v0, v1}, Lorg/apache/tools/ant/util/FileUtils;->setFileLastModified(Ljava/io/File;J)V

    :cond_49
    return-void
.end method


# virtual methods
.method closeStreams()V
    .registers 2

    .line 928
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->interrupt()V

    .line 929
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->os:Ljava/io/OutputStream;

    invoke-static {v0}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/OutputStream;)V

    .line 930
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->is:Ljava/io/InputStream;

    invoke-static {v0}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/InputStream;)V

    .line 931
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->success:Z

    if-nez v0, :cond_1e

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->dest:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 932
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->dest:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    :cond_1e
    return-void
.end method

.method public run()V
    .registers 2

    .line 689
    :try_start_0
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->get()Z

    move-result v0

    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->success:Z
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_6} :catch_b
    .catch Lorg/apache/tools/ant/BuildException; {:try_start_0 .. :try_end_6} :catch_7

    goto :goto_e

    :catch_7
    move-exception v0

    .line 693
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->exception:Lorg/apache/tools/ant/BuildException;

    goto :goto_e

    :catch_b
    move-exception v0

    .line 691
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->ioexception:Ljava/io/IOException;

    :goto_e
    return-void
.end method

.method wasSuccessful()Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 914
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->ioexception:Ljava/io/IOException;

    if-nez v0, :cond_c

    .line 917
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->exception:Lorg/apache/tools/ant/BuildException;

    if-nez v0, :cond_b

    .line 920
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Get$GetThread;->success:Z

    return v0

    .line 918
    :cond_b
    throw v0

    .line 915
    :cond_c
    throw v0
.end method

###### Class org.apache.tools.ant.taskdefs.Get.NullProgress (org.apache.tools.ant.taskdefs.Get$NullProgress)
.class public Lorg/apache/tools/ant/taskdefs/Get$NullProgress;
.super Ljava/lang/Object;
.source "Get.java"

# interfaces
.implements Lorg/apache/tools/ant/taskdefs/Get$DownloadProgress;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/Get;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "NullProgress"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 584
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public beginDownload()V
    .registers 1

    return-void
.end method

.method public endDownload()V
    .registers 1

    return-void
.end method

.method public onTick()V
    .registers 1

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.Get.VerboseProgress (org.apache.tools.ant.taskdefs.Get$VerboseProgress)
.class public Lorg/apache/tools/ant/taskdefs/Get$VerboseProgress;
.super Ljava/lang/Object;
.source "Get.java"

# interfaces
.implements Lorg/apache/tools/ant/taskdefs/Get$DownloadProgress;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/Get;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "VerboseProgress"
.end annotation


# instance fields
.field private dots:I

.field out:Ljava/io/PrintStream;


# direct methods
.method public constructor <init>(Ljava/io/PrintStream;)V
    .registers 3

    .line 622
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 613
    iput v0, p0, Lorg/apache/tools/ant/taskdefs/Get$VerboseProgress;->dots:I

    .line 623
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Get$VerboseProgress;->out:Ljava/io/PrintStream;

    return-void
.end method


# virtual methods
.method public beginDownload()V
    .registers 2

    const/4 v0, 0x0

    .line 631
    iput v0, p0, Lorg/apache/tools/ant/taskdefs/Get$VerboseProgress;->dots:I

    return-void
.end method

.method public endDownload()V
    .registers 2

    .line 652
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Get$VerboseProgress;->out:Ljava/io/PrintStream;

    invoke-virtual {v0}, Ljava/io/PrintStream;->println()V

    .line 653
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Get$VerboseProgress;->out:Ljava/io/PrintStream;

    invoke-virtual {v0}, Ljava/io/PrintStream;->flush()V

    return-void
.end method

.method public onTick()V
    .registers 3

    .line 640
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Get$VerboseProgress;->out:Ljava/io/PrintStream;

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    .line 641
    iget v0, p0, Lorg/apache/tools/ant/taskdefs/Get$VerboseProgress;->dots:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lorg/apache/tools/ant/taskdefs/Get$VerboseProgress;->dots:I

    const/16 v1, 0x32

    if-le v0, v1, :cond_19

    .line 642
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Get$VerboseProgress;->out:Ljava/io/PrintStream;

    invoke-virtual {v0}, Ljava/io/PrintStream;->flush()V

    const/4 v0, 0x0

    .line 643
    iput v0, p0, Lorg/apache/tools/ant/taskdefs/Get$VerboseProgress;->dots:I

    :cond_19
    return-void
.end method
