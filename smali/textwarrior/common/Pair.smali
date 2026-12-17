###### Class textwarrior.common.Pair (textwarrior.common.Pair)
.class public final Ltextwarrior/common/Pair;
.super Ljava/lang/Object;
.source "Pair.java"


# instance fields
.field private _first:I

.field private _second:I


# direct methods
.method public constructor <init>(II)V
    .registers 3

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput p1, p0, Ltextwarrior/common/Pair;->_first:I

    .line 17
    iput p2, p0, Ltextwarrior/common/Pair;->_second:I

    return-void
.end method


# virtual methods
.method public final getFirst()I
    .registers 2

    .line 21
    iget v0, p0, Ltextwarrior/common/Pair;->_first:I

    return v0
.end method

.method public final getSecond()I
    .registers 2

    .line 25
    iget v0, p0, Ltextwarrior/common/Pair;->_second:I

    return v0
.end method

.method public final setFirst(I)V
    .registers 2

    .line 29
    iput p1, p0, Ltextwarrior/common/Pair;->_first:I

    return-void
.end method

.method public final setSecond(I)V
    .registers 2

    .line 33
    iput p1, p0, Ltextwarrior/common/Pair;->_second:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 38
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Ltextwarrior/common/Pair;->_first:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Ltextwarrior/common/Pair;->_second:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
