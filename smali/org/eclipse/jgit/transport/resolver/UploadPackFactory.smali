###### Class org.eclipse.jgit.transport.resolver.UploadPackFactory (org.eclipse.jgit.transport.resolver.UploadPackFactory)
.class public interface abstract Lorg/eclipse/jgit/transport/resolver/UploadPackFactory;
.super Ljava/lang/Object;
.source "UploadPackFactory.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<C:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field public static final DISABLED:Lorg/eclipse/jgit/transport/resolver/UploadPackFactory;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/transport/resolver/UploadPackFactory<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 27
    new-instance v0, Lorg/eclipse/jgit/transport/resolver/UploadPackFactory$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/eclipse/jgit/transport/resolver/UploadPackFactory$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/transport/resolver/UploadPackFactory;->DISABLED:Lorg/eclipse/jgit/transport/resolver/UploadPackFactory;

    return-void
.end method

.method public static synthetic lambda$0(Ljava/lang/Object;Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/transport/UploadPack;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/transport/resolver/ServiceNotEnabledException;,
            Lorg/eclipse/jgit/transport/resolver/ServiceNotAuthorizedException;
        }
    .end annotation

    .line 28
    new-instance p0, Lorg/eclipse/jgit/transport/resolver/ServiceNotEnabledException;

    invoke-direct {p0}, Lorg/eclipse/jgit/transport/resolver/ServiceNotEnabledException;-><init>()V

    throw p0
.end method


# virtual methods
.method public abstract create(Ljava/lang/Object;Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/transport/UploadPack;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TC;",
            "Lorg/eclipse/jgit/lib/Repository;",
            ")",
            "Lorg/eclipse/jgit/transport/UploadPack;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/transport/resolver/ServiceNotEnabledException;,
            Lorg/eclipse/jgit/transport/resolver/ServiceNotAuthorizedException;
        }
    .end annotation
.end method

###### Class org.eclipse.jgit.transport.resolver.UploadPackFactory$$ExternalSyntheticLambda0 (org.eclipse.jgit.transport.resolver.UploadPackFactory$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/transport/resolver/UploadPackFactory$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/eclipse/jgit/transport/resolver/UploadPackFactory;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/transport/UploadPack;
    .registers 3

    invoke-static {p1, p2}, Lorg/eclipse/jgit/transport/resolver/UploadPackFactory;->lambda$0(Ljava/lang/Object;Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/transport/UploadPack;

    move-result-object p1

    return-object p1
.end method
