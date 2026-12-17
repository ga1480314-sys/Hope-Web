###### Class org.eclipse.jgit.revwalk.BitmapWalker (org.eclipse.jgit.revwalk.BitmapWalker)
.class public final Lorg/eclipse/jgit/revwalk/BitmapWalker;
.super Ljava/lang/Object;
.source "BitmapWalker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/revwalk/BitmapWalker$BitmapObjectFilter;
    }
.end annotation


# instance fields
.field private final bitmapIndex:Lorg/eclipse/jgit/lib/BitmapIndex;

.field private countOfBitmapIndexMisses:J

.field private final pm:Lorg/eclipse/jgit/lib/ProgressMonitor;

.field private prevBitmap:Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;

.field private prevCommit:Lorg/eclipse/jgit/lib/AnyObjectId;

.field private final walker:Lorg/eclipse/jgit/revwalk/ObjectWalk;


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/revwalk/ObjectWalk;Lorg/eclipse/jgit/lib/BitmapIndex;Lorg/eclipse/jgit/lib/ProgressMonitor;)V
    .registers 4

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/BitmapWalker;->walker:Lorg/eclipse/jgit/revwalk/ObjectWalk;

    .line 60
    iput-object p2, p0, Lorg/eclipse/jgit/revwalk/BitmapWalker;->bitmapIndex:Lorg/eclipse/jgit/lib/BitmapIndex;

    if-nez p3, :cond_b

    .line 61
    sget-object p3, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    :cond_b
    iput-object p3, p0, Lorg/eclipse/jgit/revwalk/BitmapWalker;->pm:Lorg/eclipse/jgit/lib/ProgressMonitor;

    return-void
.end method

.method private findObjectsWalk(Ljava/lang/Iterable;Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;Z)Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "+",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;",
            "Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;",
            "Z)",
            "Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 176
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/BitmapWalker;->walker:Lorg/eclipse/jgit/revwalk/ObjectWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->reset()V

    .line 177
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/BitmapWalker;->bitmapIndex:Lorg/eclipse/jgit/lib/BitmapIndex;

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/BitmapIndex;->newBitmapBuilder()Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;

    move-result-object v0

    .line 179
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_f
    :goto_f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_a0

    .line 186
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v1, 0x0

    :cond_1a
    :goto_1a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_83

    if-eqz v1, :cond_82

    .line 200
    iget-object p1, p0, Lorg/eclipse/jgit/revwalk/BitmapWalker;->prevCommit:Lorg/eclipse/jgit/lib/AnyObjectId;

    if-eqz p1, :cond_36

    .line 201
    iget-object p1, p0, Lorg/eclipse/jgit/revwalk/BitmapWalker;->walker:Lorg/eclipse/jgit/revwalk/ObjectWalk;

    new-instance p2, Lorg/eclipse/jgit/internal/revwalk/AddToBitmapWithCacheFilter;

    iget-object p3, p0, Lorg/eclipse/jgit/revwalk/BitmapWalker;->prevCommit:Lorg/eclipse/jgit/lib/AnyObjectId;

    .line 202
    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/BitmapWalker;->prevBitmap:Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;

    invoke-direct {p2, p3, v1, v0}, Lorg/eclipse/jgit/internal/revwalk/AddToBitmapWithCacheFilter;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;)V

    .line 201
    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->setRevFilter(Lorg/eclipse/jgit/revwalk/filter/RevFilter;)V

    goto :goto_4d

    :cond_36
    if-nez p2, :cond_43

    .line 204
    iget-object p1, p0, Lorg/eclipse/jgit/revwalk/BitmapWalker;->walker:Lorg/eclipse/jgit/revwalk/ObjectWalk;

    new-instance p2, Lorg/eclipse/jgit/internal/revwalk/AddToBitmapFilter;

    invoke-direct {p2, v0}, Lorg/eclipse/jgit/internal/revwalk/AddToBitmapFilter;-><init>(Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;)V

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->setRevFilter(Lorg/eclipse/jgit/revwalk/filter/RevFilter;)V

    goto :goto_4d

    .line 206
    :cond_43
    iget-object p1, p0, Lorg/eclipse/jgit/revwalk/BitmapWalker;->walker:Lorg/eclipse/jgit/revwalk/ObjectWalk;

    .line 207
    new-instance p3, Lorg/eclipse/jgit/internal/revwalk/AddUnseenToBitmapFilter;

    invoke-direct {p3, p2, v0}, Lorg/eclipse/jgit/internal/revwalk/AddUnseenToBitmapFilter;-><init>(Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;)V

    .line 206
    invoke-virtual {p1, p3}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->setRevFilter(Lorg/eclipse/jgit/revwalk/filter/RevFilter;)V

    .line 209
    :goto_4d
    iget-object p1, p0, Lorg/eclipse/jgit/revwalk/BitmapWalker;->walker:Lorg/eclipse/jgit/revwalk/ObjectWalk;

    new-instance p2, Lorg/eclipse/jgit/revwalk/BitmapWalker$BitmapObjectFilter;

    invoke-direct {p2, v0}, Lorg/eclipse/jgit/revwalk/BitmapWalker$BitmapObjectFilter;-><init>(Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;)V

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->setObjectFilter(Lorg/eclipse/jgit/revwalk/filter/ObjectFilter;)V

    .line 211
    :goto_57
    iget-object p1, p0, Lorg/eclipse/jgit/revwalk/BitmapWalker;->walker:Lorg/eclipse/jgit/revwalk/ObjectWalk;

    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p1

    if-nez p1, :cond_75

    .line 226
    :goto_5f
    iget-object p1, p0, Lorg/eclipse/jgit/revwalk/BitmapWalker;->walker:Lorg/eclipse/jgit/revwalk/ObjectWalk;

    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->nextObject()Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object p1

    if-nez p1, :cond_68

    goto :goto_82

    .line 227
    :cond_68
    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevObject;->getType()I

    move-result p2

    invoke-interface {v0, p1, p2}, Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;->addObject(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;

    .line 228
    iget-object p1, p0, Lorg/eclipse/jgit/revwalk/BitmapWalker;->pm:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-interface {p1, v3}, Lorg/eclipse/jgit/lib/ProgressMonitor;->update(I)V

    goto :goto_5f

    .line 221
    :cond_75
    iget-object p1, p0, Lorg/eclipse/jgit/revwalk/BitmapWalker;->pm:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-interface {p1, v3}, Lorg/eclipse/jgit/lib/ProgressMonitor;->update(I)V

    .line 222
    iget-wide p1, p0, Lorg/eclipse/jgit/revwalk/BitmapWalker;->countOfBitmapIndexMisses:J

    const-wide/16 v1, 0x1

    add-long/2addr p1, v1

    iput-wide p1, p0, Lorg/eclipse/jgit/revwalk/BitmapWalker;->countOfBitmapIndexMisses:J

    goto :goto_57

    :cond_82
    :goto_82
    return-object v0

    .line 186
    :cond_83
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/lib/ObjectId;

    .line 188
    :try_start_89
    invoke-interface {v0, v2}, Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;->contains(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v4

    if-nez v4, :cond_1a

    .line 189
    iget-object v4, p0, Lorg/eclipse/jgit/revwalk/BitmapWalker;->walker:Lorg/eclipse/jgit/revwalk/ObjectWalk;

    invoke-virtual {v4, v2}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v2

    invoke-virtual {v4, v2}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->markStart(Lorg/eclipse/jgit/revwalk/RevObject;)V
    :try_end_98
    .catch Lorg/eclipse/jgit/errors/MissingObjectException; {:try_start_89 .. :try_end_98} :catch_9a

    move v1, v3

    goto :goto_1a

    :catch_9a
    move-exception v2

    if-eqz p3, :cond_9f

    goto/16 :goto_1a

    .line 195
    :cond_9f
    throw v2

    .line 179
    :cond_a0
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/lib/ObjectId;

    .line 180
    iget-object v3, p0, Lorg/eclipse/jgit/revwalk/BitmapWalker;->bitmapIndex:Lorg/eclipse/jgit/lib/BitmapIndex;

    invoke-interface {v3, v2}, Lorg/eclipse/jgit/lib/BitmapIndex;->getBitmap(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;

    move-result-object v2

    if-eqz v2, :cond_f

    .line 182
    invoke-interface {v0, v2}, Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;->or(Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;)Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;

    goto/16 :goto_f
.end method


# virtual methods
.method public findObjects(Ljava/lang/Iterable;Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;Z)Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "+",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;",
            "Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;",
            "Z)",
            "Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p3, :cond_8

    .line 128
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/revwalk/BitmapWalker;->findObjectsWalk(Ljava/lang/Iterable;Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;Z)Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;

    move-result-object p1

    return-object p1

    :cond_8
    const/4 p3, 0x1

    .line 132
    :try_start_9
    invoke-direct {p0, p1, p2, p3}, Lorg/eclipse/jgit/revwalk/BitmapWalker;->findObjectsWalk(Ljava/lang/Iterable;Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;Z)Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;

    move-result-object p1
    :try_end_d
    .catch Lorg/eclipse/jgit/errors/MissingObjectException; {:try_start_9 .. :try_end_d} :catch_e

    return-object p1

    .line 138
    :catch_e
    iget-object p2, p0, Lorg/eclipse/jgit/revwalk/BitmapWalker;->bitmapIndex:Lorg/eclipse/jgit/lib/BitmapIndex;

    invoke-interface {p2}, Lorg/eclipse/jgit/lib/BitmapIndex;->newBitmapBuilder()Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;

    move-result-object p2

    .line 139
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_18
    :goto_18
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_46

    .line 146
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :catch_22
    :goto_22
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-nez p1, :cond_29

    return-object p2

    :cond_29
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/lib/ObjectId;

    .line 147
    invoke-interface {p2, p1}, Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;->contains(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v1

    if-eqz v1, :cond_36

    goto :goto_22

    :cond_36
    :try_start_36
    new-array v1, p3, [Lorg/eclipse/jgit/lib/ObjectId;

    aput-object p1, v1, v0

    .line 151
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/revwalk/BitmapWalker;->findObjectsWalk(Ljava/lang/Iterable;Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;Z)Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;

    move-result-object p1

    invoke-interface {p2, p1}, Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;->or(Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;)Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;
    :try_end_45
    .catch Lorg/eclipse/jgit/errors/MissingObjectException; {:try_start_36 .. :try_end_45} :catch_22

    goto :goto_22

    .line 139
    :cond_46
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/lib/ObjectId;

    .line 140
    iget-object v3, p0, Lorg/eclipse/jgit/revwalk/BitmapWalker;->bitmapIndex:Lorg/eclipse/jgit/lib/BitmapIndex;

    invoke-interface {v3, v2}, Lorg/eclipse/jgit/lib/BitmapIndex;->getBitmap(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;

    move-result-object v2

    if-eqz v2, :cond_18

    .line 142
    invoke-interface {p2, v2}, Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;->or(Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;)Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;

    goto :goto_18
.end method

.method public getCountOfBitmapIndexMisses()J
    .registers 3

    .line 94
    iget-wide v0, p0, Lorg/eclipse/jgit/revwalk/BitmapWalker;->countOfBitmapIndexMisses:J

    return-wide v0
.end method

.method public setPrevBitmap(Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;)V
    .registers 2

    .line 83
    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/BitmapWalker;->prevBitmap:Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;

    return-void
.end method

.method public setPrevCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 2

    .line 72
    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/BitmapWalker;->prevCommit:Lorg/eclipse/jgit/lib/AnyObjectId;

    return-void
.end method

###### Class org.eclipse.jgit.revwalk.BitmapWalker.BitmapObjectFilter (org.eclipse.jgit.revwalk.BitmapWalker$BitmapObjectFilter)
.class Lorg/eclipse/jgit/revwalk/BitmapWalker$BitmapObjectFilter;
.super Lorg/eclipse/jgit/revwalk/filter/ObjectFilter;
.source "BitmapWalker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/revwalk/BitmapWalker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "BitmapObjectFilter"
.end annotation


# instance fields
.field private final bitmap:Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;)V
    .registers 2

    .line 241
    invoke-direct {p0}, Lorg/eclipse/jgit/revwalk/filter/ObjectFilter;-><init>()V

    .line 242
    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/BitmapWalker$BitmapObjectFilter;->bitmap:Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;

    return-void
.end method


# virtual methods
.method public final include(Lorg/eclipse/jgit/revwalk/ObjectWalk;Lorg/eclipse/jgit/lib/AnyObjectId;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 249
    iget-object p1, p0, Lorg/eclipse/jgit/revwalk/BitmapWalker$BitmapObjectFilter;->bitmap:Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;

    invoke-interface {p1, p2}, Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;->contains(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1
.end method
