###### Class org.eclipse.jgit.api.RenameBranchCommand (org.eclipse.jgit.api.RenameBranchCommand)
.class public Lorg/eclipse/jgit/api/RenameBranchCommand;
.super Lorg/eclipse/jgit/api/GitCommand;
.source "RenameBranchCommand.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/api/GitCommand<",
        "Lorg/eclipse/jgit/lib/Ref;",
        ">;"
    }
.end annotation


# instance fields
.field private newName:Ljava/lang/String;

.field private oldName:Ljava/lang/String;


# direct methods
.method protected constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 2

    .line 55
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/GitCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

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
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/RenameBranchCommand;->call()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    return-object v0
.end method

.method public call()Lorg/eclipse/jgit/lib/Ref;
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;,
            Lorg/eclipse/jgit/api/errors/RefNotFoundException;,
            Lorg/eclipse/jgit/api/errors/InvalidRefNameException;,
            Lorg/eclipse/jgit/api/errors/RefAlreadyExistsException;,
            Lorg/eclipse/jgit/api/errors/DetachedHeadException;
        }
    .end annotation

    const-string v0, "branch"

    .line 62
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/RenameBranchCommand;->checkCallable()V

    .line 64
    iget-object v1, p0, Lorg/eclipse/jgit/api/RenameBranchCommand;->newName:Ljava/lang/String;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_1c6

    .line 71
    :try_start_b
    iget-object v1, p0, Lorg/eclipse/jgit/api/RenameBranchCommand;->oldName:Ljava/lang/String;
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_d} :catch_1bb

    const-string v4, "refs/remotes/"

    const-string v5, "refs/heads/"

    if-eqz v1, :cond_91

    .line 79
    :try_start_13
    iget-object v1, p0, Lorg/eclipse/jgit/api/RenameBranchCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    iget-object v6, p0, Lorg/eclipse/jgit/api/RenameBranchCommand;->oldName:Ljava/lang/String;

    invoke-virtual {v1, v6}, Lorg/eclipse/jgit/lib/Repository;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v1

    if-nez v1, :cond_8c

    .line 81
    iget-object v1, p0, Lorg/eclipse/jgit/api/RenameBranchCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, p0, Lorg/eclipse/jgit/api/RenameBranchCommand;->oldName:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Lorg/eclipse/jgit/lib/Repository;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v1

    .line 82
    iget-object v6, p0, Lorg/eclipse/jgit/api/RenameBranchCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v8, p0, Lorg/eclipse/jgit/api/RenameBranchCommand;->oldName:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lorg/eclipse/jgit/lib/Repository;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v6

    if-eqz v1, :cond_70

    if-nez v6, :cond_4c

    goto :goto_70

    .line 84
    :cond_4c
    new-instance v0, Lorg/eclipse/jgit/api/errors/RefNotFoundException;

    .line 85
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->renameBranchFailedAmbiguous:Ljava/lang/String;

    const/4 v5, 0x3

    new-array v5, v5, [Ljava/lang/Object;

    .line 86
    iget-object v7, p0, Lorg/eclipse/jgit/api/RenameBranchCommand;->oldName:Ljava/lang/String;

    aput-object v7, v5, v3

    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v5, v2

    invoke-interface {v6}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v5, v2

    .line 84
    invoke-static {v4, v5}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/errors/RefNotFoundException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_70
    :goto_70
    if-nez v1, :cond_8c

    if-eqz v6, :cond_76

    move-object v1, v6

    goto :goto_8c

    .line 91
    :cond_76
    new-instance v0, Lorg/eclipse/jgit/api/errors/RefNotFoundException;

    .line 92
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->refNotResolved:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    iget-object v4, p0, Lorg/eclipse/jgit/api/RenameBranchCommand;->oldName:Ljava/lang/String;

    aput-object v4, v2, v3

    .line 91
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/errors/RefNotFoundException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 96
    :cond_8c
    :goto_8c
    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v1

    goto :goto_9f

    .line 98
    :cond_91
    iget-object v1, p0, Lorg/eclipse/jgit/api/RenameBranchCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/Repository;->getFullBranch()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1af

    .line 103
    invoke-static {v1}, Lorg/eclipse/jgit/lib/ObjectId;->isId(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_1a9

    .line 107
    :goto_9f
    invoke-virtual {v1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_b5

    .line 108
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lorg/eclipse/jgit/api/RenameBranchCommand;->newName:Ljava/lang/String;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_ca

    .line 109
    :cond_b5
    invoke-virtual {v1, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_195

    .line 110
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, p0, Lorg/eclipse/jgit/api/RenameBranchCommand;->newName:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 117
    :goto_ca
    invoke-static {v4}, Lorg/eclipse/jgit/lib/Repository;->isValidRefName(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_181

    .line 121
    iget-object v6, p0, Lorg/eclipse/jgit/api/RenameBranchCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v6, v4}, Lorg/eclipse/jgit/lib/Repository;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v6

    if-nez v6, :cond_16d

    .line 125
    iget-object v6, p0, Lorg/eclipse/jgit/api/RenameBranchCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v6, v1, v4}, Lorg/eclipse/jgit/lib/Repository;->renameRef(Ljava/lang/String;Ljava/lang/String;)Lorg/eclipse/jgit/lib/RefRename;

    move-result-object v6

    .line 126
    invoke-virtual {v6}, Lorg/eclipse/jgit/lib/RefRename;->rename()Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object v6

    .line 128
    invoke-virtual {p0, v3}, Lorg/eclipse/jgit/api/RenameBranchCommand;->setCallable(Z)V

    .line 130
    sget-object v7, Lorg/eclipse/jgit/lib/RefUpdate$Result;->RENAMED:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    if-ne v7, v6, :cond_155

    .line 135
    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_140

    const/16 v2, 0xb

    .line 136
    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 138
    iget-object v2, p0, Lorg/eclipse/jgit/api/RenameBranchCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v2

    .line 140
    invoke-virtual {v2, v0, v1}, Lorg/eclipse/jgit/lib/StoredConfig;->getNames(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_103
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_110

    .line 167
    invoke-virtual {v2, v0, v1}, Lorg/eclipse/jgit/lib/StoredConfig;->unsetSection(Ljava/lang/String;Ljava/lang/String;)V

    .line 169
    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/StoredConfig;->save()V

    goto :goto_140

    .line 140
    :cond_110
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 142
    invoke-virtual {v2, v0, v1, v6}, Lorg/eclipse/jgit/lib/StoredConfig;->getStringList(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    .line 145
    array-length v8, v7

    if-nez v8, :cond_11e

    goto :goto_103

    .line 151
    :cond_11e
    iget-object v8, p0, Lorg/eclipse/jgit/api/RenameBranchCommand;->newName:Ljava/lang/String;

    .line 150
    invoke-virtual {v2, v0, v8, v6}, Lorg/eclipse/jgit/lib/StoredConfig;->getStringList(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    .line 153
    array-length v9, v8

    if-lez v9, :cond_136

    .line 154
    array-length v9, v7

    .line 155
    array-length v10, v8

    add-int/2addr v9, v10

    .line 154
    new-array v9, v9, [Ljava/lang/String;

    .line 157
    array-length v10, v8

    .line 156
    invoke-static {v8, v3, v9, v3, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 158
    array-length v8, v8

    .line 159
    array-length v10, v7

    .line 158
    invoke-static {v7, v3, v9, v8, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object v7, v9

    .line 164
    :cond_136
    iget-object v8, p0, Lorg/eclipse/jgit/api/RenameBranchCommand;->newName:Ljava/lang/String;

    .line 165
    invoke-static {v7}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v7

    .line 163
    invoke-virtual {v2, v0, v8, v6, v7}, Lorg/eclipse/jgit/lib/StoredConfig;->setStringList(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    goto :goto_103

    .line 172
    :cond_140
    :goto_140
    iget-object v0, p0, Lorg/eclipse/jgit/api/RenameBranchCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0, v4}, Lorg/eclipse/jgit/lib/Repository;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    if-eqz v0, :cond_149

    return-object v0

    .line 174
    :cond_149
    new-instance v0, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 175
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->renameBranchFailedUnknownReason:Ljava/lang/String;

    .line 174
    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 131
    :cond_155
    new-instance v0, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 132
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->renameBranchUnexpectedResult:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    .line 133
    invoke-virtual {v6}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->name()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    .line 131
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 122
    :cond_16d
    new-instance v0, Lorg/eclipse/jgit/api/errors/RefAlreadyExistsException;

    .line 123
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->refAlreadyExists1:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v4, v2, v3

    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 122
    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/errors/RefAlreadyExistsException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 118
    :cond_181
    new-instance v0, Lorg/eclipse/jgit/api/errors/InvalidRefNameException;

    .line 119
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->branchNameInvalid:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v4, v2, v3

    .line 118
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/errors/InvalidRefNameException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 112
    :cond_195
    new-instance v0, Lorg/eclipse/jgit/api/errors/RefNotFoundException;

    .line 113
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->renameBranchFailedNotABranch:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v1, v2, v3

    .line 112
    invoke-static {v4, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/errors/RefNotFoundException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 104
    :cond_1a9
    new-instance v0, Lorg/eclipse/jgit/api/errors/DetachedHeadException;

    invoke-direct {v0}, Lorg/eclipse/jgit/api/errors/DetachedHeadException;-><init>()V

    throw v0

    .line 100
    :cond_1af
    new-instance v0, Lorg/eclipse/jgit/api/errors/NoHeadException;

    .line 101
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->invalidRepositoryStateNoHead:Ljava/lang/String;

    .line 100
    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/errors/NoHeadException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1bb
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_1bb} :catch_1bb

    :catch_1bb
    move-exception v0

    .line 179
    new-instance v1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 65
    :cond_1c6
    new-instance v0, Lorg/eclipse/jgit/api/errors/InvalidRefNameException;

    .line 66
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->branchNameInvalid:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    const-string v4, "<null>"

    aput-object v4, v2, v3

    .line 65
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/errors/InvalidRefNameException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setNewName(Ljava/lang/String;)Lorg/eclipse/jgit/api/RenameBranchCommand;
    .registers 2

    .line 197
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/RenameBranchCommand;->checkCallable()V

    .line 198
    iput-object p1, p0, Lorg/eclipse/jgit/api/RenameBranchCommand;->newName:Ljava/lang/String;

    return-object p0
.end method

.method public setOldName(Ljava/lang/String;)Lorg/eclipse/jgit/api/RenameBranchCommand;
    .registers 2

    .line 215
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/RenameBranchCommand;->checkCallable()V

    .line 216
    iput-object p1, p0, Lorg/eclipse/jgit/api/RenameBranchCommand;->oldName:Ljava/lang/String;

    return-object p0
.end method
