###### Class org.eclipse.jgit.diff.DiffEntry (org.eclipse.jgit.diff.DiffEntry)
.class public Lorg/eclipse/jgit/diff/DiffEntry;
.super Ljava/lang/Object;
.source "DiffEntry.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;,
        Lorg/eclipse/jgit/diff/DiffEntry$Side;
    }
.end annotation


# static fields
.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$diff$DiffEntry$ChangeType:[I = null

.field static final A_ZERO:Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

.field public static final DEV_NULL:Ljava/lang/String; = "/dev/null"


# instance fields
.field protected changeType:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

.field protected diffAttribute:Lorg/eclipse/jgit/attributes/Attribute;

.field protected newId:Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

.field protected newMode:Lorg/eclipse/jgit/lib/FileMode;

.field protected newPath:Ljava/lang/String;

.field protected oldId:Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

.field protected oldMode:Lorg/eclipse/jgit/lib/FileMode;

.field protected oldPath:Ljava/lang/String;

.field protected score:I

.field private treeFilterMarks:I


# direct methods
.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$diff$DiffEntry$ChangeType()[I
    .registers 3

    .line 33
    sget-object v0, Lorg/eclipse/jgit/diff/DiffEntry;->$SWITCH_TABLE$org$eclipse$jgit$diff$DiffEntry$ChangeType:[I

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-static {}, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->values()[Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->ADD:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    invoke-virtual {v1}, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_15} :catch_15

    :catch_15
    :try_start_15
    sget-object v1, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->COPY:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    invoke-virtual {v1}, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_1e} :catch_1e

    :catch_1e
    :try_start_1e
    sget-object v1, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->DELETE:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    invoke-virtual {v1}, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_27
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_27} :catch_27

    :catch_27
    :try_start_27
    sget-object v1, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->MODIFY:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    invoke-virtual {v1}, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_30
    .catch Ljava/lang/NoSuchFieldError; {:try_start_27 .. :try_end_30} :catch_30

    :catch_30
    :try_start_30
    sget-object v1, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->RENAME:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    invoke-virtual {v1}, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_39
    .catch Ljava/lang/NoSuchFieldError; {:try_start_30 .. :try_end_39} :catch_39

    :catch_39
    sput-object v0, Lorg/eclipse/jgit/diff/DiffEntry;->$SWITCH_TABLE$org$eclipse$jgit$diff$DiffEntry$ChangeType:[I

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 36
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    invoke-static {v0}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->fromObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object v0

    .line 35
    sput-object v0, Lorg/eclipse/jgit/diff/DiffEntry;->A_ZERO:Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    return-void
.end method

.method protected constructor <init>()V
    .registers 2

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 330
    iput v0, p0, Lorg/eclipse/jgit/diff/DiffEntry;->treeFilterMarks:I

    return-void
.end method

.method static add(Ljava/lang/String;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/diff/DiffEntry;
    .registers 4

    .line 204
    new-instance v0, Lorg/eclipse/jgit/diff/DiffEntry;

    invoke-direct {v0}, Lorg/eclipse/jgit/diff/DiffEntry;-><init>()V

    .line 205
    sget-object v1, Lorg/eclipse/jgit/diff/DiffEntry;->A_ZERO:Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    iput-object v1, v0, Lorg/eclipse/jgit/diff/DiffEntry;->oldId:Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    .line 206
    sget-object v1, Lorg/eclipse/jgit/lib/FileMode;->MISSING:Lorg/eclipse/jgit/lib/FileMode;

    iput-object v1, v0, Lorg/eclipse/jgit/diff/DiffEntry;->oldMode:Lorg/eclipse/jgit/lib/FileMode;

    const-string v1, "/dev/null"

    .line 207
    iput-object v1, v0, Lorg/eclipse/jgit/diff/DiffEntry;->oldPath:Ljava/lang/String;

    .line 209
    invoke-static {p1}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->fromObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object p1

    iput-object p1, v0, Lorg/eclipse/jgit/diff/DiffEntry;->newId:Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    .line 210
    sget-object p1, Lorg/eclipse/jgit/lib/FileMode;->REGULAR_FILE:Lorg/eclipse/jgit/lib/FileMode;

    iput-object p1, v0, Lorg/eclipse/jgit/diff/DiffEntry;->newMode:Lorg/eclipse/jgit/lib/FileMode;

    .line 211
    iput-object p0, v0, Lorg/eclipse/jgit/diff/DiffEntry;->newPath:Ljava/lang/String;

    .line 212
    sget-object p0, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->ADD:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    iput-object p0, v0, Lorg/eclipse/jgit/diff/DiffEntry;->changeType:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    return-object v0
.end method

.method static breakModify(Lorg/eclipse/jgit/diff/DiffEntry;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/diff/DiffEntry;",
            ")",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/diff/DiffEntry;",
            ">;"
        }
    .end annotation

    .line 250
    new-instance v0, Lorg/eclipse/jgit/diff/DiffEntry;

    invoke-direct {v0}, Lorg/eclipse/jgit/diff/DiffEntry;-><init>()V

    .line 251
    invoke-virtual {p0}, Lorg/eclipse/jgit/diff/DiffEntry;->getOldId()Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object v1

    iput-object v1, v0, Lorg/eclipse/jgit/diff/DiffEntry;->oldId:Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    .line 252
    invoke-virtual {p0}, Lorg/eclipse/jgit/diff/DiffEntry;->getOldMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v1

    iput-object v1, v0, Lorg/eclipse/jgit/diff/DiffEntry;->oldMode:Lorg/eclipse/jgit/lib/FileMode;

    .line 253
    invoke-virtual {p0}, Lorg/eclipse/jgit/diff/DiffEntry;->getOldPath()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lorg/eclipse/jgit/diff/DiffEntry;->oldPath:Ljava/lang/String;

    .line 255
    sget-object v1, Lorg/eclipse/jgit/diff/DiffEntry;->A_ZERO:Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    iput-object v1, v0, Lorg/eclipse/jgit/diff/DiffEntry;->newId:Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    .line 256
    sget-object v2, Lorg/eclipse/jgit/lib/FileMode;->MISSING:Lorg/eclipse/jgit/lib/FileMode;

    iput-object v2, v0, Lorg/eclipse/jgit/diff/DiffEntry;->newMode:Lorg/eclipse/jgit/lib/FileMode;

    const-string v2, "/dev/null"

    .line 257
    iput-object v2, v0, Lorg/eclipse/jgit/diff/DiffEntry;->newPath:Ljava/lang/String;

    .line 258
    sget-object v3, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->DELETE:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    iput-object v3, v0, Lorg/eclipse/jgit/diff/DiffEntry;->changeType:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    .line 259
    iget-object v3, p0, Lorg/eclipse/jgit/diff/DiffEntry;->diffAttribute:Lorg/eclipse/jgit/attributes/Attribute;

    iput-object v3, v0, Lorg/eclipse/jgit/diff/DiffEntry;->diffAttribute:Lorg/eclipse/jgit/attributes/Attribute;

    .line 261
    new-instance v3, Lorg/eclipse/jgit/diff/DiffEntry;

    invoke-direct {v3}, Lorg/eclipse/jgit/diff/DiffEntry;-><init>()V

    .line 262
    iput-object v1, v3, Lorg/eclipse/jgit/diff/DiffEntry;->oldId:Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    .line 263
    sget-object v1, Lorg/eclipse/jgit/lib/FileMode;->MISSING:Lorg/eclipse/jgit/lib/FileMode;

    iput-object v1, v3, Lorg/eclipse/jgit/diff/DiffEntry;->oldMode:Lorg/eclipse/jgit/lib/FileMode;

    .line 264
    iput-object v2, v3, Lorg/eclipse/jgit/diff/DiffEntry;->oldPath:Ljava/lang/String;

    .line 266
    invoke-virtual {p0}, Lorg/eclipse/jgit/diff/DiffEntry;->getNewId()Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object v1

    iput-object v1, v3, Lorg/eclipse/jgit/diff/DiffEntry;->newId:Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    .line 267
    invoke-virtual {p0}, Lorg/eclipse/jgit/diff/DiffEntry;->getNewMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v1

    iput-object v1, v3, Lorg/eclipse/jgit/diff/DiffEntry;->newMode:Lorg/eclipse/jgit/lib/FileMode;

    .line 268
    invoke-virtual {p0}, Lorg/eclipse/jgit/diff/DiffEntry;->getNewPath()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v3, Lorg/eclipse/jgit/diff/DiffEntry;->newPath:Ljava/lang/String;

    .line 269
    sget-object v1, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->ADD:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    iput-object v1, v3, Lorg/eclipse/jgit/diff/DiffEntry;->changeType:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    .line 270
    iget-object p0, p0, Lorg/eclipse/jgit/diff/DiffEntry;->diffAttribute:Lorg/eclipse/jgit/attributes/Attribute;

    iput-object p0, v3, Lorg/eclipse/jgit/diff/DiffEntry;->diffAttribute:Lorg/eclipse/jgit/attributes/Attribute;

    const/4 p0, 0x2

    new-array p0, p0, [Lorg/eclipse/jgit/diff/DiffEntry;

    const/4 v1, 0x0

    aput-object v0, p0, v1

    const/4 v0, 0x1

    aput-object v3, p0, v0

    .line 271
    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static delete(Ljava/lang/String;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/diff/DiffEntry;
    .registers 3

    .line 217
    new-instance v0, Lorg/eclipse/jgit/diff/DiffEntry;

    invoke-direct {v0}, Lorg/eclipse/jgit/diff/DiffEntry;-><init>()V

    .line 218
    invoke-static {p1}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->fromObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object p1

    iput-object p1, v0, Lorg/eclipse/jgit/diff/DiffEntry;->oldId:Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    .line 219
    sget-object p1, Lorg/eclipse/jgit/lib/FileMode;->REGULAR_FILE:Lorg/eclipse/jgit/lib/FileMode;

    iput-object p1, v0, Lorg/eclipse/jgit/diff/DiffEntry;->oldMode:Lorg/eclipse/jgit/lib/FileMode;

    .line 220
    iput-object p0, v0, Lorg/eclipse/jgit/diff/DiffEntry;->oldPath:Ljava/lang/String;

    .line 222
    sget-object p0, Lorg/eclipse/jgit/diff/DiffEntry;->A_ZERO:Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    iput-object p0, v0, Lorg/eclipse/jgit/diff/DiffEntry;->newId:Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    .line 223
    sget-object p0, Lorg/eclipse/jgit/lib/FileMode;->MISSING:Lorg/eclipse/jgit/lib/FileMode;

    iput-object p0, v0, Lorg/eclipse/jgit/diff/DiffEntry;->newMode:Lorg/eclipse/jgit/lib/FileMode;

    const-string p0, "/dev/null"

    .line 224
    iput-object p0, v0, Lorg/eclipse/jgit/diff/DiffEntry;->newPath:Ljava/lang/String;

    .line 225
    sget-object p0, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->DELETE:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    iput-object p0, v0, Lorg/eclipse/jgit/diff/DiffEntry;->changeType:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    return-object v0
.end method

.method static modify(Ljava/lang/String;)Lorg/eclipse/jgit/diff/DiffEntry;
    .registers 3

    .line 230
    new-instance v0, Lorg/eclipse/jgit/diff/DiffEntry;

    invoke-direct {v0}, Lorg/eclipse/jgit/diff/DiffEntry;-><init>()V

    .line 231
    sget-object v1, Lorg/eclipse/jgit/lib/FileMode;->REGULAR_FILE:Lorg/eclipse/jgit/lib/FileMode;

    iput-object v1, v0, Lorg/eclipse/jgit/diff/DiffEntry;->oldMode:Lorg/eclipse/jgit/lib/FileMode;

    .line 232
    iput-object p0, v0, Lorg/eclipse/jgit/diff/DiffEntry;->oldPath:Ljava/lang/String;

    .line 234
    sget-object v1, Lorg/eclipse/jgit/lib/FileMode;->REGULAR_FILE:Lorg/eclipse/jgit/lib/FileMode;

    iput-object v1, v0, Lorg/eclipse/jgit/diff/DiffEntry;->newMode:Lorg/eclipse/jgit/lib/FileMode;

    .line 235
    iput-object p0, v0, Lorg/eclipse/jgit/diff/DiffEntry;->newPath:Ljava/lang/String;

    .line 236
    sget-object p0, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->MODIFY:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    iput-object p0, v0, Lorg/eclipse/jgit/diff/DiffEntry;->changeType:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    return-object v0
.end method

.method static pair(Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;Lorg/eclipse/jgit/diff/DiffEntry;Lorg/eclipse/jgit/diff/DiffEntry;I)Lorg/eclipse/jgit/diff/DiffEntry;
    .registers 6

    .line 276
    new-instance v0, Lorg/eclipse/jgit/diff/DiffEntry;

    invoke-direct {v0}, Lorg/eclipse/jgit/diff/DiffEntry;-><init>()V

    .line 278
    iget-object v1, p1, Lorg/eclipse/jgit/diff/DiffEntry;->oldId:Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    iput-object v1, v0, Lorg/eclipse/jgit/diff/DiffEntry;->oldId:Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    .line 279
    iget-object v1, p1, Lorg/eclipse/jgit/diff/DiffEntry;->oldMode:Lorg/eclipse/jgit/lib/FileMode;

    iput-object v1, v0, Lorg/eclipse/jgit/diff/DiffEntry;->oldMode:Lorg/eclipse/jgit/lib/FileMode;

    .line 280
    iget-object v1, p1, Lorg/eclipse/jgit/diff/DiffEntry;->oldPath:Ljava/lang/String;

    iput-object v1, v0, Lorg/eclipse/jgit/diff/DiffEntry;->oldPath:Ljava/lang/String;

    .line 282
    iget-object v1, p2, Lorg/eclipse/jgit/diff/DiffEntry;->newId:Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    iput-object v1, v0, Lorg/eclipse/jgit/diff/DiffEntry;->newId:Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    .line 283
    iget-object v1, p2, Lorg/eclipse/jgit/diff/DiffEntry;->newMode:Lorg/eclipse/jgit/lib/FileMode;

    iput-object v1, v0, Lorg/eclipse/jgit/diff/DiffEntry;->newMode:Lorg/eclipse/jgit/lib/FileMode;

    .line 284
    iget-object v1, p2, Lorg/eclipse/jgit/diff/DiffEntry;->newPath:Ljava/lang/String;

    iput-object v1, v0, Lorg/eclipse/jgit/diff/DiffEntry;->newPath:Ljava/lang/String;

    .line 285
    iget-object v1, p2, Lorg/eclipse/jgit/diff/DiffEntry;->diffAttribute:Lorg/eclipse/jgit/attributes/Attribute;

    iput-object v1, v0, Lorg/eclipse/jgit/diff/DiffEntry;->diffAttribute:Lorg/eclipse/jgit/attributes/Attribute;

    .line 287
    iput-object p0, v0, Lorg/eclipse/jgit/diff/DiffEntry;->changeType:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    .line 288
    iput p3, v0, Lorg/eclipse/jgit/diff/DiffEntry;->score:I

    .line 290
    iget p0, p1, Lorg/eclipse/jgit/diff/DiffEntry;->treeFilterMarks:I

    iget p1, p2, Lorg/eclipse/jgit/diff/DiffEntry;->treeFilterMarks:I

    or-int/2addr p0, p1

    iput p0, v0, Lorg/eclipse/jgit/diff/DiffEntry;->treeFilterMarks:I

    return-object v0
.end method

.method public static scan(Lorg/eclipse/jgit/treewalk/TreeWalk;)Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/treewalk/TreeWalk;",
            ")",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/diff/DiffEntry;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 87
    invoke-static {p0, v0}, Lorg/eclipse/jgit/diff/DiffEntry;->scan(Lorg/eclipse/jgit/treewalk/TreeWalk;Z)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static scan(Lorg/eclipse/jgit/treewalk/TreeWalk;Z)Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/treewalk/TreeWalk;",
            "Z)",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/diff/DiffEntry;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 110
    invoke-static {p0, p1, v0}, Lorg/eclipse/jgit/diff/DiffEntry;->scan(Lorg/eclipse/jgit/treewalk/TreeWalk;Z[Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static scan(Lorg/eclipse/jgit/treewalk/TreeWalk;Z[Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)Ljava/util/List;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/treewalk/TreeWalk;",
            "Z[",
            "Lorg/eclipse/jgit/treewalk/filter/TreeFilter;",
            ")",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/diff/DiffEntry;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 140
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getTreeCount()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_e0

    if-eqz p1, :cond_1c

    .line 143
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->isRecursive()Z

    move-result v0

    if-nez v0, :cond_10

    goto :goto_1c

    .line 144
    :cond_10
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 145
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p1

    iget-object p1, p1, Lorg/eclipse/jgit/internal/JGitText;->cannotBeRecursiveWhenTreesAreIncluded:Ljava/lang/String;

    .line 144
    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1c
    :goto_1c
    if-eqz p2, :cond_27

    .line 148
    array-length v0, p2

    if-lez v0, :cond_27

    .line 149
    new-instance v0, Lorg/eclipse/jgit/treewalk/filter/TreeFilterMarker;

    invoke-direct {v0, p2}, Lorg/eclipse/jgit/treewalk/filter/TreeFilterMarker;-><init>([Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)V

    goto :goto_28

    :cond_27
    const/4 v0, 0x0

    .line 153
    :goto_28
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 154
    new-instance v1, Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-direct {v1}, Lorg/eclipse/jgit/lib/MutableObjectId;-><init>()V

    .line 155
    :cond_32
    :goto_32
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->next()Z

    move-result v2

    if-nez v2, :cond_39

    return-object p2

    .line 156
    :cond_39
    new-instance v2, Lorg/eclipse/jgit/diff/DiffEntry;

    invoke-direct {v2}, Lorg/eclipse/jgit/diff/DiffEntry;-><init>()V

    const/4 v3, 0x0

    .line 158
    invoke-virtual {p0, v1, v3}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getObjectId(Lorg/eclipse/jgit/lib/MutableObjectId;I)V

    .line 159
    invoke-static {v1}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->fromObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object v4

    iput-object v4, v2, Lorg/eclipse/jgit/diff/DiffEntry;->oldId:Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    const/4 v4, 0x1

    .line 161
    invoke-virtual {p0, v1, v4}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getObjectId(Lorg/eclipse/jgit/lib/MutableObjectId;I)V

    .line 162
    invoke-static {v1}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->fromObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object v5

    iput-object v5, v2, Lorg/eclipse/jgit/diff/DiffEntry;->newId:Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    .line 164
    invoke-virtual {p0, v3}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getFileMode(I)Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v3

    iput-object v3, v2, Lorg/eclipse/jgit/diff/DiffEntry;->oldMode:Lorg/eclipse/jgit/lib/FileMode;

    .line 165
    invoke-virtual {p0, v4}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getFileMode(I)Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v3

    iput-object v3, v2, Lorg/eclipse/jgit/diff/DiffEntry;->newMode:Lorg/eclipse/jgit/lib/FileMode;

    .line 166
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getPathString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lorg/eclipse/jgit/diff/DiffEntry;->oldPath:Ljava/lang/String;

    iput-object v3, v2, Lorg/eclipse/jgit/diff/DiffEntry;->newPath:Ljava/lang/String;

    .line 168
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getAttributesNodeProvider()Lorg/eclipse/jgit/attributes/AttributesNodeProvider;

    move-result-object v3

    if-eqz v3, :cond_78

    .line 169
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getAttributes()Lorg/eclipse/jgit/attributes/Attributes;

    move-result-object v3

    const-string v4, "diff"

    .line 170
    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/attributes/Attributes;->get(Ljava/lang/String;)Lorg/eclipse/jgit/attributes/Attribute;

    move-result-object v3

    .line 169
    iput-object v3, v2, Lorg/eclipse/jgit/diff/DiffEntry;->diffAttribute:Lorg/eclipse/jgit/attributes/Attribute;

    :cond_78
    if-eqz v0, :cond_80

    .line 174
    invoke-virtual {v0, p0}, Lorg/eclipse/jgit/treewalk/filter/TreeFilterMarker;->getMarks(Lorg/eclipse/jgit/treewalk/TreeWalk;)I

    move-result v3

    iput v3, v2, Lorg/eclipse/jgit/diff/DiffEntry;->treeFilterMarks:I

    .line 176
    :cond_80
    iget-object v3, v2, Lorg/eclipse/jgit/diff/DiffEntry;->oldMode:Lorg/eclipse/jgit/lib/FileMode;

    sget-object v4, Lorg/eclipse/jgit/lib/FileMode;->MISSING:Lorg/eclipse/jgit/lib/FileMode;

    const-string v5, "/dev/null"

    if-ne v3, v4, :cond_92

    .line 177
    iput-object v5, v2, Lorg/eclipse/jgit/diff/DiffEntry;->oldPath:Ljava/lang/String;

    .line 178
    sget-object v3, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->ADD:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    iput-object v3, v2, Lorg/eclipse/jgit/diff/DiffEntry;->changeType:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    .line 179
    invoke-interface {p2, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_d3

    .line 181
    :cond_92
    iget-object v3, v2, Lorg/eclipse/jgit/diff/DiffEntry;->newMode:Lorg/eclipse/jgit/lib/FileMode;

    sget-object v4, Lorg/eclipse/jgit/lib/FileMode;->MISSING:Lorg/eclipse/jgit/lib/FileMode;

    if-ne v3, v4, :cond_a2

    .line 182
    iput-object v5, v2, Lorg/eclipse/jgit/diff/DiffEntry;->newPath:Ljava/lang/String;

    .line 183
    sget-object v3, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->DELETE:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    iput-object v3, v2, Lorg/eclipse/jgit/diff/DiffEntry;->changeType:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    .line 184
    invoke-interface {p2, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_d3

    .line 186
    :cond_a2
    iget-object v3, v2, Lorg/eclipse/jgit/diff/DiffEntry;->oldId:Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    iget-object v4, v2, Lorg/eclipse/jgit/diff/DiffEntry;->newId:Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_c6

    .line 187
    sget-object v3, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->MODIFY:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    iput-object v3, v2, Lorg/eclipse/jgit/diff/DiffEntry;->changeType:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    .line 188
    iget-object v3, v2, Lorg/eclipse/jgit/diff/DiffEntry;->oldMode:Lorg/eclipse/jgit/lib/FileMode;

    iget-object v4, v2, Lorg/eclipse/jgit/diff/DiffEntry;->newMode:Lorg/eclipse/jgit/lib/FileMode;

    invoke-static {v3, v4}, Lorg/eclipse/jgit/diff/RenameDetector;->sameType(Lorg/eclipse/jgit/lib/FileMode;Lorg/eclipse/jgit/lib/FileMode;)Z

    move-result v3

    if-eqz v3, :cond_be

    .line 189
    invoke-interface {p2, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_d3

    .line 191
    :cond_be
    invoke-static {v2}, Lorg/eclipse/jgit/diff/DiffEntry;->breakModify(Lorg/eclipse/jgit/diff/DiffEntry;)Ljava/util/List;

    move-result-object v2

    invoke-interface {p2, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_d3

    .line 192
    :cond_c6
    iget-object v3, v2, Lorg/eclipse/jgit/diff/DiffEntry;->oldMode:Lorg/eclipse/jgit/lib/FileMode;

    iget-object v4, v2, Lorg/eclipse/jgit/diff/DiffEntry;->newMode:Lorg/eclipse/jgit/lib/FileMode;

    if-eq v3, v4, :cond_d3

    .line 193
    sget-object v3, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->MODIFY:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    iput-object v3, v2, Lorg/eclipse/jgit/diff/DiffEntry;->changeType:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    .line 194
    invoke-interface {p2, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_d3
    :goto_d3
    if-eqz p1, :cond_32

    .line 197
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->isSubtree()Z

    move-result v2

    if-eqz v2, :cond_32

    .line 198
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->enterSubtree()V

    goto/16 :goto_32

    .line 141
    :cond_e0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 142
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p1

    iget-object p1, p1, Lorg/eclipse/jgit/internal/JGitText;->treeWalkMustHaveExactlyTwoTrees:Ljava/lang/String;

    .line 141
    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public getChangeType()Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;
    .registers 2

    .line 424
    iget-object v0, p0, Lorg/eclipse/jgit/diff/DiffEntry;->changeType:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    return-object v0
.end method

.method public getDiffAttribute()Lorg/eclipse/jgit/attributes/Attribute;
    .registers 2

    .line 386
    iget-object v0, p0, Lorg/eclipse/jgit/diff/DiffEntry;->diffAttribute:Lorg/eclipse/jgit/attributes/Attribute;

    return-object v0
.end method

.method public getId(Lorg/eclipse/jgit/diff/DiffEntry$Side;)Lorg/eclipse/jgit/lib/AbbreviatedObjectId;
    .registers 3

    .line 506
    sget-object v0, Lorg/eclipse/jgit/diff/DiffEntry$Side;->OLD:Lorg/eclipse/jgit/diff/DiffEntry$Side;

    if-ne p1, v0, :cond_9

    invoke-virtual {p0}, Lorg/eclipse/jgit/diff/DiffEntry;->getOldId()Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object p1

    goto :goto_d

    :cond_9
    invoke-virtual {p0}, Lorg/eclipse/jgit/diff/DiffEntry;->getNewId()Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object p1

    :goto_d
    return-object p1
.end method

.method public getMode(Lorg/eclipse/jgit/diff/DiffEntry$Side;)Lorg/eclipse/jgit/lib/FileMode;
    .registers 3

    .line 415
    sget-object v0, Lorg/eclipse/jgit/diff/DiffEntry$Side;->OLD:Lorg/eclipse/jgit/diff/DiffEntry$Side;

    if-ne p1, v0, :cond_9

    invoke-virtual {p0}, Lorg/eclipse/jgit/diff/DiffEntry;->getOldMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object p1

    goto :goto_d

    :cond_9
    invoke-virtual {p0}, Lorg/eclipse/jgit/diff/DiffEntry;->getNewMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object p1

    :goto_d
    return-object p1
.end method

.method public getNewId()Lorg/eclipse/jgit/lib/AbbreviatedObjectId;
    .registers 2

    .line 454
    iget-object v0, p0, Lorg/eclipse/jgit/diff/DiffEntry;->newId:Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    return-object v0
.end method

.method public getNewMode()Lorg/eclipse/jgit/lib/FileMode;
    .registers 2

    .line 404
    iget-object v0, p0, Lorg/eclipse/jgit/diff/DiffEntry;->newMode:Lorg/eclipse/jgit/lib/FileMode;

    return-object v0
.end method

.method public getNewPath()Ljava/lang/String;
    .registers 2

    .line 367
    iget-object v0, p0, Lorg/eclipse/jgit/diff/DiffEntry;->newPath:Ljava/lang/String;

    return-object v0
.end method

.method public getOldId()Lorg/eclipse/jgit/lib/AbbreviatedObjectId;
    .registers 2

    .line 445
    iget-object v0, p0, Lorg/eclipse/jgit/diff/DiffEntry;->oldId:Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    return-object v0
.end method

.method public getOldMode()Lorg/eclipse/jgit/lib/FileMode;
    .registers 2

    .line 395
    iget-object v0, p0, Lorg/eclipse/jgit/diff/DiffEntry;->oldMode:Lorg/eclipse/jgit/lib/FileMode;

    return-object v0
.end method

.method public getOldPath()Ljava/lang/String;
    .registers 2

    .line 348
    iget-object v0, p0, Lorg/eclipse/jgit/diff/DiffEntry;->oldPath:Ljava/lang/String;

    return-object v0
.end method

.method public getPath(Lorg/eclipse/jgit/diff/DiffEntry$Side;)Ljava/lang/String;
    .registers 3

    .line 378
    sget-object v0, Lorg/eclipse/jgit/diff/DiffEntry$Side;->OLD:Lorg/eclipse/jgit/diff/DiffEntry$Side;

    if-ne p1, v0, :cond_9

    invoke-virtual {p0}, Lorg/eclipse/jgit/diff/DiffEntry;->getOldPath()Ljava/lang/String;

    move-result-object p1

    goto :goto_d

    :cond_9
    invoke-virtual {p0}, Lorg/eclipse/jgit/diff/DiffEntry;->getNewPath()Ljava/lang/String;

    move-result-object p1

    :goto_d
    return-object p1
.end method

.method public getScore()I
    .registers 2

    .line 436
    iget v0, p0, Lorg/eclipse/jgit/diff/DiffEntry;->score:I

    return v0
.end method

.method public getTreeFilterMarks()I
    .registers 2

    .line 495
    iget v0, p0, Lorg/eclipse/jgit/diff/DiffEntry;->treeFilterMarks:I

    return v0
.end method

.method public isMarked(I)Z
    .registers 6

    .line 483
    iget v0, p0, Lorg/eclipse/jgit/diff/DiffEntry;->treeFilterMarks:I

    int-to-long v0, v0

    const-wide/16 v2, 0x1

    shl-long/2addr v2, p1

    and-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-eqz p1, :cond_f

    const/4 p1, 0x1

    return p1

    :cond_f
    const/4 p1, 0x0

    return p1
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    .line 513
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DiffEntry["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 515
    iget-object v1, p0, Lorg/eclipse/jgit/diff/DiffEntry;->changeType:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " "

    .line 516
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 517
    invoke-static {}, Lorg/eclipse/jgit/diff/DiffEntry;->$SWITCH_TABLE$org$eclipse$jgit$diff$DiffEntry$ChangeType()[I

    move-result-object v1

    iget-object v2, p0, Lorg/eclipse/jgit/diff/DiffEntry;->changeType:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    invoke-virtual {v2}, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const/4 v2, 0x1

    if-eq v1, v2, :cond_75

    const/4 v2, 0x2

    if-eq v1, v2, :cond_6f

    const/4 v2, 0x3

    if-eq v1, v2, :cond_69

    const/4 v2, 0x4

    const-string v3, "->"

    if-eq v1, v2, :cond_4c

    const/4 v2, 0x5

    if-eq v1, v2, :cond_2f

    goto :goto_7a

    .line 522
    :cond_2f
    new-instance v1, Ljava/lang/StringBuilder;

    iget-object v2, p0, Lorg/eclipse/jgit/diff/DiffEntry;->oldPath:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/eclipse/jgit/diff/DiffEntry;->newPath:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_7a

    .line 531
    :cond_4c
    new-instance v1, Ljava/lang/StringBuilder;

    iget-object v2, p0, Lorg/eclipse/jgit/diff/DiffEntry;->oldPath:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/eclipse/jgit/diff/DiffEntry;->newPath:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_7a

    .line 525
    :cond_69
    iget-object v1, p0, Lorg/eclipse/jgit/diff/DiffEntry;->oldPath:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_7a

    .line 528
    :cond_6f
    iget-object v1, p0, Lorg/eclipse/jgit/diff/DiffEntry;->oldPath:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_7a

    .line 519
    :cond_75
    iget-object v1, p0, Lorg/eclipse/jgit/diff/DiffEntry;->newPath:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_7a
    const-string v1, "]"

    .line 534
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 535
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.diff.DiffEntry.ChangeType (org.eclipse.jgit.diff.DiffEntry$ChangeType)
.class public final enum Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;
.super Ljava/lang/Enum;
.source "DiffEntry.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/diff/DiffEntry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ChangeType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum ADD:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

.field public static final enum COPY:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

.field public static final enum DELETE:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

.field public static final enum MODIFY:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

.field public static final enum RENAME:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;


# direct methods
.method static constructor <clinit>()V
    .registers 11

    .line 43
    new-instance v0, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    const-string v1, "ADD"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;-><init>(Ljava/lang/String;I)V

    .line 44
    sput-object v0, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->ADD:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    .line 46
    new-instance v1, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    const-string v3, "MODIFY"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;-><init>(Ljava/lang/String;I)V

    .line 47
    sput-object v1, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->MODIFY:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    .line 49
    new-instance v3, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    const-string v5, "DELETE"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;-><init>(Ljava/lang/String;I)V

    .line 50
    sput-object v3, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->DELETE:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    .line 52
    new-instance v5, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    const-string v7, "RENAME"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;-><init>(Ljava/lang/String;I)V

    .line 53
    sput-object v5, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->RENAME:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    .line 55
    new-instance v7, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    const-string v9, "COPY"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;-><init>(Ljava/lang/String;I)V

    .line 56
    sput-object v7, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->COPY:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    const/4 v9, 0x5

    new-array v9, v9, [Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    aput-object v0, v9, v2

    aput-object v1, v9, v4

    aput-object v3, v9, v6

    aput-object v5, v9, v8

    aput-object v7, v9, v10

    .line 42
    sput-object v9, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->ENUM$VALUES:[Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 42
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->ENUM$VALUES:[Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method

###### Class org.eclipse.jgit.diff.DiffEntry.Side (org.eclipse.jgit.diff.DiffEntry$Side)
.class public final enum Lorg/eclipse/jgit/diff/DiffEntry$Side;
.super Ljava/lang/Enum;
.source "DiffEntry.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/diff/DiffEntry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Side"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/diff/DiffEntry$Side;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/diff/DiffEntry$Side;

.field public static final enum NEW:Lorg/eclipse/jgit/diff/DiffEntry$Side;

.field public static final enum OLD:Lorg/eclipse/jgit/diff/DiffEntry$Side;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 61
    new-instance v0, Lorg/eclipse/jgit/diff/DiffEntry$Side;

    const-string v1, "OLD"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/diff/DiffEntry$Side;-><init>(Ljava/lang/String;I)V

    .line 62
    sput-object v0, Lorg/eclipse/jgit/diff/DiffEntry$Side;->OLD:Lorg/eclipse/jgit/diff/DiffEntry$Side;

    .line 64
    new-instance v1, Lorg/eclipse/jgit/diff/DiffEntry$Side;

    const-string v3, "NEW"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/diff/DiffEntry$Side;-><init>(Ljava/lang/String;I)V

    .line 65
    sput-object v1, Lorg/eclipse/jgit/diff/DiffEntry$Side;->NEW:Lorg/eclipse/jgit/diff/DiffEntry$Side;

    const/4 v3, 0x2

    new-array v3, v3, [Lorg/eclipse/jgit/diff/DiffEntry$Side;

    aput-object v0, v3, v2

    aput-object v1, v3, v4

    .line 60
    sput-object v3, Lorg/eclipse/jgit/diff/DiffEntry$Side;->ENUM$VALUES:[Lorg/eclipse/jgit/diff/DiffEntry$Side;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 60
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/diff/DiffEntry$Side;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/diff/DiffEntry$Side;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/diff/DiffEntry$Side;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/diff/DiffEntry$Side;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/diff/DiffEntry$Side;->ENUM$VALUES:[Lorg/eclipse/jgit/diff/DiffEntry$Side;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/diff/DiffEntry$Side;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
