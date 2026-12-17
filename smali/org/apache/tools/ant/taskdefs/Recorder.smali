###### Class org.apache.tools.ant.taskdefs.Recorder (org.apache.tools.ant.taskdefs.Recorder)
.class public Lorg/apache/tools/ant/taskdefs/Recorder;
.super Lorg/apache/tools/ant/Task;
.source "Recorder.java"

# interfaces
.implements Lorg/apache/tools/ant/SubBuildListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/taskdefs/Recorder$ActionChoices;,
        Lorg/apache/tools/ant/taskdefs/Recorder$VerbosityLevelChoices;
    }
.end annotation


# static fields
.field private static recorderEntries:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/apache/tools/ant/taskdefs/RecorderEntry;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private append:Ljava/lang/Boolean;

.field private emacsMode:Z

.field private filename:Ljava/lang/String;

.field private loglevel:I

.field private start:Ljava/lang/Boolean;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 70
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    sput-object v0, Lorg/apache/tools/ant/taskdefs/Recorder;->recorderEntries:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 49
    invoke-direct {p0}, Lorg/apache/tools/ant/Task;-><init>()V

    const/4 v0, 0x0

    .line 55
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Recorder;->filename:Ljava/lang/String;

    .line 59
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Recorder;->append:Ljava/lang/Boolean;

    .line 64
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Recorder;->start:Ljava/lang/Boolean;

    const/4 v0, -0x1

    .line 66
    iput v0, p0, Lorg/apache/tools/ant/taskdefs/Recorder;->loglevel:I

    const/4 v0, 0x0

    .line 68
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Recorder;->emacsMode:Z

    return-void
.end method

.method private cleanup()V
    .registers 3

    .line 319
    sget-object v0, Lorg/apache/tools/ant/taskdefs/Recorder;->recorderEntries:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    new-instance v1, Lorg/apache/tools/ant/taskdefs/Recorder$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lorg/apache/tools/ant/taskdefs/Recorder$$ExternalSyntheticLambda0;-><init>(Lorg/apache/tools/ant/taskdefs/Recorder;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->removeIf(Ljava/util/function/Predicate;)Z

    .line 320
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Recorder;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/apache/tools/ant/Project;->removeBuildListener(Lorg/apache/tools/ant/BuildListener;)V

    return-void
.end method


# virtual methods
.method public buildFinished(Lorg/apache/tools/ant/BuildEvent;)V
    .registers 2

    .line 298
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Recorder;->cleanup()V

    return-void
.end method

.method public buildStarted(Lorg/apache/tools/ant/BuildEvent;)V
    .registers 2

    return-void
.end method

.method public execute()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 157
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Recorder;->filename:Ljava/lang/String;

    if-eqz v0, :cond_4d

    .line 161
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Recorder;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setting a recorder for name "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Recorder;->filename:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x4

    invoke-virtual {v0, v1, v2}, Lorg/apache/tools/ant/Project;->log(Ljava/lang/String;I)V

    .line 165
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Recorder;->filename:Ljava/lang/String;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Recorder;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/Recorder;->getRecorder(Ljava/lang/String;Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/taskdefs/RecorderEntry;

    move-result-object v0

    .line 167
    iget v1, p0, Lorg/apache/tools/ant/taskdefs/Recorder;->loglevel:I

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->setMessageOutputLevel(I)V

    .line 168
    iget-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/Recorder;->emacsMode:Z

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->setEmacsMode(Z)V

    .line 169
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Recorder;->start:Ljava/lang/Boolean;

    if-eqz v1, :cond_4c

    .line 170
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_44

    .line 171
    invoke-virtual {v0}, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->reopenFile()V

    .line 172
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Recorder;->start:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->setRecordState(Ljava/lang/Boolean;)V

    goto :goto_4c

    .line 174
    :cond_44
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Recorder;->start:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->setRecordState(Ljava/lang/Boolean;)V

    .line 175
    invoke-virtual {v0}, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->closeFile()V

    :cond_4c
    :goto_4c
    return-void

    .line 158
    :cond_4d
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "No filename specified"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected getRecorder(Ljava/lang/String;Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/taskdefs/RecorderEntry;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 218
    sget-object v0, Lorg/apache/tools/ant/taskdefs/Recorder;->recorderEntries:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/taskdefs/RecorderEntry;

    if-nez v0, :cond_27

    .line 222
    new-instance v0, Lorg/apache/tools/ant/taskdefs/RecorderEntry;

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/taskdefs/RecorderEntry;-><init>(Ljava/lang/String;)V

    .line 224
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Recorder;->append:Ljava/lang/Boolean;

    if-nez v1, :cond_18

    const/4 v1, 0x0

    .line 225
    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->openFile(Z)V

    goto :goto_1f

    .line 227
    :cond_18
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->openFile(Z)V

    .line 229
    :goto_1f
    invoke-virtual {v0, p2}, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->setProject(Lorg/apache/tools/ant/Project;)V

    .line 230
    sget-object p2, Lorg/apache/tools/ant/taskdefs/Recorder;->recorderEntries:Ljava/util/Map;

    invoke-interface {p2, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_27
    return-object v0
.end method

.method public init()V
    .registers 2

    .line 81
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Recorder;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/apache/tools/ant/Project;->addBuildListener(Lorg/apache/tools/ant/BuildListener;)V

    return-void
.end method

.method synthetic lambda$cleanup$0$org-apache-tools-ant-taskdefs-Recorder(Ljava/util/Map$Entry;)Z
    .registers 3

    .line 319
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/apache/tools/ant/taskdefs/RecorderEntry;

    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/RecorderEntry;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object p1

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Recorder;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    if-ne p1, v0, :cond_12

    const/4 p1, 0x1

    goto :goto_13

    :cond_12
    const/4 p1, 0x0

    :goto_13
    return p1
.end method

.method public messageLogged(Lorg/apache/tools/ant/BuildEvent;)V
    .registers 2

    return-void
.end method

.method public setAction(Lorg/apache/tools/ant/taskdefs/Recorder$ActionChoices;)V
    .registers 3

    .line 104
    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/Recorder$ActionChoices;->getValue()Ljava/lang/String;

    move-result-object p1

    const-string v0, "start"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_11

    .line 105
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Recorder;->start:Ljava/lang/Boolean;

    goto :goto_15

    .line 107
    :cond_11
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Recorder;->start:Ljava/lang/Boolean;

    :goto_15
    return-void
.end method

.method public setAppend(Z)V
    .registers 2

    if-eqz p1, :cond_5

    .line 117
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto :goto_7

    :cond_5
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    :goto_7
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Recorder;->append:Ljava/lang/Boolean;

    return-void
.end method

.method public setEmacsMode(Z)V
    .registers 2

    .line 126
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Recorder;->emacsMode:Z

    return-void
.end method

.method public setLogLevel(Lorg/apache/tools/ant/types/LogLevel;)V
    .registers 2

    .line 146
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/LogLevel;->getLevel()I

    move-result p1

    iput p1, p0, Lorg/apache/tools/ant/taskdefs/Recorder;->loglevel:I

    return-void
.end method

.method public setLoglevel(Lorg/apache/tools/ant/taskdefs/Recorder$VerbosityLevelChoices;)V
    .registers 2

    .line 136
    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/Recorder$VerbosityLevelChoices;->getLevel()I

    move-result p1

    iput p1, p0, Lorg/apache/tools/ant/taskdefs/Recorder;->loglevel:I

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .registers 2

    .line 94
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Recorder;->filename:Ljava/lang/String;

    return-void
.end method

.method public subBuildFinished(Lorg/apache/tools/ant/BuildEvent;)V
    .registers 3

    .line 308
    invoke-virtual {p1}, Lorg/apache/tools/ant/BuildEvent;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object p1

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Recorder;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    if-ne p1, v0, :cond_d

    .line 309
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Recorder;->cleanup()V

    :cond_d
    return-void
.end method

.method public subBuildStarted(Lorg/apache/tools/ant/BuildEvent;)V
    .registers 2

    return-void
.end method

.method public targetFinished(Lorg/apache/tools/ant/BuildEvent;)V
    .registers 2

    return-void
.end method

.method public targetStarted(Lorg/apache/tools/ant/BuildEvent;)V
    .registers 2

    return-void
.end method

.method public taskFinished(Lorg/apache/tools/ant/BuildEvent;)V
    .registers 2

    return-void
.end method

.method public taskStarted(Lorg/apache/tools/ant/BuildEvent;)V
    .registers 2

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.Recorder.ActionChoices (org.apache.tools.ant.taskdefs.Recorder$ActionChoices)
.class public Lorg/apache/tools/ant/taskdefs/Recorder$ActionChoices;
.super Lorg/apache/tools/ant/types/EnumeratedAttribute;
.source "Recorder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/Recorder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ActionChoices"
.end annotation


# static fields
.field private static final VALUES:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const-string v0, "start"

    const-string v1, "stop"

    .line 188
    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/taskdefs/Recorder$ActionChoices;->VALUES:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 187
    invoke-direct {p0}, Lorg/apache/tools/ant/types/EnumeratedAttribute;-><init>()V

    return-void
.end method


# virtual methods
.method public getValues()[Ljava/lang/String;
    .registers 2

    .line 195
    sget-object v0, Lorg/apache/tools/ant/taskdefs/Recorder$ActionChoices;->VALUES:[Ljava/lang/String;

    return-object v0
.end method

###### Class org.apache.tools.ant.taskdefs.Recorder.VerbosityLevelChoices (org.apache.tools.ant.taskdefs.Recorder$VerbosityLevelChoices)
.class public Lorg/apache/tools/ant/taskdefs/Recorder$VerbosityLevelChoices;
.super Lorg/apache/tools/ant/types/LogLevel;
.source "Recorder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/Recorder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "VerbosityLevelChoices"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 204
    invoke-direct {p0}, Lorg/apache/tools/ant/types/LogLevel;-><init>()V

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.Recorder$$ExternalSyntheticLambda0 (org.apache.tools.ant.taskdefs.Recorder$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/Recorder$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lorg/apache/tools/ant/taskdefs/Recorder;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/tools/ant/taskdefs/Recorder;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Recorder$$ExternalSyntheticLambda0;->f$0:Lorg/apache/tools/ant/taskdefs/Recorder;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 3

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Recorder$$ExternalSyntheticLambda0;->f$0:Lorg/apache/tools/ant/taskdefs/Recorder;

    check-cast p1, Ljava/util/Map$Entry;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/taskdefs/Recorder;->lambda$cleanup$0$org-apache-tools-ant-taskdefs-Recorder(Ljava/util/Map$Entry;)Z

    move-result p1

    return p1
.end method
