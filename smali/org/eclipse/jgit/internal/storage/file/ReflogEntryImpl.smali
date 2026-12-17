###### Class org.eclipse.jgit.internal.storage.file.ReflogEntryImpl (org.eclipse.jgit.internal.storage.file.ReflogEntryImpl)
.class public Lorg/eclipse/jgit/internal/storage/file/ReflogEntryImpl;
.super Ljava/lang/Object;
.source "ReflogEntryImpl.java"

# interfaces
.implements Ljava/io/Serializable;
.implements Lorg/eclipse/jgit/lib/ReflogEntry;


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private comment:Ljava/lang/String;

.field private newId:Lorg/eclipse/jgit/lib/ObjectId;

.field private oldId:Lorg/eclipse/jgit/lib/ObjectId;

.field private who:Lorg/eclipse/jgit/lib/PersonIdent;


# direct methods
.method constructor <init>([BI)V
    .registers 5

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    invoke-static {p1, p2}, Lorg/eclipse/jgit/lib/ObjectId;->fromString([BI)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ReflogEntryImpl;->oldId:Lorg/eclipse/jgit/lib/ObjectId;

    add-int/lit8 p2, p2, 0x28

    add-int/lit8 v0, p2, 0x1

    .line 41
    aget-byte p2, p1, p2

    const/16 v1, 0x20

    if-ne p2, v1, :cond_50

    .line 44
    invoke-static {p1, v0}, Lorg/eclipse/jgit/lib/ObjectId;->fromString([BI)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p2

    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/ReflogEntryImpl;->newId:Lorg/eclipse/jgit/lib/ObjectId;

    add-int/lit8 v0, v0, 0x28

    add-int/lit8 p2, v0, 0x1

    .line 46
    aget-byte v0, p1, v0

    if-ne v0, v1, :cond_44

    .line 50
    invoke-static {p1, p2}, Lorg/eclipse/jgit/util/RawParseUtils;->parsePersonIdentOnly([BI)Lorg/eclipse/jgit/lib/PersonIdent;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ReflogEntryImpl;->who:Lorg/eclipse/jgit/lib/PersonIdent;

    const/16 v0, 0x9

    .line 51
    invoke-static {p1, p2, v0}, Lorg/eclipse/jgit/util/RawParseUtils;->next([BIC)I

    move-result p2

    .line 52
    array-length v0, p1

    const-string v1, ""

    if-lt p2, v0, :cond_35

    .line 53
    iput-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/ReflogEntryImpl;->comment:Ljava/lang/String;

    goto :goto_43

    .line 55
    :cond_35
    invoke-static {p1, p2}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result v0

    if-le v0, p2, :cond_41

    add-int/lit8 v0, v0, -0x1

    .line 56
    invoke-static {p1, p2, v0}, Lorg/eclipse/jgit/util/RawParseUtils;->decode([BII)Ljava/lang/String;

    move-result-object v1

    :cond_41
    iput-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/ReflogEntryImpl;->comment:Ljava/lang/String;

    :goto_43
    return-void

    .line 47
    :cond_44
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 48
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->rawLogMessageDoesNotParseAsLogEntry:Ljava/lang/String;

    .line 47
    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 42
    :cond_50
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 43
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->rawLogMessageDoesNotParseAsLogEntry:Ljava/lang/String;

    .line 42
    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public getComment()Ljava/lang/String;
    .registers 2

    .line 93
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ReflogEntryImpl;->comment:Ljava/lang/String;

    return-object v0
.end method

.method public getNewId()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2

    .line 75
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ReflogEntryImpl;->newId:Lorg/eclipse/jgit/lib/ObjectId;

    return-object v0
.end method

.method public getOldId()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2

    .line 66
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ReflogEntryImpl;->oldId:Lorg/eclipse/jgit/lib/ObjectId;

    return-object v0
.end method

.method public getWho()Lorg/eclipse/jgit/lib/PersonIdent;
    .registers 2

    .line 84
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ReflogEntryImpl;->who:Lorg/eclipse/jgit/lib/PersonIdent;

    return-object v0
.end method

.method public parseCheckout()Lorg/eclipse/jgit/lib/CheckoutEntry;
    .registers 3

    .line 110
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/ReflogEntryImpl;->getComment()Ljava/lang/String;

    move-result-object v0

    const-string v1, "checkout: moving from "

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 111
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/CheckoutEntryImpl;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/internal/storage/file/CheckoutEntryImpl;-><init>(Lorg/eclipse/jgit/lib/ReflogEntry;)V

    return-object v0

    :cond_12
    const/4 v0, 0x0

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 100
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Entry["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/ReflogEntryImpl;->oldId:Lorg/eclipse/jgit/lib/ObjectId;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/ReflogEntryImpl;->newId:Lorg/eclipse/jgit/lib/ObjectId;

    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/ReflogEntryImpl;->getWho()Lorg/eclipse/jgit/lib/PersonIdent;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 101
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/ReflogEntryImpl;->getComment()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 100
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
