###### Class org.eclipse.jgit.util.LongMap (org.eclipse.jgit.util.LongMap)
.class public Lorg/eclipse/jgit/util/LongMap;
.super Ljava/lang/Object;
.source "LongMap.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/util/LongMap$Node;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<V:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field private static final LOAD_FACTOR:F = 0.75f


# instance fields
.field private growAt:I

.field private size:I

.field private table:[Lorg/eclipse/jgit/util/LongMap$Node;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Lorg/eclipse/jgit/util/LongMap$Node<",
            "TV;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x40

    .line 35
    invoke-static {v0}, Lorg/eclipse/jgit/util/LongMap;->createArray(I)[Lorg/eclipse/jgit/util/LongMap$Node;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/util/LongMap;->table:[Lorg/eclipse/jgit/util/LongMap$Node;

    .line 36
    array-length v0, v0

    int-to-float v0, v0

    const/high16 v1, 0x3f400000    # 0.75f

    mul-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p0, Lorg/eclipse/jgit/util/LongMap;->growAt:I

    return-void
.end method

.method private static final createArray(I)[Lorg/eclipse/jgit/util/LongMap$Node;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<V:",
            "Ljava/lang/Object;",
            ">(I)[",
            "Lorg/eclipse/jgit/util/LongMap$Node<",
            "TV;>;"
        }
    .end annotation

    .line 144
    new-array p0, p0, [Lorg/eclipse/jgit/util/LongMap$Node;

    return-object p0
.end method

.method private grow()V
    .registers 6

    .line 121
    iget-object v0, p0, Lorg/eclipse/jgit/util/LongMap;->table:[Lorg/eclipse/jgit/util/LongMap$Node;

    .line 122
    array-length v1, v0

    shl-int/lit8 v2, v1, 0x1

    .line 124
    invoke-static {v2}, Lorg/eclipse/jgit/util/LongMap;->createArray(I)[Lorg/eclipse/jgit/util/LongMap$Node;

    move-result-object v2

    iput-object v2, p0, Lorg/eclipse/jgit/util/LongMap;->table:[Lorg/eclipse/jgit/util/LongMap$Node;

    .line 125
    array-length v2, v2

    int-to-float v2, v2

    const/high16 v3, 0x3f400000    # 0.75f

    mul-float/2addr v2, v3

    float-to-int v2, v2

    iput v2, p0, Lorg/eclipse/jgit/util/LongMap;->growAt:I

    const/4 v2, 0x0

    :goto_14
    if-lt v2, v1, :cond_17

    return-void

    .line 127
    :cond_17
    aget-object v3, v0, v2

    :goto_19
    if-nez v3, :cond_1e

    add-int/lit8 v2, v2, 0x1

    goto :goto_14

    .line 129
    :cond_1e
    iget-object v4, v3, Lorg/eclipse/jgit/util/LongMap$Node;->next:Lorg/eclipse/jgit/util/LongMap$Node;

    .line 130
    invoke-direct {p0, v3}, Lorg/eclipse/jgit/util/LongMap;->insert(Lorg/eclipse/jgit/util/LongMap$Node;)V

    move-object v3, v4

    goto :goto_19
.end method

.method private final index(J)I
    .registers 4

    long-to-int p1, p1

    ushr-int/lit8 p1, p1, 0x1

    ushr-int/lit8 p2, p1, 0x14

    ushr-int/lit8 v0, p1, 0xc

    xor-int/2addr p2, v0

    xor-int/2addr p1, p2

    .line 139
    iget-object p2, p0, Lorg/eclipse/jgit/util/LongMap;->table:[Lorg/eclipse/jgit/util/LongMap$Node;

    array-length p2, p2

    add-int/lit8 p2, p2, -0x1

    and-int/2addr p1, p2

    return p1
.end method

.method private insert(Lorg/eclipse/jgit/util/LongMap$Node;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/util/LongMap$Node<",
            "TV;>;)V"
        }
    .end annotation

    .line 115
    iget-wide v0, p1, Lorg/eclipse/jgit/util/LongMap$Node;->key:J

    invoke-direct {p0, v0, v1}, Lorg/eclipse/jgit/util/LongMap;->index(J)I

    move-result v0

    .line 116
    iget-object v1, p0, Lorg/eclipse/jgit/util/LongMap;->table:[Lorg/eclipse/jgit/util/LongMap$Node;

    aget-object v1, v1, v0

    iput-object v1, p1, Lorg/eclipse/jgit/util/LongMap$Node;->next:Lorg/eclipse/jgit/util/LongMap$Node;

    .line 117
    iget-object v1, p0, Lorg/eclipse/jgit/util/LongMap;->table:[Lorg/eclipse/jgit/util/LongMap$Node;

    aput-object p1, v1, v0

    return-void
.end method


# virtual methods
.method public containsKey(J)Z
    .registers 3

    .line 47
    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/util/LongMap;->get(J)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_8

    const/4 p1, 0x1

    return p1

    :cond_8
    const/4 p1, 0x0

    return p1
.end method

.method public get(J)Ljava/lang/Object;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)TV;"
        }
    .end annotation

    .line 58
    iget-object v0, p0, Lorg/eclipse/jgit/util/LongMap;->table:[Lorg/eclipse/jgit/util/LongMap$Node;

    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/util/LongMap;->index(J)I

    move-result v1

    aget-object v0, v0, v1

    :goto_8
    if-nez v0, :cond_c

    const/4 p1, 0x0

    return-object p1

    .line 59
    :cond_c
    iget-wide v1, v0, Lorg/eclipse/jgit/util/LongMap$Node;->key:J

    cmp-long v1, v1, p1

    if-nez v1, :cond_15

    .line 60
    iget-object p1, v0, Lorg/eclipse/jgit/util/LongMap$Node;->value:Ljava/lang/Object;

    return-object p1

    .line 58
    :cond_15
    iget-object v0, v0, Lorg/eclipse/jgit/util/LongMap$Node;->next:Lorg/eclipse/jgit/util/LongMap$Node;

    goto :goto_8
.end method

.method public put(JLjava/lang/Object;)Ljava/lang/Object;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JTV;)TV;"
        }
    .end annotation

    .line 100
    iget-object v0, p0, Lorg/eclipse/jgit/util/LongMap;->table:[Lorg/eclipse/jgit/util/LongMap$Node;

    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/util/LongMap;->index(J)I

    move-result v1

    aget-object v0, v0, v1

    :goto_8
    if-nez v0, :cond_21

    .line 108
    iget v0, p0, Lorg/eclipse/jgit/util/LongMap;->size:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/eclipse/jgit/util/LongMap;->size:I

    iget v1, p0, Lorg/eclipse/jgit/util/LongMap;->growAt:I

    if-ne v0, v1, :cond_17

    .line 109
    invoke-direct {p0}, Lorg/eclipse/jgit/util/LongMap;->grow()V

    .line 110
    :cond_17
    new-instance v0, Lorg/eclipse/jgit/util/LongMap$Node;

    invoke-direct {v0, p1, p2, p3}, Lorg/eclipse/jgit/util/LongMap$Node;-><init>(JLjava/lang/Object;)V

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/util/LongMap;->insert(Lorg/eclipse/jgit/util/LongMap$Node;)V

    const/4 p1, 0x0

    return-object p1

    .line 101
    :cond_21
    iget-wide v1, v0, Lorg/eclipse/jgit/util/LongMap$Node;->key:J

    cmp-long v1, v1, p1

    if-nez v1, :cond_2c

    .line 102
    iget-object p1, v0, Lorg/eclipse/jgit/util/LongMap$Node;->value:Ljava/lang/Object;

    .line 103
    iput-object p3, v0, Lorg/eclipse/jgit/util/LongMap$Node;->value:Ljava/lang/Object;

    return-object p1

    .line 100
    :cond_2c
    iget-object v0, v0, Lorg/eclipse/jgit/util/LongMap$Node;->next:Lorg/eclipse/jgit/util/LongMap$Node;

    goto :goto_8
.end method

.method public remove(J)Ljava/lang/Object;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)TV;"
        }
    .end annotation

    .line 73
    iget-object v0, p0, Lorg/eclipse/jgit/util/LongMap;->table:[Lorg/eclipse/jgit/util/LongMap$Node;

    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/util/LongMap;->index(J)I

    move-result v1

    aget-object v0, v0, v1

    const/4 v1, 0x0

    move-object v2, v1

    :goto_a
    if-nez v0, :cond_d

    return-object v1

    .line 76
    :cond_d
    iget-wide v3, v0, Lorg/eclipse/jgit/util/LongMap$Node;->key:J

    cmp-long v3, v3, p1

    if-nez v3, :cond_2d

    if-nez v2, :cond_20

    .line 78
    iget-object v1, p0, Lorg/eclipse/jgit/util/LongMap;->table:[Lorg/eclipse/jgit/util/LongMap$Node;

    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/util/LongMap;->index(J)I

    move-result p1

    iget-object p2, v0, Lorg/eclipse/jgit/util/LongMap$Node;->next:Lorg/eclipse/jgit/util/LongMap$Node;

    aput-object p2, v1, p1

    goto :goto_24

    .line 80
    :cond_20
    iget-object p1, v0, Lorg/eclipse/jgit/util/LongMap$Node;->next:Lorg/eclipse/jgit/util/LongMap$Node;

    iput-object p1, v2, Lorg/eclipse/jgit/util/LongMap$Node;->next:Lorg/eclipse/jgit/util/LongMap$Node;

    .line 81
    :goto_24
    iget p1, p0, Lorg/eclipse/jgit/util/LongMap;->size:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lorg/eclipse/jgit/util/LongMap;->size:I

    .line 82
    iget-object p1, v0, Lorg/eclipse/jgit/util/LongMap$Node;->value:Ljava/lang/Object;

    return-object p1

    .line 85
    :cond_2d
    iget-object v2, v0, Lorg/eclipse/jgit/util/LongMap$Node;->next:Lorg/eclipse/jgit/util/LongMap$Node;

    move-object v5, v2

    move-object v2, v0

    move-object v0, v5

    goto :goto_a
.end method

###### Class org.eclipse.jgit.util.LongMap.Node (org.eclipse.jgit.util.LongMap$Node)
.class Lorg/eclipse/jgit/util/LongMap$Node;
.super Ljava/lang/Object;
.source "LongMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/util/LongMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Node"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<V:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field final key:J

.field next:Lorg/eclipse/jgit/util/LongMap$Node;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/util/LongMap$Node<",
            "TV;>;"
        }
    .end annotation
.end field

.field value:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TV;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(JLjava/lang/Object;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JTV;)V"
        }
    .end annotation

    .line 152
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 153
    iput-wide p1, p0, Lorg/eclipse/jgit/util/LongMap$Node;->key:J

    .line 154
    iput-object p3, p0, Lorg/eclipse/jgit/util/LongMap$Node;->value:Ljava/lang/Object;

    return-void
.end method
