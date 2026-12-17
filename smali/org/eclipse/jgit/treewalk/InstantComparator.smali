###### Class org.eclipse.jgit.treewalk.InstantComparator (org.eclipse.jgit.treewalk.InstantComparator)
.class Lorg/eclipse/jgit/treewalk/InstantComparator;
.super Ljava/lang/Object;
.source "InstantComparator.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Ljava/time/Instant;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 1
    check-cast p1, Ljava/time/Instant;

    check-cast p2, Ljava/time/Instant;

    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/treewalk/InstantComparator;->compare(Ljava/time/Instant;Ljava/time/Instant;)I

    move-result p1

    return p1
.end method

.method public compare(Ljava/time/Instant;Ljava/time/Instant;)I
    .registers 4

    const/4 v0, 0x0

    .line 25
    invoke-virtual {p0, p1, p2, v0}, Lorg/eclipse/jgit/treewalk/InstantComparator;->compare(Ljava/time/Instant;Ljava/time/Instant;Z)I

    move-result p1

    return p1
.end method

.method public compare(Ljava/time/Instant;Ljava/time/Instant;Z)I
    .registers 8

    .line 42
    invoke-virtual {p1}, Ljava/time/Instant;->getEpochSecond()J

    move-result-wide v0

    .line 43
    invoke-virtual {p2}, Ljava/time/Instant;->getEpochSecond()J

    move-result-wide v2

    .line 44
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Long;->compare(JJ)I

    move-result v0

    if-eqz v0, :cond_f

    return v0

    .line 48
    :cond_f
    invoke-virtual {p1}, Ljava/time/Instant;->getNano()I

    move-result p1

    .line 49
    invoke-virtual {p2}, Ljava/time/Instant;->getNano()I

    move-result p2

    if-nez p3, :cond_3f

    if-eqz p1, :cond_3f

    if-nez p2, :cond_1e

    goto :goto_3f

    :cond_1e
    if-eq p1, p2, :cond_3a

    const p3, 0xf4240

    .line 57
    rem-int v0, p1, p3

    .line 58
    rem-int p3, p2, p3

    if-nez v0, :cond_2b

    sub-int/2addr p2, p3

    goto :goto_3a

    :cond_2b
    if-nez p3, :cond_2f

    sub-int/2addr p1, v0

    goto :goto_3a

    .line 67
    :cond_2f
    rem-int/lit16 p3, p1, 0x3e8

    .line 68
    rem-int/lit16 v0, p2, 0x3e8

    if-nez p3, :cond_37

    sub-int/2addr p2, v0

    goto :goto_3a

    :cond_37
    if-nez v0, :cond_3a

    sub-int/2addr p1, p3

    .line 76
    :cond_3a
    :goto_3a
    invoke-static {p1, p2}, Ljava/lang/Integer;->compare(II)I

    move-result p1

    return p1

    :cond_3f
    :goto_3f
    const/4 p1, 0x0

    return p1
.end method
