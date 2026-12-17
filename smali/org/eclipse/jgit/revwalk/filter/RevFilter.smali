###### Class org.eclipse.jgit.revwalk.filter.RevFilter (org.eclipse.jgit.revwalk.filter.RevFilter)
.class public abstract Lorg/eclipse/jgit/revwalk/filter/RevFilter;
.super Ljava/lang/Object;
.source "RevFilter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/revwalk/filter/RevFilter$AllFilter;,
        Lorg/eclipse/jgit/revwalk/filter/RevFilter$MergeBaseFilter;,
        Lorg/eclipse/jgit/revwalk/filter/RevFilter$NoMergesFilter;,
        Lorg/eclipse/jgit/revwalk/filter/RevFilter$NoneFilter;,
        Lorg/eclipse/jgit/revwalk/filter/RevFilter$OnlyMergesFilter;
    }
.end annotation


# static fields
.field public static final ALL:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

.field public static final MERGE_BASE:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

.field public static final NONE:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

.field public static final NO_MERGES:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

.field public static final ONLY_MERGES:Lorg/eclipse/jgit/revwalk/filter/RevFilter;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 69
    new-instance v0, Lorg/eclipse/jgit/revwalk/filter/RevFilter$AllFilter;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/revwalk/filter/RevFilter$AllFilter;-><init>(Lorg/eclipse/jgit/revwalk/filter/RevFilter$AllFilter;)V

    sput-object v0, Lorg/eclipse/jgit/revwalk/filter/RevFilter;->ALL:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    .line 94
    new-instance v0, Lorg/eclipse/jgit/revwalk/filter/RevFilter$NoneFilter;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/revwalk/filter/RevFilter$NoneFilter;-><init>(Lorg/eclipse/jgit/revwalk/filter/RevFilter$NoneFilter;)V

    sput-object v0, Lorg/eclipse/jgit/revwalk/filter/RevFilter;->NONE:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    .line 124
    new-instance v0, Lorg/eclipse/jgit/revwalk/filter/RevFilter$OnlyMergesFilter;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/revwalk/filter/RevFilter$OnlyMergesFilter;-><init>(Lorg/eclipse/jgit/revwalk/filter/RevFilter$OnlyMergesFilter;)V

    sput-object v0, Lorg/eclipse/jgit/revwalk/filter/RevFilter;->ONLY_MERGES:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    .line 150
    new-instance v0, Lorg/eclipse/jgit/revwalk/filter/RevFilter$NoMergesFilter;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/revwalk/filter/RevFilter$NoMergesFilter;-><init>(Lorg/eclipse/jgit/revwalk/filter/RevFilter$NoMergesFilter;)V

    sput-object v0, Lorg/eclipse/jgit/revwalk/filter/RevFilter;->NO_MERGES:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    .line 182
    new-instance v0, Lorg/eclipse/jgit/revwalk/filter/RevFilter$MergeBaseFilter;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/revwalk/filter/RevFilter$MergeBaseFilter;-><init>(Lorg/eclipse/jgit/revwalk/filter/RevFilter$MergeBaseFilter;)V

    sput-object v0, Lorg/eclipse/jgit/revwalk/filter/RevFilter;->MERGE_BASE:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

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
    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/filter/RevFilter;->clone()Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    move-result-object v0

    return-object v0
.end method

.method public abstract clone()Lorg/eclipse/jgit/revwalk/filter/RevFilter;
.end method

.method public abstract include(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/revwalk/RevCommit;)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/StopWalkException;,
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public negate()Lorg/eclipse/jgit/revwalk/filter/RevFilter;
    .registers 2

    .line 212
    invoke-static {p0}, Lorg/eclipse/jgit/revwalk/filter/NotRevFilter;->create(Lorg/eclipse/jgit/revwalk/filter/RevFilter;)Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    move-result-object v0

    return-object v0
.end method

.method public requiresCommitBody()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 270
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x2e

    .line 271
    invoke-virtual {v0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    if-ltz v2, :cond_16

    add-int/lit8 v2, v2, 0x1

    .line 273
    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    :cond_16
    const/16 v2, 0x24

    .line 275
    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.revwalk.filter.RevFilter.AllFilter (org.eclipse.jgit.revwalk.filter.RevFilter$AllFilter)
.class final Lorg/eclipse/jgit/revwalk/filter/RevFilter$AllFilter;
.super Lorg/eclipse/jgit/revwalk/filter/RevFilter;
.source "RevFilter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/revwalk/filter/RevFilter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "AllFilter"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 71
    invoke-direct {p0}, Lorg/eclipse/jgit/revwalk/filter/RevFilter;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/eclipse/jgit/revwalk/filter/RevFilter$AllFilter;)V
    .registers 2

    .line 71
    invoke-direct {p0}, Lorg/eclipse/jgit/revwalk/filter/RevFilter$AllFilter;-><init>()V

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
    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/filter/RevFilter$AllFilter;->clone()Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    move-result-object v0

    return-object v0
.end method

.method public clone()Lorg/eclipse/jgit/revwalk/filter/RevFilter;
    .registers 1

    return-object p0
.end method

.method public include(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/revwalk/RevCommit;)Z
    .registers 3

    const/4 p1, 0x1

    return p1
.end method

.method public requiresCommitBody()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    const-string v0, "ALL"

    return-object v0
.end method

###### Class org.eclipse.jgit.revwalk.filter.RevFilter.MergeBaseFilter (org.eclipse.jgit.revwalk.filter.RevFilter$MergeBaseFilter)
.class final Lorg/eclipse/jgit/revwalk/filter/RevFilter$MergeBaseFilter;
.super Lorg/eclipse/jgit/revwalk/filter/RevFilter;
.source "RevFilter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/revwalk/filter/RevFilter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "MergeBaseFilter"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 184
    invoke-direct {p0}, Lorg/eclipse/jgit/revwalk/filter/RevFilter;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/eclipse/jgit/revwalk/filter/RevFilter$MergeBaseFilter;)V
    .registers 2

    .line 184
    invoke-direct {p0}, Lorg/eclipse/jgit/revwalk/filter/RevFilter$MergeBaseFilter;-><init>()V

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
    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/filter/RevFilter$MergeBaseFilter;->clone()Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    move-result-object v0

    return-object v0
.end method

.method public clone()Lorg/eclipse/jgit/revwalk/filter/RevFilter;
    .registers 1

    return-object p0
.end method

.method public include(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/revwalk/RevCommit;)Z
    .registers 3

    .line 187
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->cannotBeCombined:Ljava/lang/String;

    invoke-direct {p1, p2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public requiresCommitBody()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    const-string v0, "MERGE_BASE"

    return-object v0
.end method

###### Class org.eclipse.jgit.revwalk.filter.RevFilter.NoMergesFilter (org.eclipse.jgit.revwalk.filter.RevFilter$NoMergesFilter)
.class final Lorg/eclipse/jgit/revwalk/filter/RevFilter$NoMergesFilter;
.super Lorg/eclipse/jgit/revwalk/filter/RevFilter;
.source "RevFilter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/revwalk/filter/RevFilter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "NoMergesFilter"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 152
    invoke-direct {p0}, Lorg/eclipse/jgit/revwalk/filter/RevFilter;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/eclipse/jgit/revwalk/filter/RevFilter$NoMergesFilter;)V
    .registers 2

    .line 152
    invoke-direct {p0}, Lorg/eclipse/jgit/revwalk/filter/RevFilter$NoMergesFilter;-><init>()V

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
    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/filter/RevFilter$NoMergesFilter;->clone()Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    move-result-object v0

    return-object v0
.end method

.method public clone()Lorg/eclipse/jgit/revwalk/filter/RevFilter;
    .registers 1

    return-object p0
.end method

.method public include(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/revwalk/RevCommit;)Z
    .registers 3

    .line 155
    invoke-virtual {p2}, Lorg/eclipse/jgit/revwalk/RevCommit;->getParentCount()I

    move-result p1

    const/4 p2, 0x2

    if-ge p1, p2, :cond_9

    const/4 p1, 0x1

    return p1

    :cond_9
    const/4 p1, 0x0

    return p1
.end method

.method public requiresCommitBody()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    const-string v0, "NO_MERGES"

    return-object v0
.end method

###### Class org.eclipse.jgit.revwalk.filter.RevFilter.NoneFilter (org.eclipse.jgit.revwalk.filter.RevFilter$NoneFilter)
.class final Lorg/eclipse/jgit/revwalk/filter/RevFilter$NoneFilter;
.super Lorg/eclipse/jgit/revwalk/filter/RevFilter;
.source "RevFilter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/revwalk/filter/RevFilter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "NoneFilter"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 96
    invoke-direct {p0}, Lorg/eclipse/jgit/revwalk/filter/RevFilter;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/eclipse/jgit/revwalk/filter/RevFilter$NoneFilter;)V
    .registers 2

    .line 96
    invoke-direct {p0}, Lorg/eclipse/jgit/revwalk/filter/RevFilter$NoneFilter;-><init>()V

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
    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/filter/RevFilter$NoneFilter;->clone()Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    move-result-object v0

    return-object v0
.end method

.method public clone()Lorg/eclipse/jgit/revwalk/filter/RevFilter;
    .registers 1

    return-object p0
.end method

.method public include(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/revwalk/RevCommit;)Z
    .registers 3

    const/4 p1, 0x0

    return p1
.end method

.method public requiresCommitBody()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    const-string v0, "NONE"

    return-object v0
.end method

###### Class org.eclipse.jgit.revwalk.filter.RevFilter.OnlyMergesFilter (org.eclipse.jgit.revwalk.filter.RevFilter$OnlyMergesFilter)
.class final Lorg/eclipse/jgit/revwalk/filter/RevFilter$OnlyMergesFilter;
.super Lorg/eclipse/jgit/revwalk/filter/RevFilter;
.source "RevFilter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/revwalk/filter/RevFilter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "OnlyMergesFilter"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 126
    invoke-direct {p0}, Lorg/eclipse/jgit/revwalk/filter/RevFilter;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/eclipse/jgit/revwalk/filter/RevFilter$OnlyMergesFilter;)V
    .registers 2

    .line 126
    invoke-direct {p0}, Lorg/eclipse/jgit/revwalk/filter/RevFilter$OnlyMergesFilter;-><init>()V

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
    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/filter/RevFilter$OnlyMergesFilter;->clone()Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    move-result-object v0

    return-object v0
.end method

.method public clone()Lorg/eclipse/jgit/revwalk/filter/RevFilter;
    .registers 1

    return-object p0
.end method

.method public include(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/revwalk/RevCommit;)Z
    .registers 3

    .line 130
    invoke-virtual {p2}, Lorg/eclipse/jgit/revwalk/RevCommit;->getParentCount()I

    move-result p1

    const/4 p2, 0x2

    if-lt p1, p2, :cond_9

    const/4 p1, 0x1

    return p1

    :cond_9
    const/4 p1, 0x0

    return p1
.end method

.method public requiresCommitBody()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    const-string v0, "ONLY_MERGES"

    return-object v0
.end method
