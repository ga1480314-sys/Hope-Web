###### Class org.eclipse.jgit.treewalk.filter.TreeFilter (org.eclipse.jgit.treewalk.filter.TreeFilter)
.class public abstract Lorg/eclipse/jgit/treewalk/filter/TreeFilter;
.super Ljava/lang/Object;
.source "TreeFilter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/treewalk/filter/TreeFilter$AllFilter;,
        Lorg/eclipse/jgit/treewalk/filter/TreeFilter$AnyDiffFilter;
    }
.end annotation


# static fields
.field public static final ALL:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

.field public static final ANY_DIFF:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 57
    new-instance v0, Lorg/eclipse/jgit/treewalk/filter/TreeFilter$AllFilter;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/treewalk/filter/TreeFilter$AllFilter;-><init>(Lorg/eclipse/jgit/treewalk/filter/TreeFilter$AllFilter;)V

    sput-object v0, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;->ALL:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    .line 97
    new-instance v0, Lorg/eclipse/jgit/treewalk/filter/TreeFilter$AnyDiffFilter;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/treewalk/filter/TreeFilter$AnyDiffFilter;-><init>(Lorg/eclipse/jgit/treewalk/filter/TreeFilter$AnyDiffFilter;)V

    sput-object v0, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;->ANY_DIFF:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 55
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
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;->clone()Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    move-result-object v0

    return-object v0
.end method

.method public abstract clone()Lorg/eclipse/jgit/treewalk/filter/TreeFilter;
.end method

.method public abstract include(Lorg/eclipse/jgit/treewalk/TreeWalk;)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public matchFilter(Lorg/eclipse/jgit/treewalk/TreeWalk;)I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 195
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;->include(Lorg/eclipse/jgit/treewalk/TreeWalk;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1
.end method

.method public negate()Lorg/eclipse/jgit/treewalk/filter/TreeFilter;
    .registers 2

    .line 137
    invoke-static {p0}, Lorg/eclipse/jgit/treewalk/filter/NotTreeFilter;->create(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    move-result-object v0

    return-object v0
.end method

.method public abstract shouldBeRecursive()Z
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 226
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x2e

    .line 227
    invoke-virtual {v0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    if-ltz v2, :cond_16

    add-int/lit8 v2, v2, 0x1

    .line 229
    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    :cond_16
    const/16 v2, 0x24

    .line 231
    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.treewalk.filter.TreeFilter.AllFilter (org.eclipse.jgit.treewalk.filter.TreeFilter$AllFilter)
.class final Lorg/eclipse/jgit/treewalk/filter/TreeFilter$AllFilter;
.super Lorg/eclipse/jgit/treewalk/filter/TreeFilter;
.source "TreeFilter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/treewalk/filter/TreeFilter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "AllFilter"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 59
    invoke-direct {p0}, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/eclipse/jgit/treewalk/filter/TreeFilter$AllFilter;)V
    .registers 2

    .line 59
    invoke-direct {p0}, Lorg/eclipse/jgit/treewalk/filter/TreeFilter$AllFilter;-><init>()V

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
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/filter/TreeFilter$AllFilter;->clone()Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    move-result-object v0

    return-object v0
.end method

.method public clone()Lorg/eclipse/jgit/treewalk/filter/TreeFilter;
    .registers 1

    return-object p0
.end method

.method public include(Lorg/eclipse/jgit/treewalk/TreeWalk;)Z
    .registers 2

    const/4 p1, 0x1

    return p1
.end method

.method public shouldBeRecursive()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    const-string v0, "ALL"

    return-object v0
.end method

###### Class org.eclipse.jgit.treewalk.filter.TreeFilter.AnyDiffFilter (org.eclipse.jgit.treewalk.filter.TreeFilter$AnyDiffFilter)
.class final Lorg/eclipse/jgit/treewalk/filter/TreeFilter$AnyDiffFilter;
.super Lorg/eclipse/jgit/treewalk/filter/TreeFilter;
.source "TreeFilter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/treewalk/filter/TreeFilter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "AnyDiffFilter"
.end annotation


# static fields
.field private static final baseTree:I


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 99
    invoke-direct {p0}, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/eclipse/jgit/treewalk/filter/TreeFilter$AnyDiffFilter;)V
    .registers 2

    .line 99
    invoke-direct {p0}, Lorg/eclipse/jgit/treewalk/filter/TreeFilter$AnyDiffFilter;-><init>()V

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
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/filter/TreeFilter$AnyDiffFilter;->clone()Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    move-result-object v0

    return-object v0
.end method

.method public clone()Lorg/eclipse/jgit/treewalk/filter/TreeFilter;
    .registers 1

    return-object p0
.end method

.method public include(Lorg/eclipse/jgit/treewalk/TreeWalk;)Z
    .registers 8

    .line 104
    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getTreeCount()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_8

    return v1

    :cond_8
    const/4 v2, 0x0

    .line 108
    invoke-virtual {p1, v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getRawMode(I)I

    move-result v3

    move v4, v1

    :goto_e
    if-lt v4, v0, :cond_11

    return v2

    .line 110
    :cond_11
    invoke-virtual {p1, v4}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getRawMode(I)I

    move-result v5

    if-ne v5, v3, :cond_21

    invoke-virtual {p1, v4, v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->idEqual(II)Z

    move-result v5

    if-nez v5, :cond_1e

    goto :goto_21

    :cond_1e
    add-int/lit8 v4, v4, 0x1

    goto :goto_e

    :cond_21
    :goto_21
    return v1
.end method

.method public shouldBeRecursive()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    const-string v0, "ANY_DIFF"

    return-object v0
.end method
