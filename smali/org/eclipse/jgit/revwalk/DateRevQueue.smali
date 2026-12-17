###### Class org.eclipse.jgit.revwalk.DateRevQueue (org.eclipse.jgit.revwalk.DateRevQueue)
.class public Lorg/eclipse/jgit/revwalk/DateRevQueue;
.super Lorg/eclipse/jgit/revwalk/AbstractRevQueue;
.source "DateRevQueue.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;
    }
.end annotation


# static fields
.field private static final REBUILD_INDEX_COUNT:I = 0x3e8


# instance fields
.field private first:I

.field private free:Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;

.field private head:Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;

.field private inQueue:I

.field private index:[Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;

.field private last:I

.field private sinceLastIndex:I


# direct methods
.method public constructor <init>()V
    .registers 2

    const/4 v0, 0x0

    .line 41
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/revwalk/AbstractRevQueue;-><init>(Z)V

    const/4 v0, -0x1

    .line 37
    iput v0, p0, Lorg/eclipse/jgit/revwalk/DateRevQueue;->last:I

    return-void
.end method

.method constructor <init>(Lorg/eclipse/jgit/revwalk/Generator;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 50
    iget-boolean v0, p1, Lorg/eclipse/jgit/revwalk/Generator;->firstParent:Z

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/revwalk/AbstractRevQueue;-><init>(Z)V

    const/4 v0, -0x1

    .line 37
    iput v0, p0, Lorg/eclipse/jgit/revwalk/DateRevQueue;->last:I

    .line 52
    :goto_8
    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/Generator;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    if-nez v0, :cond_f

    return-void

    .line 55
    :cond_f
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/revwalk/DateRevQueue;->add(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    goto :goto_8
.end method

.method constructor <init>(Z)V
    .registers 2

    .line 45
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/revwalk/AbstractRevQueue;-><init>(Z)V

    const/4 p1, -0x1

    .line 37
    iput p1, p0, Lorg/eclipse/jgit/revwalk/DateRevQueue;->last:I

    return-void
.end method

.method private buildIndex()V
    .registers 6

    const/4 v0, 0x0

    .line 122
    iput v0, p0, Lorg/eclipse/jgit/revwalk/DateRevQueue;->sinceLastIndex:I

    .line 123
    iput v0, p0, Lorg/eclipse/jgit/revwalk/DateRevQueue;->first:I

    .line 124
    iget v1, p0, Lorg/eclipse/jgit/revwalk/DateRevQueue;->inQueue:I

    div-int/lit8 v1, v1, 0x64

    add-int/lit8 v1, v1, 0x1

    new-array v1, v1, [Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;

    iput-object v1, p0, Lorg/eclipse/jgit/revwalk/DateRevQueue;->index:[Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;

    .line 126
    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/DateRevQueue;->head:Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;

    move-object v2, v1

    move v1, v0

    :goto_13
    if-nez v2, :cond_1a

    add-int/lit8 v1, v1, -0x1

    .line 130
    iput v1, p0, Lorg/eclipse/jgit/revwalk/DateRevQueue;->last:I

    return-void

    :cond_1a
    add-int/lit8 v0, v0, 0x1

    .line 127
    rem-int/lit8 v3, v0, 0x64

    if-nez v3, :cond_27

    .line 128
    iget-object v3, p0, Lorg/eclipse/jgit/revwalk/DateRevQueue;->index:[Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;

    add-int/lit8 v4, v1, 0x1

    aput-object v2, v3, v1

    move v1, v4

    .line 126
    :cond_27
    iget-object v2, v2, Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;->next:Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;

    goto :goto_13
.end method

.method private freeEntry(Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;)V
    .registers 3

    .line 196
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/DateRevQueue;->free:Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;

    iput-object v0, p1, Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;->next:Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;

    .line 197
    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/DateRevQueue;->free:Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;

    return-void
.end method

.method private newEntry(Lorg/eclipse/jgit/revwalk/RevCommit;)Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;
    .registers 4

    .line 186
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/DateRevQueue;->free:Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;

    if-nez v0, :cond_a

    .line 188
    new-instance v0, Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;

    invoke-direct {v0}, Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;-><init>()V

    goto :goto_e

    .line 190
    :cond_a
    iget-object v1, v0, Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;->next:Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;

    iput-object v1, p0, Lorg/eclipse/jgit/revwalk/DateRevQueue;->free:Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;

    .line 191
    :goto_e
    iput-object p1, v0, Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;->commit:Lorg/eclipse/jgit/revwalk/RevCommit;

    return-object v0
.end method


# virtual methods
.method public add(Lorg/eclipse/jgit/revwalk/RevCommit;)V
    .registers 10

    .line 62
    iget v0, p0, Lorg/eclipse/jgit/revwalk/DateRevQueue;->sinceLastIndex:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/eclipse/jgit/revwalk/DateRevQueue;->sinceLastIndex:I

    .line 63
    iget v1, p0, Lorg/eclipse/jgit/revwalk/DateRevQueue;->inQueue:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lorg/eclipse/jgit/revwalk/DateRevQueue;->inQueue:I

    const/16 v2, 0x3e8

    if-le v1, v2, :cond_15

    if-le v0, v2, :cond_15

    .line 65
    invoke-direct {p0}, Lorg/eclipse/jgit/revwalk/DateRevQueue;->buildIndex()V

    .line 67
    :cond_15
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/DateRevQueue;->head:Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;

    .line 68
    iget v1, p1, Lorg/eclipse/jgit/revwalk/RevCommit;->commitTime:I

    int-to-long v1, v1

    .line 70
    iget v3, p0, Lorg/eclipse/jgit/revwalk/DateRevQueue;->first:I

    iget v4, p0, Lorg/eclipse/jgit/revwalk/DateRevQueue;->last:I

    if-gt v3, v4, :cond_6c

    iget-object v4, p0, Lorg/eclipse/jgit/revwalk/DateRevQueue;->index:[Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;

    aget-object v3, v4, v3

    iget-object v3, v3, Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;->commit:Lorg/eclipse/jgit/revwalk/RevCommit;

    iget v3, v3, Lorg/eclipse/jgit/revwalk/RevCommit;->commitTime:I

    int-to-long v3, v3

    cmp-long v3, v3, v1

    if-lez v3, :cond_6c

    .line 71
    iget v0, p0, Lorg/eclipse/jgit/revwalk/DateRevQueue;->first:I

    iget v3, p0, Lorg/eclipse/jgit/revwalk/DateRevQueue;->last:I

    :goto_31
    if-le v0, v3, :cond_34

    goto :goto_4f

    :cond_34
    add-int v4, v0, v3

    ushr-int/lit8 v4, v4, 0x1

    .line 74
    iget-object v5, p0, Lorg/eclipse/jgit/revwalk/DateRevQueue;->index:[Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;

    aget-object v5, v5, v4

    iget-object v5, v5, Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;->commit:Lorg/eclipse/jgit/revwalk/RevCommit;

    iget v5, v5, Lorg/eclipse/jgit/revwalk/RevCommit;->commitTime:I

    int-to-long v5, v5

    cmp-long v5, v5, v1

    if-gez v5, :cond_48

    add-int/lit8 v3, v4, -0x1

    goto :goto_31

    :cond_48
    if-lez v5, :cond_4d

    add-int/lit8 v0, v4, 0x1

    goto :goto_31

    :cond_4d
    add-int/lit8 v0, v4, -0x1

    .line 84
    :goto_4f
    invoke-static {v0, v3}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 85
    :goto_53
    iget v3, p0, Lorg/eclipse/jgit/revwalk/DateRevQueue;->first:I

    if-le v0, v3, :cond_68

    iget-object v3, p0, Lorg/eclipse/jgit/revwalk/DateRevQueue;->index:[Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;

    aget-object v3, v3, v0

    iget-object v3, v3, Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;->commit:Lorg/eclipse/jgit/revwalk/RevCommit;

    iget v3, v3, Lorg/eclipse/jgit/revwalk/RevCommit;->commitTime:I

    int-to-long v3, v3

    cmp-long v3, v1, v3

    if-eqz v3, :cond_65

    goto :goto_68

    :cond_65
    add-int/lit8 v0, v0, -0x1

    goto :goto_53

    .line 87
    :cond_68
    :goto_68
    iget-object v3, p0, Lorg/eclipse/jgit/revwalk/DateRevQueue;->index:[Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;

    aget-object v0, v3, v0

    .line 90
    :cond_6c
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/revwalk/DateRevQueue;->newEntry(Lorg/eclipse/jgit/revwalk/RevCommit;)Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;

    move-result-object p1

    if-eqz v0, :cond_9b

    .line 91
    iget-object v3, p0, Lorg/eclipse/jgit/revwalk/DateRevQueue;->head:Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;

    if-ne v0, v3, :cond_80

    iget-object v3, v0, Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;->commit:Lorg/eclipse/jgit/revwalk/RevCommit;

    iget v3, v3, Lorg/eclipse/jgit/revwalk/RevCommit;->commitTime:I

    int-to-long v3, v3

    cmp-long v3, v1, v3

    if-lez v3, :cond_80

    goto :goto_9b

    .line 95
    :cond_80
    iget-object v3, v0, Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;->next:Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;

    :goto_82
    move-object v7, v3

    move-object v3, v0

    move-object v0, v7

    if-eqz v0, :cond_94

    .line 96
    iget-object v4, v0, Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;->commit:Lorg/eclipse/jgit/revwalk/RevCommit;

    iget v4, v4, Lorg/eclipse/jgit/revwalk/RevCommit;->commitTime:I

    int-to-long v4, v4

    cmp-long v4, v4, v1

    if-gez v4, :cond_91

    goto :goto_94

    .line 98
    :cond_91
    iget-object v3, v0, Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;->next:Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;

    goto :goto_82

    .line 100
    :cond_94
    :goto_94
    iget-object v0, v3, Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;->next:Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;

    iput-object v0, p1, Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;->next:Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;

    .line 101
    iput-object p1, v3, Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;->next:Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;

    goto :goto_9f

    .line 92
    :cond_9b
    :goto_9b
    iput-object v0, p1, Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;->next:Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;

    .line 93
    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/DateRevQueue;->head:Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;

    :goto_9f
    return-void
.end method

.method anybodyHasFlag(I)Z
    .registers 4

    .line 164
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/DateRevQueue;->head:Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;

    :goto_2
    if-nez v0, :cond_6

    const/4 p1, 0x0

    return p1

    .line 165
    :cond_6
    iget-object v1, v0, Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;->commit:Lorg/eclipse/jgit/revwalk/RevCommit;

    iget v1, v1, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    and-int/2addr v1, p1

    if-eqz v1, :cond_f

    const/4 p1, 0x1

    return p1

    .line 164
    :cond_f
    iget-object v0, v0, Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;->next:Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;

    goto :goto_2
.end method

.method public clear()V
    .registers 2

    const/4 v0, 0x0

    .line 145
    iput-object v0, p0, Lorg/eclipse/jgit/revwalk/DateRevQueue;->head:Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;

    .line 146
    iput-object v0, p0, Lorg/eclipse/jgit/revwalk/DateRevQueue;->free:Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;

    .line 147
    iput-object v0, p0, Lorg/eclipse/jgit/revwalk/DateRevQueue;->index:[Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;

    const/4 v0, 0x0

    .line 148
    iput v0, p0, Lorg/eclipse/jgit/revwalk/DateRevQueue;->inQueue:I

    .line 149
    iput v0, p0, Lorg/eclipse/jgit/revwalk/DateRevQueue;->sinceLastIndex:I

    const/4 v0, -0x1

    .line 150
    iput v0, p0, Lorg/eclipse/jgit/revwalk/DateRevQueue;->last:I

    return-void
.end method

.method everbodyHasFlag(I)Z
    .registers 4

    .line 155
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/DateRevQueue;->head:Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;

    :goto_2
    if-nez v0, :cond_6

    const/4 p1, 0x1

    return p1

    .line 156
    :cond_6
    iget-object v1, v0, Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;->commit:Lorg/eclipse/jgit/revwalk/RevCommit;

    iget v1, v1, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    and-int/2addr v1, p1

    if-nez v1, :cond_f

    const/4 p1, 0x0

    return p1

    .line 155
    :cond_f
    iget-object v0, v0, Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;->next:Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;

    goto :goto_2
.end method

.method public next()Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 6

    .line 108
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/DateRevQueue;->head:Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return-object v1

    .line 112
    :cond_6
    iget-object v2, p0, Lorg/eclipse/jgit/revwalk/DateRevQueue;->index:[Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;

    if-eqz v2, :cond_16

    iget v3, p0, Lorg/eclipse/jgit/revwalk/DateRevQueue;->first:I

    aget-object v4, v2, v3

    if-ne v0, v4, :cond_16

    add-int/lit8 v4, v3, 0x1

    .line 113
    iput v4, p0, Lorg/eclipse/jgit/revwalk/DateRevQueue;->first:I

    aput-object v1, v2, v3

    .line 114
    :cond_16
    iget v1, p0, Lorg/eclipse/jgit/revwalk/DateRevQueue;->inQueue:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lorg/eclipse/jgit/revwalk/DateRevQueue;->inQueue:I

    .line 116
    iget-object v1, v0, Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;->next:Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;

    iput-object v1, p0, Lorg/eclipse/jgit/revwalk/DateRevQueue;->head:Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;

    .line 117
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/revwalk/DateRevQueue;->freeEntry(Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;)V

    .line 118
    iget-object v0, v0, Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;->commit:Lorg/eclipse/jgit/revwalk/RevCommit;

    return-object v0
.end method

.method outputType()I
    .registers 2

    .line 173
    iget v0, p0, Lorg/eclipse/jgit/revwalk/DateRevQueue;->outputType:I

    or-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public peek()Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 2

    .line 139
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/DateRevQueue;->head:Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;

    if-eqz v0, :cond_7

    iget-object v0, v0, Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;->commit:Lorg/eclipse/jgit/revwalk/RevCommit;

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 179
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 180
    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/DateRevQueue;->head:Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;

    :goto_7
    if-nez v1, :cond_e

    .line 182
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 181
    :cond_e
    iget-object v2, v1, Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;->commit:Lorg/eclipse/jgit/revwalk/RevCommit;

    invoke-static {v0, v2}, Lorg/eclipse/jgit/revwalk/DateRevQueue;->describe(Ljava/lang/StringBuilder;Lorg/eclipse/jgit/revwalk/RevCommit;)V

    .line 180
    iget-object v1, v1, Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;->next:Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;

    goto :goto_7
.end method

###### Class org.eclipse.jgit.revwalk.DateRevQueue.Entry (org.eclipse.jgit.revwalk.DateRevQueue$Entry)
.class Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;
.super Ljava/lang/Object;
.source "DateRevQueue.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/revwalk/DateRevQueue;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Entry"
.end annotation


# instance fields
.field commit:Lorg/eclipse/jgit/revwalk/RevCommit;

.field next:Lorg/eclipse/jgit/revwalk/DateRevQueue$Entry;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 200
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
