###### Class org.eclipse.jgit.revwalk.RevFlag (org.eclipse.jgit.revwalk.RevFlag)
.class public Lorg/eclipse/jgit/revwalk/RevFlag;
.super Ljava/lang/Object;
.source "RevFlag.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/revwalk/RevFlag$StaticRevFlag;
    }
.end annotation


# static fields
.field public static final SEEN:Lorg/eclipse/jgit/revwalk/RevFlag;

.field public static final UNINTERESTING:Lorg/eclipse/jgit/revwalk/RevFlag;


# instance fields
.field final mask:I

.field final name:Ljava/lang/String;

.field final walker:Lorg/eclipse/jgit/revwalk/RevWalk;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 34
    new-instance v0, Lorg/eclipse/jgit/revwalk/RevFlag$StaticRevFlag;

    const-string v1, "UNINTERESTING"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/revwalk/RevFlag$StaticRevFlag;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/eclipse/jgit/revwalk/RevFlag;->UNINTERESTING:Lorg/eclipse/jgit/revwalk/RevFlag;

    .line 47
    new-instance v0, Lorg/eclipse/jgit/revwalk/RevFlag$StaticRevFlag;

    const-string v1, "SEEN"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/revwalk/RevFlag$StaticRevFlag;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/eclipse/jgit/revwalk/RevFlag;->SEEN:Lorg/eclipse/jgit/revwalk/RevFlag;

    return-void
.end method

.method constructor <init>(Lorg/eclipse/jgit/revwalk/RevWalk;Ljava/lang/String;I)V
    .registers 4

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/RevFlag;->walker:Lorg/eclipse/jgit/revwalk/RevWalk;

    .line 57
    iput-object p2, p0, Lorg/eclipse/jgit/revwalk/RevFlag;->name:Ljava/lang/String;

    .line 58
    iput p3, p0, Lorg/eclipse/jgit/revwalk/RevFlag;->mask:I

    return-void
.end method


# virtual methods
.method public getRevWalk()Lorg/eclipse/jgit/revwalk/RevWalk;
    .registers 2

    .line 67
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevFlag;->walker:Lorg/eclipse/jgit/revwalk/RevWalk;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    .line 73
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevFlag;->name:Ljava/lang/String;

    return-object v0
.end method

###### Class org.eclipse.jgit.revwalk.RevFlag.StaticRevFlag (org.eclipse.jgit.revwalk.RevFlag$StaticRevFlag)
.class Lorg/eclipse/jgit/revwalk/RevFlag$StaticRevFlag;
.super Lorg/eclipse/jgit/revwalk/RevFlag;
.source "RevFlag.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/revwalk/RevFlag;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "StaticRevFlag"
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 4

    const/4 v0, 0x0

    .line 78
    invoke-direct {p0, v0, p1, p2}, Lorg/eclipse/jgit/revwalk/RevFlag;-><init>(Lorg/eclipse/jgit/revwalk/RevWalk;Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public getRevWalk()Lorg/eclipse/jgit/revwalk/RevWalk;
    .registers 6

    .line 83
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    .line 84
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->isAStaticFlagAndHasNorevWalkInstance:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/RevFlag$StaticRevFlag;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    .line 83
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
