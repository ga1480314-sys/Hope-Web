###### Class org.eclipse.jgit.util.LRUMap (org.eclipse.jgit.util.LRUMap)
.class public Lorg/eclipse/jgit/util/LRUMap;
.super Ljava/util/LinkedHashMap;
.source "LRUMap.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/util/LinkedHashMap<",
        "TK;TV;>;"
    }
.end annotation


# static fields
.field private static final serialVersionUID:J = 0x3c15dc8fe730a77eL


# instance fields
.field private final limit:I


# direct methods
.method public constructor <init>(II)V
    .registers 5

    const/high16 v0, 0x3f400000    # 0.75f

    const/4 v1, 0x1

    .line 42
    invoke-direct {p0, p1, v0, v1}, Ljava/util/LinkedHashMap;-><init>(IFZ)V

    .line 43
    iput p2, p0, Lorg/eclipse/jgit/util/LRUMap;->limit:I

    return-void
.end method


# virtual methods
.method protected removeEldestEntry(Ljava/util/Map$Entry;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map$Entry<",
            "TK;TV;>;)Z"
        }
    .end annotation

    .line 48
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/LRUMap;->size()I

    move-result p1

    iget v0, p0, Lorg/eclipse/jgit/util/LRUMap;->limit:I

    if-le p1, v0, :cond_a

    const/4 p1, 0x1

    return p1

    :cond_a
    const/4 p1, 0x0

    return p1
.end method
