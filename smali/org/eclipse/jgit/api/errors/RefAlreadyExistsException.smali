###### Class org.eclipse.jgit.api.errors.RefAlreadyExistsException (org.eclipse.jgit.api.errors.RefAlreadyExistsException)
.class public Lorg/eclipse/jgit/api/errors/RefAlreadyExistsException;
.super Lorg/eclipse/jgit/api/errors/GitAPIException;
.source "RefAlreadyExistsException.java"


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private final updateResult:Lorg/eclipse/jgit/lib/RefUpdate$Result;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 3

    const/4 v0, 0x0

    .line 31
    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/api/errors/RefAlreadyExistsException;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/lib/RefUpdate$Result;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lorg/eclipse/jgit/lib/RefUpdate$Result;)V
    .registers 3
    .param p2    # Lorg/eclipse/jgit/lib/RefUpdate$Result;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param

    .line 45
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/errors/GitAPIException;-><init>(Ljava/lang/String;)V

    .line 46
    iput-object p2, p0, Lorg/eclipse/jgit/api/errors/RefAlreadyExistsException;->updateResult:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    return-void
.end method


# virtual methods
.method public getUpdateResult()Lorg/eclipse/jgit/lib/RefUpdate$Result;
    .registers 2
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 59
    iget-object v0, p0, Lorg/eclipse/jgit/api/errors/RefAlreadyExistsException;->updateResult:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    return-object v0
.end method
