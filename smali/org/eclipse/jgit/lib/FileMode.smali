###### Class org.eclipse.jgit.lib.FileMode (org.eclipse.jgit.lib.FileMode)
.class public abstract Lorg/eclipse/jgit/lib/FileMode;
.super Ljava/lang/Object;
.source "FileMode.java"


# static fields
.field public static final EXECUTABLE_FILE:Lorg/eclipse/jgit/lib/FileMode;

.field public static final GITLINK:Lorg/eclipse/jgit/lib/FileMode;

.field public static final MISSING:Lorg/eclipse/jgit/lib/FileMode;

.field public static final REGULAR_FILE:Lorg/eclipse/jgit/lib/FileMode;

.field public static final SYMLINK:Lorg/eclipse/jgit/lib/FileMode;

.field public static final TREE:Lorg/eclipse/jgit/lib/FileMode;

.field public static final TYPE_FILE:I = 0x8000

.field public static final TYPE_GITLINK:I = 0xe000

.field public static final TYPE_MASK:I = 0xf000

.field public static final TYPE_MISSING:I = 0x0

.field public static final TYPE_SYMLINK:I = 0xa000

.field public static final TYPE_TREE:I = 0x4000


# instance fields
.field private final modeBits:I

.field private final objectType:I

.field private final octalBytes:[B


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 55
    new-instance v0, Lorg/eclipse/jgit/lib/FileMode$1;

    const/16 v1, 0x4000

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/lib/FileMode$1;-><init>(II)V

    sput-object v0, Lorg/eclipse/jgit/lib/FileMode;->TREE:Lorg/eclipse/jgit/lib/FileMode;

    .line 65
    new-instance v0, Lorg/eclipse/jgit/lib/FileMode$2;

    const v1, 0xa000

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/lib/FileMode$2;-><init>(II)V

    sput-object v0, Lorg/eclipse/jgit/lib/FileMode;->SYMLINK:Lorg/eclipse/jgit/lib/FileMode;

    .line 75
    new-instance v0, Lorg/eclipse/jgit/lib/FileMode$3;

    const v1, 0x81a4

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/lib/FileMode$3;-><init>(II)V

    sput-object v0, Lorg/eclipse/jgit/lib/FileMode;->REGULAR_FILE:Lorg/eclipse/jgit/lib/FileMode;

    .line 85
    new-instance v0, Lorg/eclipse/jgit/lib/FileMode$4;

    const v1, 0x81ed

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/lib/FileMode$4;-><init>(II)V

    sput-object v0, Lorg/eclipse/jgit/lib/FileMode;->EXECUTABLE_FILE:Lorg/eclipse/jgit/lib/FileMode;

    .line 95
    new-instance v0, Lorg/eclipse/jgit/lib/FileMode$5;

    const v1, 0xe000

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/lib/FileMode$5;-><init>(II)V

    sput-object v0, Lorg/eclipse/jgit/lib/FileMode;->GITLINK:Lorg/eclipse/jgit/lib/FileMode;

    .line 105
    new-instance v0, Lorg/eclipse/jgit/lib/FileMode$6;

    const/4 v1, 0x0

    const/4 v2, -0x1

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/lib/FileMode$6;-><init>(II)V

    sput-object v0, Lorg/eclipse/jgit/lib/FileMode;->MISSING:Lorg/eclipse/jgit/lib/FileMode;

    return-void
.end method

.method private constructor <init>(II)V
    .registers 7

    .line 154
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 155
    iput p1, p0, Lorg/eclipse/jgit/lib/FileMode;->modeBits:I

    .line 156
    iput p2, p0, Lorg/eclipse/jgit/lib/FileMode;->objectType:I

    const/16 p2, 0x30

    const/4 v0, 0x0

    if-eqz p1, :cond_32

    const/16 v1, 0xa

    new-array v2, v1, [B

    :goto_10
    if-nez p1, :cond_27

    rsub-int/lit8 p1, v1, 0xa

    .line 166
    new-array p1, p1, [B

    iput-object p1, p0, Lorg/eclipse/jgit/lib/FileMode;->octalBytes:[B

    .line 167
    :goto_18
    iget-object p1, p0, Lorg/eclipse/jgit/lib/FileMode;->octalBytes:[B

    array-length p2, p1

    if-lt v0, p2, :cond_1e

    goto :goto_39

    :cond_1e
    add-int p2, v1, v0

    .line 168
    aget-byte p2, v2, p2

    aput-byte p2, p1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_18

    :cond_27
    add-int/lit8 v1, v1, -0x1

    and-int/lit8 v3, p1, 0x7

    add-int/2addr v3, p2

    int-to-byte v3, v3

    .line 162
    aput-byte v3, v2, v1

    shr-int/lit8 p1, p1, 0x3

    goto :goto_10

    :cond_32
    const/4 p1, 0x1

    new-array p1, p1, [B

    aput-byte p2, p1, v0

    .line 171
    iput-object p1, p0, Lorg/eclipse/jgit/lib/FileMode;->octalBytes:[B

    :goto_39
    return-void
.end method

.method synthetic constructor <init>(IILorg/eclipse/jgit/lib/FileMode;)V
    .registers 4

    .line 154
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/lib/FileMode;-><init>(II)V

    return-void
.end method

.method public static final fromBits(I)Lorg/eclipse/jgit/lib/FileMode;
    .registers 3

    const v0, 0xf000

    and-int/2addr v0, p0

    if-eqz v0, :cond_2d

    const/16 v1, 0x4000

    if-eq v0, v1, :cond_2a

    const v1, 0x8000

    if-eq v0, v1, :cond_20

    const v1, 0xa000

    if-eq v0, v1, :cond_1d

    const v1, 0xe000

    if-eq v0, v1, :cond_1a

    goto :goto_32

    .line 136
    :cond_1a
    sget-object p0, Lorg/eclipse/jgit/lib/FileMode;->GITLINK:Lorg/eclipse/jgit/lib/FileMode;

    return-object p0

    .line 134
    :cond_1d
    sget-object p0, Lorg/eclipse/jgit/lib/FileMode;->SYMLINK:Lorg/eclipse/jgit/lib/FileMode;

    return-object p0

    :cond_20
    and-int/lit8 p0, p0, 0x49

    if-eqz p0, :cond_27

    .line 131
    sget-object p0, Lorg/eclipse/jgit/lib/FileMode;->EXECUTABLE_FILE:Lorg/eclipse/jgit/lib/FileMode;

    return-object p0

    .line 132
    :cond_27
    sget-object p0, Lorg/eclipse/jgit/lib/FileMode;->REGULAR_FILE:Lorg/eclipse/jgit/lib/FileMode;

    return-object p0

    .line 128
    :cond_2a
    sget-object p0, Lorg/eclipse/jgit/lib/FileMode;->TREE:Lorg/eclipse/jgit/lib/FileMode;

    return-object p0

    :cond_2d
    if-nez p0, :cond_32

    .line 125
    sget-object p0, Lorg/eclipse/jgit/lib/FileMode;->MISSING:Lorg/eclipse/jgit/lib/FileMode;

    return-object p0

    .line 139
    :cond_32
    :goto_32
    new-instance v0, Lorg/eclipse/jgit/lib/FileMode$7;

    const/4 v1, -0x1

    invoke-direct {v0, p0, v1, p0}, Lorg/eclipse/jgit/lib/FileMode$7;-><init>(III)V

    return-object v0
.end method


# virtual methods
.method public copyTo(Ljava/io/OutputStream;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 201
    iget-object v0, p0, Lorg/eclipse/jgit/lib/FileMode;->octalBytes:[B

    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write([B)V

    return-void
.end method

.method public copyTo([BI)V
    .registers 6

    .line 218
    iget-object v0, p0, Lorg/eclipse/jgit/lib/FileMode;->octalBytes:[B

    const/4 v1, 0x0

    array-length v2, v0

    invoke-static {v0, v1, p1, p2, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method

.method public copyToLength()I
    .registers 2

    .line 227
    iget-object v0, p0, Lorg/eclipse/jgit/lib/FileMode;->octalBytes:[B

    array-length v0, v0

    return v0
.end method

.method public abstract equals(I)Z
.end method

.method public getBits()I
    .registers 2

    .line 257
    iget v0, p0, Lorg/eclipse/jgit/lib/FileMode;->modeBits:I

    return v0
.end method

.method public getObjectType()I
    .registers 2

    .line 238
    iget v0, p0, Lorg/eclipse/jgit/lib/FileMode;->objectType:I

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    .line 248
    iget v0, p0, Lorg/eclipse/jgit/lib/FileMode;->modeBits:I

    invoke-static {v0}, Ljava/lang/Integer;->toOctalString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.lib.FileMode.AnonymousClass1 (org.eclipse.jgit.lib.FileMode$1)
.class Lorg/eclipse/jgit/lib/FileMode$1;
.super Lorg/eclipse/jgit/lib/FileMode;
.source "FileMode.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/FileMode;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(II)V
    .registers 4

    const/4 v0, 0x0

    .line 55
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/lib/FileMode;-><init>(IILorg/eclipse/jgit/lib/FileMode;)V

    return-void
.end method


# virtual methods
.method public equals(I)Z
    .registers 3

    const v0, 0xf000

    and-int/2addr p1, v0

    const/16 v0, 0x4000

    if-ne p1, v0, :cond_a

    const/4 p1, 0x1

    return p1

    :cond_a
    const/4 p1, 0x0

    return p1
.end method

###### Class org.eclipse.jgit.lib.FileMode.AnonymousClass2 (org.eclipse.jgit.lib.FileMode$2)
.class Lorg/eclipse/jgit/lib/FileMode$2;
.super Lorg/eclipse/jgit/lib/FileMode;
.source "FileMode.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/FileMode;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(II)V
    .registers 4

    const/4 v0, 0x0

    .line 65
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/lib/FileMode;-><init>(IILorg/eclipse/jgit/lib/FileMode;)V

    return-void
.end method


# virtual methods
.method public equals(I)Z
    .registers 3

    const v0, 0xf000

    and-int/2addr p1, v0

    const v0, 0xa000

    if-ne p1, v0, :cond_b

    const/4 p1, 0x1

    return p1

    :cond_b
    const/4 p1, 0x0

    return p1
.end method

###### Class org.eclipse.jgit.lib.FileMode.AnonymousClass3 (org.eclipse.jgit.lib.FileMode$3)
.class Lorg/eclipse/jgit/lib/FileMode$3;
.super Lorg/eclipse/jgit/lib/FileMode;
.source "FileMode.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/FileMode;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(II)V
    .registers 4

    const/4 v0, 0x0

    .line 75
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/lib/FileMode;-><init>(IILorg/eclipse/jgit/lib/FileMode;)V

    return-void
.end method


# virtual methods
.method public equals(I)Z
    .registers 4

    const v0, 0xf000

    and-int/2addr v0, p1

    const v1, 0x8000

    if-ne v0, v1, :cond_f

    and-int/lit8 p1, p1, 0x49

    if-nez p1, :cond_f

    const/4 p1, 0x1

    return p1

    :cond_f
    const/4 p1, 0x0

    return p1
.end method

###### Class org.eclipse.jgit.lib.FileMode.AnonymousClass4 (org.eclipse.jgit.lib.FileMode$4)
.class Lorg/eclipse/jgit/lib/FileMode$4;
.super Lorg/eclipse/jgit/lib/FileMode;
.source "FileMode.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/FileMode;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(II)V
    .registers 4

    const/4 v0, 0x0

    .line 85
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/lib/FileMode;-><init>(IILorg/eclipse/jgit/lib/FileMode;)V

    return-void
.end method


# virtual methods
.method public equals(I)Z
    .registers 4

    const v0, 0xf000

    and-int/2addr v0, p1

    const v1, 0x8000

    if-ne v0, v1, :cond_f

    and-int/lit8 p1, p1, 0x49

    if-eqz p1, :cond_f

    const/4 p1, 0x1

    return p1

    :cond_f
    const/4 p1, 0x0

    return p1
.end method

###### Class org.eclipse.jgit.lib.FileMode.AnonymousClass5 (org.eclipse.jgit.lib.FileMode$5)
.class Lorg/eclipse/jgit/lib/FileMode$5;
.super Lorg/eclipse/jgit/lib/FileMode;
.source "FileMode.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/FileMode;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(II)V
    .registers 4

    const/4 v0, 0x0

    .line 95
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/lib/FileMode;-><init>(IILorg/eclipse/jgit/lib/FileMode;)V

    return-void
.end method


# virtual methods
.method public equals(I)Z
    .registers 3

    const v0, 0xf000

    and-int/2addr p1, v0

    const v0, 0xe000

    if-ne p1, v0, :cond_b

    const/4 p1, 0x1

    return p1

    :cond_b
    const/4 p1, 0x0

    return p1
.end method

###### Class org.eclipse.jgit.lib.FileMode.AnonymousClass6 (org.eclipse.jgit.lib.FileMode$6)
.class Lorg/eclipse/jgit/lib/FileMode$6;
.super Lorg/eclipse/jgit/lib/FileMode;
.source "FileMode.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/FileMode;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(II)V
    .registers 4

    const/4 v0, 0x0

    .line 105
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/lib/FileMode;-><init>(IILorg/eclipse/jgit/lib/FileMode;)V

    return-void
.end method


# virtual methods
.method public equals(I)Z
    .registers 2

    if-nez p1, :cond_4

    const/4 p1, 0x1

    return p1

    :cond_4
    const/4 p1, 0x0

    return p1
.end method

###### Class org.eclipse.jgit.lib.FileMode.AnonymousClass7 (org.eclipse.jgit.lib.FileMode$7)
.class Lorg/eclipse/jgit/lib/FileMode$7;
.super Lorg/eclipse/jgit/lib/FileMode;
.source "FileMode.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/lib/FileMode;->fromBits(I)Lorg/eclipse/jgit/lib/FileMode;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$bits:I


# direct methods
.method constructor <init>(III)V
    .registers 4

    .line 139
    iput p3, p0, Lorg/eclipse/jgit/lib/FileMode$7;->val$bits:I

    const/4 p3, 0x0

    invoke-direct {p0, p1, p2, p3}, Lorg/eclipse/jgit/lib/FileMode;-><init>(IILorg/eclipse/jgit/lib/FileMode;)V

    return-void
.end method


# virtual methods
.method public equals(I)Z
    .registers 3

    .line 143
    iget v0, p0, Lorg/eclipse/jgit/lib/FileMode$7;->val$bits:I

    if-ne v0, p1, :cond_6

    const/4 p1, 0x1

    return p1

    :cond_6
    const/4 p1, 0x0

    return p1
.end method
