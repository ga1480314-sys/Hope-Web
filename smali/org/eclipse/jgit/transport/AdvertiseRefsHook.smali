###### Class org.eclipse.jgit.transport.AdvertiseRefsHook (org.eclipse.jgit.transport.AdvertiseRefsHook)
.class public interface abstract Lorg/eclipse/jgit/transport/AdvertiseRefsHook;
.super Ljava/lang/Object;
.source "AdvertiseRefsHook.java"


# static fields
.field public static final DEFAULT:Lorg/eclipse/jgit/transport/AdvertiseRefsHook;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 58
    new-instance v0, Lorg/eclipse/jgit/transport/AdvertiseRefsHook$1;

    invoke-direct {v0}, Lorg/eclipse/jgit/transport/AdvertiseRefsHook$1;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/transport/AdvertiseRefsHook;->DEFAULT:Lorg/eclipse/jgit/transport/AdvertiseRefsHook;

    return-void
.end method


# virtual methods
.method public abstract advertiseRefs(Lorg/eclipse/jgit/transport/ReceivePack;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/transport/ServiceMayNotContinueException;
        }
    .end annotation
.end method

.method public abstract advertiseRefs(Lorg/eclipse/jgit/transport/UploadPack;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/transport/ServiceMayNotContinueException;
        }
    .end annotation
.end method

###### Class org.eclipse.jgit.transport.AdvertiseRefsHook.AnonymousClass1 (org.eclipse.jgit.transport.AdvertiseRefsHook$1)
.class Lorg/eclipse/jgit/transport/AdvertiseRefsHook$1;
.super Ljava/lang/Object;
.source "AdvertiseRefsHook.java"

# interfaces
.implements Lorg/eclipse/jgit/transport/AdvertiseRefsHook;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/AdvertiseRefsHook;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public advertiseRefs(Lorg/eclipse/jgit/transport/ReceivePack;)V
    .registers 2

    return-void
.end method

.method public advertiseRefs(Lorg/eclipse/jgit/transport/UploadPack;)V
    .registers 2

    return-void
.end method
