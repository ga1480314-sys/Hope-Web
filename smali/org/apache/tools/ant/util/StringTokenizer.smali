###### Class org.apache.tools.ant.util.StringTokenizer (org.apache.tools.ant.util.StringTokenizer)
.class public Lorg/apache/tools/ant/util/StringTokenizer;
.super Lorg/apache/tools/ant/ProjectComponent;
.source "StringTokenizer.java"

# interfaces
.implements Lorg/apache/tools/ant/util/Tokenizer;


# static fields
.field private static final NOT_A_CHAR:I = -0x2


# instance fields
.field private delims:[C

.field private delimsAreTokens:Z

.field private includeDelims:Z

.field private intraString:Ljava/lang/String;

.field private pushed:I

.field private suppressDelims:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 34
    invoke-direct {p0}, Lorg/apache/tools/ant/ProjectComponent;-><init>()V

    const-string v0, ""

    .line 36
    iput-object v0, p0, Lorg/apache/tools/ant/util/StringTokenizer;->intraString:Ljava/lang/String;

    const/4 v0, -0x2

    .line 37
    iput v0, p0, Lorg/apache/tools/ant/util/StringTokenizer;->pushed:I

    const/4 v0, 0x0

    .line 38
    iput-object v0, p0, Lorg/apache/tools/ant/util/StringTokenizer;->delims:[C

    const/4 v0, 0x0

    .line 39
    iput-boolean v0, p0, Lorg/apache/tools/ant/util/StringTokenizer;->delimsAreTokens:Z

    .line 40
    iput-boolean v0, p0, Lorg/apache/tools/ant/util/StringTokenizer;->suppressDelims:Z

    .line 41
    iput-boolean v0, p0, Lorg/apache/tools/ant/util/StringTokenizer;->includeDelims:Z

    return-void
.end method

.method private isDelim(C)Z
    .registers 7

    .line 143
    iget-object v0, p0, Lorg/apache/tools/ant/util/StringTokenizer;->delims:[C

    if-nez v0, :cond_9

    .line 144
    invoke-static {p1}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result p1

    return p1

    .line 146
    :cond_9
    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_c
    if-ge v3, v1, :cond_17

    aget-char v4, v0, v3

    if-ne v4, p1, :cond_14

    const/4 p1, 0x1

    return p1

    :cond_14
    add-int/lit8 v3, v3, 0x1

    goto :goto_c

    :cond_17
    return v2
.end method


# virtual methods
.method public getPostToken()Ljava/lang/String;
    .registers 2

    .line 139
    iget-boolean v0, p0, Lorg/apache/tools/ant/util/StringTokenizer;->suppressDelims:Z

    if-nez v0, :cond_c

    iget-boolean v0, p0, Lorg/apache/tools/ant/util/StringTokenizer;->includeDelims:Z

    if-eqz v0, :cond_9

    goto :goto_c

    :cond_9
    iget-object v0, p0, Lorg/apache/tools/ant/util/StringTokenizer;->intraString:Ljava/lang/String;

    goto :goto_e

    :cond_c
    :goto_c
    const-string v0, ""

    :goto_e
    return-object v0
.end method

.method public getToken(Ljava/io/Reader;)Ljava/lang/String;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 88
    iget v0, p0, Lorg/apache/tools/ant/util/StringTokenizer;->pushed:I

    const/4 v1, -0x2

    if-eq v0, v1, :cond_8

    .line 90
    iput v1, p0, Lorg/apache/tools/ant/util/StringTokenizer;->pushed:I

    goto :goto_c

    .line 92
    :cond_8
    invoke-virtual {p1}, Ljava/io/Reader;->read()I

    move-result v0

    :goto_c
    const/4 v1, -0x1

    if-ne v0, v1, :cond_11

    const/4 p1, 0x0

    return-object p1

    :cond_11
    const-string v2, ""

    .line 98
    iput-object v2, p0, Lorg/apache/tools/ant/util/StringTokenizer;->intraString:Ljava/lang/String;

    .line 99
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 100
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v4, 0x1

    :goto_20
    if-eq v0, v1, :cond_52

    int-to-char v5, v0

    .line 103
    invoke-direct {p0, v5}, Lorg/apache/tools/ant/util/StringTokenizer;->isDelim(C)Z

    move-result v6

    if-eqz v4, :cond_46

    if-eqz v6, :cond_42

    .line 106
    iget-boolean v4, p0, Lorg/apache/tools/ant/util/StringTokenizer;->delimsAreTokens:Z

    if-eqz v4, :cond_3c

    .line 107
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    if-lez p1, :cond_38

    .line 108
    iput v0, p0, Lorg/apache/tools/ant/util/StringTokenizer;->pushed:I

    goto :goto_52

    .line 110
    :cond_38
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_52

    .line 114
    :cond_3c
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v0, 0x0

    move v4, v0

    goto :goto_4b

    .line 117
    :cond_42
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_4b

    :cond_46
    if-eqz v6, :cond_50

    .line 120
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 125
    :goto_4b
    invoke-virtual {p1}, Ljava/io/Reader;->read()I

    move-result v0

    goto :goto_20

    .line 122
    :cond_50
    iput v0, p0, Lorg/apache/tools/ant/util/StringTokenizer;->pushed:I

    .line 127
    :cond_52
    :goto_52
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/util/StringTokenizer;->intraString:Ljava/lang/String;

    .line 128
    iget-boolean v0, p0, Lorg/apache/tools/ant/util/StringTokenizer;->includeDelims:Z

    if-eqz v0, :cond_5f

    .line 129
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 131
    :cond_5f
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public setDelims(Ljava/lang/String;)V
    .registers 2

    .line 48
    invoke-static {p1}, Lorg/apache/tools/ant/util/StringUtils;->resolveBackSlash(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->toCharArray()[C

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/util/StringTokenizer;->delims:[C

    return-void
.end method

.method public setDelimsAreTokens(Z)V
    .registers 2

    .line 58
    iput-boolean p1, p0, Lorg/apache/tools/ant/util/StringTokenizer;->delimsAreTokens:Z

    return-void
.end method

.method public setIncludeDelims(Z)V
    .registers 2

    .line 76
    iput-boolean p1, p0, Lorg/apache/tools/ant/util/StringTokenizer;->includeDelims:Z

    return-void
.end method

.method public setSuppressDelims(Z)V
    .registers 2

    .line 66
    iput-boolean p1, p0, Lorg/apache/tools/ant/util/StringTokenizer;->suppressDelims:Z

    return-void
.end method
