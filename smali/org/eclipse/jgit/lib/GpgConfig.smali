###### Class org.eclipse.jgit.lib.GpgConfig (org.eclipse.jgit.lib.GpgConfig)
.class public Lorg/eclipse/jgit/lib/GpgConfig;
.super Ljava/lang/Object;
.source "GpgConfig.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/lib/GpgConfig$GpgFormat;
    }
.end annotation


# instance fields
.field private final forceAnnotated:Z

.field private final keyFormat:Lorg/eclipse/jgit/lib/GpgConfig$GpgFormat;

.field private final program:Ljava/lang/String;

.field private final signAllTags:Z

.field private final signCommits:Z

.field private final signingKey:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lorg/eclipse/jgit/lib/GpgConfig$GpgFormat;Ljava/lang/String;)V
    .registers 4

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    iput-object p2, p0, Lorg/eclipse/jgit/lib/GpgConfig;->keyFormat:Lorg/eclipse/jgit/lib/GpgConfig$GpgFormat;

    .line 72
    iput-object p1, p0, Lorg/eclipse/jgit/lib/GpgConfig;->signingKey:Ljava/lang/String;

    .line 73
    iput-object p3, p0, Lorg/eclipse/jgit/lib/GpgConfig;->program:Ljava/lang/String;

    const/4 p1, 0x1

    .line 74
    iput-boolean p1, p0, Lorg/eclipse/jgit/lib/GpgConfig;->signCommits:Z

    const/4 p1, 0x0

    .line 75
    iput-boolean p1, p0, Lorg/eclipse/jgit/lib/GpgConfig;->signAllTags:Z

    .line 76
    iput-boolean p1, p0, Lorg/eclipse/jgit/lib/GpgConfig;->forceAnnotated:Z

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/Config;)V
    .registers 8

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 86
    invoke-static {}, Lorg/eclipse/jgit/lib/GpgConfig$GpgFormat;->values()[Lorg/eclipse/jgit/lib/GpgConfig$GpgFormat;

    move-result-object v1

    const-string v2, "gpg"

    const/4 v3, 0x0

    const-string v4, "format"

    .line 88
    sget-object v5, Lorg/eclipse/jgit/lib/GpgConfig$GpgFormat;->OPENPGP:Lorg/eclipse/jgit/lib/GpgConfig$GpgFormat;

    move-object v0, p1

    .line 86
    invoke-virtual/range {v0 .. v5}, Lorg/eclipse/jgit/lib/Config;->getEnum([Ljava/lang/Enum;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Enum;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/lib/GpgConfig$GpgFormat;

    iput-object v0, p0, Lorg/eclipse/jgit/lib/GpgConfig;->keyFormat:Lorg/eclipse/jgit/lib/GpgConfig$GpgFormat;

    const-string v1, "signingKey"

    const-string v2, "user"

    .line 89
    invoke-virtual {p1, v2, v3, v1}, Lorg/eclipse/jgit/lib/Config;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lorg/eclipse/jgit/lib/GpgConfig;->signingKey:Ljava/lang/String;

    .line 93
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/GpgConfig$GpgFormat;->toConfigValue()Ljava/lang/String;

    move-result-object v0

    const-string v1, "gpg"

    const-string v2, "program"

    .line 92
    invoke-virtual {p1, v1, v0, v2}, Lorg/eclipse/jgit/lib/Config;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_33

    .line 95
    invoke-virtual {p1, v1, v3, v2}, Lorg/eclipse/jgit/lib/Config;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 98
    :cond_33
    iput-object v0, p0, Lorg/eclipse/jgit/lib/GpgConfig;->program:Ljava/lang/String;

    const-string v0, "commit"

    const-string v1, "gpgSign"

    const/4 v2, 0x0

    .line 99
    invoke-virtual {p1, v0, v1, v2}, Lorg/eclipse/jgit/lib/Config;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lorg/eclipse/jgit/lib/GpgConfig;->signCommits:Z

    const-string v0, "tag"

    .line 101
    invoke-virtual {p1, v0, v1, v2}, Lorg/eclipse/jgit/lib/Config;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lorg/eclipse/jgit/lib/GpgConfig;->signAllTags:Z

    const-string v1, "forceSignAnnotated"

    .line 103
    invoke-virtual {p1, v0, v1, v2}, Lorg/eclipse/jgit/lib/Config;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lorg/eclipse/jgit/lib/GpgConfig;->forceAnnotated:Z

    return-void
.end method


# virtual methods
.method public getKeyFormat()Lorg/eclipse/jgit/lib/GpgConfig$GpgFormat;
    .registers 2

    .line 113
    iget-object v0, p0, Lorg/eclipse/jgit/lib/GpgConfig;->keyFormat:Lorg/eclipse/jgit/lib/GpgConfig$GpgFormat;

    return-object v0
.end method

.method public getProgram()Ljava/lang/String;
    .registers 2

    .line 125
    iget-object v0, p0, Lorg/eclipse/jgit/lib/GpgConfig;->program:Ljava/lang/String;

    return-object v0
.end method

.method public getSigningKey()Ljava/lang/String;
    .registers 2

    .line 134
    iget-object v0, p0, Lorg/eclipse/jgit/lib/GpgConfig;->signingKey:Ljava/lang/String;

    return-object v0
.end method

.method public isSignAllTags()Z
    .registers 2

    .line 154
    iget-boolean v0, p0, Lorg/eclipse/jgit/lib/GpgConfig;->signAllTags:Z

    return v0
.end method

.method public isSignAnnotated()Z
    .registers 2

    .line 166
    iget-boolean v0, p0, Lorg/eclipse/jgit/lib/GpgConfig;->forceAnnotated:Z

    return v0
.end method

.method public isSignCommits()Z
    .registers 2

    .line 143
    iget-boolean v0, p0, Lorg/eclipse/jgit/lib/GpgConfig;->signCommits:Z

    return v0
.end method

###### Class org.eclipse.jgit.lib.GpgConfig.GpgFormat (org.eclipse.jgit.lib.GpgConfig$GpgFormat)
.class public final enum Lorg/eclipse/jgit/lib/GpgConfig$GpgFormat;
.super Ljava/lang/Enum;
.source "GpgConfig.java"

# interfaces
.implements Lorg/eclipse/jgit/lib/Config$ConfigEnum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/GpgConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "GpgFormat"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/lib/GpgConfig$GpgFormat;",
        ">;",
        "Lorg/eclipse/jgit/lib/Config$ConfigEnum;"
    }
.end annotation


# static fields
.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/lib/GpgConfig$GpgFormat;

.field public static final enum OPENPGP:Lorg/eclipse/jgit/lib/GpgConfig$GpgFormat;

.field public static final enum X509:Lorg/eclipse/jgit/lib/GpgConfig$GpgFormat;


# instance fields
.field private final configValue:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 6

    .line 24
    new-instance v0, Lorg/eclipse/jgit/lib/GpgConfig$GpgFormat;

    const-string v1, "openpgp"

    const-string v2, "OPENPGP"

    const/4 v3, 0x0

    .line 25
    invoke-direct {v0, v2, v3, v1}, Lorg/eclipse/jgit/lib/GpgConfig$GpgFormat;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lorg/eclipse/jgit/lib/GpgConfig$GpgFormat;->OPENPGP:Lorg/eclipse/jgit/lib/GpgConfig$GpgFormat;

    .line 27
    new-instance v1, Lorg/eclipse/jgit/lib/GpgConfig$GpgFormat;

    const-string v2, "x509"

    const-string v4, "X509"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v2}, Lorg/eclipse/jgit/lib/GpgConfig$GpgFormat;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v1, Lorg/eclipse/jgit/lib/GpgConfig$GpgFormat;->X509:Lorg/eclipse/jgit/lib/GpgConfig$GpgFormat;

    const/4 v2, 0x2

    new-array v2, v2, [Lorg/eclipse/jgit/lib/GpgConfig$GpgFormat;

    aput-object v0, v2, v3

    aput-object v1, v2, v5

    .line 22
    sput-object v2, Lorg/eclipse/jgit/lib/GpgConfig$GpgFormat;->ENUM$VALUES:[Lorg/eclipse/jgit/lib/GpgConfig$GpgFormat;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .registers 4

    .line 31
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 32
    iput-object p3, p0, Lorg/eclipse/jgit/lib/GpgConfig$GpgFormat;->configValue:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/lib/GpgConfig$GpgFormat;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/lib/GpgConfig$GpgFormat;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/lib/GpgConfig$GpgFormat;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/lib/GpgConfig$GpgFormat;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/lib/GpgConfig$GpgFormat;->ENUM$VALUES:[Lorg/eclipse/jgit/lib/GpgConfig$GpgFormat;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/lib/GpgConfig$GpgFormat;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method


# virtual methods
.method public matchConfigValue(Ljava/lang/String;)Z
    .registers 3

    .line 37
    iget-object v0, p0, Lorg/eclipse/jgit/lib/GpgConfig$GpgFormat;->configValue:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public toConfigValue()Ljava/lang/String;
    .registers 2

    .line 42
    iget-object v0, p0, Lorg/eclipse/jgit/lib/GpgConfig$GpgFormat;->configValue:Ljava/lang/String;

    return-object v0
.end method
