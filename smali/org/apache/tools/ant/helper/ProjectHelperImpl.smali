###### Class org.apache.tools.ant.helper.ProjectHelperImpl (org.apache.tools.ant.helper.ProjectHelperImpl)
.class public Lorg/apache/tools/ant/helper/ProjectHelperImpl;
.super Lorg/apache/tools/ant/ProjectHelper;
.source "ProjectHelperImpl.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/helper/ProjectHelperImpl$RootHandler;,
        Lorg/apache/tools/ant/helper/ProjectHelperImpl$DescriptionHandler;,
        Lorg/apache/tools/ant/helper/ProjectHelperImpl$DataTypeHandler;,
        Lorg/apache/tools/ant/helper/ProjectHelperImpl$TaskHandler;,
        Lorg/apache/tools/ant/helper/ProjectHelperImpl$NestedElementHandler;,
        Lorg/apache/tools/ant/helper/ProjectHelperImpl$TargetHandler;,
        Lorg/apache/tools/ant/helper/ProjectHelperImpl$ProjectHandler;,
        Lorg/apache/tools/ant/helper/ProjectHelperImpl$AbstractHandler;
    }
.end annotation


# static fields
.field private static final FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;


# instance fields
.field private buildFile:Ljava/io/File;

.field private buildFileParent:Ljava/io/File;

.field private implicitTarget:Lorg/apache/tools/ant/Target;

.field private locator:Lorg/xml/sax/Locator;

.field private parser:Lorg/xml/sax/Parser;

.field private project:Lorg/apache/tools/ant/Project;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 61
    invoke-static {}, Lorg/apache/tools/ant/util/FileUtils;->getFileUtils()Lorg/apache/tools/ant/util/FileUtils;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .line 98
    invoke-direct {p0}, Lorg/apache/tools/ant/ProjectHelper;-><init>()V

    .line 93
    new-instance v0, Lorg/apache/tools/ant/Target;

    invoke-direct {v0}, Lorg/apache/tools/ant/Target;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->implicitTarget:Lorg/apache/tools/ant/Target;

    const-string v1, ""

    .line 99
    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/Target;->setName(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$000(Lorg/apache/tools/ant/helper/ProjectHelperImpl;)Lorg/xml/sax/Parser;
    .registers 1

    .line 56
    iget-object p0, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->parser:Lorg/xml/sax/Parser;

    return-object p0
.end method

.method static synthetic access$100(Lorg/apache/tools/ant/helper/ProjectHelperImpl;)Lorg/xml/sax/Locator;
    .registers 1

    .line 56
    iget-object p0, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->locator:Lorg/xml/sax/Locator;

    return-object p0
.end method

.method static synthetic access$102(Lorg/apache/tools/ant/helper/ProjectHelperImpl;Lorg/xml/sax/Locator;)Lorg/xml/sax/Locator;
    .registers 2

    .line 56
    iput-object p1, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->locator:Lorg/xml/sax/Locator;

    return-object p1
.end method

.method static synthetic access$200(Lorg/apache/tools/ant/helper/ProjectHelperImpl;)Lorg/apache/tools/ant/Project;
    .registers 1

    .line 56
    iget-object p0, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->project:Lorg/apache/tools/ant/Project;

    return-object p0
.end method

.method static synthetic access$300()Lorg/apache/tools/ant/util/FileUtils;
    .registers 1

    .line 56
    sget-object v0, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    return-object v0
.end method

.method static synthetic access$400(Lorg/apache/tools/ant/helper/ProjectHelperImpl;)Ljava/io/File;
    .registers 1

    .line 56
    iget-object p0, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->buildFileParent:Ljava/io/File;

    return-object p0
.end method

.method static synthetic access$500(Lorg/apache/tools/ant/helper/ProjectHelperImpl;)Ljava/io/File;
    .registers 1

    .line 56
    iget-object p0, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->buildFile:Ljava/io/File;

    return-object p0
.end method

.method static synthetic access$600(Lorg/apache/tools/ant/helper/ProjectHelperImpl;)Lorg/apache/tools/ant/Target;
    .registers 1

    .line 56
    iget-object p0, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->implicitTarget:Lorg/apache/tools/ant/Target;

    return-object p0
.end method

.method static synthetic access$700(Lorg/apache/tools/ant/helper/ProjectHelperImpl;Lorg/xml/sax/DocumentHandler;Lorg/apache/tools/ant/Target;Ljava/lang/String;Lorg/xml/sax/AttributeList;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXParseException;
        }
    .end annotation

    .line 56
    invoke-static {p0, p1, p2, p3, p4}, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->handleElement(Lorg/apache/tools/ant/helper/ProjectHelperImpl;Lorg/xml/sax/DocumentHandler;Lorg/apache/tools/ant/Target;Ljava/lang/String;Lorg/xml/sax/AttributeList;)V

    return-void
.end method

.method static synthetic access$800(Lorg/apache/tools/ant/helper/ProjectHelperImpl;Ljava/lang/Object;Lorg/xml/sax/AttributeList;)V
    .registers 3

    .line 56
    invoke-direct {p0, p1, p2}, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->configureId(Ljava/lang/Object;Lorg/xml/sax/AttributeList;)V

    return-void
.end method

.method private configureId(Ljava/lang/Object;Lorg/xml/sax/AttributeList;)V
    .registers 4

    const-string v0, "id"

    .line 1030
    invoke-interface {p2, v0}, Lorg/xml/sax/AttributeList;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_d

    .line 1032
    iget-object v0, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->project:Lorg/apache/tools/ant/Project;

    invoke-virtual {v0, p2, p1}, Lorg/apache/tools/ant/Project;->addReference(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_d
    return-void
.end method

.method private static handleElement(Lorg/apache/tools/ant/helper/ProjectHelperImpl;Lorg/xml/sax/DocumentHandler;Lorg/apache/tools/ant/Target;Ljava/lang/String;Lorg/xml/sax/AttributeList;)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXParseException;
        }
    .end annotation

    const-string v0, "description"

    .line 610
    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 612
    new-instance p2, Lorg/apache/tools/ant/helper/ProjectHelperImpl$DescriptionHandler;

    invoke-direct {p2, p0, p1}, Lorg/apache/tools/ant/helper/ProjectHelperImpl$DescriptionHandler;-><init>(Lorg/apache/tools/ant/helper/ProjectHelperImpl;Lorg/xml/sax/DocumentHandler;)V

    goto :goto_31

    .line 613
    :cond_e
    iget-object v0, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->project:Lorg/apache/tools/ant/Project;

    invoke-virtual {v0}, Lorg/apache/tools/ant/Project;->getDataTypeDefinitions()Ljava/util/Hashtable;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_23

    .line 614
    new-instance v0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$DataTypeHandler;

    invoke-direct {v0, p0, p1, p2}, Lorg/apache/tools/ant/helper/ProjectHelperImpl$DataTypeHandler;-><init>(Lorg/apache/tools/ant/helper/ProjectHelperImpl;Lorg/xml/sax/DocumentHandler;Lorg/apache/tools/ant/Target;)V

    invoke-virtual {v0, p3, p4}, Lorg/apache/tools/ant/helper/ProjectHelperImpl$DataTypeHandler;->init(Ljava/lang/String;Lorg/xml/sax/AttributeList;)V

    goto :goto_31

    .line 616
    :cond_23
    new-instance v0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$TaskHandler;

    const/4 v5, 0x0

    move-object v1, v0

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v6, p2

    invoke-direct/range {v1 .. v6}, Lorg/apache/tools/ant/helper/ProjectHelperImpl$TaskHandler;-><init>(Lorg/apache/tools/ant/helper/ProjectHelperImpl;Lorg/xml/sax/DocumentHandler;Lorg/apache/tools/ant/TaskContainer;Lorg/apache/tools/ant/RuntimeConfigurable;Lorg/apache/tools/ant/Target;)V

    invoke-virtual {v0, p3, p4}, Lorg/apache/tools/ant/helper/ProjectHelperImpl$TaskHandler;->init(Ljava/lang/String;Lorg/xml/sax/AttributeList;)V

    :goto_31
    return-void
.end method


# virtual methods
.method public parse(Lorg/apache/tools/ant/Project;Ljava/lang/Object;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    const-string v0, "parsing buildfile "

    .line 111
    instance-of v1, p2, Ljava/io/File;

    if-eqz v1, :cond_10e

    .line 115
    check-cast p2, Ljava/io/File;

    .line 117
    iput-object p1, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->project:Lorg/apache/tools/ant/Project;

    .line 118
    new-instance v1, Ljava/io/File;

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->buildFile:Ljava/io/File;

    .line 119
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->buildFile:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->buildFileParent:Ljava/io/File;

    .line 122
    :try_start_22
    invoke-static {}, Lorg/apache/tools/ant/util/JAXPUtils;->getParser()Lorg/xml/sax/Parser;

    move-result-object v1

    iput-object v1, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->parser:Lorg/xml/sax/Parser;
    :try_end_28
    .catch Lorg/apache/tools/ant/BuildException; {:try_start_22 .. :try_end_28} :catch_29

    goto :goto_34

    .line 124
    :catch_29
    new-instance v1, Lorg/xml/sax/helpers/XMLReaderAdapter;

    invoke-static {}, Lorg/apache/tools/ant/util/JAXPUtils;->getXMLReader()Lorg/xml/sax/XMLReader;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/xml/sax/helpers/XMLReaderAdapter;-><init>(Lorg/xml/sax/XMLReader;)V

    iput-object v1, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->parser:Lorg/xml/sax/Parser;

    .line 127
    :goto_34
    :try_start_34
    invoke-virtual {p2}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/nio/file/OpenOption;

    invoke-static {v1, v2}, Ljava/nio/file/Files;->newInputStream(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/io/InputStream;

    move-result-object v1
    :try_end_3f
    .catch Lorg/xml/sax/SAXParseException; {:try_start_34 .. :try_end_3f} :catch_dc
    .catch Lorg/xml/sax/SAXException; {:try_start_34 .. :try_end_3f} :catch_c6
    .catch Ljava/io/FileNotFoundException; {:try_start_34 .. :try_end_3f} :catch_bf
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_34 .. :try_end_3f} :catch_b6
    .catch Ljava/io/IOException; {:try_start_34 .. :try_end_3f} :catch_9c

    .line 128
    :try_start_3f
    sget-object v2, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/apache/tools/ant/util/FileUtils;->toURI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 129
    new-instance v3, Lorg/xml/sax/InputSource;

    invoke-direct {v3, v1}, Lorg/xml/sax/InputSource;-><init>(Ljava/io/InputStream;)V

    .line 130
    invoke-virtual {v3, v2}, Lorg/xml/sax/InputSource;->setSystemId(Ljava/lang/String;)V

    .line 131
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " with URI = "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x3

    invoke-virtual {p1, p2, v0}, Lorg/apache/tools/ant/Project;->log(Ljava/lang/String;I)V

    .line 132
    new-instance p1, Lorg/apache/tools/ant/helper/ProjectHelperImpl$RootHandler;

    invoke-direct {p1, p0}, Lorg/apache/tools/ant/helper/ProjectHelperImpl$RootHandler;-><init>(Lorg/apache/tools/ant/helper/ProjectHelperImpl;)V

    .line 133
    iget-object p2, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->parser:Lorg/xml/sax/Parser;

    invoke-interface {p2, p1}, Lorg/xml/sax/Parser;->setDocumentHandler(Lorg/xml/sax/DocumentHandler;)V

    .line 134
    iget-object p2, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->parser:Lorg/xml/sax/Parser;

    invoke-interface {p2, p1}, Lorg/xml/sax/Parser;->setEntityResolver(Lorg/xml/sax/EntityResolver;)V

    .line 135
    iget-object p2, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->parser:Lorg/xml/sax/Parser;

    invoke-interface {p2, p1}, Lorg/xml/sax/Parser;->setErrorHandler(Lorg/xml/sax/ErrorHandler;)V

    .line 136
    iget-object p2, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->parser:Lorg/xml/sax/Parser;

    invoke-interface {p2, p1}, Lorg/xml/sax/Parser;->setDTDHandler(Lorg/xml/sax/DTDHandler;)V

    .line 137
    iget-object p1, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->parser:Lorg/xml/sax/Parser;

    invoke-interface {p1, v3}, Lorg/xml/sax/Parser;->parse(Lorg/xml/sax/InputSource;)V
    :try_end_8a
    .catchall {:try_start_3f .. :try_end_8a} :catchall_90

    if-eqz v1, :cond_8f

    .line 138
    :try_start_8c
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_8f
    .catch Lorg/xml/sax/SAXParseException; {:try_start_8c .. :try_end_8f} :catch_dc
    .catch Lorg/xml/sax/SAXException; {:try_start_8c .. :try_end_8f} :catch_c6
    .catch Ljava/io/FileNotFoundException; {:try_start_8c .. :try_end_8f} :catch_bf
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_8c .. :try_end_8f} :catch_b6
    .catch Ljava/io/IOException; {:try_start_8c .. :try_end_8f} :catch_9c

    :cond_8f
    return-void

    :catchall_90
    move-exception p1

    if-eqz v1, :cond_9b

    .line 127
    :try_start_93
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_96
    .catchall {:try_start_93 .. :try_end_96} :catchall_97

    goto :goto_9b

    :catchall_97
    move-exception p2

    :try_start_98
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_9b
    :goto_9b
    throw p1
    :try_end_9c
    .catch Lorg/xml/sax/SAXParseException; {:try_start_98 .. :try_end_9c} :catch_dc
    .catch Lorg/xml/sax/SAXException; {:try_start_98 .. :try_end_9c} :catch_c6
    .catch Ljava/io/FileNotFoundException; {:try_start_98 .. :try_end_9c} :catch_bf
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_98 .. :try_end_9c} :catch_b6
    .catch Ljava/io/IOException; {:try_start_98 .. :try_end_9c} :catch_9c

    :catch_9c
    move-exception p1

    .line 162
    new-instance p2, Lorg/apache/tools/ant/BuildException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Error reading project file: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p2, v0, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :catch_b6
    move-exception p1

    .line 160
    new-instance p2, Lorg/apache/tools/ant/BuildException;

    const-string v0, "Encoding of project file is invalid."

    invoke-direct {p2, v0, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :catch_bf
    move-exception p1

    .line 158
    new-instance p2, Lorg/apache/tools/ant/BuildException;

    invoke-direct {p2, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;)V

    throw p2

    :catch_c6
    move-exception p1

    .line 152
    invoke-virtual {p1}, Lorg/xml/sax/SAXException;->getException()Ljava/lang/Exception;

    move-result-object p2

    .line 153
    instance-of v0, p2, Lorg/apache/tools/ant/BuildException;

    if-eqz v0, :cond_d2

    .line 154
    check-cast p2, Lorg/apache/tools/ant/BuildException;

    throw p2

    .line 156
    :cond_d2
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    invoke-virtual {p1}, Lorg/xml/sax/SAXException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1, p2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :catch_dc
    move-exception p1

    .line 139
    new-instance p2, Lorg/apache/tools/ant/Location;

    invoke-virtual {p1}, Lorg/xml/sax/SAXParseException;->getSystemId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lorg/xml/sax/SAXParseException;->getLineNumber()I

    move-result v1

    .line 140
    invoke-virtual {p1}, Lorg/xml/sax/SAXParseException;->getColumnNumber()I

    move-result v2

    invoke-direct {p2, v0, v1, v2}, Lorg/apache/tools/ant/Location;-><init>(Ljava/lang/String;II)V

    .line 142
    invoke-virtual {p1}, Lorg/xml/sax/SAXParseException;->getException()Ljava/lang/Exception;

    move-result-object v0

    .line 143
    instance-of v1, v0, Lorg/apache/tools/ant/BuildException;

    if-eqz v1, :cond_104

    .line 144
    check-cast v0, Lorg/apache/tools/ant/BuildException;

    .line 145
    invoke-virtual {v0}, Lorg/apache/tools/ant/BuildException;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object p1

    sget-object v1, Lorg/apache/tools/ant/Location;->UNKNOWN_LOCATION:Lorg/apache/tools/ant/Location;

    if-ne p1, v1, :cond_103

    .line 146
    invoke-virtual {v0, p2}, Lorg/apache/tools/ant/BuildException;->setLocation(Lorg/apache/tools/ant/Location;)V

    .line 148
    :cond_103
    throw v0

    .line 150
    :cond_104
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    invoke-virtual {p1}, Lorg/xml/sax/SAXParseException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1, v0, p2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Lorg/apache/tools/ant/Location;)V

    throw v1

    .line 112
    :cond_10e
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string p2, "Only File source supported by default plugin"

    invoke-direct {p1, p2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class org.apache.tools.ant.helper.ProjectHelperImpl.AbstractHandler (org.apache.tools.ant.helper.ProjectHelperImpl$AbstractHandler)
.class Lorg/apache/tools/ant/helper/ProjectHelperImpl$AbstractHandler;
.super Lorg/xml/sax/HandlerBase;
.source "ProjectHelperImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/helper/ProjectHelperImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "AbstractHandler"
.end annotation


# instance fields
.field helperImpl:Lorg/apache/tools/ant/helper/ProjectHelperImpl;

.field protected parentHandler:Lorg/xml/sax/DocumentHandler;


# direct methods
.method public constructor <init>(Lorg/apache/tools/ant/helper/ProjectHelperImpl;Lorg/xml/sax/DocumentHandler;)V
    .registers 3

    .line 207
    invoke-direct {p0}, Lorg/xml/sax/HandlerBase;-><init>()V

    .line 208
    iput-object p2, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$AbstractHandler;->parentHandler:Lorg/xml/sax/DocumentHandler;

    .line 209
    iput-object p1, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$AbstractHandler;->helperImpl:Lorg/apache/tools/ant/helper/ProjectHelperImpl;

    .line 212
    invoke-static {p1}, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->access$000(Lorg/apache/tools/ant/helper/ProjectHelperImpl;)Lorg/xml/sax/Parser;

    move-result-object p1

    invoke-interface {p1, p0}, Lorg/xml/sax/Parser;->setDocumentHandler(Lorg/xml/sax/DocumentHandler;)V

    return-void
.end method


# virtual methods
.method public characters([CII)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXParseException;
        }
    .end annotation

    .line 244
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p1, p2, p3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 246
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_10

    return-void

    .line 247
    :cond_10
    new-instance p2, Lorg/xml/sax/SAXParseException;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Unexpected text \""

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, "\""

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object p3, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$AbstractHandler;->helperImpl:Lorg/apache/tools/ant/helper/ProjectHelperImpl;

    invoke-static {p3}, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->access$100(Lorg/apache/tools/ant/helper/ProjectHelperImpl;)Lorg/xml/sax/Locator;

    move-result-object p3

    invoke-direct {p2, p1, p3}, Lorg/xml/sax/SAXParseException;-><init>(Ljava/lang/String;Lorg/xml/sax/Locator;)V

    throw p2
.end method

.method public endElement(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    .line 264
    iget-object p1, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$AbstractHandler;->helperImpl:Lorg/apache/tools/ant/helper/ProjectHelperImpl;

    invoke-static {p1}, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->access$000(Lorg/apache/tools/ant/helper/ProjectHelperImpl;)Lorg/xml/sax/Parser;

    move-result-object p1

    iget-object v0, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$AbstractHandler;->parentHandler:Lorg/xml/sax/DocumentHandler;

    invoke-interface {p1, v0}, Lorg/xml/sax/Parser;->setDocumentHandler(Lorg/xml/sax/DocumentHandler;)V

    return-void
.end method

.method public startElement(Ljava/lang/String;Lorg/xml/sax/AttributeList;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXParseException;
        }
    .end annotation

    .line 228
    new-instance p2, Lorg/xml/sax/SAXParseException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unexpected element \""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\""

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$AbstractHandler;->helperImpl:Lorg/apache/tools/ant/helper/ProjectHelperImpl;

    invoke-static {v0}, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->access$100(Lorg/apache/tools/ant/helper/ProjectHelperImpl;)Lorg/xml/sax/Locator;

    move-result-object v0

    invoke-direct {p2, p1, v0}, Lorg/xml/sax/SAXParseException;-><init>(Ljava/lang/String;Lorg/xml/sax/Locator;)V

    throw p2
.end method

###### Class org.apache.tools.ant.helper.ProjectHelperImpl.DataTypeHandler (org.apache.tools.ant.helper.ProjectHelperImpl$DataTypeHandler)
.class Lorg/apache/tools/ant/helper/ProjectHelperImpl$DataTypeHandler;
.super Lorg/apache/tools/ant/helper/ProjectHelperImpl$AbstractHandler;
.source "ProjectHelperImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/helper/ProjectHelperImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "DataTypeHandler"
.end annotation


# instance fields
.field private element:Ljava/lang/Object;

.field private target:Lorg/apache/tools/ant/Target;

.field private wrapper:Lorg/apache/tools/ant/RuntimeConfigurable;


# direct methods
.method public constructor <init>(Lorg/apache/tools/ant/helper/ProjectHelperImpl;Lorg/xml/sax/DocumentHandler;Lorg/apache/tools/ant/Target;)V
    .registers 4

    .line 954
    invoke-direct {p0, p1, p2}, Lorg/apache/tools/ant/helper/ProjectHelperImpl$AbstractHandler;-><init>(Lorg/apache/tools/ant/helper/ProjectHelperImpl;Lorg/xml/sax/DocumentHandler;)V

    const/4 p1, 0x0

    .line 940
    iput-object p1, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$DataTypeHandler;->wrapper:Lorg/apache/tools/ant/RuntimeConfigurable;

    .line 955
    iput-object p3, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$DataTypeHandler;->target:Lorg/apache/tools/ant/Target;

    return-void
.end method


# virtual methods
.method public characters([CII)V
    .registers 5

    .line 999
    iget-object v0, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$DataTypeHandler;->wrapper:Lorg/apache/tools/ant/RuntimeConfigurable;

    invoke-virtual {v0, p1, p2, p3}, Lorg/apache/tools/ant/RuntimeConfigurable;->addText([CII)V

    return-void
.end method

.method public init(Ljava/lang/String;Lorg/xml/sax/AttributeList;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXParseException;
        }
    .end annotation

    const-string v0, "Unknown data type "

    .line 976
    :try_start_2
    iget-object v1, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$DataTypeHandler;->helperImpl:Lorg/apache/tools/ant/helper/ProjectHelperImpl;

    invoke-static {v1}, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->access$200(Lorg/apache/tools/ant/helper/ProjectHelperImpl;)Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-virtual {v1, p1}, Lorg/apache/tools/ant/Project;->createDataType(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$DataTypeHandler;->element:Ljava/lang/Object;

    if-eqz v1, :cond_24

    .line 980
    new-instance v0, Lorg/apache/tools/ant/RuntimeConfigurable;

    iget-object v1, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$DataTypeHandler;->element:Ljava/lang/Object;

    invoke-direct {v0, v1, p1}, Lorg/apache/tools/ant/RuntimeConfigurable;-><init>(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$DataTypeHandler;->wrapper:Lorg/apache/tools/ant/RuntimeConfigurable;

    .line 981
    invoke-virtual {v0, p2}, Lorg/apache/tools/ant/RuntimeConfigurable;->setAttributes(Lorg/xml/sax/AttributeList;)V

    .line 982
    iget-object p1, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$DataTypeHandler;->target:Lorg/apache/tools/ant/Target;

    iget-object p2, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$DataTypeHandler;->wrapper:Lorg/apache/tools/ant/RuntimeConfigurable;

    invoke-virtual {p1, p2}, Lorg/apache/tools/ant/Target;->addDataType(Lorg/apache/tools/ant/RuntimeConfigurable;)V

    return-void

    .line 978
    :cond_24
    new-instance p2, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_37
    .catch Lorg/apache/tools/ant/BuildException; {:try_start_2 .. :try_end_37} :catch_37

    :catch_37
    move-exception p1

    .line 984
    new-instance p2, Lorg/xml/sax/SAXParseException;

    invoke-virtual {p1}, Lorg/apache/tools/ant/BuildException;->getMessage()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$DataTypeHandler;->helperImpl:Lorg/apache/tools/ant/helper/ProjectHelperImpl;

    invoke-static {v1}, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->access$100(Lorg/apache/tools/ant/helper/ProjectHelperImpl;)Lorg/xml/sax/Locator;

    move-result-object v1

    invoke-direct {p2, v0, v1, p1}, Lorg/xml/sax/SAXParseException;-><init>(Ljava/lang/String;Lorg/xml/sax/Locator;Ljava/lang/Exception;)V

    throw p2
.end method

.method public startElement(Ljava/lang/String;Lorg/xml/sax/AttributeList;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXParseException;
        }
    .end annotation

    .line 1015
    new-instance v6, Lorg/apache/tools/ant/helper/ProjectHelperImpl$NestedElementHandler;

    iget-object v1, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$DataTypeHandler;->helperImpl:Lorg/apache/tools/ant/helper/ProjectHelperImpl;

    iget-object v3, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$DataTypeHandler;->element:Ljava/lang/Object;

    iget-object v4, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$DataTypeHandler;->wrapper:Lorg/apache/tools/ant/RuntimeConfigurable;

    iget-object v5, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$DataTypeHandler;->target:Lorg/apache/tools/ant/Target;

    move-object v0, v6

    move-object v2, p0

    invoke-direct/range {v0 .. v5}, Lorg/apache/tools/ant/helper/ProjectHelperImpl$NestedElementHandler;-><init>(Lorg/apache/tools/ant/helper/ProjectHelperImpl;Lorg/xml/sax/DocumentHandler;Ljava/lang/Object;Lorg/apache/tools/ant/RuntimeConfigurable;Lorg/apache/tools/ant/Target;)V

    invoke-virtual {v6, p1, p2}, Lorg/apache/tools/ant/helper/ProjectHelperImpl$NestedElementHandler;->init(Ljava/lang/String;Lorg/xml/sax/AttributeList;)V

    return-void
.end method

###### Class org.apache.tools.ant.helper.ProjectHelperImpl.DescriptionHandler (org.apache.tools.ant.helper.ProjectHelperImpl$DescriptionHandler)
.class Lorg/apache/tools/ant/helper/ProjectHelperImpl$DescriptionHandler;
.super Lorg/apache/tools/ant/helper/ProjectHelperImpl$AbstractHandler;
.source "ProjectHelperImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/helper/ProjectHelperImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "DescriptionHandler"
.end annotation


# direct methods
.method public constructor <init>(Lorg/apache/tools/ant/helper/ProjectHelperImpl;Lorg/xml/sax/DocumentHandler;)V
    .registers 3

    .line 634
    invoke-direct {p0, p1, p2}, Lorg/apache/tools/ant/helper/ProjectHelperImpl$AbstractHandler;-><init>(Lorg/apache/tools/ant/helper/ProjectHelperImpl;Lorg/xml/sax/DocumentHandler;)V

    return-void
.end method


# virtual methods
.method public characters([CII)V
    .registers 5

    .line 646
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p1, p2, p3}, Ljava/lang/String;-><init>([CII)V

    .line 647
    iget-object p1, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$DescriptionHandler;->helperImpl:Lorg/apache/tools/ant/helper/ProjectHelperImpl;

    invoke-static {p1}, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->access$200(Lorg/apache/tools/ant/helper/ProjectHelperImpl;)Lorg/apache/tools/ant/Project;

    move-result-object p1

    invoke-virtual {p1}, Lorg/apache/tools/ant/Project;->getDescription()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_1b

    .line 649
    iget-object p1, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$DescriptionHandler;->helperImpl:Lorg/apache/tools/ant/helper/ProjectHelperImpl;

    invoke-static {p1}, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->access$200(Lorg/apache/tools/ant/helper/ProjectHelperImpl;)Lorg/apache/tools/ant/Project;

    move-result-object p1

    invoke-virtual {p1, v0}, Lorg/apache/tools/ant/Project;->setDescription(Ljava/lang/String;)V

    goto :goto_35

    .line 651
    :cond_1b
    iget-object p2, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$DescriptionHandler;->helperImpl:Lorg/apache/tools/ant/helper/ProjectHelperImpl;

    invoke-static {p2}, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->access$200(Lorg/apache/tools/ant/helper/ProjectHelperImpl;)Lorg/apache/tools/ant/Project;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lorg/apache/tools/ant/Project;->setDescription(Ljava/lang/String;)V

    :goto_35
    return-void
.end method

###### Class org.apache.tools.ant.helper.ProjectHelperImpl.NestedElementHandler (org.apache.tools.ant.helper.ProjectHelperImpl$NestedElementHandler)
.class Lorg/apache/tools/ant/helper/ProjectHelperImpl$NestedElementHandler;
.super Lorg/apache/tools/ant/helper/ProjectHelperImpl$AbstractHandler;
.source "ProjectHelperImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/helper/ProjectHelperImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "NestedElementHandler"
.end annotation


# instance fields
.field private child:Ljava/lang/Object;

.field private childWrapper:Lorg/apache/tools/ant/RuntimeConfigurable;

.field private parent:Ljava/lang/Object;

.field private parentWrapper:Lorg/apache/tools/ant/RuntimeConfigurable;

.field private target:Lorg/apache/tools/ant/Target;


# direct methods
.method public constructor <init>(Lorg/apache/tools/ant/helper/ProjectHelperImpl;Lorg/xml/sax/DocumentHandler;Ljava/lang/Object;Lorg/apache/tools/ant/RuntimeConfigurable;Lorg/apache/tools/ant/Target;)V
    .registers 6

    .line 840
    invoke-direct {p0, p1, p2}, Lorg/apache/tools/ant/helper/ProjectHelperImpl$AbstractHandler;-><init>(Lorg/apache/tools/ant/helper/ProjectHelperImpl;Lorg/xml/sax/DocumentHandler;)V

    const/4 p1, 0x0

    .line 814
    iput-object p1, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$NestedElementHandler;->childWrapper:Lorg/apache/tools/ant/RuntimeConfigurable;

    .line 842
    instance-of p1, p3, Lorg/apache/tools/ant/TypeAdapter;

    if-eqz p1, :cond_13

    .line 843
    check-cast p3, Lorg/apache/tools/ant/TypeAdapter;

    invoke-interface {p3}, Lorg/apache/tools/ant/TypeAdapter;->getProxy()Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$NestedElementHandler;->parent:Ljava/lang/Object;

    goto :goto_15

    .line 845
    :cond_13
    iput-object p3, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$NestedElementHandler;->parent:Ljava/lang/Object;

    .line 847
    :goto_15
    iput-object p4, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$NestedElementHandler;->parentWrapper:Lorg/apache/tools/ant/RuntimeConfigurable;

    .line 848
    iput-object p5, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$NestedElementHandler;->target:Lorg/apache/tools/ant/Target;

    return-void
.end method


# virtual methods
.method public characters([CII)V
    .registers 5

    .line 900
    iget-object v0, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$NestedElementHandler;->childWrapper:Lorg/apache/tools/ant/RuntimeConfigurable;

    invoke-virtual {v0, p1, p2, p3}, Lorg/apache/tools/ant/RuntimeConfigurable;->addText([CII)V

    return-void
.end method

.method public init(Ljava/lang/String;Lorg/xml/sax/AttributeList;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXParseException;
        }
    .end annotation

    .line 868
    iget-object v0, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$NestedElementHandler;->parent:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 869
    iget-object v1, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$NestedElementHandler;->helperImpl:Lorg/apache/tools/ant/helper/ProjectHelperImpl;

    invoke-static {v1}, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->access$200(Lorg/apache/tools/ant/helper/ProjectHelperImpl;)Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-static {v1, v0}, Lorg/apache/tools/ant/IntrospectionHelper;->getHelper(Lorg/apache/tools/ant/Project;Ljava/lang/Class;)Lorg/apache/tools/ant/IntrospectionHelper;

    move-result-object v0

    .line 872
    :try_start_10
    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {p1, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 873
    iget-object v2, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$NestedElementHandler;->parent:Ljava/lang/Object;

    instance-of v2, v2, Lorg/apache/tools/ant/UnknownElement;

    if-eqz v2, :cond_34

    .line 874
    new-instance v0, Lorg/apache/tools/ant/UnknownElement;

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/UnknownElement;-><init>(Ljava/lang/String;)V

    .line 875
    iget-object v1, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$NestedElementHandler;->helperImpl:Lorg/apache/tools/ant/helper/ProjectHelperImpl;

    invoke-static {v1}, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->access$200(Lorg/apache/tools/ant/helper/ProjectHelperImpl;)Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/UnknownElement;->setProject(Lorg/apache/tools/ant/Project;)V

    .line 876
    iget-object v1, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$NestedElementHandler;->parent:Ljava/lang/Object;

    check-cast v1, Lorg/apache/tools/ant/UnknownElement;

    invoke-virtual {v1, v0}, Lorg/apache/tools/ant/UnknownElement;->addChild(Lorg/apache/tools/ant/UnknownElement;)V

    .line 877
    iput-object v0, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$NestedElementHandler;->child:Ljava/lang/Object;

    goto :goto_42

    .line 879
    :cond_34
    iget-object v2, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$NestedElementHandler;->helperImpl:Lorg/apache/tools/ant/helper/ProjectHelperImpl;

    invoke-static {v2}, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->access$200(Lorg/apache/tools/ant/helper/ProjectHelperImpl;)Lorg/apache/tools/ant/Project;

    move-result-object v2

    iget-object v3, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$NestedElementHandler;->parent:Ljava/lang/Object;

    invoke-virtual {v0, v2, v3, v1}, Lorg/apache/tools/ant/IntrospectionHelper;->createElement(Lorg/apache/tools/ant/Project;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$NestedElementHandler;->child:Ljava/lang/Object;

    .line 881
    :goto_42
    iget-object v0, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$NestedElementHandler;->helperImpl:Lorg/apache/tools/ant/helper/ProjectHelperImpl;

    iget-object v1, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$NestedElementHandler;->child:Ljava/lang/Object;

    invoke-static {v0, v1, p2}, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->access$800(Lorg/apache/tools/ant/helper/ProjectHelperImpl;Ljava/lang/Object;Lorg/xml/sax/AttributeList;)V

    .line 883
    new-instance v0, Lorg/apache/tools/ant/RuntimeConfigurable;

    iget-object v1, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$NestedElementHandler;->child:Ljava/lang/Object;

    invoke-direct {v0, v1, p1}, Lorg/apache/tools/ant/RuntimeConfigurable;-><init>(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$NestedElementHandler;->childWrapper:Lorg/apache/tools/ant/RuntimeConfigurable;

    .line 884
    invoke-virtual {v0, p2}, Lorg/apache/tools/ant/RuntimeConfigurable;->setAttributes(Lorg/xml/sax/AttributeList;)V

    .line 885
    iget-object p1, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$NestedElementHandler;->parentWrapper:Lorg/apache/tools/ant/RuntimeConfigurable;

    iget-object p2, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$NestedElementHandler;->childWrapper:Lorg/apache/tools/ant/RuntimeConfigurable;

    invoke-virtual {p1, p2}, Lorg/apache/tools/ant/RuntimeConfigurable;->addChild(Lorg/apache/tools/ant/RuntimeConfigurable;)V
    :try_end_5c
    .catch Lorg/apache/tools/ant/BuildException; {:try_start_10 .. :try_end_5c} :catch_5d

    return-void

    :catch_5d
    move-exception p1

    .line 887
    new-instance p2, Lorg/xml/sax/SAXParseException;

    invoke-virtual {p1}, Lorg/apache/tools/ant/BuildException;->getMessage()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$NestedElementHandler;->helperImpl:Lorg/apache/tools/ant/helper/ProjectHelperImpl;

    invoke-static {v1}, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->access$100(Lorg/apache/tools/ant/helper/ProjectHelperImpl;)Lorg/xml/sax/Locator;

    move-result-object v1

    invoke-direct {p2, v0, v1, p1}, Lorg/xml/sax/SAXParseException;-><init>(Ljava/lang/String;Lorg/xml/sax/Locator;Ljava/lang/Exception;)V

    throw p2
.end method

.method public startElement(Ljava/lang/String;Lorg/xml/sax/AttributeList;)V
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXParseException;
        }
    .end annotation

    .line 917
    iget-object v0, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$NestedElementHandler;->child:Ljava/lang/Object;

    instance-of v0, v0, Lorg/apache/tools/ant/TaskContainer;

    if-eqz v0, :cond_1c

    .line 920
    new-instance v0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$TaskHandler;

    iget-object v2, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$NestedElementHandler;->helperImpl:Lorg/apache/tools/ant/helper/ProjectHelperImpl;

    iget-object v1, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$NestedElementHandler;->child:Ljava/lang/Object;

    move-object v4, v1

    check-cast v4, Lorg/apache/tools/ant/TaskContainer;

    iget-object v5, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$NestedElementHandler;->childWrapper:Lorg/apache/tools/ant/RuntimeConfigurable;

    iget-object v6, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$NestedElementHandler;->target:Lorg/apache/tools/ant/Target;

    move-object v1, v0

    move-object v3, p0

    invoke-direct/range {v1 .. v6}, Lorg/apache/tools/ant/helper/ProjectHelperImpl$TaskHandler;-><init>(Lorg/apache/tools/ant/helper/ProjectHelperImpl;Lorg/xml/sax/DocumentHandler;Lorg/apache/tools/ant/TaskContainer;Lorg/apache/tools/ant/RuntimeConfigurable;Lorg/apache/tools/ant/Target;)V

    .line 921
    invoke-virtual {v0, p1, p2}, Lorg/apache/tools/ant/helper/ProjectHelperImpl$TaskHandler;->init(Ljava/lang/String;Lorg/xml/sax/AttributeList;)V

    goto :goto_2e

    .line 923
    :cond_1c
    new-instance v0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$NestedElementHandler;

    iget-object v8, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$NestedElementHandler;->helperImpl:Lorg/apache/tools/ant/helper/ProjectHelperImpl;

    iget-object v10, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$NestedElementHandler;->child:Ljava/lang/Object;

    iget-object v11, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$NestedElementHandler;->childWrapper:Lorg/apache/tools/ant/RuntimeConfigurable;

    iget-object v12, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$NestedElementHandler;->target:Lorg/apache/tools/ant/Target;

    move-object v7, v0

    move-object v9, p0

    invoke-direct/range {v7 .. v12}, Lorg/apache/tools/ant/helper/ProjectHelperImpl$NestedElementHandler;-><init>(Lorg/apache/tools/ant/helper/ProjectHelperImpl;Lorg/xml/sax/DocumentHandler;Ljava/lang/Object;Lorg/apache/tools/ant/RuntimeConfigurable;Lorg/apache/tools/ant/Target;)V

    invoke-virtual {v0, p1, p2}, Lorg/apache/tools/ant/helper/ProjectHelperImpl$NestedElementHandler;->init(Ljava/lang/String;Lorg/xml/sax/AttributeList;)V

    :goto_2e
    return-void
.end method

###### Class org.apache.tools.ant.helper.ProjectHelperImpl.ProjectHandler (org.apache.tools.ant.helper.ProjectHelperImpl$ProjectHandler)
.class Lorg/apache/tools/ant/helper/ProjectHelperImpl$ProjectHandler;
.super Lorg/apache/tools/ant/helper/ProjectHelperImpl$AbstractHandler;
.source "ProjectHelperImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/helper/ProjectHelperImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ProjectHandler"
.end annotation


# direct methods
.method public constructor <init>(Lorg/apache/tools/ant/helper/ProjectHelperImpl;Lorg/xml/sax/DocumentHandler;)V
    .registers 3

    .line 361
    invoke-direct {p0, p1, p2}, Lorg/apache/tools/ant/helper/ProjectHelperImpl$AbstractHandler;-><init>(Lorg/apache/tools/ant/helper/ProjectHelperImpl;Lorg/xml/sax/DocumentHandler;)V

    return-void
.end method

.method private handleTarget(Ljava/lang/String;Lorg/xml/sax/AttributeList;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXParseException;
        }
    .end annotation

    .line 479
    new-instance v0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$TargetHandler;

    iget-object v1, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$ProjectHandler;->helperImpl:Lorg/apache/tools/ant/helper/ProjectHelperImpl;

    invoke-direct {v0, v1, p0}, Lorg/apache/tools/ant/helper/ProjectHelperImpl$TargetHandler;-><init>(Lorg/apache/tools/ant/helper/ProjectHelperImpl;Lorg/xml/sax/DocumentHandler;)V

    invoke-virtual {v0, p1, p2}, Lorg/apache/tools/ant/helper/ProjectHelperImpl$TargetHandler;->init(Ljava/lang/String;Lorg/xml/sax/AttributeList;)V

    return-void
.end method


# virtual methods
.method public init(Ljava/lang/String;Lorg/xml/sax/AttributeList;)V
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXParseException;
        }
    .end annotation

    const/4 p1, 0x0

    const/4 v0, 0x0

    move-object v1, p1

    move-object v2, v1

    move-object v3, v2

    move v4, v0

    .line 386
    :goto_6
    invoke-interface {p2}, Lorg/xml/sax/AttributeList;->getLength()I

    move-result v5

    const-string v6, "basedir"

    if-ge v4, v5, :cond_79

    .line 387
    invoke-interface {p2, v4}, Lorg/xml/sax/AttributeList;->getName(I)Ljava/lang/String;

    move-result-object v5

    .line 388
    invoke-interface {p2, v4}, Lorg/xml/sax/AttributeList;->getValue(I)Ljava/lang/String;

    move-result-object v7

    .line 389
    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result v8

    const/4 v9, -0x1

    sparse-switch v8, :sswitch_data_132

    goto :goto_4b

    :sswitch_22
    const-string v6, "default"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2b

    goto :goto_4b

    :cond_2b
    const/4 v9, 0x3

    goto :goto_4b

    :sswitch_2d
    const-string v6, "name"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_36

    goto :goto_4b

    :cond_36
    const/4 v9, 0x2

    goto :goto_4b

    :sswitch_38
    const-string v6, "id"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_41

    goto :goto_4b

    :cond_41
    const/4 v9, 0x1

    goto :goto_4b

    :sswitch_43
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_4a

    goto :goto_4b

    :cond_4a
    move v9, v0

    :goto_4b
    packed-switch v9, :pswitch_data_144

    .line 403
    new-instance p1, Lorg/xml/sax/SAXParseException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Unexpected attribute \""

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "\""

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$ProjectHandler;->helperImpl:Lorg/apache/tools/ant/helper/ProjectHelperImpl;

    .line 404
    invoke-static {v0}, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->access$100(Lorg/apache/tools/ant/helper/ProjectHelperImpl;)Lorg/xml/sax/Locator;

    move-result-object v0

    invoke-direct {p1, p2, v0}, Lorg/xml/sax/SAXParseException;-><init>(Ljava/lang/String;Lorg/xml/sax/Locator;)V

    throw p1

    :pswitch_6f
    move-object p1, v7

    goto :goto_76

    :pswitch_71
    move-object v1, v7

    goto :goto_76

    :pswitch_73
    move-object v2, v7

    goto :goto_76

    :pswitch_75
    move-object v3, v7

    :goto_76
    add-int/lit8 v4, v4, 0x1

    goto :goto_6

    :cond_79
    if-eqz p1, :cond_129

    .line 408
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_129

    .line 409
    iget-object p2, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$ProjectHandler;->helperImpl:Lorg/apache/tools/ant/helper/ProjectHelperImpl;

    invoke-static {p2}, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->access$200(Lorg/apache/tools/ant/helper/ProjectHelperImpl;)Lorg/apache/tools/ant/Project;

    move-result-object p2

    invoke-virtual {p2, p1}, Lorg/apache/tools/ant/Project;->setDefault(Ljava/lang/String;)V

    if-eqz v1, :cond_a4

    .line 415
    iget-object p1, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$ProjectHandler;->helperImpl:Lorg/apache/tools/ant/helper/ProjectHelperImpl;

    invoke-static {p1}, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->access$200(Lorg/apache/tools/ant/helper/ProjectHelperImpl;)Lorg/apache/tools/ant/Project;

    move-result-object p1

    invoke-virtual {p1, v1}, Lorg/apache/tools/ant/Project;->setName(Ljava/lang/String;)V

    .line 416
    iget-object p1, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$ProjectHandler;->helperImpl:Lorg/apache/tools/ant/helper/ProjectHelperImpl;

    invoke-static {p1}, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->access$200(Lorg/apache/tools/ant/helper/ProjectHelperImpl;)Lorg/apache/tools/ant/Project;

    move-result-object p1

    iget-object p2, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$ProjectHandler;->helperImpl:Lorg/apache/tools/ant/helper/ProjectHelperImpl;

    invoke-static {p2}, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->access$200(Lorg/apache/tools/ant/helper/ProjectHelperImpl;)Lorg/apache/tools/ant/Project;

    move-result-object p2

    invoke-virtual {p1, v1, p2}, Lorg/apache/tools/ant/Project;->addReference(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_a4
    if-eqz v2, :cond_b5

    .line 420
    iget-object p1, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$ProjectHandler;->helperImpl:Lorg/apache/tools/ant/helper/ProjectHelperImpl;

    invoke-static {p1}, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->access$200(Lorg/apache/tools/ant/helper/ProjectHelperImpl;)Lorg/apache/tools/ant/Project;

    move-result-object p1

    iget-object p2, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$ProjectHandler;->helperImpl:Lorg/apache/tools/ant/helper/ProjectHelperImpl;

    invoke-static {p2}, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->access$200(Lorg/apache/tools/ant/helper/ProjectHelperImpl;)Lorg/apache/tools/ant/Project;

    move-result-object p2

    invoke-virtual {p1, v2, p2}, Lorg/apache/tools/ant/Project;->addReference(Ljava/lang/String;Ljava/lang/Object;)V

    .line 423
    :cond_b5
    iget-object p1, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$ProjectHandler;->helperImpl:Lorg/apache/tools/ant/helper/ProjectHelperImpl;

    invoke-static {p1}, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->access$200(Lorg/apache/tools/ant/helper/ProjectHelperImpl;)Lorg/apache/tools/ant/Project;

    move-result-object p1

    invoke-virtual {p1, v6}, Lorg/apache/tools/ant/Project;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_d5

    .line 424
    iget-object p1, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$ProjectHandler;->helperImpl:Lorg/apache/tools/ant/helper/ProjectHelperImpl;

    invoke-static {p1}, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->access$200(Lorg/apache/tools/ant/helper/ProjectHelperImpl;)Lorg/apache/tools/ant/Project;

    move-result-object p1

    iget-object p2, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$ProjectHandler;->helperImpl:Lorg/apache/tools/ant/helper/ProjectHelperImpl;

    invoke-static {p2}, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->access$200(Lorg/apache/tools/ant/helper/ProjectHelperImpl;)Lorg/apache/tools/ant/Project;

    move-result-object p2

    invoke-virtual {p2, v6}, Lorg/apache/tools/ant/Project;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lorg/apache/tools/ant/Project;->setBasedir(Ljava/lang/String;)V

    goto :goto_117

    :cond_d5
    if-nez v3, :cond_eb

    .line 427
    iget-object p1, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$ProjectHandler;->helperImpl:Lorg/apache/tools/ant/helper/ProjectHelperImpl;

    invoke-static {p1}, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->access$200(Lorg/apache/tools/ant/helper/ProjectHelperImpl;)Lorg/apache/tools/ant/Project;

    move-result-object p1

    iget-object p2, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$ProjectHandler;->helperImpl:Lorg/apache/tools/ant/helper/ProjectHelperImpl;

    invoke-static {p2}, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->access$400(Lorg/apache/tools/ant/helper/ProjectHelperImpl;)Ljava/io/File;

    move-result-object p2

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lorg/apache/tools/ant/Project;->setBasedir(Ljava/lang/String;)V

    goto :goto_117

    .line 430
    :cond_eb
    new-instance p1, Ljava/io/File;

    invoke-direct {p1, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->isAbsolute()Z

    move-result p1

    if-eqz p1, :cond_100

    .line 431
    iget-object p1, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$ProjectHandler;->helperImpl:Lorg/apache/tools/ant/helper/ProjectHelperImpl;

    invoke-static {p1}, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->access$200(Lorg/apache/tools/ant/helper/ProjectHelperImpl;)Lorg/apache/tools/ant/Project;

    move-result-object p1

    invoke-virtual {p1, v3}, Lorg/apache/tools/ant/Project;->setBasedir(Ljava/lang/String;)V

    goto :goto_117

    .line 433
    :cond_100
    invoke-static {}, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->access$300()Lorg/apache/tools/ant/util/FileUtils;

    move-result-object p1

    iget-object p2, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$ProjectHandler;->helperImpl:Lorg/apache/tools/ant/helper/ProjectHelperImpl;

    invoke-static {p2}, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->access$400(Lorg/apache/tools/ant/helper/ProjectHelperImpl;)Ljava/io/File;

    move-result-object p2

    invoke-virtual {p1, p2, v3}, Lorg/apache/tools/ant/util/FileUtils;->resolveFile(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    .line 435
    iget-object p2, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$ProjectHandler;->helperImpl:Lorg/apache/tools/ant/helper/ProjectHelperImpl;

    invoke-static {p2}, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->access$200(Lorg/apache/tools/ant/helper/ProjectHelperImpl;)Lorg/apache/tools/ant/Project;

    move-result-object p2

    invoke-virtual {p2, p1}, Lorg/apache/tools/ant/Project;->setBaseDir(Ljava/io/File;)V

    .line 440
    :goto_117
    iget-object p1, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$ProjectHandler;->helperImpl:Lorg/apache/tools/ant/helper/ProjectHelperImpl;

    invoke-static {p1}, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->access$200(Lorg/apache/tools/ant/helper/ProjectHelperImpl;)Lorg/apache/tools/ant/Project;

    move-result-object p1

    iget-object p2, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$ProjectHandler;->helperImpl:Lorg/apache/tools/ant/helper/ProjectHelperImpl;

    invoke-static {p2}, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->access$600(Lorg/apache/tools/ant/helper/ProjectHelperImpl;)Lorg/apache/tools/ant/Target;

    move-result-object p2

    const-string v0, ""

    invoke-virtual {p1, v0, p2}, Lorg/apache/tools/ant/Project;->addTarget(Ljava/lang/String;Lorg/apache/tools/ant/Target;)V

    return-void

    .line 411
    :cond_129
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string p2, "The default attribute is required"

    invoke-direct {p1, p2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1

    nop

    :sswitch_data_132
    .sparse-switch
        -0x13d33fe4 -> :sswitch_43
        0xd1b -> :sswitch_38
        0x337a8b -> :sswitch_2d
        0x5c13d641 -> :sswitch_22
    .end sparse-switch

    :pswitch_data_144
    .packed-switch 0x0
        :pswitch_75
        :pswitch_73
        :pswitch_71
        :pswitch_6f
    .end packed-switch
.end method

.method public startElement(Ljava/lang/String;Lorg/xml/sax/AttributeList;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXParseException;
        }
    .end annotation

    const-string v0, "target"

    .line 459
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 460
    invoke-direct {p0, p1, p2}, Lorg/apache/tools/ant/helper/ProjectHelperImpl$ProjectHandler;->handleTarget(Ljava/lang/String;Lorg/xml/sax/AttributeList;)V

    goto :goto_17

    .line 462
    :cond_c
    iget-object v0, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$ProjectHandler;->helperImpl:Lorg/apache/tools/ant/helper/ProjectHelperImpl;

    iget-object v1, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$ProjectHandler;->helperImpl:Lorg/apache/tools/ant/helper/ProjectHelperImpl;

    invoke-static {v1}, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->access$600(Lorg/apache/tools/ant/helper/ProjectHelperImpl;)Lorg/apache/tools/ant/Target;

    move-result-object v1

    invoke-static {v0, p0, v1, p1, p2}, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->access$700(Lorg/apache/tools/ant/helper/ProjectHelperImpl;Lorg/xml/sax/DocumentHandler;Lorg/apache/tools/ant/Target;Ljava/lang/String;Lorg/xml/sax/AttributeList;)V

    :goto_17
    return-void
.end method

###### Class org.apache.tools.ant.helper.ProjectHelperImpl.RootHandler (org.apache.tools.ant.helper.ProjectHelperImpl$RootHandler)
.class Lorg/apache/tools/ant/helper/ProjectHelperImpl$RootHandler;
.super Lorg/xml/sax/HandlerBase;
.source "ProjectHelperImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/helper/ProjectHelperImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "RootHandler"
.end annotation


# instance fields
.field helperImpl:Lorg/apache/tools/ant/helper/ProjectHelperImpl;


# direct methods
.method public constructor <init>(Lorg/apache/tools/ant/helper/ProjectHelperImpl;)V
    .registers 2

    .line 276
    invoke-direct {p0}, Lorg/xml/sax/HandlerBase;-><init>()V

    .line 277
    iput-object p1, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$RootHandler;->helperImpl:Lorg/apache/tools/ant/helper/ProjectHelperImpl;

    return-void
.end method


# virtual methods
.method public resolveEntity(Ljava/lang/String;Ljava/lang/String;)Lorg/xml/sax/InputSource;
    .registers 8

    .line 291
    iget-object p1, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$RootHandler;->helperImpl:Lorg/apache/tools/ant/helper/ProjectHelperImpl;

    invoke-static {p1}, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->access$200(Lorg/apache/tools/ant/helper/ProjectHelperImpl;)Lorg/apache/tools/ant/Project;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "resolving systemId: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {p1, v0, v1}, Lorg/apache/tools/ant/Project;->log(Ljava/lang/String;I)V

    const-string p1, "file:"

    .line 293
    invoke-virtual {p2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_c3

    .line 294
    invoke-static {}, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->access$300()Lorg/apache/tools/ant/util/FileUtils;

    move-result-object p1

    invoke-virtual {p1, p2}, Lorg/apache/tools/ant/util/FileUtils;->fromURI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 296
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 297
    invoke-virtual {v0}, Ljava/io/File;->isAbsolute()Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_83

    .line 298
    invoke-static {}, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->access$300()Lorg/apache/tools/ant/util/FileUtils;

    move-result-object v0

    iget-object v1, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$RootHandler;->helperImpl:Lorg/apache/tools/ant/helper/ProjectHelperImpl;

    invoke-static {v1}, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->access$400(Lorg/apache/tools/ant/helper/ProjectHelperImpl;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lorg/apache/tools/ant/util/FileUtils;->resolveFile(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 299
    iget-object v1, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$RootHandler;->helperImpl:Lorg/apache/tools/ant/helper/ProjectHelperImpl;

    invoke-static {v1}, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->access$200(Lorg/apache/tools/ant/helper/ProjectHelperImpl;)Lorg/apache/tools/ant/Project;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Warning: \'"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v3, "\' in "

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object v3, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$RootHandler;->helperImpl:Lorg/apache/tools/ant/helper/ProjectHelperImpl;

    invoke-static {v3}, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->access$500(Lorg/apache/tools/ant/helper/ProjectHelperImpl;)Ljava/io/File;

    move-result-object v3

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v3, " should be expressed simply as \'"

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const/16 v3, 0x5c

    const/16 v4, 0x2f

    .line 300
    invoke-virtual {p1, v3, v4}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\' for compliance with other XML tools"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 299
    invoke-virtual {v1, p1, v2}, Lorg/apache/tools/ant/Project;->log(Ljava/lang/String;I)V

    .line 304
    :cond_83
    :try_start_83
    new-instance p1, Lorg/xml/sax/InputSource;

    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p2

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/nio/file/OpenOption;

    invoke-static {p2, v1}, Ljava/nio/file/Files;->newInputStream(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/io/InputStream;

    move-result-object p2

    invoke-direct {p1, p2}, Lorg/xml/sax/InputSource;-><init>(Ljava/io/InputStream;)V

    .line 305
    invoke-static {}, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->access$300()Lorg/apache/tools/ant/util/FileUtils;

    move-result-object p2

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Lorg/apache/tools/ant/util/FileUtils;->toURI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lorg/xml/sax/InputSource;->setSystemId(Ljava/lang/String;)V
    :try_end_a2
    .catch Ljava/io/IOException; {:try_start_83 .. :try_end_a2} :catch_a3

    return-object p1

    .line 308
    :catch_a3
    iget-object p1, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$RootHandler;->helperImpl:Lorg/apache/tools/ant/helper/ProjectHelperImpl;

    invoke-static {p1}, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->access$200(Lorg/apache/tools/ant/helper/ProjectHelperImpl;)Lorg/apache/tools/ant/Project;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " could not be found"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2, v2}, Lorg/apache/tools/ant/Project;->log(Ljava/lang/String;I)V

    :cond_c3
    const/4 p1, 0x0

    return-object p1
.end method

.method public setDocumentLocator(Lorg/xml/sax/Locator;)V
    .registers 3

    .line 344
    iget-object v0, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$RootHandler;->helperImpl:Lorg/apache/tools/ant/helper/ProjectHelperImpl;

    invoke-static {v0, p1}, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->access$102(Lorg/apache/tools/ant/helper/ProjectHelperImpl;Lorg/xml/sax/Locator;)Lorg/xml/sax/Locator;

    return-void
.end method

.method public startElement(Ljava/lang/String;Lorg/xml/sax/AttributeList;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXParseException;
        }
    .end annotation

    const-string v0, "project"

    .line 329
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 330
    new-instance v0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$ProjectHandler;

    iget-object v1, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$RootHandler;->helperImpl:Lorg/apache/tools/ant/helper/ProjectHelperImpl;

    invoke-direct {v0, v1, p0}, Lorg/apache/tools/ant/helper/ProjectHelperImpl$ProjectHandler;-><init>(Lorg/apache/tools/ant/helper/ProjectHelperImpl;Lorg/xml/sax/DocumentHandler;)V

    invoke-virtual {v0, p1, p2}, Lorg/apache/tools/ant/helper/ProjectHelperImpl$ProjectHandler;->init(Ljava/lang/String;Lorg/xml/sax/AttributeList;)V

    return-void

    .line 332
    :cond_13
    new-instance p1, Lorg/xml/sax/SAXParseException;

    iget-object p2, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$RootHandler;->helperImpl:Lorg/apache/tools/ant/helper/ProjectHelperImpl;

    .line 333
    invoke-static {p2}, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->access$100(Lorg/apache/tools/ant/helper/ProjectHelperImpl;)Lorg/xml/sax/Locator;

    move-result-object p2

    const-string v0, "Config file is not of expected XML type"

    invoke-direct {p1, v0, p2}, Lorg/xml/sax/SAXParseException;-><init>(Ljava/lang/String;Lorg/xml/sax/Locator;)V

    throw p1
.end method

###### Class org.apache.tools.ant.helper.ProjectHelperImpl.TargetHandler (org.apache.tools.ant.helper.ProjectHelperImpl$TargetHandler)
.class Lorg/apache/tools/ant/helper/ProjectHelperImpl$TargetHandler;
.super Lorg/apache/tools/ant/helper/ProjectHelperImpl$AbstractHandler;
.source "ProjectHelperImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/helper/ProjectHelperImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "TargetHandler"
.end annotation


# instance fields
.field private target:Lorg/apache/tools/ant/Target;


# direct methods
.method public constructor <init>(Lorg/apache/tools/ant/helper/ProjectHelperImpl;Lorg/xml/sax/DocumentHandler;)V
    .registers 3

    .line 497
    invoke-direct {p0, p1, p2}, Lorg/apache/tools/ant/helper/ProjectHelperImpl$AbstractHandler;-><init>(Lorg/apache/tools/ant/helper/ProjectHelperImpl;Lorg/xml/sax/DocumentHandler;)V

    return-void
.end method


# virtual methods
.method public init(Ljava/lang/String;Lorg/xml/sax/AttributeList;)V
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXParseException;
        }
    .end annotation

    const/4 p1, 0x0

    const-string v0, ""

    const/4 v1, 0x0

    move-object v2, p1

    move-object v3, v2

    move-object v4, v3

    move-object v5, v4

    move-object v7, v0

    move v6, v1

    .line 525
    :goto_a
    invoke-interface {p2}, Lorg/xml/sax/AttributeList;->getLength()I

    move-result v8

    if-ge v6, v8, :cond_b1

    .line 526
    invoke-interface {p2, v6}, Lorg/xml/sax/AttributeList;->getName(I)Ljava/lang/String;

    move-result-object v8

    .line 527
    invoke-interface {p2, v6}, Lorg/xml/sax/AttributeList;->getValue(I)Ljava/lang/String;

    move-result-object v9

    .line 528
    invoke-virtual {v8}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v8}, Ljava/lang/String;->hashCode()I

    move-result v10

    const/4 v11, -0x1

    sparse-switch v10, :sswitch_data_10a

    goto :goto_65

    :sswitch_24
    const-string v10, "depends"

    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_2d

    goto :goto_65

    :cond_2d
    const/4 v11, 0x5

    goto :goto_65

    :sswitch_2f
    const-string v10, "name"

    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_38

    goto :goto_65

    :cond_38
    const/4 v11, 0x4

    goto :goto_65

    :sswitch_3a
    const-string v10, "if"

    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_43

    goto :goto_65

    :cond_43
    const/4 v11, 0x3

    goto :goto_65

    :sswitch_45
    const-string v10, "id"

    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_4e

    goto :goto_65

    :cond_4e
    const/4 v11, 0x2

    goto :goto_65

    :sswitch_50
    const-string v10, "unless"

    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_59

    goto :goto_65

    :cond_59
    const/4 v11, 0x1

    goto :goto_65

    :sswitch_5b
    const-string v10, "description"

    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_64

    goto :goto_65

    :cond_64
    move v11, v1

    :goto_65
    packed-switch v11, :pswitch_data_124

    .line 552
    new-instance p1, Lorg/xml/sax/SAXParseException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Unexpected attribute \""

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "\""

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$TargetHandler;->helperImpl:Lorg/apache/tools/ant/helper/ProjectHelperImpl;

    .line 553
    invoke-static {v0}, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->access$100(Lorg/apache/tools/ant/helper/ProjectHelperImpl;)Lorg/xml/sax/Locator;

    move-result-object v0

    invoke-direct {p1, p2, v0}, Lorg/xml/sax/SAXParseException;-><init>(Ljava/lang/String;Lorg/xml/sax/Locator;)V

    throw p1

    :pswitch_89
    move-object v7, v9

    goto :goto_ad

    .line 531
    :pswitch_8b
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_93

    move-object p1, v9

    goto :goto_ad

    .line 532
    :cond_93
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    new-instance p2, Lorg/apache/tools/ant/Location;

    iget-object v0, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$TargetHandler;->helperImpl:Lorg/apache/tools/ant/helper/ProjectHelperImpl;

    .line 533
    invoke-static {v0}, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->access$100(Lorg/apache/tools/ant/helper/ProjectHelperImpl;)Lorg/xml/sax/Locator;

    move-result-object v0

    invoke-direct {p2, v0}, Lorg/apache/tools/ant/Location;-><init>(Lorg/xml/sax/Locator;)V

    const-string v0, "name attribute must not be empty"

    invoke-direct {p1, v0, p2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw p1

    :pswitch_a6
    move-object v2, v9

    goto :goto_ad

    :pswitch_a8
    move-object v5, v9

    goto :goto_ad

    :pswitch_aa
    move-object v3, v9

    goto :goto_ad

    :pswitch_ac
    move-object v4, v9

    :goto_ad
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_a

    :cond_b1
    if-eqz p1, :cond_fb

    .line 562
    new-instance p2, Lorg/apache/tools/ant/Target;

    invoke-direct {p2}, Lorg/apache/tools/ant/Target;-><init>()V

    iput-object p2, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$TargetHandler;->target:Lorg/apache/tools/ant/Target;

    .line 565
    invoke-virtual {p2, v0}, Lorg/apache/tools/ant/Target;->addDependency(Ljava/lang/String;)V

    .line 567
    iget-object p2, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$TargetHandler;->target:Lorg/apache/tools/ant/Target;

    invoke-virtual {p2, p1}, Lorg/apache/tools/ant/Target;->setName(Ljava/lang/String;)V

    .line 568
    iget-object p2, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$TargetHandler;->target:Lorg/apache/tools/ant/Target;

    invoke-virtual {p2, v2}, Lorg/apache/tools/ant/Target;->setIf(Ljava/lang/String;)V

    .line 569
    iget-object p2, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$TargetHandler;->target:Lorg/apache/tools/ant/Target;

    invoke-virtual {p2, v3}, Lorg/apache/tools/ant/Target;->setUnless(Ljava/lang/String;)V

    .line 570
    iget-object p2, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$TargetHandler;->target:Lorg/apache/tools/ant/Target;

    invoke-virtual {p2, v4}, Lorg/apache/tools/ant/Target;->setDescription(Ljava/lang/String;)V

    .line 571
    iget-object p2, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$TargetHandler;->helperImpl:Lorg/apache/tools/ant/helper/ProjectHelperImpl;

    invoke-static {p2}, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->access$200(Lorg/apache/tools/ant/helper/ProjectHelperImpl;)Lorg/apache/tools/ant/Project;

    move-result-object p2

    iget-object v0, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$TargetHandler;->target:Lorg/apache/tools/ant/Target;

    invoke-virtual {p2, p1, v0}, Lorg/apache/tools/ant/Project;->addTarget(Ljava/lang/String;Lorg/apache/tools/ant/Target;)V

    if-eqz v5, :cond_ef

    .line 573
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_ef

    .line 574
    iget-object p1, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$TargetHandler;->helperImpl:Lorg/apache/tools/ant/helper/ProjectHelperImpl;

    invoke-static {p1}, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->access$200(Lorg/apache/tools/ant/helper/ProjectHelperImpl;)Lorg/apache/tools/ant/Project;

    move-result-object p1

    iget-object p2, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$TargetHandler;->target:Lorg/apache/tools/ant/Target;

    invoke-virtual {p1, v5, p2}, Lorg/apache/tools/ant/Project;->addReference(Ljava/lang/String;Ljava/lang/Object;)V

    .line 579
    :cond_ef
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_fa

    .line 580
    iget-object p1, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$TargetHandler;->target:Lorg/apache/tools/ant/Target;

    invoke-virtual {p1, v7}, Lorg/apache/tools/ant/Target;->setDepends(Ljava/lang/String;)V

    :cond_fa
    return-void

    .line 558
    :cond_fb
    new-instance p1, Lorg/xml/sax/SAXParseException;

    iget-object p2, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$TargetHandler;->helperImpl:Lorg/apache/tools/ant/helper/ProjectHelperImpl;

    .line 559
    invoke-static {p2}, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->access$100(Lorg/apache/tools/ant/helper/ProjectHelperImpl;)Lorg/xml/sax/Locator;

    move-result-object p2

    const-string v0, "target element appears without a name attribute"

    invoke-direct {p1, v0, p2}, Lorg/xml/sax/SAXParseException;-><init>(Ljava/lang/String;Lorg/xml/sax/Locator;)V

    throw p1

    nop

    :sswitch_data_10a
    .sparse-switch
        -0x66ca7c04 -> :sswitch_5b
        -0x3218444e -> :sswitch_50
        0xd1b -> :sswitch_45
        0xd1d -> :sswitch_3a
        0x337a8b -> :sswitch_2f
        0x5ca27787 -> :sswitch_24
    .end sparse-switch

    :pswitch_data_124
    .packed-switch 0x0
        :pswitch_ac
        :pswitch_aa
        :pswitch_a8
        :pswitch_a6
        :pswitch_8b
        :pswitch_89
    .end packed-switch
.end method

.method public startElement(Ljava/lang/String;Lorg/xml/sax/AttributeList;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXParseException;
        }
    .end annotation

    .line 596
    iget-object v0, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$TargetHandler;->helperImpl:Lorg/apache/tools/ant/helper/ProjectHelperImpl;

    iget-object v1, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$TargetHandler;->target:Lorg/apache/tools/ant/Target;

    invoke-static {v0, p0, v1, p1, p2}, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->access$700(Lorg/apache/tools/ant/helper/ProjectHelperImpl;Lorg/xml/sax/DocumentHandler;Lorg/apache/tools/ant/Target;Ljava/lang/String;Lorg/xml/sax/AttributeList;)V

    return-void
.end method

###### Class org.apache.tools.ant.helper.ProjectHelperImpl.TaskHandler (org.apache.tools.ant.helper.ProjectHelperImpl$TaskHandler)
.class Lorg/apache/tools/ant/helper/ProjectHelperImpl$TaskHandler;
.super Lorg/apache/tools/ant/helper/ProjectHelperImpl$AbstractHandler;
.source "ProjectHelperImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/helper/ProjectHelperImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "TaskHandler"
.end annotation


# instance fields
.field private container:Lorg/apache/tools/ant/TaskContainer;

.field private parentWrapper:Lorg/apache/tools/ant/RuntimeConfigurable;

.field private target:Lorg/apache/tools/ant/Target;

.field private task:Lorg/apache/tools/ant/Task;

.field private wrapper:Lorg/apache/tools/ant/RuntimeConfigurable;


# direct methods
.method public constructor <init>(Lorg/apache/tools/ant/helper/ProjectHelperImpl;Lorg/xml/sax/DocumentHandler;Lorg/apache/tools/ant/TaskContainer;Lorg/apache/tools/ant/RuntimeConfigurable;Lorg/apache/tools/ant/Target;)V
    .registers 6

    .line 708
    invoke-direct {p0, p1, p2}, Lorg/apache/tools/ant/helper/ProjectHelperImpl$AbstractHandler;-><init>(Lorg/apache/tools/ant/helper/ProjectHelperImpl;Lorg/xml/sax/DocumentHandler;)V

    const/4 p1, 0x0

    .line 687
    iput-object p1, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$TaskHandler;->wrapper:Lorg/apache/tools/ant/RuntimeConfigurable;

    .line 709
    iput-object p3, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$TaskHandler;->container:Lorg/apache/tools/ant/TaskContainer;

    .line 710
    iput-object p4, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$TaskHandler;->parentWrapper:Lorg/apache/tools/ant/RuntimeConfigurable;

    .line 711
    iput-object p5, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$TaskHandler;->target:Lorg/apache/tools/ant/Target;

    return-void
.end method


# virtual methods
.method public characters([CII)V
    .registers 5

    .line 765
    iget-object v0, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$TaskHandler;->wrapper:Lorg/apache/tools/ant/RuntimeConfigurable;

    invoke-virtual {v0, p1, p2, p3}, Lorg/apache/tools/ant/RuntimeConfigurable;->addText([CII)V

    return-void
.end method

.method public init(Ljava/lang/String;Lorg/xml/sax/AttributeList;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXParseException;
        }
    .end annotation

    .line 732
    :try_start_0
    iget-object v0, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$TaskHandler;->helperImpl:Lorg/apache/tools/ant/helper/ProjectHelperImpl;

    invoke-static {v0}, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->access$200(Lorg/apache/tools/ant/helper/ProjectHelperImpl;)Lorg/apache/tools/ant/Project;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/Project;->createTask(Ljava/lang/String;)Lorg/apache/tools/ant/Task;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$TaskHandler;->task:Lorg/apache/tools/ant/Task;
    :try_end_c
    .catch Lorg/apache/tools/ant/BuildException; {:try_start_0 .. :try_end_c} :catch_c

    .line 737
    :catch_c
    iget-object v0, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$TaskHandler;->task:Lorg/apache/tools/ant/Task;

    if-nez v0, :cond_25

    .line 738
    new-instance v0, Lorg/apache/tools/ant/UnknownElement;

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/UnknownElement;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$TaskHandler;->task:Lorg/apache/tools/ant/Task;

    .line 739
    iget-object v1, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$TaskHandler;->helperImpl:Lorg/apache/tools/ant/helper/ProjectHelperImpl;

    invoke-static {v1}, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->access$200(Lorg/apache/tools/ant/helper/ProjectHelperImpl;)Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/Task;->setProject(Lorg/apache/tools/ant/Project;)V

    .line 741
    iget-object v0, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$TaskHandler;->task:Lorg/apache/tools/ant/Task;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/Task;->setTaskName(Ljava/lang/String;)V

    .line 743
    :cond_25
    iget-object p1, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$TaskHandler;->task:Lorg/apache/tools/ant/Task;

    new-instance v0, Lorg/apache/tools/ant/Location;

    iget-object v1, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$TaskHandler;->helperImpl:Lorg/apache/tools/ant/helper/ProjectHelperImpl;

    invoke-static {v1}, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->access$100(Lorg/apache/tools/ant/helper/ProjectHelperImpl;)Lorg/xml/sax/Locator;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/Location;-><init>(Lorg/xml/sax/Locator;)V

    invoke-virtual {p1, v0}, Lorg/apache/tools/ant/Task;->setLocation(Lorg/apache/tools/ant/Location;)V

    .line 744
    iget-object p1, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$TaskHandler;->helperImpl:Lorg/apache/tools/ant/helper/ProjectHelperImpl;

    iget-object v0, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$TaskHandler;->task:Lorg/apache/tools/ant/Task;

    invoke-static {p1, v0, p2}, Lorg/apache/tools/ant/helper/ProjectHelperImpl;->access$800(Lorg/apache/tools/ant/helper/ProjectHelperImpl;Ljava/lang/Object;Lorg/xml/sax/AttributeList;)V

    .line 746
    iget-object p1, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$TaskHandler;->task:Lorg/apache/tools/ant/Task;

    iget-object v0, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$TaskHandler;->target:Lorg/apache/tools/ant/Target;

    invoke-virtual {p1, v0}, Lorg/apache/tools/ant/Task;->setOwningTarget(Lorg/apache/tools/ant/Target;)V

    .line 747
    iget-object p1, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$TaskHandler;->container:Lorg/apache/tools/ant/TaskContainer;

    iget-object v0, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$TaskHandler;->task:Lorg/apache/tools/ant/Task;

    invoke-interface {p1, v0}, Lorg/apache/tools/ant/TaskContainer;->addTask(Lorg/apache/tools/ant/Task;)V

    .line 748
    iget-object p1, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$TaskHandler;->task:Lorg/apache/tools/ant/Task;

    invoke-virtual {p1}, Lorg/apache/tools/ant/Task;->init()V

    .line 749
    iget-object p1, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$TaskHandler;->task:Lorg/apache/tools/ant/Task;

    invoke-virtual {p1}, Lorg/apache/tools/ant/Task;->getRuntimeConfigurableWrapper()Lorg/apache/tools/ant/RuntimeConfigurable;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$TaskHandler;->wrapper:Lorg/apache/tools/ant/RuntimeConfigurable;

    .line 750
    invoke-virtual {p1, p2}, Lorg/apache/tools/ant/RuntimeConfigurable;->setAttributes(Lorg/xml/sax/AttributeList;)V

    .line 751
    iget-object p1, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$TaskHandler;->parentWrapper:Lorg/apache/tools/ant/RuntimeConfigurable;

    if-eqz p1, :cond_63

    .line 752
    iget-object p2, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$TaskHandler;->wrapper:Lorg/apache/tools/ant/RuntimeConfigurable;

    invoke-virtual {p1, p2}, Lorg/apache/tools/ant/RuntimeConfigurable;->addChild(Lorg/apache/tools/ant/RuntimeConfigurable;)V

    :cond_63
    return-void
.end method

.method public startElement(Ljava/lang/String;Lorg/xml/sax/AttributeList;)V
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXParseException;
        }
    .end annotation

    .line 782
    iget-object v0, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$TaskHandler;->task:Lorg/apache/tools/ant/Task;

    instance-of v0, v0, Lorg/apache/tools/ant/TaskContainer;

    if-eqz v0, :cond_1c

    .line 784
    new-instance v0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$TaskHandler;

    iget-object v2, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$TaskHandler;->helperImpl:Lorg/apache/tools/ant/helper/ProjectHelperImpl;

    iget-object v1, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$TaskHandler;->task:Lorg/apache/tools/ant/Task;

    move-object v4, v1

    check-cast v4, Lorg/apache/tools/ant/TaskContainer;

    iget-object v5, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$TaskHandler;->wrapper:Lorg/apache/tools/ant/RuntimeConfigurable;

    iget-object v6, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$TaskHandler;->target:Lorg/apache/tools/ant/Target;

    move-object v1, v0

    move-object v3, p0

    invoke-direct/range {v1 .. v6}, Lorg/apache/tools/ant/helper/ProjectHelperImpl$TaskHandler;-><init>(Lorg/apache/tools/ant/helper/ProjectHelperImpl;Lorg/xml/sax/DocumentHandler;Lorg/apache/tools/ant/TaskContainer;Lorg/apache/tools/ant/RuntimeConfigurable;Lorg/apache/tools/ant/Target;)V

    invoke-virtual {v0, p1, p2}, Lorg/apache/tools/ant/helper/ProjectHelperImpl$TaskHandler;->init(Ljava/lang/String;Lorg/xml/sax/AttributeList;)V

    goto :goto_2e

    .line 787
    :cond_1c
    new-instance v0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$NestedElementHandler;

    iget-object v8, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$TaskHandler;->helperImpl:Lorg/apache/tools/ant/helper/ProjectHelperImpl;

    iget-object v10, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$TaskHandler;->task:Lorg/apache/tools/ant/Task;

    iget-object v11, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$TaskHandler;->wrapper:Lorg/apache/tools/ant/RuntimeConfigurable;

    iget-object v12, p0, Lorg/apache/tools/ant/helper/ProjectHelperImpl$TaskHandler;->target:Lorg/apache/tools/ant/Target;

    move-object v7, v0

    move-object v9, p0

    invoke-direct/range {v7 .. v12}, Lorg/apache/tools/ant/helper/ProjectHelperImpl$NestedElementHandler;-><init>(Lorg/apache/tools/ant/helper/ProjectHelperImpl;Lorg/xml/sax/DocumentHandler;Ljava/lang/Object;Lorg/apache/tools/ant/RuntimeConfigurable;Lorg/apache/tools/ant/Target;)V

    invoke-virtual {v0, p1, p2}, Lorg/apache/tools/ant/helper/ProjectHelperImpl$NestedElementHandler;->init(Ljava/lang/String;Lorg/xml/sax/AttributeList;)V

    :goto_2e
    return-void
.end method
