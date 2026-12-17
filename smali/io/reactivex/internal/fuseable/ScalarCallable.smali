###### Class io.reactivex.internal.fuseable.ScalarCallable (io.reactivex.internal.fuseable.ScalarCallable)
.class public interface abstract Lio/reactivex/internal/fuseable/ScalarCallable;
.super Ljava/lang/Object;
.source "ScalarCallable.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "TT;>;"
    }
.end annotation


# virtual methods
.method public abstract call()Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation
.end method
