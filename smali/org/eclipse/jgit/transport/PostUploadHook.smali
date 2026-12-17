###### Class org.eclipse.jgit.transport.PostUploadHook (org.eclipse.jgit.transport.PostUploadHook)
.class public interface abstract Lorg/eclipse/jgit/transport/PostUploadHook;
.super Ljava/lang/Object;
.source "PostUploadHook.java"


# static fields
.field public static final NULL:Lorg/eclipse/jgit/transport/PostUploadHook;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 60
    new-instance v0, Lorg/eclipse/jgit/transport/PostUploadHook$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/eclipse/jgit/transport/PostUploadHook$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/transport/PostUploadHook;->NULL:Lorg/eclipse/jgit/transport/PostUploadHook;

    return-void
.end method

.method public static synthetic lambda$0(Lorg/eclipse/jgit/storage/pack/PackStatistics;)V
    .registers 1

    return-void
.end method


# virtual methods
.method public abstract onPostUpload(Lorg/eclipse/jgit/storage/pack/PackStatistics;)V
.end method

###### Class org.eclipse.jgit.transport.PostUploadHook$$ExternalSyntheticLambda0 (org.eclipse.jgit.transport.PostUploadHook$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/transport/PostUploadHook$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/eclipse/jgit/transport/PostUploadHook;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onPostUpload(Lorg/eclipse/jgit/storage/pack/PackStatistics;)V
    .registers 2

    invoke-static {p1}, Lorg/eclipse/jgit/transport/PostUploadHook;->lambda$0(Lorg/eclipse/jgit/storage/pack/PackStatistics;)V

    return-void
.end method
