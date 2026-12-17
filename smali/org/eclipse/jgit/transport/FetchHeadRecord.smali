###### Class org.eclipse.jgit.transport.FetchHeadRecord (org.eclipse.jgit.transport.FetchHeadRecord)
.class Lorg/eclipse/jgit/transport/FetchHeadRecord;
.super Ljava/lang/Object;
.source "FetchHeadRecord.java"


# instance fields
.field newValue:Lorg/eclipse/jgit/lib/ObjectId;

.field notForMerge:Z

.field sourceName:Ljava/lang/String;

.field sourceURI:Lorg/eclipse/jgit/transport/URIish;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method write(Ljava/io/Writer;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 36
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FetchHeadRecord;->sourceName:Ljava/lang/String;

    const-string v1, "refs/heads/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 38
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FetchHeadRecord;->sourceName:Ljava/lang/String;

    const/16 v1, 0xb

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "branch"

    goto :goto_43

    .line 39
    :cond_15
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FetchHeadRecord;->sourceName:Ljava/lang/String;

    const-string v1, "refs/tags/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 41
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FetchHeadRecord;->sourceName:Ljava/lang/String;

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "tag"

    goto :goto_43

    .line 42
    :cond_2a
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FetchHeadRecord;->sourceName:Ljava/lang/String;

    const-string v1, "refs/remotes/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3f

    .line 44
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FetchHeadRecord;->sourceName:Ljava/lang/String;

    const/16 v1, 0xd

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "remote branch"

    goto :goto_43

    .line 47
    :cond_3f
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FetchHeadRecord;->sourceName:Ljava/lang/String;

    const-string v1, ""

    .line 50
    :goto_43
    iget-object v2, p0, Lorg/eclipse/jgit/transport/FetchHeadRecord;->newValue:Lorg/eclipse/jgit/lib/ObjectId;

    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    const/16 v2, 0x9

    .line 51
    invoke-virtual {p1, v2}, Ljava/io/Writer;->write(I)V

    .line 52
    iget-boolean v3, p0, Lorg/eclipse/jgit/transport/FetchHeadRecord;->notForMerge:Z

    if-eqz v3, :cond_5a

    const-string v3, "not-for-merge"

    .line 53
    invoke-virtual {p1, v3}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 54
    :cond_5a
    invoke-virtual {p1, v2}, Ljava/io/Writer;->write(I)V

    .line 55
    invoke-virtual {p1, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    const-string v1, " \'"

    .line 56
    invoke-virtual {p1, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 57
    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    const-string v0, "\' of "

    .line 58
    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 59
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FetchHeadRecord;->sourceURI:Lorg/eclipse/jgit/transport/URIish;

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/URIish;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    const-string v0, "\n"

    .line 60
    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-void
.end method
