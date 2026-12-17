###### Class org.eclipse.jgit.transport.FilterSpec (org.eclipse.jgit.transport.FilterSpec)
.class public final Lorg/eclipse/jgit/transport/FilterSpec;
.super Ljava/lang/Object;
.source "FilterSpec.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/transport/FilterSpec$ObjectTypes;
    }
.end annotation


# static fields
.field public static final NO_FILTER:Lorg/eclipse/jgit/transport/FilterSpec;


# instance fields
.field private final blobLimit:J

.field private final treeDepthLimit:J

.field private final types:Lorg/eclipse/jgit/transport/FilterSpec$ObjectTypes;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 181
    new-instance v6, Lorg/eclipse/jgit/transport/FilterSpec;

    sget-object v1, Lorg/eclipse/jgit/transport/FilterSpec$ObjectTypes;->ALL:Lorg/eclipse/jgit/transport/FilterSpec$ObjectTypes;

    const-wide/16 v2, -0x1

    const-wide/16 v4, -0x1

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lorg/eclipse/jgit/transport/FilterSpec;-><init>(Lorg/eclipse/jgit/transport/FilterSpec$ObjectTypes;JJ)V

    sput-object v6, Lorg/eclipse/jgit/transport/FilterSpec;->NO_FILTER:Lorg/eclipse/jgit/transport/FilterSpec;

    return-void
.end method

.method private constructor <init>(Lorg/eclipse/jgit/transport/FilterSpec$ObjectTypes;JJ)V
    .registers 6

    .line 82
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 83
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/transport/FilterSpec$ObjectTypes;

    iput-object p1, p0, Lorg/eclipse/jgit/transport/FilterSpec;->types:Lorg/eclipse/jgit/transport/FilterSpec$ObjectTypes;

    .line 84
    iput-wide p2, p0, Lorg/eclipse/jgit/transport/FilterSpec;->blobLimit:J

    .line 85
    iput-wide p4, p0, Lorg/eclipse/jgit/transport/FilterSpec;->treeDepthLimit:J

    return-void
.end method

.method public static fromFilterLine(Ljava/lang/String;)Lorg/eclipse/jgit/transport/FilterSpec;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/PackProtocolException;
        }
    .end annotation

    const-string v0, "blob:none"

    .line 107
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    const/4 p0, 0x3

    new-array p0, p0, [I

    .line 108
    fill-array-data p0, :array_66

    .line 109
    invoke-static {p0}, Lorg/eclipse/jgit/transport/FilterSpec$ObjectTypes;->allow([I)Lorg/eclipse/jgit/transport/FilterSpec$ObjectTypes;

    move-result-object p0

    .line 108
    invoke-static {p0}, Lorg/eclipse/jgit/transport/FilterSpec;->withObjectTypes(Lorg/eclipse/jgit/transport/FilterSpec$ObjectTypes;)Lorg/eclipse/jgit/transport/FilterSpec;

    move-result-object p0

    return-object p0

    :cond_17
    const-string v0, "blob:limit="

    .line 110
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const-wide/16 v1, 0x0

    const-wide/16 v3, -0x1

    if-eqz v0, :cond_36

    const/16 v0, 0xb

    .line 114
    :try_start_25
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v3
    :try_end_2d
    .catch Ljava/lang/NumberFormatException; {:try_start_25 .. :try_end_2d} :catch_2d

    :catch_2d
    cmp-long v0, v3, v1

    if-ltz v0, :cond_50

    .line 120
    invoke-static {v3, v4}, Lorg/eclipse/jgit/transport/FilterSpec;->withBlobLimit(J)Lorg/eclipse/jgit/transport/FilterSpec;

    move-result-object p0

    return-object p0

    :cond_36
    const-string v0, "tree:"

    .line 122
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_50

    const/4 v0, 0x5

    .line 126
    :try_start_3f
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v3
    :try_end_47
    .catch Ljava/lang/NumberFormatException; {:try_start_3f .. :try_end_47} :catch_47

    :catch_47
    cmp-long v0, v3, v1

    if-ltz v0, :cond_50

    .line 132
    invoke-static {v3, v4}, Lorg/eclipse/jgit/transport/FilterSpec;->withTreeDepthLimit(J)Lorg/eclipse/jgit/transport/FilterSpec;

    move-result-object p0

    return-object p0

    .line 137
    :cond_50
    new-instance v0, Lorg/eclipse/jgit/errors/PackProtocolException;

    .line 138
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->invalidFilter:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p0, v2, v3

    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 137
    invoke-direct {v0, p0}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Ljava/lang/String;)V

    throw v0

    :array_66
    .array-data 4
        0x2
        0x1
        0x4
    .end array-data
.end method

.method static withBlobLimit(J)Lorg/eclipse/jgit/transport/FilterSpec;
    .registers 9

    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-ltz v0, :cond_12

    .line 161
    new-instance v0, Lorg/eclipse/jgit/transport/FilterSpec;

    sget-object v2, Lorg/eclipse/jgit/transport/FilterSpec$ObjectTypes;->ALL:Lorg/eclipse/jgit/transport/FilterSpec$ObjectTypes;

    const-wide/16 v5, -0x1

    move-object v1, v0

    move-wide v3, p0

    invoke-direct/range {v1 .. v6}, Lorg/eclipse/jgit/transport/FilterSpec;-><init>(Lorg/eclipse/jgit/transport/FilterSpec$ObjectTypes;JJ)V

    return-object v0

    .line 158
    :cond_12
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 159
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "blobLimit cannot be negative: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 158
    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static withObjectTypes(Lorg/eclipse/jgit/transport/FilterSpec$ObjectTypes;)Lorg/eclipse/jgit/transport/FilterSpec;
    .registers 8

    .line 148
    new-instance v6, Lorg/eclipse/jgit/transport/FilterSpec;

    const-wide/16 v2, -0x1

    const-wide/16 v4, -0x1

    move-object v0, v6

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lorg/eclipse/jgit/transport/FilterSpec;-><init>(Lorg/eclipse/jgit/transport/FilterSpec$ObjectTypes;JJ)V

    return-object v6
.end method

.method static withTreeDepthLimit(J)Lorg/eclipse/jgit/transport/FilterSpec;
    .registers 9

    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-ltz v0, :cond_12

    .line 175
    new-instance v0, Lorg/eclipse/jgit/transport/FilterSpec;

    sget-object v2, Lorg/eclipse/jgit/transport/FilterSpec$ObjectTypes;->ALL:Lorg/eclipse/jgit/transport/FilterSpec$ObjectTypes;

    const-wide/16 v3, -0x1

    move-object v1, v0

    move-wide v5, p0

    invoke-direct/range {v1 .. v6}, Lorg/eclipse/jgit/transport/FilterSpec;-><init>(Lorg/eclipse/jgit/transport/FilterSpec$ObjectTypes;JJ)V

    return-object v0

    .line 172
    :cond_12
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 173
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "treeDepthLimit cannot be negative: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 172
    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public allowsType(I)Z
    .registers 3

    .line 192
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FilterSpec;->types:Lorg/eclipse/jgit/transport/FilterSpec$ObjectTypes;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/transport/FilterSpec$ObjectTypes;->contains(I)Z

    move-result p1

    return p1
.end method

.method public filterLine()Ljava/lang/String;
    .registers 8
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 224
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/FilterSpec;->isNoOp()Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x0

    return-object v0

    .line 226
    :cond_8
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FilterSpec;->types:Lorg/eclipse/jgit/transport/FilterSpec$ObjectTypes;

    const/4 v1, 0x3

    new-array v1, v1, [I

    fill-array-data v1, :array_84

    invoke-static {v1}, Lorg/eclipse/jgit/transport/FilterSpec$ObjectTypes;->allow([I)Lorg/eclipse/jgit/transport/FilterSpec$ObjectTypes;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/transport/FilterSpec$ObjectTypes;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-wide/16 v1, -0x1

    if-eqz v0, :cond_2b

    .line 227
    iget-wide v3, p0, Lorg/eclipse/jgit/transport/FilterSpec;->blobLimit:J

    cmp-long v0, v3, v1

    if-nez v0, :cond_2b

    iget-wide v3, p0, Lorg/eclipse/jgit/transport/FilterSpec;->treeDepthLimit:J

    cmp-long v0, v3, v1

    if-nez v0, :cond_2b

    const-string v0, "filter blob:none"

    return-object v0

    .line 229
    :cond_2b
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FilterSpec;->types:Lorg/eclipse/jgit/transport/FilterSpec$ObjectTypes;

    sget-object v3, Lorg/eclipse/jgit/transport/FilterSpec$ObjectTypes;->ALL:Lorg/eclipse/jgit/transport/FilterSpec$ObjectTypes;

    invoke-virtual {v0, v3}, Lorg/eclipse/jgit/transport/FilterSpec$ObjectTypes;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-wide/16 v3, 0x0

    if-eqz v0, :cond_55

    iget-wide v5, p0, Lorg/eclipse/jgit/transport/FilterSpec;->blobLimit:J

    cmp-long v0, v5, v3

    if-ltz v0, :cond_55

    iget-wide v5, p0, Lorg/eclipse/jgit/transport/FilterSpec;->treeDepthLimit:J

    cmp-long v0, v5, v1

    if-nez v0, :cond_55

    .line 230
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "filter blob:limit="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lorg/eclipse/jgit/transport/FilterSpec;->blobLimit:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 231
    :cond_55
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FilterSpec;->types:Lorg/eclipse/jgit/transport/FilterSpec$ObjectTypes;

    sget-object v5, Lorg/eclipse/jgit/transport/FilterSpec$ObjectTypes;->ALL:Lorg/eclipse/jgit/transport/FilterSpec$ObjectTypes;

    invoke-virtual {v0, v5}, Lorg/eclipse/jgit/transport/FilterSpec$ObjectTypes;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7d

    iget-wide v5, p0, Lorg/eclipse/jgit/transport/FilterSpec;->blobLimit:J

    cmp-long v0, v5, v1

    if-nez v0, :cond_7d

    iget-wide v0, p0, Lorg/eclipse/jgit/transport/FilterSpec;->treeDepthLimit:J

    cmp-long v0, v0, v3

    if-ltz v0, :cond_7d

    .line 232
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "filter tree:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lorg/eclipse/jgit/transport/FilterSpec;->treeDepthLimit:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 234
    :cond_7d
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0

    nop

    :array_84
    .array-data 4
        0x2
        0x1
        0x4
    .end array-data
.end method

.method public getBlobLimit()J
    .registers 3

    .line 200
    iget-wide v0, p0, Lorg/eclipse/jgit/transport/FilterSpec;->blobLimit:J

    return-wide v0
.end method

.method public getTreeDepthLimit()J
    .registers 3

    .line 209
    iget-wide v0, p0, Lorg/eclipse/jgit/transport/FilterSpec;->treeDepthLimit:J

    return-wide v0
.end method

.method public isNoOp()Z
    .registers 5

    .line 216
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FilterSpec;->types:Lorg/eclipse/jgit/transport/FilterSpec$ObjectTypes;

    sget-object v1, Lorg/eclipse/jgit/transport/FilterSpec$ObjectTypes;->ALL:Lorg/eclipse/jgit/transport/FilterSpec$ObjectTypes;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/transport/FilterSpec$ObjectTypes;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    iget-wide v0, p0, Lorg/eclipse/jgit/transport/FilterSpec;->blobLimit:J

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-nez v0, :cond_1a

    iget-wide v0, p0, Lorg/eclipse/jgit/transport/FilterSpec;->treeDepthLimit:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_1a

    const/4 v0, 0x1

    return v0

    :cond_1a
    const/4 v0, 0x0

    return v0
.end method

###### Class org.eclipse.jgit.transport.FilterSpec.ObjectTypes (org.eclipse.jgit.transport.FilterSpec$ObjectTypes)
.class Lorg/eclipse/jgit/transport/FilterSpec$ObjectTypes;
.super Ljava/lang/Object;
.source "FilterSpec.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/FilterSpec;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ObjectTypes"
.end annotation


# static fields
.field static ALL:Lorg/eclipse/jgit/transport/FilterSpec$ObjectTypes;


# instance fields
.field private final val:Ljava/math/BigInteger;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x4

    new-array v0, v0, [I

    .line 38
    fill-array-data v0, :array_e

    invoke-static {v0}, Lorg/eclipse/jgit/transport/FilterSpec$ObjectTypes;->allow([I)Lorg/eclipse/jgit/transport/FilterSpec$ObjectTypes;

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/transport/FilterSpec$ObjectTypes;->ALL:Lorg/eclipse/jgit/transport/FilterSpec$ObjectTypes;

    return-void

    nop

    :array_e
    .array-data 4
        0x3
        0x2
        0x1
        0x4
    .end array-data
.end method

.method private constructor <init>(Ljava/math/BigInteger;)V
    .registers 2

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/math/BigInteger;

    iput-object p1, p0, Lorg/eclipse/jgit/transport/FilterSpec$ObjectTypes;->val:Ljava/math/BigInteger;

    return-void
.end method

.method static varargs allow([I)Lorg/eclipse/jgit/transport/FilterSpec$ObjectTypes;
    .registers 5

    .line 47
    sget-object v0, Ljava/math/BigInteger;->ZERO:Ljava/math/BigInteger;

    .line 48
    array-length v1, p0

    const/4 v2, 0x0

    :goto_4
    if-lt v2, v1, :cond_c

    .line 51
    new-instance p0, Lorg/eclipse/jgit/transport/FilterSpec$ObjectTypes;

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/transport/FilterSpec$ObjectTypes;-><init>(Ljava/math/BigInteger;)V

    return-object p0

    .line 48
    :cond_c
    aget v3, p0, v2

    .line 49
    invoke-virtual {v0, v3}, Ljava/math/BigInteger;->setBit(I)Ljava/math/BigInteger;

    move-result-object v0

    add-int/lit8 v2, v2, 0x1

    goto :goto_4
.end method


# virtual methods
.method contains(I)Z
    .registers 3

    .line 55
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FilterSpec$ObjectTypes;->val:Ljava/math/BigInteger;

    invoke-virtual {v0, p1}, Ljava/math/BigInteger;->testBit(I)Z

    move-result p1

    return p1
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 3

    .line 61
    instance-of v0, p1, Lorg/eclipse/jgit/transport/FilterSpec$ObjectTypes;

    if-nez v0, :cond_6

    const/4 p1, 0x0

    return p1

    .line 65
    :cond_6
    check-cast p1, Lorg/eclipse/jgit/transport/FilterSpec$ObjectTypes;

    .line 66
    iget-object p1, p1, Lorg/eclipse/jgit/transport/FilterSpec$ObjectTypes;->val:Ljava/math/BigInteger;

    iget-object v0, p0, Lorg/eclipse/jgit/transport/FilterSpec$ObjectTypes;->val:Ljava/math/BigInteger;

    invoke-virtual {p1, v0}, Ljava/math/BigInteger;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public hashCode()I
    .registers 2

    .line 72
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FilterSpec$ObjectTypes;->val:Ljava/math/BigInteger;

    invoke-virtual {v0}, Ljava/math/BigInteger;->hashCode()I

    move-result v0

    return v0
.end method
