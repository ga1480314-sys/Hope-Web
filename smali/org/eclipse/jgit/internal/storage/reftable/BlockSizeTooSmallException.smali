###### Class org.eclipse.jgit.internal.storage.reftable.BlockSizeTooSmallException (org.eclipse.jgit.internal.storage.reftable.BlockSizeTooSmallException)
.class public Lorg/eclipse/jgit/internal/storage/reftable/BlockSizeTooSmallException;
.super Ljava/io/IOException;
.source "BlockSizeTooSmallException.java"


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private final minBlockSize:I


# direct methods
.method constructor <init>(I)V
    .registers 2

    .line 24
    invoke-direct {p0}, Ljava/io/IOException;-><init>()V

    .line 25
    iput p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockSizeTooSmallException;->minBlockSize:I

    return-void
.end method


# virtual methods
.method public getMinimumBlockSize()I
    .registers 2

    .line 34
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockSizeTooSmallException;->minBlockSize:I

    return v0
.end method
