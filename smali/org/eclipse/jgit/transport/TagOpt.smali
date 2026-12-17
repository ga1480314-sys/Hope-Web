###### Class org.eclipse.jgit.transport.TagOpt (org.eclipse.jgit.transport.TagOpt)
.class public final enum Lorg/eclipse/jgit/transport/TagOpt;
.super Ljava/lang/Enum;
.source "TagOpt.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/transport/TagOpt;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum AUTO_FOLLOW:Lorg/eclipse/jgit/transport/TagOpt;

.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/transport/TagOpt;

.field public static final enum FETCH_TAGS:Lorg/eclipse/jgit/transport/TagOpt;

.field public static final enum NO_TAGS:Lorg/eclipse/jgit/transport/TagOpt;


# instance fields
.field private final option:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 8

    .line 22
    new-instance v0, Lorg/eclipse/jgit/transport/TagOpt;

    const-string v1, ""

    const-string v2, "AUTO_FOLLOW"

    const/4 v3, 0x0

    .line 31
    invoke-direct {v0, v2, v3, v1}, Lorg/eclipse/jgit/transport/TagOpt;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lorg/eclipse/jgit/transport/TagOpt;->AUTO_FOLLOW:Lorg/eclipse/jgit/transport/TagOpt;

    .line 41
    new-instance v1, Lorg/eclipse/jgit/transport/TagOpt;

    const-string v2, "--no-tags"

    const-string v4, "NO_TAGS"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v2}, Lorg/eclipse/jgit/transport/TagOpt;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v1, Lorg/eclipse/jgit/transport/TagOpt;->NO_TAGS:Lorg/eclipse/jgit/transport/TagOpt;

    .line 50
    new-instance v2, Lorg/eclipse/jgit/transport/TagOpt;

    const-string v4, "--tags"

    const-string v6, "FETCH_TAGS"

    const/4 v7, 0x2

    invoke-direct {v2, v6, v7, v4}, Lorg/eclipse/jgit/transport/TagOpt;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v2, Lorg/eclipse/jgit/transport/TagOpt;->FETCH_TAGS:Lorg/eclipse/jgit/transport/TagOpt;

    const/4 v4, 0x3

    new-array v4, v4, [Lorg/eclipse/jgit/transport/TagOpt;

    aput-object v0, v4, v3

    aput-object v1, v4, v5

    aput-object v2, v4, v7

    .line 21
    sput-object v4, Lorg/eclipse/jgit/transport/TagOpt;->ENUM$VALUES:[Lorg/eclipse/jgit/transport/TagOpt;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .registers 4

    .line 54
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 55
    iput-object p3, p0, Lorg/eclipse/jgit/transport/TagOpt;->option:Ljava/lang/String;

    return-void
.end method

.method public static fromOption(Ljava/lang/String;)Lorg/eclipse/jgit/transport/TagOpt;
    .registers 7

    if-eqz p0, :cond_37

    .line 75
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_37

    .line 77
    :cond_9
    invoke-static {}, Lorg/eclipse/jgit/transport/TagOpt;->values()[Lorg/eclipse/jgit/transport/TagOpt;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_10
    if-ge v3, v1, :cond_22

    aget-object v4, v0, v3

    .line 78
    invoke-virtual {v4}, Lorg/eclipse/jgit/transport/TagOpt;->option()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1f

    return-object v4

    :cond_1f
    add-int/lit8 v3, v3, 0x1

    goto :goto_10

    .line 81
    :cond_22
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->invalidTagOption:Ljava/lang/String;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    aput-object p0, v3, v2

    invoke-static {v1, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 76
    :cond_37
    :goto_37
    sget-object p0, Lorg/eclipse/jgit/transport/TagOpt;->AUTO_FOLLOW:Lorg/eclipse/jgit/transport/TagOpt;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/transport/TagOpt;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/transport/TagOpt;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/transport/TagOpt;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/transport/TagOpt;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/transport/TagOpt;->ENUM$VALUES:[Lorg/eclipse/jgit/transport/TagOpt;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/transport/TagOpt;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method


# virtual methods
.method public option()Ljava/lang/String;
    .registers 2

    .line 64
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TagOpt;->option:Ljava/lang/String;

    return-object v0
.end method
