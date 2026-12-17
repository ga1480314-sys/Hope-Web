###### Class org.eclipse.jgit.transport.SignedPushConfig (org.eclipse.jgit.transport.SignedPushConfig)
.class public Lorg/eclipse/jgit/transport/SignedPushConfig;
.super Ljava/lang/Object;
.source "SignedPushConfig.java"


# static fields
.field public static final KEY:Lorg/eclipse/jgit/lib/Config$SectionParser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/lib/Config$SectionParser<",
            "Lorg/eclipse/jgit/transport/SignedPushConfig;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private certNonceSeed:Ljava/lang/String;

.field private certNonceSlopLimit:I

.field private nonceGenerator:Lorg/eclipse/jgit/transport/NonceGenerator;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 24
    new-instance v0, Lorg/eclipse/jgit/transport/SignedPushConfig$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/eclipse/jgit/transport/SignedPushConfig$$ExternalSyntheticLambda0;-><init>()V

    .line 23
    sput-object v0, Lorg/eclipse/jgit/transport/SignedPushConfig;->KEY:Lorg/eclipse/jgit/lib/Config$SectionParser;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method constructor <init>(Lorg/eclipse/jgit/lib/Config;)V
    .registers 5

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    const-string v1, "certnonceseed"

    const-string v2, "receive"

    .line 37
    invoke-virtual {p1, v2, v0, v1}, Lorg/eclipse/jgit/lib/Config;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/transport/SignedPushConfig;->setCertNonceSeed(Ljava/lang/String;)V

    const-string v0, "certnonceslop"

    const/4 v1, 0x0

    .line 38
    invoke-virtual {p1, v2, v0, v1}, Lorg/eclipse/jgit/lib/Config;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lorg/eclipse/jgit/transport/SignedPushConfig;->certNonceSlopLimit:I

    return-void
.end method


# virtual methods
.method public getCertNonceSeed()Ljava/lang/String;
    .registers 2

    .line 63
    iget-object v0, p0, Lorg/eclipse/jgit/transport/SignedPushConfig;->certNonceSeed:Ljava/lang/String;

    return-object v0
.end method

.method public getCertNonceSlopLimit()I
    .registers 2

    .line 84
    iget v0, p0, Lorg/eclipse/jgit/transport/SignedPushConfig;->certNonceSlopLimit:I

    return v0
.end method

.method public getNonceGenerator()Lorg/eclipse/jgit/transport/NonceGenerator;
    .registers 3

    .line 115
    iget-object v0, p0, Lorg/eclipse/jgit/transport/SignedPushConfig;->nonceGenerator:Lorg/eclipse/jgit/transport/NonceGenerator;

    if-eqz v0, :cond_5

    return-object v0

    .line 117
    :cond_5
    iget-object v0, p0, Lorg/eclipse/jgit/transport/SignedPushConfig;->certNonceSeed:Ljava/lang/String;

    if-eqz v0, :cond_11

    .line 118
    new-instance v0, Lorg/eclipse/jgit/transport/HMACSHA1NonceGenerator;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/SignedPushConfig;->certNonceSeed:Ljava/lang/String;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/transport/HMACSHA1NonceGenerator;-><init>(Ljava/lang/String;)V

    return-object v0

    :cond_11
    const/4 v0, 0x0

    return-object v0
.end method

.method public setCertNonceSeed(Ljava/lang/String;)V
    .registers 2

    .line 54
    iput-object p1, p0, Lorg/eclipse/jgit/transport/SignedPushConfig;->certNonceSeed:Ljava/lang/String;

    return-void
.end method

.method public setCertNonceSlopLimit(I)V
    .registers 2

    .line 75
    iput p1, p0, Lorg/eclipse/jgit/transport/SignedPushConfig;->certNonceSlopLimit:I

    return-void
.end method

.method public setNonceGenerator(Lorg/eclipse/jgit/transport/NonceGenerator;)V
    .registers 2

    .line 100
    iput-object p1, p0, Lorg/eclipse/jgit/transport/SignedPushConfig;->nonceGenerator:Lorg/eclipse/jgit/transport/NonceGenerator;

    return-void
.end method

###### Class org.eclipse.jgit.transport.SignedPushConfig$$ExternalSyntheticLambda0 (org.eclipse.jgit.transport.SignedPushConfig$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/transport/SignedPushConfig$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/eclipse/jgit/lib/Config$SectionParser;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final parse(Lorg/eclipse/jgit/lib/Config;)Ljava/lang/Object;
    .registers 3

    new-instance v0, Lorg/eclipse/jgit/transport/SignedPushConfig;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/transport/SignedPushConfig;-><init>(Lorg/eclipse/jgit/lib/Config;)V

    return-object v0
.end method
