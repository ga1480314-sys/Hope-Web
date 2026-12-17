###### Class org.eclipse.jgit.notes.NonNoteEntry (org.eclipse.jgit.notes.NonNoteEntry)
.class Lorg/eclipse/jgit/notes/NonNoteEntry;
.super Lorg/eclipse/jgit/lib/ObjectId;
.source "NonNoteEntry.java"


# instance fields
.field private final mode:Lorg/eclipse/jgit/lib/FileMode;

.field private final name:[B

.field next:Lorg/eclipse/jgit/notes/NonNoteEntry;


# direct methods
.method constructor <init>([BLorg/eclipse/jgit/lib/FileMode;Lorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 4

    .line 31
    invoke-direct {p0, p3}, Lorg/eclipse/jgit/lib/ObjectId;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 32
    iput-object p1, p0, Lorg/eclipse/jgit/notes/NonNoteEntry;->name:[B

    .line 33
    iput-object p2, p0, Lorg/eclipse/jgit/notes/NonNoteEntry;->mode:Lorg/eclipse/jgit/lib/FileMode;

    return-void
.end method


# virtual methods
.method format(Lorg/eclipse/jgit/lib/TreeFormatter;)V
    .registers 4

    .line 37
    iget-object v0, p0, Lorg/eclipse/jgit/notes/NonNoteEntry;->name:[B

    iget-object v1, p0, Lorg/eclipse/jgit/notes/NonNoteEntry;->mode:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual {p1, v0, v1, p0}, Lorg/eclipse/jgit/lib/TreeFormatter;->append([BLorg/eclipse/jgit/lib/FileMode;Lorg/eclipse/jgit/lib/AnyObjectId;)V

    return-void
.end method

.method pathCompare([BIILorg/eclipse/jgit/lib/FileMode;)I
    .registers 13

    .line 46
    iget-object v0, p0, Lorg/eclipse/jgit/notes/NonNoteEntry;->name:[B

    const/4 v1, 0x0

    array-length v2, v0

    iget-object v3, p0, Lorg/eclipse/jgit/notes/NonNoteEntry;->mode:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual {v3}, Lorg/eclipse/jgit/lib/FileMode;->getBits()I

    move-result v3

    .line 47
    invoke-virtual {p4}, Lorg/eclipse/jgit/lib/FileMode;->getBits()I

    move-result v7

    move-object v4, p1

    move v5, p2

    move v6, p3

    .line 45
    invoke-static/range {v0 .. v7}, Lorg/eclipse/jgit/util/Paths;->compare([BIII[BIII)I

    move-result p1

    return p1
.end method

.method treeEntrySize()I
    .registers 3

    .line 41
    iget-object v0, p0, Lorg/eclipse/jgit/notes/NonNoteEntry;->mode:Lorg/eclipse/jgit/lib/FileMode;

    iget-object v1, p0, Lorg/eclipse/jgit/notes/NonNoteEntry;->name:[B

    array-length v1, v1

    invoke-static {v0, v1}, Lorg/eclipse/jgit/lib/TreeFormatter;->entrySize(Lorg/eclipse/jgit/lib/FileMode;I)I

    move-result v0

    return v0
.end method
