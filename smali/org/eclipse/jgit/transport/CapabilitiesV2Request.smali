###### Class org.eclipse.jgit.transport.CapabilitiesV2Request (org.eclipse.jgit.transport.CapabilitiesV2Request)
.class public final Lorg/eclipse/jgit/transport/CapabilitiesV2Request;
.super Ljava/lang/Object;
.source "CapabilitiesV2Request.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/transport/CapabilitiesV2Request$Builder;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/eclipse/jgit/transport/CapabilitiesV2Request;)V
    .registers 2

    .line 21
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/CapabilitiesV2Request;-><init>()V

    return-void
.end method

.method public static builder()Lorg/eclipse/jgit/transport/CapabilitiesV2Request$Builder;
    .registers 2

    .line 26
    new-instance v0, Lorg/eclipse/jgit/transport/CapabilitiesV2Request$Builder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/transport/CapabilitiesV2Request$Builder;-><init>(Lorg/eclipse/jgit/transport/CapabilitiesV2Request$Builder;)V

    return-object v0
.end method

###### Class org.eclipse.jgit.transport.CapabilitiesV2Request.Builder (org.eclipse.jgit.transport.CapabilitiesV2Request$Builder)
.class public final Lorg/eclipse/jgit/transport/CapabilitiesV2Request$Builder;
.super Ljava/lang/Object;
.source "CapabilitiesV2Request.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/CapabilitiesV2Request;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/eclipse/jgit/transport/CapabilitiesV2Request$Builder;)V
    .registers 2

    .line 31
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/CapabilitiesV2Request$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public build()Lorg/eclipse/jgit/transport/CapabilitiesV2Request;
    .registers 3

    .line 36
    new-instance v0, Lorg/eclipse/jgit/transport/CapabilitiesV2Request;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/transport/CapabilitiesV2Request;-><init>(Lorg/eclipse/jgit/transport/CapabilitiesV2Request;)V

    return-object v0
.end method
