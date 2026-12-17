###### Class org.eclipse.jgit.notes.Note (org.eclipse.jgit.notes.Note)
.class public Lorg/eclipse/jgit/notes/Note;
.super Lorg/eclipse/jgit/lib/ObjectId;
.source "Note.java"


# instance fields
.field private data:Lorg/eclipse/jgit/lib/ObjectId;


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/ObjectId;)V
    .registers 3

    .line 31
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/lib/ObjectId;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 32
    iput-object p2, p0, Lorg/eclipse/jgit/notes/Note;->data:Lorg/eclipse/jgit/lib/ObjectId;

    return-void
.end method


# virtual methods
.method public getData()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2

    .line 41
    iget-object v0, p0, Lorg/eclipse/jgit/notes/Note;->data:Lorg/eclipse/jgit/lib/ObjectId;

    return-object v0
.end method

.method setData(Lorg/eclipse/jgit/lib/ObjectId;)V
    .registers 2

    .line 45
    iput-object p1, p0, Lorg/eclipse/jgit/notes/Note;->data:Lorg/eclipse/jgit/lib/ObjectId;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 52
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Note["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lorg/eclipse/jgit/notes/Note;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " -> "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/eclipse/jgit/notes/Note;->data:Lorg/eclipse/jgit/lib/ObjectId;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
