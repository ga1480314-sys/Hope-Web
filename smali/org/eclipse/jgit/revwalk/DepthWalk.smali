###### Class org.eclipse.jgit.revwalk.DepthWalk (org.eclipse.jgit.revwalk.DepthWalk)
.class public interface abstract Lorg/eclipse/jgit/revwalk/DepthWalk;
.super Ljava/lang/Object;
.source "DepthWalk.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/revwalk/DepthWalk$Commit;,
        Lorg/eclipse/jgit/revwalk/DepthWalk$ObjectWalk;,
        Lorg/eclipse/jgit/revwalk/DepthWalk$RevWalk;
    }
.end annotation


# virtual methods
.method public abstract getDeepenNotFlag()Lorg/eclipse/jgit/revwalk/RevFlag;
.end method

.method public getDeepenNots()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation

    .line 51
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getDeepenSince()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public abstract getDepth()I
.end method

.method public abstract getReinterestingFlag()Lorg/eclipse/jgit/revwalk/RevFlag;
.end method

.method public abstract getUnshallowFlag()Lorg/eclipse/jgit/revwalk/RevFlag;
.end method

###### Class org.eclipse.jgit.revwalk.DepthWalk.Commit (org.eclipse.jgit.revwalk.DepthWalk$Commit)
.class public Lorg/eclipse/jgit/revwalk/DepthWalk$Commit;
.super Lorg/eclipse/jgit/revwalk/RevCommit;
.source "DepthWalk.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/revwalk/DepthWalk;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Commit"
.end annotation


# instance fields
.field depth:I

.field isBoundary:Z

.field makesChildBoundary:Z


# direct methods
.method protected constructor <init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 2

    .line 109
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/revwalk/RevCommit;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    const/4 p1, -0x1

    .line 110
    iput p1, p0, Lorg/eclipse/jgit/revwalk/DepthWalk$Commit;->depth:I

    return-void
.end method


# virtual methods
.method public getDepth()I
    .registers 2

    .line 90
    iget v0, p0, Lorg/eclipse/jgit/revwalk/DepthWalk$Commit;->depth:I

    return v0
.end method

.method public isBoundary()Z
    .registers 2

    .line 99
    iget-boolean v0, p0, Lorg/eclipse/jgit/revwalk/DepthWalk$Commit;->isBoundary:Z

    return v0
.end method

###### Class org.eclipse.jgit.revwalk.DepthWalk.ObjectWalk (org.eclipse.jgit.revwalk.DepthWalk$ObjectWalk)
.class public Lorg/eclipse/jgit/revwalk/DepthWalk$ObjectWalk;
.super Lorg/eclipse/jgit/revwalk/ObjectWalk;
.source "DepthWalk.java"

# interfaces
.implements Lorg/eclipse/jgit/revwalk/DepthWalk;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/revwalk/DepthWalk;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ObjectWalk"
.end annotation


# instance fields
.field private final DEEPEN_NOT:Lorg/eclipse/jgit/revwalk/RevFlag;

.field private final REINTERESTING:Lorg/eclipse/jgit/revwalk/RevFlag;

.field private final UNSHALLOW:Lorg/eclipse/jgit/revwalk/RevFlag;

.field private deepenNots:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation
.end field

.field private deepenSince:I

.field private final depth:I


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/lib/ObjectReader;I)V
    .registers 3

    .line 277
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/revwalk/ObjectWalk;-><init>(Lorg/eclipse/jgit/lib/ObjectReader;)V

    .line 279
    iput p2, p0, Lorg/eclipse/jgit/revwalk/DepthWalk$ObjectWalk;->depth:I

    .line 280
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/DepthWalk$ObjectWalk;->deepenNots:Ljava/util/List;

    const-string p1, "UNSHALLOW"

    .line 281
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/revwalk/DepthWalk$ObjectWalk;->newFlag(Ljava/lang/String;)Lorg/eclipse/jgit/revwalk/RevFlag;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/DepthWalk$ObjectWalk;->UNSHALLOW:Lorg/eclipse/jgit/revwalk/RevFlag;

    const-string p1, "REINTERESTING"

    .line 282
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/revwalk/DepthWalk$ObjectWalk;->newFlag(Ljava/lang/String;)Lorg/eclipse/jgit/revwalk/RevFlag;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/DepthWalk$ObjectWalk;->REINTERESTING:Lorg/eclipse/jgit/revwalk/RevFlag;

    const-string p1, "DEEPEN_NOT"

    .line 283
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/revwalk/DepthWalk$ObjectWalk;->newFlag(Ljava/lang/String;)Lorg/eclipse/jgit/revwalk/RevFlag;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/DepthWalk$ObjectWalk;->DEEPEN_NOT:Lorg/eclipse/jgit/revwalk/RevFlag;

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;I)V
    .registers 3

    .line 263
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/revwalk/ObjectWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    .line 265
    iput p2, p0, Lorg/eclipse/jgit/revwalk/DepthWalk$ObjectWalk;->depth:I

    .line 266
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/DepthWalk$ObjectWalk;->deepenNots:Ljava/util/List;

    const-string p1, "UNSHALLOW"

    .line 267
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/revwalk/DepthWalk$ObjectWalk;->newFlag(Ljava/lang/String;)Lorg/eclipse/jgit/revwalk/RevFlag;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/DepthWalk$ObjectWalk;->UNSHALLOW:Lorg/eclipse/jgit/revwalk/RevFlag;

    const-string p1, "REINTERESTING"

    .line 268
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/revwalk/DepthWalk$ObjectWalk;->newFlag(Ljava/lang/String;)Lorg/eclipse/jgit/revwalk/RevFlag;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/DepthWalk$ObjectWalk;->REINTERESTING:Lorg/eclipse/jgit/revwalk/RevFlag;

    const-string p1, "DEEPEN_NOT"

    .line 269
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/revwalk/DepthWalk$ObjectWalk;->newFlag(Ljava/lang/String;)Lorg/eclipse/jgit/revwalk/RevFlag;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/DepthWalk$ObjectWalk;->DEEPEN_NOT:Lorg/eclipse/jgit/revwalk/RevFlag;

    return-void
.end method

.method static synthetic access$0(Lorg/eclipse/jgit/revwalk/DepthWalk$ObjectWalk;I)V
    .registers 2

    .line 248
    iput p1, p0, Lorg/eclipse/jgit/revwalk/DepthWalk$ObjectWalk;->deepenSince:I

    return-void
.end method

.method static synthetic access$1(Lorg/eclipse/jgit/revwalk/DepthWalk$ObjectWalk;Ljava/util/List;)V
    .registers 2

    .line 250
    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/DepthWalk$ObjectWalk;->deepenNots:Ljava/util/List;

    return-void
.end method


# virtual methods
.method protected createCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 3

    .line 328
    new-instance v0, Lorg/eclipse/jgit/revwalk/DepthWalk$Commit;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/revwalk/DepthWalk$Commit;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    return-object v0
.end method

.method public getDeepenNotFlag()Lorg/eclipse/jgit/revwalk/RevFlag;
    .registers 2

    .line 358
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/DepthWalk$ObjectWalk;->DEEPEN_NOT:Lorg/eclipse/jgit/revwalk/RevFlag;

    return-object v0
.end method

.method public getDeepenNots()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation

    .line 343
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/DepthWalk$ObjectWalk;->deepenNots:Ljava/util/List;

    return-object v0
.end method

.method public getDeepenSince()I
    .registers 2

    .line 338
    iget v0, p0, Lorg/eclipse/jgit/revwalk/DepthWalk$ObjectWalk;->deepenSince:I

    return v0
.end method

.method public getDepth()I
    .registers 2

    .line 333
    iget v0, p0, Lorg/eclipse/jgit/revwalk/DepthWalk$ObjectWalk;->depth:I

    return v0
.end method

.method public getReinterestingFlag()Lorg/eclipse/jgit/revwalk/RevFlag;
    .registers 2

    .line 353
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/DepthWalk$ObjectWalk;->REINTERESTING:Lorg/eclipse/jgit/revwalk/RevFlag;

    return-object v0
.end method

.method public getUnshallowFlag()Lorg/eclipse/jgit/revwalk/RevFlag;
    .registers 2

    .line 348
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/DepthWalk$ObjectWalk;->UNSHALLOW:Lorg/eclipse/jgit/revwalk/RevFlag;

    return-object v0
.end method

.method public markRoot(Lorg/eclipse/jgit/revwalk/RevObject;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    move-object v0, p1

    .line 298
    :goto_1
    instance-of v1, v0, Lorg/eclipse/jgit/revwalk/RevTag;

    if-nez v1, :cond_12

    .line 302
    instance-of v1, v0, Lorg/eclipse/jgit/revwalk/DepthWalk$Commit;

    if-eqz v1, :cond_e

    .line 303
    check-cast v0, Lorg/eclipse/jgit/revwalk/DepthWalk$Commit;

    const/4 v1, 0x0

    iput v1, v0, Lorg/eclipse/jgit/revwalk/DepthWalk$Commit;->depth:I

    .line 304
    :cond_e
    invoke-super {p0, p1}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->markStart(Lorg/eclipse/jgit/revwalk/RevObject;)V

    return-void

    .line 299
    :cond_12
    check-cast v0, Lorg/eclipse/jgit/revwalk/RevTag;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevTag;->getObject()Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v0

    .line 300
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/revwalk/DepthWalk$ObjectWalk;->parseHeaders(Lorg/eclipse/jgit/revwalk/RevObject;)V

    goto :goto_1
.end method

.method public markUnshallow(Lorg/eclipse/jgit/revwalk/RevObject;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 321
    instance-of v0, p1, Lorg/eclipse/jgit/revwalk/RevCommit;

    if-eqz v0, :cond_9

    .line 322
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/DepthWalk$ObjectWalk;->UNSHALLOW:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/revwalk/RevObject;->add(Lorg/eclipse/jgit/revwalk/RevFlag;)V

    .line 323
    :cond_9
    invoke-super {p0, p1}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->markStart(Lorg/eclipse/jgit/revwalk/RevObject;)V

    return-void
.end method

###### Class org.eclipse.jgit.revwalk.DepthWalk.RevWalk (org.eclipse.jgit.revwalk.DepthWalk$RevWalk)
.class public Lorg/eclipse/jgit/revwalk/DepthWalk$RevWalk;
.super Lorg/eclipse/jgit/revwalk/RevWalk;
.source "DepthWalk.java"

# interfaces
.implements Lorg/eclipse/jgit/revwalk/DepthWalk;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/revwalk/DepthWalk;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "RevWalk"
.end annotation


# instance fields
.field private final DEEPEN_NOT:Lorg/eclipse/jgit/revwalk/RevFlag;

.field private final REINTERESTING:Lorg/eclipse/jgit/revwalk/RevFlag;

.field private final UNSHALLOW:Lorg/eclipse/jgit/revwalk/RevFlag;

.field private deepenNots:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation
.end field

.field private deepenSince:I

.field private final depth:I


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/lib/ObjectReader;I)V
    .registers 3

    .line 147
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/ObjectReader;)V

    .line 149
    iput p2, p0, Lorg/eclipse/jgit/revwalk/DepthWalk$RevWalk;->depth:I

    .line 150
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/DepthWalk$RevWalk;->deepenNots:Ljava/util/List;

    const-string p1, "UNSHALLOW"

    .line 151
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/revwalk/DepthWalk$RevWalk;->newFlag(Ljava/lang/String;)Lorg/eclipse/jgit/revwalk/RevFlag;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/DepthWalk$RevWalk;->UNSHALLOW:Lorg/eclipse/jgit/revwalk/RevFlag;

    const-string p1, "REINTERESTING"

    .line 152
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/revwalk/DepthWalk$RevWalk;->newFlag(Ljava/lang/String;)Lorg/eclipse/jgit/revwalk/RevFlag;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/DepthWalk$RevWalk;->REINTERESTING:Lorg/eclipse/jgit/revwalk/RevFlag;

    const-string p1, "DEEPEN_NOT"

    .line 153
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/revwalk/DepthWalk$RevWalk;->newFlag(Ljava/lang/String;)Lorg/eclipse/jgit/revwalk/RevFlag;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/DepthWalk$RevWalk;->DEEPEN_NOT:Lorg/eclipse/jgit/revwalk/RevFlag;

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;I)V
    .registers 3

    .line 133
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    .line 135
    iput p2, p0, Lorg/eclipse/jgit/revwalk/DepthWalk$RevWalk;->depth:I

    .line 136
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/DepthWalk$RevWalk;->deepenNots:Ljava/util/List;

    const-string p1, "UNSHALLOW"

    .line 137
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/revwalk/DepthWalk$RevWalk;->newFlag(Ljava/lang/String;)Lorg/eclipse/jgit/revwalk/RevFlag;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/DepthWalk$RevWalk;->UNSHALLOW:Lorg/eclipse/jgit/revwalk/RevFlag;

    const-string p1, "REINTERESTING"

    .line 138
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/revwalk/DepthWalk$RevWalk;->newFlag(Ljava/lang/String;)Lorg/eclipse/jgit/revwalk/RevFlag;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/DepthWalk$RevWalk;->REINTERESTING:Lorg/eclipse/jgit/revwalk/RevFlag;

    const-string p1, "DEEPEN_NOT"

    .line 139
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/revwalk/DepthWalk$RevWalk;->newFlag(Ljava/lang/String;)Lorg/eclipse/jgit/revwalk/RevFlag;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/DepthWalk$RevWalk;->DEEPEN_NOT:Lorg/eclipse/jgit/revwalk/RevFlag;

    return-void
.end method


# virtual methods
.method protected createCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 3

    .line 174
    new-instance v0, Lorg/eclipse/jgit/revwalk/DepthWalk$Commit;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/revwalk/DepthWalk$Commit;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    return-object v0
.end method

.method public getDeepenNotFlag()Lorg/eclipse/jgit/revwalk/RevFlag;
    .registers 2

    .line 227
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/DepthWalk$RevWalk;->DEEPEN_NOT:Lorg/eclipse/jgit/revwalk/RevFlag;

    return-object v0
.end method

.method public getDeepenNots()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation

    .line 200
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/DepthWalk$RevWalk;->deepenNots:Ljava/util/List;

    return-object v0
.end method

.method public getDeepenSince()I
    .registers 2

    .line 184
    iget v0, p0, Lorg/eclipse/jgit/revwalk/DepthWalk$RevWalk;->deepenSince:I

    return v0
.end method

.method public getDepth()I
    .registers 2

    .line 179
    iget v0, p0, Lorg/eclipse/jgit/revwalk/DepthWalk$RevWalk;->depth:I

    return v0
.end method

.method public getReinterestingFlag()Lorg/eclipse/jgit/revwalk/RevFlag;
    .registers 2

    .line 222
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/DepthWalk$RevWalk;->REINTERESTING:Lorg/eclipse/jgit/revwalk/RevFlag;

    return-object v0
.end method

.method public getUnshallowFlag()Lorg/eclipse/jgit/revwalk/RevFlag;
    .registers 2

    .line 217
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/DepthWalk$RevWalk;->UNSHALLOW:Lorg/eclipse/jgit/revwalk/RevFlag;

    return-object v0
.end method

.method public markRoot(Lorg/eclipse/jgit/revwalk/RevCommit;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 167
    instance-of v0, p1, Lorg/eclipse/jgit/revwalk/DepthWalk$Commit;

    if-eqz v0, :cond_a

    .line 168
    move-object v0, p1

    check-cast v0, Lorg/eclipse/jgit/revwalk/DepthWalk$Commit;

    const/4 v1, 0x0

    iput v1, v0, Lorg/eclipse/jgit/revwalk/DepthWalk$Commit;->depth:I

    .line 169
    :cond_a
    invoke-super {p0, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->markStart(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    return-void
.end method

.method public setDeepenNots(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;)V"
        }
    .end annotation

    .line 212
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/DepthWalk$RevWalk;->deepenNots:Ljava/util/List;

    return-void
.end method

.method public setDeepenSince(I)V
    .registers 2

    .line 195
    iput p1, p0, Lorg/eclipse/jgit/revwalk/DepthWalk$RevWalk;->deepenSince:I

    return-void
.end method

.method public toObjectWalkWithSameObjects()Lorg/eclipse/jgit/revwalk/DepthWalk$ObjectWalk;
    .registers 4

    .line 235
    new-instance v0, Lorg/eclipse/jgit/revwalk/DepthWalk$ObjectWalk;

    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/DepthWalk$RevWalk;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    iget v2, p0, Lorg/eclipse/jgit/revwalk/DepthWalk$RevWalk;->depth:I

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/revwalk/DepthWalk$ObjectWalk;-><init>(Lorg/eclipse/jgit/lib/ObjectReader;I)V

    .line 236
    iget v1, p0, Lorg/eclipse/jgit/revwalk/DepthWalk$RevWalk;->deepenSince:I

    invoke-static {v0, v1}, Lorg/eclipse/jgit/revwalk/DepthWalk$ObjectWalk;->access$0(Lorg/eclipse/jgit/revwalk/DepthWalk$ObjectWalk;I)V

    .line 237
    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/DepthWalk$RevWalk;->deepenNots:Ljava/util/List;

    invoke-static {v0, v1}, Lorg/eclipse/jgit/revwalk/DepthWalk$ObjectWalk;->access$1(Lorg/eclipse/jgit/revwalk/DepthWalk$ObjectWalk;Ljava/util/List;)V

    .line 238
    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/DepthWalk$RevWalk;->objects:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    iput-object v1, v0, Lorg/eclipse/jgit/revwalk/DepthWalk$ObjectWalk;->objects:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    .line 239
    iget v1, p0, Lorg/eclipse/jgit/revwalk/DepthWalk$RevWalk;->freeFlags:I

    iput v1, v0, Lorg/eclipse/jgit/revwalk/DepthWalk$ObjectWalk;->freeFlags:I

    return-object v0
.end method

.method public bridge synthetic toObjectWalkWithSameObjects()Lorg/eclipse/jgit/revwalk/ObjectWalk;
    .registers 2

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/DepthWalk$RevWalk;->toObjectWalkWithSameObjects()Lorg/eclipse/jgit/revwalk/DepthWalk$ObjectWalk;

    move-result-object v0

    return-object v0
.end method
