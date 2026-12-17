###### Class org.eclipse.jgit.ignore.IMatcher (org.eclipse.jgit.ignore.IMatcher)
.class public interface abstract Lorg/eclipse/jgit/ignore/IMatcher;
.super Ljava/lang/Object;
.source "IMatcher.java"


# static fields
.field public static final NO_MATCH:Lorg/eclipse/jgit/ignore/IMatcher;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 26
    new-instance v0, Lorg/eclipse/jgit/ignore/IMatcher$1;

    invoke-direct {v0}, Lorg/eclipse/jgit/ignore/IMatcher$1;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/ignore/IMatcher;->NO_MATCH:Lorg/eclipse/jgit/ignore/IMatcher;

    return-void
.end method

.method public static createPathMatcher(Ljava/lang/String;Z)Lorg/eclipse/jgit/ignore/IMatcher;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/InvalidPatternException;
        }
    .end annotation

    const/16 v0, 0x2f

    .line 56
    invoke-static {v0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v0

    .line 55
    invoke-static {p0, v0, p1}, Lorg/eclipse/jgit/ignore/internal/PathMatcher;->createPathMatcher(Ljava/lang/String;Ljava/lang/Character;Z)Lorg/eclipse/jgit/ignore/IMatcher;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public abstract matches(Ljava/lang/String;II)Z
.end method

.method public abstract matches(Ljava/lang/String;ZZ)Z
.end method

###### Class org.eclipse.jgit.ignore.IMatcher.AnonymousClass1 (org.eclipse.jgit.ignore.IMatcher$1)
.class Lorg/eclipse/jgit/ignore/IMatcher$1;
.super Ljava/lang/Object;
.source "IMatcher.java"

# interfaces
.implements Lorg/eclipse/jgit/ignore/IMatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/ignore/IMatcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public matches(Ljava/lang/String;II)Z
    .registers 4

    const/4 p1, 0x0

    return p1
.end method

.method public matches(Ljava/lang/String;ZZ)Z
    .registers 4

    const/4 p1, 0x0

    return p1
.end method
