###### Class org.eclipse.jgit.diff.ContentSource (org.eclipse.jgit.diff.ContentSource)
.class public abstract Lorg/eclipse/jgit/diff/ContentSource;
.super Ljava/lang/Object;
.source "ContentSource.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/diff/ContentSource$ObjectReaderSource;,
        Lorg/eclipse/jgit/diff/ContentSource$Pair;,
        Lorg/eclipse/jgit/diff/ContentSource$WorkingTreeSource;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static create(Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/diff/ContentSource;
    .registers 2

    .line 47
    new-instance v0, Lorg/eclipse/jgit/diff/ContentSource$ObjectReaderSource;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/diff/ContentSource$ObjectReaderSource;-><init>(Lorg/eclipse/jgit/lib/ObjectReader;)V

    return-object v0
.end method

.method public static create(Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;)Lorg/eclipse/jgit/diff/ContentSource;
    .registers 2

    .line 62
    new-instance v0, Lorg/eclipse/jgit/diff/ContentSource$WorkingTreeSource;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/diff/ContentSource$WorkingTreeSource;-><init>(Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;)V

    return-object v0
.end method


# virtual methods
.method public abstract open(Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)Lorg/eclipse/jgit/lib/ObjectLoader;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract size(Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

###### Class org.eclipse.jgit.diff.ContentSource.ObjectReaderSource (org.eclipse.jgit.diff.ContentSource$ObjectReaderSource)
.class Lorg/eclipse/jgit/diff/ContentSource$ObjectReaderSource;
.super Lorg/eclipse/jgit/diff/ContentSource;
.source "ContentSource.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/diff/ContentSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ObjectReaderSource"
.end annotation


# instance fields
.field private final reader:Lorg/eclipse/jgit/lib/ObjectReader;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/lib/ObjectReader;)V
    .registers 2

    .line 97
    invoke-direct {p0}, Lorg/eclipse/jgit/diff/ContentSource;-><init>()V

    .line 98
    iput-object p1, p0, Lorg/eclipse/jgit/diff/ContentSource$ObjectReaderSource;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    return-void
.end method


# virtual methods
.method public open(Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)Lorg/eclipse/jgit/lib/ObjectLoader;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 112
    iget-object p1, p0, Lorg/eclipse/jgit/diff/ContentSource$ObjectReaderSource;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    const/4 v0, 0x3

    invoke-virtual {p1, p2, v0}, Lorg/eclipse/jgit/lib/ObjectReader;->open(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object p1

    return-object p1
.end method

.method public size(Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)J
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 104
    :try_start_0
    iget-object p1, p0, Lorg/eclipse/jgit/diff/ContentSource$ObjectReaderSource;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    const/4 v0, 0x3

    invoke-virtual {p1, p2, v0}, Lorg/eclipse/jgit/lib/ObjectReader;->getObjectSize(Lorg/eclipse/jgit/lib/AnyObjectId;I)J

    move-result-wide p1
    :try_end_7
    .catch Lorg/eclipse/jgit/errors/MissingObjectException; {:try_start_0 .. :try_end_7} :catch_8

    return-wide p1

    :catch_8
    const-wide/16 p1, 0x0

    return-wide p1
.end method

###### Class org.eclipse.jgit.diff.ContentSource.Pair (org.eclipse.jgit.diff.ContentSource$Pair)
.class public final Lorg/eclipse/jgit/diff/ContentSource$Pair;
.super Ljava/lang/Object;
.source "ContentSource.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/diff/ContentSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Pair"
.end annotation


# static fields
.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$diff$DiffEntry$Side:[I


# instance fields
.field private final newSource:Lorg/eclipse/jgit/diff/ContentSource;

.field private final oldSource:Lorg/eclipse/jgit/diff/ContentSource;


# direct methods
.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$diff$DiffEntry$Side()[I
    .registers 3

    .line 200
    sget-object v0, Lorg/eclipse/jgit/diff/ContentSource$Pair;->$SWITCH_TABLE$org$eclipse$jgit$diff$DiffEntry$Side:[I

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-static {}, Lorg/eclipse/jgit/diff/DiffEntry$Side;->values()[Lorg/eclipse/jgit/diff/DiffEntry$Side;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Lorg/eclipse/jgit/diff/DiffEntry$Side;->NEW:Lorg/eclipse/jgit/diff/DiffEntry$Side;

    invoke-virtual {v1}, Lorg/eclipse/jgit/diff/DiffEntry$Side;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_15} :catch_15

    :catch_15
    :try_start_15
    sget-object v1, Lorg/eclipse/jgit/diff/DiffEntry$Side;->OLD:Lorg/eclipse/jgit/diff/DiffEntry$Side;

    invoke-virtual {v1}, Lorg/eclipse/jgit/diff/DiffEntry$Side;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_1e} :catch_1e

    :catch_1e
    sput-object v0, Lorg/eclipse/jgit/diff/ContentSource$Pair;->$SWITCH_TABLE$org$eclipse$jgit$diff$DiffEntry$Side:[I

    return-object v0
.end method

.method public constructor <init>(Lorg/eclipse/jgit/diff/ContentSource;Lorg/eclipse/jgit/diff/ContentSource;)V
    .registers 3

    .line 213
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 214
    iput-object p1, p0, Lorg/eclipse/jgit/diff/ContentSource$Pair;->oldSource:Lorg/eclipse/jgit/diff/ContentSource;

    .line 215
    iput-object p2, p0, Lorg/eclipse/jgit/diff/ContentSource$Pair;->newSource:Lorg/eclipse/jgit/diff/ContentSource;

    return-void
.end method


# virtual methods
.method public open(Lorg/eclipse/jgit/diff/DiffEntry$Side;Lorg/eclipse/jgit/diff/DiffEntry;)Lorg/eclipse/jgit/lib/ObjectLoader;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 255
    invoke-static {}, Lorg/eclipse/jgit/diff/ContentSource$Pair;->$SWITCH_TABLE$org$eclipse$jgit$diff$DiffEntry$Side()[I

    move-result-object v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/diff/DiffEntry$Side;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_25

    const/4 v0, 0x2

    if-ne p1, v0, :cond_1f

    .line 259
    iget-object p1, p0, Lorg/eclipse/jgit/diff/ContentSource$Pair;->newSource:Lorg/eclipse/jgit/diff/ContentSource;

    iget-object v0, p2, Lorg/eclipse/jgit/diff/DiffEntry;->newPath:Ljava/lang/String;

    iget-object p2, p2, Lorg/eclipse/jgit/diff/DiffEntry;->newId:Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->toObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p2

    invoke-virtual {p1, v0, p2}, Lorg/eclipse/jgit/diff/ContentSource;->open(Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object p1

    return-object p1

    .line 261
    :cond_1f
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1

    .line 257
    :cond_25
    iget-object p1, p0, Lorg/eclipse/jgit/diff/ContentSource$Pair;->oldSource:Lorg/eclipse/jgit/diff/ContentSource;

    iget-object v0, p2, Lorg/eclipse/jgit/diff/DiffEntry;->oldPath:Ljava/lang/String;

    iget-object p2, p2, Lorg/eclipse/jgit/diff/DiffEntry;->oldId:Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->toObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p2

    invoke-virtual {p1, v0, p2}, Lorg/eclipse/jgit/diff/ContentSource;->open(Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object p1

    return-object p1
.end method

.method public size(Lorg/eclipse/jgit/diff/DiffEntry$Side;Lorg/eclipse/jgit/diff/DiffEntry;)J
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 230
    invoke-static {}, Lorg/eclipse/jgit/diff/ContentSource$Pair;->$SWITCH_TABLE$org$eclipse$jgit$diff$DiffEntry$Side()[I

    move-result-object v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/diff/DiffEntry$Side;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_25

    const/4 v0, 0x2

    if-ne p1, v0, :cond_1f

    .line 234
    iget-object p1, p0, Lorg/eclipse/jgit/diff/ContentSource$Pair;->newSource:Lorg/eclipse/jgit/diff/ContentSource;

    iget-object v0, p2, Lorg/eclipse/jgit/diff/DiffEntry;->newPath:Ljava/lang/String;

    iget-object p2, p2, Lorg/eclipse/jgit/diff/DiffEntry;->newId:Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->toObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p2

    invoke-virtual {p1, v0, p2}, Lorg/eclipse/jgit/diff/ContentSource;->size(Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)J

    move-result-wide p1

    return-wide p1

    .line 236
    :cond_1f
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1

    .line 232
    :cond_25
    iget-object p1, p0, Lorg/eclipse/jgit/diff/ContentSource$Pair;->oldSource:Lorg/eclipse/jgit/diff/ContentSource;

    iget-object v0, p2, Lorg/eclipse/jgit/diff/DiffEntry;->oldPath:Ljava/lang/String;

    iget-object p2, p2, Lorg/eclipse/jgit/diff/DiffEntry;->oldId:Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->toObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p2

    invoke-virtual {p1, v0, p2}, Lorg/eclipse/jgit/diff/ContentSource;->size(Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)J

    move-result-wide p1

    return-wide p1
.end method

###### Class org.eclipse.jgit.diff.ContentSource.WorkingTreeSource (org.eclipse.jgit.diff.ContentSource$WorkingTreeSource)
.class Lorg/eclipse/jgit/diff/ContentSource$WorkingTreeSource;
.super Lorg/eclipse/jgit/diff/ContentSource;
.source "ContentSource.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/diff/ContentSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "WorkingTreeSource"
.end annotation


# instance fields
.field private current:Ljava/lang/String;

.field private final iterator:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

.field ptr:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

.field private final tw:Lorg/eclipse/jgit/treewalk/TreeWalk;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;)V
    .registers 5

    .line 125
    invoke-direct {p0}, Lorg/eclipse/jgit/diff/ContentSource;-><init>()V

    .line 126
    new-instance v0, Lorg/eclipse/jgit/treewalk/TreeWalk;

    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v1

    const/4 v2, 0x0

    .line 127
    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/lib/ObjectReader;)V

    .line 126
    iput-object v0, p0, Lorg/eclipse/jgit/diff/ContentSource$WorkingTreeSource;->tw:Lorg/eclipse/jgit/treewalk/TreeWalk;

    const/4 v1, 0x1

    .line 128
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->setRecursive(Z)V

    .line 129
    iput-object p1, p0, Lorg/eclipse/jgit/diff/ContentSource$WorkingTreeSource;->iterator:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    return-void
.end method

.method private seek(Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 175
    iget-object v0, p0, Lorg/eclipse/jgit/diff/ContentSource$WorkingTreeSource;->current:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_55

    .line 176
    iget-object v0, p0, Lorg/eclipse/jgit/diff/ContentSource$WorkingTreeSource;->iterator:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->reset()V

    .line 184
    iget-object v0, p0, Lorg/eclipse/jgit/diff/ContentSource$WorkingTreeSource;->iterator:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->setWalkIgnoredDirectories(Z)V

    .line 185
    iget-object v0, p0, Lorg/eclipse/jgit/diff/ContentSource$WorkingTreeSource;->iterator:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    const/4 v1, 0x0

    const/4 v2, -0x1

    invoke-virtual {v0, v1, v2}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->setDirCacheIterator(Lorg/eclipse/jgit/treewalk/TreeWalk;I)V

    .line 186
    iget-object v0, p0, Lorg/eclipse/jgit/diff/ContentSource$WorkingTreeSource;->tw:Lorg/eclipse/jgit/treewalk/TreeWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->reset()V

    .line 187
    iget-object v0, p0, Lorg/eclipse/jgit/diff/ContentSource$WorkingTreeSource;->tw:Lorg/eclipse/jgit/treewalk/TreeWalk;

    iget-object v1, p0, Lorg/eclipse/jgit/diff/ContentSource$WorkingTreeSource;->iterator:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->addTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)I

    .line 188
    iget-object v0, p0, Lorg/eclipse/jgit/diff/ContentSource$WorkingTreeSource;->tw:Lorg/eclipse/jgit/treewalk/TreeWalk;

    invoke-static {p1}, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->create(Ljava/lang/String;)Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->setFilter(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)V

    .line 189
    iput-object p1, p0, Lorg/eclipse/jgit/diff/ContentSource$WorkingTreeSource;->current:Ljava/lang/String;

    .line 190
    iget-object v0, p0, Lorg/eclipse/jgit/diff/ContentSource$WorkingTreeSource;->tw:Lorg/eclipse/jgit/treewalk/TreeWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->next()Z

    move-result v0

    if-eqz v0, :cond_4f

    .line 192
    iget-object v0, p0, Lorg/eclipse/jgit/diff/ContentSource$WorkingTreeSource;->tw:Lorg/eclipse/jgit/treewalk/TreeWalk;

    const/4 v1, 0x0

    const-class v2, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    invoke-virtual {v0, v1, v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getTree(ILjava/lang/Class;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    iput-object v0, p0, Lorg/eclipse/jgit/diff/ContentSource$WorkingTreeSource;->ptr:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    if-eqz v0, :cond_49

    goto :goto_55

    .line 194
    :cond_49
    new-instance v0, Ljava/io/FileNotFoundException;

    invoke-direct {v0, p1}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 191
    :cond_4f
    new-instance v0, Ljava/io/FileNotFoundException;

    invoke-direct {v0, p1}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_55
    :goto_55
    return-void
.end method


# virtual methods
.method public open(Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)Lorg/eclipse/jgit/lib/ObjectLoader;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 140
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/diff/ContentSource$WorkingTreeSource;->seek(Ljava/lang/String;)V

    .line 141
    iget-object p1, p0, Lorg/eclipse/jgit/diff/ContentSource$WorkingTreeSource;->ptr:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->getEntryContentLength()J

    move-result-wide p1

    .line 142
    new-instance v0, Lorg/eclipse/jgit/diff/ContentSource$WorkingTreeSource$1;

    invoke-direct {v0, p0, p1, p2}, Lorg/eclipse/jgit/diff/ContentSource$WorkingTreeSource$1;-><init>(Lorg/eclipse/jgit/diff/ContentSource$WorkingTreeSource;J)V

    return-object v0
.end method

.method public size(Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)J
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 134
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/diff/ContentSource$WorkingTreeSource;->seek(Ljava/lang/String;)V

    .line 135
    iget-object p1, p0, Lorg/eclipse/jgit/diff/ContentSource$WorkingTreeSource;->ptr:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->getEntryLength()J

    move-result-wide p1

    return-wide p1
.end method

###### Class org.eclipse.jgit.diff.ContentSource.WorkingTreeSource.AnonymousClass1 (org.eclipse.jgit.diff.ContentSource$WorkingTreeSource$1)
.class Lorg/eclipse/jgit/diff/ContentSource$WorkingTreeSource$1;
.super Lorg/eclipse/jgit/lib/ObjectLoader;
.source "ContentSource.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/diff/ContentSource$WorkingTreeSource;->open(Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)Lorg/eclipse/jgit/lib/ObjectLoader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lorg/eclipse/jgit/diff/ContentSource$WorkingTreeSource;

.field private final synthetic val$entrySize:J


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/diff/ContentSource$WorkingTreeSource;J)V
    .registers 4

    .line 142
    iput-object p1, p0, Lorg/eclipse/jgit/diff/ContentSource$WorkingTreeSource$1;->this$1:Lorg/eclipse/jgit/diff/ContentSource$WorkingTreeSource;

    iput-wide p2, p0, Lorg/eclipse/jgit/diff/ContentSource$WorkingTreeSource$1;->val$entrySize:J

    invoke-direct {p0}, Lorg/eclipse/jgit/lib/ObjectLoader;-><init>()V

    return-void
.end method


# virtual methods
.method public getCachedBytes()[B
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/LargeObjectException;
        }
    .end annotation

    .line 169
    new-instance v0, Lorg/eclipse/jgit/errors/LargeObjectException;

    invoke-direct {v0}, Lorg/eclipse/jgit/errors/LargeObjectException;-><init>()V

    throw v0
.end method

.method public getSize()J
    .registers 3

    .line 145
    iget-wide v0, p0, Lorg/eclipse/jgit/diff/ContentSource$WorkingTreeSource$1;->val$entrySize:J

    return-wide v0
.end method

.method public getType()I
    .registers 2

    .line 150
    iget-object v0, p0, Lorg/eclipse/jgit/diff/ContentSource$WorkingTreeSource$1;->this$1:Lorg/eclipse/jgit/diff/ContentSource$WorkingTreeSource;

    iget-object v0, v0, Lorg/eclipse/jgit/diff/ContentSource$WorkingTreeSource;->ptr:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->getEntryFileMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/FileMode;->getObjectType()I

    move-result v0

    return v0
.end method

.method public isLarge()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public openStream()Lorg/eclipse/jgit/lib/ObjectStream;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 156
    iget-wide v0, p0, Lorg/eclipse/jgit/diff/ContentSource$WorkingTreeSource$1;->val$entrySize:J

    .line 157
    iget-object v2, p0, Lorg/eclipse/jgit/diff/ContentSource$WorkingTreeSource$1;->this$1:Lorg/eclipse/jgit/diff/ContentSource$WorkingTreeSource;

    iget-object v2, v2, Lorg/eclipse/jgit/diff/ContentSource$WorkingTreeSource;->ptr:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    invoke-virtual {v2}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->openEntryStream()Ljava/io/InputStream;

    move-result-object v2

    .line 158
    new-instance v3, Ljava/io/BufferedInputStream;

    invoke-direct {v3, v2}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 159
    new-instance v2, Lorg/eclipse/jgit/lib/ObjectStream$Filter;

    invoke-virtual {p0}, Lorg/eclipse/jgit/diff/ContentSource$WorkingTreeSource$1;->getType()I

    move-result v4

    invoke-direct {v2, v4, v0, v1, v3}, Lorg/eclipse/jgit/lib/ObjectStream$Filter;-><init>(IJLjava/io/InputStream;)V

    return-object v2
.end method
