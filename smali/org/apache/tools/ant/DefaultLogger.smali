###### Class org.apache.tools.ant.DefaultLogger (org.apache.tools.ant.DefaultLogger)
.class public Lorg/apache/tools/ant/DefaultLogger;
.super Ljava/lang/Object;
.source "DefaultLogger.java"

# interfaces
.implements Lorg/apache/tools/ant/BuildLogger;


# static fields
.field public static final LEFT_COLUMN_SIZE:I = 0xc

.field protected static final lSep:Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field


# instance fields
.field protected emacsMode:Z

.field protected err:Ljava/io/PrintStream;

.field protected msgOutputLevel:I

.field protected out:Ljava/io/PrintStream;

.field private startTime:J


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 62
    sget-object v0, Lorg/apache/tools/ant/util/StringUtils;->LINE_SEP:Ljava/lang/String;

    sput-object v0, Lorg/apache/tools/ant/DefaultLogger;->lSep:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 4

    .line 73
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 54
    iput v0, p0, Lorg/apache/tools/ant/DefaultLogger;->msgOutputLevel:I

    .line 57
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lorg/apache/tools/ant/DefaultLogger;->startTime:J

    .line 66
    iput-boolean v0, p0, Lorg/apache/tools/ant/DefaultLogger;->emacsMode:Z

    return-void
.end method

.method protected static formatTime(J)Ljava/lang/String;
    .registers 2

    .line 309
    invoke-static {p0, p1}, Lorg/apache/tools/ant/util/DateUtils;->formatElapsedTime(J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$messageLogged$0()Ljava/lang/String;
    .registers 1

    const-string v0, " "

    return-object v0
.end method

.method static throwableMessage(Ljava/lang/StringBuffer;Ljava/lang/Throwable;Z)V
    .registers 9

    .line 141
    :goto_0
    instance-of v0, p1, Lorg/apache/tools/ant/BuildException;

    const/4 v1, 0x0

    if-eqz v0, :cond_28

    .line 142
    invoke-virtual {p1}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v2

    if-nez v2, :cond_c

    goto :goto_28

    .line 146
    :cond_c
    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v3

    .line 147
    invoke-virtual {v2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v4

    .line 148
    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_28

    .line 149
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr p1, v0

    invoke-virtual {p0, v3, v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuffer;

    move-object p1, v2

    goto :goto_0

    :cond_28
    :goto_28
    if-nez p2, :cond_3c

    if-nez v0, :cond_2d

    goto :goto_3c

    :cond_2d
    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/Object;

    aput-object p1, p2, v1

    const-string p1, "%s%n"

    .line 158
    invoke-static {p1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_43

    .line 156
    :cond_3c
    :goto_3c
    invoke-static {p1}, Lorg/apache/tools/ant/util/StringUtils;->getStackTrace(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :goto_43
    return-void
.end method


# virtual methods
.method public buildFinished(Lorg/apache/tools/ant/BuildEvent;)V
    .registers 10

    .line 171
    invoke-virtual {p1}, Lorg/apache/tools/ant/BuildEvent;->getException()Ljava/lang/Throwable;

    move-result-object p1

    .line 172
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const/4 v1, 0x3

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez p1, :cond_20

    new-array v4, v2, [Ljava/lang/Object;

    .line 174
    invoke-virtual {p0}, Lorg/apache/tools/ant/DefaultLogger;->getBuildSuccessfulMessage()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v3

    const-string v5, "%n%s"

    invoke-static {v5, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_3b

    :cond_20
    new-array v4, v2, [Ljava/lang/Object;

    .line 176
    invoke-virtual {p0}, Lorg/apache/tools/ant/DefaultLogger;->getBuildFailedMessage()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v3

    const-string v5, "%n%s%n"

    invoke-static {v5, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 177
    iget v4, p0, Lorg/apache/tools/ant/DefaultLogger;->msgOutputLevel:I

    if-gt v1, v4, :cond_37

    move v4, v2

    goto :goto_38

    :cond_37
    move v4, v3

    :goto_38
    invoke-static {v0, p1, v4}, Lorg/apache/tools/ant/DefaultLogger;->throwableMessage(Ljava/lang/StringBuffer;Ljava/lang/Throwable;Z)V

    :goto_3b
    new-array v2, v2, [Ljava/lang/Object;

    .line 180
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iget-wide v6, p0, Lorg/apache/tools/ant/DefaultLogger;->startTime:J

    sub-long/2addr v4, v6

    invoke-static {v4, v5}, Lorg/apache/tools/ant/DefaultLogger;->formatTime(J)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    const-string v4, "%nTotal time: %s"

    .line 179
    invoke-static {v4, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 182
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    if-nez p1, :cond_5f

    .line 184
    iget-object p1, p0, Lorg/apache/tools/ant/DefaultLogger;->out:Ljava/io/PrintStream;

    invoke-virtual {p0, v0, p1, v1}, Lorg/apache/tools/ant/DefaultLogger;->printMessage(Ljava/lang/String;Ljava/io/PrintStream;I)V

    goto :goto_64

    .line 186
    :cond_5f
    iget-object p1, p0, Lorg/apache/tools/ant/DefaultLogger;->err:Ljava/io/PrintStream;

    invoke-virtual {p0, v0, p1, v3}, Lorg/apache/tools/ant/DefaultLogger;->printMessage(Ljava/lang/String;Ljava/io/PrintStream;I)V

    .line 188
    :goto_64
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/DefaultLogger;->log(Ljava/lang/String;)V

    return-void
.end method

.method public buildStarted(Lorg/apache/tools/ant/BuildEvent;)V
    .registers 4

    .line 137
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/apache/tools/ant/DefaultLogger;->startTime:J

    return-void
.end method

.method protected extractProjectName(Lorg/apache/tools/ant/BuildEvent;)Ljava/lang/String;
    .registers 2

    .line 355
    invoke-virtual {p1}, Lorg/apache/tools/ant/BuildEvent;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object p1

    if-eqz p1, :cond_b

    .line 356
    invoke-virtual {p1}, Lorg/apache/tools/ant/Project;->getName()Ljava/lang/String;

    move-result-object p1

    goto :goto_c

    :cond_b
    const/4 p1, 0x0

    :goto_c
    return-object p1
.end method

.method protected getBuildFailedMessage()Ljava/lang/String;
    .registers 2

    const-string v0, "BUILD FAILED"

    return-object v0
.end method

.method protected getBuildSuccessfulMessage()Ljava/lang/String;
    .registers 2

    const-string v0, "BUILD SUCCESSFUL"

    return-object v0
.end method

.method public getMessageOutputLevel()I
    .registers 2

    .line 98
    iget v0, p0, Lorg/apache/tools/ant/DefaultLogger;->msgOutputLevel:I

    return v0
.end method

.method protected getTimestamp()Ljava/lang/String;
    .registers 4

    .line 343
    new-instance v0, Ljava/util/Date;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-direct {v0, v1, v2}, Ljava/util/Date;-><init>(J)V

    const/4 v1, 0x3

    .line 344
    invoke-static {v1, v1}, Ljava/text/DateFormat;->getDateTimeInstance(II)Ljava/text/DateFormat;

    move-result-object v1

    .line 345
    invoke-virtual {v1, v0}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected log(Ljava/lang/String;)V
    .registers 2

    return-void
.end method

.method public messageLogged(Lorg/apache/tools/ant/BuildEvent;)V
    .registers 10

    .line 258
    invoke-virtual {p1}, Lorg/apache/tools/ant/BuildEvent;->getPriority()I

    move-result v0

    .line 260
    iget v1, p0, Lorg/apache/tools/ant/DefaultLogger;->msgOutputLevel:I

    if-gt v0, v1, :cond_fe

    .line 262
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 263
    invoke-virtual {p1}, Lorg/apache/tools/ant/BuildEvent;->getTask()Lorg/apache/tools/ant/Task;

    move-result-object v2

    if-eqz v2, :cond_b9

    iget-boolean v2, p0, Lorg/apache/tools/ant/DefaultLogger;->emacsMode:Z

    if-eqz v2, :cond_19

    goto/16 :goto_b9

    .line 268
    :cond_19
    invoke-virtual {p1}, Lorg/apache/tools/ant/BuildEvent;->getTask()Lorg/apache/tools/ant/Task;

    move-result-object v2

    invoke-virtual {v2}, Lorg/apache/tools/ant/Task;->getTaskName()Ljava/lang/String;

    move-result-object v2

    .line 269
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "["

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "] "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 270
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    rsub-int/lit8 v3, v3, 0xc

    if-lez v3, :cond_68

    .line 272
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v5, Lorg/apache/tools/ant/DefaultLogger$$ExternalSyntheticLambda0;

    invoke-direct {v5}, Lorg/apache/tools/ant/DefaultLogger$$ExternalSyntheticLambda0;-><init>()V

    .line 271
    invoke-static {v5}, Ljava/util/stream/Stream;->generate(Ljava/util/function/Supplier;)Ljava/util/stream/Stream;

    move-result-object v5

    int-to-long v6, v3

    .line 272
    invoke-interface {v5, v6, v7}, Ljava/util/stream/Stream;->limit(J)Ljava/util/stream/Stream;

    move-result-object v3

    invoke-static {}, Ljava/util/stream/Collectors;->joining()Ljava/util/stream/Collector;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_69

    :cond_68
    move-object v3, v2

    .line 274
    :goto_69
    :try_start_69
    new-instance v4, Ljava/io/BufferedReader;

    new-instance v5, Ljava/io/StringReader;

    .line 275
    invoke-virtual {p1}, Lorg/apache/tools/ant/BuildEvent;->getMessage()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v4, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_77
    .catch Ljava/io/IOException; {:try_start_69 .. :try_end_77} :catch_ad

    .line 276
    :try_start_77
    invoke-virtual {v4}, Ljava/io/BufferedReader;->lines()Ljava/util/stream/Stream;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 277
    invoke-static {}, Ljava/lang/System;->lineSeparator()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, ""

    invoke-static {v6, v3, v7}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v3

    invoke-interface {v5, v3}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 276
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_9f
    .catchall {:try_start_77 .. :try_end_9f} :catchall_a3

    .line 278
    :try_start_9f
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V
    :try_end_a2
    .catch Ljava/io/IOException; {:try_start_9f .. :try_end_a2} :catch_ad

    goto :goto_c0

    :catchall_a3
    move-exception v3

    .line 274
    :try_start_a4
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V
    :try_end_a7
    .catchall {:try_start_a4 .. :try_end_a7} :catchall_a8

    goto :goto_ac

    :catchall_a8
    move-exception v4

    :try_start_a9
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_ac
    throw v3
    :try_end_ad
    .catch Ljava/io/IOException; {:try_start_a9 .. :try_end_ad} :catch_ad

    .line 280
    :catch_ad
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p1}, Lorg/apache/tools/ant/BuildEvent;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_c0

    .line 265
    :cond_b9
    :goto_b9
    invoke-virtual {p1}, Lorg/apache/tools/ant/BuildEvent;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 283
    :goto_c0
    invoke-virtual {p1}, Lorg/apache/tools/ant/BuildEvent;->getException()Ljava/lang/Throwable;

    move-result-object p1

    const/4 v2, 0x4

    .line 284
    iget v3, p0, Lorg/apache/tools/ant/DefaultLogger;->msgOutputLevel:I

    if-gt v2, v3, :cond_ea

    if-eqz p1, :cond_ea

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    .line 285
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-string v3, "%n%s: "

    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 286
    invoke-static {p1}, Lorg/apache/tools/ant/util/StringUtils;->getStackTrace(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 289
    :cond_ea
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    if-eqz v0, :cond_f6

    .line 291
    iget-object v1, p0, Lorg/apache/tools/ant/DefaultLogger;->out:Ljava/io/PrintStream;

    invoke-virtual {p0, p1, v1, v0}, Lorg/apache/tools/ant/DefaultLogger;->printMessage(Ljava/lang/String;Ljava/io/PrintStream;I)V

    goto :goto_fb

    .line 293
    :cond_f6
    iget-object v1, p0, Lorg/apache/tools/ant/DefaultLogger;->err:Ljava/io/PrintStream;

    invoke-virtual {p0, p1, v1, v0}, Lorg/apache/tools/ant/DefaultLogger;->printMessage(Ljava/lang/String;Ljava/io/PrintStream;I)V

    .line 295
    :goto_fb
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/DefaultLogger;->log(Ljava/lang/String;)V

    :cond_fe
    return-void
.end method

.method protected printMessage(Ljava/lang/String;Ljava/io/PrintStream;I)V
    .registers 4

    .line 325
    invoke-virtual {p2, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method

.method public setEmacsMode(Z)V
    .registers 2

    .line 128
    iput-boolean p1, p0, Lorg/apache/tools/ant/DefaultLogger;->emacsMode:Z

    return-void
.end method

.method public setErrorPrintStream(Ljava/io/PrintStream;)V
    .registers 4

    .line 118
    new-instance v0, Ljava/io/PrintStream;

    const/4 v1, 0x1

    invoke-direct {v0, p1, v1}, Ljava/io/PrintStream;-><init>(Ljava/io/OutputStream;Z)V

    iput-object v0, p0, Lorg/apache/tools/ant/DefaultLogger;->err:Ljava/io/PrintStream;

    return-void
.end method

.method public setMessageOutputLevel(I)V
    .registers 2

    .line 93
    iput p1, p0, Lorg/apache/tools/ant/DefaultLogger;->msgOutputLevel:I

    return-void
.end method

.method public setOutputPrintStream(Ljava/io/PrintStream;)V
    .registers 4

    .line 108
    new-instance v0, Ljava/io/PrintStream;

    const/4 v1, 0x1

    invoke-direct {v0, p1, v1}, Ljava/io/PrintStream;-><init>(Ljava/io/OutputStream;Z)V

    iput-object v0, p0, Lorg/apache/tools/ant/DefaultLogger;->out:Ljava/io/PrintStream;

    return-void
.end method

.method public targetFinished(Lorg/apache/tools/ant/BuildEvent;)V
    .registers 2

    return-void
.end method

.method public targetStarted(Lorg/apache/tools/ant/BuildEvent;)V
    .registers 5

    const/4 v0, 0x2

    .line 217
    iget v1, p0, Lorg/apache/tools/ant/DefaultLogger;->msgOutputLevel:I

    if-gt v0, v1, :cond_33

    .line 218
    invoke-virtual {p1}, Lorg/apache/tools/ant/BuildEvent;->getTarget()Lorg/apache/tools/ant/Target;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/Target;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_33

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 219
    invoke-virtual {p1}, Lorg/apache/tools/ant/BuildEvent;->getTarget()Lorg/apache/tools/ant/Target;

    move-result-object v1

    invoke-virtual {v1}, Lorg/apache/tools/ant/Target;->getName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "%n%s:"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 220
    iget-object v1, p0, Lorg/apache/tools/ant/DefaultLogger;->out:Ljava/io/PrintStream;

    invoke-virtual {p1}, Lorg/apache/tools/ant/BuildEvent;->getPriority()I

    move-result p1

    invoke-virtual {p0, v0, v1, p1}, Lorg/apache/tools/ant/DefaultLogger;->printMessage(Ljava/lang/String;Ljava/io/PrintStream;I)V

    .line 221
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/DefaultLogger;->log(Ljava/lang/String;)V

    :cond_33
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

###### Class org.apache.tools.ant.DefaultLogger$$ExternalSyntheticLambda0 (org.apache.tools.ant.DefaultLogger$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/apache/tools/ant/DefaultLogger$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 2

    invoke-static {}, Lorg/apache/tools/ant/DefaultLogger;->lambda$messageLogged$0()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
