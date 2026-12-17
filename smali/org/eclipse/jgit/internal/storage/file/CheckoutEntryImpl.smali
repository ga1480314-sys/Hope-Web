###### Class org.eclipse.jgit.internal.storage.file.CheckoutEntryImpl (org.eclipse.jgit.internal.storage.file.CheckoutEntryImpl)
.class public Lorg/eclipse/jgit/internal/storage/file/CheckoutEntryImpl;
.super Ljava/lang/Object;
.source "CheckoutEntryImpl.java"

# interfaces
.implements Lorg/eclipse/jgit/lib/CheckoutEntry;


# static fields
.field static final CHECKOUT_MOVING_FROM:Ljava/lang/String; = "checkout: moving from "


# instance fields
.field private from:Ljava/lang/String;

.field private to:Ljava/lang/String;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/lib/ReflogEntry;)V
    .registers 5

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/ReflogEntry;->getComment()Ljava/lang/String;

    move-result-object p1

    const-string v0, " to "

    const/16 v1, 0x16

    .line 29
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v0

    .line 30
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    .line 31
    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/CheckoutEntryImpl;->from:Ljava/lang/String;

    add-int/lit8 v0, v0, 0x4

    .line 32
    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/CheckoutEntryImpl;->to:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getFromBranch()Ljava/lang/String;
    .registers 2

    .line 38
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/CheckoutEntryImpl;->from:Ljava/lang/String;

    return-object v0
.end method

.method public getToBranch()Ljava/lang/String;
    .registers 2

    .line 44
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/CheckoutEntryImpl;->to:Ljava/lang/String;

    return-object v0
.end method
