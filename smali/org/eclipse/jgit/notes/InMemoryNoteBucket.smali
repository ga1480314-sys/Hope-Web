###### Class org.eclipse.jgit.notes.InMemoryNoteBucket (org.eclipse.jgit.notes.InMemoryNoteBucket)
.class abstract Lorg/eclipse/jgit/notes/InMemoryNoteBucket;
.super Lorg/eclipse/jgit/notes/NoteBucket;
.source "InMemoryNoteBucket.java"


# instance fields
.field nonNotes:Lorg/eclipse/jgit/notes/NonNoteEntry;

.field final prefixLen:I


# direct methods
.method constructor <init>(I)V
    .registers 2

    .line 35
    invoke-direct {p0}, Lorg/eclipse/jgit/notes/NoteBucket;-><init>()V

    .line 36
    iput p1, p0, Lorg/eclipse/jgit/notes/InMemoryNoteBucket;->prefixLen:I

    return-void
.end method


# virtual methods
.method abstract append(Lorg/eclipse/jgit/notes/Note;)Lorg/eclipse/jgit/notes/InMemoryNoteBucket;
.end method
