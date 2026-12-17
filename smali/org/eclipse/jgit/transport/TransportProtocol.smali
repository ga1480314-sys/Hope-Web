###### Class org.eclipse.jgit.transport.TransportProtocol (org.eclipse.jgit.transport.TransportProtocol)
.class public abstract Lorg/eclipse/jgit/transport/TransportProtocol;
.super Ljava/lang/Object;
.source "TransportProtocol.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;
    }
.end annotation


# static fields
.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$transport$TransportProtocol$URIishField:[I


# direct methods
.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$transport$TransportProtocol$URIishField()[I
    .registers 3

    .line 58
    sget-object v0, Lorg/eclipse/jgit/transport/TransportProtocol;->$SWITCH_TABLE$org$eclipse$jgit$transport$TransportProtocol$URIishField:[I

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-static {}, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;->values()[Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;->HOST:Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_15} :catch_15

    :catch_15
    :try_start_15
    sget-object v1, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;->PASS:Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_1e} :catch_1e

    :catch_1e
    :try_start_1e
    sget-object v1, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;->PATH:Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_27
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_27} :catch_27

    :catch_27
    :try_start_27
    sget-object v1, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;->PORT:Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_30
    .catch Ljava/lang/NoSuchFieldError; {:try_start_27 .. :try_end_30} :catch_30

    :catch_30
    :try_start_30
    sget-object v1, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;->USER:Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_39
    .catch Ljava/lang/NoSuchFieldError; {:try_start_30 .. :try_end_39} :catch_39

    :catch_39
    sput-object v0, Lorg/eclipse/jgit/transport/TransportProtocol;->$SWITCH_TABLE$org$eclipse$jgit$transport$TransportProtocol$URIishField:[I

    return-object v0
.end method

.method public constructor <init>()V
    .registers 1

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public canHandle(Lorg/eclipse/jgit/transport/URIish;)Z
    .registers 3

    const/4 v0, 0x0

    .line 135
    invoke-virtual {p0, p1, v0, v0}, Lorg/eclipse/jgit/transport/TransportProtocol;->canHandle(Lorg/eclipse/jgit/transport/URIish;Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public canHandle(Lorg/eclipse/jgit/transport/URIish;Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;)Z
    .registers 7

    .line 164
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/TransportProtocol;->getSchemes()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->isEmpty()Z

    move-result p2

    const/4 p3, 0x0

    if-nez p2, :cond_1a

    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/TransportProtocol;->getSchemes()Ljava/util/Set;

    move-result-object p2

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/URIish;->getScheme()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1a

    return p3

    .line 167
    :cond_1a
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/TransportProtocol;->getRequiredFields()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_22
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_84

    .line 199
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/TransportProtocol;->getRequiredFields()Ljava/util/Set;

    move-result-object p2

    invoke-static {p2}, Ljava/util/EnumSet;->copyOf(Ljava/util/Collection;)Ljava/util/EnumSet;

    move-result-object p2

    .line 200
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/TransportProtocol;->getOptionalFields()Ljava/util/Set;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 202
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/URIish;->getUser()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_47

    sget-object v0, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;->USER:Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_47

    return p3

    .line 204
    :cond_47
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/URIish;->getPass()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_56

    sget-object v0, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;->PASS:Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_56

    return p3

    .line 206
    :cond_56
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/URIish;->getHost()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_65

    sget-object v0, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;->HOST:Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_65

    return p3

    .line 208
    :cond_65
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/URIish;->getPort()I

    move-result v0

    if-lez v0, :cond_74

    sget-object v0, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;->PORT:Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_74

    return p3

    .line 210
    :cond_74
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/URIish;->getPath()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_83

    sget-object p1, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;->PATH:Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

    invoke-interface {p2, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_83

    return p3

    :cond_83
    return v1

    .line 167
    :cond_84
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

    .line 168
    invoke-static {}, Lorg/eclipse/jgit/transport/TransportProtocol;->$SWITCH_TABLE$org$eclipse$jgit$transport$TransportProtocol$URIishField()[I

    move-result-object v2

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;->ordinal()I

    move-result v0

    aget v0, v2, v0

    if-eq v0, v1, :cond_dd

    const/4 v1, 0x2

    if-eq v0, v1, :cond_cc

    const/4 v1, 0x3

    if-eq v0, v1, :cond_bb

    const/4 v1, 0x4

    if-eq v0, v1, :cond_b4

    const/4 v1, 0x5

    if-eq v0, v1, :cond_a3

    return p3

    .line 190
    :cond_a3
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/URIish;->getPath()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_b3

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/URIish;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_22

    :cond_b3
    return p3

    .line 185
    :cond_b4
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/URIish;->getPort()I

    move-result v0

    if-gtz v0, :cond_22

    return p3

    .line 180
    :cond_bb
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/URIish;->getHost()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_cb

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/URIish;->getHost()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_22

    :cond_cb
    return p3

    .line 175
    :cond_cc
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/URIish;->getPass()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_dc

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/URIish;->getPass()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_22

    :cond_dc
    return p3

    .line 170
    :cond_dd
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/URIish;->getUser()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_ed

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/URIish;->getUser()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_22

    :cond_ed
    return p3
.end method

.method public getDefaultPort()I
    .registers 2

    const/4 v0, -0x1

    return v0
.end method

.method public abstract getName()Ljava/lang/String;
.end method

.method public getOptionalFields()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;",
            ">;"
        }
    .end annotation

    .line 104
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public getRequiredFields()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;",
            ">;"
        }
    .end annotation

    .line 95
    sget-object v0, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;->PATH:Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

    invoke-static {v0}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public getSchemes()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 86
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public open(Lorg/eclipse/jgit/transport/URIish;)Lorg/eclipse/jgit/transport/Transport;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/NotSupportedException;,
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 258
    new-instance p1, Lorg/eclipse/jgit/errors/NotSupportedException;

    .line 259
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->transportNeedsRepository:Ljava/lang/String;

    .line 258
    invoke-direct {p1, v0}, Lorg/eclipse/jgit/errors/NotSupportedException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public abstract open(Lorg/eclipse/jgit/transport/URIish;Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;)Lorg/eclipse/jgit/transport/Transport;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/NotSupportedException;,
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation
.end method

###### Class org.eclipse.jgit.transport.TransportProtocol.URIishField (org.eclipse.jgit.transport.TransportProtocol$URIishField)
.class public final enum Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;
.super Ljava/lang/Enum;
.source "TransportProtocol.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/TransportProtocol;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "URIishField"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

.field public static final enum HOST:Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

.field public static final enum PASS:Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

.field public static final enum PATH:Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

.field public static final enum PORT:Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

.field public static final enum USER:Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;


# direct methods
.method static constructor <clinit>()V
    .registers 11

    .line 61
    new-instance v0, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

    const-string v1, "USER"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;-><init>(Ljava/lang/String;I)V

    .line 62
    sput-object v0, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;->USER:Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

    .line 63
    new-instance v1, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

    const-string v3, "PASS"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;-><init>(Ljava/lang/String;I)V

    .line 64
    sput-object v1, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;->PASS:Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

    .line 65
    new-instance v3, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

    const-string v5, "HOST"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;-><init>(Ljava/lang/String;I)V

    .line 66
    sput-object v3, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;->HOST:Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

    .line 67
    new-instance v5, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

    const-string v7, "PORT"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;-><init>(Ljava/lang/String;I)V

    .line 68
    sput-object v5, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;->PORT:Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

    .line 69
    new-instance v7, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

    const-string v9, "PATH"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;-><init>(Ljava/lang/String;I)V

    .line 70
    sput-object v7, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;->PATH:Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

    const/4 v9, 0x5

    new-array v9, v9, [Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

    aput-object v0, v9, v2

    aput-object v1, v9, v4

    aput-object v3, v9, v6

    aput-object v5, v9, v8

    aput-object v7, v9, v10

    .line 60
    sput-object v9, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;->ENUM$VALUES:[Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 60
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;->ENUM$VALUES:[Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
