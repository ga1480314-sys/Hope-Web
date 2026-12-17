###### Class org.eclipse.jgit.revwalk.filter.NotRevFilter (org.eclipse.jgit.revwalk.filter.NotRevFilter)
.class public Lorg/eclipse/jgit/revwalk/filter/NotRevFilter;
.super Lorg/eclipse/jgit/revwalk/filter/RevFilter;
.source "NotRevFilter.java"


# instance fields
.field private final a:Lorg/eclipse/jgit/revwalk/filter/RevFilter;


# direct methods
.method private constructor <init>(Lorg/eclipse/jgit/revwalk/filter/RevFilter;)V
    .registers 2

    .line 37
    invoke-direct {p0}, Lorg/eclipse/jgit/revwalk/filter/RevFilter;-><init>()V

    .line 38
    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/filter/NotRevFilter;->a:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    return-void
.end method

.method public static create(Lorg/eclipse/jgit/revwalk/filter/RevFilter;)Lorg/eclipse/jgit/revwalk/filter/RevFilter;
    .registers 2

    .line 32
    new-instance v0, Lorg/eclipse/jgit/revwalk/filter/NotRevFilter;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/revwalk/filter/NotRevFilter;-><init>(Lorg/eclipse/jgit/revwalk/filter/RevFilter;)V

    return-object v0
.end method


# virtual methods
.method public bridge synthetic clone()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/filter/NotRevFilter;->clone()Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    move-result-object v0

    return-object v0
.end method

.method public clone()Lorg/eclipse/jgit/revwalk/filter/RevFilter;
    .registers 3

    .line 64
    new-instance v0, Lorg/eclipse/jgit/revwalk/filter/NotRevFilter;

    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/filter/NotRevFilter;->a:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/filter/RevFilter;->clone()Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/revwalk/filter/NotRevFilter;-><init>(Lorg/eclipse/jgit/revwalk/filter/RevFilter;)V

    return-object v0
.end method

.method public include(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/revwalk/RevCommit;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 52
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/filter/NotRevFilter;->a:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/revwalk/filter/RevFilter;->include(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/revwalk/RevCommit;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1
.end method

.method public negate()Lorg/eclipse/jgit/revwalk/filter/RevFilter;
    .registers 2

    .line 44
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/filter/NotRevFilter;->a:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    return-object v0
.end method

.method public requiresCommitBody()Z
    .registers 2

    .line 58
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/filter/NotRevFilter;->a:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/filter/RevFilter;->requiresCommitBody()Z

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 70
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "NOT "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/filter/NotRevFilter;->a:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/filter/RevFilter;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
