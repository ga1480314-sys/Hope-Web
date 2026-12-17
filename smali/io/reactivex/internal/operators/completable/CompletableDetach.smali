###### Class io.reactivex.internal.operators.completable.CompletableDetach (io.reactivex.internal.operators.completable.CompletableDetach)
.class public final Lio/reactivex/internal/operators/completable/CompletableDetach;
.super Lio/reactivex/Completable;
.source "CompletableDetach.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/reactivex/internal/operators/completable/CompletableDetach$DetachCompletableObserver;
    }
.end annotation


# instance fields
.field final source:Lio/reactivex/CompletableSource;


# direct methods
.method public constructor <init>(Lio/reactivex/CompletableSource;)V
    .registers 2

    .line 29
    invoke-direct {p0}, Lio/reactivex/Completable;-><init>()V

    .line 30
    iput-object p1, p0, Lio/reactivex/internal/operators/completable/CompletableDetach;->source:Lio/reactivex/CompletableSource;

    return-void
.end method


# virtual methods
.method protected subscribeActual(Lio/reactivex/CompletableObserver;)V
    .registers 4

    .line 35
    iget-object v0, p0, Lio/reactivex/internal/operators/completable/CompletableDetach;->source:Lio/reactivex/CompletableSource;

    new-instance v1, Lio/reactivex/internal/operators/completable/CompletableDetach$DetachCompletableObserver;

    invoke-direct {v1, p1}, Lio/reactivex/internal/operators/completable/CompletableDetach$DetachCompletableObserver;-><init>(Lio/reactivex/CompletableObserver;)V

    invoke-interface {v0, v1}, Lio/reactivex/CompletableSource;->subscribe(Lio/reactivex/CompletableObserver;)V

    return-void
.end method

###### Class io.reactivex.internal.operators.completable.CompletableDetach.DetachCompletableObserver (io.reactivex.internal.operators.completable.CompletableDetach$DetachCompletableObserver)
.class final Lio/reactivex/internal/operators/completable/CompletableDetach$DetachCompletableObserver;
.super Ljava/lang/Object;
.source "CompletableDetach.java"

# interfaces
.implements Lio/reactivex/CompletableObserver;
.implements Lio/reactivex/disposables/Disposable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/reactivex/internal/operators/completable/CompletableDetach;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "DetachCompletableObserver"
.end annotation


# instance fields
.field downstream:Lio/reactivex/CompletableObserver;

.field upstream:Lio/reactivex/disposables/Disposable;


# direct methods
.method constructor <init>(Lio/reactivex/CompletableObserver;)V
    .registers 2

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    iput-object p1, p0, Lio/reactivex/internal/operators/completable/CompletableDetach$DetachCompletableObserver;->downstream:Lio/reactivex/CompletableObserver;

    return-void
.end method


# virtual methods
.method public dispose()V
    .registers 2

    const/4 v0, 0x0

    .line 50
    iput-object v0, p0, Lio/reactivex/internal/operators/completable/CompletableDetach$DetachCompletableObserver;->downstream:Lio/reactivex/CompletableObserver;

    .line 51
    iget-object v0, p0, Lio/reactivex/internal/operators/completable/CompletableDetach$DetachCompletableObserver;->upstream:Lio/reactivex/disposables/Disposable;

    invoke-interface {v0}, Lio/reactivex/disposables/Disposable;->dispose()V

    .line 52
    sget-object v0, Lio/reactivex/internal/disposables/DisposableHelper;->DISPOSED:Lio/reactivex/internal/disposables/DisposableHelper;

    iput-object v0, p0, Lio/reactivex/internal/operators/completable/CompletableDetach$DetachCompletableObserver;->upstream:Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method public isDisposed()Z
    .registers 2

    .line 57
    iget-object v0, p0, Lio/reactivex/internal/operators/completable/CompletableDetach$DetachCompletableObserver;->upstream:Lio/reactivex/disposables/Disposable;

    invoke-interface {v0}, Lio/reactivex/disposables/Disposable;->isDisposed()Z

    move-result v0

    return v0
.end method

.method public onComplete()V
    .registers 3

    .line 81
    sget-object v0, Lio/reactivex/internal/disposables/DisposableHelper;->DISPOSED:Lio/reactivex/internal/disposables/DisposableHelper;

    iput-object v0, p0, Lio/reactivex/internal/operators/completable/CompletableDetach$DetachCompletableObserver;->upstream:Lio/reactivex/disposables/Disposable;

    .line 82
    iget-object v0, p0, Lio/reactivex/internal/operators/completable/CompletableDetach$DetachCompletableObserver;->downstream:Lio/reactivex/CompletableObserver;

    if-eqz v0, :cond_e

    const/4 v1, 0x0

    .line 84
    iput-object v1, p0, Lio/reactivex/internal/operators/completable/CompletableDetach$DetachCompletableObserver;->downstream:Lio/reactivex/CompletableObserver;

    .line 85
    invoke-interface {v0}, Lio/reactivex/CompletableObserver;->onComplete()V

    :cond_e
    return-void
.end method

.method public onError(Ljava/lang/Throwable;)V
    .registers 4

    .line 71
    sget-object v0, Lio/reactivex/internal/disposables/DisposableHelper;->DISPOSED:Lio/reactivex/internal/disposables/DisposableHelper;

    iput-object v0, p0, Lio/reactivex/internal/operators/completable/CompletableDetach$DetachCompletableObserver;->upstream:Lio/reactivex/disposables/Disposable;

    .line 72
    iget-object v0, p0, Lio/reactivex/internal/operators/completable/CompletableDetach$DetachCompletableObserver;->downstream:Lio/reactivex/CompletableObserver;

    if-eqz v0, :cond_e

    const/4 v1, 0x0

    .line 74
    iput-object v1, p0, Lio/reactivex/internal/operators/completable/CompletableDetach$DetachCompletableObserver;->downstream:Lio/reactivex/CompletableObserver;

    .line 75
    invoke-interface {v0, p1}, Lio/reactivex/CompletableObserver;->onError(Ljava/lang/Throwable;)V

    :cond_e
    return-void
.end method

.method public onSubscribe(Lio/reactivex/disposables/Disposable;)V
    .registers 3

    .line 62
    iget-object v0, p0, Lio/reactivex/internal/operators/completable/CompletableDetach$DetachCompletableObserver;->upstream:Lio/reactivex/disposables/Disposable;

    invoke-static {v0, p1}, Lio/reactivex/internal/disposables/DisposableHelper;->validate(Lio/reactivex/disposables/Disposable;Lio/reactivex/disposables/Disposable;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 63
    iput-object p1, p0, Lio/reactivex/internal/operators/completable/CompletableDetach$DetachCompletableObserver;->upstream:Lio/reactivex/disposables/Disposable;

    .line 65
    iget-object p1, p0, Lio/reactivex/internal/operators/completable/CompletableDetach$DetachCompletableObserver;->downstream:Lio/reactivex/CompletableObserver;

    invoke-interface {p1, p0}, Lio/reactivex/CompletableObserver;->onSubscribe(Lio/reactivex/disposables/Disposable;)V

    :cond_f
    return-void
.end method
