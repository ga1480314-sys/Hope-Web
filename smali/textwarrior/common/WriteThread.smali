###### Class textwarrior.common.WriteThread (textwarrior.common.WriteThread)
.class public Ltextwarrior/common/WriteThread;
.super Ljava/lang/Thread;
.source "WriteThread.java"


# static fields
.field public static final MSG_WRITE_FAIL:I = 0x202

.field public static final MSG_WRITE_OK:I = 0x201


# instance fields
.field private handler:Landroid/os/Handler;

.field private outputPath:Ljava/lang/String;

.field private text:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Landroid/os/Handler;)V
    .registers 4

    .line 22
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    .line 23
    iput-object p2, p0, Ltextwarrior/common/WriteThread;->outputPath:Ljava/lang/String;

    .line 24
    iput-object p1, p0, Ltextwarrior/common/WriteThread;->text:Ljava/lang/String;

    .line 25
    iput-object p3, p0, Ltextwarrior/common/WriteThread;->handler:Landroid/os/Handler;

    return-void
.end method

.method private writeFile(Ljava/lang/String;Ljava/io/File;)V
    .registers 6

    .line 44
    invoke-virtual {p2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_11

    .line 45
    invoke-virtual {p2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    :cond_11
    const/4 v0, 0x0

    .line 49
    :try_start_12
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 50
    new-instance p2, Ljava/io/OutputStreamWriter;

    const-string v2, "utf-8"

    invoke-direct {p2, v1, v2}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/lang/String;)V
    :try_end_1e
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_1e} :catch_36
    .catchall {:try_start_12 .. :try_end_1e} :catchall_34

    .line 51
    :try_start_1e
    invoke-virtual {p2, p1}, Ljava/io/OutputStreamWriter;->write(Ljava/lang/String;)V

    .line 52
    invoke-virtual {p2}, Ljava/io/OutputStreamWriter;->flush()V
    :try_end_24
    .catch Ljava/io/IOException; {:try_start_1e .. :try_end_24} :catch_31
    .catchall {:try_start_1e .. :try_end_24} :catchall_2e

    .line 61
    :try_start_24
    invoke-virtual {p2}, Ljava/io/OutputStreamWriter;->close()V
    :try_end_27
    .catch Ljava/io/IOException; {:try_start_24 .. :try_end_27} :catch_28

    goto :goto_2c

    :catch_28
    move-exception p1

    .line 63
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :goto_2c
    const/4 p1, 0x1

    goto :goto_45

    :catchall_2e
    move-exception p1

    move-object v0, p2

    goto :goto_63

    :catch_31
    move-exception p1

    move-object v0, p2

    goto :goto_37

    :catchall_34
    move-exception p1

    goto :goto_63

    :catch_36
    move-exception p1

    .line 55
    :goto_37
    :try_start_37
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V
    :try_end_3a
    .catchall {:try_start_37 .. :try_end_3a} :catchall_34

    if-eqz v0, :cond_44

    .line 61
    :try_start_3c
    invoke-virtual {v0}, Ljava/io/OutputStreamWriter;->close()V
    :try_end_3f
    .catch Ljava/io/IOException; {:try_start_3c .. :try_end_3f} :catch_40

    goto :goto_44

    :catch_40
    move-exception p1

    .line 63
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :cond_44
    :goto_44
    const/4 p1, 0x0

    :goto_45
    if-eqz p1, :cond_55

    .line 67
    iget-object p1, p0, Ltextwarrior/common/WriteThread;->handler:Landroid/os/Handler;

    if-eqz p1, :cond_62

    const/16 p2, 0x201

    .line 68
    invoke-static {p1, p2}, Landroid/os/Message;->obtain(Landroid/os/Handler;I)Landroid/os/Message;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_62

    .line 72
    :cond_55
    iget-object p1, p0, Ltextwarrior/common/WriteThread;->handler:Landroid/os/Handler;

    if-eqz p1, :cond_62

    const/16 p2, 0x202

    .line 73
    invoke-static {p1, p2}, Landroid/os/Message;->obtain(Landroid/os/Handler;I)Landroid/os/Message;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_62
    :goto_62
    return-void

    :goto_63
    if-eqz v0, :cond_6d

    .line 61
    :try_start_65
    invoke-virtual {v0}, Ljava/io/OutputStreamWriter;->close()V
    :try_end_68
    .catch Ljava/io/IOException; {:try_start_65 .. :try_end_68} :catch_69

    goto :goto_6d

    :catch_69
    move-exception p2

    .line 63
    invoke-virtual {p2}, Ljava/io/IOException;->printStackTrace()V

    .line 65
    :cond_6d
    :goto_6d
    throw p1
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 30
    iget-object v0, p0, Ltextwarrior/common/WriteThread;->handler:Landroid/os/Handler;

    monitor-enter v0

    .line 31
    :try_start_3
    iget-object v1, p0, Ltextwarrior/common/WriteThread;->text:Ljava/lang/String;

    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Ltextwarrior/common/WriteThread;->outputPath:Ljava/lang/String;

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v1, v2}, Ltextwarrior/common/WriteThread;->writeFile(Ljava/lang/String;Ljava/io/File;)V

    .line 32
    monitor-exit v0

    return-void

    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw v1
.end method
