###### Class org.eclipse.jgit.internal.fsck.FsckError (org.eclipse.jgit.internal.fsck.FsckError)
.class public Lorg/eclipse/jgit/internal/fsck/FsckError;
.super Ljava/lang/Object;
.source "FsckError.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/internal/fsck/FsckError$CorruptIndex;,
        Lorg/eclipse/jgit/internal/fsck/FsckError$CorruptObject;
    }
.end annotation


# instance fields
.field private final corruptIndices:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/internal/fsck/FsckError$CorruptIndex;",
            ">;"
        }
    .end annotation
.end field

.field private final corruptObjects:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/internal/fsck/FsckError$CorruptObject;",
            ">;"
        }
    .end annotation
.end field

.field private final missingObjects:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation
.end field

.field private final nonCommitHeads:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 95
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/fsck/FsckError;->corruptObjects:Ljava/util/Set;

    .line 97
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/fsck/FsckError;->missingObjects:Ljava/util/Set;

    .line 99
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/fsck/FsckError;->corruptIndices:Ljava/util/Set;

    .line 101
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/fsck/FsckError;->nonCommitHeads:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public getCorruptIndices()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/internal/fsck/FsckError$CorruptIndex;",
            ">;"
        }
    .end annotation

    .line 127
    iget-object v0, p0, Lorg/eclipse/jgit/internal/fsck/FsckError;->corruptIndices:Ljava/util/Set;

    return-object v0
.end method

.method public getCorruptObjects()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/internal/fsck/FsckError$CorruptObject;",
            ">;"
        }
    .end annotation

    .line 109
    iget-object v0, p0, Lorg/eclipse/jgit/internal/fsck/FsckError;->corruptObjects:Ljava/util/Set;

    return-object v0
.end method

.method public getMissingObjects()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation

    .line 118
    iget-object v0, p0, Lorg/eclipse/jgit/internal/fsck/FsckError;->missingObjects:Ljava/util/Set;

    return-object v0
.end method

.method public getNonCommitHeads()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 136
    iget-object v0, p0, Lorg/eclipse/jgit/internal/fsck/FsckError;->nonCommitHeads:Ljava/util/Set;

    return-object v0
.end method

###### Class org.eclipse.jgit.internal.fsck.FsckError.CorruptIndex (org.eclipse.jgit.internal.fsck.FsckError$CorruptIndex)
.class public Lorg/eclipse/jgit/internal/fsck/FsckError$CorruptIndex;
.super Ljava/lang/Object;
.source "FsckError.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/fsck/FsckError;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CorruptIndex"
.end annotation


# instance fields
.field errorType:Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;

.field fileName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;)V
    .registers 3

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 80
    iput-object p1, p0, Lorg/eclipse/jgit/internal/fsck/FsckError$CorruptIndex;->fileName:Ljava/lang/String;

    .line 81
    iput-object p2, p0, Lorg/eclipse/jgit/internal/fsck/FsckError$CorruptIndex;->errorType:Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;

    return-void
.end method


# virtual methods
.method public getErrorType()Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;
    .registers 2

    .line 91
    iget-object v0, p0, Lorg/eclipse/jgit/internal/fsck/FsckError$CorruptIndex;->errorType:Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;

    return-object v0
.end method

.method public getFileName()Ljava/lang/String;
    .registers 2

    .line 86
    iget-object v0, p0, Lorg/eclipse/jgit/internal/fsck/FsckError$CorruptIndex;->fileName:Ljava/lang/String;

    return-object v0
.end method

###### Class org.eclipse.jgit.internal.fsck.FsckError.CorruptObject (org.eclipse.jgit.internal.fsck.FsckError$CorruptObject)
.class public Lorg/eclipse/jgit/internal/fsck/FsckError$CorruptObject;
.super Ljava/lang/Object;
.source "FsckError.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/fsck/FsckError;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CorruptObject"
.end annotation


# instance fields
.field final errorType:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation
.end field

.field final id:Lorg/eclipse/jgit/lib/ObjectId;

.field final type:I


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/lib/ObjectId;ILorg/eclipse/jgit/lib/ObjectChecker$ErrorType;)V
    .registers 4
    .param p3    # Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    iput-object p1, p0, Lorg/eclipse/jgit/internal/fsck/FsckError$CorruptObject;->id:Lorg/eclipse/jgit/lib/ObjectId;

    .line 45
    iput p2, p0, Lorg/eclipse/jgit/internal/fsck/FsckError$CorruptObject;->type:I

    .line 46
    iput-object p3, p0, Lorg/eclipse/jgit/internal/fsck/FsckError$CorruptObject;->errorType:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    return-void
.end method


# virtual methods
.method public getErrorType()Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;
    .registers 2
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 62
    iget-object v0, p0, Lorg/eclipse/jgit/internal/fsck/FsckError$CorruptObject;->errorType:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    return-object v0
.end method

.method public getId()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2

    .line 51
    iget-object v0, p0, Lorg/eclipse/jgit/internal/fsck/FsckError$CorruptObject;->id:Lorg/eclipse/jgit/lib/ObjectId;

    return-object v0
.end method

.method public getType()I
    .registers 2

    .line 56
    iget v0, p0, Lorg/eclipse/jgit/internal/fsck/FsckError$CorruptObject;->type:I

    return v0
.end method
