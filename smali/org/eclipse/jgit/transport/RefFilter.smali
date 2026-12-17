###### Class org.eclipse.jgit.transport.RefFilter (org.eclipse.jgit.transport.RefFilter)
.class public interface abstract Lorg/eclipse/jgit/transport/RefFilter;
.super Ljava/lang/Object;
.source "RefFilter.java"


# static fields
.field public static final DEFAULT:Lorg/eclipse/jgit/transport/RefFilter;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 31
    new-instance v0, Lorg/eclipse/jgit/transport/RefFilter$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/eclipse/jgit/transport/RefFilter$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/transport/RefFilter;->DEFAULT:Lorg/eclipse/jgit/transport/RefFilter;

    return-void
.end method

.method public static synthetic lambda$0(Ljava/util/Map;)Ljava/util/Map;
    .registers 1

    return-object p0
.end method


# virtual methods
.method public abstract filter(Ljava/util/Map;)Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation
.end method

###### Class org.eclipse.jgit.transport.RefFilter$$ExternalSyntheticLambda0 (org.eclipse.jgit.transport.RefFilter$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/transport/RefFilter$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/eclipse/jgit/transport/RefFilter;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final filter(Ljava/util/Map;)Ljava/util/Map;
    .registers 2

    invoke-static {p1}, Lorg/eclipse/jgit/transport/RefFilter;->lambda$0(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p1

    return-object p1
.end method
