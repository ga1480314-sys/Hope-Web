###### Class org.eclipse.jgit.diff.Edit (org.eclipse.jgit.diff.Edit)
.class public Lorg/eclipse/jgit/diff/Edit;
.super Ljava/lang/Object;
.source "Edit.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/diff/Edit$Type;
    }
.end annotation


# instance fields
.field beginA:I

.field beginB:I

.field endA:I

.field endB:I


# direct methods
.method public constructor <init>(II)V
    .registers 3

    .line 65
    invoke-direct {p0, p1, p1, p2, p2}, Lorg/eclipse/jgit/diff/Edit;-><init>(IIII)V

    return-void
.end method

.method public constructor <init>(IIII)V
    .registers 5

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 81
    iput p1, p0, Lorg/eclipse/jgit/diff/Edit;->beginA:I

    .line 82
    iput p2, p0, Lorg/eclipse/jgit/diff/Edit;->endA:I

    .line 84
    iput p3, p0, Lorg/eclipse/jgit/diff/Edit;->beginB:I

    .line 85
    iput p4, p0, Lorg/eclipse/jgit/diff/Edit;->endB:I

    return-void
.end method


# virtual methods
.method public final after(Lorg/eclipse/jgit/diff/Edit;)Lorg/eclipse/jgit/diff/Edit;
    .registers 6

    .line 210
    new-instance v0, Lorg/eclipse/jgit/diff/Edit;

    iget v1, p1, Lorg/eclipse/jgit/diff/Edit;->endA:I

    iget v2, p0, Lorg/eclipse/jgit/diff/Edit;->endA:I

    iget p1, p1, Lorg/eclipse/jgit/diff/Edit;->endB:I

    iget v3, p0, Lorg/eclipse/jgit/diff/Edit;->endB:I

    invoke-direct {v0, v1, v2, p1, v3}, Lorg/eclipse/jgit/diff/Edit;-><init>(IIII)V

    return-object v0
.end method

.method public final before(Lorg/eclipse/jgit/diff/Edit;)Lorg/eclipse/jgit/diff/Edit;
    .registers 6

    .line 197
    new-instance v0, Lorg/eclipse/jgit/diff/Edit;

    iget v1, p0, Lorg/eclipse/jgit/diff/Edit;->beginA:I

    iget v2, p1, Lorg/eclipse/jgit/diff/Edit;->beginA:I

    iget v3, p0, Lorg/eclipse/jgit/diff/Edit;->beginB:I

    iget p1, p1, Lorg/eclipse/jgit/diff/Edit;->beginB:I

    invoke-direct {v0, v1, v2, v3, p1}, Lorg/eclipse/jgit/diff/Edit;-><init>(IIII)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    .line 250
    instance-of v0, p1, Lorg/eclipse/jgit/diff/Edit;

    const/4 v1, 0x0

    if-eqz v0, :cond_21

    .line 251
    check-cast p1, Lorg/eclipse/jgit/diff/Edit;

    .line 252
    iget v0, p0, Lorg/eclipse/jgit/diff/Edit;->beginA:I

    iget v2, p1, Lorg/eclipse/jgit/diff/Edit;->beginA:I

    if-ne v0, v2, :cond_21

    iget v0, p0, Lorg/eclipse/jgit/diff/Edit;->endA:I

    iget v2, p1, Lorg/eclipse/jgit/diff/Edit;->endA:I

    if-ne v0, v2, :cond_21

    .line 253
    iget v0, p0, Lorg/eclipse/jgit/diff/Edit;->beginB:I

    iget v2, p1, Lorg/eclipse/jgit/diff/Edit;->beginB:I

    if-ne v0, v2, :cond_21

    iget v0, p0, Lorg/eclipse/jgit/diff/Edit;->endB:I

    iget p1, p1, Lorg/eclipse/jgit/diff/Edit;->endB:I

    if-ne v0, p1, :cond_21

    const/4 p1, 0x1

    return p1

    :cond_21
    return v1
.end method

.method public extendA()V
    .registers 2

    .line 217
    iget v0, p0, Lorg/eclipse/jgit/diff/Edit;->endA:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/eclipse/jgit/diff/Edit;->endA:I

    return-void
.end method

.method public extendB()V
    .registers 2

    .line 224
    iget v0, p0, Lorg/eclipse/jgit/diff/Edit;->endB:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/eclipse/jgit/diff/Edit;->endB:I

    return-void
.end method

.method public final getBeginA()I
    .registers 2

    .line 124
    iget v0, p0, Lorg/eclipse/jgit/diff/Edit;->beginA:I

    return v0
.end method

.method public final getBeginB()I
    .registers 2

    .line 142
    iget v0, p0, Lorg/eclipse/jgit/diff/Edit;->beginB:I

    return v0
.end method

.method public final getEndA()I
    .registers 2

    .line 133
    iget v0, p0, Lorg/eclipse/jgit/diff/Edit;->endA:I

    return v0
.end method

.method public final getEndB()I
    .registers 2

    .line 151
    iget v0, p0, Lorg/eclipse/jgit/diff/Edit;->endB:I

    return v0
.end method

.method public final getLengthA()I
    .registers 3

    .line 160
    iget v0, p0, Lorg/eclipse/jgit/diff/Edit;->endA:I

    iget v1, p0, Lorg/eclipse/jgit/diff/Edit;->beginA:I

    sub-int/2addr v0, v1

    return v0
.end method

.method public final getLengthB()I
    .registers 3

    .line 169
    iget v0, p0, Lorg/eclipse/jgit/diff/Edit;->endB:I

    iget v1, p0, Lorg/eclipse/jgit/diff/Edit;->beginB:I

    sub-int/2addr v0, v1

    return v0
.end method

.method public final getType()Lorg/eclipse/jgit/diff/Edit$Type;
    .registers 3

    .line 94
    iget v0, p0, Lorg/eclipse/jgit/diff/Edit;->beginA:I

    iget v1, p0, Lorg/eclipse/jgit/diff/Edit;->endA:I

    if-ge v0, v1, :cond_12

    .line 95
    iget v0, p0, Lorg/eclipse/jgit/diff/Edit;->beginB:I

    iget v1, p0, Lorg/eclipse/jgit/diff/Edit;->endB:I

    if-ge v0, v1, :cond_f

    .line 96
    sget-object v0, Lorg/eclipse/jgit/diff/Edit$Type;->REPLACE:Lorg/eclipse/jgit/diff/Edit$Type;

    return-object v0

    .line 98
    :cond_f
    sget-object v0, Lorg/eclipse/jgit/diff/Edit$Type;->DELETE:Lorg/eclipse/jgit/diff/Edit$Type;

    return-object v0

    .line 101
    :cond_12
    iget v0, p0, Lorg/eclipse/jgit/diff/Edit;->beginB:I

    iget v1, p0, Lorg/eclipse/jgit/diff/Edit;->endB:I

    if-ge v0, v1, :cond_1b

    .line 102
    sget-object v0, Lorg/eclipse/jgit/diff/Edit$Type;->INSERT:Lorg/eclipse/jgit/diff/Edit$Type;

    return-object v0

    .line 105
    :cond_1b
    sget-object v0, Lorg/eclipse/jgit/diff/Edit$Type;->EMPTY:Lorg/eclipse/jgit/diff/Edit$Type;

    return-object v0
.end method

.method public hashCode()I
    .registers 3

    .line 244
    iget v0, p0, Lorg/eclipse/jgit/diff/Edit;->beginA:I

    iget v1, p0, Lorg/eclipse/jgit/diff/Edit;->endA:I

    xor-int/2addr v0, v1

    return v0
.end method

.method public final isEmpty()Z
    .registers 3

    .line 115
    iget v0, p0, Lorg/eclipse/jgit/diff/Edit;->beginA:I

    iget v1, p0, Lorg/eclipse/jgit/diff/Edit;->endA:I

    if-ne v0, v1, :cond_e

    iget v0, p0, Lorg/eclipse/jgit/diff/Edit;->beginB:I

    iget v1, p0, Lorg/eclipse/jgit/diff/Edit;->endB:I

    if-ne v0, v1, :cond_e

    const/4 v0, 0x1

    return v0

    :cond_e
    const/4 v0, 0x0

    return v0
.end method

.method public final shift(I)V
    .registers 3

    .line 181
    iget v0, p0, Lorg/eclipse/jgit/diff/Edit;->beginA:I

    add-int/2addr v0, p1

    iput v0, p0, Lorg/eclipse/jgit/diff/Edit;->beginA:I

    .line 182
    iget v0, p0, Lorg/eclipse/jgit/diff/Edit;->endA:I

    add-int/2addr v0, p1

    iput v0, p0, Lorg/eclipse/jgit/diff/Edit;->endA:I

    .line 183
    iget v0, p0, Lorg/eclipse/jgit/diff/Edit;->beginB:I

    add-int/2addr v0, p1

    iput v0, p0, Lorg/eclipse/jgit/diff/Edit;->beginB:I

    .line 184
    iget v0, p0, Lorg/eclipse/jgit/diff/Edit;->endB:I

    add-int/2addr v0, p1

    iput v0, p0, Lorg/eclipse/jgit/diff/Edit;->endB:I

    return-void
.end method

.method public swap()V
    .registers 4

    .line 231
    iget v0, p0, Lorg/eclipse/jgit/diff/Edit;->beginA:I

    .line 232
    iget v1, p0, Lorg/eclipse/jgit/diff/Edit;->endA:I

    .line 234
    iget v2, p0, Lorg/eclipse/jgit/diff/Edit;->beginB:I

    iput v2, p0, Lorg/eclipse/jgit/diff/Edit;->beginA:I

    .line 235
    iget v2, p0, Lorg/eclipse/jgit/diff/Edit;->endB:I

    iput v2, p0, Lorg/eclipse/jgit/diff/Edit;->endA:I

    .line 237
    iput v0, p0, Lorg/eclipse/jgit/diff/Edit;->beginB:I

    .line 238
    iput v1, p0, Lorg/eclipse/jgit/diff/Edit;->endB:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 262
    invoke-virtual {p0}, Lorg/eclipse/jgit/diff/Edit;->getType()Lorg/eclipse/jgit/diff/Edit$Type;

    move-result-object v0

    .line 263
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lorg/eclipse/jgit/diff/Edit;->beginA:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lorg/eclipse/jgit/diff/Edit;->endA:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ","

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lorg/eclipse/jgit/diff/Edit;->beginB:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lorg/eclipse/jgit/diff/Edit;->endB:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.diff.Edit.Type (org.eclipse.jgit.diff.Edit$Type)
.class public final enum Lorg/eclipse/jgit/diff/Edit$Type;
.super Ljava/lang/Enum;
.source "Edit.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/diff/Edit;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Type"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/diff/Edit$Type;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum DELETE:Lorg/eclipse/jgit/diff/Edit$Type;

.field public static final enum EMPTY:Lorg/eclipse/jgit/diff/Edit$Type;

.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/diff/Edit$Type;

.field public static final enum INSERT:Lorg/eclipse/jgit/diff/Edit$Type;

.field public static final enum REPLACE:Lorg/eclipse/jgit/diff/Edit$Type;


# direct methods
.method static constructor <clinit>()V
    .registers 9

    .line 35
    new-instance v0, Lorg/eclipse/jgit/diff/Edit$Type;

    const-string v1, "INSERT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/diff/Edit$Type;-><init>(Ljava/lang/String;I)V

    .line 36
    sput-object v0, Lorg/eclipse/jgit/diff/Edit$Type;->INSERT:Lorg/eclipse/jgit/diff/Edit$Type;

    .line 38
    new-instance v1, Lorg/eclipse/jgit/diff/Edit$Type;

    const-string v3, "DELETE"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/diff/Edit$Type;-><init>(Ljava/lang/String;I)V

    .line 39
    sput-object v1, Lorg/eclipse/jgit/diff/Edit$Type;->DELETE:Lorg/eclipse/jgit/diff/Edit$Type;

    .line 41
    new-instance v3, Lorg/eclipse/jgit/diff/Edit$Type;

    const-string v5, "REPLACE"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/eclipse/jgit/diff/Edit$Type;-><init>(Ljava/lang/String;I)V

    .line 42
    sput-object v3, Lorg/eclipse/jgit/diff/Edit$Type;->REPLACE:Lorg/eclipse/jgit/diff/Edit$Type;

    .line 44
    new-instance v5, Lorg/eclipse/jgit/diff/Edit$Type;

    const-string v7, "EMPTY"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lorg/eclipse/jgit/diff/Edit$Type;-><init>(Ljava/lang/String;I)V

    .line 45
    sput-object v5, Lorg/eclipse/jgit/diff/Edit$Type;->EMPTY:Lorg/eclipse/jgit/diff/Edit$Type;

    const/4 v7, 0x4

    new-array v7, v7, [Lorg/eclipse/jgit/diff/Edit$Type;

    aput-object v0, v7, v2

    aput-object v1, v7, v4

    aput-object v3, v7, v6

    aput-object v5, v7, v8

    .line 34
    sput-object v7, Lorg/eclipse/jgit/diff/Edit$Type;->ENUM$VALUES:[Lorg/eclipse/jgit/diff/Edit$Type;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 34
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/diff/Edit$Type;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/diff/Edit$Type;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/diff/Edit$Type;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/diff/Edit$Type;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/diff/Edit$Type;->ENUM$VALUES:[Lorg/eclipse/jgit/diff/Edit$Type;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/diff/Edit$Type;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
