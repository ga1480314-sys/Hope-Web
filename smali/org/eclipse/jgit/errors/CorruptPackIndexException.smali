###### Class org.eclipse.jgit.errors.CorruptPackIndexException (org.eclipse.jgit.errors.CorruptPackIndexException)
.class public Lorg/eclipse/jgit/errors/CorruptPackIndexException;
.super Ljava/lang/Exception;
.source "CorruptPackIndexException.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;
    }
.end annotation


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private errorType:Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;)V
    .registers 3

    .line 48
    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 49
    iput-object p2, p0, Lorg/eclipse/jgit/errors/CorruptPackIndexException;->errorType:Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;

    return-void
.end method


# virtual methods
.method public getErrorType()Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;
    .registers 2
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 59
    iget-object v0, p0, Lorg/eclipse/jgit/errors/CorruptPackIndexException;->errorType:Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;

    return-object v0
.end method

###### Class org.eclipse.jgit.errors.CorruptPackIndexException.ErrorType (org.eclipse.jgit.errors.CorruptPackIndexException$ErrorType)
.class public final enum Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;
.super Ljava/lang/Enum;
.source "CorruptPackIndexException.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/errors/CorruptPackIndexException;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ErrorType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;

.field public static final enum MISMATCH_CRC:Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;

.field public static final enum MISMATCH_OFFSET:Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;

.field public static final enum MISSING_CRC:Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;

.field public static final enum MISSING_OBJ:Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;

.field public static final enum UNKNOWN_OBJ:Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;


# direct methods
.method static constructor <clinit>()V
    .registers 11

    .line 25
    new-instance v0, Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;

    const-string v1, "MISMATCH_OFFSET"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;-><init>(Ljava/lang/String;I)V

    .line 26
    sput-object v0, Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;->MISMATCH_OFFSET:Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;

    .line 27
    new-instance v1, Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;

    const-string v3, "MISMATCH_CRC"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;-><init>(Ljava/lang/String;I)V

    .line 28
    sput-object v1, Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;->MISMATCH_CRC:Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;

    .line 29
    new-instance v3, Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;

    const-string v5, "MISSING_CRC"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;-><init>(Ljava/lang/String;I)V

    .line 30
    sput-object v3, Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;->MISSING_CRC:Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;

    .line 31
    new-instance v5, Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;

    const-string v7, "MISSING_OBJ"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;-><init>(Ljava/lang/String;I)V

    .line 32
    sput-object v5, Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;->MISSING_OBJ:Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;

    .line 33
    new-instance v7, Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;

    const-string v9, "UNKNOWN_OBJ"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;-><init>(Ljava/lang/String;I)V

    .line 34
    sput-object v7, Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;->UNKNOWN_OBJ:Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;

    const/4 v9, 0x5

    new-array v9, v9, [Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;

    aput-object v0, v9, v2

    aput-object v1, v9, v4

    aput-object v3, v9, v6

    aput-object v5, v9, v8

    aput-object v7, v9, v10

    .line 24
    sput-object v9, Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;->ENUM$VALUES:[Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 24
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;->ENUM$VALUES:[Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
