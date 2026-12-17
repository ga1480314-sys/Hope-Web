###### Class org.eclipse.jgit.api.ListNotesCommand (org.eclipse.jgit.api.ListNotesCommand)
.class public Lorg/eclipse/jgit/api/ListNotesCommand;
.super Lorg/eclipse/jgit/api/GitCommand;
.source "ListNotesCommand.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/api/GitCommand<",
        "Ljava/util/List<",
        "Lorg/eclipse/jgit/notes/Note;",
        ">;>;"
    }
.end annotation


# instance fields
.field private notesRef:Ljava/lang/String;


# direct methods
.method protected constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 2

    .line 44
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/GitCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    const-string p1, "refs/notes/commits"

    .line 35
    iput-object p1, p0, Lorg/eclipse/jgit/api/ListNotesCommand;->notesRef:Ljava/lang/String;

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
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/ListNotesCommand;->call()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public call()Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/notes/Note;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    .line 50
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/ListNotesCommand;->checkCallable()V

    .line 51
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 52
    invoke-static {}, Lorg/eclipse/jgit/notes/NoteMap;->newEmptyMap()Lorg/eclipse/jgit/notes/NoteMap;

    move-result-object v1

    const/4 v2, 0x0

    .line 53
    :try_start_d
    new-instance v3, Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object v4, p0, Lorg/eclipse/jgit/api/ListNotesCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v3, v4}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_14
    .catchall {:try_start_d .. :try_end_14} :catchall_4c

    .line 54
    :try_start_14
    iget-object v4, p0, Lorg/eclipse/jgit/api/ListNotesCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    iget-object v5, p0, Lorg/eclipse/jgit/api/ListNotesCommand;->notesRef:Ljava/lang/String;

    invoke-virtual {v4, v5}, Lorg/eclipse/jgit/lib/Repository;->findRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v4

    if-eqz v4, :cond_2e

    .line 57
    invoke-interface {v4}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    invoke-virtual {v3, v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v1

    .line 58
    invoke-virtual {v3}, Lorg/eclipse/jgit/revwalk/RevWalk;->getObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v4

    invoke-static {v4, v1}, Lorg/eclipse/jgit/notes/NoteMap;->read(Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/revwalk/RevCommit;)Lorg/eclipse/jgit/notes/NoteMap;

    move-result-object v1

    .line 61
    :cond_2e
    invoke-virtual {v1}, Lorg/eclipse/jgit/notes/NoteMap;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 62
    :goto_32
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4
    :try_end_36
    .catchall {:try_start_14 .. :try_end_36} :catchall_46

    if-nez v4, :cond_3c

    .line 64
    :try_start_38
    invoke-virtual {v3}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_3b
    .catchall {:try_start_38 .. :try_end_3b} :catchall_4c

    return-object v0

    .line 63
    :cond_3c
    :try_start_3c
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/eclipse/jgit/notes/Note;

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_45
    .catchall {:try_start_3c .. :try_end_45} :catchall_46

    goto :goto_32

    :catchall_46
    move-exception v0

    move-object v2, v0

    .line 64
    :try_start_48
    invoke-virtual {v3}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    throw v2
    :try_end_4c
    .catchall {:try_start_48 .. :try_end_4c} :catchall_4c

    :catchall_4c
    move-exception v0

    if-eqz v2, :cond_55

    if-eq v2, v0, :cond_54

    :try_start_51
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_54
    move-object v0, v2

    :cond_55
    throw v0
    :try_end_56
    .catch Ljava/io/IOException; {:try_start_51 .. :try_end_56} :catch_56

    :catch_56
    move-exception v0

    .line 65
    new-instance v1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public setNotesRef(Ljava/lang/String;)Lorg/eclipse/jgit/api/ListNotesCommand;
    .registers 2

    .line 83
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/ListNotesCommand;->checkCallable()V

    .line 84
    iput-object p1, p0, Lorg/eclipse/jgit/api/ListNotesCommand;->notesRef:Ljava/lang/String;

    return-object p0
.end method
