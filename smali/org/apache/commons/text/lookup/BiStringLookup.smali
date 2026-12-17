###### Class org.apache.commons.text.lookup.BiStringLookup (org.apache.commons.text.lookup.BiStringLookup)
.class public interface abstract Lorg/apache/commons/text/lookup/BiStringLookup;
.super Ljava/lang/Object;
.source "BiStringLookup.java"

# interfaces
.implements Lorg/apache/commons/text/lookup/StringLookup;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<U:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lorg/apache/commons/text/lookup/StringLookup;"
    }
.end annotation

.annotation runtime Ljava/lang/FunctionalInterface;
.end annotation


# virtual methods
.method public lookup(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "TU;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 72
    invoke-interface {p0, p1}, Lorg/apache/commons/text/lookup/BiStringLookup;->lookup(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
