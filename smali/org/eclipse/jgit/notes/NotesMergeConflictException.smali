###### Class org.eclipse.jgit.notes.NotesMergeConflictException (org.eclipse.jgit.notes.NotesMergeConflictException)
.class public Lorg/eclipse/jgit/notes/NotesMergeConflictException;
.super Ljava/io/IOException;
.source "NotesMergeConflictException.java"


# static fields
.field private static final serialVersionUID:J = 0x1L


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/notes/NonNoteEntry;Lorg/eclipse/jgit/notes/NonNoteEntry;Lorg/eclipse/jgit/notes/NonNoteEntry;)V
    .registers 7

    .line 57
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->mergeConflictOnNonNoteEntries:Ljava/lang/String;

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-static {p1}, Lorg/eclipse/jgit/notes/NotesMergeConflictException;->name(Lorg/eclipse/jgit/notes/NonNoteEntry;)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v1, v2

    const/4 p1, 0x1

    .line 58
    invoke-static {p2}, Lorg/eclipse/jgit/notes/NotesMergeConflictException;->name(Lorg/eclipse/jgit/notes/NonNoteEntry;)Ljava/lang/String;

    move-result-object p2

    aput-object p2, v1, p1

    const/4 p1, 0x2

    invoke-static {p3}, Lorg/eclipse/jgit/notes/NotesMergeConflictException;->name(Lorg/eclipse/jgit/notes/NonNoteEntry;)Ljava/lang/String;

    move-result-object p2

    aput-object p2, v1, p1

    .line 56
    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/notes/Note;Lorg/eclipse/jgit/notes/Note;Lorg/eclipse/jgit/notes/Note;)V
    .registers 8

    .line 38
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->mergeConflictOnNotes:Ljava/lang/String;

    const/4 v1, 0x4

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    .line 39
    invoke-static {p1, p2, p3}, Lorg/eclipse/jgit/notes/NotesMergeConflictException;->noteOn(Lorg/eclipse/jgit/notes/Note;Lorg/eclipse/jgit/notes/Note;Lorg/eclipse/jgit/notes/Note;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x1

    invoke-static {p1}, Lorg/eclipse/jgit/notes/NotesMergeConflictException;->noteData(Lorg/eclipse/jgit/notes/Note;)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v1, v2

    const/4 p1, 0x2

    invoke-static {p2}, Lorg/eclipse/jgit/notes/NotesMergeConflictException;->noteData(Lorg/eclipse/jgit/notes/Note;)Ljava/lang/String;

    move-result-object p2

    aput-object p2, v1, p1

    const/4 p1, 0x3

    .line 40
    invoke-static {p3}, Lorg/eclipse/jgit/notes/NotesMergeConflictException;->noteData(Lorg/eclipse/jgit/notes/Note;)Ljava/lang/String;

    move-result-object p2

    aput-object p2, v1, p1

    .line 38
    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method private static name(Lorg/eclipse/jgit/notes/NonNoteEntry;)Ljava/lang/String;
    .registers 1

    if-eqz p0, :cond_7

    .line 76
    invoke-virtual {p0}, Lorg/eclipse/jgit/notes/NonNoteEntry;->name()Ljava/lang/String;

    move-result-object p0

    goto :goto_9

    :cond_7
    const-string p0, ""

    :goto_9
    return-object p0
.end method

.method private static noteData(Lorg/eclipse/jgit/notes/Note;)Ljava/lang/String;
    .registers 1

    if-eqz p0, :cond_b

    .line 71
    invoke-virtual {p0}, Lorg/eclipse/jgit/notes/Note;->getData()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p0

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_b
    const-string p0, ""

    return-object p0
.end method

.method private static noteOn(Lorg/eclipse/jgit/notes/Note;Lorg/eclipse/jgit/notes/Note;Lorg/eclipse/jgit/notes/Note;)Ljava/lang/String;
    .registers 3

    if-eqz p0, :cond_7

    .line 63
    invoke-virtual {p0}, Lorg/eclipse/jgit/notes/Note;->name()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_7
    if-eqz p1, :cond_e

    .line 65
    invoke-virtual {p1}, Lorg/eclipse/jgit/notes/Note;->name()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 66
    :cond_e
    invoke-virtual {p2}, Lorg/eclipse/jgit/notes/Note;->name()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
