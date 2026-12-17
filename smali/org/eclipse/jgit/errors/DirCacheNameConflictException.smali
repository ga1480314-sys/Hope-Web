###### Class org.eclipse.jgit.errors.DirCacheNameConflictException (org.eclipse.jgit.errors.DirCacheNameConflictException)
.class public Lorg/eclipse/jgit/errors/DirCacheNameConflictException;
.super Ljava/lang/IllegalStateException;
.source "DirCacheNameConflictException.java"


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private final path1:Ljava/lang/String;

.field private final path2:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 33
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 34
    iput-object p1, p0, Lorg/eclipse/jgit/errors/DirCacheNameConflictException;->path1:Ljava/lang/String;

    .line 35
    iput-object p2, p0, Lorg/eclipse/jgit/errors/DirCacheNameConflictException;->path2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getPath1()Ljava/lang/String;
    .registers 2

    .line 44
    iget-object v0, p0, Lorg/eclipse/jgit/errors/DirCacheNameConflictException;->path1:Ljava/lang/String;

    return-object v0
.end method

.method public getPath2()Ljava/lang/String;
    .registers 2

    .line 53
    iget-object v0, p0, Lorg/eclipse/jgit/errors/DirCacheNameConflictException;->path2:Ljava/lang/String;

    return-object v0
.end method
