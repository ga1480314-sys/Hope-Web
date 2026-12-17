###### Class org.eclipse.jgit.transport.resolver.RepositoryResolver (org.eclipse.jgit.transport.resolver.RepositoryResolver)
.class public interface abstract Lorg/eclipse/jgit/transport/resolver/RepositoryResolver;
.super Ljava/lang/Object;
.source "RepositoryResolver.java"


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
.field public static final NONE:Lorg/eclipse/jgit/transport/resolver/RepositoryResolver;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/transport/resolver/RepositoryResolver<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 27
    new-instance v0, Lorg/eclipse/jgit/transport/resolver/RepositoryResolver$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/eclipse/jgit/transport/resolver/RepositoryResolver$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/transport/resolver/RepositoryResolver;->NONE:Lorg/eclipse/jgit/transport/resolver/RepositoryResolver;

    return-void
.end method

.method public static synthetic lambda$0(Ljava/lang/Object;Ljava/lang/String;)Lorg/eclipse/jgit/lib/Repository;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/RepositoryNotFoundException;,
            Lorg/eclipse/jgit/transport/resolver/ServiceNotAuthorizedException;,
            Lorg/eclipse/jgit/transport/resolver/ServiceNotEnabledException;,
            Lorg/eclipse/jgit/transport/ServiceMayNotContinueException;
        }
    .end annotation

    .line 28
    new-instance p0, Lorg/eclipse/jgit/errors/RepositoryNotFoundException;

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/errors/RepositoryNotFoundException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public abstract open(Ljava/lang/Object;Ljava/lang/String;)Lorg/eclipse/jgit/lib/Repository;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TC;",
            "Ljava/lang/String;",
            ")",
            "Lorg/eclipse/jgit/lib/Repository;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/RepositoryNotFoundException;,
            Lorg/eclipse/jgit/transport/resolver/ServiceNotAuthorizedException;,
            Lorg/eclipse/jgit/transport/resolver/ServiceNotEnabledException;,
            Lorg/eclipse/jgit/transport/ServiceMayNotContinueException;
        }
    .end annotation
.end method

###### Class org.eclipse.jgit.transport.resolver.RepositoryResolver$$ExternalSyntheticLambda0 (org.eclipse.jgit.transport.resolver.RepositoryResolver$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/transport/resolver/RepositoryResolver$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/eclipse/jgit/transport/resolver/RepositoryResolver;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final open(Ljava/lang/Object;Ljava/lang/String;)Lorg/eclipse/jgit/lib/Repository;
    .registers 3

    invoke-static {p1, p2}, Lorg/eclipse/jgit/transport/resolver/RepositoryResolver;->lambda$0(Ljava/lang/Object;Ljava/lang/String;)Lorg/eclipse/jgit/lib/Repository;

    move-result-object p1

    return-object p1
.end method
