###### Class org.eclipse.jgit.revwalk.RevObject (org.eclipse.jgit.revwalk.RevObject)
.class public abstract Lorg/eclipse/jgit/revwalk/RevObject;
.super Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;
.source "RevObject.java"


# static fields
.field static final PARSED:I = 0x1


# instance fields
.field flags:I


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 2

    .line 31
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    return-void
.end method


# virtual methods
.method public final add(Lorg/eclipse/jgit/revwalk/RevFlag;)V
    .registers 3

    .line 100
    iget v0, p0, Lorg/eclipse/jgit/revwalk/RevObject;->flags:I

    iget p1, p1, Lorg/eclipse/jgit/revwalk/RevFlag;->mask:I

    or-int/2addr p1, v0

    iput p1, p0, Lorg/eclipse/jgit/revwalk/RevObject;->flags:I

    return-void
.end method

.method public final add(Lorg/eclipse/jgit/revwalk/RevFlagSet;)V
    .registers 3

    .line 110
    iget v0, p0, Lorg/eclipse/jgit/revwalk/RevObject;->flags:I

    iget p1, p1, Lorg/eclipse/jgit/revwalk/RevFlagSet;->mask:I

    or-int/2addr p1, v0

    iput p1, p0, Lorg/eclipse/jgit/revwalk/RevObject;->flags:I

    return-void
.end method

.method protected appendCoreFlags(Ljava/lang/StringBuilder;)V
    .registers 4

    .line 154
    iget v0, p0, Lorg/eclipse/jgit/revwalk/RevObject;->flags:I

    and-int/lit8 v0, v0, 0x20

    const/16 v1, 0x2d

    if-eqz v0, :cond_b

    const/16 v0, 0x6f

    goto :goto_c

    :cond_b
    move v0, v1

    :goto_c
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 155
    iget v0, p0, Lorg/eclipse/jgit/revwalk/RevObject;->flags:I

    and-int/lit8 v0, v0, 0x40

    if-eqz v0, :cond_18

    const/16 v0, 0x71

    goto :goto_19

    :cond_18
    move v0, v1

    :goto_19
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 156
    iget v0, p0, Lorg/eclipse/jgit/revwalk/RevObject;->flags:I

    and-int/lit8 v0, v0, 0x10

    if-eqz v0, :cond_25

    const/16 v0, 0x74

    goto :goto_26

    :cond_25
    move v0, v1

    :goto_26
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 157
    iget v0, p0, Lorg/eclipse/jgit/revwalk/RevObject;->flags:I

    and-int/lit8 v0, v0, 0x8

    if-eqz v0, :cond_32

    const/16 v0, 0x72

    goto :goto_33

    :cond_32
    move v0, v1

    :goto_33
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 158
    iget v0, p0, Lorg/eclipse/jgit/revwalk/RevObject;->flags:I

    and-int/lit8 v0, v0, 0x4

    if-eqz v0, :cond_3f

    const/16 v0, 0x75

    goto :goto_40

    :cond_3f
    move v0, v1

    :goto_40
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 159
    iget v0, p0, Lorg/eclipse/jgit/revwalk/RevObject;->flags:I

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_4c

    const/16 v0, 0x73

    goto :goto_4d

    :cond_4c
    move v0, v1

    :goto_4d
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 160
    iget v0, p0, Lorg/eclipse/jgit/revwalk/RevObject;->flags:I

    and-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_58

    const/16 v1, 0x70

    :cond_58
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    return-void
.end method

.method public final getId()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 1

    return-object p0
.end method

.method public abstract getType()I
.end method

.method public final has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z
    .registers 3

    .line 64
    iget v0, p0, Lorg/eclipse/jgit/revwalk/RevObject;->flags:I

    iget p1, p1, Lorg/eclipse/jgit/revwalk/RevFlag;->mask:I

    and-int/2addr p1, v0

    if-eqz p1, :cond_9

    const/4 p1, 0x1

    return p1

    :cond_9
    const/4 p1, 0x0

    return p1
.end method

.method public final hasAll(Lorg/eclipse/jgit/revwalk/RevFlagSet;)Z
    .registers 4

    .line 88
    iget v0, p0, Lorg/eclipse/jgit/revwalk/RevObject;->flags:I

    iget v1, p1, Lorg/eclipse/jgit/revwalk/RevFlagSet;->mask:I

    and-int/2addr v0, v1

    iget p1, p1, Lorg/eclipse/jgit/revwalk/RevFlagSet;->mask:I

    if-ne v0, p1, :cond_b

    const/4 p1, 0x1

    return p1

    :cond_b
    const/4 p1, 0x0

    return p1
.end method

.method public final hasAny(Lorg/eclipse/jgit/revwalk/RevFlagSet;)Z
    .registers 3

    .line 76
    iget v0, p0, Lorg/eclipse/jgit/revwalk/RevObject;->flags:I

    iget p1, p1, Lorg/eclipse/jgit/revwalk/RevFlagSet;->mask:I

    and-int/2addr p1, v0

    if-eqz p1, :cond_9

    const/4 p1, 0x1

    return p1

    :cond_9
    const/4 p1, 0x0

    return p1
.end method

.method abstract parseBody(Lorg/eclipse/jgit/revwalk/RevWalk;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method abstract parseHeaders(Lorg/eclipse/jgit/revwalk/RevWalk;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public final remove(Lorg/eclipse/jgit/revwalk/RevFlag;)V
    .registers 3

    .line 122
    iget v0, p0, Lorg/eclipse/jgit/revwalk/RevObject;->flags:I

    iget p1, p1, Lorg/eclipse/jgit/revwalk/RevFlag;->mask:I

    not-int p1, p1

    and-int/2addr p1, v0

    iput p1, p0, Lorg/eclipse/jgit/revwalk/RevObject;->flags:I

    return-void
.end method

.method public final remove(Lorg/eclipse/jgit/revwalk/RevFlagSet;)V
    .registers 3

    .line 132
    iget v0, p0, Lorg/eclipse/jgit/revwalk/RevObject;->flags:I

    iget p1, p1, Lorg/eclipse/jgit/revwalk/RevFlagSet;->mask:I

    not-int p1, p1

    and-int/2addr p1, v0

    iput p1, p0, Lorg/eclipse/jgit/revwalk/RevObject;->flags:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 138
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 139
    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/RevObject;->getType()I

    move-result v1

    invoke-static {v1}, Lorg/eclipse/jgit/lib/Constants;->typeString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x20

    .line 140
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 141
    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/RevObject;->name()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 142
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 143
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/revwalk/RevObject;->appendCoreFlags(Ljava/lang/StringBuilder;)V

    .line 144
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
