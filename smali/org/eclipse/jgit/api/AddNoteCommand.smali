###### Class org.eclipse.jgit.api.AddNoteCommand (org.eclipse.jgit.api.AddNoteCommand)
.class public Lorg/eclipse/jgit/api/AddNoteCommand;
.super Lorg/eclipse/jgit/api/GitCommand;
.source "AddNoteCommand.java"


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

.field private message:Ljava/lang/String;

.field private notesRef:Ljava/lang/String;


# direct methods
.method protected constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 2

    .line 51
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/GitCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    const-string p1, "refs/notes/commits"

    .line 42
    iput-object p1, p0, Lorg/eclipse/jgit/api/AddNoteCommand;->notesRef:Ljava/lang/String;

    return-void
.end method

.method static commitNoteMap(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/notes/NoteMap;Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/lib/ObjectInserter;Ljava/lang/String;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 111
    new-instance v0, Lorg/eclipse/jgit/lib/CommitBuilder;

    invoke-direct {v0}, Lorg/eclipse/jgit/lib/CommitBuilder;-><init>()V

    .line 112
    invoke-virtual {p3, p5}, Lorg/eclipse/jgit/notes/NoteMap;->writeTree(Lorg/eclipse/jgit/lib/ObjectInserter;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p3

    invoke-virtual {v0, p3}, Lorg/eclipse/jgit/lib/CommitBuilder;->setTreeId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 113
    new-instance p3, Lorg/eclipse/jgit/lib/PersonIdent;

    invoke-direct {p3, p0}, Lorg/eclipse/jgit/lib/PersonIdent;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    invoke-virtual {v0, p3}, Lorg/eclipse/jgit/lib/CommitBuilder;->setAuthor(Lorg/eclipse/jgit/lib/PersonIdent;)V

    .line 114
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/CommitBuilder;->getAuthor()Lorg/eclipse/jgit/lib/PersonIdent;

    move-result-object p3

    invoke-virtual {v0, p3}, Lorg/eclipse/jgit/lib/CommitBuilder;->setCommitter(Lorg/eclipse/jgit/lib/PersonIdent;)V

    .line 115
    invoke-virtual {v0, p6}, Lorg/eclipse/jgit/lib/CommitBuilder;->setMessage(Ljava/lang/String;)V

    if-eqz p4, :cond_29

    const/4 p3, 0x1

    new-array p3, p3, [Lorg/eclipse/jgit/lib/ObjectId;

    const/4 p6, 0x0

    aput-object p4, p3, p6

    .line 117
    invoke-virtual {v0, p3}, Lorg/eclipse/jgit/lib/CommitBuilder;->setParentIds([Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 118
    :cond_29
    invoke-virtual {p5, v0}, Lorg/eclipse/jgit/lib/ObjectInserter;->insert(Lorg/eclipse/jgit/lib/CommitBuilder;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p3

    .line 119
    invoke-virtual {p5}, Lorg/eclipse/jgit/lib/ObjectInserter;->flush()V

    .line 120
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/lib/Repository;->updateRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/RefUpdate;

    move-result-object p0

    if-eqz p4, :cond_3a

    .line 122
    invoke-virtual {p0, p4}, Lorg/eclipse/jgit/lib/RefUpdate;->setExpectedOldObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    goto :goto_41

    .line 124
    :cond_3a
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/lib/RefUpdate;->setExpectedOldObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 125
    :goto_41
    invoke-virtual {p0, p3}, Lorg/eclipse/jgit/lib/RefUpdate;->setNewObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 126
    invoke-virtual {p0, p2}, Lorg/eclipse/jgit/lib/RefUpdate;->update(Lorg/eclipse/jgit/revwalk/RevWalk;)Lorg/eclipse/jgit/lib/RefUpdate$Result;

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
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/AddNoteCommand;->call()Lorg/eclipse/jgit/notes/Note;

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

    .line 57
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/AddNoteCommand;->checkCallable()V

    .line 58
    invoke-static {}, Lorg/eclipse/jgit/notes/NoteMap;->newEmptyMap()Lorg/eclipse/jgit/notes/NoteMap;

    move-result-object v0

    const/4 v1, 0x0

    .line 60
    :try_start_8
    new-instance v9, Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object v2, p0, Lorg/eclipse/jgit/api/AddNoteCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v9, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_f
    .catchall {:try_start_8 .. :try_end_f} :catchall_6b

    .line 61
    :try_start_f
    iget-object v2, p0, Lorg/eclipse/jgit/api/AddNoteCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/Repository;->newObjectInserter()Lorg/eclipse/jgit/lib/ObjectInserter;

    move-result-object v10
    :try_end_15
    .catchall {:try_start_f .. :try_end_15} :catchall_5d

    .line 62
    :try_start_15
    iget-object v2, p0, Lorg/eclipse/jgit/api/AddNoteCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    iget-object v3, p0, Lorg/eclipse/jgit/api/AddNoteCommand;->notesRef:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/lib/Repository;->findRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v2

    if-eqz v2, :cond_32

    .line 65
    invoke-interface {v2}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    invoke-virtual {v9, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    .line 66
    invoke-virtual {v9}, Lorg/eclipse/jgit/revwalk/RevWalk;->getObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v2

    invoke-static {v2, v0}, Lorg/eclipse/jgit/notes/NoteMap;->read(Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/revwalk/RevCommit;)Lorg/eclipse/jgit/notes/NoteMap;

    move-result-object v2

    move-object v6, v0

    move-object v0, v2

    goto :goto_33

    :cond_32
    move-object v6, v1

    .line 68
    :goto_33
    iget-object v2, p0, Lorg/eclipse/jgit/api/AddNoteCommand;->id:Lorg/eclipse/jgit/revwalk/RevObject;

    iget-object v3, p0, Lorg/eclipse/jgit/api/AddNoteCommand;->message:Ljava/lang/String;

    invoke-virtual {v0, v2, v3, v10}, Lorg/eclipse/jgit/notes/NoteMap;->set(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectInserter;)V

    .line 69
    iget-object v2, p0, Lorg/eclipse/jgit/api/AddNoteCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    iget-object v3, p0, Lorg/eclipse/jgit/api/AddNoteCommand;->notesRef:Ljava/lang/String;

    const-string v8, "Notes added by \'git notes add\'"

    move-object v4, v9

    move-object v5, v0

    move-object v7, v10

    invoke-static/range {v2 .. v8}, Lorg/eclipse/jgit/api/AddNoteCommand;->commitNoteMap(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/notes/NoteMap;Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/lib/ObjectInserter;Ljava/lang/String;)V

    .line 71
    iget-object v2, p0, Lorg/eclipse/jgit/api/AddNoteCommand;->id:Lorg/eclipse/jgit/revwalk/RevObject;

    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/notes/NoteMap;->getNote(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/notes/Note;

    move-result-object v0
    :try_end_4c
    .catchall {:try_start_15 .. :try_end_4c} :catchall_55

    if-eqz v10, :cond_51

    .line 72
    :try_start_4e
    invoke-virtual {v10}, Lorg/eclipse/jgit/lib/ObjectInserter;->close()V
    :try_end_51
    .catchall {:try_start_4e .. :try_end_51} :catchall_5d

    :cond_51
    :try_start_51
    invoke-virtual {v9}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_54
    .catchall {:try_start_51 .. :try_end_54} :catchall_6b

    return-object v0

    :catchall_55
    move-exception v0

    move-object v1, v0

    if-eqz v10, :cond_5c

    :try_start_59
    invoke-virtual {v10}, Lorg/eclipse/jgit/lib/ObjectInserter;->close()V

    :cond_5c
    throw v1
    :try_end_5d
    .catchall {:try_start_59 .. :try_end_5d} :catchall_5d

    :catchall_5d
    move-exception v0

    if-eqz v1, :cond_66

    if-eq v1, v0, :cond_67

    :try_start_62
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_67

    :cond_66
    move-object v1, v0

    :cond_67
    :goto_67
    invoke-virtual {v9}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    throw v1
    :try_end_6b
    .catchall {:try_start_62 .. :try_end_6b} :catchall_6b

    :catchall_6b
    move-exception v0

    if-eqz v1, :cond_74

    if-eq v1, v0, :cond_73

    :try_start_70
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_73
    move-object v0, v1

    :cond_74
    throw v0
    :try_end_75
    .catch Ljava/io/IOException; {:try_start_70 .. :try_end_75} :catch_75

    :catch_75
    move-exception v0

    .line 73
    new-instance v1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public setMessage(Ljava/lang/String;)Lorg/eclipse/jgit/api/AddNoteCommand;
    .registers 2

    .line 99
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/AddNoteCommand;->checkCallable()V

    .line 100
    iput-object p1, p0, Lorg/eclipse/jgit/api/AddNoteCommand;->message:Ljava/lang/String;

    return-object p0
.end method

.method public setNotesRef(Ljava/lang/String;)Lorg/eclipse/jgit/api/AddNoteCommand;
    .registers 2

    .line 140
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/AddNoteCommand;->checkCallable()V

    .line 141
    iput-object p1, p0, Lorg/eclipse/jgit/api/AddNoteCommand;->notesRef:Ljava/lang/String;

    return-object p0
.end method

.method public setObjectId(Lorg/eclipse/jgit/revwalk/RevObject;)Lorg/eclipse/jgit/api/AddNoteCommand;
    .registers 2

    .line 86
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/AddNoteCommand;->checkCallable()V

    .line 87
    iput-object p1, p0, Lorg/eclipse/jgit/api/AddNoteCommand;->id:Lorg/eclipse/jgit/revwalk/RevObject;

    return-object p0
.end method
