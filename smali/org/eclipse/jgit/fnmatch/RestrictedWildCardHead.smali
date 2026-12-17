###### Class org.eclipse.jgit.fnmatch.RestrictedWildCardHead (org.eclipse.jgit.fnmatch.RestrictedWildCardHead)
.class final Lorg/eclipse/jgit/fnmatch/RestrictedWildCardHead;
.super Lorg/eclipse/jgit/fnmatch/AbstractHead;
.source "RestrictedWildCardHead.java"


# instance fields
.field private final excludedCharacter:C


# direct methods
.method constructor <init>(CZ)V
    .registers 3

    .line 17
    invoke-direct {p0, p2}, Lorg/eclipse/jgit/fnmatch/AbstractHead;-><init>(Z)V

    .line 18
    iput-char p1, p0, Lorg/eclipse/jgit/fnmatch/RestrictedWildCardHead;->excludedCharacter:C

    return-void
.end method


# virtual methods
.method protected final matches(C)Z
    .registers 3

    .line 24
    iget-char v0, p0, Lorg/eclipse/jgit/fnmatch/RestrictedWildCardHead;->excludedCharacter:C

    if-eq p1, v0, :cond_6

    const/4 p1, 0x1

    return p1

    :cond_6
    const/4 p1, 0x0

    return p1
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    .line 30
    invoke-virtual {p0}, Lorg/eclipse/jgit/fnmatch/RestrictedWildCardHead;->isStar()Z

    move-result v0

    if-eqz v0, :cond_9

    const-string v0, "*"

    goto :goto_b

    :cond_9
    const-string v0, "?"

    :goto_b
    return-object v0
.end method
