###### Class org.eclipse.jgit.errors.NoMergeBaseException (org.eclipse.jgit.errors.NoMergeBaseException)
.class public Lorg/eclipse/jgit/errors/NoMergeBaseException;
.super Ljava/io/IOException;
.source "NoMergeBaseException.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/errors/NoMergeBaseException$MergeBaseFailureReason;
    }
.end annotation


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private reason:Lorg/eclipse/jgit/errors/NoMergeBaseException$MergeBaseFailureReason;


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/errors/NoMergeBaseException$MergeBaseFailureReason;Ljava/lang/String;)V
    .registers 7

    .line 64
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->noMergeBase:Ljava/lang/String;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    .line 65
    invoke-virtual {p1}, Lorg/eclipse/jgit/errors/NoMergeBaseException$MergeBaseFailureReason;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x1

    aput-object p2, v1, v2

    .line 64
    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 66
    iput-object p1, p0, Lorg/eclipse/jgit/errors/NoMergeBaseException;->reason:Lorg/eclipse/jgit/errors/NoMergeBaseException$MergeBaseFailureReason;

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/errors/NoMergeBaseException$MergeBaseFailureReason;Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 8

    .line 81
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->noMergeBase:Ljava/lang/String;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    .line 82
    invoke-virtual {p1}, Lorg/eclipse/jgit/errors/NoMergeBaseException$MergeBaseFailureReason;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x1

    aput-object p2, v1, v2

    .line 81
    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 83
    iput-object p1, p0, Lorg/eclipse/jgit/errors/NoMergeBaseException;->reason:Lorg/eclipse/jgit/errors/NoMergeBaseException$MergeBaseFailureReason;

    .line 84
    invoke-virtual {p0, p3}, Lorg/eclipse/jgit/errors/NoMergeBaseException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    return-void
.end method


# virtual methods
.method public getReason()Lorg/eclipse/jgit/errors/NoMergeBaseException$MergeBaseFailureReason;
    .registers 2

    .line 93
    iget-object v0, p0, Lorg/eclipse/jgit/errors/NoMergeBaseException;->reason:Lorg/eclipse/jgit/errors/NoMergeBaseException$MergeBaseFailureReason;

    return-object v0
.end method

###### Class org.eclipse.jgit.errors.NoMergeBaseException.MergeBaseFailureReason (org.eclipse.jgit.errors.NoMergeBaseException$MergeBaseFailureReason)
.class public final enum Lorg/eclipse/jgit/errors/NoMergeBaseException$MergeBaseFailureReason;
.super Ljava/lang/Enum;
.source "NoMergeBaseException.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/errors/NoMergeBaseException;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "MergeBaseFailureReason"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/errors/NoMergeBaseException$MergeBaseFailureReason;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum CONFLICTS_DURING_MERGE_BASE_CALCULATION:Lorg/eclipse/jgit/errors/NoMergeBaseException$MergeBaseFailureReason;

.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/errors/NoMergeBaseException$MergeBaseFailureReason;

.field public static final enum MULTIPLE_MERGE_BASES_NOT_SUPPORTED:Lorg/eclipse/jgit/errors/NoMergeBaseException$MergeBaseFailureReason;

.field public static final enum TOO_MANY_MERGE_BASES:Lorg/eclipse/jgit/errors/NoMergeBaseException$MergeBaseFailureReason;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 34
    new-instance v0, Lorg/eclipse/jgit/errors/NoMergeBaseException$MergeBaseFailureReason;

    const-string v1, "MULTIPLE_MERGE_BASES_NOT_SUPPORTED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/errors/NoMergeBaseException$MergeBaseFailureReason;-><init>(Ljava/lang/String;I)V

    .line 39
    sput-object v0, Lorg/eclipse/jgit/errors/NoMergeBaseException$MergeBaseFailureReason;->MULTIPLE_MERGE_BASES_NOT_SUPPORTED:Lorg/eclipse/jgit/errors/NoMergeBaseException$MergeBaseFailureReason;

    .line 41
    new-instance v1, Lorg/eclipse/jgit/errors/NoMergeBaseException$MergeBaseFailureReason;

    const-string v3, "TOO_MANY_MERGE_BASES"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/errors/NoMergeBaseException$MergeBaseFailureReason;-><init>(Ljava/lang/String;I)V

    .line 44
    sput-object v1, Lorg/eclipse/jgit/errors/NoMergeBaseException$MergeBaseFailureReason;->TOO_MANY_MERGE_BASES:Lorg/eclipse/jgit/errors/NoMergeBaseException$MergeBaseFailureReason;

    .line 46
    new-instance v3, Lorg/eclipse/jgit/errors/NoMergeBaseException$MergeBaseFailureReason;

    const-string v5, "CONFLICTS_DURING_MERGE_BASE_CALCULATION"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/eclipse/jgit/errors/NoMergeBaseException$MergeBaseFailureReason;-><init>(Ljava/lang/String;I)V

    .line 51
    sput-object v3, Lorg/eclipse/jgit/errors/NoMergeBaseException$MergeBaseFailureReason;->CONFLICTS_DURING_MERGE_BASE_CALCULATION:Lorg/eclipse/jgit/errors/NoMergeBaseException$MergeBaseFailureReason;

    const/4 v5, 0x3

    new-array v5, v5, [Lorg/eclipse/jgit/errors/NoMergeBaseException$MergeBaseFailureReason;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    .line 33
    sput-object v5, Lorg/eclipse/jgit/errors/NoMergeBaseException$MergeBaseFailureReason;->ENUM$VALUES:[Lorg/eclipse/jgit/errors/NoMergeBaseException$MergeBaseFailureReason;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 33
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/errors/NoMergeBaseException$MergeBaseFailureReason;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/errors/NoMergeBaseException$MergeBaseFailureReason;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/errors/NoMergeBaseException$MergeBaseFailureReason;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/errors/NoMergeBaseException$MergeBaseFailureReason;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/errors/NoMergeBaseException$MergeBaseFailureReason;->ENUM$VALUES:[Lorg/eclipse/jgit/errors/NoMergeBaseException$MergeBaseFailureReason;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/errors/NoMergeBaseException$MergeBaseFailureReason;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
