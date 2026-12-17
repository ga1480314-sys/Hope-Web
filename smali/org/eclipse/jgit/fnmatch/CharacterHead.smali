###### Class org.eclipse.jgit.fnmatch.CharacterHead (org.eclipse.jgit.fnmatch.CharacterHead)
.class final Lorg/eclipse/jgit/fnmatch/CharacterHead;
.super Lorg/eclipse/jgit/fnmatch/AbstractHead;
.source "CharacterHead.java"


# instance fields
.field private final expectedCharacter:C


# direct methods
.method constructor <init>(C)V
    .registers 3

    const/4 v0, 0x0

    .line 23
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/fnmatch/AbstractHead;-><init>(Z)V

    .line 24
    iput-char p1, p0, Lorg/eclipse/jgit/fnmatch/CharacterHead;->expectedCharacter:C

    return-void
.end method


# virtual methods
.method protected final matches(C)Z
    .registers 3

    .line 30
    iget-char v0, p0, Lorg/eclipse/jgit/fnmatch/CharacterHead;->expectedCharacter:C

    if-ne p1, v0, :cond_6

    const/4 p1, 0x1

    return p1

    :cond_6
    const/4 p1, 0x0

    return p1
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    .line 36
    iget-char v0, p0, Lorg/eclipse/jgit/fnmatch/CharacterHead;->expectedCharacter:C

    invoke-static {v0}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
