###### Class org.apache.tools.ant.taskdefs.optional.SchemaValidate (org.apache.tools.ant.taskdefs.optional.SchemaValidate)
.class public Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate;
.super Lorg/apache/tools/ant/taskdefs/optional/XMLValidateTask;
.source "SchemaValidate.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;
    }
.end annotation


# static fields
.field public static final ERROR_DUPLICATE_SCHEMA:Ljava/lang/String; = "Duplicate declaration of schema "

.field public static final ERROR_NO_XSD_SUPPORT:Ljava/lang/String; = "Parser does not support Xerces or JAXP schema features"

.field public static final ERROR_PARSER_CREATION_FAILURE:Ljava/lang/String; = "Could not create parser"

.field public static final ERROR_SAX_1:Ljava/lang/String; = "SAX1 parsers are not supported"

.field public static final ERROR_TOO_MANY_DEFAULT_SCHEMAS:Ljava/lang/String; = "Only one of defaultSchemaFile and defaultSchemaURL allowed"

.field public static final MESSAGE_ADDING_SCHEMA:Ljava/lang/String; = "Adding schema "


# instance fields
.field private anonymousSchema:Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;

.field private disableDTD:Z

.field private fullChecking:Z

.field private schemaLocations:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 51
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/optional/XMLValidateTask;-><init>()V

    .line 76
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate;->schemaLocations:Ljava/util/Map;

    const/4 v0, 0x1

    .line 79
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate;->fullChecking:Z

    const/4 v0, 0x0

    .line 84
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate;->disableDTD:Z

    return-void
.end method

.method private setNoNamespaceSchemaProperty(Ljava/lang/String;)V
    .registers 3

    .line 125
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate;->getNoNamespaceSchemaURL()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_9

    .line 127
    invoke-virtual {p0, p1, v0}, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate;->setProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_9
    return-void
.end method


# virtual methods
.method public addConfiguredSchema(Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;)V
    .registers 5

    .line 157
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "adding schema "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate;->log(Ljava/lang/String;I)V

    .line 158
    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;->validateNamespace()V

    .line 159
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate;->schemaLocations:Ljava/util/Map;

    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;->getNamespace()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;

    if-eqz v0, :cond_40

    .line 160
    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2b

    goto :goto_40

    .line 161
    :cond_2b
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Duplicate declaration of schema "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 163
    :cond_40
    :goto_40
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate;->schemaLocations:Ljava/util/Map;

    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;->getNamespace()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method protected addSchemaLocations()V
    .registers 3

    .line 268
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate;->schemaLocations:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_35

    .line 269
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate;->schemaLocations:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$$ExternalSyntheticLambda0;-><init>()V

    .line 270
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$$ExternalSyntheticLambda1;-><init>(Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate;)V

    .line 271
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->peek(Ljava/util/function/Consumer;)Ljava/util/stream/Stream;

    move-result-object v0

    const-string v1, " "

    .line 272
    invoke-static {v1}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "http://apache.org/xml/properties/schema/external-schemaLocation"

    .line 274
    invoke-virtual {p0, v1, v0}, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate;->setProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_35
    return-void
.end method

.method protected createAnonymousSchema()V
    .registers 3

    .line 179
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate;->anonymousSchema:Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;

    if-nez v0, :cond_b

    .line 180
    new-instance v0, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;

    invoke-direct {v0}, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate;->anonymousSchema:Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;

    .line 182
    :cond_b
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate;->anonymousSchema:Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;

    const-string v1, "(no namespace)"

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;->setNamespace(Ljava/lang/String;)V

    return-void
.end method

.method protected createDefaultReader()Lorg/xml/sax/XMLReader;
    .registers 4

    .line 250
    invoke-static {}, Ljavax/xml/parsers/SAXParserFactory;->newInstance()Ljavax/xml/parsers/SAXParserFactory;

    move-result-object v0

    const/4 v1, 0x1

    .line 251
    invoke-virtual {v0, v1}, Ljavax/xml/parsers/SAXParserFactory;->setValidating(Z)V

    .line 252
    invoke-virtual {v0, v1}, Ljavax/xml/parsers/SAXParserFactory;->setNamespaceAware(Z)V

    .line 255
    :try_start_b
    invoke-virtual {v0}, Ljavax/xml/parsers/SAXParserFactory;->newSAXParser()Ljavax/xml/parsers/SAXParser;

    move-result-object v0

    .line 256
    invoke-virtual {v0}, Ljavax/xml/parsers/SAXParser;->getXMLReader()Lorg/xml/sax/XMLReader;

    move-result-object v0
    :try_end_13
    .catch Ljavax/xml/parsers/ParserConfigurationException; {:try_start_b .. :try_end_13} :catch_16
    .catch Lorg/xml/sax/SAXException; {:try_start_b .. :try_end_13} :catch_14

    return-object v0

    :catch_14
    move-exception v0

    goto :goto_17

    :catch_16
    move-exception v0

    .line 258
    :goto_17
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    const-string v2, "Could not create parser"

    invoke-direct {v1, v2, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public enableJAXP12SchemaValidation()Z
    .registers 3

    :try_start_0
    const-string v0, "http://java.sun.com/xml/jaxp/properties/schemaLanguage"

    const-string v1, "http://www.w3.org/2001/XMLSchema"

    .line 140
    invoke-virtual {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate;->setProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "http://java.sun.com/xml/jaxp/properties/schemaSource"

    .line 142
    invoke-direct {p0, v0}, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate;->setNoNamespaceSchemaProperty(Ljava/lang/String;)V
    :try_end_c
    .catch Lorg/apache/tools/ant/BuildException; {:try_start_0 .. :try_end_c} :catch_e

    const/4 v0, 0x1

    return v0

    :catch_e
    move-exception v0

    .line 144
    invoke-virtual {v0}, Lorg/apache/tools/ant/BuildException;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate;->log(Ljava/lang/String;I)V

    const/4 v0, 0x0

    return v0
.end method

.method public enableXercesSchemaValidation()Z
    .registers 3

    :try_start_0
    const-string v0, "http://apache.org/xml/features/validation/schema"

    const/4 v1, 0x1

    .line 110
    invoke-virtual {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate;->setFeature(Ljava/lang/String;Z)V

    const-string v0, "http://apache.org/xml/properties/schema/external-noNamespaceSchemaLocation"

    .line 112
    invoke-direct {p0, v0}, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate;->setNoNamespaceSchemaProperty(Ljava/lang/String;)V
    :try_end_b
    .catch Lorg/apache/tools/ant/BuildException; {:try_start_0 .. :try_end_b} :catch_c

    return v1

    :catch_c
    move-exception v0

    .line 114
    invoke-virtual {v0}, Lorg/apache/tools/ant/BuildException;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate;->log(Ljava/lang/String;I)V

    const/4 v0, 0x0

    return v0
.end method

.method protected getNoNamespaceSchemaURL()Ljava/lang/String;
    .registers 2

    .line 283
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate;->anonymousSchema:Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_a

    .line 284
    :cond_6
    invoke-virtual {v0}, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;->getSchemaLocationURL()Ljava/lang/String;

    move-result-object v0

    :goto_a
    return-object v0
.end method

.method public init()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 99
    invoke-super {p0}, Lorg/apache/tools/ant/taskdefs/optional/XMLValidateTask;->init()V

    const/4 v0, 0x0

    .line 101
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate;->setLenient(Z)V

    return-void
.end method

.method protected initValidator()V
    .registers 3

    .line 219
    invoke-super {p0}, Lorg/apache/tools/ant/taskdefs/optional/XMLValidateTask;->initValidator()V

    .line 221
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate;->isSax1Parser()Z

    move-result v0

    if-nez v0, :cond_36

    const-string v0, "http://xml.org/sax/features/namespaces"

    const/4 v1, 0x1

    .line 226
    invoke-virtual {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate;->setFeature(Ljava/lang/String;Z)V

    .line 227
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate;->enableXercesSchemaValidation()Z

    move-result v0

    if-nez v0, :cond_24

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate;->enableJAXP12SchemaValidation()Z

    move-result v0

    if-eqz v0, :cond_1c

    goto :goto_24

    .line 229
    :cond_1c
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Parser does not support Xerces or JAXP schema features"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_24
    :goto_24
    const-string v0, "http://apache.org/xml/features/validation/schema-full-checking"

    .line 233
    iget-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate;->fullChecking:Z

    invoke-virtual {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate;->setFeature(Ljava/lang/String;Z)V

    const-string v0, "http://apache.org/xml/features/disallow-doctype-decl"

    .line 236
    iget-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate;->disableDTD:Z

    invoke-virtual {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate;->setFeatureIfSupported(Ljava/lang/String;Z)V

    .line 239
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate;->addSchemaLocations()V

    return-void

    .line 222
    :cond_36
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "SAX1 parsers are not supported"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method synthetic lambda$addSchemaLocations$0$org-apache-tools-ant-taskdefs-optional-SchemaValidate(Ljava/lang/String;)V
    .registers 4

    .line 271
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Adding schema "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x3

    invoke-virtual {p0, p1, v0}, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate;->log(Ljava/lang/String;I)V

    return-void
.end method

.method protected onSuccessfulValidation(I)V
    .registers 3

    .line 310
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " file(s) have been successfully validated."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x3

    invoke-virtual {p0, p1, v0}, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate;->log(Ljava/lang/String;I)V

    return-void
.end method

.method public setDisableDTD(Z)V
    .registers 2

    .line 208
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate;->disableDTD:Z

    return-void
.end method

.method protected setFeatureIfSupported(Ljava/lang/String;Z)V
    .registers 5

    const/4 v0, 0x3

    .line 295
    :try_start_1
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate;->getXmlReader()Lorg/xml/sax/XMLReader;

    move-result-object v1

    invoke-interface {v1, p1, p2}, Lorg/xml/sax/XMLReader;->setFeature(Ljava/lang/String;Z)V
    :try_end_8
    .catch Lorg/xml/sax/SAXNotRecognizedException; {:try_start_1 .. :try_end_8} :catch_1c
    .catch Lorg/xml/sax/SAXNotSupportedException; {:try_start_1 .. :try_end_8} :catch_9

    goto :goto_2e

    .line 299
    :catch_9
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "Not supported: "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, v0}, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate;->log(Ljava/lang/String;I)V

    goto :goto_2e

    .line 297
    :catch_1c
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "Not recognized: "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, v0}, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate;->log(Ljava/lang/String;I)V

    :goto_2e
    return-void
.end method

.method public setFullChecking(Z)V
    .registers 2

    .line 171
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate;->fullChecking:Z

    return-void
.end method

.method public setNoNamespaceFile(Ljava/io/File;)V
    .registers 3

    .line 199
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate;->createAnonymousSchema()V

    .line 200
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate;->anonymousSchema:Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;->setFile(Ljava/io/File;)V

    return-void
.end method

.method public setNoNamespaceURL(Ljava/lang/String;)V
    .registers 3

    .line 190
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate;->createAnonymousSchema()V

    .line 191
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate;->anonymousSchema:Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;->setUrl(Ljava/lang/String;)V

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.optional.SchemaValidate.SchemaLocation (org.apache.tools.ant.taskdefs.optional.SchemaValidate$SchemaLocation)
.class public Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;
.super Ljava/lang/Object;
.source "SchemaValidate.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SchemaLocation"
.end annotation


# static fields
.field public static final ERROR_NO_FILE:Ljava/lang/String; = "File not found: "

.field public static final ERROR_NO_LOCATION:Ljava/lang/String; = "No file or URL supplied for the schema "

.field public static final ERROR_NO_URI:Ljava/lang/String; = "No namespace URI"

.field public static final ERROR_NO_URL_REPRESENTATION:Ljava/lang/String; = "Cannot make a URL of "

.field public static final ERROR_TWO_LOCATIONS:Ljava/lang/String; = "Both URL and File were given for schema "


# instance fields
.field private file:Ljava/io/File;

.field private namespace:Ljava/lang/String;

.field private url:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 317
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private isSet(Ljava/lang/String;)Z
    .registers 2

    if-eqz p1, :cond_a

    .line 449
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_a

    const/4 p1, 0x1

    goto :goto_b

    :cond_a
    const/4 p1, 0x0

    :goto_b
    return p1
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 463
    :cond_4
    instance-of v1, p1, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 467
    :cond_a
    check-cast p1, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;

    .line 469
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;->file:Ljava/io/File;

    if-nez v1, :cond_15

    iget-object v1, p1, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;->file:Ljava/io/File;

    if-nez v1, :cond_3e

    goto :goto_1d

    :cond_15
    iget-object v3, p1, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;->file:Ljava/io/File;

    invoke-virtual {v1, v3}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3e

    :goto_1d
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;->namespace:Ljava/lang/String;

    if-nez v1, :cond_26

    iget-object v1, p1, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;->namespace:Ljava/lang/String;

    if-nez v1, :cond_3e

    goto :goto_2e

    :cond_26
    iget-object v3, p1, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;->namespace:Ljava/lang/String;

    .line 470
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3e

    :goto_2e
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;->url:Ljava/lang/String;

    iget-object p1, p1, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;->url:Ljava/lang/String;

    if-nez v1, :cond_37

    if-nez p1, :cond_3e

    goto :goto_3f

    .line 471
    :cond_37
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3e

    goto :goto_3f

    :cond_3e
    move v0, v2

    :goto_3f
    return v0
.end method

.method public getFile()Ljava/io/File;
    .registers 2

    .line 363
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;->file:Ljava/io/File;

    return-object v0
.end method

.method public getNamespace()Ljava/lang/String;
    .registers 2

    .line 347
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;->namespace:Ljava/lang/String;

    return-object v0
.end method

.method public getSchemaLocationURL()Ljava/lang/String;
    .registers 5

    .line 397
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;->file:Ljava/io/File;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    .line 398
    :goto_7
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;->url:Ljava/lang/String;

    invoke-direct {p0, v1}, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;->isSet(Ljava/lang/String;)Z

    move-result v1

    if-nez v0, :cond_29

    if-eqz v1, :cond_12

    goto :goto_29

    .line 401
    :cond_12
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "No file or URL supplied for the schema "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;->namespace:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_29
    :goto_29
    if-eqz v0, :cond_45

    if-nez v1, :cond_2e

    goto :goto_45

    .line 404
    :cond_2e
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Both URL and File were given for schema "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;->namespace:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 406
    :cond_45
    :goto_45
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;->url:Ljava/lang/String;

    if-eqz v0, :cond_8f

    .line 408
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;->file:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_78

    .line 413
    :try_start_51
    invoke-static {}, Lorg/apache/tools/ant/util/FileUtils;->getFileUtils()Lorg/apache/tools/ant/util/FileUtils;

    move-result-object v0

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;->file:Ljava/io/File;

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/util/FileUtils;->getFileURL(Ljava/io/File;)Ljava/net/URL;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_5f
    .catch Ljava/net/MalformedURLException; {:try_start_51 .. :try_end_5f} :catch_60

    goto :goto_8f

    :catch_60
    move-exception v0

    .line 416
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Cannot make a URL of "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;->file:Ljava/io/File;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 409
    :cond_78
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "File not found: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;->file:Ljava/io/File;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_8f
    :goto_8f
    return-object v1
.end method

.method public getURIandLocation()Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 429
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;->validateNamespace()V

    .line 430
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;->namespace:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;->getSchemaLocationURL()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getUrl()Ljava/lang/String;
    .registers 2

    .line 380
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;->url:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    .line 482
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;->namespace:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move v0, v1

    goto :goto_b

    :cond_7
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_b
    mul-int/lit8 v0, v0, 0x1d

    .line 483
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;->file:Ljava/io/File;

    if-nez v2, :cond_13

    move v2, v1

    goto :goto_17

    :cond_13
    invoke-virtual {v2}, Ljava/io/File;->hashCode()I

    move-result v2

    :goto_17
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1d

    .line 484
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;->url:Ljava/lang/String;

    if-nez v2, :cond_1f

    goto :goto_23

    :cond_1f
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_23
    add-int/2addr v0, v1

    return v0
.end method

.method public setFile(Ljava/io/File;)V
    .registers 2

    .line 372
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;->file:Ljava/io/File;

    return-void
.end method

.method public setNamespace(Ljava/lang/String;)V
    .registers 2

    .line 355
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;->namespace:Ljava/lang/String;

    return-void
.end method

.method public setUrl(Ljava/lang/String;)V
    .registers 2

    .line 388
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;->url:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 6

    .line 496
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;->namespace:Ljava/lang/String;

    if-nez v1, :cond_b

    const-string v1, "(anonymous)"

    :cond_b
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 497
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;->url:Ljava/lang/String;

    const-string v2, ""

    const-string v3, " "

    if-nez v1, :cond_19

    move-object v1, v2

    goto :goto_28

    :cond_19
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;->url:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_28
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 498
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;->file:Ljava/io/File;

    if-nez v1, :cond_31

    goto :goto_44

    :cond_31
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;->file:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_44
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public validateNamespace()V
    .registers 3

    .line 438
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;->getNamespace()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;->isSet(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    return-void

    .line 439
    :cond_b
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "No namespace URI"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

###### Class org.apache.tools.ant.taskdefs.optional.SchemaValidate$$ExternalSyntheticLambda0 (org.apache.tools.ant.taskdefs.optional.SchemaValidate$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$$ExternalSyntheticLambda0;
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

    check-cast p1, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;

    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$SchemaLocation;->getURIandLocation()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.taskdefs.optional.SchemaValidate$$ExternalSyntheticLambda1 (org.apache.tools.ant.taskdefs.optional.SchemaValidate$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$$ExternalSyntheticLambda1;->f$0:Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate$$ExternalSyntheticLambda1;->f$0:Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/taskdefs/optional/SchemaValidate;->lambda$addSchemaLocations$0$org-apache-tools-ant-taskdefs-optional-SchemaValidate(Ljava/lang/String;)V

    return-void
.end method
