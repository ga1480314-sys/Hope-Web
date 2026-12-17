###### Class org.eclipse.jgit.util.SshSupport (org.eclipse.jgit.util.SshSupport)
.class public Lorg/eclipse/jgit/util/SshSupport;
.super Ljava/lang/Object;
.source "SshSupport.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static checkTimeout(Ljava/lang/String;IJ)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CommandFailedException;
        }
    .end annotation

    .line 155
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    sub-long/2addr v0, p2

    .line 157
    sget-object p2, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p2, v0, v1}, Ljava/util/concurrent/TimeUnit;->toSeconds(J)J

    move-result-wide p2

    long-to-int p2, p2

    sub-int p2, p1, p2

    if-lez p2, :cond_11

    return p2

    .line 160
    :cond_11
    new-instance p2, Lorg/eclipse/jgit/errors/CommandFailedException;

    .line 161
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p3

    iget-object p3, p3, Lorg/eclipse/jgit/internal/JGitText;->sshCommandTimeout:Ljava/lang/String;

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    const/4 p0, 0x1

    .line 162
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v0, p0

    .line 161
    invoke-static {p3, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 160
    invoke-direct {p2, v1, p0}, Lorg/eclipse/jgit/errors/CommandFailedException;-><init>(ILjava/lang/String;)V

    throw p2
.end method

.method public static runSshCommand(Lorg/eclipse/jgit/transport/URIish;Lorg/eclipse/jgit/transport/CredentialsProvider;Lorg/eclipse/jgit/util/FS;Ljava/lang/String;I)Ljava/lang/String;
    .registers 15
    .param p1    # Lorg/eclipse/jgit/transport/CredentialsProvider;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/CommandFailedException;
        }
    .end annotation

    .line 64
    new-instance v0, Lorg/eclipse/jgit/util/io/MessageWriter;

    invoke-direct {v0}, Lorg/eclipse/jgit/util/io/MessageWriter;-><init>()V

    .line 66
    new-instance v1, Lorg/eclipse/jgit/util/io/MessageWriter;

    invoke-direct {v1}, Lorg/eclipse/jgit/util/io/MessageWriter;-><init>()V

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 69
    :try_start_e
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v6

    .line 70
    invoke-static {}, Lorg/eclipse/jgit/transport/SshSessionFactory;->getInstance()Lorg/eclipse/jgit/transport/SshSessionFactory;

    move-result-object v8

    mul-int/lit16 v9, p4, 0x3e8

    invoke-virtual {v8, p0, p1, p2, v9}, Lorg/eclipse/jgit/transport/SshSessionFactory;->getSession(Lorg/eclipse/jgit/transport/URIish;Lorg/eclipse/jgit/transport/CredentialsProvider;Lorg/eclipse/jgit/util/FS;I)Lorg/eclipse/jgit/transport/RemoteSession;

    move-result-object p0
    :try_end_1c
    .catchall {:try_start_e .. :try_end_1c} :catchall_d5

    if-lez p4, :cond_23

    .line 74
    :try_start_1e
    invoke-static {p3, p4, v6, v7}, Lorg/eclipse/jgit/util/SshSupport;->checkTimeout(Ljava/lang/String;IJ)I

    move-result p1

    goto :goto_24

    :cond_23
    move p1, p4

    .line 76
    :goto_24
    invoke-interface {p0, p3, p1}, Lorg/eclipse/jgit/transport/RemoteSession;->exec(Ljava/lang/String;I)Ljava/lang/Process;

    move-result-object p2
    :try_end_28
    .catchall {:try_start_1e .. :try_end_28} :catchall_d2

    if-lez p4, :cond_2e

    .line 78
    :try_start_2a
    invoke-static {p3, p4, v6, v7}, Lorg/eclipse/jgit/util/SshSupport;->checkTimeout(Ljava/lang/String;IJ)I

    move-result p1

    .line 80
    :cond_2e
    new-instance v6, Lorg/eclipse/jgit/util/io/StreamCopyThread;

    invoke-virtual {p2}, Ljava/lang/Process;->getErrorStream()Ljava/io/InputStream;

    move-result-object v7

    .line 81
    invoke-virtual {v0}, Lorg/eclipse/jgit/util/io/MessageWriter;->getRawStream()Ljava/io/OutputStream;

    move-result-object v8

    .line 80
    invoke-direct {v6, v7, v8}, Lorg/eclipse/jgit/util/io/StreamCopyThread;-><init>(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    :try_end_3b
    .catchall {:try_start_2a .. :try_end_3b} :catchall_cf

    .line 82
    :try_start_3b
    invoke-virtual {v6}, Lorg/eclipse/jgit/util/io/StreamCopyThread;->start()V

    .line 83
    new-instance v7, Lorg/eclipse/jgit/util/io/StreamCopyThread;

    invoke-virtual {p2}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v8

    .line 84
    invoke-virtual {v1}, Lorg/eclipse/jgit/util/io/MessageWriter;->getRawStream()Ljava/io/OutputStream;

    move-result-object v9

    .line 83
    invoke-direct {v7, v8, v9}, Lorg/eclipse/jgit/util/io/StreamCopyThread;-><init>(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    :try_end_4b
    .catchall {:try_start_3b .. :try_end_4b} :catchall_cb

    .line 85
    :try_start_4b
    invoke-virtual {v7}, Lorg/eclipse/jgit/util/io/StreamCopyThread;->start()V
    :try_end_4e
    .catchall {:try_start_4b .. :try_end_4e} :catchall_c9

    if-gtz p4, :cond_55

    .line 89
    :try_start_50
    invoke-virtual {p2}, Ljava/lang/Process;->waitFor()I

    move p1, v3

    goto :goto_5c

    :cond_55
    int-to-long v8, p1

    .line 93
    sget-object p1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 92
    invoke-virtual {p2, v8, v9, p1}, Ljava/lang/Process;->waitFor(JLjava/util/concurrent/TimeUnit;)Z

    move-result p1

    :goto_5c
    if-eqz p1, :cond_63

    .line 96
    invoke-virtual {v1}, Lorg/eclipse/jgit/util/io/MessageWriter;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_62
    .catch Ljava/lang/InterruptedException; {:try_start_50 .. :try_end_62} :catch_63
    .catchall {:try_start_50 .. :try_end_62} :catchall_c9

    goto :goto_64

    :catch_63
    :cond_63
    move-object p1, v5

    .line 106
    :goto_64
    :try_start_64
    invoke-virtual {v6}, Lorg/eclipse/jgit/util/io/StreamCopyThread;->halt()V
    :try_end_67
    .catch Ljava/lang/InterruptedException; {:try_start_64 .. :try_end_67} :catch_6a
    .catchall {:try_start_64 .. :try_end_67} :catchall_68

    goto :goto_6a

    :catchall_68
    move-exception p0

    .line 111
    throw p0

    .line 115
    :catch_6a
    :goto_6a
    :try_start_6a
    invoke-virtual {v7}, Lorg/eclipse/jgit/util/io/StreamCopyThread;->halt()V
    :try_end_6d
    .catch Ljava/lang/InterruptedException; {:try_start_6a .. :try_end_6d} :catch_70
    .catchall {:try_start_6a .. :try_end_6d} :catchall_6e

    goto :goto_70

    :catchall_6e
    move-exception p0

    .line 120
    throw p0

    :catch_70
    :goto_70
    if-eqz p2, :cond_b6

    .line 124
    :try_start_72
    invoke-virtual {p2}, Ljava/lang/Process;->exitValue()I

    move-result v6

    if-eqz v6, :cond_95

    .line 125
    new-instance v5, Lorg/eclipse/jgit/errors/CommandFailedException;

    .line 126
    invoke-virtual {p2}, Ljava/lang/Process;->exitValue()I

    move-result v6

    .line 128
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v7

    iget-object v7, v7, Lorg/eclipse/jgit/internal/JGitText;->sshCommandFailed:Ljava/lang/String;

    new-array v8, v2, [Ljava/lang/Object;

    aput-object p3, v8, v4

    .line 129
    invoke-virtual {v0}, Lorg/eclipse/jgit/util/io/MessageWriter;->toString()Ljava/lang/String;

    move-result-object v9

    aput-object v9, v8, v3

    .line 127
    invoke-static {v7, v8}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    .line 125
    invoke-direct {v5, v6, v7}, Lorg/eclipse/jgit/errors/CommandFailedException;-><init>(ILjava/lang/String;)V

    .line 132
    :cond_95
    invoke-virtual {v1}, Lorg/eclipse/jgit/util/io/MessageWriter;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_99
    .catch Ljava/lang/IllegalThreadStateException; {:try_start_72 .. :try_end_99} :catch_9a

    goto :goto_b3

    .line 134
    :catch_9a
    new-instance v5, Lorg/eclipse/jgit/errors/CommandFailedException;

    .line 136
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v6

    iget-object v6, v6, Lorg/eclipse/jgit/internal/JGitText;->sshCommandTimeout:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p3, v2, v4

    .line 137
    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    aput-object p3, v2, v3

    .line 135
    invoke-static {v6, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    .line 134
    invoke-direct {v5, v4, p3}, Lorg/eclipse/jgit/errors/CommandFailedException;-><init>(ILjava/lang/String;)V

    .line 139
    :goto_b3
    invoke-virtual {p2}, Ljava/lang/Process;->destroy()V

    .line 141
    :cond_b6
    invoke-virtual {v0}, Lorg/eclipse/jgit/util/io/MessageWriter;->close()V

    .line 142
    invoke-virtual {v1}, Lorg/eclipse/jgit/util/io/MessageWriter;->close()V

    if-eqz p0, :cond_c5

    .line 144
    invoke-static {}, Lorg/eclipse/jgit/transport/SshSessionFactory;->getInstance()Lorg/eclipse/jgit/transport/SshSessionFactory;

    move-result-object p2

    invoke-virtual {p2, p0}, Lorg/eclipse/jgit/transport/SshSessionFactory;->releaseSession(Lorg/eclipse/jgit/transport/RemoteSession;)V

    :cond_c5
    if-nez v5, :cond_c8

    return-object p1

    .line 148
    :cond_c8
    throw v5

    :catchall_c9
    move-exception p1

    goto :goto_cd

    :catchall_cb
    move-exception p1

    move-object v7, v5

    :goto_cd
    move-object v5, v6

    goto :goto_d9

    :catchall_cf
    move-exception p1

    move-object v7, v5

    goto :goto_d9

    :catchall_d2
    move-exception p1

    move-object p2, v5

    goto :goto_d8

    :catchall_d5
    move-exception p1

    move-object p0, v5

    move-object p2, p0

    :goto_d8
    move-object v7, p2

    :goto_d9
    if-eqz v5, :cond_e1

    .line 106
    :try_start_db
    invoke-virtual {v5}, Lorg/eclipse/jgit/util/io/StreamCopyThread;->halt()V
    :try_end_de
    .catch Ljava/lang/InterruptedException; {:try_start_db .. :try_end_de} :catch_e1
    .catchall {:try_start_db .. :try_end_de} :catchall_df

    goto :goto_e1

    :catchall_df
    move-exception p0

    .line 111
    throw p0

    :catch_e1
    :cond_e1
    :goto_e1
    if-eqz v7, :cond_e9

    .line 115
    :try_start_e3
    invoke-virtual {v7}, Lorg/eclipse/jgit/util/io/StreamCopyThread;->halt()V
    :try_end_e6
    .catch Ljava/lang/InterruptedException; {:try_start_e3 .. :try_end_e6} :catch_e9
    .catchall {:try_start_e3 .. :try_end_e6} :catchall_e7

    goto :goto_e9

    :catchall_e7
    move-exception p0

    .line 120
    throw p0

    :catch_e9
    :cond_e9
    :goto_e9
    if-eqz p2, :cond_12e

    .line 124
    :try_start_eb
    invoke-virtual {p2}, Ljava/lang/Process;->exitValue()I

    move-result v5

    if-eqz v5, :cond_10e

    .line 125
    new-instance v5, Lorg/eclipse/jgit/errors/CommandFailedException;

    .line 126
    invoke-virtual {p2}, Ljava/lang/Process;->exitValue()I

    move-result v6

    .line 128
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v7

    iget-object v7, v7, Lorg/eclipse/jgit/internal/JGitText;->sshCommandFailed:Ljava/lang/String;

    new-array v8, v2, [Ljava/lang/Object;

    aput-object p3, v8, v4

    .line 129
    invoke-virtual {v0}, Lorg/eclipse/jgit/util/io/MessageWriter;->toString()Ljava/lang/String;

    move-result-object v9

    aput-object v9, v8, v3

    .line 127
    invoke-static {v7, v8}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    .line 125
    invoke-direct {v5, v6, v7}, Lorg/eclipse/jgit/errors/CommandFailedException;-><init>(ILjava/lang/String;)V

    .line 132
    :cond_10e
    invoke-virtual {v1}, Lorg/eclipse/jgit/util/io/MessageWriter;->toString()Ljava/lang/String;
    :try_end_111
    .catch Ljava/lang/IllegalThreadStateException; {:try_start_eb .. :try_end_111} :catch_112

    goto :goto_12b

    .line 134
    :catch_112
    new-instance v5, Lorg/eclipse/jgit/errors/CommandFailedException;

    .line 136
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v6

    iget-object v6, v6, Lorg/eclipse/jgit/internal/JGitText;->sshCommandTimeout:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p3, v2, v4

    .line 137
    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    aput-object p3, v2, v3

    .line 135
    invoke-static {v6, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    .line 134
    invoke-direct {v5, v4, p3}, Lorg/eclipse/jgit/errors/CommandFailedException;-><init>(ILjava/lang/String;)V

    .line 139
    :goto_12b
    invoke-virtual {p2}, Ljava/lang/Process;->destroy()V

    .line 141
    :cond_12e
    invoke-virtual {v0}, Lorg/eclipse/jgit/util/io/MessageWriter;->close()V

    .line 142
    invoke-virtual {v1}, Lorg/eclipse/jgit/util/io/MessageWriter;->close()V

    if-eqz p0, :cond_13d

    .line 144
    invoke-static {}, Lorg/eclipse/jgit/transport/SshSessionFactory;->getInstance()Lorg/eclipse/jgit/transport/SshSessionFactory;

    move-result-object p2

    invoke-virtual {p2, p0}, Lorg/eclipse/jgit/transport/SshSessionFactory;->releaseSession(Lorg/eclipse/jgit/transport/RemoteSession;)V

    .line 146
    :cond_13d
    throw p1
.end method
