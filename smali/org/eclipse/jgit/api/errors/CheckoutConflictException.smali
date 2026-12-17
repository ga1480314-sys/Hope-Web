###### Class org.eclipse.jgit.api.errors.CheckoutConflictException (org.eclipse.jgit.api.errors.CheckoutConflictException)
.class public Lorg/eclipse/jgit/api/errors/CheckoutConflictException;
.super Lorg/eclipse/jgit/api/errors/GitAPIException;
.source "CheckoutConflictException.java"


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private conflictingPaths:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 76
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/errors/GitAPIException;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 3

    .line 67
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/api/errors/GitAPIException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 80
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/errors/GitAPIException;-><init>(Ljava/lang/String;)V

    .line 81
    iput-object p2, p0, Lorg/eclipse/jgit/api/errors/CheckoutConflictException;->conflictingPaths:Ljava/util/List;

    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/util/List;Ljava/lang/Throwable;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/Throwable;",
            ")V"
        }
    .end annotation

    .line 71
    invoke-direct {p0, p1, p3}, Lorg/eclipse/jgit/api/errors/GitAPIException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 72
    iput-object p2, p0, Lorg/eclipse/jgit/api/errors/CheckoutConflictException;->conflictingPaths:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Ljava/util/List;Lorg/eclipse/jgit/errors/CheckoutConflictException;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lorg/eclipse/jgit/errors/CheckoutConflictException;",
            ")V"
        }
    .end annotation

    .line 62
    invoke-virtual {p2}, Lorg/eclipse/jgit/errors/CheckoutConflictException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p2}, Lorg/eclipse/jgit/api/errors/GitAPIException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 63
    iput-object p1, p0, Lorg/eclipse/jgit/api/errors/CheckoutConflictException;->conflictingPaths:Ljava/util/List;

    return-void
.end method


# virtual methods
.method addConflictingPath(Ljava/lang/String;)Lorg/eclipse/jgit/api/errors/CheckoutConflictException;
    .registers 3

    .line 100
    iget-object v0, p0, Lorg/eclipse/jgit/api/errors/CheckoutConflictException;->conflictingPaths:Ljava/util/List;

    if-nez v0, :cond_b

    .line 101
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/api/errors/CheckoutConflictException;->conflictingPaths:Ljava/util/List;

    .line 102
    :cond_b
    iget-object v0, p0, Lorg/eclipse/jgit/api/errors/CheckoutConflictException;->conflictingPaths:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getConflictingPaths()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 90
    iget-object v0, p0, Lorg/eclipse/jgit/api/errors/CheckoutConflictException;->conflictingPaths:Ljava/util/List;

    return-object v0
.end method
