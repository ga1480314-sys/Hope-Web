###### Class com.googlecode.javaewah32.NonEmptyVirtualStorage32 (com.googlecode.javaewah32.NonEmptyVirtualStorage32)
.class public Lcom/googlecode/javaewah32/NonEmptyVirtualStorage32;
.super Ljava/lang/Object;
.source "NonEmptyVirtualStorage32.java"

# interfaces
.implements Lcom/googlecode/javaewah32/BitmapStorage32;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/googlecode/javaewah32/NonEmptyVirtualStorage32$NonEmptyException;
    }
.end annotation


# static fields
.field private static final nonEmptyException:Lcom/googlecode/javaewah32/NonEmptyVirtualStorage32$NonEmptyException;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 17
    new-instance v0, Lcom/googlecode/javaewah32/NonEmptyVirtualStorage32$NonEmptyException;

    invoke-direct {v0}, Lcom/googlecode/javaewah32/NonEmptyVirtualStorage32$NonEmptyException;-><init>()V

    sput-object v0, Lcom/googlecode/javaewah32/NonEmptyVirtualStorage32;->nonEmptyException:Lcom/googlecode/javaewah32/NonEmptyVirtualStorage32$NonEmptyException;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public addLiteralWord(I)V
    .registers 2

    if-nez p1, :cond_3

    return-void

    .line 36
    :cond_3
    sget-object p1, Lcom/googlecode/javaewah32/NonEmptyVirtualStorage32;->nonEmptyException:Lcom/googlecode/javaewah32/NonEmptyVirtualStorage32$NonEmptyException;

    throw p1
.end method

.method public addStreamOfEmptyWords(ZI)V
    .registers 3

    if-eqz p1, :cond_8

    if-gtz p2, :cond_5

    goto :goto_8

    .line 55
    :cond_5
    sget-object p1, Lcom/googlecode/javaewah32/NonEmptyVirtualStorage32;->nonEmptyException:Lcom/googlecode/javaewah32/NonEmptyVirtualStorage32$NonEmptyException;

    throw p1

    :cond_8
    :goto_8
    return-void
.end method

.method public addStreamOfLiteralWords(Lcom/googlecode/javaewah32/Buffer32;II)V
    .registers 6

    move v0, p2

    :goto_1
    add-int v1, p2, p3

    if-ge v0, v1, :cond_11

    .line 45
    invoke-interface {p1, v0}, Lcom/googlecode/javaewah32/Buffer32;->getWord(I)I

    move-result v1

    if-nez v1, :cond_e

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_e
    sget-object p1, Lcom/googlecode/javaewah32/NonEmptyVirtualStorage32;->nonEmptyException:Lcom/googlecode/javaewah32/NonEmptyVirtualStorage32$NonEmptyException;

    throw p1

    :cond_11
    return-void
.end method

.method public addStreamOfNegatedLiteralWords(Lcom/googlecode/javaewah32/Buffer32;II)V
    .registers 4

    if-gtz p3, :cond_3

    return-void

    .line 65
    :cond_3
    sget-object p1, Lcom/googlecode/javaewah32/NonEmptyVirtualStorage32;->nonEmptyException:Lcom/googlecode/javaewah32/NonEmptyVirtualStorage32$NonEmptyException;

    throw p1
.end method

.method public addWord(I)V
    .registers 2

    if-nez p1, :cond_3

    return-void

    .line 26
    :cond_3
    sget-object p1, Lcom/googlecode/javaewah32/NonEmptyVirtualStorage32;->nonEmptyException:Lcom/googlecode/javaewah32/NonEmptyVirtualStorage32$NonEmptyException;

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

###### Class com.googlecode.javaewah32.NonEmptyVirtualStorage32.NonEmptyException (com.googlecode.javaewah32.NonEmptyVirtualStorage32$NonEmptyException)
.class Lcom/googlecode/javaewah32/NonEmptyVirtualStorage32$NonEmptyException;
.super Ljava/lang/RuntimeException;
.source "NonEmptyVirtualStorage32.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/googlecode/javaewah32/NonEmptyVirtualStorage32;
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

    .line 82
    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    return-void
.end method


# virtual methods
.method public declared-synchronized fillInStackTrace()Ljava/lang/Throwable;
    .registers 1

    monitor-enter p0

    .line 94
    monitor-exit p0

    return-object p0
.end method
