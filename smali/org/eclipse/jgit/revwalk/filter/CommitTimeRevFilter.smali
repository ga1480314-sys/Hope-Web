###### Class org.eclipse.jgit.revwalk.filter.CommitTimeRevFilter (org.eclipse.jgit.revwalk.filter.CommitTimeRevFilter)
.class public abstract Lorg/eclipse/jgit/revwalk/filter/CommitTimeRevFilter;
.super Lorg/eclipse/jgit/revwalk/filter/RevFilter;
.source "CommitTimeRevFilter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/revwalk/filter/CommitTimeRevFilter$After;,
        Lorg/eclipse/jgit/revwalk/filter/CommitTimeRevFilter$Before;,
        Lorg/eclipse/jgit/revwalk/filter/CommitTimeRevFilter$Between;
    }
.end annotation


# instance fields
.field final when:I


# direct methods
.method constructor <init>(J)V
    .registers 5

    .line 97
    invoke-direct {p0}, Lorg/eclipse/jgit/revwalk/filter/RevFilter;-><init>()V

    const-wide/16 v0, 0x3e8

    .line 98
    div-long/2addr p1, v0

    long-to-int p1, p1

    iput p1, p0, Lorg/eclipse/jgit/revwalk/filter/CommitTimeRevFilter;->when:I

    return-void
.end method

.method public static final after(J)Lorg/eclipse/jgit/revwalk/filter/RevFilter;
    .registers 3

    .line 68
    new-instance v0, Lorg/eclipse/jgit/revwalk/filter/CommitTimeRevFilter$After;

    invoke-direct {v0, p0, p1}, Lorg/eclipse/jgit/revwalk/filter/CommitTimeRevFilter$After;-><init>(J)V

    return-object v0
.end method

.method public static final after(Ljava/util/Date;)Lorg/eclipse/jgit/revwalk/filter/RevFilter;
    .registers 3

    .line 57
    invoke-virtual {p0}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    invoke-static {v0, v1}, Lorg/eclipse/jgit/revwalk/filter/CommitTimeRevFilter;->after(J)Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    move-result-object p0

    return-object p0
.end method

.method public static final before(J)Lorg/eclipse/jgit/revwalk/filter/RevFilter;
    .registers 3

    .line 46
    new-instance v0, Lorg/eclipse/jgit/revwalk/filter/CommitTimeRevFilter$Before;

    invoke-direct {v0, p0, p1}, Lorg/eclipse/jgit/revwalk/filter/CommitTimeRevFilter$Before;-><init>(J)V

    return-object v0
.end method

.method public static final before(Ljava/util/Date;)Lorg/eclipse/jgit/revwalk/filter/RevFilter;
    .registers 3

    .line 35
    invoke-virtual {p0}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    invoke-static {v0, v1}, Lorg/eclipse/jgit/revwalk/filter/CommitTimeRevFilter;->before(J)Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    move-result-object p0

    return-object p0
.end method

.method public static final between(JJ)Lorg/eclipse/jgit/revwalk/filter/RevFilter;
    .registers 5

    .line 92
    new-instance v0, Lorg/eclipse/jgit/revwalk/filter/CommitTimeRevFilter$Between;

    invoke-direct {v0, p0, p1, p2, p3}, Lorg/eclipse/jgit/revwalk/filter/CommitTimeRevFilter$Between;-><init>(JJ)V

    return-object v0
.end method

.method public static final between(Ljava/util/Date;Ljava/util/Date;)Lorg/eclipse/jgit/revwalk/filter/RevFilter;
    .registers 4

    .line 80
    invoke-virtual {p0}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    invoke-virtual {p1}, Ljava/util/Date;->getTime()J

    move-result-wide p0

    invoke-static {v0, v1, p0, p1}, Lorg/eclipse/jgit/revwalk/filter/CommitTimeRevFilter;->between(JJ)Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    move-result-object p0

    return-object p0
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
    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/filter/CommitTimeRevFilter;->clone()Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    move-result-object v0

    return-object v0
.end method

.method public clone()Lorg/eclipse/jgit/revwalk/filter/RevFilter;
    .registers 1

    return-object p0
.end method

.method public requiresCommitBody()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

###### Class org.eclipse.jgit.revwalk.filter.CommitTimeRevFilter.After (org.eclipse.jgit.revwalk.filter.CommitTimeRevFilter$After)
.class Lorg/eclipse/jgit/revwalk/filter/CommitTimeRevFilter$After;
.super Lorg/eclipse/jgit/revwalk/filter/CommitTimeRevFilter;
.source "CommitTimeRevFilter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/revwalk/filter/CommitTimeRevFilter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "After"
.end annotation


# direct methods
.method constructor <init>(J)V
    .registers 3

    .line 134
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/revwalk/filter/CommitTimeRevFilter;-><init>(J)V

    return-void
.end method


# virtual methods
.method public include(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/revwalk/RevCommit;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/StopWalkException;,
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 145
    invoke-virtual {p2}, Lorg/eclipse/jgit/revwalk/RevCommit;->getCommitTime()I

    move-result p1

    iget p2, p0, Lorg/eclipse/jgit/revwalk/filter/CommitTimeRevFilter$After;->when:I

    if-lt p1, p2, :cond_a

    const/4 p1, 0x1

    return p1

    .line 146
    :cond_a
    sget-object p1, Lorg/eclipse/jgit/errors/StopWalkException;->INSTANCE:Lorg/eclipse/jgit/errors/StopWalkException;

    throw p1
.end method

.method public toString()Ljava/lang/String;
    .registers 7

    .line 153
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-super {p0}, Lorg/eclipse/jgit/revwalk/filter/CommitTimeRevFilter;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    new-instance v1, Ljava/util/Date;

    iget v2, p0, Lorg/eclipse/jgit/revwalk/filter/CommitTimeRevFilter$After;->when:I

    int-to-long v2, v2

    const-wide/16 v4, 0x3e8

    mul-long/2addr v2, v4

    invoke-direct {v1, v2, v3}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.revwalk.filter.CommitTimeRevFilter.Before (org.eclipse.jgit.revwalk.filter.CommitTimeRevFilter$Before)
.class Lorg/eclipse/jgit/revwalk/filter/CommitTimeRevFilter$Before;
.super Lorg/eclipse/jgit/revwalk/filter/CommitTimeRevFilter;
.source "CommitTimeRevFilter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/revwalk/filter/CommitTimeRevFilter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Before"
.end annotation


# direct methods
.method constructor <init>(J)V
    .registers 3

    .line 115
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/revwalk/filter/CommitTimeRevFilter;-><init>(J)V

    return-void
.end method


# virtual methods
.method public include(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/revwalk/RevCommit;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/StopWalkException;,
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 122
    invoke-virtual {p2}, Lorg/eclipse/jgit/revwalk/RevCommit;->getCommitTime()I

    move-result p1

    iget p2, p0, Lorg/eclipse/jgit/revwalk/filter/CommitTimeRevFilter$Before;->when:I

    if-gt p1, p2, :cond_a

    const/4 p1, 0x1

    return p1

    :cond_a
    const/4 p1, 0x0

    return p1
.end method

.method public toString()Ljava/lang/String;
    .registers 7

    .line 128
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-super {p0}, Lorg/eclipse/jgit/revwalk/filter/CommitTimeRevFilter;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    new-instance v1, Ljava/util/Date;

    iget v2, p0, Lorg/eclipse/jgit/revwalk/filter/CommitTimeRevFilter$Before;->when:I

    int-to-long v2, v2

    const-wide/16 v4, 0x3e8

    mul-long/2addr v2, v4

    invoke-direct {v1, v2, v3}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.revwalk.filter.CommitTimeRevFilter.Between (org.eclipse.jgit.revwalk.filter.CommitTimeRevFilter$Between)
.class Lorg/eclipse/jgit/revwalk/filter/CommitTimeRevFilter$Between;
.super Lorg/eclipse/jgit/revwalk/filter/CommitTimeRevFilter;
.source "CommitTimeRevFilter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/revwalk/filter/CommitTimeRevFilter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Between"
.end annotation


# instance fields
.field private final until:I


# direct methods
.method constructor <init>(JJ)V
    .registers 5

    .line 161
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/revwalk/filter/CommitTimeRevFilter;-><init>(J)V

    const-wide/16 p1, 0x3e8

    .line 162
    div-long/2addr p3, p1

    long-to-int p1, p3

    iput p1, p0, Lorg/eclipse/jgit/revwalk/filter/CommitTimeRevFilter$Between;->until:I

    return-void
.end method


# virtual methods
.method public include(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/revwalk/RevCommit;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/StopWalkException;,
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 169
    invoke-virtual {p2}, Lorg/eclipse/jgit/revwalk/RevCommit;->getCommitTime()I

    move-result p1

    iget v0, p0, Lorg/eclipse/jgit/revwalk/filter/CommitTimeRevFilter$Between;->until:I

    if-gt p1, v0, :cond_12

    invoke-virtual {p2}, Lorg/eclipse/jgit/revwalk/RevCommit;->getCommitTime()I

    move-result p1

    iget p2, p0, Lorg/eclipse/jgit/revwalk/filter/CommitTimeRevFilter$Between;->when:I

    if-lt p1, p2, :cond_12

    const/4 p1, 0x1

    return p1

    :cond_12
    const/4 p1, 0x0

    return p1
.end method

.method public toString()Ljava/lang/String;
    .registers 7

    .line 175
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-super {p0}, Lorg/eclipse/jgit/revwalk/filter/CommitTimeRevFilter;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    new-instance v1, Ljava/util/Date;

    iget v2, p0, Lorg/eclipse/jgit/revwalk/filter/CommitTimeRevFilter$Between;->when:I

    int-to-long v2, v2

    const-wide/16 v4, 0x3e8

    mul-long/2addr v2, v4

    invoke-direct {v1, v2, v3}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " - "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 176
    new-instance v1, Ljava/util/Date;

    iget v2, p0, Lorg/eclipse/jgit/revwalk/filter/CommitTimeRevFilter$Between;->until:I

    int-to-long v2, v2

    mul-long/2addr v2, v4

    invoke-direct {v1, v2, v3}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 175
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
