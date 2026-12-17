###### Class com.android.apksig.internal.util.Pair (com.android.apksig.internal.util.Pair)
.class public final Lcom/android/apksig/internal/util/Pair;
.super Ljava/lang/Object;
.source "Pair.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<A:",
        "Ljava/lang/Object;",
        "B:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private final mFirst:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TA;"
        }
    .end annotation
.end field

.field private final mSecond:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TB;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "first",
            "second"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TA;TB;)V"
        }
    .end annotation

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput-object p1, p0, Lcom/android/apksig/internal/util/Pair;->mFirst:Ljava/lang/Object;

    .line 28
    iput-object p2, p0, Lcom/android/apksig/internal/util/Pair;->mSecond:Ljava/lang/Object;

    return-void
.end method

.method public static of(Ljava/lang/Object;Ljava/lang/Object;)Lcom/android/apksig/internal/util/Pair;
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "first",
            "second"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<A:",
            "Ljava/lang/Object;",
            "B:",
            "Ljava/lang/Object;",
            ">(TA;TB;)",
            "Lcom/android/apksig/internal/util/Pair<",
            "TA;TB;>;"
        }
    .end annotation

    .line 32
    new-instance v0, Lcom/android/apksig/internal/util/Pair;

    invoke-direct {v0, p0, p1}, Lcom/android/apksig/internal/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "obj"
        }
    .end annotation

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-nez p1, :cond_8

    return v1

    .line 60
    :cond_8
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_13

    return v1

    .line 64
    :cond_13
    check-cast p1, Lcom/android/apksig/internal/util/Pair;

    .line 65
    iget-object v2, p0, Lcom/android/apksig/internal/util/Pair;->mFirst:Ljava/lang/Object;

    if-nez v2, :cond_1e

    .line 66
    iget-object v2, p1, Lcom/android/apksig/internal/util/Pair;->mFirst:Ljava/lang/Object;

    if-eqz v2, :cond_27

    return v1

    .line 69
    :cond_1e
    iget-object v3, p1, Lcom/android/apksig/internal/util/Pair;->mFirst:Ljava/lang/Object;

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_27

    return v1

    .line 72
    :cond_27
    iget-object v2, p0, Lcom/android/apksig/internal/util/Pair;->mSecond:Ljava/lang/Object;

    if-nez v2, :cond_30

    .line 73
    iget-object p1, p1, Lcom/android/apksig/internal/util/Pair;->mSecond:Ljava/lang/Object;

    if-eqz p1, :cond_39

    return v1

    .line 76
    :cond_30
    iget-object p1, p1, Lcom/android/apksig/internal/util/Pair;->mSecond:Ljava/lang/Object;

    invoke-virtual {v2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_39

    return v1

    :cond_39
    return v0
.end method

.method public getFirst()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TA;"
        }
    .end annotation

    .line 36
    iget-object v0, p0, Lcom/android/apksig/internal/util/Pair;->mFirst:Ljava/lang/Object;

    return-object v0
.end method

.method public getSecond()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TB;"
        }
    .end annotation

    .line 40
    iget-object v0, p0, Lcom/android/apksig/internal/util/Pair;->mSecond:Ljava/lang/Object;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    .line 47
    iget-object v0, p0, Lcom/android/apksig/internal/util/Pair;->mFirst:Ljava/lang/Object;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move v0, v1

    goto :goto_b

    :cond_7
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    :goto_b
    const/16 v2, 0x1f

    add-int/2addr v0, v2

    mul-int/2addr v0, v2

    .line 48
    iget-object v2, p0, Lcom/android/apksig/internal/util/Pair;->mSecond:Ljava/lang/Object;

    if-nez v2, :cond_14

    goto :goto_18

    :cond_14
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v1

    :goto_18
    add-int/2addr v0, v1

    return v0
.end method
