###### Class org.eclipse.jgit.treewalk.filter.PathFilterGroup (org.eclipse.jgit.treewalk.filter.PathFilterGroup)
.class public Lorg/eclipse/jgit/treewalk/filter/PathFilterGroup;
.super Ljava/lang/Object;
.source "PathFilterGroup.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/treewalk/filter/PathFilterGroup$Group;,
        Lorg/eclipse/jgit/treewalk/filter/PathFilterGroup$Single;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static create(Ljava/util/Collection;)Lorg/eclipse/jgit/treewalk/filter/TreeFilter;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/treewalk/filter/PathFilter;",
            ">;)",
            "Lorg/eclipse/jgit/treewalk/filter/TreeFilter;"
        }
    .end annotation

    .line 102
    invoke-interface {p0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_14

    .line 105
    invoke-interface {p0}, Ljava/util/Collection;->size()I

    move-result v0

    new-array v0, v0, [Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    .line 106
    invoke-interface {p0, v0}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 107
    invoke-static {v0}, Lorg/eclipse/jgit/treewalk/filter/PathFilterGroup;->create([Lorg/eclipse/jgit/treewalk/filter/PathFilter;)Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    move-result-object p0

    return-object p0

    .line 103
    :cond_14
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 104
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->atLeastOnePathIsRequired:Ljava/lang/String;

    .line 103
    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static create([Lorg/eclipse/jgit/treewalk/filter/PathFilter;)Lorg/eclipse/jgit/treewalk/filter/TreeFilter;
    .registers 4

    .line 111
    array-length v0, p0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_e

    .line 112
    new-instance v0, Lorg/eclipse/jgit/treewalk/filter/PathFilterGroup$Single;

    const/4 v1, 0x0

    aget-object p0, p0, v1

    invoke-direct {v0, p0, v2}, Lorg/eclipse/jgit/treewalk/filter/PathFilterGroup$Single;-><init>(Lorg/eclipse/jgit/treewalk/filter/PathFilter;Lorg/eclipse/jgit/treewalk/filter/PathFilterGroup$Single;)V

    return-object v0

    .line 113
    :cond_e
    new-instance v0, Lorg/eclipse/jgit/treewalk/filter/PathFilterGroup$Group;

    invoke-direct {v0, p0, v2}, Lorg/eclipse/jgit/treewalk/filter/PathFilterGroup$Group;-><init>([Lorg/eclipse/jgit/treewalk/filter/PathFilter;Lorg/eclipse/jgit/treewalk/filter/PathFilterGroup$Group;)V

    return-object v0
.end method

.method public static createFromStrings(Ljava/util/Collection;)Lorg/eclipse/jgit/treewalk/filter/TreeFilter;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;)",
            "Lorg/eclipse/jgit/treewalk/filter/TreeFilter;"
        }
    .end annotation

    .line 53
    invoke-interface {p0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2c

    .line 56
    invoke-interface {p0}, Ljava/util/Collection;->size()I

    move-result v0

    new-array v0, v0, [Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    .line 58
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v1, 0x0

    :goto_11
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1c

    .line 60
    invoke-static {v0}, Lorg/eclipse/jgit/treewalk/filter/PathFilterGroup;->create([Lorg/eclipse/jgit/treewalk/filter/PathFilter;)Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    move-result-object p0

    return-object p0

    .line 58
    :cond_1c
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    add-int/lit8 v3, v1, 0x1

    .line 59
    invoke-static {v2}, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->create(Ljava/lang/String;)Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    move-result-object v2

    aput-object v2, v0, v1

    move v1, v3

    goto :goto_11

    .line 54
    :cond_2c
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 55
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->atLeastOnePathIsRequired:Ljava/lang/String;

    .line 54
    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static varargs createFromStrings([Ljava/lang/String;)Lorg/eclipse/jgit/treewalk/filter/TreeFilter;
    .registers 5

    .line 80
    array-length v0, p0

    if-eqz v0, :cond_19

    .line 83
    array-length v0, p0

    .line 84
    new-array v1, v0, [Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    const/4 v2, 0x0

    :goto_7
    if-lt v2, v0, :cond_e

    .line 87
    invoke-static {v1}, Lorg/eclipse/jgit/treewalk/filter/PathFilterGroup;->create([Lorg/eclipse/jgit/treewalk/filter/PathFilter;)Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    move-result-object p0

    return-object p0

    .line 86
    :cond_e
    aget-object v3, p0, v2

    invoke-static {v3}, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->create(Ljava/lang/String;)Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    move-result-object v3

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 81
    :cond_19
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 82
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->atLeastOnePathIsRequired:Ljava/lang/String;

    .line 81
    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

###### Class org.eclipse.jgit.treewalk.filter.PathFilterGroup.Group (org.eclipse.jgit.treewalk.filter.PathFilterGroup$Group)
.class Lorg/eclipse/jgit/treewalk/filter/PathFilterGroup$Group;
.super Lorg/eclipse/jgit/treewalk/filter/TreeFilter;
.source "PathFilterGroup.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/treewalk/filter/PathFilterGroup;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Group"
.end annotation


# instance fields
.field private fullpaths:Lorg/eclipse/jgit/treewalk/filter/ByteArraySet;

.field private max:[B

.field private prefixes:Lorg/eclipse/jgit/treewalk/filter/ByteArraySet;


# direct methods
.method private constructor <init>([Lorg/eclipse/jgit/treewalk/filter/PathFilter;)V
    .registers 11

    .line 158
    invoke-direct {p0}, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;-><init>()V

    .line 159
    new-instance v0, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet;

    array-length v1, p1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet;-><init>(I)V

    iput-object v0, p0, Lorg/eclipse/jgit/treewalk/filter/PathFilterGroup$Group;->fullpaths:Lorg/eclipse/jgit/treewalk/filter/ByteArraySet;

    .line 160
    new-instance v0, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet;

    array-length v1, p1

    div-int/lit8 v1, v1, 0x5

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet;-><init>(I)V

    iput-object v0, p0, Lorg/eclipse/jgit/treewalk/filter/PathFilterGroup$Group;->prefixes:Lorg/eclipse/jgit/treewalk/filter/ByteArraySet;

    const/4 v0, 0x0

    .line 166
    aget-object v1, p1, v0

    iget-object v1, v1, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->pathRaw:[B

    iput-object v1, p0, Lorg/eclipse/jgit/treewalk/filter/PathFilterGroup$Group;->max:[B

    .line 167
    new-instance v1, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet$Hasher;

    const/4 v2, 0x0

    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet$Hasher;-><init>([BI)V

    .line 168
    array-length v2, p1

    move v3, v0

    :goto_24
    if-lt v3, v2, :cond_49

    .line 185
    iget-object p1, p0, Lorg/eclipse/jgit/treewalk/filter/PathFilterGroup$Group;->max:[B

    array-length p1, p1

    add-int/lit8 v4, p1, 0x1

    new-array v5, v4, [B

    .line 186
    :goto_2d
    iget-object p1, p0, Lorg/eclipse/jgit/treewalk/filter/PathFilterGroup$Group;->max:[B

    array-length v1, p1

    const/16 v2, 0x2f

    if-lt v0, v1, :cond_3b

    add-int/lit8 v4, v4, -0x1

    .line 191
    aput-byte v2, v5, v4

    .line 192
    iput-object v5, p0, Lorg/eclipse/jgit/treewalk/filter/PathFilterGroup$Group;->max:[B

    return-void

    .line 187
    :cond_3b
    aget-byte p1, p1, v0

    and-int/lit16 v1, p1, 0xff

    if-ge v1, v2, :cond_44

    .line 188
    aput-byte v2, v5, v0

    goto :goto_46

    .line 190
    :cond_44
    aput-byte p1, v5, v0

    :goto_46
    add-int/lit8 v0, v0, 0x1

    goto :goto_2d

    .line 168
    :cond_49
    aget-object v4, p1, v3

    .line 169
    iget-object v5, v4, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->pathRaw:[B

    iget-object v6, v4, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->pathRaw:[B

    array-length v6, v6

    invoke-virtual {v1, v5, v6}, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet$Hasher;->init([BI)V

    .line 170
    :cond_53
    :goto_53
    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet$Hasher;->hasNext()Z

    move-result v5

    if-nez v5, :cond_78

    .line 175
    iget-object v5, p0, Lorg/eclipse/jgit/treewalk/filter/PathFilterGroup$Group;->fullpaths:Lorg/eclipse/jgit/treewalk/filter/ByteArraySet;

    iget-object v6, v4, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->pathRaw:[B

    iget-object v7, v4, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->pathRaw:[B

    array-length v7, v7

    .line 176
    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet$Hasher;->getHash()I

    move-result v8

    .line 175
    invoke-virtual {v5, v6, v7, v8}, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet;->addIfAbsent([BII)[B

    .line 177
    iget-object v5, p0, Lorg/eclipse/jgit/treewalk/filter/PathFilterGroup$Group;->max:[B

    iget-object v6, v4, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->pathRaw:[B

    invoke-static {v5, v6}, Lorg/eclipse/jgit/treewalk/filter/PathFilterGroup$Group;->compare([B[B)I

    move-result v5

    if-gez v5, :cond_75

    .line 178
    iget-object v4, v4, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->pathRaw:[B

    iput-object v4, p0, Lorg/eclipse/jgit/treewalk/filter/PathFilterGroup$Group;->max:[B

    :cond_75
    add-int/lit8 v3, v3, 0x1

    goto :goto_24

    .line 171
    :cond_78
    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet$Hasher;->nextHash()I

    move-result v5

    .line 172
    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet$Hasher;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_53

    .line 173
    iget-object v6, p0, Lorg/eclipse/jgit/treewalk/filter/PathFilterGroup$Group;->prefixes:Lorg/eclipse/jgit/treewalk/filter/ByteArraySet;

    iget-object v7, v4, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->pathRaw:[B

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet$Hasher;->length()I

    move-result v8

    invoke-virtual {v6, v7, v8, v5}, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet;->addIfAbsent([BII)[B

    goto :goto_53
.end method

.method synthetic constructor <init>([Lorg/eclipse/jgit/treewalk/filter/PathFilter;Lorg/eclipse/jgit/treewalk/filter/PathFilterGroup$Group;)V
    .registers 3

    .line 158
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/treewalk/filter/PathFilterGroup$Group;-><init>([Lorg/eclipse/jgit/treewalk/filter/PathFilter;)V

    return-void
.end method

.method private static compare([B[B)I
    .registers 5

    const/4 v0, 0x0

    .line 197
    :goto_1
    array-length v1, p0

    if-ge v0, v1, :cond_17

    array-length v1, p1

    if-lt v0, v1, :cond_8

    goto :goto_17

    .line 198
    :cond_8
    aget-byte v1, p0, v0

    and-int/lit16 v1, v1, 0xff

    .line 199
    aget-byte v2, p1, v0

    and-int/lit16 v2, v2, 0xff

    sub-int/2addr v1, v2

    if-eqz v1, :cond_14

    return v1

    :cond_14
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 205
    :cond_17
    :goto_17
    array-length p0, p0

    array-length p1, p1

    sub-int/2addr p0, p1

    return p0
.end method


# virtual methods
.method public bridge synthetic clone()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/filter/PathFilterGroup$Group;->clone()Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    move-result-object v0

    return-object v0
.end method

.method public clone()Lorg/eclipse/jgit/treewalk/filter/TreeFilter;
    .registers 1

    return-object p0
.end method

.method public include(Lorg/eclipse/jgit/treewalk/TreeWalk;)Z
    .registers 8

    .line 211
    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getRawPath()[B

    move-result-object v0

    .line 212
    new-instance v1, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet$Hasher;

    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getPathLength()I

    move-result v2

    invoke-direct {v1, v0, v2}, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet$Hasher;-><init>([BI)V

    .line 213
    :cond_d
    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet$Hasher;->hasNext()Z

    move-result v2

    if-nez v2, :cond_21

    .line 222
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/filter/PathFilterGroup$Group;->max:[B

    array-length v1, v0

    invoke-virtual {p1, v0, v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->isPathPrefix([BI)I

    move-result p1

    if-gtz p1, :cond_1e

    const/4 p1, 0x0

    return p1

    .line 224
    :cond_1e
    sget-object p1, Lorg/eclipse/jgit/errors/StopWalkException;->INSTANCE:Lorg/eclipse/jgit/errors/StopWalkException;

    throw p1

    .line 214
    :cond_21
    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet$Hasher;->nextHash()I

    move-result v2

    .line 215
    iget-object v3, p0, Lorg/eclipse/jgit/treewalk/filter/PathFilterGroup$Group;->fullpaths:Lorg/eclipse/jgit/treewalk/filter/ByteArraySet;

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet$Hasher;->length()I

    move-result v4

    invoke-virtual {v3, v0, v4, v2}, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet;->contains([BII)Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_33

    return v4

    .line 217
    :cond_33
    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet$Hasher;->hasNext()Z

    move-result v3

    if-nez v3, :cond_d

    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->isSubtree()Z

    move-result v3

    if-eqz v3, :cond_d

    .line 218
    iget-object v3, p0, Lorg/eclipse/jgit/treewalk/filter/PathFilterGroup$Group;->prefixes:Lorg/eclipse/jgit/treewalk/filter/ByteArraySet;

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet$Hasher;->length()I

    move-result v5

    invoke-virtual {v3, v0, v5, v2}, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet;->contains([BII)Z

    move-result v2

    if-eqz v2, :cond_d

    return v4
.end method

.method public shouldBeRecursive()Z
    .registers 2

    .line 231
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/filter/PathFilterGroup$Group;->prefixes:Lorg/eclipse/jgit/treewalk/filter/ByteArraySet;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 8

    .line 241
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "FAST("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 244
    iget-object v1, p0, Lorg/eclipse/jgit/treewalk/filter/PathFilterGroup$Group;->fullpaths:Lorg/eclipse/jgit/treewalk/filter/ByteArraySet;

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet;->toArray()[[B

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x1

    const/4 v4, 0x0

    move v5, v4

    :goto_11
    if-lt v5, v2, :cond_1d

    const-string v1, ")"

    .line 251
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 252
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 244
    :cond_1d
    aget-object v6, v1, v5

    if-nez v3, :cond_26

    const-string v3, " OR "

    .line 246
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 248
    :cond_26
    invoke-static {v6}, Lorg/eclipse/jgit/util/RawParseUtils;->decode([B)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    move v3, v4

    goto :goto_11
.end method

###### Class org.eclipse.jgit.treewalk.filter.PathFilterGroup.Single (org.eclipse.jgit.treewalk.filter.PathFilterGroup$Single)
.class Lorg/eclipse/jgit/treewalk/filter/PathFilterGroup$Single;
.super Lorg/eclipse/jgit/treewalk/filter/TreeFilter;
.source "PathFilterGroup.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/treewalk/filter/PathFilterGroup;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Single"
.end annotation


# instance fields
.field private final path:Lorg/eclipse/jgit/treewalk/filter/PathFilter;

.field private final raw:[B


# direct methods
.method private constructor <init>(Lorg/eclipse/jgit/treewalk/filter/PathFilter;)V
    .registers 2

    .line 121
    invoke-direct {p0}, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;-><init>()V

    .line 122
    iput-object p1, p0, Lorg/eclipse/jgit/treewalk/filter/PathFilterGroup$Single;->path:Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    .line 123
    iget-object p1, p1, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->pathRaw:[B

    iput-object p1, p0, Lorg/eclipse/jgit/treewalk/filter/PathFilterGroup$Single;->raw:[B

    return-void
.end method

.method synthetic constructor <init>(Lorg/eclipse/jgit/treewalk/filter/PathFilter;Lorg/eclipse/jgit/treewalk/filter/PathFilterGroup$Single;)V
    .registers 3

    .line 121
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/treewalk/filter/PathFilterGroup$Single;-><init>(Lorg/eclipse/jgit/treewalk/filter/PathFilter;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic clone()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/filter/PathFilterGroup$Single;->clone()Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    move-result-object v0

    return-object v0
.end method

.method public clone()Lorg/eclipse/jgit/treewalk/filter/TreeFilter;
    .registers 1

    return-object p0
.end method

.method public include(Lorg/eclipse/jgit/treewalk/TreeWalk;)Z
    .registers 4

    .line 128
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/filter/PathFilterGroup$Single;->raw:[B

    array-length v1, v0

    invoke-virtual {p1, v0, v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->isPathPrefix([BI)I

    move-result p1

    if-gtz p1, :cond_f

    if-nez p1, :cond_d

    const/4 p1, 0x1

    return p1

    :cond_d
    const/4 p1, 0x0

    return p1

    .line 130
    :cond_f
    sget-object p1, Lorg/eclipse/jgit/errors/StopWalkException;->INSTANCE:Lorg/eclipse/jgit/errors/StopWalkException;

    throw p1
.end method

.method public shouldBeRecursive()Z
    .registers 2

    .line 136
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/filter/PathFilterGroup$Single;->path:Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->shouldBeRecursive()Z

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 146
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "FAST_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/eclipse/jgit/treewalk/filter/PathFilterGroup$Single;->path:Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
