###### Class textwarrior.common.SearchStrategy (textwarrior.common.SearchStrategy)
.class public interface abstract Ltextwarrior/common/SearchStrategy;
.super Ljava/lang/Object;
.source "SearchStrategy.java"


# virtual methods
.method public abstract find(Ltextwarrior/common/DocumentProvider;Ljava/lang/String;IIZZ)I
.end method

.method public abstract findBackwards(Ltextwarrior/common/DocumentProvider;Ljava/lang/String;IIZZ)I
.end method

.method public abstract getProgress()I
.end method

.method public abstract replaceAll(Ltextwarrior/common/DocumentProvider;Ljava/lang/String;Ljava/lang/String;IZZ)Ltextwarrior/common/Pair;
.end method

.method public abstract wrappedFind(Ltextwarrior/common/DocumentProvider;Ljava/lang/String;IZZ)I
.end method

.method public abstract wrappedFindBackwards(Ltextwarrior/common/DocumentProvider;Ljava/lang/String;IZZ)I
.end method
