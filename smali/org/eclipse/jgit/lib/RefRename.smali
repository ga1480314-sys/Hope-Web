###### Class org.eclipse.jgit.lib.RefRename (org.eclipse.jgit.lib.RefRename)
.class public abstract Lorg/eclipse/jgit/lib/RefRename;
.super Ljava/lang/Object;
.source "RefRename.java"


# instance fields
.field protected final destination:Lorg/eclipse/jgit/lib/RefUpdate;

.field private result:Lorg/eclipse/jgit/lib/RefUpdate$Result;

.field protected final source:Lorg/eclipse/jgit/lib/RefUpdate;


# direct methods
.method protected constructor <init>(Lorg/eclipse/jgit/lib/RefUpdate;Lorg/eclipse/jgit/lib/RefUpdate;)V
    .registers 5

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    sget-object v0, Lorg/eclipse/jgit/lib/RefUpdate$Result;->NOT_ATTEMPTED:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    iput-object v0, p0, Lorg/eclipse/jgit/lib/RefRename;->result:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    .line 44
    iput-object p1, p0, Lorg/eclipse/jgit/lib/RefRename;->source:Lorg/eclipse/jgit/lib/RefUpdate;

    .line 45
    iput-object p2, p0, Lorg/eclipse/jgit/lib/RefRename;->destination:Lorg/eclipse/jgit/lib/RefUpdate;

    .line 48
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/RefUpdate;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "refs/heads/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_24

    .line 49
    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/RefUpdate;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_24

    const-string v0, "Branch: "

    goto :goto_26

    :cond_24
    const-string v0, ""

    .line 51
    :goto_26
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, "renamed "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 52
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/RefUpdate;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/eclipse/jgit/lib/Repository;->shortenRefName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " to "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 53
    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/RefUpdate;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lorg/eclipse/jgit/lib/Repository;->shortenRefName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 51
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/lib/RefRename;->setRefLogMessage(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public disableRefLog()V
    .registers 4

    .line 108
    iget-object v0, p0, Lorg/eclipse/jgit/lib/RefRename;->destination:Lorg/eclipse/jgit/lib/RefUpdate;

    const-string v1, ""

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/eclipse/jgit/lib/RefUpdate;->setRefLogMessage(Ljava/lang/String;Z)V

    return-void
.end method

.method protected abstract doRename()Lorg/eclipse/jgit/lib/RefUpdate$Result;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public getRefLogIdent()Lorg/eclipse/jgit/lib/PersonIdent;
    .registers 2

    .line 62
    iget-object v0, p0, Lorg/eclipse/jgit/lib/RefRename;->destination:Lorg/eclipse/jgit/lib/RefUpdate;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/RefUpdate;->getRefLogIdent()Lorg/eclipse/jgit/lib/PersonIdent;

    move-result-object v0

    return-object v0
.end method

.method public getRefLogMessage()Ljava/lang/String;
    .registers 2

    .line 88
    iget-object v0, p0, Lorg/eclipse/jgit/lib/RefRename;->destination:Lorg/eclipse/jgit/lib/RefUpdate;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/RefUpdate;->getRefLogMessage()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getResult()Lorg/eclipse/jgit/lib/RefUpdate$Result;
    .registers 2

    .line 117
    iget-object v0, p0, Lorg/eclipse/jgit/lib/RefRename;->result:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    return-object v0
.end method

.method protected needToUpdateHEAD()Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 154
    iget-object v0, p0, Lorg/eclipse/jgit/lib/RefRename;->source:Lorg/eclipse/jgit/lib/RefUpdate;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/RefUpdate;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object v0

    const-string v1, "HEAD"

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/RefDatabase;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    if-eqz v0, :cond_27

    .line 155
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->isSymbolic()Z

    move-result v1

    if-eqz v1, :cond_27

    .line 156
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getTarget()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    .line 157
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lorg/eclipse/jgit/lib/RefRename;->source:Lorg/eclipse/jgit/lib/RefUpdate;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0

    :cond_27
    const/4 v0, 0x0

    return v0
.end method

.method public rename()Lorg/eclipse/jgit/lib/RefUpdate$Result;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 128
    :try_start_0
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/RefRename;->doRename()Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/lib/RefRename;->result:Lorg/eclipse/jgit/lib/RefUpdate$Result;
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    :catch_7
    move-exception v0

    .line 131
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->IO_FAILURE:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    iput-object v1, p0, Lorg/eclipse/jgit/lib/RefRename;->result:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    .line 132
    throw v0
.end method

.method public setRefLogIdent(Lorg/eclipse/jgit/lib/PersonIdent;)V
    .registers 3

    .line 78
    iget-object v0, p0, Lorg/eclipse/jgit/lib/RefRename;->destination:Lorg/eclipse/jgit/lib/RefUpdate;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/RefUpdate;->setRefLogIdent(Lorg/eclipse/jgit/lib/PersonIdent;)V

    return-void
.end method

.method public setRefLogMessage(Ljava/lang/String;)V
    .registers 4

    if-nez p1, :cond_6

    .line 99
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/RefRename;->disableRefLog()V

    goto :goto_c

    .line 101
    :cond_6
    iget-object v0, p0, Lorg/eclipse/jgit/lib/RefRename;->destination:Lorg/eclipse/jgit/lib/RefUpdate;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lorg/eclipse/jgit/lib/RefUpdate;->setRefLogMessage(Ljava/lang/String;Z)V

    :goto_c
    return-void
.end method
