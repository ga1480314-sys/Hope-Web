###### Class org.apache.tools.ant.taskdefs.optional.clearcase.CCRmtype (org.apache.tools.ant.taskdefs.optional.clearcase.CCRmtype)
.class public Lorg/apache/tools/ant/taskdefs/optional/clearcase/CCRmtype;
.super Lorg/apache/tools/ant/taskdefs/optional/clearcase/ClearCase;
.source "CCRmtype.java"


# static fields
.field public static final FLAG_COMMENT:Ljava/lang/String; = "-c"

.field public static final FLAG_COMMENTFILE:Ljava/lang/String; = "-cfile"

.field public static final FLAG_FORCE:Ljava/lang/String; = "-force"

.field public static final FLAG_IGNORE:Ljava/lang/String; = "-ignore"

.field public static final FLAG_NOCOMMENT:Ljava/lang/String; = "-nc"

.field public static final FLAG_RMALL:Ljava/lang/String; = "-rmall"


# instance fields
.field private mCfile:Ljava/lang/String;

.field private mComment:Ljava/lang/String;

.field private mIgnore:Z

.field private mRmall:Z

.field private mTypeKind:Ljava/lang/String;

.field private mTypeName:Ljava/lang/String;

.field private mVOB:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 89
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/optional/clearcase/ClearCase;-><init>()V

    const/4 v0, 0x0

    .line 115
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/clearcase/CCRmtype;->mTypeKind:Ljava/lang/String;

    .line 116
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/clearcase/CCRmtype;->mTypeName:Ljava/lang/String;

    .line 117
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/clearcase/CCRmtype;->mVOB:Ljava/lang/String;

    .line 118
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/clearcase/CCRmtype;->mComment:Ljava/lang/String;

    .line 119
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/clearcase/CCRmtype;->mCfile:Ljava/lang/String;

    const/4 v0, 0x0

    .line 120
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/optional/clearcase/CCRmtype;->mRmall:Z

    .line 121
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/optional/clearcase/CCRmtype;->mIgnore:Z

    return-void
.end method

.method private checkOptions(Lorg/apache/tools/ant/types/Commandline;)V
    .registers 4

    .line 165
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/optional/clearcase/CCRmtype;->getIgnore()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 167
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Commandline;->createArgument()Lorg/apache/tools/ant/types/Commandline$Argument;

    move-result-object v0

    const-string v1, "-ignore"

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/Commandline$Argument;->setValue(Ljava/lang/String;)V

    .line 169
    :cond_f
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/optional/clearcase/CCRmtype;->getRmAll()Z

    move-result v0

    if-eqz v0, :cond_27

    .line 171
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Commandline;->createArgument()Lorg/apache/tools/ant/types/Commandline$Argument;

    move-result-object v0

    const-string v1, "-rmall"

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/Commandline$Argument;->setValue(Ljava/lang/String;)V

    .line 172
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Commandline;->createArgument()Lorg/apache/tools/ant/types/Commandline$Argument;

    move-result-object v0

    const-string v1, "-force"

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/Commandline$Argument;->setValue(Ljava/lang/String;)V

    .line 174
    :cond_27
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/optional/clearcase/CCRmtype;->getComment()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_31

    .line 176
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/taskdefs/optional/clearcase/CCRmtype;->getCommentCommand(Lorg/apache/tools/ant/types/Commandline;)V

    goto :goto_44

    .line 177
    :cond_31
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/optional/clearcase/CCRmtype;->getCommentFile()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3b

    .line 179
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/taskdefs/optional/clearcase/CCRmtype;->getCommentFileCommand(Lorg/apache/tools/ant/types/Commandline;)V

    goto :goto_44

    .line 181
    :cond_3b
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Commandline;->createArgument()Lorg/apache/tools/ant/types/Commandline$Argument;

    move-result-object v0

    const-string v1, "-nc"

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/Commandline$Argument;->setValue(Ljava/lang/String;)V

    .line 185
    :goto_44
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Commandline;->createArgument()Lorg/apache/tools/ant/types/Commandline$Argument;

    move-result-object p1

    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/optional/clearcase/CCRmtype;->getTypeSpecifier()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/apache/tools/ant/types/Commandline$Argument;->setValue(Ljava/lang/String;)V

    return-void
.end method

.method private getCommentCommand(Lorg/apache/tools/ant/types/Commandline;)V
    .registers 4

    .line 339
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/optional/clearcase/CCRmtype;->getComment()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1a

    .line 345
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Commandline;->createArgument()Lorg/apache/tools/ant/types/Commandline$Argument;

    move-result-object v0

    const-string v1, "-c"

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/Commandline$Argument;->setValue(Ljava/lang/String;)V

    .line 346
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Commandline;->createArgument()Lorg/apache/tools/ant/types/Commandline$Argument;

    move-result-object p1

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/optional/clearcase/CCRmtype;->getComment()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/apache/tools/ant/types/Commandline$Argument;->setValue(Ljava/lang/String;)V

    :cond_1a
    return-void
.end method

.method private getCommentFileCommand(Lorg/apache/tools/ant/types/Commandline;)V
    .registers 4

    .line 357
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/optional/clearcase/CCRmtype;->getCommentFile()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1a

    .line 363
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Commandline;->createArgument()Lorg/apache/tools/ant/types/Commandline$Argument;

    move-result-object v0

    const-string v1, "-cfile"

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/Commandline$Argument;->setValue(Ljava/lang/String;)V

    .line 364
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Commandline;->createArgument()Lorg/apache/tools/ant/types/Commandline$Argument;

    move-result-object p1

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/optional/clearcase/CCRmtype;->getCommentFile()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/apache/tools/ant/types/Commandline$Argument;->setValue(Ljava/lang/String;)V

    :cond_1a
    return-void
.end method

.method private getTypeSpecifier()Ljava/lang/String;
    .registers 4

    .line 321
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/optional/clearcase/CCRmtype;->getTypeKind()Ljava/lang/String;

    move-result-object v0

    .line 322
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/optional/clearcase/CCRmtype;->getTypeName()Ljava/lang/String;

    move-result-object v1

    .line 325
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ":"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 326
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/optional/clearcase/CCRmtype;->getVOB()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_40

    .line 327
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "@"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/optional/clearcase/CCRmtype;->getVOB()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_40
    return-object v0
.end method


# virtual methods
.method public execute()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 132
    new-instance v0, Lorg/apache/tools/ant/types/Commandline;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/Commandline;-><init>()V

    .line 135
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/optional/clearcase/CCRmtype;->getTypeKind()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_78

    .line 138
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/optional/clearcase/CCRmtype;->getTypeName()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_70

    .line 145
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/optional/clearcase/CCRmtype;->getClearToolCommand()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/Commandline;->setExecutable(Ljava/lang/String;)V

    .line 146
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Commandline;->createArgument()Lorg/apache/tools/ant/types/Commandline$Argument;

    move-result-object v1

    const-string v2, "rmtype"

    invoke-virtual {v1, v2}, Lorg/apache/tools/ant/types/Commandline$Argument;->setValue(Ljava/lang/String;)V

    .line 148
    invoke-direct {p0, v0}, Lorg/apache/tools/ant/taskdefs/optional/clearcase/CCRmtype;->checkOptions(Lorg/apache/tools/ant/types/Commandline;)V

    .line 150
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/optional/clearcase/CCRmtype;->getFailOnErr()Z

    move-result v1

    if-nez v1, :cond_45

    .line 151
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/optional/clearcase/CCRmtype;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Ignoring any errors that occur for: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 152
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/optional/clearcase/CCRmtype;->getTypeSpecifier()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x3

    .line 151
    invoke-virtual {v1, v2, v3}, Lorg/apache/tools/ant/Project;->log(Ljava/lang/String;I)V

    .line 154
    :cond_45
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/taskdefs/optional/clearcase/CCRmtype;->run(Lorg/apache/tools/ant/types/Commandline;)I

    move-result v1

    .line 155
    invoke-static {v1}, Lorg/apache/tools/ant/taskdefs/Execute;->isFailure(I)Z

    move-result v1

    if-eqz v1, :cond_6f

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/optional/clearcase/CCRmtype;->getFailOnErr()Z

    move-result v1

    if-nez v1, :cond_56

    goto :goto_6f

    .line 156
    :cond_56
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Failed executing: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 157
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/optional/clearcase/CCRmtype;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v1

    :cond_6f
    :goto_6f
    return-void

    .line 139
    :cond_70
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Required attribute TypeName not specified"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 136
    :cond_78
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Required attribute TypeKind not specified"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getComment()Ljava/lang/String;
    .registers 2

    .line 239
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/clearcase/CCRmtype;->mComment:Ljava/lang/String;

    return-object v0
.end method

.method public getCommentFile()Ljava/lang/String;
    .registers 2

    .line 257
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/clearcase/CCRmtype;->mCfile:Ljava/lang/String;

    return-object v0
.end method

.method public getIgnore()Z
    .registers 2

    .line 203
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/optional/clearcase/CCRmtype;->mIgnore:Z

    return v0
.end method

.method public getRmAll()Z
    .registers 2

    .line 221
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/optional/clearcase/CCRmtype;->mRmall:Z

    return v0
.end method

.method public getTypeKind()Ljava/lang/String;
    .registers 2

    .line 275
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/clearcase/CCRmtype;->mTypeKind:Ljava/lang/String;

    return-object v0
.end method

.method public getTypeName()Ljava/lang/String;
    .registers 2

    .line 293
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/clearcase/CCRmtype;->mTypeName:Ljava/lang/String;

    return-object v0
.end method

.method public getVOB()Ljava/lang/String;
    .registers 2

    .line 311
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/clearcase/CCRmtype;->mVOB:Ljava/lang/String;

    return-object v0
.end method

.method public setComment(Ljava/lang/String;)V
    .registers 2

    .line 230
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/optional/clearcase/CCRmtype;->mComment:Ljava/lang/String;

    return-void
.end method

.method public setCommentFile(Ljava/lang/String;)V
    .registers 2

    .line 248
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/optional/clearcase/CCRmtype;->mCfile:Ljava/lang/String;

    return-void
.end method

.method public setIgnore(Z)V
    .registers 2

    .line 194
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/optional/clearcase/CCRmtype;->mIgnore:Z

    return-void
.end method

.method public setRmAll(Z)V
    .registers 2

    .line 212
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/optional/clearcase/CCRmtype;->mRmall:Z

    return-void
.end method

.method public setTypeKind(Ljava/lang/String;)V
    .registers 2

    .line 266
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/optional/clearcase/CCRmtype;->mTypeKind:Ljava/lang/String;

    return-void
.end method

.method public setTypeName(Ljava/lang/String;)V
    .registers 2

    .line 284
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/optional/clearcase/CCRmtype;->mTypeName:Ljava/lang/String;

    return-void
.end method

.method public setVOB(Ljava/lang/String;)V
    .registers 2

    .line 302
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/optional/clearcase/CCRmtype;->mVOB:Ljava/lang/String;

    return-void
.end method
