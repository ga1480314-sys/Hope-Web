###### Class org.eclipse.jgit.lib.GpgSignatureVerifier (org.eclipse.jgit.lib.GpgSignatureVerifier)
.class public interface abstract Lorg/eclipse/jgit/lib/GpgSignatureVerifier;
.super Ljava/lang/Object;
.source "GpgSignatureVerifier.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/lib/GpgSignatureVerifier$SignatureVerification;,
        Lorg/eclipse/jgit/lib/GpgSignatureVerifier$TrustLevel;
    }
.end annotation


# virtual methods
.method public abstract clear()V
.end method

.method public abstract getName()Ljava/lang/String;
.end method

.method public abstract verify([B[B)Lorg/eclipse/jgit/lib/GpgSignatureVerifier$SignatureVerification;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract verifySignature(Lorg/eclipse/jgit/revwalk/RevObject;Lorg/eclipse/jgit/lib/GpgConfig;)Lorg/eclipse/jgit/lib/GpgSignatureVerifier$SignatureVerification;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation
.end method

###### Class org.eclipse.jgit.lib.GpgSignatureVerifier.SignatureVerification (org.eclipse.jgit.lib.GpgSignatureVerifier$SignatureVerification)
.class public interface abstract Lorg/eclipse/jgit/lib/GpgSignatureVerifier$SignatureVerification;
.super Ljava/lang/Object;
.source "GpgSignatureVerifier.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/GpgSignatureVerifier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "SignatureVerification"
.end annotation


# virtual methods
.method public abstract getCreationDate()Ljava/util/Date;
.end method

.method public abstract getKeyFingerprint()Ljava/lang/String;
.end method

.method public abstract getKeyUser()Ljava/lang/String;
.end method

.method public abstract getMessage()Ljava/lang/String;
.end method

.method public abstract getSigner()Ljava/lang/String;
.end method

.method public abstract getTrustLevel()Lorg/eclipse/jgit/lib/GpgSignatureVerifier$TrustLevel;
.end method

.method public abstract getVerified()Z
.end method

.method public abstract isExpired()Z
.end method

###### Class org.eclipse.jgit.lib.GpgSignatureVerifier.TrustLevel (org.eclipse.jgit.lib.GpgSignatureVerifier$TrustLevel)
.class public final enum Lorg/eclipse/jgit/lib/GpgSignatureVerifier$TrustLevel;
.super Ljava/lang/Enum;
.source "GpgSignatureVerifier.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/GpgSignatureVerifier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "TrustLevel"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/lib/GpgSignatureVerifier$TrustLevel;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/lib/GpgSignatureVerifier$TrustLevel;

.field public static final enum FULL:Lorg/eclipse/jgit/lib/GpgSignatureVerifier$TrustLevel;

.field public static final enum MARGINAL:Lorg/eclipse/jgit/lib/GpgSignatureVerifier$TrustLevel;

.field public static final enum NEVER:Lorg/eclipse/jgit/lib/GpgSignatureVerifier$TrustLevel;

.field public static final enum ULTIMATE:Lorg/eclipse/jgit/lib/GpgSignatureVerifier$TrustLevel;

.field public static final enum UNKNOWN:Lorg/eclipse/jgit/lib/GpgSignatureVerifier$TrustLevel;


# direct methods
.method static constructor <clinit>()V
    .registers 11

    .line 156
    new-instance v0, Lorg/eclipse/jgit/lib/GpgSignatureVerifier$TrustLevel;

    const-string v1, "UNKNOWN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/lib/GpgSignatureVerifier$TrustLevel;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/eclipse/jgit/lib/GpgSignatureVerifier$TrustLevel;->UNKNOWN:Lorg/eclipse/jgit/lib/GpgSignatureVerifier$TrustLevel;

    new-instance v1, Lorg/eclipse/jgit/lib/GpgSignatureVerifier$TrustLevel;

    const-string v3, "NEVER"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/lib/GpgSignatureVerifier$TrustLevel;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lorg/eclipse/jgit/lib/GpgSignatureVerifier$TrustLevel;->NEVER:Lorg/eclipse/jgit/lib/GpgSignatureVerifier$TrustLevel;

    new-instance v3, Lorg/eclipse/jgit/lib/GpgSignatureVerifier$TrustLevel;

    const-string v5, "MARGINAL"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/eclipse/jgit/lib/GpgSignatureVerifier$TrustLevel;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lorg/eclipse/jgit/lib/GpgSignatureVerifier$TrustLevel;->MARGINAL:Lorg/eclipse/jgit/lib/GpgSignatureVerifier$TrustLevel;

    new-instance v5, Lorg/eclipse/jgit/lib/GpgSignatureVerifier$TrustLevel;

    const-string v7, "FULL"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lorg/eclipse/jgit/lib/GpgSignatureVerifier$TrustLevel;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lorg/eclipse/jgit/lib/GpgSignatureVerifier$TrustLevel;->FULL:Lorg/eclipse/jgit/lib/GpgSignatureVerifier$TrustLevel;

    new-instance v7, Lorg/eclipse/jgit/lib/GpgSignatureVerifier$TrustLevel;

    const-string v9, "ULTIMATE"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lorg/eclipse/jgit/lib/GpgSignatureVerifier$TrustLevel;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lorg/eclipse/jgit/lib/GpgSignatureVerifier$TrustLevel;->ULTIMATE:Lorg/eclipse/jgit/lib/GpgSignatureVerifier$TrustLevel;

    const/4 v9, 0x5

    new-array v9, v9, [Lorg/eclipse/jgit/lib/GpgSignatureVerifier$TrustLevel;

    aput-object v0, v9, v2

    aput-object v1, v9, v4

    aput-object v3, v9, v6

    aput-object v5, v9, v8

    aput-object v7, v9, v10

    .line 155
    sput-object v9, Lorg/eclipse/jgit/lib/GpgSignatureVerifier$TrustLevel;->ENUM$VALUES:[Lorg/eclipse/jgit/lib/GpgSignatureVerifier$TrustLevel;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 155
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/lib/GpgSignatureVerifier$TrustLevel;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/lib/GpgSignatureVerifier$TrustLevel;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/lib/GpgSignatureVerifier$TrustLevel;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/lib/GpgSignatureVerifier$TrustLevel;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/lib/GpgSignatureVerifier$TrustLevel;->ENUM$VALUES:[Lorg/eclipse/jgit/lib/GpgSignatureVerifier$TrustLevel;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/lib/GpgSignatureVerifier$TrustLevel;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
