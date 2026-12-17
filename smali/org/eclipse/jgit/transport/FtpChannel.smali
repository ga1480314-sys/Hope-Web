###### Class org.eclipse.jgit.transport.FtpChannel (org.eclipse.jgit.transport.FtpChannel)
.class public interface abstract Lorg/eclipse/jgit/transport/FtpChannel;
.super Ljava/lang/Object;
.source "FtpChannel.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/transport/FtpChannel$DirEntry;,
        Lorg/eclipse/jgit/transport/FtpChannel$FtpException;
    }
.end annotation


# virtual methods
.method public abstract cd(Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract connect(ILjava/util/concurrent/TimeUnit;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public delete(Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 187
    :try_start_0
    invoke-interface {p0, p1}, Lorg/eclipse/jgit/transport/FtpChannel;->rm(Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_3} :catch_e
    .catch Lorg/eclipse/jgit/transport/FtpChannel$FtpException; {:try_start_0 .. :try_end_3} :catch_4

    goto :goto_e

    :catch_4
    move-exception p1

    .line 191
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/FtpChannel$FtpException;->getStatus()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_d

    return-void

    .line 194
    :cond_d
    throw p1

    :catch_e
    :goto_e
    return-void
.end method

.method public abstract disconnect()V
.end method

.method public abstract get(Ljava/lang/String;)Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract isConnected()Z
.end method

.method public abstract ls(Ljava/lang/String;)Ljava/util/Collection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/transport/FtpChannel$DirEntry;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract mkdir(Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract put(Ljava/lang/String;)Ljava/io/OutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract pwd()Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract rename(Ljava/lang/String;Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract rm(Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract rmdir(Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

###### Class org.eclipse.jgit.transport.FtpChannel.DirEntry (org.eclipse.jgit.transport.FtpChannel$DirEntry)
.class public interface abstract Lorg/eclipse/jgit/transport/FtpChannel$DirEntry;
.super Ljava/lang/Object;
.source "FtpChannel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/FtpChannel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "DirEntry"
.end annotation


# virtual methods
.method public abstract getFilename()Ljava/lang/String;
.end method

.method public abstract getModifiedTime()J
.end method

.method public abstract isDirectory()Z
.end method

###### Class org.eclipse.jgit.transport.FtpChannel.FtpException (org.eclipse.jgit.transport.FtpChannel$FtpException)
.class public Lorg/eclipse/jgit/transport/FtpChannel$FtpException;
.super Ljava/io/IOException;
.source "FtpChannel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/FtpChannel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "FtpException"
.end annotation


# static fields
.field public static final EOF:I = 0x1

.field public static final NO_PERMISSION:I = 0x3

.field public static final NO_SUCH_FILE:I = 0x2

.field public static final OK:I = 0x0

.field public static final PROTOCOL_ERROR:I = 0x5

.field public static final UNSPECIFIED_FAILURE:I = 0x4

.field public static final UNSUPPORTED:I = 0x8

.field private static final serialVersionUID:J = 0x639823a0b0a6907cL


# instance fields
.field private final status:I


# direct methods
.method public constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 52
    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 53
    iput p2, p0, Lorg/eclipse/jgit/transport/FtpChannel$FtpException;->status:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ILjava/lang/Throwable;)V
    .registers 4

    .line 57
    invoke-direct {p0, p1, p3}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 58
    iput p2, p0, Lorg/eclipse/jgit/transport/FtpChannel$FtpException;->status:I

    return-void
.end method


# virtual methods
.method public getStatus()I
    .registers 2

    .line 62
    iget v0, p0, Lorg/eclipse/jgit/transport/FtpChannel$FtpException;->status:I

    return v0
.end method
