###### Class org.eclipse.jgit.transport.PreReceiveHook (org.eclipse.jgit.transport.PreReceiveHook)
.class public interface abstract Lorg/eclipse/jgit/transport/PreReceiveHook;
.super Ljava/lang/Object;
.source "PreReceiveHook.java"


# static fields
.field public static final NULL:Lorg/eclipse/jgit/transport/PreReceiveHook;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 49
    new-instance v0, Lorg/eclipse/jgit/transport/PreReceiveHook$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/eclipse/jgit/transport/PreReceiveHook$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/transport/PreReceiveHook;->NULL:Lorg/eclipse/jgit/transport/PreReceiveHook;

    return-void
.end method

.method public static synthetic lambda$0(Lorg/eclipse/jgit/transport/ReceivePack;Ljava/util/Collection;)V
    .registers 2

    return-void
.end method


# virtual methods
.method public abstract onPreReceive(Lorg/eclipse/jgit/transport/ReceivePack;Ljava/util/Collection;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/transport/ReceivePack;",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/transport/ReceiveCommand;",
            ">;)V"
        }
    .end annotation
.end method

###### Class org.eclipse.jgit.transport.PreReceiveHook$$ExternalSyntheticLambda0 (org.eclipse.jgit.transport.PreReceiveHook$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/transport/PreReceiveHook$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/eclipse/jgit/transport/PreReceiveHook;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onPreReceive(Lorg/eclipse/jgit/transport/ReceivePack;Ljava/util/Collection;)V
    .registers 3

    invoke-static {p1, p2}, Lorg/eclipse/jgit/transport/PreReceiveHook;->lambda$0(Lorg/eclipse/jgit/transport/ReceivePack;Ljava/util/Collection;)V

    return-void
.end method
