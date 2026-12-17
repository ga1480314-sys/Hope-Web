###### Class org.eclipse.jgit.util.Stats (org.eclipse.jgit.util.Stats)
.class public Lorg/eclipse/jgit/util/Stats;
.super Ljava/lang/Object;
.source "Stats.java"


# instance fields
.field private avg:D

.field private max:D

.field private min:D

.field private n:I

.field private sum:D


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 20
    iput v0, p0, Lorg/eclipse/jgit/util/Stats;->n:I

    const-wide/16 v0, 0x0

    .line 22
    iput-wide v0, p0, Lorg/eclipse/jgit/util/Stats;->avg:D

    .line 24
    iput-wide v0, p0, Lorg/eclipse/jgit/util/Stats;->min:D

    .line 26
    iput-wide v0, p0, Lorg/eclipse/jgit/util/Stats;->max:D

    .line 28
    iput-wide v0, p0, Lorg/eclipse/jgit/util/Stats;->sum:D

    return-void
.end method


# virtual methods
.method public add(D)V
    .registers 8

    .line 37
    iget v0, p0, Lorg/eclipse/jgit/util/Stats;->n:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lorg/eclipse/jgit/util/Stats;->n:I

    if-ne v0, v1, :cond_a

    move-wide v2, p1

    goto :goto_10

    .line 38
    :cond_a
    iget-wide v2, p0, Lorg/eclipse/jgit/util/Stats;->min:D

    invoke-static {v2, v3, p1, p2}, Ljava/lang/Math;->min(DD)D

    move-result-wide v2

    :goto_10
    iput-wide v2, p0, Lorg/eclipse/jgit/util/Stats;->min:D

    .line 39
    iget v0, p0, Lorg/eclipse/jgit/util/Stats;->n:I

    if-ne v0, v1, :cond_18

    move-wide v0, p1

    goto :goto_1e

    :cond_18
    iget-wide v0, p0, Lorg/eclipse/jgit/util/Stats;->max:D

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    :goto_1e
    iput-wide v0, p0, Lorg/eclipse/jgit/util/Stats;->max:D

    .line 40
    iget-wide v0, p0, Lorg/eclipse/jgit/util/Stats;->avg:D

    sub-double/2addr p1, v0

    .line 41
    iget v2, p0, Lorg/eclipse/jgit/util/Stats;->n:I

    int-to-double v3, v2

    div-double v3, p1, v3

    add-double/2addr v0, v3

    iput-wide v0, p0, Lorg/eclipse/jgit/util/Stats;->avg:D

    .line 42
    iget-wide v0, p0, Lorg/eclipse/jgit/util/Stats;->sum:D

    mul-double/2addr p1, p1

    add-int/lit8 v3, v2, -0x1

    int-to-double v3, v3

    mul-double/2addr p1, v3

    int-to-double v2, v2

    div-double/2addr p1, v2

    add-double/2addr v0, p1

    iput-wide v0, p0, Lorg/eclipse/jgit/util/Stats;->sum:D

    return-void
.end method

.method public avg()D
    .registers 3

    .line 77
    iget v0, p0, Lorg/eclipse/jgit/util/Stats;->n:I

    const/4 v1, 0x1

    if-ge v0, v1, :cond_8

    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    return-wide v0

    .line 80
    :cond_8
    iget-wide v0, p0, Lorg/eclipse/jgit/util/Stats;->avg:D

    return-wide v0
.end method

.method public count()I
    .registers 2

    .line 49
    iget v0, p0, Lorg/eclipse/jgit/util/Stats;->n:I

    return v0
.end method

.method public max()D
    .registers 3

    .line 66
    iget v0, p0, Lorg/eclipse/jgit/util/Stats;->n:I

    const/4 v1, 0x1

    if-ge v0, v1, :cond_8

    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    return-wide v0

    .line 69
    :cond_8
    iget-wide v0, p0, Lorg/eclipse/jgit/util/Stats;->max:D

    return-wide v0
.end method

.method public min()D
    .registers 3

    .line 56
    iget v0, p0, Lorg/eclipse/jgit/util/Stats;->n:I

    const/4 v1, 0x1

    if-ge v0, v1, :cond_8

    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    return-wide v0

    .line 59
    :cond_8
    iget-wide v0, p0, Lorg/eclipse/jgit/util/Stats;->min:D

    return-wide v0
.end method

.method public stddev()D
    .registers 3

    .line 97
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/Stats;->var()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    return-wide v0
.end method

.method public var()D
    .registers 6

    .line 87
    iget v0, p0, Lorg/eclipse/jgit/util/Stats;->n:I

    const/4 v1, 0x2

    if-ge v0, v1, :cond_8

    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    return-wide v0

    .line 90
    :cond_8
    iget-wide v1, p0, Lorg/eclipse/jgit/util/Stats;->sum:D

    add-int/lit8 v0, v0, -0x1

    int-to-double v3, v0

    div-double/2addr v1, v3

    return-wide v1
.end method
