###### Class org.eclipse.jgit.merge.MergeFormatterPass (org.eclipse.jgit.merge.MergeFormatterPass)
.class Lorg/eclipse/jgit/merge/MergeFormatterPass;
.super Ljava/lang/Object;
.source "MergeFormatterPass.java"


# instance fields
.field private final charset:Ljava/nio/charset/Charset;

.field private lastConflictingName:Ljava/lang/String;

.field private final out:Lorg/eclipse/jgit/merge/EolAwareOutputStream;

.field private final res:Lorg/eclipse/jgit/merge/MergeResult;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/merge/MergeResult<",
            "Lorg/eclipse/jgit/diff/RawText;",
            ">;"
        }
    .end annotation
.end field

.field private final seqName:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final threeWayMerge:Z


# direct methods
.method constructor <init>(Ljava/io/OutputStream;Lorg/eclipse/jgit/merge/MergeResult;Ljava/util/List;Ljava/nio/charset/Charset;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/OutputStream;",
            "Lorg/eclipse/jgit/merge/MergeResult<",
            "Lorg/eclipse/jgit/diff/RawText;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/nio/charset/Charset;",
            ")V"
        }
    .end annotation

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    new-instance v0, Lorg/eclipse/jgit/merge/EolAwareOutputStream;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/merge/EolAwareOutputStream;-><init>(Ljava/io/OutputStream;)V

    iput-object v0, p0, Lorg/eclipse/jgit/merge/MergeFormatterPass;->out:Lorg/eclipse/jgit/merge/EolAwareOutputStream;

    .line 54
    iput-object p2, p0, Lorg/eclipse/jgit/merge/MergeFormatterPass;->res:Lorg/eclipse/jgit/merge/MergeResult;

    .line 55
    iput-object p3, p0, Lorg/eclipse/jgit/merge/MergeFormatterPass;->seqName:Ljava/util/List;

    .line 56
    iput-object p4, p0, Lorg/eclipse/jgit/merge/MergeFormatterPass;->charset:Ljava/nio/charset/Charset;

    .line 57
    invoke-virtual {p2}, Lorg/eclipse/jgit/merge/MergeResult;->getSequences()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const/4 p2, 0x3

    if-ne p1, p2, :cond_1d

    const/4 p1, 0x1

    goto :goto_1e

    :cond_1d
    const/4 p1, 0x0

    :goto_1e
    iput-boolean p1, p0, Lorg/eclipse/jgit/merge/MergeFormatterPass;->threeWayMerge:Z

    return-void
.end method

.method private writeConflictChange(Lorg/eclipse/jgit/merge/MergeChunk;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 111
    iget-object v0, p0, Lorg/eclipse/jgit/merge/MergeFormatterPass;->seqName:Ljava/util/List;

    invoke-virtual {p1}, Lorg/eclipse/jgit/merge/MergeChunk;->getSequenceIndex()I

    move-result p1

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    iput-object p1, p0, Lorg/eclipse/jgit/merge/MergeFormatterPass;->lastConflictingName:Ljava/lang/String;

    .line 112
    iget-boolean p1, p0, Lorg/eclipse/jgit/merge/MergeFormatterPass;->threeWayMerge:Z

    if-eqz p1, :cond_15

    const-string p1, "======="

    goto :goto_26

    :cond_15
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "======= "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 113
    iget-object v0, p0, Lorg/eclipse/jgit/merge/MergeFormatterPass;->lastConflictingName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 112
    :goto_26
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/merge/MergeFormatterPass;->writeln(Ljava/lang/String;)V

    return-void
.end method

.method private writeConflictEnd()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 94
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ">>>>>>> "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/eclipse/jgit/merge/MergeFormatterPass;->lastConflictingName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/merge/MergeFormatterPass;->writeln(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 95
    iput-object v0, p0, Lorg/eclipse/jgit/merge/MergeFormatterPass;->lastConflictingName:Ljava/lang/String;

    return-void
.end method

.method private writeConflictMetadata(Lorg/eclipse/jgit/merge/MergeChunk;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 79
    iget-object v0, p0, Lorg/eclipse/jgit/merge/MergeFormatterPass;->lastConflictingName:Ljava/lang/String;

    if-eqz v0, :cond_f

    .line 80
    invoke-virtual {p1}, Lorg/eclipse/jgit/merge/MergeChunk;->getConflictState()Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;

    move-result-object v0

    sget-object v1, Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;->NEXT_CONFLICTING_RANGE:Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;

    if-eq v0, v1, :cond_f

    .line 82
    invoke-direct {p0}, Lorg/eclipse/jgit/merge/MergeFormatterPass;->writeConflictEnd()V

    .line 84
    :cond_f
    invoke-virtual {p1}, Lorg/eclipse/jgit/merge/MergeChunk;->getConflictState()Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;

    move-result-object v0

    sget-object v1, Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;->FIRST_CONFLICTING_RANGE:Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;

    if-ne v0, v1, :cond_1b

    .line 86
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/merge/MergeFormatterPass;->writeConflictStart(Lorg/eclipse/jgit/merge/MergeChunk;)V

    goto :goto_26

    .line 87
    :cond_1b
    invoke-virtual {p1}, Lorg/eclipse/jgit/merge/MergeChunk;->getConflictState()Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;

    move-result-object v0

    sget-object v1, Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;->NEXT_CONFLICTING_RANGE:Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;

    if-ne v0, v1, :cond_26

    .line 89
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/merge/MergeFormatterPass;->writeConflictChange(Lorg/eclipse/jgit/merge/MergeChunk;)V

    :cond_26
    :goto_26
    return-void
.end method

.method private writeConflictStart(Lorg/eclipse/jgit/merge/MergeChunk;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 99
    iget-object v0, p0, Lorg/eclipse/jgit/merge/MergeFormatterPass;->seqName:Ljava/util/List;

    invoke-virtual {p1}, Lorg/eclipse/jgit/merge/MergeChunk;->getSequenceIndex()I

    move-result p1

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    iput-object p1, p0, Lorg/eclipse/jgit/merge/MergeFormatterPass;->lastConflictingName:Ljava/lang/String;

    .line 100
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "<<<<<<< "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lorg/eclipse/jgit/merge/MergeFormatterPass;->lastConflictingName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/merge/MergeFormatterPass;->writeln(Ljava/lang/String;)V

    return-void
.end method

.method private writeLine(Lorg/eclipse/jgit/diff/RawText;I)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 122
    iget-object v0, p0, Lorg/eclipse/jgit/merge/MergeFormatterPass;->out:Lorg/eclipse/jgit/merge/EolAwareOutputStream;

    invoke-virtual {v0}, Lorg/eclipse/jgit/merge/EolAwareOutputStream;->beginln()V

    .line 123
    iget-object v0, p0, Lorg/eclipse/jgit/merge/MergeFormatterPass;->out:Lorg/eclipse/jgit/merge/EolAwareOutputStream;

    invoke-virtual {p1, v0, p2}, Lorg/eclipse/jgit/diff/RawText;->writeLine(Ljava/io/OutputStream;I)V

    .line 125
    iget-object p1, p0, Lorg/eclipse/jgit/merge/MergeFormatterPass;->out:Lorg/eclipse/jgit/merge/EolAwareOutputStream;

    invoke-virtual {p1}, Lorg/eclipse/jgit/merge/EolAwareOutputStream;->isBeginln()Z

    move-result p1

    if-eqz p1, :cond_19

    .line 126
    iget-object p1, p0, Lorg/eclipse/jgit/merge/MergeFormatterPass;->out:Lorg/eclipse/jgit/merge/EolAwareOutputStream;

    const/16 p2, 0xa

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/merge/EolAwareOutputStream;->write(I)V

    :cond_19
    return-void
.end method

.method private writeln(Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 117
    iget-object v0, p0, Lorg/eclipse/jgit/merge/MergeFormatterPass;->out:Lorg/eclipse/jgit/merge/EolAwareOutputStream;

    invoke-virtual {v0}, Lorg/eclipse/jgit/merge/EolAwareOutputStream;->beginln()V

    .line 118
    iget-object v0, p0, Lorg/eclipse/jgit/merge/MergeFormatterPass;->out:Lorg/eclipse/jgit/merge/EolAwareOutputStream;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p1, "\n"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Lorg/eclipse/jgit/merge/MergeFormatterPass;->charset:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/merge/EolAwareOutputStream;->write([B)V

    return-void
.end method


# virtual methods
.method formatMerge()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 62
    iget-object v0, p0, Lorg/eclipse/jgit/merge/MergeFormatterPass;->res:Lorg/eclipse/jgit/merge/MergeResult;

    invoke-virtual {v0}, Lorg/eclipse/jgit/merge/MergeResult;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1c

    .line 72
    iget-object v0, p0, Lorg/eclipse/jgit/merge/MergeFormatterPass;->lastConflictingName:Ljava/lang/String;

    if-eqz v0, :cond_14

    .line 73
    invoke-direct {p0}, Lorg/eclipse/jgit/merge/MergeFormatterPass;->writeConflictEnd()V

    :cond_14
    if-nez v1, :cond_1b

    .line 75
    iget-object v0, p0, Lorg/eclipse/jgit/merge/MergeFormatterPass;->out:Lorg/eclipse/jgit/merge/EolAwareOutputStream;

    invoke-virtual {v0}, Lorg/eclipse/jgit/merge/EolAwareOutputStream;->beginln()V

    :cond_1b
    return-void

    .line 62
    :cond_1c
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/merge/MergeChunk;

    .line 63
    iget-object v2, p0, Lorg/eclipse/jgit/merge/MergeFormatterPass;->res:Lorg/eclipse/jgit/merge/MergeResult;

    invoke-virtual {v2}, Lorg/eclipse/jgit/merge/MergeResult;->getSequences()Ljava/util/List;

    move-result-object v2

    invoke-virtual {v1}, Lorg/eclipse/jgit/merge/MergeChunk;->getSequenceIndex()I

    move-result v3

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/diff/RawText;

    .line 64
    invoke-direct {p0, v1}, Lorg/eclipse/jgit/merge/MergeFormatterPass;->writeConflictMetadata(Lorg/eclipse/jgit/merge/MergeChunk;)V

    .line 66
    invoke-virtual {v1}, Lorg/eclipse/jgit/merge/MergeChunk;->getBegin()I

    move-result v3

    :goto_39
    invoke-virtual {v1}, Lorg/eclipse/jgit/merge/MergeChunk;->getEnd()I

    move-result v4

    if-lt v3, v4, :cond_44

    .line 68
    invoke-virtual {v2}, Lorg/eclipse/jgit/diff/RawText;->isMissingNewlineAtEnd()Z

    move-result v1

    goto :goto_7

    .line 67
    :cond_44
    invoke-direct {p0, v2, v3}, Lorg/eclipse/jgit/merge/MergeFormatterPass;->writeLine(Lorg/eclipse/jgit/diff/RawText;I)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_39
.end method
