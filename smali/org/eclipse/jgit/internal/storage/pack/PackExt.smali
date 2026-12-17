###### Class org.eclipse.jgit.internal.storage.pack.PackExt (org.eclipse.jgit.internal.storage.pack.PackExt)
.class public final enum Lorg/eclipse/jgit/internal/storage/pack/PackExt;
.super Ljava/lang/Enum;
.source "PackExt.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/internal/storage/pack/PackExt;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum BITMAP_INDEX:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/internal/storage/pack/PackExt;

.field public static final enum INDEX:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

.field public static final enum KEEP:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

.field public static final enum PACK:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

.field public static final enum REFTABLE:Lorg/eclipse/jgit/internal/storage/pack/PackExt;


# instance fields
.field private final ext:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 12

    .line 17
    new-instance v0, Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    const-string v1, "pack"

    const-string v2, "PACK"

    const/4 v3, 0x0

    .line 18
    invoke-direct {v0, v2, v3, v1}, Lorg/eclipse/jgit/internal/storage/pack/PackExt;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->PACK:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    .line 21
    new-instance v1, Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    const-string v2, "idx"

    const-string v4, "INDEX"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v2}, Lorg/eclipse/jgit/internal/storage/pack/PackExt;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v1, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->INDEX:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    .line 24
    new-instance v2, Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    const-string v4, "keep"

    const-string v6, "KEEP"

    const/4 v7, 0x2

    invoke-direct {v2, v6, v7, v4}, Lorg/eclipse/jgit/internal/storage/pack/PackExt;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v2, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->KEEP:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    .line 27
    new-instance v4, Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    const-string v6, "bitmap"

    const-string v8, "BITMAP_INDEX"

    const/4 v9, 0x3

    invoke-direct {v4, v8, v9, v6}, Lorg/eclipse/jgit/internal/storage/pack/PackExt;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v4, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->BITMAP_INDEX:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    .line 30
    new-instance v6, Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    const-string v8, "ref"

    const-string v10, "REFTABLE"

    const/4 v11, 0x4

    invoke-direct {v6, v10, v11, v8}, Lorg/eclipse/jgit/internal/storage/pack/PackExt;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v6, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->REFTABLE:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    const/4 v8, 0x5

    new-array v8, v8, [Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    aput-object v0, v8, v3

    aput-object v1, v8, v5

    aput-object v2, v8, v7

    aput-object v4, v8, v9

    aput-object v6, v8, v11

    .line 16
    sput-object v8, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->ENUM$VALUES:[Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .registers 4

    .line 34
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 35
    iput-object p3, p0, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->ext:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/internal/storage/pack/PackExt;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/internal/storage/pack/PackExt;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->ENUM$VALUES:[Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method


# virtual methods
.method public getBit()I
    .registers 3

    const/4 v0, 0x1

    .line 62
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->getPosition()I

    move-result v1

    shl-int/2addr v0, v1

    return v0
.end method

.method public getExtension()Ljava/lang/String;
    .registers 2

    .line 44
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->ext:Ljava/lang/String;

    return-object v0
.end method

.method public getPosition()I
    .registers 2

    .line 53
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->ordinal()I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    .line 68
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->getExtension()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    .line 69
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->getBit()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const-string v1, "PackExt[%s, bit=0x%s]"

    .line 68
    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
