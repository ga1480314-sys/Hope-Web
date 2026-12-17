###### Class org.eclipse.jgit.lib.Ref (org.eclipse.jgit.lib.Ref)
.class public interface abstract Lorg/eclipse/jgit/lib/Ref;
.super Ljava/lang/Object;
.source "Ref.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/lib/Ref$Storage;
    }
.end annotation


# static fields
.field public static final UNDEFINED_UPDATE_INDEX:J = -0x1L


# virtual methods
.method public abstract getLeaf()Lorg/eclipse/jgit/lib/Ref;
.end method

.method public abstract getName()Ljava/lang/String;
.end method

.method public abstract getObjectId()Lorg/eclipse/jgit/lib/ObjectId;
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation
.end method

.method public abstract getPeeledObjectId()Lorg/eclipse/jgit/lib/ObjectId;
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation
.end method

.method public abstract getStorage()Lorg/eclipse/jgit/lib/Ref$Storage;
.end method

.method public abstract getTarget()Lorg/eclipse/jgit/lib/Ref;
.end method

.method public getUpdateIndex()J
    .registers 2

    .line 215
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public abstract isPeeled()Z
.end method

.method public abstract isSymbolic()Z
.end method

###### Class org.eclipse.jgit.lib.Ref.Storage (org.eclipse.jgit.lib.Ref$Storage)
.class public final enum Lorg/eclipse/jgit/lib/Ref$Storage;
.super Ljava/lang/Enum;
.source "Ref.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/Ref;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Storage"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/lib/Ref$Storage;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/lib/Ref$Storage;

.field public static final enum LOOSE:Lorg/eclipse/jgit/lib/Ref$Storage;

.field public static final enum LOOSE_PACKED:Lorg/eclipse/jgit/lib/Ref$Storage;

.field public static final enum NETWORK:Lorg/eclipse/jgit/lib/Ref$Storage;

.field public static final enum NEW:Lorg/eclipse/jgit/lib/Ref$Storage;

.field public static final enum PACKED:Lorg/eclipse/jgit/lib/Ref$Storage;


# instance fields
.field private final loose:Z

.field private final packed:Z


# direct methods
.method static constructor <clinit>()V
    .registers 11

    .line 32
    new-instance v0, Lorg/eclipse/jgit/lib/Ref$Storage;

    const-string v1, "NEW"

    const/4 v2, 0x0

    const/4 v3, 0x1

    .line 37
    invoke-direct {v0, v1, v2, v3, v2}, Lorg/eclipse/jgit/lib/Ref$Storage;-><init>(Ljava/lang/String;IZZ)V

    sput-object v0, Lorg/eclipse/jgit/lib/Ref$Storage;->NEW:Lorg/eclipse/jgit/lib/Ref$Storage;

    .line 39
    new-instance v1, Lorg/eclipse/jgit/lib/Ref$Storage;

    const-string v4, "LOOSE"

    .line 44
    invoke-direct {v1, v4, v3, v3, v2}, Lorg/eclipse/jgit/lib/Ref$Storage;-><init>(Ljava/lang/String;IZZ)V

    sput-object v1, Lorg/eclipse/jgit/lib/Ref$Storage;->LOOSE:Lorg/eclipse/jgit/lib/Ref$Storage;

    .line 46
    new-instance v4, Lorg/eclipse/jgit/lib/Ref$Storage;

    const-string v5, "PACKED"

    const/4 v6, 0x2

    .line 52
    invoke-direct {v4, v5, v6, v2, v3}, Lorg/eclipse/jgit/lib/Ref$Storage;-><init>(Ljava/lang/String;IZZ)V

    sput-object v4, Lorg/eclipse/jgit/lib/Ref$Storage;->PACKED:Lorg/eclipse/jgit/lib/Ref$Storage;

    .line 54
    new-instance v5, Lorg/eclipse/jgit/lib/Ref$Storage;

    const-string v7, "LOOSE_PACKED"

    const/4 v8, 0x3

    .line 60
    invoke-direct {v5, v7, v8, v3, v3}, Lorg/eclipse/jgit/lib/Ref$Storage;-><init>(Ljava/lang/String;IZZ)V

    sput-object v5, Lorg/eclipse/jgit/lib/Ref$Storage;->LOOSE_PACKED:Lorg/eclipse/jgit/lib/Ref$Storage;

    .line 62
    new-instance v7, Lorg/eclipse/jgit/lib/Ref$Storage;

    const-string v9, "NETWORK"

    const/4 v10, 0x4

    .line 69
    invoke-direct {v7, v9, v10, v2, v2}, Lorg/eclipse/jgit/lib/Ref$Storage;-><init>(Ljava/lang/String;IZZ)V

    sput-object v7, Lorg/eclipse/jgit/lib/Ref$Storage;->NETWORK:Lorg/eclipse/jgit/lib/Ref$Storage;

    const/4 v9, 0x5

    new-array v9, v9, [Lorg/eclipse/jgit/lib/Ref$Storage;

    aput-object v0, v9, v2

    aput-object v1, v9, v3

    aput-object v4, v9, v6

    aput-object v5, v9, v8

    aput-object v7, v9, v10

    .line 31
    sput-object v9, Lorg/eclipse/jgit/lib/Ref$Storage;->ENUM$VALUES:[Lorg/eclipse/jgit/lib/Ref$Storage;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IZZ)V
    .registers 5

    .line 75
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 76
    iput-boolean p3, p0, Lorg/eclipse/jgit/lib/Ref$Storage;->loose:Z

    .line 77
    iput-boolean p4, p0, Lorg/eclipse/jgit/lib/Ref$Storage;->packed:Z

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref$Storage;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/lib/Ref$Storage;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/lib/Ref$Storage;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/lib/Ref$Storage;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/lib/Ref$Storage;->ENUM$VALUES:[Lorg/eclipse/jgit/lib/Ref$Storage;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/lib/Ref$Storage;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method


# virtual methods
.method public isLoose()Z
    .registers 2

    .line 84
    iget-boolean v0, p0, Lorg/eclipse/jgit/lib/Ref$Storage;->loose:Z

    return v0
.end method

.method public isPacked()Z
    .registers 2

    .line 91
    iget-boolean v0, p0, Lorg/eclipse/jgit/lib/Ref$Storage;->packed:Z

    return v0
.end method
