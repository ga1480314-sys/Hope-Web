###### Class org.eclipse.jgit.fnmatch.AbstractHead (org.eclipse.jgit.fnmatch.AbstractHead)
.class abstract Lorg/eclipse/jgit/fnmatch/AbstractHead;
.super Ljava/lang/Object;
.source "AbstractHead.java"

# interfaces
.implements Lorg/eclipse/jgit/fnmatch/Head;


# instance fields
.field private newHeads:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/fnmatch/Head;",
            ">;"
        }
    .end annotation
.end field

.field private final star:Z


# direct methods
.method constructor <init>(Z)V
    .registers 3

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 18
    iput-object v0, p0, Lorg/eclipse/jgit/fnmatch/AbstractHead;->newHeads:Ljava/util/List;

    .line 32
    iput-boolean p1, p0, Lorg/eclipse/jgit/fnmatch/AbstractHead;->star:Z

    return-void
.end method


# virtual methods
.method public getNextHeads(C)Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(C)",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/fnmatch/Head;",
            ">;"
        }
    .end annotation

    .line 51
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/fnmatch/AbstractHead;->matches(C)Z

    move-result p1

    if-eqz p1, :cond_9

    .line 52
    iget-object p1, p0, Lorg/eclipse/jgit/fnmatch/AbstractHead;->newHeads:Ljava/util/List;

    return-object p1

    .line 54
    :cond_9
    sget-object p1, Lorg/eclipse/jgit/fnmatch/FileNameMatcher;->EMPTY_HEAD_LIST:Ljava/util/List;

    return-object p1
.end method

.method isStar()Z
    .registers 2

    .line 58
    iget-boolean v0, p0, Lorg/eclipse/jgit/fnmatch/AbstractHead;->star:Z

    return v0
.end method

.method protected abstract matches(C)Z
.end method

.method public final setNewHeads(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/fnmatch/Head;",
            ">;)V"
        }
    .end annotation

    .line 43
    iget-object v0, p0, Lorg/eclipse/jgit/fnmatch/AbstractHead;->newHeads:Ljava/util/List;

    if-nez v0, :cond_7

    .line 45
    iput-object p1, p0, Lorg/eclipse/jgit/fnmatch/AbstractHead;->newHeads:Ljava/util/List;

    return-void

    .line 44
    :cond_7
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->propertyIsAlreadyNonNull:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
