###### Class org.eclipse.jgit.transport.InternalHttpServerGlue (org.eclipse.jgit.transport.InternalHttpServerGlue)
.class public Lorg/eclipse/jgit/transport/InternalHttpServerGlue;
.super Ljava/lang/Object;
.source "InternalHttpServerGlue.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static setPeerUserAgent(Lorg/eclipse/jgit/transport/ReceivePack;Ljava/lang/String;)V
    .registers 2

    .line 42
    iput-object p1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->userAgent:Ljava/lang/String;

    return-void
.end method

.method public static setPeerUserAgent(Lorg/eclipse/jgit/transport/UploadPack;Ljava/lang/String;)V
    .registers 2

    .line 30
    iput-object p1, p0, Lorg/eclipse/jgit/transport/UploadPack;->userAgent:Ljava/lang/String;

    return-void
.end method
