###### Class org.eclipse.jgit.transport.RefSpec (org.eclipse.jgit.transport.RefSpec)
.class public Lorg/eclipse/jgit/transport/RefSpec;
.super Ljava/lang/Object;
.source "RefSpec.java"

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/transport/RefSpec$WildcardMode;
    }
.end annotation


# static fields
.field public static final WILDCARD_SUFFIX:Ljava/lang/String; = "/*"

.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private allowMismatchedWildcards:Lorg/eclipse/jgit/transport/RefSpec$WildcardMode;

.field private dstName:Ljava/lang/String;

.field private force:Z

.field private srcName:Ljava/lang/String;

.field private wildcard:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 90
    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/RefSpec;->force:Z

    .line 91
    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/RefSpec;->wildcard:Z

    const-string v0, "HEAD"

    .line 92
    iput-object v0, p0, Lorg/eclipse/jgit/transport/RefSpec;->srcName:Ljava/lang/String;

    const/4 v0, 0x0

    .line 93
    iput-object v0, p0, Lorg/eclipse/jgit/transport/RefSpec;->dstName:Ljava/lang/String;

    .line 94
    sget-object v0, Lorg/eclipse/jgit/transport/RefSpec$WildcardMode;->REQUIRE_MATCH:Lorg/eclipse/jgit/transport/RefSpec$WildcardMode;

    iput-object v0, p0, Lorg/eclipse/jgit/transport/RefSpec;->allowMismatchedWildcards:Lorg/eclipse/jgit/transport/RefSpec$WildcardMode;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 3

    .line 194
    sget-object v0, Lorg/eclipse/jgit/transport/RefSpec$WildcardMode;->REQUIRE_MATCH:Lorg/eclipse/jgit/transport/RefSpec$WildcardMode;

    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/transport/RefSpec;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/transport/RefSpec$WildcardMode;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lorg/eclipse/jgit/transport/RefSpec$WildcardMode;)V
    .registers 8

    .line 128
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 129
    iput-object p2, p0, Lorg/eclipse/jgit/transport/RefSpec;->allowMismatchedWildcards:Lorg/eclipse/jgit/transport/RefSpec$WildcardMode;

    const-string v0, "+"

    .line 131
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_15

    .line 132
    iput-boolean v1, p0, Lorg/eclipse/jgit/transport/RefSpec;->force:Z

    .line 133
    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_16

    :cond_15
    move-object v0, p1

    :goto_16
    const/16 v2, 0x3a

    .line 136
    invoke-virtual {v0, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_4c

    .line 138
    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 139
    invoke-static {v0}, Lorg/eclipse/jgit/transport/RefSpec;->isWildcard(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_44

    .line 140
    iput-boolean v1, p0, Lorg/eclipse/jgit/transport/RefSpec;->wildcard:Z

    .line 141
    sget-object v2, Lorg/eclipse/jgit/transport/RefSpec$WildcardMode;->REQUIRE_MATCH:Lorg/eclipse/jgit/transport/RefSpec$WildcardMode;

    if-eq p2, v2, :cond_30

    goto :goto_44

    .line 142
    :cond_30
    new-instance p2, Ljava/lang/IllegalArgumentException;

    .line 143
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->invalidWildcards:Ljava/lang/String;

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p1, v1, v3

    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 142
    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 146
    :cond_44
    :goto_44
    invoke-static {v0}, Lorg/eclipse/jgit/transport/RefSpec;->checkValid(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/RefSpec;->dstName:Ljava/lang/String;

    goto/16 :goto_c0

    :cond_4c
    if-lez v2, :cond_99

    .line 148
    invoke-virtual {v0, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    add-int/2addr v2, v1

    .line 149
    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 150
    invoke-static {v4}, Lorg/eclipse/jgit/transport/RefSpec;->isWildcard(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_66

    invoke-static {v0}, Lorg/eclipse/jgit/transport/RefSpec;->isWildcard(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_66

    .line 152
    iput-boolean v1, p0, Lorg/eclipse/jgit/transport/RefSpec;->wildcard:Z

    goto :goto_78

    .line 153
    :cond_66
    invoke-static {v4}, Lorg/eclipse/jgit/transport/RefSpec;->isWildcard(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_72

    invoke-static {v0}, Lorg/eclipse/jgit/transport/RefSpec;->isWildcard(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_78

    .line 154
    :cond_72
    iput-boolean v1, p0, Lorg/eclipse/jgit/transport/RefSpec;->wildcard:Z

    .line 155
    sget-object v2, Lorg/eclipse/jgit/transport/RefSpec$WildcardMode;->REQUIRE_MATCH:Lorg/eclipse/jgit/transport/RefSpec$WildcardMode;

    if-eq p2, v2, :cond_85

    .line 159
    :cond_78
    :goto_78
    invoke-static {v4}, Lorg/eclipse/jgit/transport/RefSpec;->checkValid(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/RefSpec;->srcName:Ljava/lang/String;

    .line 160
    invoke-static {v0}, Lorg/eclipse/jgit/transport/RefSpec;->checkValid(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/RefSpec;->dstName:Ljava/lang/String;

    goto :goto_c0

    .line 156
    :cond_85
    new-instance p2, Ljava/lang/IllegalArgumentException;

    .line 157
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->invalidWildcards:Ljava/lang/String;

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p1, v1, v3

    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 156
    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 162
    :cond_99
    invoke-static {v0}, Lorg/eclipse/jgit/transport/RefSpec;->isWildcard(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_ba

    .line 163
    sget-object v2, Lorg/eclipse/jgit/transport/RefSpec$WildcardMode;->REQUIRE_MATCH:Lorg/eclipse/jgit/transport/RefSpec$WildcardMode;

    if-eq p2, v2, :cond_a6

    .line 167
    iput-boolean v1, p0, Lorg/eclipse/jgit/transport/RefSpec;->wildcard:Z

    goto :goto_ba

    .line 164
    :cond_a6
    new-instance p2, Ljava/lang/IllegalArgumentException;

    .line 165
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->invalidWildcards:Ljava/lang/String;

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p1, v1, v3

    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 164
    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 169
    :cond_ba
    :goto_ba
    invoke-static {v0}, Lorg/eclipse/jgit/transport/RefSpec;->checkValid(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/RefSpec;->srcName:Ljava/lang/String;

    :goto_c0
    return-void
.end method

.method private constructor <init>(Lorg/eclipse/jgit/transport/RefSpec;)V
    .registers 3

    .line 197
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 198
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/RefSpec;->isForceUpdate()Z

    move-result v0

    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/RefSpec;->force:Z

    .line 199
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/RefSpec;->isWildcard()Z

    move-result v0

    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/RefSpec;->wildcard:Z

    .line 200
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/RefSpec;->getSource()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/RefSpec;->srcName:Ljava/lang/String;

    .line 201
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/RefSpec;->getDestination()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/RefSpec;->dstName:Ljava/lang/String;

    .line 202
    iget-object p1, p1, Lorg/eclipse/jgit/transport/RefSpec;->allowMismatchedWildcards:Lorg/eclipse/jgit/transport/RefSpec$WildcardMode;

    iput-object p1, p0, Lorg/eclipse/jgit/transport/RefSpec;->allowMismatchedWildcards:Lorg/eclipse/jgit/transport/RefSpec$WildcardMode;

    return-void
.end method

.method private static checkValid(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    if-eqz p0, :cond_1f

    .line 506
    invoke-static {p0}, Lorg/eclipse/jgit/transport/RefSpec;->isValid(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_1f

    .line 507
    :cond_9
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 508
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->invalidRefSpec:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p0, v2, v3

    .line 507
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1f
    :goto_1f
    return-object p0
.end method

.method private static eq(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 3

    .line 556
    invoke-static {p0, p1}, Lorg/eclipse/jgit/util/References;->isSameObject(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    if-eqz p0, :cond_12

    if-nez p1, :cond_d

    goto :goto_12

    .line 561
    :cond_d
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_12
    :goto_12
    const/4 p0, 0x0

    return p0
.end method

.method private expandFromDstImp(Ljava/lang/String;)Lorg/eclipse/jgit/transport/RefSpec;
    .registers 5

    .line 457
    iget-object v0, p0, Lorg/eclipse/jgit/transport/RefSpec;->srcName:Ljava/lang/String;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/RefSpec;->dstName:Ljava/lang/String;

    const/4 v2, 0x0

    .line 458
    iput-boolean v2, p0, Lorg/eclipse/jgit/transport/RefSpec;->wildcard:Z

    .line 459
    invoke-static {p1, v1, v0}, Lorg/eclipse/jgit/transport/RefSpec;->expandWildcard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/RefSpec;->srcName:Ljava/lang/String;

    .line 460
    iput-object p1, p0, Lorg/eclipse/jgit/transport/RefSpec;->dstName:Ljava/lang/String;

    return-object p0
.end method

.method private expandFromSourceImp(Ljava/lang/String;)Lorg/eclipse/jgit/transport/RefSpec;
    .registers 5

    .line 405
    iget-object v0, p0, Lorg/eclipse/jgit/transport/RefSpec;->srcName:Ljava/lang/String;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/RefSpec;->dstName:Ljava/lang/String;

    const/4 v2, 0x0

    .line 406
    iput-boolean v2, p0, Lorg/eclipse/jgit/transport/RefSpec;->wildcard:Z

    .line 407
    iput-object p1, p0, Lorg/eclipse/jgit/transport/RefSpec;->srcName:Ljava/lang/String;

    .line 408
    invoke-static {p1, v0, v1}, Lorg/eclipse/jgit/transport/RefSpec;->expandWildcard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/RefSpec;->dstName:Ljava/lang/String;

    return-object p0
.end method

.method private static expandWildcard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    const/16 v0, 0x2a

    .line 498
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 499
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    add-int/lit8 v2, v1, 0x1

    sub-int/2addr p1, v2

    .line 500
    invoke-virtual {p2, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 501
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    sub-int/2addr v2, p1

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 502
    new-instance p1, Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    invoke-virtual {p2, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p2, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static isValid(Ljava/lang/String;)Z
    .registers 5

    const-string v0, "/"

    .line 513
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_a

    return v2

    :cond_a
    const-string v1, "//"

    .line 515
    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_13

    return v2

    .line 517
    :cond_13
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1a

    return v2

    :cond_1a
    const/16 v0, 0x2a

    .line 519
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    const/4 v3, -0x1

    if-eq v1, v3, :cond_2c

    add-int/lit8 v3, v1, 0x1

    .line 521
    invoke-virtual {p0, v0, v3}, Ljava/lang/String;->indexOf(II)I

    move-result p0

    if-le p0, v1, :cond_2c

    return v2

    :cond_2c
    const/4 p0, 0x1

    return p0
.end method

.method public static isWildcard(Ljava/lang/String;)Z
    .registers 2

    if-eqz p0, :cond_c

    const-string v0, "*"

    .line 44
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method private match(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 9

    const/4 v0, 0x0

    if-nez p2, :cond_4

    return v0

    .line 486
    :cond_4
    invoke-static {p2}, Lorg/eclipse/jgit/transport/RefSpec;->isWildcard(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_37

    const/16 v1, 0x2a

    .line 487
    invoke-virtual {p2, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 488
    invoke-virtual {p2, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    add-int/2addr v1, v3

    .line 489
    invoke-virtual {p2, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    .line 490
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v5

    add-int/2addr v4, v5

    if-le v1, v4, :cond_36

    .line 491
    invoke-virtual {p1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_36

    invoke-virtual {p1, p2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_36

    return v3

    :cond_36
    return v0

    .line 493
    :cond_37
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 5

    .line 541
    instance-of v0, p1, Lorg/eclipse/jgit/transport/RefSpec;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 543
    :cond_6
    check-cast p1, Lorg/eclipse/jgit/transport/RefSpec;

    .line 544
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/RefSpec;->isForceUpdate()Z

    move-result v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/RefSpec;->isForceUpdate()Z

    move-result v2

    if-eq v0, v2, :cond_13

    return v1

    .line 546
    :cond_13
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/RefSpec;->isWildcard()Z

    move-result v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/RefSpec;->isWildcard()Z

    move-result v2

    if-eq v0, v2, :cond_1e

    return v1

    .line 548
    :cond_1e
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/RefSpec;->getSource()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/RefSpec;->getSource()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lorg/eclipse/jgit/transport/RefSpec;->eq(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2d

    return v1

    .line 550
    :cond_2d
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/RefSpec;->getDestination()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/RefSpec;->getDestination()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lorg/eclipse/jgit/transport/RefSpec;->eq(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_3c

    return v1

    :cond_3c
    const/4 p1, 0x1

    return p1
.end method

.method public expandFromDestination(Ljava/lang/String;)Lorg/eclipse/jgit/transport/RefSpec;
    .registers 4

    .line 449
    iget-object v0, p0, Lorg/eclipse/jgit/transport/RefSpec;->allowMismatchedWildcards:Lorg/eclipse/jgit/transport/RefSpec$WildcardMode;

    sget-object v1, Lorg/eclipse/jgit/transport/RefSpec$WildcardMode;->REQUIRE_MATCH:Lorg/eclipse/jgit/transport/RefSpec$WildcardMode;

    if-ne v0, v1, :cond_18

    .line 453
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/RefSpec;->isWildcard()Z

    move-result v0

    if-eqz v0, :cond_16

    new-instance v0, Lorg/eclipse/jgit/transport/RefSpec;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/transport/RefSpec;-><init>(Lorg/eclipse/jgit/transport/RefSpec;)V

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/transport/RefSpec;->expandFromDstImp(Ljava/lang/String;)Lorg/eclipse/jgit/transport/RefSpec;

    move-result-object p1

    goto :goto_17

    :cond_16
    move-object p1, p0

    :goto_17
    return-object p1

    .line 450
    :cond_18
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 451
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->invalidExpandWildcard:Ljava/lang/String;

    .line 450
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public expandFromDestination(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/transport/RefSpec;
    .registers 2

    .line 480
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/transport/RefSpec;->expandFromDestination(Ljava/lang/String;)Lorg/eclipse/jgit/transport/RefSpec;

    move-result-object p1

    return-object p1
.end method

.method public expandFromSource(Ljava/lang/String;)Lorg/eclipse/jgit/transport/RefSpec;
    .registers 4

    .line 397
    iget-object v0, p0, Lorg/eclipse/jgit/transport/RefSpec;->allowMismatchedWildcards:Lorg/eclipse/jgit/transport/RefSpec$WildcardMode;

    sget-object v1, Lorg/eclipse/jgit/transport/RefSpec$WildcardMode;->REQUIRE_MATCH:Lorg/eclipse/jgit/transport/RefSpec$WildcardMode;

    if-ne v0, v1, :cond_18

    .line 401
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/RefSpec;->isWildcard()Z

    move-result v0

    if-eqz v0, :cond_16

    new-instance v0, Lorg/eclipse/jgit/transport/RefSpec;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/transport/RefSpec;-><init>(Lorg/eclipse/jgit/transport/RefSpec;)V

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/transport/RefSpec;->expandFromSourceImp(Ljava/lang/String;)Lorg/eclipse/jgit/transport/RefSpec;

    move-result-object p1

    goto :goto_17

    :cond_16
    move-object p1, p0

    :goto_17
    return-object p1

    .line 398
    :cond_18
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 399
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->invalidExpandWildcard:Ljava/lang/String;

    .line 398
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public expandFromSource(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/transport/RefSpec;
    .registers 2

    .line 429
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/transport/RefSpec;->expandFromSource(Ljava/lang/String;)Lorg/eclipse/jgit/transport/RefSpec;

    move-result-object p1

    return-object p1
.end method

.method public getDestination()Ljava/lang/String;
    .registers 2

    .line 289
    iget-object v0, p0, Lorg/eclipse/jgit/transport/RefSpec;->dstName:Ljava/lang/String;

    return-object v0
.end method

.method public getSource()Ljava/lang/String;
    .registers 2

    .line 250
    iget-object v0, p0, Lorg/eclipse/jgit/transport/RefSpec;->srcName:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 3

    .line 531
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/RefSpec;->getSource()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_10

    .line 532
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/RefSpec;->getSource()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    add-int/2addr v1, v0

    .line 533
    :cond_10
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/RefSpec;->getDestination()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_21

    mul-int/lit8 v1, v1, 0x1f

    .line 534
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/RefSpec;->getDestination()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    add-int/2addr v1, v0

    :cond_21
    return v1
.end method

.method public isForceUpdate()Z
    .registers 2

    .line 211
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/RefSpec;->force:Z

    return v0
.end method

.method public isWildcard()Z
    .registers 2

    .line 237
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/RefSpec;->wildcard:Z

    return v0
.end method

.method public matchDestination(Ljava/lang/String;)Z
    .registers 3

    .line 366
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/RefSpec;->getDestination()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/transport/RefSpec;->match(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public matchDestination(Lorg/eclipse/jgit/lib/Ref;)Z
    .registers 3

    .line 377
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/RefSpec;->getDestination()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/transport/RefSpec;->match(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public matchSource(Ljava/lang/String;)Z
    .registers 3

    .line 344
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/RefSpec;->getSource()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/transport/RefSpec;->match(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public matchSource(Lorg/eclipse/jgit/lib/Ref;)Z
    .registers 3

    .line 355
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/RefSpec;->getSource()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/transport/RefSpec;->match(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public setDestination(Ljava/lang/String;)Lorg/eclipse/jgit/transport/RefSpec;
    .registers 4

    .line 304
    new-instance v0, Lorg/eclipse/jgit/transport/RefSpec;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/transport/RefSpec;-><init>(Lorg/eclipse/jgit/transport/RefSpec;)V

    .line 305
    invoke-static {p1}, Lorg/eclipse/jgit/transport/RefSpec;->checkValid(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lorg/eclipse/jgit/transport/RefSpec;->dstName:Ljava/lang/String;

    .line 306
    invoke-static {p1}, Lorg/eclipse/jgit/transport/RefSpec;->isWildcard(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_22

    iget-object p1, v0, Lorg/eclipse/jgit/transport/RefSpec;->srcName:Ljava/lang/String;

    if-eqz p1, :cond_16

    goto :goto_22

    .line 307
    :cond_16
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->sourceIsNotAWildcard:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 308
    :cond_22
    :goto_22
    iget-object p1, v0, Lorg/eclipse/jgit/transport/RefSpec;->srcName:Ljava/lang/String;

    invoke-static {p1}, Lorg/eclipse/jgit/transport/RefSpec;->isWildcard(Ljava/lang/String;)Z

    move-result p1

    iget-object v1, v0, Lorg/eclipse/jgit/transport/RefSpec;->dstName:Ljava/lang/String;

    invoke-static {v1}, Lorg/eclipse/jgit/transport/RefSpec;->isWildcard(Ljava/lang/String;)Z

    move-result v1

    if-ne p1, v1, :cond_31

    return-object v0

    .line 309
    :cond_31
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->sourceDestinationMustMatch:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setForceUpdate(Z)Lorg/eclipse/jgit/transport/RefSpec;
    .registers 3

    .line 222
    new-instance v0, Lorg/eclipse/jgit/transport/RefSpec;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/transport/RefSpec;-><init>(Lorg/eclipse/jgit/transport/RefSpec;)V

    .line 223
    iput-boolean p1, v0, Lorg/eclipse/jgit/transport/RefSpec;->force:Z

    return-object v0
.end method

.method public setSource(Ljava/lang/String;)Lorg/eclipse/jgit/transport/RefSpec;
    .registers 4

    .line 265
    new-instance v0, Lorg/eclipse/jgit/transport/RefSpec;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/transport/RefSpec;-><init>(Lorg/eclipse/jgit/transport/RefSpec;)V

    .line 266
    invoke-static {p1}, Lorg/eclipse/jgit/transport/RefSpec;->checkValid(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lorg/eclipse/jgit/transport/RefSpec;->srcName:Ljava/lang/String;

    .line 267
    invoke-static {p1}, Lorg/eclipse/jgit/transport/RefSpec;->isWildcard(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_22

    iget-object p1, v0, Lorg/eclipse/jgit/transport/RefSpec;->dstName:Ljava/lang/String;

    if-eqz p1, :cond_16

    goto :goto_22

    .line 268
    :cond_16
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->destinationIsNotAWildcard:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 269
    :cond_22
    :goto_22
    iget-object p1, v0, Lorg/eclipse/jgit/transport/RefSpec;->srcName:Ljava/lang/String;

    invoke-static {p1}, Lorg/eclipse/jgit/transport/RefSpec;->isWildcard(Ljava/lang/String;)Z

    move-result p1

    iget-object v1, v0, Lorg/eclipse/jgit/transport/RefSpec;->dstName:Ljava/lang/String;

    invoke-static {v1}, Lorg/eclipse/jgit/transport/RefSpec;->isWildcard(Ljava/lang/String;)Z

    move-result v1

    if-ne p1, v1, :cond_31

    return-object v0

    .line 270
    :cond_31
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->sourceDestinationMustMatch:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setSourceDestination(Ljava/lang/String;Ljava/lang/String;)Lorg/eclipse/jgit/transport/RefSpec;
    .registers 5

    .line 327
    invoke-static {p1}, Lorg/eclipse/jgit/transport/RefSpec;->isWildcard(Ljava/lang/String;)Z

    move-result v0

    invoke-static {p2}, Lorg/eclipse/jgit/transport/RefSpec;->isWildcard(Ljava/lang/String;)Z

    move-result v1

    if-ne v0, v1, :cond_1a

    .line 329
    new-instance v0, Lorg/eclipse/jgit/transport/RefSpec;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/transport/RefSpec;-><init>(Lorg/eclipse/jgit/transport/RefSpec;)V

    .line 330
    invoke-static {p1}, Lorg/eclipse/jgit/transport/RefSpec;->isWildcard(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, v0, Lorg/eclipse/jgit/transport/RefSpec;->wildcard:Z

    .line 331
    iput-object p1, v0, Lorg/eclipse/jgit/transport/RefSpec;->srcName:Ljava/lang/String;

    .line 332
    iput-object p2, v0, Lorg/eclipse/jgit/transport/RefSpec;->dstName:Ljava/lang/String;

    return-object v0

    .line 328
    :cond_1a
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->sourceDestinationMustMatch:Ljava/lang/String;

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 567
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 568
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/RefSpec;->isForceUpdate()Z

    move-result v1

    if-eqz v1, :cond_10

    const/16 v1, 0x2b

    .line 569
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 570
    :cond_10
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/RefSpec;->getSource()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1d

    .line 571
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/RefSpec;->getSource()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 572
    :cond_1d
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/RefSpec;->getDestination()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2f

    const/16 v1, 0x3a

    .line 573
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 574
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/RefSpec;->getDestination()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 576
    :cond_2f
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.transport.RefSpec.WildcardMode (org.eclipse.jgit.transport.RefSpec$WildcardMode)
.class public final enum Lorg/eclipse/jgit/transport/RefSpec$WildcardMode;
.super Ljava/lang/Enum;
.source "RefSpec.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/RefSpec;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "WildcardMode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/transport/RefSpec$WildcardMode;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum ALLOW_MISMATCH:Lorg/eclipse/jgit/transport/RefSpec$WildcardMode;

.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/transport/RefSpec$WildcardMode;

.field public static final enum REQUIRE_MATCH:Lorg/eclipse/jgit/transport/RefSpec$WildcardMode;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 59
    new-instance v0, Lorg/eclipse/jgit/transport/RefSpec$WildcardMode;

    const-string v1, "REQUIRE_MATCH"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/transport/RefSpec$WildcardMode;-><init>(Ljava/lang/String;I)V

    .line 65
    sput-object v0, Lorg/eclipse/jgit/transport/RefSpec$WildcardMode;->REQUIRE_MATCH:Lorg/eclipse/jgit/transport/RefSpec$WildcardMode;

    .line 66
    new-instance v1, Lorg/eclipse/jgit/transport/RefSpec$WildcardMode;

    const-string v3, "ALLOW_MISMATCH"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/transport/RefSpec$WildcardMode;-><init>(Ljava/lang/String;I)V

    .line 72
    sput-object v1, Lorg/eclipse/jgit/transport/RefSpec$WildcardMode;->ALLOW_MISMATCH:Lorg/eclipse/jgit/transport/RefSpec$WildcardMode;

    const/4 v3, 0x2

    new-array v3, v3, [Lorg/eclipse/jgit/transport/RefSpec$WildcardMode;

    aput-object v0, v3, v2

    aput-object v1, v3, v4

    .line 58
    sput-object v3, Lorg/eclipse/jgit/transport/RefSpec$WildcardMode;->ENUM$VALUES:[Lorg/eclipse/jgit/transport/RefSpec$WildcardMode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 58
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/transport/RefSpec$WildcardMode;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/transport/RefSpec$WildcardMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/transport/RefSpec$WildcardMode;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/transport/RefSpec$WildcardMode;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/transport/RefSpec$WildcardMode;->ENUM$VALUES:[Lorg/eclipse/jgit/transport/RefSpec$WildcardMode;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/transport/RefSpec$WildcardMode;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
