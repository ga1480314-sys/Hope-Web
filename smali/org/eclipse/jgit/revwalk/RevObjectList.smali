###### Class org.eclipse.jgit.revwalk.RevObjectList (org.eclipse.jgit.revwalk.RevObjectList)
.class public Lorg/eclipse/jgit/revwalk/RevObjectList;
.super Ljava/util/AbstractList;
.source "RevObjectList.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/revwalk/RevObjectList$Block;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Lorg/eclipse/jgit/revwalk/RevObject;",
        ">",
        "Ljava/util/AbstractList<",
        "TE;>;"
    }
.end annotation


# static fields
.field static final BLOCK_SHIFT:I = 0x8

.field static final BLOCK_SIZE:I = 0x100


# instance fields
.field protected contents:Lorg/eclipse/jgit/revwalk/RevObjectList$Block;

.field protected size:I


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 46
    invoke-direct {p0}, Ljava/util/AbstractList;-><init>()V

    .line 38
    new-instance v0, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;-><init>(I)V

    iput-object v0, p0, Lorg/eclipse/jgit/revwalk/RevObjectList;->contents:Lorg/eclipse/jgit/revwalk/RevObjectList$Block;

    .line 41
    iput v1, p0, Lorg/eclipse/jgit/revwalk/RevObjectList;->size:I

    return-void
.end method


# virtual methods
.method public bridge synthetic add(ILjava/lang/Object;)V
    .registers 3

    .line 1
    check-cast p2, Lorg/eclipse/jgit/revwalk/RevObject;

    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/revwalk/RevObjectList;->add(ILorg/eclipse/jgit/revwalk/RevObject;)V

    return-void
.end method

.method public add(ILorg/eclipse/jgit/revwalk/RevObject;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITE;)V"
        }
    .end annotation

    .line 53
    iget v0, p0, Lorg/eclipse/jgit/revwalk/RevObjectList;->size:I

    const/4 v1, 0x1

    if-ne p1, v0, :cond_e

    .line 57
    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/revwalk/RevObjectList;->set(ILorg/eclipse/jgit/revwalk/RevObject;)Lorg/eclipse/jgit/revwalk/RevObject;

    .line 58
    iget p1, p0, Lorg/eclipse/jgit/revwalk/RevObjectList;->size:I

    add-int/2addr p1, v1

    iput p1, p0, Lorg/eclipse/jgit/revwalk/RevObjectList;->size:I

    return-void

    .line 54
    :cond_e
    new-instance p2, Ljava/lang/UnsupportedOperationException;

    .line 55
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->unsupportedOperationNotAddAtEnd:Ljava/lang/String;

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    .line 56
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v1, v2

    .line 54
    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public clear()V
    .registers 3

    .line 107
    new-instance v0, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;-><init>(I)V

    iput-object v0, p0, Lorg/eclipse/jgit/revwalk/RevObjectList;->contents:Lorg/eclipse/jgit/revwalk/RevObjectList$Block;

    .line 108
    iput v1, p0, Lorg/eclipse/jgit/revwalk/RevObjectList;->size:I

    return-void
.end method

.method public bridge synthetic get(I)Ljava/lang/Object;
    .registers 2

    .line 1
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/revwalk/RevObjectList;->get(I)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object p1

    return-object p1
.end method

.method public get(I)Lorg/eclipse/jgit/revwalk/RevObject;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TE;"
        }
    .end annotation

    .line 87
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevObjectList;->contents:Lorg/eclipse/jgit/revwalk/RevObjectList$Block;

    .line 88
    iget v1, v0, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;->shift:I

    shr-int v1, p1, v1

    const/16 v2, 0x400

    const/4 v3, 0x0

    if-lt v1, v2, :cond_c

    return-object v3

    :cond_c
    :goto_c
    if-eqz v0, :cond_23

    .line 90
    iget v1, v0, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;->shift:I

    if-gtz v1, :cond_13

    goto :goto_23

    .line 91
    :cond_13
    iget v1, v0, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;->shift:I

    shr-int v1, p1, v1

    .line 92
    iget v2, v0, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;->shift:I

    shl-int v2, v1, v2

    sub-int/2addr p1, v2

    .line 93
    iget-object v0, v0, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;->contents:[Ljava/lang/Object;

    aget-object v0, v0, v1

    check-cast v0, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;

    goto :goto_c

    :cond_23
    :goto_23
    if-eqz v0, :cond_2c

    .line 95
    iget-object v0, v0, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;->contents:[Ljava/lang/Object;

    aget-object p1, v0, p1

    move-object v3, p1

    check-cast v3, Lorg/eclipse/jgit/revwalk/RevObject;

    :cond_2c
    return-object v3
.end method

.method public bridge synthetic set(ILjava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 1
    check-cast p2, Lorg/eclipse/jgit/revwalk/RevObject;

    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/revwalk/RevObjectList;->set(ILorg/eclipse/jgit/revwalk/RevObject;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object p1

    return-object p1
.end method

.method public set(ILorg/eclipse/jgit/revwalk/RevObject;)Lorg/eclipse/jgit/revwalk/RevObject;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITE;)TE;"
        }
    .end annotation

    .line 65
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevObjectList;->contents:Lorg/eclipse/jgit/revwalk/RevObjectList$Block;

    .line 66
    :goto_2
    iget v1, v0, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;->shift:I

    shr-int v1, p1, v1

    const/16 v2, 0x100

    if-ge v1, v2, :cond_3c

    .line 71
    :goto_a
    iget v1, v0, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;->shift:I

    if-gtz v1, :cond_19

    .line 78
    iget-object v1, v0, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;->contents:[Ljava/lang/Object;

    aget-object v1, v1, p1

    .line 79
    iget-object v0, v0, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;->contents:[Ljava/lang/Object;

    aput-object p2, v0, p1

    .line 80
    check-cast v1, Lorg/eclipse/jgit/revwalk/RevObject;

    return-object v1

    .line 72
    :cond_19
    iget v1, v0, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;->shift:I

    shr-int v1, p1, v1

    .line 73
    iget v2, v0, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;->shift:I

    shl-int v2, v1, v2

    sub-int/2addr p1, v2

    .line 74
    iget-object v2, v0, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;->contents:[Ljava/lang/Object;

    aget-object v2, v2, v1

    if-nez v2, :cond_35

    .line 75
    iget-object v2, v0, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;->contents:[Ljava/lang/Object;

    new-instance v3, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;

    iget v4, v0, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;->shift:I

    add-int/lit8 v4, v4, -0x8

    invoke-direct {v3, v4}, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;-><init>(I)V

    aput-object v3, v2, v1

    .line 76
    :cond_35
    iget-object v0, v0, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;->contents:[Ljava/lang/Object;

    aget-object v0, v0, v1

    check-cast v0, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;

    goto :goto_a

    .line 67
    :cond_3c
    new-instance v1, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;

    iget v0, v0, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;->shift:I

    add-int/lit8 v0, v0, 0x8

    invoke-direct {v1, v0}, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;-><init>(I)V

    .line 68
    iget-object v0, v1, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;->contents:[Ljava/lang/Object;

    const/4 v2, 0x0

    iget-object v3, p0, Lorg/eclipse/jgit/revwalk/RevObjectList;->contents:Lorg/eclipse/jgit/revwalk/RevObjectList$Block;

    aput-object v3, v0, v2

    .line 69
    iput-object v1, p0, Lorg/eclipse/jgit/revwalk/RevObjectList;->contents:Lorg/eclipse/jgit/revwalk/RevObjectList$Block;

    move-object v0, v1

    goto :goto_2
.end method

.method public size()I
    .registers 2

    .line 101
    iget v0, p0, Lorg/eclipse/jgit/revwalk/RevObjectList;->size:I

    return v0
.end method

###### Class org.eclipse.jgit.revwalk.RevObjectList.Block (org.eclipse.jgit.revwalk.RevObjectList$Block)
.class public Lorg/eclipse/jgit/revwalk/RevObjectList$Block;
.super Ljava/lang/Object;
.source "RevObjectList.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/revwalk/RevObjectList;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xc
    name = "Block"
.end annotation


# instance fields
.field final contents:[Ljava/lang/Object;

.field final shift:I


# direct methods
.method constructor <init>(I)V
    .registers 3

    .line 117
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x100

    new-array v0, v0, [Ljava/lang/Object;

    .line 113
    iput-object v0, p0, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;->contents:[Ljava/lang/Object;

    .line 118
    iput p1, p0, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;->shift:I

    return-void
.end method
