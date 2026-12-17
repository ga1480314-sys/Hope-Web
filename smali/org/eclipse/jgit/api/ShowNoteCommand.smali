###### Class org.eclipse.jgit.api.ShowNoteCommand (org.eclipse.jgit.api.ShowNoteCommand)
.class public Lorg/eclipse/jgit/api/ShowNoteCommand;
.super Lorg/eclipse/jgit/api/GitCommand;
.source "ShowNoteCommand.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/api/GitCommand<",
        "Lorg/eclipse/jgit/notes/Note;",
        ">;"
    }
.end annotation


# instance fields
.field private id:Lorg/eclipse/jgit/revwalk/RevObject;

.field private notesRef:Ljava/lang/String;


# direct methods
.method protected constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 2

    .line 44
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/GitCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    const-string p1, "refs/notes/commits"

    .line 35
    iput-object p1, p0, Lorg/eclipse/jgit/api/ShowNoteCommand;->notesRef:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public bridge synthetic call()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/ShowNoteCommand;->call()Lorg/eclipse/jgit/notes/Note;

    move-result-object v0

    return-object v0
.end method

.method public call()Lorg/eclipse/jgit/notes/Note;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    .line 50
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/ShowNoteCommand;->checkCallable()V

    .line 51
    invoke-static {}, Lorg/eclipse/jgit/notes/NoteMap;->newEmptyMap()Lorg/eclipse/jgit/notes/NoteMap;

    move-result-object v0

    const/4 v1, 0x0

    .line 53
    :try_start_8
    new-instance v2, Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object v3, p0, Lorg/eclipse/jgit/api/ShowNoteCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v2, v3}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_f
    .catchall {:try_start_8 .. :try_end_f} :catchall_39

    .line 54
    :try_start_f
    iget-object v3, p0, Lorg/eclipse/jgit/api/ShowNoteCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    iget-object v4, p0, Lorg/eclipse/jgit/api/ShowNoteCommand;->notesRef:Ljava/lang/String;

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/lib/Repository;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v3

    if-eqz v3, :cond_29

    .line 57
    invoke-interface {v3}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    invoke-virtual {v2, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    .line 58
    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->getObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v3

    invoke-static {v3, v0}, Lorg/eclipse/jgit/notes/NoteMap;->read(Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/revwalk/RevCommit;)Lorg/eclipse/jgit/notes/NoteMap;

    move-result-object v0

    .line 60
    :cond_29
    iget-object v3, p0, Lorg/eclipse/jgit/api/ShowNoteCommand;->id:Lorg/eclipse/jgit/revwalk/RevObject;

    invoke-virtual {v0, v3}, Lorg/eclipse/jgit/notes/NoteMap;->getNote(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/notes/Note;

    move-result-object v0
    :try_end_2f
    .catchall {:try_start_f .. :try_end_2f} :catchall_33

    .line 61
    :try_start_2f
    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    return-object v0

    :catchall_33
    move-exception v0

    move-object v1, v0

    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    throw v1
    :try_end_39
    .catchall {:try_start_2f .. :try_end_39} :catchall_39

    :catchall_39
    move-exception v0

    if-eqz v1, :cond_42

    if-eq v1, v0, :cond_41

    :try_start_3e
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_41
    move-object v0, v1

    :cond_42
    throw v0
    :try_end_43
    .catch Ljava/io/IOException; {:try_start_3e .. :try_end_43} :catch_43

    :catch_43
    move-exception v0

    .line 62
    new-instance v1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public setNotesRef(Ljava/lang/String;)Lorg/eclipse/jgit/api/ShowNoteCommand;
    .registers 2

    .line 91
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/ShowNoteCommand;->checkCallable()V

    .line 92
    iput-object p1, p0, Lorg/eclipse/jgit/api/ShowNoteCommand;->notesRef:Ljava/lang/String;

    return-object p0
.end method

.method public setObjectId(Lorg/eclipse/jgit/revwalk/RevObject;)Lorg/eclipse/jgit/api/ShowNoteCommand;
    .registers 2

    .line 75
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/ShowNoteCommand;->checkCallable()V

    .line 76
    iput-object p1, p0, Lorg/eclipse/jgit/api/ShowNoteCommand;->id:Lorg/eclipse/jgit/revwalk/RevObject;

    return-object p0
.end method
