###### Class org.apache.tools.ant.taskdefs.Length (org.apache.tools.ant.taskdefs.Length)
.class public Lorg/apache/tools/ant/taskdefs/Length;
.super Lorg/apache/tools/ant/Task;
.source "Length.java"

# interfaces
.implements Lorg/apache/tools/ant/taskdefs/condition/Condition;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/taskdefs/Length$FileMode;,
        Lorg/apache/tools/ant/taskdefs/Length$EachHandler;,
        Lorg/apache/tools/ant/taskdefs/Length$Handler;,
        Lorg/apache/tools/ant/taskdefs/Length$AllHandler;,
        Lorg/apache/tools/ant/taskdefs/Length$AccumHandler;,
        Lorg/apache/tools/ant/taskdefs/Length$When;
    }
.end annotation


# static fields
.field private static final ALL:Ljava/lang/String; = "all"

.field private static final EACH:Ljava/lang/String; = "each"

.field private static final LENGTH_REQUIRED:Ljava/lang/String; = "Use of the Length condition requires that the length attribute be set."

.field private static final STRING:Ljava/lang/String; = "string"


# instance fields
.field private length:Ljava/lang/Long;

.field private mode:Ljava/lang/String;

.field private property:Ljava/lang/String;

.field private resources:Lorg/apache/tools/ant/types/resources/Resources;

.field private string:Ljava/lang/String;

.field private trim:Ljava/lang/Boolean;

.field private when:Lorg/apache/tools/ant/types/Comparison;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 44
    invoke-direct {p0}, Lorg/apache/tools/ant/Task;-><init>()V

    const-string v0, "all"

    .line 56
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Length;->mode:Ljava/lang/String;

    .line 57
    sget-object v0, Lorg/apache/tools/ant/types/Comparison;->EQUAL:Lorg/apache/tools/ant/types/Comparison;

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Length;->when:Lorg/apache/tools/ant/types/Comparison;

    return-void
.end method

.method private static getLength(Ljava/lang/String;Z)J
    .registers 2

    if-eqz p1, :cond_6

    .line 253
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    :cond_6
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    int-to-long p0, p0

    return-wide p0
.end method

.method private handleResources(Lorg/apache/tools/ant/taskdefs/Length$Handler;)V
    .registers 7

    .line 240
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Length;->resources:Lorg/apache/tools/ant/types/resources/Resources;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/Resources;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/apache/tools/ant/types/Resource;

    .line 241
    invoke-virtual {v1}, Lorg/apache/tools/ant/types/Resource;->isExists()Z

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_2f

    .line 242
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " does not exist"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2, v3}, Lorg/apache/tools/ant/taskdefs/Length;->log(Ljava/lang/String;I)V

    .line 244
    :cond_2f
    invoke-virtual {v1}, Lorg/apache/tools/ant/types/Resource;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_4b

    .line 245
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " is a directory; length may not be meaningful"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2, v3}, Lorg/apache/tools/ant/taskdefs/Length;->log(Ljava/lang/String;I)V

    .line 247
    :cond_4b
    invoke-virtual {p1, v1}, Lorg/apache/tools/ant/taskdefs/Length$Handler;->handle(Lorg/apache/tools/ant/types/Resource;)V

    goto :goto_6

    .line 249
    :cond_4f
    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/Length$Handler;->complete()V

    return-void
.end method

.method private validate()V
    .registers 4

    .line 214
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Length;->string:Ljava/lang/String;

    if-eqz v0, :cond_23

    .line 215
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Length;->resources:Lorg/apache/tools/ant/types/resources/Resources;

    if-nez v0, :cond_1b

    const-string v0, "string"

    .line 219
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Length;->mode:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    goto :goto_5d

    .line 220
    :cond_13
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "the mode attribute is for use with the file/resource length function"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 216
    :cond_1b
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "the string length function is incompatible with the file/resource length function"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 223
    :cond_23
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Length;->resources:Lorg/apache/tools/ant/types/resources/Resources;

    if-eqz v0, :cond_66

    const-string v0, "each"

    .line 224
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Length;->mode:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_59

    const-string v0, "all"

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Length;->mode:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3c

    goto :goto_59

    .line 225
    :cond_3c
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "invalid mode setting for file/resource length function: \""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Length;->mode:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 229
    :cond_59
    :goto_59
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Length;->trim:Ljava/lang/Boolean;

    if-nez v0, :cond_5e

    :goto_5d
    return-void

    .line 230
    :cond_5e
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "the trim attribute is for use with the string length function only"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 234
    :cond_66
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string/jumbo v1, "you must set either the string attribute or specify one or more files using the file attribute or nested resource collections"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public declared-synchronized add(Lorg/apache/tools/ant/types/FileSet;)V
    .registers 2

    monitor-enter p0

    .line 90
    :try_start_1
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/taskdefs/Length;->add(Lorg/apache/tools/ant/types/ResourceCollection;)V
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_6

    .line 91
    monitor-exit p0

    return-void

    :catchall_6
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized add(Lorg/apache/tools/ant/types/ResourceCollection;)V
    .registers 3

    monitor-enter p0

    if-nez p1, :cond_5

    .line 100
    monitor-exit p0

    return-void

    .line 102
    :cond_5
    :try_start_5
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Length;->resources:Lorg/apache/tools/ant/types/resources/Resources;

    if-nez v0, :cond_e

    new-instance v0, Lorg/apache/tools/ant/types/resources/Resources;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/resources/Resources;-><init>()V

    :cond_e
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Length;->resources:Lorg/apache/tools/ant/types/resources/Resources;

    .line 103
    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/resources/Resources;->add(Lorg/apache/tools/ant/types/ResourceCollection;)V
    :try_end_13
    .catchall {:try_start_5 .. :try_end_13} :catchall_15

    .line 104
    monitor-exit p0

    return-void

    :catchall_15
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public eval()Z
    .registers 4

    .line 198
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Length;->validate()V

    .line 199
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Length;->length:Ljava/lang/Long;

    if-eqz v0, :cond_3d

    const-string v0, "string"

    .line 203
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Length;->mode:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_20

    .line 204
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Length;->string:Ljava/lang/String;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Length;->getTrim()Z

    move-result v1

    invoke-static {v0, v1}, Lorg/apache/tools/ant/taskdefs/Length;->getLength(Ljava/lang/String;Z)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    goto :goto_30

    .line 206
    :cond_20
    new-instance v0, Lorg/apache/tools/ant/taskdefs/Length$AccumHandler;

    invoke-direct {v0, p0}, Lorg/apache/tools/ant/taskdefs/Length$AccumHandler;-><init>(Lorg/apache/tools/ant/taskdefs/Length;)V

    .line 207
    invoke-direct {p0, v0}, Lorg/apache/tools/ant/taskdefs/Length;->handleResources(Lorg/apache/tools/ant/taskdefs/Length$Handler;)V

    .line 208
    invoke-virtual {v0}, Lorg/apache/tools/ant/taskdefs/Length$AccumHandler;->getAccum()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    .line 210
    :goto_30
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Length;->when:Lorg/apache/tools/ant/types/Comparison;

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Length;->length:Ljava/lang/Long;

    invoke-virtual {v0, v2}, Ljava/lang/Long;->compareTo(Ljava/lang/Long;)I

    move-result v0

    invoke-virtual {v1, v0}, Lorg/apache/tools/ant/types/Comparison;->evaluate(I)Z

    move-result v0

    return v0

    .line 200
    :cond_3d
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Use of the Length condition requires that the length attribute be set."

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public execute()V
    .registers 6

    .line 171
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Length;->validate()V

    .line 173
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Length;->property:Ljava/lang/String;

    const/4 v1, 0x2

    if-nez v0, :cond_e

    new-instance v0, Lorg/apache/tools/ant/taskdefs/LogOutputStream;

    invoke-direct {v0, p0, v1}, Lorg/apache/tools/ant/taskdefs/LogOutputStream;-><init>(Lorg/apache/tools/ant/Task;I)V

    goto :goto_19

    .line 174
    :cond_e
    new-instance v0, Lorg/apache/tools/ant/util/PropertyOutputStream;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Length;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v2

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/Length;->property:Ljava/lang/String;

    invoke-direct {v0, v2, v3}, Lorg/apache/tools/ant/util/PropertyOutputStream;-><init>(Lorg/apache/tools/ant/Project;Ljava/lang/String;)V

    .line 175
    :goto_19
    new-instance v2, Ljava/io/PrintStream;

    invoke-direct {v2, v0}, Ljava/io/PrintStream;-><init>(Ljava/io/OutputStream;)V

    .line 177
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Length;->mode:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v3

    const/4 v4, -0x1

    sparse-switch v3, :sswitch_data_72

    :goto_2b
    move v1, v4

    goto :goto_4b

    :sswitch_2d
    const-string v3, "each"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4b

    goto :goto_2b

    :sswitch_36
    const-string v1, "all"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3f

    goto :goto_2b

    :cond_3f
    const/4 v1, 0x1

    goto :goto_4b

    :sswitch_41
    const-string v1, "string"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4a

    goto :goto_2b

    :cond_4a
    const/4 v1, 0x0

    :cond_4b
    :goto_4b
    packed-switch v1, :pswitch_data_80

    goto :goto_71

    .line 183
    :pswitch_4f
    new-instance v0, Lorg/apache/tools/ant/taskdefs/Length$EachHandler;

    invoke-direct {v0, p0, v2}, Lorg/apache/tools/ant/taskdefs/Length$EachHandler;-><init>(Lorg/apache/tools/ant/taskdefs/Length;Ljava/io/PrintStream;)V

    invoke-direct {p0, v0}, Lorg/apache/tools/ant/taskdefs/Length;->handleResources(Lorg/apache/tools/ant/taskdefs/Length$Handler;)V

    goto :goto_71

    .line 186
    :pswitch_58
    new-instance v0, Lorg/apache/tools/ant/taskdefs/Length$AllHandler;

    invoke-direct {v0, p0, v2}, Lorg/apache/tools/ant/taskdefs/Length$AllHandler;-><init>(Lorg/apache/tools/ant/taskdefs/Length;Ljava/io/PrintStream;)V

    invoke-direct {p0, v0}, Lorg/apache/tools/ant/taskdefs/Length;->handleResources(Lorg/apache/tools/ant/taskdefs/Length$Handler;)V

    goto :goto_71

    .line 179
    :pswitch_61
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Length;->string:Ljava/lang/String;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Length;->getTrim()Z

    move-result v1

    invoke-static {v0, v1}, Lorg/apache/tools/ant/taskdefs/Length;->getLength(Ljava/lang/String;Z)J

    move-result-wide v0

    invoke-virtual {v2, v0, v1}, Ljava/io/PrintStream;->print(J)V

    .line 180
    invoke-virtual {v2}, Ljava/io/PrintStream;->close()V

    :goto_71
    return-void

    :sswitch_data_72
    .sparse-switch
        -0x352a9fef -> :sswitch_41
        0x179a1 -> :sswitch_36
        0x2f6201 -> :sswitch_2d
    .end sparse-switch

    :pswitch_data_80
    .packed-switch 0x0
        :pswitch_61
        :pswitch_58
        :pswitch_4f
    .end packed-switch
.end method

.method public getTrim()Z
    .registers 3

    .line 163
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Length;->trim:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public declared-synchronized setFile(Ljava/io/File;)V
    .registers 3

    monitor-enter p0

    .line 82
    :try_start_1
    new-instance v0, Lorg/apache/tools/ant/types/resources/FileResource;

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/types/resources/FileResource;-><init>(Ljava/io/File;)V

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/taskdefs/Length;->add(Lorg/apache/tools/ant/types/ResourceCollection;)V
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_b

    .line 83
    monitor-exit p0

    return-void

    :catchall_b
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized setLength(J)V
    .registers 3

    monitor-enter p0

    .line 111
    :try_start_1
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Length;->length:Ljava/lang/Long;
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_9

    .line 112
    monitor-exit p0

    return-void

    :catchall_9
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized setMode(Lorg/apache/tools/ant/taskdefs/Length$FileMode;)V
    .registers 2

    monitor-enter p0

    .line 138
    :try_start_1
    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/Length$FileMode;->getValue()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Length;->mode:Ljava/lang/String;
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_9

    .line 139
    monitor-exit p0

    return-void

    :catchall_9
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized setProperty(Ljava/lang/String;)V
    .registers 2

    monitor-enter p0

    .line 66
    :try_start_1
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Length;->property:Ljava/lang/String;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    .line 67
    monitor-exit p0

    return-void

    :catchall_5
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized setResource(Lorg/apache/tools/ant/types/Resource;)V
    .registers 2

    monitor-enter p0

    .line 74
    :try_start_1
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/taskdefs/Length;->add(Lorg/apache/tools/ant/types/ResourceCollection;)V
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_6

    .line 75
    monitor-exit p0

    return-void

    :catchall_6
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized setString(Ljava/lang/String;)V
    .registers 2

    monitor-enter p0

    .line 146
    :try_start_1
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Length;->string:Ljava/lang/String;

    const-string p1, "string"

    .line 147
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Length;->mode:Ljava/lang/String;
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_9

    .line 148
    monitor-exit p0

    return-void

    :catchall_9
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized setTrim(Z)V
    .registers 2

    monitor-enter p0

    .line 155
    :try_start_1
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Length;->trim:Ljava/lang/Boolean;
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_9

    .line 156
    monitor-exit p0

    return-void

    :catchall_9
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized setWhen(Lorg/apache/tools/ant/taskdefs/Length$When;)V
    .registers 2

    monitor-enter p0

    .line 120
    :try_start_1
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/taskdefs/Length;->setWhen(Lorg/apache/tools/ant/types/Comparison;)V
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_6

    .line 121
    monitor-exit p0

    return-void

    :catchall_6
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized setWhen(Lorg/apache/tools/ant/types/Comparison;)V
    .registers 2

    monitor-enter p0

    .line 130
    :try_start_1
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Length;->when:Lorg/apache/tools/ant/types/Comparison;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    .line 131
    monitor-exit p0

    return-void

    :catchall_5
    move-exception p1

    monitor-exit p0

    throw p1
.end method

###### Class org.apache.tools.ant.taskdefs.Length.AccumHandler (org.apache.tools.ant.taskdefs.Length$AccumHandler)
.class Lorg/apache/tools/ant/taskdefs/Length$AccumHandler;
.super Lorg/apache/tools/ant/taskdefs/Length$Handler;
.source "Length.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/Length;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AccumHandler"
.end annotation


# instance fields
.field private accum:J

.field final synthetic this$0:Lorg/apache/tools/ant/taskdefs/Length;


# direct methods
.method constructor <init>(Lorg/apache/tools/ant/taskdefs/Length;)V
    .registers 4

    .line 318
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Length$AccumHandler;->this$0:Lorg/apache/tools/ant/taskdefs/Length;

    const/4 v0, 0x0

    .line 319
    invoke-direct {p0, p1, v0}, Lorg/apache/tools/ant/taskdefs/Length$Handler;-><init>(Lorg/apache/tools/ant/taskdefs/Length;Ljava/io/PrintStream;)V

    const-wide/16 v0, 0x0

    .line 316
    iput-wide v0, p0, Lorg/apache/tools/ant/taskdefs/Length$AccumHandler;->accum:J

    return-void
.end method

.method protected constructor <init>(Lorg/apache/tools/ant/taskdefs/Length;Ljava/io/PrintStream;)V
    .registers 3

    .line 322
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Length$AccumHandler;->this$0:Lorg/apache/tools/ant/taskdefs/Length;

    .line 323
    invoke-direct {p0, p1, p2}, Lorg/apache/tools/ant/taskdefs/Length$Handler;-><init>(Lorg/apache/tools/ant/taskdefs/Length;Ljava/io/PrintStream;)V

    const-wide/16 p1, 0x0

    .line 316
    iput-wide p1, p0, Lorg/apache/tools/ant/taskdefs/Length$AccumHandler;->accum:J

    return-void
.end method


# virtual methods
.method protected getAccum()J
    .registers 3

    .line 327
    iget-wide v0, p0, Lorg/apache/tools/ant/taskdefs/Length$AccumHandler;->accum:J

    return-wide v0
.end method

.method protected declared-synchronized handle(Lorg/apache/tools/ant/types/Resource;)V
    .registers 7

    const-string v0, "Size unknown for "

    monitor-enter p0

    .line 332
    :try_start_3
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Resource;->getSize()J

    move-result-wide v1

    const-wide/16 v3, -0x1

    cmp-long v3, v1, v3

    if-nez v3, :cond_25

    .line 334
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Length$AccumHandler;->this$0:Lorg/apache/tools/ant/taskdefs/Length;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Resource;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {v1, p1, v0}, Lorg/apache/tools/ant/taskdefs/Length;->log(Ljava/lang/String;I)V

    goto :goto_2a

    .line 336
    :cond_25
    iget-wide v3, p0, Lorg/apache/tools/ant/taskdefs/Length$AccumHandler;->accum:J

    add-long/2addr v3, v1

    iput-wide v3, p0, Lorg/apache/tools/ant/taskdefs/Length$AccumHandler;->accum:J
    :try_end_2a
    .catchall {:try_start_3 .. :try_end_2a} :catchall_2c

    .line 338
    :goto_2a
    monitor-exit p0

    return-void

    :catchall_2c
    move-exception p1

    monitor-exit p0

    throw p1
.end method

###### Class org.apache.tools.ant.taskdefs.Length.AllHandler (org.apache.tools.ant.taskdefs.Length$AllHandler)
.class Lorg/apache/tools/ant/taskdefs/Length$AllHandler;
.super Lorg/apache/tools/ant/taskdefs/Length$AccumHandler;
.source "Length.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/Length;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AllHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/apache/tools/ant/taskdefs/Length;


# direct methods
.method constructor <init>(Lorg/apache/tools/ant/taskdefs/Length;Ljava/io/PrintStream;)V
    .registers 3

    .line 342
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Length$AllHandler;->this$0:Lorg/apache/tools/ant/taskdefs/Length;

    .line 343
    invoke-direct {p0, p1, p2}, Lorg/apache/tools/ant/taskdefs/Length$AccumHandler;-><init>(Lorg/apache/tools/ant/taskdefs/Length;Ljava/io/PrintStream;)V

    return-void
.end method


# virtual methods
.method complete()V
    .registers 4

    .line 348
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Length$AllHandler;->getPs()Ljava/io/PrintStream;

    move-result-object v0

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Length$AllHandler;->getAccum()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/io/PrintStream;->print(J)V

    .line 349
    invoke-super {p0}, Lorg/apache/tools/ant/taskdefs/Length$AccumHandler;->complete()V

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.Length.EachHandler (org.apache.tools.ant.taskdefs.Length$EachHandler)
.class Lorg/apache/tools/ant/taskdefs/Length$EachHandler;
.super Lorg/apache/tools/ant/taskdefs/Length$Handler;
.source "Length.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/Length;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "EachHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/apache/tools/ant/taskdefs/Length;


# direct methods
.method constructor <init>(Lorg/apache/tools/ant/taskdefs/Length;Ljava/io/PrintStream;)V
    .registers 3

    .line 297
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Length$EachHandler;->this$0:Lorg/apache/tools/ant/taskdefs/Length;

    .line 298
    invoke-direct {p0, p1, p2}, Lorg/apache/tools/ant/taskdefs/Length$Handler;-><init>(Lorg/apache/tools/ant/taskdefs/Length;Ljava/io/PrintStream;)V

    return-void
.end method


# virtual methods
.method protected handle(Lorg/apache/tools/ant/types/Resource;)V
    .registers 6

    .line 303
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Length$EachHandler;->getPs()Ljava/io/PrintStream;

    move-result-object v0

    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Resource;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    .line 304
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Length$EachHandler;->getPs()Ljava/io/PrintStream;

    move-result-object v0

    const-string v1, " : "

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    .line 306
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Resource;->getSize()J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long p1, v0, v2

    if-nez p1, :cond_28

    .line 308
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Length$EachHandler;->getPs()Ljava/io/PrintStream;

    move-result-object p1

    const-string v0, "unknown"

    invoke-virtual {p1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_2f

    .line 310
    :cond_28
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Length$EachHandler;->getPs()Ljava/io/PrintStream;

    move-result-object p1

    invoke-virtual {p1, v0, v1}, Ljava/io/PrintStream;->println(J)V

    :goto_2f
    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.Length.FileMode (org.apache.tools.ant.taskdefs.Length$FileMode)
.class public Lorg/apache/tools/ant/taskdefs/Length$FileMode;
.super Lorg/apache/tools/ant/types/EnumeratedAttribute;
.source "Length.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/Length;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "FileMode"
.end annotation


# static fields
.field static final MODES:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const-string v0, "each"

    const-string v1, "all"

    .line 258
    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/taskdefs/Length$FileMode;->MODES:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 257
    invoke-direct {p0}, Lorg/apache/tools/ant/types/EnumeratedAttribute;-><init>()V

    return-void
.end method


# virtual methods
.method public getValues()[Ljava/lang/String;
    .registers 2

    .line 266
    sget-object v0, Lorg/apache/tools/ant/taskdefs/Length$FileMode;->MODES:[Ljava/lang/String;

    return-object v0
.end method

###### Class org.apache.tools.ant.taskdefs.Length.Handler (org.apache.tools.ant.taskdefs.Length$Handler)
.class abstract Lorg/apache/tools/ant/taskdefs/Length$Handler;
.super Ljava/lang/Object;
.source "Length.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/Length;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x402
    name = "Handler"
.end annotation


# instance fields
.field private ps:Ljava/io/PrintStream;

.field final synthetic this$0:Lorg/apache/tools/ant/taskdefs/Length;


# direct methods
.method constructor <init>(Lorg/apache/tools/ant/taskdefs/Length;Ljava/io/PrintStream;)V
    .registers 3

    .line 281
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Length$Handler;->this$0:Lorg/apache/tools/ant/taskdefs/Length;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 282
    iput-object p2, p0, Lorg/apache/tools/ant/taskdefs/Length$Handler;->ps:Ljava/io/PrintStream;

    return-void
.end method


# virtual methods
.method complete()V
    .registers 2

    .line 292
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Length$Handler;->ps:Ljava/io/PrintStream;

    invoke-static {v0}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/OutputStream;)V

    return-void
.end method

.method protected getPs()Ljava/io/PrintStream;
    .registers 2

    .line 286
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Length$Handler;->ps:Ljava/io/PrintStream;

    return-object v0
.end method

.method protected abstract handle(Lorg/apache/tools/ant/types/Resource;)V
.end method

###### Class org.apache.tools.ant.taskdefs.Length.When (org.apache.tools.ant.taskdefs.Length$When)
.class public Lorg/apache/tools/ant/taskdefs/Length$When;
.super Lorg/apache/tools/ant/types/Comparison;
.source "Length.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/Length;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "When"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 274
    invoke-direct {p0}, Lorg/apache/tools/ant/types/Comparison;-><init>()V

    return-void
.end method
