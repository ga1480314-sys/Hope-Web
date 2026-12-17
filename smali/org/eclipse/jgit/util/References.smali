###### Class org.eclipse.jgit.util.References (org.eclipse.jgit.util.References)
.class public interface abstract Lorg/eclipse/jgit/util/References;
.super Ljava/lang/Object;
.source "References.java"


# direct methods
.method public static isSameObject(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;TT;)Z"
        }
    .end annotation

    if-ne p0, p1, :cond_4

    const/4 p0, 0x1

    return p0

    :cond_4
    const/4 p0, 0x0

    return p0
.end method
