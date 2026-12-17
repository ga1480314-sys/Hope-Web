###### Class com.googlecode.javaewah.NonEmptyVirtualStorage (com.googlecode.javaewah.NonEmptyVirtualStorage)
.class public Lcom/googlecode/javaewah/NonEmptyVirtualStorage;
.super Ljava/lang/Object;
.source "NonEmptyVirtualStorage.java"

# interfaces
.implements Lcom/googlecode/javaewah/BitmapStorage;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/googlecode/javaewah/NonEmptyVirtualStorage$NonEmptyException;
    }
.end annotation


# static fields
.field private static final nonEmptyException:Lcom/googlecode/javaewah/NonEmptyVirtualStorage$NonEmptyException;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 17
    new-instance v0, Lcom/googlecode/javaewah/NonEmptyVirtualStorage$NonEmptyException;

    invoke-direct {v0}, Lcom/googlecode/javaewah/NonEmptyVirtualStorage$NonEmptyException;-><init>()V

    sput-object v0, Lcom/googlecode/javaewah/NonEmptyVirtualStorage;->nonEmptyException:Lcom/googlecode/javaewah/NonEmptyVirtualStorage$NonEmptyException;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public addLiteralWord(J)V
    .registers 5

    const-wide/16 v0, 0x0

    cmp-long p1, p1, v0

    if-nez p1, :cond_7

    return-void

    .line 40
    :cond_7
    sget-object p1, Lcom/googlecode/javaewah/NonEmptyVirtualStorage;->nonEmptyException:Lcom/googlecode/javaewah/NonEmptyVirtualStorage$NonEmptyException;

    throw p1
.end method

.method public addStreamOfEmptyWords(ZJ)V
    .registers 6

    if-eqz p1, :cond_c

    const-wide/16 v0, 0x0

    cmp-long p1, p2, v0

    if-gtz p1, :cond_9

    goto :goto_c

    .line 62
    :cond_9
    sget-object p1, Lcom/googlecode/javaewah/NonEmptyVirtualStorage;->nonEmptyException:Lcom/googlecode/javaewah/NonEmptyVirtualStorage$NonEmptyException;

    throw p1

    :cond_c
    :goto_c
    return-void
.end method

.method public addStreamOfLiteralWords(Lcom/googlecode/javaewah/Buffer;II)V
    .registers 9

    move v0, p2

    :goto_1
    add-int v1, p2, p3

    if-ge v0, v1, :cond_15

    .line 49
    invoke-interface {p1, v0}, Lcom/googlecode/javaewah/Buffer;->getWord(I)J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-nez v1, :cond_12

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_12
    sget-object p1, Lcom/googlecode/javaewah/NonEmptyVirtualStorage;->nonEmptyException:Lcom/googlecode/javaewah/NonEmptyVirtualStorage$NonEmptyException;

    throw p1

    :cond_15
    return-void
.end method

.method public addStreamOfNegatedLiteralWords(Lcom/googlecode/javaewah/Buffer;II)V
    .registers 4

    if-gtz p3, :cond_3

    return-void

    .line 72
    :cond_3
    sget-object p1, Lcom/googlecode/javaewah/NonEmptyVirtualStorage;->nonEmptyException:Lcom/googlecode/javaewah/NonEmptyVirtualStorage$NonEmptyException;

    throw p1
.end method

.method public addWord(J)V
    .registers 5

    const-wide/16 v0, 0x0

    cmp-long p1, p1, v0

    if-nez p1, :cond_7

    return-void

    .line 28
    :cond_7
    sget-object p1, Lcom/googlecode/javaewah/NonEmptyVirtualStorage;->nonEmptyException:Lcom/googlecode/javaewah/NonEmptyVirtualStorage$NonEmptyException;

    throw p1
.end method

.method public clear()V
    .registers 1

    return-void
.end method

.method public setSizeInBitsWithinLastWord(I)V
    .registers 2

    return-void
.end method

###### Class com.googlecode.javaewah.NonEmptyVirtualStorage.NonEmptyException (com.googlecode.javaewah.NonEmptyVirtualStorage$NonEmptyException)
.class Lcom/googlecode/javaewah/NonEmptyVirtualStorage$NonEmptyException;
.super Ljava/lang/RuntimeException;
.source "NonEmptyVirtualStorage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/googlecode/javaewah/NonEmptyVirtualStorage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "NonEmptyException"
.end annotation


# static fields
.field private static final serialVersionUID:J = 0x1L


# direct methods
.method constructor <init>()V
    .registers 1

    .line 90
    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    return-void
.end method


# virtual methods
.method public declared-synchronized fillInStackTrace()Ljava/lang/Throwable;
    .registers 1

    monitor-enter p0

    .line 102
    monitor-exit p0

    return-object p0
.end method
