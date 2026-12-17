###### Class org.apache.tools.ant.taskdefs.Input (org.apache.tools.ant.taskdefs.Input)
.class public Lorg/apache/tools/ant/taskdefs/Input;
.super Lorg/apache/tools/ant/Task;
.source "Input.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/taskdefs/Input$Handler;,
        Lorg/apache/tools/ant/taskdefs/Input$HandlerType;
    }
.end annotation


# instance fields
.field private addproperty:Ljava/lang/String;

.field private defaultvalue:Ljava/lang/String;

.field private handler:Lorg/apache/tools/ant/taskdefs/Input$Handler;

.field private message:Ljava/lang/String;

.field private messageAttribute:Z

.field private validargs:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 42
    invoke-direct {p0}, Lorg/apache/tools/ant/Task;-><init>()V

    const/4 v0, 0x0

    .line 146
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Input;->validargs:Ljava/lang/String;

    const-string v1, ""

    .line 147
    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/Input;->message:Ljava/lang/String;

    .line 148
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Input;->addproperty:Ljava/lang/String;

    .line 149
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Input;->defaultvalue:Ljava/lang/String;

    .line 150
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Input;->handler:Lorg/apache/tools/ant/taskdefs/Input$Handler;

    return-void
.end method


# virtual methods
.method public addText(Ljava/lang/String;)V
    .registers 4

    .line 201
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Input;->messageAttribute:Z

    if-eqz v0, :cond_f

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_f

    return-void

    .line 204
    :cond_f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Input;->message:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Input;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-virtual {v1, p1}, Lorg/apache/tools/ant/Project;->replaceProperties(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Input;->message:Ljava/lang/String;

    return-void
.end method

.method public createHandler()Lorg/apache/tools/ant/taskdefs/Input$Handler;
    .registers 3

    .line 250
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Input;->handler:Lorg/apache/tools/ant/taskdefs/Input$Handler;

    if-nez v0, :cond_c

    .line 254
    new-instance v0, Lorg/apache/tools/ant/taskdefs/Input$Handler;

    invoke-direct {v0, p0}, Lorg/apache/tools/ant/taskdefs/Input$Handler;-><init>(Lorg/apache/tools/ant/taskdefs/Input;)V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Input;->handler:Lorg/apache/tools/ant/taskdefs/Input$Handler;

    return-object v0

    .line 251
    :cond_c
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Cannot define > 1 nested input handler"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public execute()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 213
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Input;->addproperty:Ljava/lang/String;

    if-eqz v0, :cond_39

    .line 214
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Input;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Input;->addproperty:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/Project;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_39

    .line 215
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "skipping "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Input;->getTaskName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " as property "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Input;->addproperty:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " has already been set."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/taskdefs/Input;->log(Ljava/lang/String;)V

    return-void

    .line 221
    :cond_39
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Input;->validargs:Ljava/lang/String;

    if-eqz v0, :cond_4b

    const/16 v1, 0x2c

    .line 222
    invoke-static {v0, v1}, Lorg/apache/tools/ant/util/StringUtils;->split(Ljava/lang/String;I)Ljava/util/Vector;

    move-result-object v0

    .line 223
    new-instance v1, Lorg/apache/tools/ant/input/MultipleChoiceInputRequest;

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Input;->message:Ljava/lang/String;

    invoke-direct {v1, v2, v0}, Lorg/apache/tools/ant/input/MultipleChoiceInputRequest;-><init>(Ljava/lang/String;Ljava/util/Collection;)V

    goto :goto_52

    .line 225
    :cond_4b
    new-instance v1, Lorg/apache/tools/ant/input/InputRequest;

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Input;->message:Ljava/lang/String;

    invoke-direct {v1, v0}, Lorg/apache/tools/ant/input/InputRequest;-><init>(Ljava/lang/String;)V

    .line 227
    :goto_52
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Input;->defaultvalue:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lorg/apache/tools/ant/input/InputRequest;->setDefaultValue(Ljava/lang/String;)V

    .line 229
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Input;->handler:Lorg/apache/tools/ant/taskdefs/Input$Handler;

    if-nez v0, :cond_64

    .line 230
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Input;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/Project;->getInputHandler()Lorg/apache/tools/ant/input/InputHandler;

    move-result-object v0

    goto :goto_68

    .line 231
    :cond_64
    invoke-static {v0}, Lorg/apache/tools/ant/taskdefs/Input$Handler;->access$100(Lorg/apache/tools/ant/taskdefs/Input$Handler;)Lorg/apache/tools/ant/input/InputHandler;

    move-result-object v0

    .line 233
    :goto_68
    invoke-interface {v0, v1}, Lorg/apache/tools/ant/input/InputHandler;->handleInput(Lorg/apache/tools/ant/input/InputRequest;)V

    .line 235
    invoke-virtual {v1}, Lorg/apache/tools/ant/input/InputRequest;->getInput()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_7b

    .line 236
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_80

    :cond_7b
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Input;->defaultvalue:Ljava/lang/String;

    if-eqz v1, :cond_80

    move-object v0, v1

    .line 240
    :cond_80
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Input;->addproperty:Ljava/lang/String;

    if-eqz v1, :cond_8f

    if-eqz v0, :cond_8f

    .line 241
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Input;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Input;->addproperty:Ljava/lang/String;

    invoke-virtual {v1, v2, v0}, Lorg/apache/tools/ant/Project;->setNewProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_8f
    return-void
.end method

.method public setAddproperty(Ljava/lang/String;)V
    .registers 2

    .line 173
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Input;->addproperty:Ljava/lang/String;

    return-void
.end method

.method public setDefaultvalue(Ljava/lang/String;)V
    .registers 2

    .line 193
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Input;->defaultvalue:Ljava/lang/String;

    return-void
.end method

.method public setMessage(Ljava/lang/String;)V
    .registers 2

    .line 181
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Input;->message:Ljava/lang/String;

    const/4 p1, 0x1

    .line 182
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Input;->messageAttribute:Z

    return-void
.end method

.method public setValidargs(Ljava/lang/String;)V
    .registers 2

    .line 162
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Input;->validargs:Ljava/lang/String;

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.Input.Handler (org.apache.tools.ant.taskdefs.Input$Handler)
.class public Lorg/apache/tools/ant/taskdefs/Input$Handler;
.super Lorg/apache/tools/ant/taskdefs/DefBase;
.source "Input.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/Input;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "Handler"
.end annotation


# instance fields
.field private classname:Ljava/lang/String;

.field private refid:Ljava/lang/String;

.field final synthetic this$0:Lorg/apache/tools/ant/taskdefs/Input;

.field private type:Lorg/apache/tools/ant/taskdefs/Input$HandlerType;


# direct methods
.method public constructor <init>(Lorg/apache/tools/ant/taskdefs/Input;)V
    .registers 2

    .line 47
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Input$Handler;->this$0:Lorg/apache/tools/ant/taskdefs/Input;

    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/DefBase;-><init>()V

    const/4 p1, 0x0

    .line 49
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Input$Handler;->refid:Ljava/lang/String;

    .line 50
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Input$Handler;->type:Lorg/apache/tools/ant/taskdefs/Input$HandlerType;

    .line 51
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Input$Handler;->classname:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$100(Lorg/apache/tools/ant/taskdefs/Input$Handler;)Lorg/apache/tools/ant/input/InputHandler;
    .registers 1

    .line 47
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Input$Handler;->getInputHandler()Lorg/apache/tools/ant/input/InputHandler;

    move-result-object p0

    return-object p0
.end method

.method private getInputHandler()Lorg/apache/tools/ant/input/InputHandler;
    .registers 5

    .line 103
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Input$Handler;->type:Lorg/apache/tools/ant/taskdefs/Input$HandlerType;

    if-eqz v0, :cond_9

    .line 104
    invoke-static {v0}, Lorg/apache/tools/ant/taskdefs/Input$HandlerType;->access$000(Lorg/apache/tools/ant/taskdefs/Input$HandlerType;)Lorg/apache/tools/ant/input/InputHandler;

    move-result-object v0

    return-object v0

    .line 106
    :cond_9
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Input$Handler;->refid:Ljava/lang/String;

    if-eqz v0, :cond_36

    .line 108
    :try_start_d
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Input$Handler;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Input$Handler;->refid:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/Project;->getReference(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/input/InputHandler;
    :try_end_19
    .catch Ljava/lang/ClassCastException; {:try_start_d .. :try_end_19} :catch_1a

    return-object v0

    :catch_1a
    move-exception v0

    .line 110
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/Input$Handler;->refid:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " does not denote an InputHandler"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 114
    :cond_36
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Input$Handler;->classname:Ljava/lang/String;

    if-eqz v0, :cond_47

    .line 116
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Input$Handler;->createLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    const-class v2, Lorg/apache/tools/ant/input/InputHandler;

    .line 115
    invoke-static {v0, v1, v2}, Lorg/apache/tools/ant/util/ClasspathUtils;->newInstance(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/input/InputHandler;

    return-object v0

    .line 118
    :cond_47
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Must specify refid, classname or type"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public getClassname()Ljava/lang/String;
    .registers 2

    .line 83
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Input$Handler;->classname:Ljava/lang/String;

    return-object v0
.end method

.method public getRefid()Ljava/lang/String;
    .registers 2

    .line 67
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Input$Handler;->refid:Ljava/lang/String;

    return-object v0
.end method

.method public getType()Lorg/apache/tools/ant/taskdefs/Input$HandlerType;
    .registers 2

    .line 99
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Input$Handler;->type:Lorg/apache/tools/ant/taskdefs/Input$HandlerType;

    return-object v0
.end method

.method public setClassname(Ljava/lang/String;)V
    .registers 2

    .line 75
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Input$Handler;->classname:Ljava/lang/String;

    return-void
.end method

.method public setRefid(Ljava/lang/String;)V
    .registers 2

    .line 59
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Input$Handler;->refid:Ljava/lang/String;

    return-void
.end method

.method public setType(Lorg/apache/tools/ant/taskdefs/Input$HandlerType;)V
    .registers 2

    .line 91
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Input$Handler;->type:Lorg/apache/tools/ant/taskdefs/Input$HandlerType;

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.Input.HandlerType (org.apache.tools.ant.taskdefs.Input$HandlerType)
.class public Lorg/apache/tools/ant/taskdefs/Input$HandlerType;
.super Lorg/apache/tools/ant/types/EnumeratedAttribute;
.source "Input.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/Input;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "HandlerType"
.end annotation


# static fields
.field private static final HANDLERS:[Lorg/apache/tools/ant/input/InputHandler;

.field private static final VALUES:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    const-string v0, "greedy"

    const-string v1, "secure"

    const-string v2, "default"

    const-string v3, "propertyfile"

    .line 128
    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/taskdefs/Input$HandlerType;->VALUES:[Ljava/lang/String;

    const/4 v0, 0x4

    new-array v0, v0, [Lorg/apache/tools/ant/input/InputHandler;

    .line 130
    new-instance v1, Lorg/apache/tools/ant/input/DefaultInputHandler;

    invoke-direct {v1}, Lorg/apache/tools/ant/input/DefaultInputHandler;-><init>()V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    new-instance v1, Lorg/apache/tools/ant/input/PropertyFileInputHandler;

    invoke-direct {v1}, Lorg/apache/tools/ant/input/PropertyFileInputHandler;-><init>()V

    const/4 v2, 0x1

    aput-object v1, v0, v2

    new-instance v1, Lorg/apache/tools/ant/input/GreedyInputHandler;

    invoke-direct {v1}, Lorg/apache/tools/ant/input/GreedyInputHandler;-><init>()V

    const/4 v2, 0x2

    aput-object v1, v0, v2

    new-instance v1, Lorg/apache/tools/ant/input/SecureInputHandler;

    invoke-direct {v1}, Lorg/apache/tools/ant/input/SecureInputHandler;-><init>()V

    const/4 v2, 0x3

    aput-object v1, v0, v2

    sput-object v0, Lorg/apache/tools/ant/taskdefs/Input$HandlerType;->HANDLERS:[Lorg/apache/tools/ant/input/InputHandler;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 127
    invoke-direct {p0}, Lorg/apache/tools/ant/types/EnumeratedAttribute;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lorg/apache/tools/ant/taskdefs/Input$HandlerType;)Lorg/apache/tools/ant/input/InputHandler;
    .registers 1

    .line 127
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Input$HandlerType;->getInputHandler()Lorg/apache/tools/ant/input/InputHandler;

    move-result-object p0

    return-object p0
.end method

.method private getInputHandler()Lorg/apache/tools/ant/input/InputHandler;
    .registers 3

    .line 142
    sget-object v0, Lorg/apache/tools/ant/taskdefs/Input$HandlerType;->HANDLERS:[Lorg/apache/tools/ant/input/InputHandler;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Input$HandlerType;->getIndex()I

    move-result v1

    aget-object v0, v0, v1

    return-object v0
.end method


# virtual methods
.method public getValues()[Ljava/lang/String;
    .registers 2

    .line 138
    sget-object v0, Lorg/apache/tools/ant/taskdefs/Input$HandlerType;->VALUES:[Ljava/lang/String;

    return-object v0
.end method
