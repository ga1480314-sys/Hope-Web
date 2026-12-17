###### Class org.eclipse.jgit.transport.UploadPackInternalServerErrorException (org.eclipse.jgit.transport.UploadPackInternalServerErrorException)
.class public Lorg/eclipse/jgit/transport/UploadPackInternalServerErrorException;
.super Ljava/io/IOException;
.source "UploadPackInternalServerErrorException.java"


# static fields
.field private static final serialVersionUID:J = 0x1L


# direct methods
.method public constructor <init>(Ljava/lang/Throwable;)V
    .registers 2

    .line 27
    invoke-direct {p0}, Ljava/io/IOException;-><init>()V

    .line 28
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/transport/UploadPackInternalServerErrorException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    return-void
.end method
