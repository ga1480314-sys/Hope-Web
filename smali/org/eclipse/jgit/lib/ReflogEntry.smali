###### Class org.eclipse.jgit.lib.ReflogEntry (org.eclipse.jgit.lib.ReflogEntry)
.class public interface abstract Lorg/eclipse/jgit/lib/ReflogEntry;
.super Ljava/lang/Object;
.source "ReflogEntry.java"


# static fields
.field public static final PREFIX_CREATED:Ljava/lang/String; = "created"

.field public static final PREFIX_FAST_FORWARD:Ljava/lang/String; = "fast-forward"

.field public static final PREFIX_FORCED_UPDATE:Ljava/lang/String; = "forced-update"


# virtual methods
.method public abstract getComment()Ljava/lang/String;
.end method

.method public abstract getNewId()Lorg/eclipse/jgit/lib/ObjectId;
.end method

.method public abstract getOldId()Lorg/eclipse/jgit/lib/ObjectId;
.end method

.method public abstract getWho()Lorg/eclipse/jgit/lib/PersonIdent;
.end method

.method public abstract parseCheckout()Lorg/eclipse/jgit/lib/CheckoutEntry;
.end method
