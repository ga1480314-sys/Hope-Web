###### Class org.eclipse.jgit.transport.ProtocolV2Hook (org.eclipse.jgit.transport.ProtocolV2Hook)
.class public interface abstract Lorg/eclipse/jgit/transport/ProtocolV2Hook;
.super Ljava/lang/Object;
.source "ProtocolV2Hook.java"


# static fields
.field public static final DEFAULT:Lorg/eclipse/jgit/transport/ProtocolV2Hook;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 22
    new-instance v0, Lorg/eclipse/jgit/transport/ProtocolV2Hook$1;

    invoke-direct {v0}, Lorg/eclipse/jgit/transport/ProtocolV2Hook$1;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/transport/ProtocolV2Hook;->DEFAULT:Lorg/eclipse/jgit/transport/ProtocolV2Hook;

    return-void
.end method


# virtual methods
.method public onCapabilities(Lorg/eclipse/jgit/transport/CapabilitiesV2Request;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/transport/ServiceMayNotContinueException;
        }
    .end annotation

    return-void
.end method

.method public onFetch(Lorg/eclipse/jgit/transport/FetchV2Request;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/transport/ServiceMayNotContinueException;
        }
    .end annotation

    return-void
.end method

.method public onLsRefs(Lorg/eclipse/jgit/transport/LsRefsV2Request;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/transport/ServiceMayNotContinueException;
        }
    .end annotation

    return-void
.end method

.method public onObjectInfo(Lorg/eclipse/jgit/transport/ObjectInfoRequest;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/transport/ServiceMayNotContinueException;
        }
    .end annotation

    return-void
.end method

###### Class org.eclipse.jgit.transport.ProtocolV2Hook.AnonymousClass1 (org.eclipse.jgit.transport.ProtocolV2Hook$1)
.class Lorg/eclipse/jgit/transport/ProtocolV2Hook$1;
.super Ljava/lang/Object;
.source "ProtocolV2Hook.java"

# interfaces
.implements Lorg/eclipse/jgit/transport/ProtocolV2Hook;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/ProtocolV2Hook;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
