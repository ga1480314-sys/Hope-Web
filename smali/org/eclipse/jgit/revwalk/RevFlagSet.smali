###### Class org.eclipse.jgit.revwalk.RevFlagSet (org.eclipse.jgit.revwalk.RevFlagSet)
.class public Lorg/eclipse/jgit/revwalk/RevFlagSet;
.super Ljava/util/AbstractSet;
.source "RevFlagSet.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractSet<",
        "Lorg/eclipse/jgit/revwalk/RevFlag;",
        ">;"
    }
.end annotation


# instance fields
.field private final active:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/revwalk/RevFlag;",
            ">;"
        }
    .end annotation
.end field

.field mask:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 33
    invoke-direct {p0}, Ljava/util/AbstractSet;-><init>()V

    .line 34
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/revwalk/RevFlagSet;->active:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Ljava/util/Collection;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/revwalk/RevFlag;",
            ">;)V"
        }
    .end annotation

    .line 55
    invoke-direct {p0}, Lorg/eclipse/jgit/revwalk/RevFlagSet;-><init>()V

    .line 56
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/revwalk/RevFlagSet;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/revwalk/RevFlagSet;)V
    .registers 3

    .line 43
    invoke-direct {p0}, Ljava/util/AbstractSet;-><init>()V

    .line 44
    iget v0, p1, Lorg/eclipse/jgit/revwalk/RevFlagSet;->mask:I

    iput v0, p0, Lorg/eclipse/jgit/revwalk/RevFlagSet;->mask:I

    .line 45
    new-instance v0, Ljava/util/ArrayList;

    iget-object p1, p1, Lorg/eclipse/jgit/revwalk/RevFlagSet;->active:Ljava/util/List;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lorg/eclipse/jgit/revwalk/RevFlagSet;->active:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public bridge synthetic add(Ljava/lang/Object;)Z
    .registers 2

    .line 1
    check-cast p1, Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/revwalk/RevFlagSet;->add(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    move-result p1

    return p1
.end method

.method public add(Lorg/eclipse/jgit/revwalk/RevFlag;)Z
    .registers 5

    .line 80
    iget v0, p0, Lorg/eclipse/jgit/revwalk/RevFlagSet;->mask:I

    iget v1, p1, Lorg/eclipse/jgit/revwalk/RevFlag;->mask:I

    and-int/2addr v0, v1

    const/4 v1, 0x0

    if-eqz v0, :cond_9

    return v1

    .line 82
    :cond_9
    iget v0, p0, Lorg/eclipse/jgit/revwalk/RevFlagSet;->mask:I

    iget v2, p1, Lorg/eclipse/jgit/revwalk/RevFlag;->mask:I

    or-int/2addr v0, v2

    iput v0, p0, Lorg/eclipse/jgit/revwalk/RevFlagSet;->mask:I

    .line 84
    :goto_10
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevFlagSet;->active:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_2a

    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevFlagSet;->active:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/revwalk/RevFlag;

    iget v0, v0, Lorg/eclipse/jgit/revwalk/RevFlag;->mask:I

    iget v2, p1, Lorg/eclipse/jgit/revwalk/RevFlag;->mask:I

    if-lt v0, v2, :cond_27

    goto :goto_2a

    :cond_27
    add-int/lit8 v1, v1, 0x1

    goto :goto_10

    .line 86
    :cond_2a
    :goto_2a
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevFlagSet;->active:Ljava/util/List;

    invoke-interface {v0, v1, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    const/4 p1, 0x1

    return p1
.end method

.method public contains(Ljava/lang/Object;)Z
    .registers 4

    .line 62
    instance-of v0, p1, Lorg/eclipse/jgit/revwalk/RevFlag;

    const/4 v1, 0x0

    if-eqz v0, :cond_10

    .line 63
    iget v0, p0, Lorg/eclipse/jgit/revwalk/RevFlagSet;->mask:I

    check-cast p1, Lorg/eclipse/jgit/revwalk/RevFlag;

    iget p1, p1, Lorg/eclipse/jgit/revwalk/RevFlag;->mask:I

    and-int/2addr p1, v0

    if-eqz p1, :cond_10

    const/4 p1, 0x1

    return p1

    :cond_10
    return v1
.end method

.method public containsAll(Ljava/util/Collection;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)Z"
        }
    .end annotation

    .line 70
    instance-of v0, p1, Lorg/eclipse/jgit/revwalk/RevFlagSet;

    if-eqz v0, :cond_11

    .line 71
    check-cast p1, Lorg/eclipse/jgit/revwalk/RevFlagSet;

    iget p1, p1, Lorg/eclipse/jgit/revwalk/RevFlagSet;->mask:I

    .line 72
    iget v0, p0, Lorg/eclipse/jgit/revwalk/RevFlagSet;->mask:I

    and-int/2addr v0, p1

    if-ne v0, p1, :cond_f

    const/4 p1, 0x1

    return p1

    :cond_f
    const/4 p1, 0x0

    return p1

    .line 74
    :cond_11
    invoke-super {p0, p1}, Ljava/util/AbstractSet;->containsAll(Ljava/util/Collection;)Z

    move-result p1

    return p1
.end method

.method public iterator()Ljava/util/Iterator;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lorg/eclipse/jgit/revwalk/RevFlag;",
            ">;"
        }
    .end annotation

    .line 106
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevFlagSet;->active:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 107
    new-instance v1, Lorg/eclipse/jgit/revwalk/RevFlagSet$1;

    invoke-direct {v1, p0, v0}, Lorg/eclipse/jgit/revwalk/RevFlagSet$1;-><init>(Lorg/eclipse/jgit/revwalk/RevFlagSet;Ljava/util/Iterator;)V

    return-object v1
.end method

.method public remove(Ljava/lang/Object;)Z
    .registers 5

    .line 93
    check-cast p1, Lorg/eclipse/jgit/revwalk/RevFlag;

    .line 94
    iget v0, p0, Lorg/eclipse/jgit/revwalk/RevFlagSet;->mask:I

    iget v1, p1, Lorg/eclipse/jgit/revwalk/RevFlag;->mask:I

    and-int/2addr v0, v1

    const/4 v1, 0x0

    if-nez v0, :cond_b

    return v1

    .line 96
    :cond_b
    iget v0, p0, Lorg/eclipse/jgit/revwalk/RevFlagSet;->mask:I

    iget v2, p1, Lorg/eclipse/jgit/revwalk/RevFlag;->mask:I

    not-int v2, v2

    and-int/2addr v0, v2

    iput v0, p0, Lorg/eclipse/jgit/revwalk/RevFlagSet;->mask:I

    .line 97
    :goto_13
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevFlagSet;->active:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt v1, v0, :cond_1d

    const/4 p1, 0x1

    return p1

    .line 98
    :cond_1d
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevFlagSet;->active:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/revwalk/RevFlag;

    iget v0, v0, Lorg/eclipse/jgit/revwalk/RevFlag;->mask:I

    iget v2, p1, Lorg/eclipse/jgit/revwalk/RevFlag;->mask:I

    if-ne v0, v2, :cond_30

    .line 99
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevFlagSet;->active:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    :cond_30
    add-int/lit8 v1, v1, 0x1

    goto :goto_13
.end method

.method public size()I
    .registers 2

    .line 131
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevFlagSet;->active:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

###### Class org.eclipse.jgit.revwalk.RevFlagSet.AnonymousClass1 (org.eclipse.jgit.revwalk.RevFlagSet$1)
.class Lorg/eclipse/jgit/revwalk/RevFlagSet$1;
.super Ljava/lang/Object;
.source "RevFlagSet.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/revwalk/RevFlagSet;->iterator()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Lorg/eclipse/jgit/revwalk/RevFlag;",
        ">;"
    }
.end annotation


# instance fields
.field private current:Lorg/eclipse/jgit/revwalk/RevFlag;

.field final synthetic this$0:Lorg/eclipse/jgit/revwalk/RevFlagSet;

.field private final synthetic val$i:Ljava/util/Iterator;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/revwalk/RevFlagSet;Ljava/util/Iterator;)V
    .registers 3

    .line 107
    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/RevFlagSet$1;->this$0:Lorg/eclipse/jgit/revwalk/RevFlagSet;

    iput-object p2, p0, Lorg/eclipse/jgit/revwalk/RevFlagSet$1;->val$i:Ljava/util/Iterator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .registers 2

    .line 112
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevFlagSet$1;->val$i:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    return v0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .registers 2

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/RevFlagSet$1;->next()Lorg/eclipse/jgit/revwalk/RevFlag;

    move-result-object v0

    return-object v0
.end method

.method public next()Lorg/eclipse/jgit/revwalk/RevFlag;
    .registers 2

    .line 117
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevFlagSet$1;->val$i:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/revwalk/RevFlag;

    iput-object v0, p0, Lorg/eclipse/jgit/revwalk/RevFlagSet$1;->current:Lorg/eclipse/jgit/revwalk/RevFlag;

    return-object v0
.end method

.method public remove()V
    .registers 4

    .line 122
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevFlagSet$1;->this$0:Lorg/eclipse/jgit/revwalk/RevFlagSet;

    iget v1, v0, Lorg/eclipse/jgit/revwalk/RevFlagSet;->mask:I

    iget-object v2, p0, Lorg/eclipse/jgit/revwalk/RevFlagSet$1;->current:Lorg/eclipse/jgit/revwalk/RevFlag;

    iget v2, v2, Lorg/eclipse/jgit/revwalk/RevFlag;->mask:I

    not-int v2, v2

    and-int/2addr v1, v2

    iput v1, v0, Lorg/eclipse/jgit/revwalk/RevFlagSet;->mask:I

    .line 123
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevFlagSet$1;->val$i:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    return-void
.end method
