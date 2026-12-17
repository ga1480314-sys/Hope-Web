###### Class textwarrior.common.ReadThread (textwarrior.common.ReadThread)
.class public Ltextwarrior/common/ReadThread;
.super Ljava/lang/Thread;
.source "ReadThread.java"


# static fields
.field public static final MSG_READ_FAIL:I = 0x102

.field public static final MSG_READ_OK:I = 0x101


# instance fields
.field private handler:Landroid/os/Handler;

.field private path:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Landroid/os/Handler;)V
    .registers 3

    .line 20
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    .line 21
    iput-object p1, p0, Ltextwarrior/common/ReadThread;->path:Ljava/lang/String;

    .line 22
    iput-object p2, p0, Ltextwarrior/common/ReadThread;->handler:Landroid/os/Handler;

    return-void
.end method

.method private readFile(Ljava/lang/String;)V
    .registers 8

    .line 36
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 38
    :try_start_7
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    .line 39
    new-instance p1, Ljava/io/InputStreamReader;

    const-string v4, "utf-8"

    invoke-direct {p1, v3, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V
    :try_end_13
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_13} :catch_35
    .catchall {:try_start_7 .. :try_end_13} :catchall_33

    const/16 v2, 0x400

    :try_start_15
    new-array v2, v2, [C

    .line 42
    :goto_17
    invoke-virtual {p1, v2}, Ljava/io/InputStreamReader;->read([C)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_27

    .line 43
    new-instance v4, Ljava/lang/String;

    invoke-direct {v4, v2, v1, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_26
    .catch Ljava/io/IOException; {:try_start_15 .. :try_end_26} :catch_31
    .catchall {:try_start_15 .. :try_end_26} :catchall_68

    goto :goto_17

    .line 54
    :cond_27
    :try_start_27
    invoke-virtual {p1}, Ljava/io/InputStreamReader;->close()V
    :try_end_2a
    .catch Ljava/io/IOException; {:try_start_27 .. :try_end_2a} :catch_2b

    goto :goto_2f

    :catch_2b
    move-exception p1

    .line 56
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :goto_2f
    const/4 v1, 0x1

    goto :goto_46

    :catch_31
    move-exception v2

    goto :goto_39

    :catchall_33
    move-exception v0

    goto :goto_6a

    :catch_35
    move-exception p1

    move-object v5, v2

    move-object v2, p1

    move-object p1, v5

    .line 48
    :goto_39
    :try_start_39
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V
    :try_end_3c
    .catchall {:try_start_39 .. :try_end_3c} :catchall_68

    if-eqz p1, :cond_46

    .line 54
    :try_start_3e
    invoke-virtual {p1}, Ljava/io/InputStreamReader;->close()V
    :try_end_41
    .catch Ljava/io/IOException; {:try_start_3e .. :try_end_41} :catch_42

    goto :goto_46

    :catch_42
    move-exception p1

    .line 56
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :cond_46
    :goto_46
    if-eqz v1, :cond_5a

    .line 62
    iget-object p1, p0, Ltextwarrior/common/ReadThread;->handler:Landroid/os/Handler;

    if-eqz p1, :cond_67

    const/16 v1, 0x101

    .line 63
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v1, v0}, Landroid/os/Message;->obtain(Landroid/os/Handler;ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_67

    .line 66
    :cond_5a
    iget-object p1, p0, Ltextwarrior/common/ReadThread;->handler:Landroid/os/Handler;

    if-eqz p1, :cond_67

    const/16 v0, 0x102

    .line 67
    invoke-static {p1, v0}, Landroid/os/Message;->obtain(Landroid/os/Handler;I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_67
    :goto_67
    return-void

    :catchall_68
    move-exception v0

    move-object v2, p1

    :goto_6a
    if-eqz v2, :cond_74

    .line 54
    :try_start_6c
    invoke-virtual {v2}, Ljava/io/InputStreamReader;->close()V
    :try_end_6f
    .catch Ljava/io/IOException; {:try_start_6c .. :try_end_6f} :catch_70

    goto :goto_74

    :catch_70
    move-exception p1

    .line 56
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    .line 59
    :cond_74
    :goto_74
    throw v0
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 26
    iget-object v0, p0, Ltextwarrior/common/ReadThread;->handler:Landroid/os/Handler;

    monitor-enter v0

    .line 27
    :try_start_3
    iget-object v1, p0, Ltextwarrior/common/ReadThread;->path:Ljava/lang/String;

    invoke-direct {p0, v1}, Ltextwarrior/common/ReadThread;->readFile(Ljava/lang/String;)V

    .line 28
    monitor-exit v0

    return-void

    :catchall_a
    move-exception v1

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw v1
.end method
