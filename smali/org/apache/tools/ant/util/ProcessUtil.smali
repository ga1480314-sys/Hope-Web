###### Class org.apache.tools.ant.util.ProcessUtil (org.apache.tools.ant.util.ProcessUtil)
.class public Lorg/apache/tools/ant/util/ProcessUtil;
.super Ljava/lang/Object;
.source "ProcessUtil.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getProcessId(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 41
    invoke-static {}, Ljava/lang/management/ManagementFactory;->getRuntimeMXBean()Ljava/lang/management/RuntimeMXBean;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/management/RuntimeMXBean;->getName()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x40

    .line 42
    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    const/4 v2, 0x1

    if-ge v1, v2, :cond_12

    return-object p0

    :cond_12
    const/4 v2, 0x0

    .line 50
    :try_start_13
    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p0
    :try_end_1f
    .catch Ljava/lang/NumberFormatException; {:try_start_13 .. :try_end_1f} :catch_1f

    :catch_1f
    return-object p0
.end method

.method public static main([Ljava/lang/String;)V
    .registers 3

    .line 58
    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v0, "<PID>"

    invoke-static {v0}, Lorg/apache/tools/ant/util/ProcessUtil;->getProcessId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    const-wide/32 v0, 0x1d4c0

    .line 60
    :try_start_e
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_11} :catch_11

    :catch_11
    return-void
.end method
