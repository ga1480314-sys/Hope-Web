###### Class org.eclipse.jgit.util.RawCharSequence (org.eclipse.jgit.util.RawCharSequence)
.class public final Lorg/eclipse/jgit/util/RawCharSequence;
.super Ljava/lang/Object;
.source "RawCharSequence.java"

# interfaces
.implements Ljava/lang/CharSequence;


# static fields
.field public static final EMPTY:Lorg/eclipse/jgit/util/RawCharSequence;


# instance fields
.field final buffer:[B

.field final endPtr:I

.field final startPtr:I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 20
    new-instance v0, Lorg/eclipse/jgit/util/RawCharSequence;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lorg/eclipse/jgit/util/RawCharSequence;-><init>([BII)V

    sput-object v0, Lorg/eclipse/jgit/util/RawCharSequence;->EMPTY:Lorg/eclipse/jgit/util/RawCharSequence;

    return-void
.end method

.method public constructor <init>([BII)V
    .registers 4

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    iput-object p1, p0, Lorg/eclipse/jgit/util/RawCharSequence;->buffer:[B

    .line 40
    iput p2, p0, Lorg/eclipse/jgit/util/RawCharSequence;->startPtr:I

    .line 41
    iput p3, p0, Lorg/eclipse/jgit/util/RawCharSequence;->endPtr:I

    return-void
.end method


# virtual methods
.method public charAt(I)C
    .registers 4

    .line 47
    iget-object v0, p0, Lorg/eclipse/jgit/util/RawCharSequence;->buffer:[B

    iget v1, p0, Lorg/eclipse/jgit/util/RawCharSequence;->startPtr:I

    add-int/2addr v1, p1

    aget-byte p1, v0, v1

    and-int/lit16 p1, p1, 0xff

    int-to-char p1, p1

    return p1
.end method

.method public length()I
    .registers 3

    .line 53
    iget v0, p0, Lorg/eclipse/jgit/util/RawCharSequence;->endPtr:I

    iget v1, p0, Lorg/eclipse/jgit/util/RawCharSequence;->startPtr:I

    sub-int/2addr v0, v1

    return v0
.end method

.method public subSequence(II)Ljava/lang/CharSequence;
    .registers 6

    .line 59
    new-instance v0, Lorg/eclipse/jgit/util/RawCharSequence;

    iget-object v1, p0, Lorg/eclipse/jgit/util/RawCharSequence;->buffer:[B

    iget v2, p0, Lorg/eclipse/jgit/util/RawCharSequence;->startPtr:I

    add-int/2addr p1, v2

    add-int/2addr v2, p2

    invoke-direct {v0, v1, p1, v2}, Lorg/eclipse/jgit/util/RawCharSequence;-><init>([BII)V

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    .line 65
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/RawCharSequence;->length()I

    move-result v0

    .line 66
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v2, 0x0

    :goto_a
    if-lt v2, v0, :cond_11

    .line 69
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 68
    :cond_11
    invoke-virtual {p0, v2}, Lorg/eclipse/jgit/util/RawCharSequence;->charAt(I)C

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_a
.end method
