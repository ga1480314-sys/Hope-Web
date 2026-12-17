###### Class org.eclipse.jgit.diff.HashedSequence (org.eclipse.jgit.diff.HashedSequence)
.class public final Lorg/eclipse/jgit/diff/HashedSequence;
.super Lorg/eclipse/jgit/diff/Sequence;
.source "HashedSequence.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<S:",
        "Lorg/eclipse/jgit/diff/Sequence;",
        ">",
        "Lorg/eclipse/jgit/diff/Sequence;"
    }
.end annotation


# instance fields
.field final base:Lorg/eclipse/jgit/diff/Sequence;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TS;"
        }
    .end annotation
.end field

.field final hashes:[I


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/diff/Sequence;[I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TS;[I)V"
        }
    .end annotation

    .line 32
    invoke-direct {p0}, Lorg/eclipse/jgit/diff/Sequence;-><init>()V

    .line 33
    iput-object p1, p0, Lorg/eclipse/jgit/diff/HashedSequence;->base:Lorg/eclipse/jgit/diff/Sequence;

    .line 34
    iput-object p2, p0, Lorg/eclipse/jgit/diff/HashedSequence;->hashes:[I

    return-void
.end method


# virtual methods
.method public size()I
    .registers 2

    .line 40
    iget-object v0, p0, Lorg/eclipse/jgit/diff/HashedSequence;->base:Lorg/eclipse/jgit/diff/Sequence;

    invoke-virtual {v0}, Lorg/eclipse/jgit/diff/Sequence;->size()I

    move-result v0

    return v0
.end method
