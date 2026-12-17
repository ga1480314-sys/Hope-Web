###### Class org.apache.tools.ant.filters.ReplaceTokens (org.apache.tools.ant.filters.ReplaceTokens)
.class public final Lorg/apache/tools/ant/filters/ReplaceTokens;
.super Lorg/apache/tools/ant/filters/BaseParamFilterReader;
.source "ReplaceTokens.java"

# interfaces
.implements Lorg/apache/tools/ant/filters/ChainableReader;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/filters/ReplaceTokens$Token;
    }
.end annotation


# static fields
.field private static final DEFAULT_BEGIN_TOKEN:Ljava/lang/String; = "@"

.field private static final DEFAULT_END_TOKEN:Ljava/lang/String; = "@"


# instance fields
.field private beginToken:Ljava/lang/String;

.field private endToken:Ljava/lang/String;

.field private hash:Ljava/util/Hashtable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Hashtable<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private readBuffer:Ljava/lang/String;

.field private replaceData:Ljava/lang/String;

.field private replaceIndex:I

.field private final resolvedTokens:Ljava/util/TreeMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/TreeMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private resolvedTokensBuilt:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 89
    invoke-direct {p0}, Lorg/apache/tools/ant/filters/BaseParamFilterReader;-><init>()V

    .line 64
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->hash:Ljava/util/Hashtable;

    .line 67
    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->resolvedTokens:Ljava/util/TreeMap;

    const/4 v0, 0x0

    .line 68
    iput-boolean v0, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->resolvedTokensBuilt:Z

    const-string v0, ""

    .line 70
    iput-object v0, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->readBuffer:Ljava/lang/String;

    const/4 v0, 0x0

    .line 73
    iput-object v0, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->replaceData:Ljava/lang/String;

    const/4 v0, -0x1

    .line 76
    iput v0, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->replaceIndex:I

    const-string v0, "@"

    .line 79
    iput-object v0, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->beginToken:Ljava/lang/String;

    .line 82
    iput-object v0, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->endToken:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/io/Reader;)V
    .registers 2

    .line 99
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/filters/BaseParamFilterReader;-><init>(Ljava/io/Reader;)V

    .line 64
    new-instance p1, Ljava/util/Hashtable;

    invoke-direct {p1}, Ljava/util/Hashtable;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->hash:Ljava/util/Hashtable;

    .line 67
    new-instance p1, Ljava/util/TreeMap;

    invoke-direct {p1}, Ljava/util/TreeMap;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->resolvedTokens:Ljava/util/TreeMap;

    const/4 p1, 0x0

    .line 68
    iput-boolean p1, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->resolvedTokensBuilt:Z

    const-string p1, ""

    .line 70
    iput-object p1, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->readBuffer:Ljava/lang/String;

    const/4 p1, 0x0

    .line 73
    iput-object p1, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->replaceData:Ljava/lang/String;

    const/4 p1, -0x1

    .line 76
    iput p1, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->replaceIndex:I

    const-string p1, "@"

    .line 79
    iput-object p1, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->beginToken:Ljava/lang/String;

    .line 82
    iput-object p1, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->endToken:Ljava/lang/String;

    return-void
.end method

.method private getBeginToken()Ljava/lang/String;
    .registers 2

    .line 195
    iget-object v0, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->beginToken:Ljava/lang/String;

    return-object v0
.end method

.method private getEndToken()Ljava/lang/String;
    .registers 2

    .line 213
    iget-object v0, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->endToken:Ljava/lang/String;

    return-object v0
.end method

.method private getFirstCharacterFromReadBuffer()I
    .registers 4

    .line 171
    iget-object v0, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->readBuffer:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 v0, -0x1

    return v0

    .line 175
    :cond_a
    iget-object v0, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->readBuffer:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 176
    iget-object v1, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->readBuffer:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->readBuffer:Ljava/lang/String;

    return v0
.end method

.method private getProperties(Lorg/apache/tools/ant/types/Resource;)Ljava/util/Properties;
    .registers 7

    const-string v0, "getProperties failed, "

    .line 245
    new-instance v1, Ljava/util/Properties;

    invoke-direct {v1}, Ljava/util/Properties;-><init>()V

    const/4 v2, 0x0

    .line 247
    :try_start_8
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Resource;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    .line 248
    invoke-virtual {v1, v2}, Ljava/util/Properties;->load(Ljava/io/InputStream;)V
    :try_end_f
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_f} :catch_15
    .catchall {:try_start_8 .. :try_end_f} :catchall_13

    .line 256
    :goto_f
    invoke-static {v2}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/InputStream;)V

    goto :goto_3a

    :catchall_13
    move-exception p1

    goto :goto_3b

    :catch_15
    move-exception p1

    .line 250
    :try_start_16
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/ReplaceTokens;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v3

    if-eqz v3, :cond_36

    .line 251
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/ReplaceTokens;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {v3, p1, v0}, Lorg/apache/tools/ant/Project;->log(Ljava/lang/String;I)V

    goto :goto_f

    .line 253
    :cond_36
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V
    :try_end_39
    .catchall {:try_start_16 .. :try_end_39} :catchall_13

    goto :goto_f

    :goto_3a
    return-object v1

    .line 256
    :goto_3b
    invoke-static {v2}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/InputStream;)V

    .line 257
    throw p1
.end method

.method private getTokens()Ljava/util/Hashtable;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Hashtable<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 279
    iget-object v0, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->hash:Ljava/util/Hashtable;

    return-object v0
.end method

.method private initialize()V
    .registers 7

    .line 305
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/ReplaceTokens;->getParameters()[Lorg/apache/tools/ant/types/Parameter;

    move-result-object v0

    if-eqz v0, :cond_6e

    .line 307
    array-length v1, v0

    const/4 v2, 0x0

    :goto_8
    if-ge v2, v1, :cond_6e

    aget-object v3, v0, v2

    if-eqz v3, :cond_6b

    .line 309
    invoke-virtual {v3}, Lorg/apache/tools/ant/types/Parameter;->getType()Ljava/lang/String;

    move-result-object v4

    const-string v5, "tokenchar"

    .line 310
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3c

    .line 311
    invoke-virtual {v3}, Lorg/apache/tools/ant/types/Parameter;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "begintoken"

    .line 312
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2d

    .line 313
    invoke-virtual {v3}, Lorg/apache/tools/ant/types/Parameter;->getValue()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->beginToken:Ljava/lang/String;

    goto :goto_6b

    :cond_2d
    const-string v5, "endtoken"

    .line 314
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6b

    .line 315
    invoke-virtual {v3}, Lorg/apache/tools/ant/types/Parameter;->getValue()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->endToken:Ljava/lang/String;

    goto :goto_6b

    :cond_3c
    const-string v5, "token"

    .line 317
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_52

    .line 318
    invoke-virtual {v3}, Lorg/apache/tools/ant/types/Parameter;->getName()Ljava/lang/String;

    move-result-object v4

    .line 319
    invoke-virtual {v3}, Lorg/apache/tools/ant/types/Parameter;->getValue()Ljava/lang/String;

    move-result-object v3

    .line 320
    iget-object v5, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->hash:Ljava/util/Hashtable;

    invoke-virtual {v5, v4, v3}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_6b

    :cond_52
    const-string v5, "propertiesfile"

    .line 321
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6b

    .line 322
    new-instance v4, Lorg/apache/tools/ant/types/resources/FileResource;

    new-instance v5, Ljava/io/File;

    .line 323
    invoke-virtual {v3}, Lorg/apache/tools/ant/types/Parameter;->getValue()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v5, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v4, v5}, Lorg/apache/tools/ant/types/resources/FileResource;-><init>(Ljava/io/File;)V

    .line 322
    invoke-direct {p0, v4}, Lorg/apache/tools/ant/filters/ReplaceTokens;->makeTokensFromProperties(Lorg/apache/tools/ant/types/Resource;)V

    :cond_6b
    :goto_6b
    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_6e
    return-void
.end method

.method private makeTokensFromProperties(Lorg/apache/tools/ant/types/Resource;)V
    .registers 4

    .line 331
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/filters/ReplaceTokens;->getProperties(Lorg/apache/tools/ant/types/Resource;)Ljava/util/Properties;

    move-result-object p1

    .line 332
    invoke-virtual {p1}, Ljava/util/Properties;->stringPropertyNames()Ljava/util/Set;

    move-result-object v0

    new-instance v1, Lorg/apache/tools/ant/filters/ReplaceTokens$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lorg/apache/tools/ant/filters/ReplaceTokens$$ExternalSyntheticLambda0;-><init>(Lorg/apache/tools/ant/filters/ReplaceTokens;Ljava/util/Properties;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->forEach(Ljava/util/function/Consumer;)V

    return-void
.end method

.method private setTokens(Ljava/util/Hashtable;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Hashtable<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 269
    iput-object p1, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->hash:Ljava/util/Hashtable;

    return-void
.end method


# virtual methods
.method public addConfiguredToken(Lorg/apache/tools/ant/filters/ReplaceTokens$Token;)V
    .registers 4

    .line 234
    iget-object v0, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->hash:Ljava/util/Hashtable;

    invoke-virtual {p1}, Lorg/apache/tools/ant/filters/ReplaceTokens$Token;->getKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lorg/apache/tools/ant/filters/ReplaceTokens$Token;->getValue()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x0

    .line 235
    iput-boolean p1, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->resolvedTokensBuilt:Z

    return-void
.end method

.method public chain(Ljava/io/Reader;)Ljava/io/Reader;
    .registers 3

    .line 293
    new-instance v0, Lorg/apache/tools/ant/filters/ReplaceTokens;

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/filters/ReplaceTokens;-><init>(Ljava/io/Reader;)V

    .line 294
    invoke-direct {p0}, Lorg/apache/tools/ant/filters/ReplaceTokens;->getBeginToken()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/filters/ReplaceTokens;->setBeginToken(Ljava/lang/String;)V

    .line 295
    invoke-direct {p0}, Lorg/apache/tools/ant/filters/ReplaceTokens;->getEndToken()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/filters/ReplaceTokens;->setEndToken(Ljava/lang/String;)V

    .line 296
    invoke-direct {p0}, Lorg/apache/tools/ant/filters/ReplaceTokens;->getTokens()Ljava/util/Hashtable;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/filters/ReplaceTokens;->setTokens(Ljava/util/Hashtable;)V

    const/4 p1, 0x1

    .line 297
    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/filters/ReplaceTokens;->setInitialized(Z)V

    return-object v0
.end method

.method synthetic lambda$makeTokensFromProperties$0$org-apache-tools-ant-filters-ReplaceTokens(Ljava/util/Properties;Ljava/lang/String;)V
    .registers 4

    .line 332
    iget-object v0, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->hash:Ljava/util/Hashtable;

    invoke-virtual {p1, p2}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p2, p1}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public read()I
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 113
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/ReplaceTokens;->getInitialized()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_d

    .line 114
    invoke-direct {p0}, Lorg/apache/tools/ant/filters/ReplaceTokens;->initialize()V

    .line 115
    invoke-virtual {p0, v1}, Lorg/apache/tools/ant/filters/ReplaceTokens;->setInitialized(Z)V

    .line 118
    :cond_d
    iget-boolean v0, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->resolvedTokensBuilt:Z

    if-nez v0, :cond_54

    .line 120
    iget-object v0, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->hash:Ljava/util/Hashtable;

    invoke-virtual {v0}, Ljava/util/Hashtable;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_52

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 121
    iget-object v3, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->resolvedTokens:Ljava/util/TreeMap;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->beginToken:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->endToken:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v3, v4, v2}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1b

    .line 123
    :cond_52
    iput-boolean v1, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->resolvedTokensBuilt:Z

    .line 127
    :cond_54
    iget-object v0, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->replaceData:Ljava/lang/String;

    if-eqz v0, :cond_70

    .line 128
    iget v1, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->replaceIndex:I

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-ge v1, v0, :cond_6d

    .line 129
    iget-object v0, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->replaceData:Ljava/lang/String;

    iget v1, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->replaceIndex:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->replaceIndex:I

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    return v0

    :cond_6d
    const/4 v0, 0x0

    .line 131
    iput-object v0, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->replaceData:Ljava/lang/String;

    .line 136
    :cond_70
    iget-object v0, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->readBuffer:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, -0x1

    if-eqz v0, :cond_98

    .line 137
    iget-object v0, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->in:Ljava/io/Reader;

    invoke-virtual {v0}, Ljava/io/Reader;->read()I

    move-result v0

    if-ne v0, v1, :cond_82

    return v0

    .line 141
    :cond_82
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->readBuffer:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    int-to-char v0, v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->readBuffer:Ljava/lang/String;

    .line 146
    :cond_98
    :goto_98
    iget-object v0, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->resolvedTokens:Ljava/util/TreeMap;

    iget-object v2, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->readBuffer:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/util/TreeMap;->tailMap(Ljava/lang/Object;)Ljava/util/SortedMap;

    move-result-object v0

    .line 147
    invoke-interface {v0}, Ljava/util/SortedMap;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_fd

    invoke-interface {v0}, Ljava/util/SortedMap;->firstKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iget-object v3, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->readBuffer:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_b5

    goto :goto_fd

    .line 149
    :cond_b5
    iget-object v2, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->readBuffer:Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/SortedMap;->firstKey()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d9

    .line 151
    iget-object v0, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->resolvedTokens:Ljava/util/TreeMap;

    iget-object v1, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->readBuffer:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->replaceData:Ljava/lang/String;

    const/4 v0, 0x0

    .line 152
    iput v0, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->replaceIndex:I

    const-string v0, ""

    .line 153
    iput-object v0, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->readBuffer:Ljava/lang/String;

    .line 155
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/ReplaceTokens;->read()I

    move-result v0

    return v0

    .line 157
    :cond_d9
    iget-object v0, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->in:Ljava/io/Reader;

    invoke-virtual {v0}, Ljava/io/Reader;->read()I

    move-result v0

    if-eq v0, v1, :cond_f8

    .line 159
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->readBuffer:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    int-to-char v0, v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->readBuffer:Ljava/lang/String;

    goto :goto_98

    .line 161
    :cond_f8
    invoke-direct {p0}, Lorg/apache/tools/ant/filters/ReplaceTokens;->getFirstCharacterFromReadBuffer()I

    move-result v0

    return v0

    .line 148
    :cond_fd
    :goto_fd
    invoke-direct {p0}, Lorg/apache/tools/ant/filters/ReplaceTokens;->getFirstCharacterFromReadBuffer()I

    move-result v0

    return v0
.end method

.method public setBeginToken(Ljava/lang/String;)V
    .registers 2

    .line 186
    iput-object p1, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->beginToken:Ljava/lang/String;

    return-void
.end method

.method public setEndToken(Ljava/lang/String;)V
    .registers 2

    .line 204
    iput-object p1, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->endToken:Ljava/lang/String;

    return-void
.end method

.method public setPropertiesResource(Lorg/apache/tools/ant/types/Resource;)V
    .registers 2

    .line 224
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/filters/ReplaceTokens;->makeTokensFromProperties(Lorg/apache/tools/ant/types/Resource;)V

    return-void
.end method

###### Class org.apache.tools.ant.filters.ReplaceTokens.Token (org.apache.tools.ant.filters.ReplaceTokens$Token)
.class public Lorg/apache/tools/ant/filters/ReplaceTokens$Token;
.super Ljava/lang/Object;
.source "ReplaceTokens.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/filters/ReplaceTokens;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Token"
.end annotation


# instance fields
.field private key:Ljava/lang/String;

.field private value:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 338
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getKey()Ljava/lang/String;
    .registers 2

    .line 370
    iget-object v0, p0, Lorg/apache/tools/ant/filters/ReplaceTokens$Token;->key:Ljava/lang/String;

    return-object v0
.end method

.method public final getValue()Ljava/lang/String;
    .registers 2

    .line 379
    iget-object v0, p0, Lorg/apache/tools/ant/filters/ReplaceTokens$Token;->value:Ljava/lang/String;

    return-object v0
.end method

.method public final setKey(Ljava/lang/String;)V
    .registers 2

    .line 352
    iput-object p1, p0, Lorg/apache/tools/ant/filters/ReplaceTokens$Token;->key:Ljava/lang/String;

    return-void
.end method

.method public final setValue(Ljava/lang/String;)V
    .registers 2

    .line 361
    iput-object p1, p0, Lorg/apache/tools/ant/filters/ReplaceTokens$Token;->value:Ljava/lang/String;

    return-void
.end method

###### Class org.apache.tools.ant.filters.ReplaceTokens$$ExternalSyntheticLambda0 (org.apache.tools.ant.filters.ReplaceTokens$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/apache/tools/ant/filters/ReplaceTokens$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lorg/apache/tools/ant/filters/ReplaceTokens;

.field public final synthetic f$1:Ljava/util/Properties;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/tools/ant/filters/ReplaceTokens;Ljava/util/Properties;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/filters/ReplaceTokens$$ExternalSyntheticLambda0;->f$0:Lorg/apache/tools/ant/filters/ReplaceTokens;

    iput-object p2, p0, Lorg/apache/tools/ant/filters/ReplaceTokens$$ExternalSyntheticLambda0;->f$1:Ljava/util/Properties;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 4

    iget-object v0, p0, Lorg/apache/tools/ant/filters/ReplaceTokens$$ExternalSyntheticLambda0;->f$0:Lorg/apache/tools/ant/filters/ReplaceTokens;

    iget-object v1, p0, Lorg/apache/tools/ant/filters/ReplaceTokens$$ExternalSyntheticLambda0;->f$1:Ljava/util/Properties;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lorg/apache/tools/ant/filters/ReplaceTokens;->lambda$makeTokensFromProperties$0$org-apache-tools-ant-filters-ReplaceTokens(Ljava/util/Properties;Ljava/lang/String;)V

    return-void
.end method
