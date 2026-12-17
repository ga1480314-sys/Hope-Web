###### Class org.apache.tools.ant.types.XMLCatalog (org.apache.tools.ant.types.XMLCatalog)
.class public Lorg/apache/tools/ant/types/XMLCatalog;
.super Lorg/apache/tools/ant/types/DataType;
.source "XMLCatalog.java"

# interfaces
.implements Lorg/xml/sax/EntityResolver;
.implements Ljavax/xml/transform/URIResolver;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/types/XMLCatalog$CatalogResolver;,
        Lorg/apache/tools/ant/types/XMLCatalog$ExternalResolver;,
        Lorg/apache/tools/ant/types/XMLCatalog$InternalResolver;
    }
.end annotation


# static fields
.field public static final APACHE_RESOLVER:Ljava/lang/String; = "org.apache.tools.ant.types.resolver.ApacheCatalogResolver"

.field public static final CATALOG_RESOLVER:Ljava/lang/String; = "org.apache.xml.resolver.tools.CatalogResolver"

.field private static final FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;


# instance fields
.field private catalogPath:Lorg/apache/tools/ant/types/Path;

.field private catalogResolver:Lorg/apache/tools/ant/types/XMLCatalog$CatalogResolver;

.field private classpath:Lorg/apache/tools/ant/types/Path;

.field private elements:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector<",
            "Lorg/apache/tools/ant/types/ResourceLocation;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 122
    invoke-static {}, Lorg/apache/tools/ant/util/FileUtils;->getFileUtils()Lorg/apache/tools/ant/util/FileUtils;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/types/XMLCatalog;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 158
    invoke-direct {p0}, Lorg/apache/tools/ant/types/DataType;-><init>()V

    .line 127
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/types/XMLCatalog;->elements:Ljava/util/Vector;

    const/4 v0, 0x0

    .line 483
    iput-object v0, p0, Lorg/apache/tools/ant/types/XMLCatalog;->catalogResolver:Lorg/apache/tools/ant/types/XMLCatalog$CatalogResolver;

    const/4 v0, 0x0

    .line 159
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/XMLCatalog;->setChecked(Z)V

    return-void
.end method

.method static synthetic access$000(Lorg/apache/tools/ant/types/XMLCatalog;Ljava/lang/String;)Lorg/apache/tools/ant/types/ResourceLocation;
    .registers 2

    .line 118
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/types/XMLCatalog;->findMatchingEntry(Ljava/lang/String;)Lorg/apache/tools/ant/types/ResourceLocation;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Lorg/apache/tools/ant/types/XMLCatalog;Lorg/apache/tools/ant/types/ResourceLocation;)Lorg/xml/sax/InputSource;
    .registers 2

    .line 118
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/types/XMLCatalog;->filesystemLookup(Lorg/apache/tools/ant/types/ResourceLocation;)Lorg/xml/sax/InputSource;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Lorg/apache/tools/ant/types/XMLCatalog;Lorg/apache/tools/ant/types/ResourceLocation;)Lorg/xml/sax/InputSource;
    .registers 2

    .line 118
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/types/XMLCatalog;->classpathLookup(Lorg/apache/tools/ant/types/ResourceLocation;)Lorg/xml/sax/InputSource;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Lorg/apache/tools/ant/types/XMLCatalog;Lorg/apache/tools/ant/types/ResourceLocation;)Lorg/xml/sax/InputSource;
    .registers 2

    .line 118
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/types/XMLCatalog;->urlLookup(Lorg/apache/tools/ant/types/ResourceLocation;)Lorg/xml/sax/InputSource;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$400()Lorg/apache/tools/ant/util/FileUtils;
    .registers 1

    .line 118
    sget-object v0, Lorg/apache/tools/ant/types/XMLCatalog;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    return-object v0
.end method

.method private classpathLookup(Lorg/apache/tools/ant/types/ResourceLocation;)Lorg/xml/sax/InputSource;
    .registers 5

    .line 700
    iget-object v0, p0, Lorg/apache/tools/ant/types/XMLCatalog;->classpath:Lorg/apache/tools/ant/types/Path;

    if-eqz v0, :cond_b

    const-string v1, "ignore"

    .line 702
    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/Path;->concatSystemClasspath(Ljava/lang/String;)Lorg/apache/tools/ant/types/Path;

    move-result-object v0

    goto :goto_1a

    .line 704
    :cond_b
    new-instance v0, Lorg/apache/tools/ant/types/Path;

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/XMLCatalog;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/types/Path;-><init>(Lorg/apache/tools/ant/Project;)V

    const-string v1, "last"

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/Path;->concatSystemClasspath(Ljava/lang/String;)Lorg/apache/tools/ant/types/Path;

    move-result-object v0

    .line 706
    :goto_1a
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/XMLCatalog;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/apache/tools/ant/Project;->createClassLoader(Lorg/apache/tools/ant/types/Path;)Lorg/apache/tools/ant/AntClassLoader;

    move-result-object v0

    .line 712
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/ResourceLocation;->getLocation()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/AntClassLoader;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    if-eqz v1, :cond_5a

    .line 715
    new-instance v2, Lorg/xml/sax/InputSource;

    invoke-direct {v2, v1}, Lorg/xml/sax/InputSource;-><init>(Ljava/io/InputStream;)V

    .line 716
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/ResourceLocation;->getLocation()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/AntClassLoader;->getResource(Ljava/lang/String;)Ljava/net/URL;

    move-result-object p1

    .line 717
    invoke-virtual {p1}, Ljava/net/URL;->toExternalForm()Ljava/lang/String;

    move-result-object p1

    .line 718
    invoke-virtual {v2, p1}, Lorg/xml/sax/InputSource;->setSystemId(Ljava/lang/String;)V

    .line 719
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "catalog entry matched a resource in the classpath: \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\'"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x4

    invoke-virtual {p0, p1, v0}, Lorg/apache/tools/ant/types/XMLCatalog;->log(Ljava/lang/String;I)V

    goto :goto_5b

    :cond_5a
    const/4 v2, 0x0

    :goto_5b
    return-object v2
.end method

.method private filesystemLookup(Lorg/apache/tools/ant/types/ResourceLocation;)Lorg/xml/sax/InputSource;
    .registers 8

    const-string v0, "catalog entry matched a readable file: \'"

    .line 624
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/ResourceLocation;->getLocation()Ljava/lang/String;

    move-result-object v1

    .line 626
    sget-char v2, Ljava/io/File;->separatorChar:C

    const/16 v3, 0x2f

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v1

    .line 634
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/ResourceLocation;->getBase()Ljava/net/URL;

    move-result-object v2

    if-eqz v2, :cond_19

    .line 635
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/ResourceLocation;->getBase()Ljava/net/URL;

    move-result-object p1

    goto :goto_27

    .line 638
    :cond_19
    :try_start_19
    sget-object p1, Lorg/apache/tools/ant/types/XMLCatalog;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/XMLCatalog;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v2

    invoke-virtual {v2}, Lorg/apache/tools/ant/Project;->getBaseDir()Ljava/io/File;

    move-result-object v2

    invoke-virtual {p1, v2}, Lorg/apache/tools/ant/util/FileUtils;->getFileURL(Ljava/io/File;)Ljava/net/URL;

    move-result-object p1
    :try_end_27
    .catch Ljava/net/MalformedURLException; {:try_start_19 .. :try_end_27} :catch_fb

    :goto_27
    const/4 v2, 0x0

    const/4 v3, 0x4

    .line 646
    :try_start_29
    new-instance v4, Ljava/net/URL;

    invoke-direct {v4, p1, v1}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V
    :try_end_2e
    .catch Ljava/net/MalformedURLException; {:try_start_29 .. :try_end_2e} :catch_2f

    goto :goto_8f

    .line 651
    :catch_2f
    new-instance p1, Ljava/io/File;

    invoke-direct {p1, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 652
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v4

    const-string v5, "uri : \'"

    if-eqz v4, :cond_78

    invoke-virtual {p1}, Ljava/io/File;->canRead()Z

    move-result v4

    if-eqz v4, :cond_78

    .line 653
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "\' matches a readable file"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1, v3}, Lorg/apache/tools/ant/types/XMLCatalog;->log(Ljava/lang/String;I)V

    .line 656
    :try_start_58
    sget-object v1, Lorg/apache/tools/ant/types/XMLCatalog;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    invoke-virtual {v1, p1}, Lorg/apache/tools/ant/util/FileUtils;->getFileURL(Ljava/io/File;)Ljava/net/URL;

    move-result-object v4
    :try_end_5e
    .catch Ljava/net/MalformedURLException; {:try_start_58 .. :try_end_5e} :catch_5f

    goto :goto_8f

    .line 658
    :catch_5f
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "could not find an URL for :"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 659
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 662
    :cond_78
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\' does not match a readable file"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, v3}, Lorg/apache/tools/ant/types/XMLCatalog;->log(Ljava/lang/String;I)V

    move-object v4, v2

    :goto_8f
    if-eqz v4, :cond_fa

    const-string p1, "file"

    .line 669
    invoke-virtual {v4}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_fa

    .line 670
    sget-object p1, Lorg/apache/tools/ant/types/XMLCatalog;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    invoke-virtual {v4}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lorg/apache/tools/ant/util/FileUtils;->fromURI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_fa

    .line 672
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "fileName "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1, v3}, Lorg/apache/tools/ant/types/XMLCatalog;->log(Ljava/lang/String;I)V

    .line 673
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 674
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_fa

    invoke-virtual {v1}, Ljava/io/File;->canRead()Z

    move-result p1

    if-eqz p1, :cond_fa

    .line 676
    :try_start_cc
    new-instance p1, Lorg/xml/sax/InputSource;

    invoke-virtual {v1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v4

    const/4 v5, 0x0

    new-array v5, v5, [Ljava/nio/file/OpenOption;

    invoke-static {v4, v5}, Ljava/nio/file/Files;->newInputStream(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/io/InputStream;

    move-result-object v4

    invoke-direct {p1, v4}, Lorg/xml/sax/InputSource;-><init>(Ljava/io/InputStream;)V
    :try_end_dc
    .catch Ljava/io/IOException; {:try_start_cc .. :try_end_dc} :catch_fa

    .line 677
    :try_start_dc
    invoke-static {v1}, Lorg/apache/tools/ant/util/JAXPUtils;->getSystemId(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    .line 678
    invoke-virtual {p1, v1}, Lorg/xml/sax/InputSource;->setSystemId(Ljava/lang/String;)V

    .line 679
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, v3}, Lorg/apache/tools/ant/types/XMLCatalog;->log(Ljava/lang/String;I)V
    :try_end_f9
    .catch Ljava/io/IOException; {:try_start_dc .. :try_end_f9} :catch_f9

    :catch_f9
    move-object v2, p1

    :catch_fa
    :cond_fa
    return-object v2

    .line 640
    :catch_fb
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "Project basedir cannot be converted to a URL"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private findMatchingEntry(Ljava/lang/String;)Lorg/apache/tools/ant/types/ResourceLocation;
    .registers 4

    .line 592
    invoke-direct {p0}, Lorg/apache/tools/ant/types/XMLCatalog;->getElements()Ljava/util/Vector;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Vector;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lorg/apache/tools/ant/types/XMLCatalog$$ExternalSyntheticLambda0;

    invoke-direct {v1, p1}, Lorg/apache/tools/ant/types/XMLCatalog$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;)V

    .line 593
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/stream/Stream;->findFirst()Ljava/util/Optional;

    move-result-object p1

    const/4 v0, 0x0

    .line 594
    invoke-virtual {p1, v0}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/apache/tools/ant/types/ResourceLocation;

    return-object p1
.end method

.method private getCatalogResolver()Lorg/apache/tools/ant/types/XMLCatalog$CatalogResolver;
    .registers 5

    const-string v0, "org.apache.tools.ant.types.resolver.ApacheCatalogResolver"

    .line 497
    iget-object v1, p0, Lorg/apache/tools/ant/types/XMLCatalog;->catalogResolver:Lorg/apache/tools/ant/types/XMLCatalog$CatalogResolver;

    if-nez v1, :cond_6d

    .line 501
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/XMLCatalog;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    sget-object v2, Lorg/apache/tools/ant/types/Path;->systemClasspath:Lorg/apache/tools/ant/types/Path;

    invoke-virtual {v1, v2}, Lorg/apache/tools/ant/Project;->createClassLoader(Lorg/apache/tools/ant/types/Path;)Lorg/apache/tools/ant/AntClassLoader;

    move-result-object v1

    const/4 v2, 0x1

    .line 504
    :try_start_11
    invoke-static {v0, v2, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 509
    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    const-string v3, "org.apache.xml.resolver.tools.CatalogResolver"

    .line 513
    invoke-static {v3, v2, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 517
    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    .line 523
    invoke-static {v0, v2, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v3, v1, [Ljava/lang/Class;

    .line 525
    invoke-virtual {v0, v3}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v3, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 530
    new-instance v3, Lorg/apache/tools/ant/types/XMLCatalog$ExternalResolver;

    invoke-direct {v3, p0, v0, v1}, Lorg/apache/tools/ant/types/XMLCatalog$ExternalResolver;-><init>(Lorg/apache/tools/ant/types/XMLCatalog;Ljava/lang/Class;Ljava/lang/Object;)V

    iput-object v3, p0, Lorg/apache/tools/ant/types/XMLCatalog;->catalogResolver:Lorg/apache/tools/ant/types/XMLCatalog$CatalogResolver;
    :try_end_3b
    .catchall {:try_start_11 .. :try_end_3b} :catchall_3c

    goto :goto_6d

    :catchall_3c
    move-exception v0

    .line 536
    new-instance v1, Lorg/apache/tools/ant/types/XMLCatalog$InternalResolver;

    invoke-direct {v1, p0}, Lorg/apache/tools/ant/types/XMLCatalog$InternalResolver;-><init>(Lorg/apache/tools/ant/types/XMLCatalog;)V

    iput-object v1, p0, Lorg/apache/tools/ant/types/XMLCatalog;->catalogResolver:Lorg/apache/tools/ant/types/XMLCatalog$CatalogResolver;

    .line 537
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/XMLCatalog;->getCatalogPath()Lorg/apache/tools/ant/types/Path;

    move-result-object v1

    if-eqz v1, :cond_5a

    .line 538
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/XMLCatalog;->getCatalogPath()Lorg/apache/tools/ant/types/Path;

    move-result-object v1

    invoke-virtual {v1}, Lorg/apache/tools/ant/types/Path;->list()[Ljava/lang/String;

    move-result-object v1

    array-length v1, v1

    if-eqz v1, :cond_5a

    const-string v1, "Warning: XML resolver not found; external catalogs will be ignored"

    .line 539
    invoke-virtual {p0, v1, v2}, Lorg/apache/tools/ant/types/XMLCatalog;->log(Ljava/lang/String;I)V

    .line 542
    :cond_5a
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to load Apache resolver: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Lorg/apache/tools/ant/types/XMLCatalog;->log(Ljava/lang/String;I)V

    .line 545
    :cond_6d
    :goto_6d
    iget-object v0, p0, Lorg/apache/tools/ant/types/XMLCatalog;->catalogResolver:Lorg/apache/tools/ant/types/XMLCatalog$CatalogResolver;

    return-object v0
.end method

.method private getClasspath()Lorg/apache/tools/ant/types/Path;
    .registers 2

    .line 177
    invoke-direct {p0}, Lorg/apache/tools/ant/types/XMLCatalog;->getRef()Lorg/apache/tools/ant/types/XMLCatalog;

    move-result-object v0

    iget-object v0, v0, Lorg/apache/tools/ant/types/XMLCatalog;->classpath:Lorg/apache/tools/ant/types/Path;

    return-object v0
.end method

.method private getElements()Ljava/util/Vector;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Vector<",
            "Lorg/apache/tools/ant/types/ResourceLocation;",
            ">;"
        }
    .end annotation

    .line 168
    invoke-direct {p0}, Lorg/apache/tools/ant/types/XMLCatalog;->getRef()Lorg/apache/tools/ant/types/XMLCatalog;

    move-result-object v0

    iget-object v0, v0, Lorg/apache/tools/ant/types/XMLCatalog;->elements:Ljava/util/Vector;

    return-object v0
.end method

.method private getRef()Lorg/apache/tools/ant/types/XMLCatalog;
    .registers 2

    .line 474
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/XMLCatalog;->isReference()Z

    move-result v0

    if-nez v0, :cond_7

    return-object p0

    .line 477
    :cond_7
    const-class v0, Lorg/apache/tools/ant/types/XMLCatalog;

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/XMLCatalog;->getCheckedRef(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/XMLCatalog;

    return-object v0
.end method

.method static synthetic lambda$findMatchingEntry$0(Ljava/lang/String;Lorg/apache/tools/ant/types/ResourceLocation;)Z
    .registers 2

    .line 593
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/ResourceLocation;->getPublicId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private removeFragment(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    const-string v0, "#"

    .line 609
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_d

    const/4 v1, 0x0

    .line 611
    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    :cond_d
    return-object p1
.end method

.method private setEntityResolver(Ljavax/xml/transform/sax/SAXSource;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/transform/TransformerException;
        }
    .end annotation

    .line 569
    invoke-virtual {p1}, Ljavax/xml/transform/sax/SAXSource;->getXMLReader()Lorg/xml/sax/XMLReader;

    move-result-object v0

    if-nez v0, :cond_20

    .line 571
    invoke-static {}, Ljavax/xml/parsers/SAXParserFactory;->newInstance()Ljavax/xml/parsers/SAXParserFactory;

    move-result-object v0

    const/4 v1, 0x1

    .line 572
    invoke-virtual {v0, v1}, Ljavax/xml/parsers/SAXParserFactory;->setNamespaceAware(Z)V

    .line 574
    :try_start_e
    invoke-virtual {v0}, Ljavax/xml/parsers/SAXParserFactory;->newSAXParser()Ljavax/xml/parsers/SAXParser;

    move-result-object v0

    invoke-virtual {v0}, Ljavax/xml/parsers/SAXParser;->getXMLReader()Lorg/xml/sax/XMLReader;

    move-result-object v0
    :try_end_16
    .catch Ljavax/xml/parsers/ParserConfigurationException; {:try_start_e .. :try_end_16} :catch_19
    .catch Lorg/xml/sax/SAXException; {:try_start_e .. :try_end_16} :catch_17

    goto :goto_20

    :catch_17
    move-exception p1

    goto :goto_1a

    :catch_19
    move-exception p1

    .line 576
    :goto_1a
    new-instance v0, Ljavax/xml/transform/TransformerException;

    invoke-direct {v0, p1}, Ljavax/xml/transform/TransformerException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    .line 579
    :cond_20
    :goto_20
    invoke-interface {v0, p0}, Lorg/xml/sax/XMLReader;->setEntityResolver(Lorg/xml/sax/EntityResolver;)V

    .line 580
    invoke-virtual {p1, v0}, Ljavax/xml/transform/sax/SAXSource;->setXMLReader(Lorg/xml/sax/XMLReader;)V

    return-void
.end method

.method private urlLookup(Lorg/apache/tools/ant/types/ResourceLocation;)Lorg/xml/sax/InputSource;
    .registers 6

    const-string v0, "catalog entry matched as a URL: \'"

    .line 734
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/ResourceLocation;->getLocation()Ljava/lang/String;

    move-result-object v1

    .line 742
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/ResourceLocation;->getBase()Ljava/net/URL;

    move-result-object v2

    if-eqz v2, :cond_11

    .line 743
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/ResourceLocation;->getBase()Ljava/net/URL;

    move-result-object p1

    goto :goto_1f

    .line 746
    :cond_11
    :try_start_11
    sget-object p1, Lorg/apache/tools/ant/types/XMLCatalog;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/XMLCatalog;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v2

    invoke-virtual {v2}, Lorg/apache/tools/ant/Project;->getBaseDir()Ljava/io/File;

    move-result-object v2

    invoke-virtual {p1, v2}, Lorg/apache/tools/ant/util/FileUtils;->getFileURL(Ljava/io/File;)Ljava/net/URL;

    move-result-object p1
    :try_end_1f
    .catch Ljava/net/MalformedURLException; {:try_start_11 .. :try_end_1f} :catch_60

    :goto_1f
    const/4 v2, 0x0

    .line 755
    :try_start_20
    new-instance v3, Ljava/net/URL;

    invoke-direct {v3, p1, v1}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V
    :try_end_25
    .catch Ljava/net/MalformedURLException; {:try_start_20 .. :try_end_25} :catch_26

    goto :goto_27

    :catch_26
    move-object v3, v2

    :goto_27
    if-eqz v3, :cond_5f

    .line 764
    :try_start_29
    invoke-virtual {v3}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    if-eqz p1, :cond_38

    const/4 v1, 0x0

    .line 766
    invoke-virtual {p1, v1}, Ljava/net/URLConnection;->setUseCaches(Z)V

    .line 767
    invoke-virtual {p1}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p1

    goto :goto_39

    :cond_38
    move-object p1, v2

    :goto_39
    if-eqz p1, :cond_5f

    .line 770
    new-instance v1, Lorg/xml/sax/InputSource;

    invoke-direct {v1, p1}, Lorg/xml/sax/InputSource;-><init>(Ljava/io/InputStream;)V
    :try_end_40
    .catch Ljava/io/IOException; {:try_start_29 .. :try_end_40} :catch_5f

    .line 771
    :try_start_40
    invoke-virtual {v3}, Ljava/net/URL;->toExternalForm()Ljava/lang/String;

    move-result-object p1

    .line 772
    invoke-virtual {v1, p1}, Lorg/xml/sax/InputSource;->setSystemId(Ljava/lang/String;)V

    .line 773
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\'"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x4

    invoke-virtual {p0, p1, v0}, Lorg/apache/tools/ant/types/XMLCatalog;->log(Ljava/lang/String;I)V
    :try_end_5e
    .catch Ljava/io/IOException; {:try_start_40 .. :try_end_5e} :catch_5e

    :catch_5e
    move-object v2, v1

    :catch_5f
    :cond_5f
    return-object v2

    .line 748
    :catch_60
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "Project basedir cannot be converted to a URL"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public addConfiguredXMLCatalog(Lorg/apache/tools/ant/types/XMLCatalog;)V
    .registers 4

    .line 327
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/XMLCatalog;->isReference()Z

    move-result v0

    if-nez v0, :cond_2c

    .line 332
    invoke-direct {p0}, Lorg/apache/tools/ant/types/XMLCatalog;->getElements()Ljava/util/Vector;

    move-result-object v0

    invoke-direct {p1}, Lorg/apache/tools/ant/types/XMLCatalog;->getElements()Ljava/util/Vector;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Vector;->addAll(Ljava/util/Collection;)Z

    .line 335
    invoke-direct {p1}, Lorg/apache/tools/ant/types/XMLCatalog;->getClasspath()Lorg/apache/tools/ant/types/Path;

    move-result-object v0

    .line 336
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/XMLCatalog;->createClasspath()Lorg/apache/tools/ant/types/Path;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/apache/tools/ant/types/Path;->append(Lorg/apache/tools/ant/types/Path;)V

    .line 339
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/XMLCatalog;->getCatalogPath()Lorg/apache/tools/ant/types/Path;

    move-result-object p1

    .line 340
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/XMLCatalog;->createCatalogPath()Lorg/apache/tools/ant/types/Path;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/Path;->append(Lorg/apache/tools/ant/types/Path;)V

    const/4 p1, 0x0

    .line 341
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/types/XMLCatalog;->setChecked(Z)V

    return-void

    .line 328
    :cond_2c
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/XMLCatalog;->noChildrenAllowed()Lorg/apache/tools/ant/BuildException;

    move-result-object p1

    throw p1
.end method

.method public addDTD(Lorg/apache/tools/ant/types/ResourceLocation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 295
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/XMLCatalog;->isReference()Z

    move-result v0

    if-nez v0, :cond_12

    .line 299
    invoke-direct {p0}, Lorg/apache/tools/ant/types/XMLCatalog;->getElements()Ljava/util/Vector;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    const/4 p1, 0x0

    .line 300
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/types/XMLCatalog;->setChecked(Z)V

    return-void

    .line 296
    :cond_12
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/XMLCatalog;->noChildrenAllowed()Lorg/apache/tools/ant/BuildException;

    move-result-object p1

    throw p1
.end method

.method public addEntity(Lorg/apache/tools/ant/types/ResourceLocation;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 315
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/types/XMLCatalog;->addDTD(Lorg/apache/tools/ant/types/ResourceLocation;)V

    return-void
.end method

.method public createCatalogPath()Lorg/apache/tools/ant/types/Path;
    .registers 3

    .line 245
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/XMLCatalog;->isReference()Z

    move-result v0

    if-nez v0, :cond_20

    .line 248
    iget-object v0, p0, Lorg/apache/tools/ant/types/XMLCatalog;->catalogPath:Lorg/apache/tools/ant/types/Path;

    if-nez v0, :cond_15

    .line 249
    new-instance v0, Lorg/apache/tools/ant/types/Path;

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/XMLCatalog;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/types/Path;-><init>(Lorg/apache/tools/ant/Project;)V

    iput-object v0, p0, Lorg/apache/tools/ant/types/XMLCatalog;->catalogPath:Lorg/apache/tools/ant/types/Path;

    :cond_15
    const/4 v0, 0x0

    .line 251
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/XMLCatalog;->setChecked(Z)V

    .line 252
    iget-object v0, p0, Lorg/apache/tools/ant/types/XMLCatalog;->catalogPath:Lorg/apache/tools/ant/types/Path;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Path;->createPath()Lorg/apache/tools/ant/types/Path;

    move-result-object v0

    return-object v0

    .line 246
    :cond_20
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/XMLCatalog;->noChildrenAllowed()Lorg/apache/tools/ant/BuildException;

    move-result-object v0

    throw v0
.end method

.method public createClasspath()Lorg/apache/tools/ant/types/Path;
    .registers 3

    .line 189
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/XMLCatalog;->isReference()Z

    move-result v0

    if-nez v0, :cond_20

    .line 192
    iget-object v0, p0, Lorg/apache/tools/ant/types/XMLCatalog;->classpath:Lorg/apache/tools/ant/types/Path;

    if-nez v0, :cond_15

    .line 193
    new-instance v0, Lorg/apache/tools/ant/types/Path;

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/XMLCatalog;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/types/Path;-><init>(Lorg/apache/tools/ant/Project;)V

    iput-object v0, p0, Lorg/apache/tools/ant/types/XMLCatalog;->classpath:Lorg/apache/tools/ant/types/Path;

    :cond_15
    const/4 v0, 0x0

    .line 195
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/XMLCatalog;->setChecked(Z)V

    .line 196
    iget-object v0, p0, Lorg/apache/tools/ant/types/XMLCatalog;->classpath:Lorg/apache/tools/ant/types/Path;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Path;->createPath()Lorg/apache/tools/ant/types/Path;

    move-result-object v0

    return-object v0

    .line 190
    :cond_20
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/XMLCatalog;->noChildrenAllowed()Lorg/apache/tools/ant/BuildException;

    move-result-object v0

    throw v0
.end method

.method protected declared-synchronized dieOnCircularReference(Ljava/util/Stack;Lorg/apache/tools/ant/Project;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Stack<",
            "Ljava/lang/Object;",
            ">;",
            "Lorg/apache/tools/ant/Project;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    monitor-enter p0

    .line 454
    :try_start_1
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/XMLCatalog;->isChecked()Z

    move-result v0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_27

    if-eqz v0, :cond_9

    .line 455
    monitor-exit p0

    return-void

    .line 457
    :cond_9
    :try_start_9
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/XMLCatalog;->isReference()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 458
    invoke-super {p0, p1, p2}, Lorg/apache/tools/ant/types/DataType;->dieOnCircularReference(Ljava/util/Stack;Lorg/apache/tools/ant/Project;)V

    goto :goto_25

    .line 460
    :cond_13
    iget-object v0, p0, Lorg/apache/tools/ant/types/XMLCatalog;->classpath:Lorg/apache/tools/ant/types/Path;

    if-eqz v0, :cond_1a

    .line 461
    invoke-static {v0, p1, p2}, Lorg/apache/tools/ant/types/XMLCatalog;->pushAndInvokeCircularReferenceCheck(Lorg/apache/tools/ant/types/DataType;Ljava/util/Stack;Lorg/apache/tools/ant/Project;)V

    .line 463
    :cond_1a
    iget-object v0, p0, Lorg/apache/tools/ant/types/XMLCatalog;->catalogPath:Lorg/apache/tools/ant/types/Path;

    if-eqz v0, :cond_21

    .line 464
    invoke-static {v0, p1, p2}, Lorg/apache/tools/ant/types/XMLCatalog;->pushAndInvokeCircularReferenceCheck(Lorg/apache/tools/ant/types/DataType;Ljava/util/Stack;Lorg/apache/tools/ant/Project;)V

    :cond_21
    const/4 p1, 0x1

    .line 466
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/types/XMLCatalog;->setChecked(Z)V
    :try_end_25
    .catchall {:try_start_9 .. :try_end_25} :catchall_27

    .line 468
    :goto_25
    monitor-exit p0

    return-void

    :catchall_27
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public getCatalogPath()Lorg/apache/tools/ant/types/Path;
    .registers 2

    .line 279
    invoke-direct {p0}, Lorg/apache/tools/ant/types/XMLCatalog;->getRef()Lorg/apache/tools/ant/types/XMLCatalog;

    move-result-object v0

    iget-object v0, v0, Lorg/apache/tools/ant/types/XMLCatalog;->catalogPath:Lorg/apache/tools/ant/types/Path;

    return-object v0
.end method

.method public resolve(Ljava/lang/String;Ljava/lang/String;)Ljavax/xml/transform/Source;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/transform/TransformerException;
        }
    .end annotation

    .line 409
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/XMLCatalog;->isReference()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 410
    invoke-direct {p0}, Lorg/apache/tools/ant/types/XMLCatalog;->getRef()Lorg/apache/tools/ant/types/XMLCatalog;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lorg/apache/tools/ant/types/XMLCatalog;->resolve(Ljava/lang/String;Ljava/lang/String;)Ljavax/xml/transform/Source;

    move-result-object p1

    return-object p1

    .line 413
    :cond_f
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/XMLCatalog;->dieOnCircularReference()V

    .line 417
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/types/XMLCatalog;->removeFragment(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 419
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "resolve: \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\' with base: \'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x4

    invoke-virtual {p0, v1, v3}, Lorg/apache/tools/ant/types/XMLCatalog;->log(Ljava/lang/String;I)V

    .line 421
    invoke-direct {p0}, Lorg/apache/tools/ant/types/XMLCatalog;->getCatalogResolver()Lorg/apache/tools/ant/types/XMLCatalog$CatalogResolver;

    move-result-object v1

    invoke-interface {v1, v0, p2}, Lorg/apache/tools/ant/types/XMLCatalog$CatalogResolver;->resolve(Ljava/lang/String;Ljava/lang/String;)Ljavax/xml/transform/Source;

    move-result-object v1

    check-cast v1, Ljavax/xml/transform/sax/SAXSource;

    if-nez v1, :cond_98

    .line 424
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "No matching catalog entry found, parser will use: \'"

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, v3}, Lorg/apache/tools/ant/types/XMLCatalog;->log(Ljava/lang/String;I)V

    .line 430
    new-instance v1, Ljavax/xml/transform/sax/SAXSource;

    invoke-direct {v1}, Ljavax/xml/transform/sax/SAXSource;-><init>()V

    if-nez p2, :cond_71

    .line 434
    :try_start_62
    sget-object p1, Lorg/apache/tools/ant/types/XMLCatalog;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/XMLCatalog;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object p2

    invoke-virtual {p2}, Lorg/apache/tools/ant/Project;->getBaseDir()Ljava/io/File;

    move-result-object p2

    invoke-virtual {p1, p2}, Lorg/apache/tools/ant/util/FileUtils;->getFileURL(Ljava/io/File;)Ljava/net/URL;

    move-result-object p1

    goto :goto_76

    .line 436
    :cond_71
    new-instance p1, Ljava/net/URL;

    invoke-direct {p1, p2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 438
    :goto_76
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_7d

    goto :goto_83

    :cond_7d
    new-instance p2, Ljava/net/URL;

    invoke-direct {p2, p1, v0}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    move-object p1, p2

    .line 439
    :goto_83
    new-instance p2, Lorg/xml/sax/InputSource;

    invoke-virtual {p1}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Lorg/xml/sax/InputSource;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljavax/xml/transform/sax/SAXSource;->setInputSource(Lorg/xml/sax/InputSource;)V
    :try_end_8f
    .catch Ljava/net/MalformedURLException; {:try_start_62 .. :try_end_8f} :catch_90

    goto :goto_98

    .line 443
    :catch_90
    new-instance p1, Lorg/xml/sax/InputSource;

    invoke-direct {p1, v0}, Lorg/xml/sax/InputSource;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljavax/xml/transform/sax/SAXSource;->setInputSource(Lorg/xml/sax/InputSource;)V

    .line 447
    :cond_98
    :goto_98
    invoke-direct {p0, v1}, Lorg/apache/tools/ant/types/XMLCatalog;->setEntityResolver(Ljavax/xml/transform/sax/SAXSource;)V

    return-object v1
.end method

.method public resolveEntity(Ljava/lang/String;Ljava/lang/String;)Lorg/xml/sax/InputSource;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 377
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/XMLCatalog;->isReference()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 378
    invoke-direct {p0}, Lorg/apache/tools/ant/types/XMLCatalog;->getRef()Lorg/apache/tools/ant/types/XMLCatalog;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lorg/apache/tools/ant/types/XMLCatalog;->resolveEntity(Ljava/lang/String;Ljava/lang/String;)Lorg/xml/sax/InputSource;

    move-result-object p1

    return-object p1

    .line 381
    :cond_f
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/XMLCatalog;->dieOnCircularReference()V

    .line 383
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "resolveEntity: \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\': \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x4

    invoke-virtual {p0, v0, v2}, Lorg/apache/tools/ant/types/XMLCatalog;->log(Ljava/lang/String;I)V

    .line 387
    invoke-direct {p0}, Lorg/apache/tools/ant/types/XMLCatalog;->getCatalogResolver()Lorg/apache/tools/ant/types/XMLCatalog$CatalogResolver;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lorg/apache/tools/ant/types/XMLCatalog$CatalogResolver;->resolveEntity(Ljava/lang/String;Ljava/lang/String;)Lorg/xml/sax/InputSource;

    move-result-object p1

    if-nez p1, :cond_55

    .line 390
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "No matching catalog entry found, parser will use: \'"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2, v2}, Lorg/apache/tools/ant/types/XMLCatalog;->log(Ljava/lang/String;I)V

    :cond_55
    return-object p1
.end method

.method public setCatalogPathRef(Lorg/apache/tools/ant/types/Reference;)V
    .registers 3

    .line 265
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/XMLCatalog;->isReference()Z

    move-result v0

    if-nez v0, :cond_12

    .line 268
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/XMLCatalog;->createCatalogPath()Lorg/apache/tools/ant/types/Path;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/Path;->setRefid(Lorg/apache/tools/ant/types/Reference;)V

    const/4 p1, 0x0

    .line 269
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/types/XMLCatalog;->setChecked(Z)V

    return-void

    .line 266
    :cond_12
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/XMLCatalog;->tooManyAttributes()Lorg/apache/tools/ant/BuildException;

    move-result-object p1

    throw p1
.end method

.method public setClasspath(Lorg/apache/tools/ant/types/Path;)V
    .registers 3

    .line 208
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/XMLCatalog;->isReference()Z

    move-result v0

    if-nez v0, :cond_15

    .line 211
    iget-object v0, p0, Lorg/apache/tools/ant/types/XMLCatalog;->classpath:Lorg/apache/tools/ant/types/Path;

    if-nez v0, :cond_d

    .line 212
    iput-object p1, p0, Lorg/apache/tools/ant/types/XMLCatalog;->classpath:Lorg/apache/tools/ant/types/Path;

    goto :goto_10

    .line 214
    :cond_d
    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/Path;->append(Lorg/apache/tools/ant/types/Path;)V

    :goto_10
    const/4 p1, 0x0

    .line 216
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/types/XMLCatalog;->setChecked(Z)V

    return-void

    .line 209
    :cond_15
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/XMLCatalog;->tooManyAttributes()Lorg/apache/tools/ant/BuildException;

    move-result-object p1

    throw p1
.end method

.method public setClasspathRef(Lorg/apache/tools/ant/types/Reference;)V
    .registers 3

    .line 228
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/XMLCatalog;->isReference()Z

    move-result v0

    if-nez v0, :cond_12

    .line 231
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/XMLCatalog;->createClasspath()Lorg/apache/tools/ant/types/Path;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/Path;->setRefid(Lorg/apache/tools/ant/types/Reference;)V

    const/4 p1, 0x0

    .line 232
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/types/XMLCatalog;->setChecked(Z)V

    return-void

    .line 229
    :cond_12
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/XMLCatalog;->tooManyAttributes()Lorg/apache/tools/ant/BuildException;

    move-result-object p1

    throw p1
.end method

.method public setRefid(Lorg/apache/tools/ant/types/Reference;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 358
    iget-object v0, p0, Lorg/apache/tools/ant/types/XMLCatalog;->elements:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 361
    invoke-super {p0, p1}, Lorg/apache/tools/ant/types/DataType;->setRefid(Lorg/apache/tools/ant/types/Reference;)V

    return-void

    .line 359
    :cond_c
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/XMLCatalog;->tooManyAttributes()Lorg/apache/tools/ant/BuildException;

    move-result-object p1

    throw p1
.end method

###### Class org.apache.tools.ant.types.XMLCatalog.CatalogResolver (org.apache.tools.ant.types.XMLCatalog$CatalogResolver)
.class interface abstract Lorg/apache/tools/ant/types/XMLCatalog$CatalogResolver;
.super Ljava/lang/Object;
.source "XMLCatalog.java"

# interfaces
.implements Ljavax/xml/transform/URIResolver;
.implements Lorg/xml/sax/EntityResolver;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/types/XMLCatalog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x60a
    name = "CatalogResolver"
.end annotation


# virtual methods
.method public abstract resolveEntity(Ljava/lang/String;Ljava/lang/String;)Lorg/xml/sax/InputSource;
.end method

###### Class org.apache.tools.ant.types.XMLCatalog.ExternalResolver (org.apache.tools.ant.types.XMLCatalog$ExternalResolver)
.class Lorg/apache/tools/ant/types/XMLCatalog$ExternalResolver;
.super Ljava/lang/Object;
.source "XMLCatalog.java"

# interfaces
.implements Lorg/apache/tools/ant/types/XMLCatalog$CatalogResolver;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/types/XMLCatalog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ExternalResolver"
.end annotation


# instance fields
.field private externalCatalogsProcessed:Z

.field private parseCatalog:Ljava/lang/reflect/Method;

.field private resolve:Ljava/lang/reflect/Method;

.field private resolveEntity:Ljava/lang/reflect/Method;

.field private resolverImpl:Ljava/lang/Object;

.field private setXMLCatalog:Ljava/lang/reflect/Method;

.field final synthetic this$0:Lorg/apache/tools/ant/types/XMLCatalog;


# direct methods
.method public constructor <init>(Lorg/apache/tools/ant/types/XMLCatalog;Ljava/lang/Class;Ljava/lang/Object;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    .line 911
    iput-object p1, p0, Lorg/apache/tools/ant/types/XMLCatalog$ExternalResolver;->this$0:Lorg/apache/tools/ant/types/XMLCatalog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 900
    iput-object v0, p0, Lorg/apache/tools/ant/types/XMLCatalog$ExternalResolver;->setXMLCatalog:Ljava/lang/reflect/Method;

    .line 901
    iput-object v0, p0, Lorg/apache/tools/ant/types/XMLCatalog$ExternalResolver;->parseCatalog:Ljava/lang/reflect/Method;

    .line 902
    iput-object v0, p0, Lorg/apache/tools/ant/types/XMLCatalog$ExternalResolver;->resolveEntity:Ljava/lang/reflect/Method;

    .line 903
    iput-object v0, p0, Lorg/apache/tools/ant/types/XMLCatalog$ExternalResolver;->resolve:Ljava/lang/reflect/Method;

    const/4 v0, 0x0

    .line 908
    iput-boolean v0, p0, Lorg/apache/tools/ant/types/XMLCatalog$ExternalResolver;->externalCatalogsProcessed:Z

    .line 913
    iput-object p3, p0, Lorg/apache/tools/ant/types/XMLCatalog$ExternalResolver;->resolverImpl:Ljava/lang/Object;

    :try_start_13
    const-string p3, "setXMLCatalog"

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Class;

    .line 923
    const-class v3, Lorg/apache/tools/ant/types/XMLCatalog;

    aput-object v3, v2, v0

    invoke-virtual {p2, p3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p3

    iput-object p3, p0, Lorg/apache/tools/ant/types/XMLCatalog$ExternalResolver;->setXMLCatalog:Ljava/lang/reflect/Method;

    const-string p3, "parseCatalog"

    new-array v2, v1, [Ljava/lang/Class;

    .line 926
    const-class v3, Ljava/lang/String;

    aput-object v3, v2, v0

    invoke-virtual {p2, p3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p3

    iput-object p3, p0, Lorg/apache/tools/ant/types/XMLCatalog$ExternalResolver;->parseCatalog:Ljava/lang/reflect/Method;

    const-string p3, "resolveEntity"

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/Class;

    .line 929
    const-class v4, Ljava/lang/String;

    aput-object v4, v3, v0

    const-class v4, Ljava/lang/String;

    aput-object v4, v3, v1

    invoke-virtual {p2, p3, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p3

    iput-object p3, p0, Lorg/apache/tools/ant/types/XMLCatalog$ExternalResolver;->resolveEntity:Ljava/lang/reflect/Method;

    const-string p3, "resolve"

    new-array v2, v2, [Ljava/lang/Class;

    .line 932
    const-class v3, Ljava/lang/String;

    aput-object v3, v2, v0

    const-class v0, Ljava/lang/String;

    aput-object v0, v2, v1

    invoke-virtual {p2, p3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    iput-object p2, p0, Lorg/apache/tools/ant/types/XMLCatalog$ExternalResolver;->resolve:Ljava/lang/reflect/Method;
    :try_end_55
    .catch Ljava/lang/NoSuchMethodException; {:try_start_13 .. :try_end_55} :catch_5c

    const-string p2, "Apache resolver library found, xml-commons resolver will be used"

    const/4 p3, 0x3

    .line 938
    invoke-virtual {p1, p2, p3}, Lorg/apache/tools/ant/types/XMLCatalog;->log(Ljava/lang/String;I)V

    return-void

    :catch_5c
    move-exception p1

    .line 935
    new-instance p2, Lorg/apache/tools/ant/BuildException;

    invoke-direct {p2, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method

.method private processExternalCatalogs()V
    .registers 11

    .line 1087
    iget-boolean v0, p0, Lorg/apache/tools/ant/types/XMLCatalog$ExternalResolver;->externalCatalogsProcessed:Z

    const/4 v1, 0x1

    if-nez v0, :cond_85

    .line 1090
    :try_start_5
    iget-object v0, p0, Lorg/apache/tools/ant/types/XMLCatalog$ExternalResolver;->setXMLCatalog:Ljava/lang/reflect/Method;

    iget-object v2, p0, Lorg/apache/tools/ant/types/XMLCatalog$ExternalResolver;->resolverImpl:Ljava/lang/Object;

    new-array v3, v1, [Ljava/lang/Object;

    iget-object v4, p0, Lorg/apache/tools/ant/types/XMLCatalog$ExternalResolver;->this$0:Lorg/apache/tools/ant/types/XMLCatalog;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v0, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_13} :catch_7e

    .line 1096
    iget-object v0, p0, Lorg/apache/tools/ant/types/XMLCatalog$ExternalResolver;->this$0:Lorg/apache/tools/ant/types/XMLCatalog;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/XMLCatalog;->getCatalogPath()Lorg/apache/tools/ant/types/Path;

    move-result-object v0

    if-eqz v0, :cond_85

    .line 1098
    iget-object v0, p0, Lorg/apache/tools/ant/types/XMLCatalog$ExternalResolver;->this$0:Lorg/apache/tools/ant/types/XMLCatalog;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Using catalogpath \'"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lorg/apache/tools/ant/types/XMLCatalog$ExternalResolver;->this$0:Lorg/apache/tools/ant/types/XMLCatalog;

    invoke-virtual {v3}, Lorg/apache/tools/ant/types/XMLCatalog;->getCatalogPath()Lorg/apache/tools/ant/types/Path;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\'"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x4

    invoke-virtual {v0, v2, v3}, Lorg/apache/tools/ant/types/XMLCatalog;->log(Ljava/lang/String;I)V

    .line 1101
    iget-object v0, p0, Lorg/apache/tools/ant/types/XMLCatalog$ExternalResolver;->this$0:Lorg/apache/tools/ant/types/XMLCatalog;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/XMLCatalog;->getCatalogPath()Lorg/apache/tools/ant/types/Path;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Path;->list()[Ljava/lang/String;

    move-result-object v0

    array-length v2, v0

    move v4, v5

    :goto_48
    if-ge v4, v2, :cond_85

    aget-object v6, v0, v4

    .line 1102
    new-instance v7, Ljava/io/File;

    invoke-direct {v7, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1103
    iget-object v6, p0, Lorg/apache/tools/ant/types/XMLCatalog$ExternalResolver;->this$0:Lorg/apache/tools/ant/types/XMLCatalog;

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "Parsing "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8, v3}, Lorg/apache/tools/ant/types/XMLCatalog;->log(Ljava/lang/String;I)V

    .line 1105
    :try_start_65
    iget-object v6, p0, Lorg/apache/tools/ant/types/XMLCatalog$ExternalResolver;->parseCatalog:Ljava/lang/reflect/Method;

    iget-object v8, p0, Lorg/apache/tools/ant/types/XMLCatalog$ExternalResolver;->resolverImpl:Ljava/lang/Object;

    new-array v9, v1, [Ljava/lang/Object;

    invoke-virtual {v7}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v7

    aput-object v7, v9, v5

    invoke-virtual {v6, v8, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_74
    .catch Ljava/lang/Exception; {:try_start_65 .. :try_end_74} :catch_77

    add-int/lit8 v4, v4, 0x1

    goto :goto_48

    :catch_77
    move-exception v0

    .line 1107
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :catch_7e
    move-exception v0

    .line 1092
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 1112
    :cond_85
    iput-boolean v1, p0, Lorg/apache/tools/ant/types/XMLCatalog$ExternalResolver;->externalCatalogsProcessed:Z

    return-void
.end method


# virtual methods
.method public resolve(Ljava/lang/String;Ljava/lang/String;)Ljavax/xml/transform/Source;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/transform/TransformerException;
        }
    .end annotation

    .line 1000
    invoke-direct {p0}, Lorg/apache/tools/ant/types/XMLCatalog$ExternalResolver;->processExternalCatalogs()V

    .line 1002
    iget-object v0, p0, Lorg/apache/tools/ant/types/XMLCatalog$ExternalResolver;->this$0:Lorg/apache/tools/ant/types/XMLCatalog;

    invoke-static {v0, p1}, Lorg/apache/tools/ant/types/XMLCatalog;->access$000(Lorg/apache/tools/ant/types/XMLCatalog;Ljava/lang/String;)Lorg/apache/tools/ant/types/ResourceLocation;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x2

    if-eqz v0, :cond_88

    .line 1006
    iget-object v4, p0, Lorg/apache/tools/ant/types/XMLCatalog$ExternalResolver;->this$0:Lorg/apache/tools/ant/types/XMLCatalog;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Matching catalog entry found for uri: \'"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1007
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/ResourceLocation;->getPublicId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "\' location: \'"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 1008
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/ResourceLocation;->getLocation()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "\'"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x4

    .line 1006
    invoke-virtual {v4, v5, v6}, Lorg/apache/tools/ant/types/XMLCatalog;->log(Ljava/lang/String;I)V

    if-eqz p2, :cond_4b

    .line 1026
    :try_start_3d
    new-instance v4, Ljava/net/URL;

    invoke-direct {v4, p2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 1027
    new-instance v5, Lorg/apache/tools/ant/types/ResourceLocation;

    invoke-direct {v5}, Lorg/apache/tools/ant/types/ResourceLocation;-><init>()V
    :try_end_47
    .catch Ljava/net/MalformedURLException; {:try_start_3d .. :try_end_47} :catch_4b

    .line 1028
    :try_start_47
    invoke-virtual {v5, v4}, Lorg/apache/tools/ant/types/ResourceLocation;->setBase(Ljava/net/URL;)V
    :try_end_4a
    .catch Ljava/net/MalformedURLException; {:try_start_47 .. :try_end_4a} :catch_4c

    goto :goto_4c

    :catch_4b
    :cond_4b
    move-object v5, v0

    .line 1033
    :catch_4c
    :goto_4c
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/ResourceLocation;->getPublicId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Lorg/apache/tools/ant/types/ResourceLocation;->setPublicId(Ljava/lang/String;)V

    .line 1034
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/ResourceLocation;->getLocation()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Lorg/apache/tools/ant/types/ResourceLocation;->setLocation(Ljava/lang/String;)V

    .line 1036
    iget-object v0, p0, Lorg/apache/tools/ant/types/XMLCatalog$ExternalResolver;->this$0:Lorg/apache/tools/ant/types/XMLCatalog;

    invoke-static {v0, v5}, Lorg/apache/tools/ant/types/XMLCatalog;->access$100(Lorg/apache/tools/ant/types/XMLCatalog;Lorg/apache/tools/ant/types/ResourceLocation;)Lorg/xml/sax/InputSource;

    move-result-object v0

    if-nez v0, :cond_68

    .line 1039
    iget-object v0, p0, Lorg/apache/tools/ant/types/XMLCatalog$ExternalResolver;->this$0:Lorg/apache/tools/ant/types/XMLCatalog;

    invoke-static {v0, v5}, Lorg/apache/tools/ant/types/XMLCatalog;->access$200(Lorg/apache/tools/ant/types/XMLCatalog;Lorg/apache/tools/ant/types/ResourceLocation;)Lorg/xml/sax/InputSource;

    move-result-object v0

    :cond_68
    if-eqz v0, :cond_70

    .line 1043
    new-instance p1, Ljavax/xml/transform/sax/SAXSource;

    invoke-direct {p1, v0}, Ljavax/xml/transform/sax/SAXSource;-><init>(Lorg/xml/sax/InputSource;)V

    goto :goto_b8

    .line 1046
    :cond_70
    :try_start_70
    iget-object v0, p0, Lorg/apache/tools/ant/types/XMLCatalog$ExternalResolver;->resolve:Ljava/lang/reflect/Method;

    iget-object v4, p0, Lorg/apache/tools/ant/types/XMLCatalog$ExternalResolver;->resolverImpl:Ljava/lang/Object;

    new-array v3, v3, [Ljava/lang/Object;

    aput-object p1, v3, v2

    aput-object p2, v3, v1

    invoke-virtual {v0, v4, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljavax/xml/transform/sax/SAXSource;
    :try_end_80
    .catch Ljava/lang/Exception; {:try_start_70 .. :try_end_80} :catch_81

    goto :goto_b8

    :catch_81
    move-exception p1

    .line 1049
    new-instance p2, Lorg/apache/tools/ant/BuildException;

    invoke-direct {p2, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;)V

    throw p2

    :cond_88
    if-nez p2, :cond_a8

    .line 1063
    :try_start_8a
    invoke-static {}, Lorg/apache/tools/ant/types/XMLCatalog;->access$400()Lorg/apache/tools/ant/util/FileUtils;

    move-result-object p2

    iget-object v0, p0, Lorg/apache/tools/ant/types/XMLCatalog$ExternalResolver;->this$0:Lorg/apache/tools/ant/types/XMLCatalog;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/XMLCatalog;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/Project;->getBaseDir()Ljava/io/File;

    move-result-object v0

    invoke-virtual {p2, v0}, Lorg/apache/tools/ant/util/FileUtils;->getFileURL(Ljava/io/File;)Ljava/net/URL;

    move-result-object p2

    invoke-virtual {p2}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object p2
    :try_end_a0
    .catch Ljava/net/MalformedURLException; {:try_start_8a .. :try_end_a0} :catch_a1

    goto :goto_a8

    :catch_a1
    move-exception p1

    .line 1065
    new-instance p2, Ljavax/xml/transform/TransformerException;

    invoke-direct {p2, p1}, Ljavax/xml/transform/TransformerException;-><init>(Ljava/lang/Throwable;)V

    throw p2

    .line 1069
    :cond_a8
    :goto_a8
    :try_start_a8
    iget-object v0, p0, Lorg/apache/tools/ant/types/XMLCatalog$ExternalResolver;->resolve:Ljava/lang/reflect/Method;

    iget-object v4, p0, Lorg/apache/tools/ant/types/XMLCatalog$ExternalResolver;->resolverImpl:Ljava/lang/Object;

    new-array v3, v3, [Ljava/lang/Object;

    aput-object p1, v3, v2

    aput-object p2, v3, v1

    invoke-virtual {v0, v4, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljavax/xml/transform/sax/SAXSource;
    :try_end_b8
    .catch Ljava/lang/Exception; {:try_start_a8 .. :try_end_b8} :catch_b9

    :goto_b8
    return-object p1

    :catch_b9
    move-exception p1

    .line 1072
    new-instance p2, Lorg/apache/tools/ant/BuildException;

    invoke-direct {p2, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method

.method public resolveEntity(Ljava/lang/String;Ljava/lang/String;)Lorg/xml/sax/InputSource;
    .registers 10

    .line 946
    invoke-direct {p0}, Lorg/apache/tools/ant/types/XMLCatalog$ExternalResolver;->processExternalCatalogs()V

    .line 948
    iget-object v0, p0, Lorg/apache/tools/ant/types/XMLCatalog$ExternalResolver;->this$0:Lorg/apache/tools/ant/types/XMLCatalog;

    invoke-static {v0, p1}, Lorg/apache/tools/ant/types/XMLCatalog;->access$000(Lorg/apache/tools/ant/types/XMLCatalog;Ljava/lang/String;)Lorg/apache/tools/ant/types/ResourceLocation;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x2

    if-eqz v0, :cond_64

    .line 953
    iget-object v4, p0, Lorg/apache/tools/ant/types/XMLCatalog$ExternalResolver;->this$0:Lorg/apache/tools/ant/types/XMLCatalog;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Matching catalog entry found for publicId: \'"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 954
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/ResourceLocation;->getPublicId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "\' location: \'"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 955
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/ResourceLocation;->getLocation()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "\'"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x4

    .line 953
    invoke-virtual {v4, v5, v6}, Lorg/apache/tools/ant/types/XMLCatalog;->log(Ljava/lang/String;I)V

    .line 958
    iget-object v4, p0, Lorg/apache/tools/ant/types/XMLCatalog$ExternalResolver;->this$0:Lorg/apache/tools/ant/types/XMLCatalog;

    invoke-static {v4, v0}, Lorg/apache/tools/ant/types/XMLCatalog;->access$100(Lorg/apache/tools/ant/types/XMLCatalog;Lorg/apache/tools/ant/types/ResourceLocation;)Lorg/xml/sax/InputSource;

    move-result-object v4

    if-nez v4, :cond_49

    .line 961
    iget-object v4, p0, Lorg/apache/tools/ant/types/XMLCatalog$ExternalResolver;->this$0:Lorg/apache/tools/ant/types/XMLCatalog;

    invoke-static {v4, v0}, Lorg/apache/tools/ant/types/XMLCatalog;->access$200(Lorg/apache/tools/ant/types/XMLCatalog;Lorg/apache/tools/ant/types/ResourceLocation;)Lorg/xml/sax/InputSource;

    move-result-object v4

    :cond_49
    if-nez v4, :cond_75

    .line 966
    :try_start_4b
    iget-object v0, p0, Lorg/apache/tools/ant/types/XMLCatalog$ExternalResolver;->resolveEntity:Ljava/lang/reflect/Method;

    iget-object v4, p0, Lorg/apache/tools/ant/types/XMLCatalog$ExternalResolver;->resolverImpl:Ljava/lang/Object;

    new-array v3, v3, [Ljava/lang/Object;

    aput-object p1, v3, v2

    aput-object p2, v3, v1

    .line 967
    invoke-virtual {v0, v4, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    move-object v4, p1

    check-cast v4, Lorg/xml/sax/InputSource;
    :try_end_5c
    .catch Ljava/lang/Exception; {:try_start_4b .. :try_end_5c} :catch_5d

    goto :goto_75

    :catch_5d
    move-exception p1

    .line 970
    new-instance p2, Lorg/apache/tools/ant/BuildException;

    invoke-direct {p2, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;)V

    throw p2

    .line 983
    :cond_64
    :try_start_64
    iget-object v0, p0, Lorg/apache/tools/ant/types/XMLCatalog$ExternalResolver;->resolveEntity:Ljava/lang/reflect/Method;

    iget-object v4, p0, Lorg/apache/tools/ant/types/XMLCatalog$ExternalResolver;->resolverImpl:Ljava/lang/Object;

    new-array v3, v3, [Ljava/lang/Object;

    aput-object p1, v3, v2

    aput-object p2, v3, v1

    invoke-virtual {v0, v4, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    move-object v4, p1

    check-cast v4, Lorg/xml/sax/InputSource;
    :try_end_75
    .catch Ljava/lang/Exception; {:try_start_64 .. :try_end_75} :catch_76

    :cond_75
    :goto_75
    return-object v4

    :catch_76
    move-exception p1

    .line 986
    new-instance p2, Lorg/apache/tools/ant/BuildException;

    invoke-direct {p2, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method

###### Class org.apache.tools.ant.types.XMLCatalog.InternalResolver (org.apache.tools.ant.types.XMLCatalog$InternalResolver)
.class Lorg/apache/tools/ant/types/XMLCatalog$InternalResolver;
.super Ljava/lang/Object;
.source "XMLCatalog.java"

# interfaces
.implements Lorg/apache/tools/ant/types/XMLCatalog$CatalogResolver;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/types/XMLCatalog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "InternalResolver"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/apache/tools/ant/types/XMLCatalog;


# direct methods
.method public constructor <init>(Lorg/apache/tools/ant/types/XMLCatalog;)V
    .registers 4

    .line 803
    iput-object p1, p0, Lorg/apache/tools/ant/types/XMLCatalog$InternalResolver;->this$0:Lorg/apache/tools/ant/types/XMLCatalog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "Apache resolver library not found, internal resolver will be used"

    const/4 v1, 0x3

    .line 804
    invoke-virtual {p1, v0, v1}, Lorg/apache/tools/ant/types/XMLCatalog;->log(Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public resolve(Ljava/lang/String;Ljava/lang/String;)Ljavax/xml/transform/Source;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/transform/TransformerException;
        }
    .end annotation

    .line 841
    iget-object v0, p0, Lorg/apache/tools/ant/types/XMLCatalog$InternalResolver;->this$0:Lorg/apache/tools/ant/types/XMLCatalog;

    invoke-static {v0, p1}, Lorg/apache/tools/ant/types/XMLCatalog;->access$000(Lorg/apache/tools/ant/types/XMLCatalog;Ljava/lang/String;)Lorg/apache/tools/ant/types/ResourceLocation;

    move-result-object p1

    if-eqz p1, :cond_72

    .line 845
    iget-object v0, p0, Lorg/apache/tools/ant/types/XMLCatalog$InternalResolver;->this$0:Lorg/apache/tools/ant/types/XMLCatalog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Matching catalog entry found for uri: \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 846
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/ResourceLocation;->getPublicId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\' location: \'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 847
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/ResourceLocation;->getLocation()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x4

    .line 845
    invoke-virtual {v0, v1, v2}, Lorg/apache/tools/ant/types/XMLCatalog;->log(Ljava/lang/String;I)V

    if-eqz p2, :cond_45

    .line 863
    :try_start_37
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 864
    new-instance p2, Lorg/apache/tools/ant/types/ResourceLocation;

    invoke-direct {p2}, Lorg/apache/tools/ant/types/ResourceLocation;-><init>()V
    :try_end_41
    .catch Ljava/net/MalformedURLException; {:try_start_37 .. :try_end_41} :catch_45

    .line 865
    :try_start_41
    invoke-virtual {p2, v0}, Lorg/apache/tools/ant/types/ResourceLocation;->setBase(Ljava/net/URL;)V
    :try_end_44
    .catch Ljava/net/MalformedURLException; {:try_start_41 .. :try_end_44} :catch_46

    goto :goto_46

    :catch_45
    :cond_45
    move-object p2, p1

    .line 870
    :catch_46
    :goto_46
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/ResourceLocation;->getPublicId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lorg/apache/tools/ant/types/ResourceLocation;->setPublicId(Ljava/lang/String;)V

    .line 871
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/ResourceLocation;->getLocation()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lorg/apache/tools/ant/types/ResourceLocation;->setLocation(Ljava/lang/String;)V

    .line 873
    iget-object p1, p0, Lorg/apache/tools/ant/types/XMLCatalog$InternalResolver;->this$0:Lorg/apache/tools/ant/types/XMLCatalog;

    invoke-static {p1, p2}, Lorg/apache/tools/ant/types/XMLCatalog;->access$100(Lorg/apache/tools/ant/types/XMLCatalog;Lorg/apache/tools/ant/types/ResourceLocation;)Lorg/xml/sax/InputSource;

    move-result-object p1

    if-nez p1, :cond_62

    .line 876
    iget-object p1, p0, Lorg/apache/tools/ant/types/XMLCatalog$InternalResolver;->this$0:Lorg/apache/tools/ant/types/XMLCatalog;

    invoke-static {p1, p2}, Lorg/apache/tools/ant/types/XMLCatalog;->access$200(Lorg/apache/tools/ant/types/XMLCatalog;Lorg/apache/tools/ant/types/ResourceLocation;)Lorg/xml/sax/InputSource;

    move-result-object p1

    :cond_62
    if-nez p1, :cond_6a

    .line 880
    iget-object p1, p0, Lorg/apache/tools/ant/types/XMLCatalog$InternalResolver;->this$0:Lorg/apache/tools/ant/types/XMLCatalog;

    invoke-static {p1, p2}, Lorg/apache/tools/ant/types/XMLCatalog;->access$300(Lorg/apache/tools/ant/types/XMLCatalog;Lorg/apache/tools/ant/types/ResourceLocation;)Lorg/xml/sax/InputSource;

    move-result-object p1

    :cond_6a
    if-eqz p1, :cond_72

    .line 884
    new-instance p2, Ljavax/xml/transform/sax/SAXSource;

    invoke-direct {p2, p1}, Ljavax/xml/transform/sax/SAXSource;-><init>(Lorg/xml/sax/InputSource;)V

    goto :goto_73

    :cond_72
    const/4 p2, 0x0

    :goto_73
    return-object p2
.end method

.method public resolveEntity(Ljava/lang/String;Ljava/lang/String;)Lorg/xml/sax/InputSource;
    .registers 5

    .line 812
    iget-object p2, p0, Lorg/apache/tools/ant/types/XMLCatalog$InternalResolver;->this$0:Lorg/apache/tools/ant/types/XMLCatalog;

    invoke-static {p2, p1}, Lorg/apache/tools/ant/types/XMLCatalog;->access$000(Lorg/apache/tools/ant/types/XMLCatalog;Ljava/lang/String;)Lorg/apache/tools/ant/types/ResourceLocation;

    move-result-object p1

    if-eqz p1, :cond_4c

    .line 816
    iget-object p2, p0, Lorg/apache/tools/ant/types/XMLCatalog$InternalResolver;->this$0:Lorg/apache/tools/ant/types/XMLCatalog;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Matching catalog entry found for publicId: \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 817
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/ResourceLocation;->getPublicId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\' location: \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 818
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/ResourceLocation;->getLocation()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x4

    .line 816
    invoke-virtual {p2, v0, v1}, Lorg/apache/tools/ant/types/XMLCatalog;->log(Ljava/lang/String;I)V

    .line 821
    iget-object p2, p0, Lorg/apache/tools/ant/types/XMLCatalog$InternalResolver;->this$0:Lorg/apache/tools/ant/types/XMLCatalog;

    invoke-static {p2, p1}, Lorg/apache/tools/ant/types/XMLCatalog;->access$100(Lorg/apache/tools/ant/types/XMLCatalog;Lorg/apache/tools/ant/types/ResourceLocation;)Lorg/xml/sax/InputSource;

    move-result-object p2

    if-nez p2, :cond_43

    .line 824
    iget-object p2, p0, Lorg/apache/tools/ant/types/XMLCatalog$InternalResolver;->this$0:Lorg/apache/tools/ant/types/XMLCatalog;

    invoke-static {p2, p1}, Lorg/apache/tools/ant/types/XMLCatalog;->access$200(Lorg/apache/tools/ant/types/XMLCatalog;Lorg/apache/tools/ant/types/ResourceLocation;)Lorg/xml/sax/InputSource;

    move-result-object p2

    :cond_43
    if-nez p2, :cond_4d

    .line 828
    iget-object p2, p0, Lorg/apache/tools/ant/types/XMLCatalog$InternalResolver;->this$0:Lorg/apache/tools/ant/types/XMLCatalog;

    invoke-static {p2, p1}, Lorg/apache/tools/ant/types/XMLCatalog;->access$300(Lorg/apache/tools/ant/types/XMLCatalog;Lorg/apache/tools/ant/types/ResourceLocation;)Lorg/xml/sax/InputSource;

    move-result-object p2

    goto :goto_4d

    :cond_4c
    const/4 p2, 0x0

    :cond_4d
    :goto_4d
    return-object p2
.end method

###### Class org.apache.tools.ant.types.XMLCatalog$$ExternalSyntheticLambda0 (org.apache.tools.ant.types.XMLCatalog$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/apache/tools/ant/types/XMLCatalog$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/types/XMLCatalog$$ExternalSyntheticLambda0;->f$0:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 3

    iget-object v0, p0, Lorg/apache/tools/ant/types/XMLCatalog$$ExternalSyntheticLambda0;->f$0:Ljava/lang/String;

    check-cast p1, Lorg/apache/tools/ant/types/ResourceLocation;

    invoke-static {v0, p1}, Lorg/apache/tools/ant/types/XMLCatalog;->lambda$findMatchingEntry$0(Ljava/lang/String;Lorg/apache/tools/ant/types/ResourceLocation;)Z

    move-result p1

    return p1
.end method
