###### Class org.eclipse.jgit.api.RemoveNoteCommand (org.eclipse.jgit.api.RemoveNoteCommand)
.class public Lorg/eclipse/jgit/api/RemoveNoteCommand;
.super Lorg/eclipse/jgit/api/GitCommand;
.source "RemoveNoteCommand.java"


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

    .line 47
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/GitCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    const-string p1, "refs/notes/commits"

    .line 36
    iput-object p1, p0, Lorg/eclipse/jgit/api/RemoveNoteCommand;->notesRef:Ljava/lang/String;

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
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/RemoveNoteCommand;->call()Lorg/eclipse/jgit/notes/Note;

    move-result-object v0

    return-object v0
.end method

.method public call()Lorg/eclipse/jgit/notes/Note;
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    .line 53
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/RemoveNoteCommand;->checkCallable()V

    const/4 v0, 0x0

    .line 54
    :try_start_4
    new-instance v8, Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object v1, p0, Lorg/eclipse/jgit/api/RemoveNoteCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v8, v1}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_b
    .catchall {:try_start_4 .. :try_end_b} :catchall_69

    .line 55
    :try_start_b
    iget-object v1, p0, Lorg/eclipse/jgit/api/RemoveNoteCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/Repository;->newObjectInserter()Lorg/eclipse/jgit/lib/ObjectInserter;

    move-result-object v9
    :try_end_11
    .catchall {:try_start_b .. :try_end_11} :catchall_5b

    .line 56
    :try_start_11
    invoke-static {}, Lorg/eclipse/jgit/notes/NoteMap;->newEmptyMap()Lorg/eclipse/jgit/notes/NoteMap;

    move-result-object v1

    .line 58
    iget-object v2, p0, Lorg/eclipse/jgit/api/RemoveNoteCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    iget-object v3, p0, Lorg/eclipse/jgit/api/RemoveNoteCommand;->notesRef:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/lib/Repository;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v2

    if-eqz v2, :cond_32

    .line 61
    invoke-interface {v2}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    invoke-virtual {v8, v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v1

    .line 62
    invoke-virtual {v8}, Lorg/eclipse/jgit/revwalk/RevWalk;->getObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v2

    invoke-static {v2, v1}, Lorg/eclipse/jgit/notes/NoteMap;->read(Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/revwalk/RevCommit;)Lorg/eclipse/jgit/notes/NoteMap;

    move-result-object v2

    move-object v5, v1

    move-object v10, v2

    goto :goto_34

    :cond_32
    move-object v5, v0

    move-object v10, v1

    .line 64
    :goto_34
    iget-object v1, p0, Lorg/eclipse/jgit/api/RemoveNoteCommand;->id:Lorg/eclipse/jgit/revwalk/RevObject;

    invoke-virtual {v10, v1, v0, v9}, Lorg/eclipse/jgit/notes/NoteMap;->set(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectInserter;)V

    .line 65
    iget-object v1, p0, Lorg/eclipse/jgit/api/RemoveNoteCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    iget-object v2, p0, Lorg/eclipse/jgit/api/RemoveNoteCommand;->notesRef:Ljava/lang/String;

    const-string v7, "Notes removed by \'git notes remove\'"

    move-object v3, v8

    move-object v4, v10

    move-object v6, v9

    invoke-static/range {v1 .. v7}, Lorg/eclipse/jgit/api/AddNoteCommand;->commitNoteMap(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/notes/NoteMap;Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/lib/ObjectInserter;Ljava/lang/String;)V

    .line 68
    iget-object v1, p0, Lorg/eclipse/jgit/api/RemoveNoteCommand;->id:Lorg/eclipse/jgit/revwalk/RevObject;

    invoke-virtual {v10, v1}, Lorg/eclipse/jgit/notes/NoteMap;->getNote(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/notes/Note;

    move-result-object v1
    :try_end_4b
    .catchall {:try_start_11 .. :try_end_4b} :catchall_54

    if-eqz v9, :cond_50

    .line 69
    :try_start_4d
    invoke-virtual {v9}, Lorg/eclipse/jgit/lib/ObjectInserter;->close()V
    :try_end_50
    .catchall {:try_start_4d .. :try_end_50} :catchall_5b

    :cond_50
    :try_start_50
    invoke-virtual {v8}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_53
    .catchall {:try_start_50 .. :try_end_53} :catchall_69

    return-object v1

    :catchall_54
    move-exception v0

    if-eqz v9, :cond_5a

    :try_start_57
    invoke-virtual {v9}, Lorg/eclipse/jgit/lib/ObjectInserter;->close()V

    :cond_5a
    throw v0
    :try_end_5b
    .catchall {:try_start_57 .. :try_end_5b} :catchall_5b

    :catchall_5b
    move-exception v1

    if-eqz v0, :cond_64

    if-eq v0, v1, :cond_65

    :try_start_60
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_65

    :cond_64
    move-object v0, v1

    :cond_65
    :goto_65
    invoke-virtual {v8}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    throw v0
    :try_end_69
    .catchall {:try_start_60 .. :try_end_69} :catchall_69

    :catchall_69
    move-exception v1

    if-eqz v0, :cond_72

    if-eq v0, v1, :cond_73

    :try_start_6e
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_73

    :cond_72
    move-object v0, v1

    :cond_73
    :goto_73
    throw v0
    :try_end_74
    .catch Ljava/io/IOException; {:try_start_6e .. :try_end_74} :catch_74

    :catch_74
    move-exception v0

    .line 70
    new-instance v1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public setNotesRef(Ljava/lang/String;)Lorg/eclipse/jgit/api/RemoveNoteCommand;
    .registers 2

    .line 99
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/RemoveNoteCommand;->checkCallable()V

    .line 100
    iput-object p1, p0, Lorg/eclipse/jgit/api/RemoveNoteCommand;->notesRef:Ljava/lang/String;

    return-object p0
.end method

.method public setObjectId(Lorg/eclipse/jgit/revwalk/RevObject;)Lorg/eclipse/jgit/api/RemoveNoteCommand;
    .registers 2

    .line 83
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/RemoveNoteCommand;->checkCallable()V

    .line 84
    iput-object p1, p0, Lorg/eclipse/jgit/api/RemoveNoteCommand;->id:Lorg/eclipse/jgit/revwalk/RevObject;

    return-object p0
.end method
