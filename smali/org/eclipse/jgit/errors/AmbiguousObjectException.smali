###### Class org.eclipse.jgit.errors.AmbiguousObjectException (org.eclipse.jgit.errors.AmbiguousObjectException)
.class public Lorg/eclipse/jgit/errors/AmbiguousObjectException;
.super Ljava/io/IOException;
.source "AmbiguousObjectException.java"


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private final candidates:Ljava/util/Collection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation
.end field

.field private final missing:Lorg/eclipse/jgit/lib/AbbreviatedObjectId;


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/lib/AbbreviatedObjectId;Ljava/util/Collection;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/AbbreviatedObjectId;",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;)V"
        }
    .end annotation

    .line 42
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->ambiguousObjectAbbreviation:Ljava/lang/String;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    .line 43
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->name()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    .line 42
    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 44
    iput-object p1, p0, Lorg/eclipse/jgit/errors/AmbiguousObjectException;->missing:Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    .line 45
    iput-object p2, p0, Lorg/eclipse/jgit/errors/AmbiguousObjectException;->candidates:Ljava/util/Collection;

    return-void
.end method


# virtual methods
.method public getAbbreviatedObjectId()Lorg/eclipse/jgit/lib/AbbreviatedObjectId;
    .registers 2

    .line 54
    iget-object v0, p0, Lorg/eclipse/jgit/errors/AmbiguousObjectException;->missing:Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    return-object v0
.end method

.method public getCandidates()Ljava/util/Collection;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation

    .line 63
    iget-object v0, p0, Lorg/eclipse/jgit/errors/AmbiguousObjectException;->candidates:Ljava/util/Collection;

    return-object v0
.end method
