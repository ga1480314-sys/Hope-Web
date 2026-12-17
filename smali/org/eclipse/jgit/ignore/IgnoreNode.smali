###### Class org.eclipse.jgit.ignore.IgnoreNode (org.eclipse.jgit.ignore.IgnoreNode)
.class public Lorg/eclipse/jgit/ignore/IgnoreNode;
.super Ljava/lang/Object;
.source "IgnoreNode.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/ignore/IgnoreNode$MatchResult;
    }
.end annotation


# static fields
.field private static final LOG:Lorg/slf4j/Logger;


# instance fields
.field private final rules:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/ignore/FastIgnoreRule;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 36
    const-class v0, Lorg/eclipse/jgit/ignore/IgnoreNode;

    invoke-static {v0}, Lorg/slf4j/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/slf4j/Logger;

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/ignore/IgnoreNode;->LOG:Lorg/slf4j/Logger;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 65
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/ignore/IgnoreNode;-><init>(Ljava/util/List;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/ignore/FastIgnoreRule;",
            ">;)V"
        }
    .end annotation

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 75
    iput-object p1, p0, Lorg/eclipse/jgit/ignore/IgnoreNode;->rules:Ljava/util/List;

    return-void
.end method

.method private static asReader(Ljava/io/InputStream;)Ljava/io/BufferedReader;
    .registers 4

    .line 133
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, p0, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    return-object v0
.end method


# virtual methods
.method public checkIgnored(Ljava/lang/String;Z)Ljava/lang/Boolean;
    .registers 7
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 184
    iget-object v0, p0, Lorg/eclipse/jgit/ignore/IgnoreNode;->rules:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    :goto_8
    const/4 v2, -0x1

    if-gt v0, v2, :cond_d

    const/4 p1, 0x0

    return-object p1

    .line 185
    :cond_d
    iget-object v2, p0, Lorg/eclipse/jgit/ignore/IgnoreNode;->rules:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/ignore/FastIgnoreRule;

    .line 186
    invoke-virtual {v2, p1, p2, v1}, Lorg/eclipse/jgit/ignore/FastIgnoreRule;->isMatch(Ljava/lang/String;ZZ)Z

    move-result v3

    if-eqz v3, :cond_24

    .line 187
    invoke-virtual {v2}, Lorg/eclipse/jgit/ignore/FastIgnoreRule;->getResult()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :cond_24
    add-int/lit8 v0, v0, -0x1

    goto :goto_8
.end method

.method public getRules()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/ignore/FastIgnoreRule;",
            ">;"
        }
    .end annotation

    .line 142
    iget-object v0, p0, Lorg/eclipse/jgit/ignore/IgnoreNode;->rules:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public isIgnored(Ljava/lang/String;Z)Lorg/eclipse/jgit/ignore/IgnoreNode$MatchResult;
    .registers 3

    .line 157
    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/ignore/IgnoreNode;->checkIgnored(Ljava/lang/String;Z)Ljava/lang/Boolean;

    move-result-object p1

    if-nez p1, :cond_9

    .line 159
    sget-object p1, Lorg/eclipse/jgit/ignore/IgnoreNode$MatchResult;->CHECK_PARENT:Lorg/eclipse/jgit/ignore/IgnoreNode$MatchResult;

    return-object p1

    .line 162
    :cond_9
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_12

    sget-object p1, Lorg/eclipse/jgit/ignore/IgnoreNode$MatchResult;->IGNORED:Lorg/eclipse/jgit/ignore/IgnoreNode$MatchResult;

    goto :goto_14

    .line 163
    :cond_12
    sget-object p1, Lorg/eclipse/jgit/ignore/IgnoreNode$MatchResult;->NOT_IGNORED:Lorg/eclipse/jgit/ignore/IgnoreNode$MatchResult;

    :goto_14
    return-object p1
.end method

.method public parse(Ljava/io/InputStream;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 88
    invoke-virtual {p0, v0, p1}, Lorg/eclipse/jgit/ignore/IgnoreNode;->parse(Ljava/lang/String;Ljava/io/InputStream;)V

    return-void
.end method

.method public parse(Ljava/lang/String;Ljava/io/InputStream;)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 104
    invoke-static {p2}, Lorg/eclipse/jgit/ignore/IgnoreNode;->asReader(Ljava/io/InputStream;)Ljava/io/BufferedReader;

    move-result-object p2

    const/4 v0, 0x1

    move v1, v0

    .line 107
    :goto_6
    invoke-virtual {p2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_d

    return-void

    .line 108
    :cond_d
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_7b

    const-string v3, "#"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_7b

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7b

    .line 109
    new-instance v3, Lorg/eclipse/jgit/ignore/FastIgnoreRule;

    invoke-direct {v3}, Lorg/eclipse/jgit/ignore/FastIgnoreRule;-><init>()V

    .line 111
    :try_start_28
    invoke-virtual {v3, v2}, Lorg/eclipse/jgit/ignore/FastIgnoreRule;->parse(Ljava/lang/String;)V
    :try_end_2b
    .catch Lorg/eclipse/jgit/errors/InvalidPatternException; {:try_start_28 .. :try_end_2b} :catch_2c

    goto :goto_70

    :catch_2c
    move-exception v2

    const/4 v4, 0x0

    if-eqz p1, :cond_59

    .line 114
    sget-object v5, Lorg/eclipse/jgit/ignore/IgnoreNode;->LOG:Lorg/slf4j/Logger;

    .line 115
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v6

    iget-object v6, v6, Lorg/eclipse/jgit/internal/JGitText;->badIgnorePatternFull:Ljava/lang/String;

    const/4 v7, 0x4

    new-array v7, v7, [Ljava/lang/Object;

    aput-object p1, v7, v4

    .line 116
    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v7, v0

    const/4 v4, 0x2

    invoke-virtual {v2}, Lorg/eclipse/jgit/errors/InvalidPatternException;->getPattern()Ljava/lang/String;

    move-result-object v8

    aput-object v8, v7, v4

    const/4 v4, 0x3

    .line 117
    invoke-virtual {v2}, Lorg/eclipse/jgit/errors/InvalidPatternException;->getLocalizedMessage()Ljava/lang/String;

    move-result-object v8

    aput-object v8, v7, v4

    .line 114
    invoke-static {v6, v7}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v5, v4, v2}, Lorg/slf4j/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_70

    .line 119
    :cond_59
    sget-object v5, Lorg/eclipse/jgit/ignore/IgnoreNode;->LOG:Lorg/slf4j/Logger;

    .line 120
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v6

    iget-object v6, v6, Lorg/eclipse/jgit/internal/JGitText;->badIgnorePattern:Ljava/lang/String;

    new-array v7, v0, [Ljava/lang/Object;

    .line 121
    invoke-virtual {v2}, Lorg/eclipse/jgit/errors/InvalidPatternException;->getPattern()Ljava/lang/String;

    move-result-object v8

    aput-object v8, v7, v4

    .line 119
    invoke-static {v6, v7}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v5, v4, v2}, Lorg/slf4j/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 124
    :goto_70
    invoke-virtual {v3}, Lorg/eclipse/jgit/ignore/FastIgnoreRule;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_7b

    .line 125
    iget-object v2, p0, Lorg/eclipse/jgit/ignore/IgnoreNode;->rules:Ljava/util/List;

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_7b
    add-int/lit8 v1, v1, 0x1

    goto :goto_6
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    .line 196
    iget-object v0, p0, Lorg/eclipse/jgit/ignore/IgnoreNode;->rules:Ljava/util/List;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.ignore.IgnoreNode.MatchResult (org.eclipse.jgit.ignore.IgnoreNode$MatchResult)
.class public final enum Lorg/eclipse/jgit/ignore/IgnoreNode$MatchResult;
.super Ljava/lang/Enum;
.source "IgnoreNode.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/ignore/IgnoreNode;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "MatchResult"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/ignore/IgnoreNode$MatchResult;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum CHECK_PARENT:Lorg/eclipse/jgit/ignore/IgnoreNode$MatchResult;

.field public static final enum CHECK_PARENT_NEGATE_FIRST_MATCH:Lorg/eclipse/jgit/ignore/IgnoreNode$MatchResult;

.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/ignore/IgnoreNode$MatchResult;

.field public static final enum IGNORED:Lorg/eclipse/jgit/ignore/IgnoreNode$MatchResult;

.field public static final enum NOT_IGNORED:Lorg/eclipse/jgit/ignore/IgnoreNode$MatchResult;


# direct methods
.method static constructor <clinit>()V
    .registers 9

    .line 40
    new-instance v0, Lorg/eclipse/jgit/ignore/IgnoreNode$MatchResult;

    const-string v1, "NOT_IGNORED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/ignore/IgnoreNode$MatchResult;-><init>(Ljava/lang/String;I)V

    .line 41
    sput-object v0, Lorg/eclipse/jgit/ignore/IgnoreNode$MatchResult;->NOT_IGNORED:Lorg/eclipse/jgit/ignore/IgnoreNode$MatchResult;

    .line 43
    new-instance v1, Lorg/eclipse/jgit/ignore/IgnoreNode$MatchResult;

    const-string v3, "IGNORED"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/ignore/IgnoreNode$MatchResult;-><init>(Ljava/lang/String;I)V

    .line 44
    sput-object v1, Lorg/eclipse/jgit/ignore/IgnoreNode$MatchResult;->IGNORED:Lorg/eclipse/jgit/ignore/IgnoreNode$MatchResult;

    .line 46
    new-instance v3, Lorg/eclipse/jgit/ignore/IgnoreNode$MatchResult;

    const-string v5, "CHECK_PARENT"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/eclipse/jgit/ignore/IgnoreNode$MatchResult;-><init>(Ljava/lang/String;I)V

    .line 47
    sput-object v3, Lorg/eclipse/jgit/ignore/IgnoreNode$MatchResult;->CHECK_PARENT:Lorg/eclipse/jgit/ignore/IgnoreNode$MatchResult;

    .line 49
    new-instance v5, Lorg/eclipse/jgit/ignore/IgnoreNode$MatchResult;

    const-string v7, "CHECK_PARENT_NEGATE_FIRST_MATCH"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lorg/eclipse/jgit/ignore/IgnoreNode$MatchResult;-><init>(Ljava/lang/String;I)V

    .line 55
    sput-object v5, Lorg/eclipse/jgit/ignore/IgnoreNode$MatchResult;->CHECK_PARENT_NEGATE_FIRST_MATCH:Lorg/eclipse/jgit/ignore/IgnoreNode$MatchResult;

    const/4 v7, 0x4

    new-array v7, v7, [Lorg/eclipse/jgit/ignore/IgnoreNode$MatchResult;

    aput-object v0, v7, v2

    aput-object v1, v7, v4

    aput-object v3, v7, v6

    aput-object v5, v7, v8

    .line 39
    sput-object v7, Lorg/eclipse/jgit/ignore/IgnoreNode$MatchResult;->ENUM$VALUES:[Lorg/eclipse/jgit/ignore/IgnoreNode$MatchResult;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 39
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/ignore/IgnoreNode$MatchResult;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/ignore/IgnoreNode$MatchResult;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/ignore/IgnoreNode$MatchResult;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/ignore/IgnoreNode$MatchResult;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/ignore/IgnoreNode$MatchResult;->ENUM$VALUES:[Lorg/eclipse/jgit/ignore/IgnoreNode$MatchResult;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/ignore/IgnoreNode$MatchResult;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
