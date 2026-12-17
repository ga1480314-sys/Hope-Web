###### Class textwarrior.common.FindThread (textwarrior.common.FindThread)
.class public Ltextwarrior/common/FindThread;
.super Ljava/lang/Thread;
.source "FindThread.java"

# interfaces
.implements Ltextwarrior/common/ProgressSource;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ltextwarrior/common/FindThread$FindResults;
    }
.end annotation


# static fields
.field private static final MAX_PROGRESS:I = 0x64


# instance fields
.field private final FINDER:Ltextwarrior/common/SearchStrategy;

.field private _docSize:I

.field protected _isCaseSensitive:Z

.field protected _isDone:Z

.field protected _isWholeWord:Z

.field protected _progressObservers:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector<",
            "Ltextwarrior/common/ProgressObserver;",
            ">;"
        }
    .end annotation
.end field

.field protected _replacementText:Ljava/lang/String;

.field protected _requestCode:I

.field protected _results:Ltextwarrior/common/FindThread$FindResults;

.field protected _searchText:Ljava/lang/String;

.field protected _src:Ltextwarrior/common/DocumentProvider;

.field protected _start:I


# direct methods
.method private constructor <init>(ILtextwarrior/common/DocumentProvider;Ljava/lang/String;IZZ)V
    .registers 8

    .line 39
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    .line 22
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Ltextwarrior/common/FindThread;->_progressObservers:Ljava/util/Vector;

    .line 25
    new-instance v0, Ltextwarrior/common/LinearSearchStrategy;

    invoke-direct {v0}, Ltextwarrior/common/LinearSearchStrategy;-><init>()V

    iput-object v0, p0, Ltextwarrior/common/FindThread;->FINDER:Ltextwarrior/common/SearchStrategy;

    const/4 v0, 0x0

    .line 120
    iput v0, p0, Ltextwarrior/common/FindThread;->_docSize:I

    .line 180
    iput-boolean v0, p0, Ltextwarrior/common/FindThread;->_isDone:Z

    .line 40
    iput p1, p0, Ltextwarrior/common/FindThread;->_requestCode:I

    .line 41
    iput-object p2, p0, Ltextwarrior/common/FindThread;->_src:Ltextwarrior/common/DocumentProvider;

    .line 42
    iput p4, p0, Ltextwarrior/common/FindThread;->_start:I

    .line 43
    iput-object p3, p0, Ltextwarrior/common/FindThread;->_searchText:Ljava/lang/String;

    .line 44
    iput-boolean p5, p0, Ltextwarrior/common/FindThread;->_isCaseSensitive:Z

    .line 45
    iput-boolean p6, p0, Ltextwarrior/common/FindThread;->_isWholeWord:Z

    .line 46
    invoke-virtual {p2}, Ltextwarrior/common/DocumentProvider;->docLength()I

    move-result p1

    iput p1, p0, Ltextwarrior/common/FindThread;->_docSize:I

    return-void
.end method

.method private constructor <init>(ILtextwarrior/common/DocumentProvider;Ljava/lang/String;Ljava/lang/String;IZZ)V
    .registers 9

    .line 64
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    .line 22
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Ltextwarrior/common/FindThread;->_progressObservers:Ljava/util/Vector;

    .line 25
    new-instance v0, Ltextwarrior/common/LinearSearchStrategy;

    invoke-direct {v0}, Ltextwarrior/common/LinearSearchStrategy;-><init>()V

    iput-object v0, p0, Ltextwarrior/common/FindThread;->FINDER:Ltextwarrior/common/SearchStrategy;

    const/4 v0, 0x0

    .line 120
    iput v0, p0, Ltextwarrior/common/FindThread;->_docSize:I

    .line 180
    iput-boolean v0, p0, Ltextwarrior/common/FindThread;->_isDone:Z

    .line 65
    iput p1, p0, Ltextwarrior/common/FindThread;->_requestCode:I

    .line 66
    iput-object p2, p0, Ltextwarrior/common/FindThread;->_src:Ltextwarrior/common/DocumentProvider;

    .line 67
    iput p5, p0, Ltextwarrior/common/FindThread;->_start:I

    .line 68
    iput-object p3, p0, Ltextwarrior/common/FindThread;->_searchText:Ljava/lang/String;

    .line 69
    iput-object p4, p0, Ltextwarrior/common/FindThread;->_replacementText:Ljava/lang/String;

    .line 70
    iput-boolean p6, p0, Ltextwarrior/common/FindThread;->_isCaseSensitive:Z

    .line 71
    iput-boolean p7, p0, Ltextwarrior/common/FindThread;->_isWholeWord:Z

    .line 72
    invoke-virtual {p2}, Ltextwarrior/common/DocumentProvider;->docLength()I

    move-result p1

    iput p1, p0, Ltextwarrior/common/FindThread;->_docSize:I

    return-void
.end method

.method public static createFindThread(Ltextwarrior/common/DocumentProvider;Ljava/lang/String;IZZZ)Ltextwarrior/common/FindThread;
    .registers 13

    if-eqz p3, :cond_4

    const/4 p3, 0x4

    goto :goto_6

    :cond_4
    const/16 p3, 0x8

    :goto_6
    move v1, p3

    .line 33
    new-instance p3, Ltextwarrior/common/FindThread;

    move-object v0, p3

    move-object v2, p0

    move-object v3, p1

    move v4, p2

    move v5, p4

    move v6, p5

    invoke-direct/range {v0 .. v6}, Ltextwarrior/common/FindThread;-><init>(ILtextwarrior/common/DocumentProvider;Ljava/lang/String;IZZ)V

    return-object p3
.end method

.method public static createReplaceAllThread(Ltextwarrior/common/DocumentProvider;Ljava/lang/String;Ljava/lang/String;IZZ)Ltextwarrior/common/FindThread;
    .registers 15

    .line 52
    new-instance v8, Ltextwarrior/common/FindThread;

    const/16 v1, 0x10

    move-object v0, v8

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move v5, p3

    move v6, p4

    move v7, p5

    invoke-direct/range {v0 .. v7}, Ltextwarrior/common/FindThread;-><init>(ILtextwarrior/common/DocumentProvider;Ljava/lang/String;Ljava/lang/String;IZZ)V

    return-object v8
.end method


# virtual methods
.method public final forceStop()V
    .registers 1

    return-void
.end method

.method public final getCurrent()I
    .registers 5

    .line 134
    iget v0, p0, Ltextwarrior/common/FindThread;->_docSize:I

    if-nez v0, :cond_7

    const-wide/16 v0, 0x0

    goto :goto_12

    .line 135
    :cond_7
    iget-object v0, p0, Ltextwarrior/common/FindThread;->FINDER:Ltextwarrior/common/SearchStrategy;

    invoke-interface {v0}, Ltextwarrior/common/SearchStrategy;->getProgress()I

    move-result v0

    int-to-double v0, v0

    iget v2, p0, Ltextwarrior/common/FindThread;->_docSize:I

    int-to-double v2, v2

    div-double/2addr v0, v2

    :goto_12
    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    mul-double/2addr v0, v2

    double-to-int v0, v0

    return v0
.end method

.method public final getMax()I
    .registers 2

    const/16 v0, 0x64

    return v0
.end method

.method public final getMin()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final getRequestCode()I
    .registers 2

    .line 167
    iget v0, p0, Ltextwarrior/common/FindThread;->_requestCode:I

    return v0
.end method

.method public final getResults()Ltextwarrior/common/FindThread$FindResults;
    .registers 2

    .line 171
    iget-object v0, p0, Ltextwarrior/common/FindThread;->_results:Ltextwarrior/common/FindThread$FindResults;

    return-object v0
.end method

.method public final isDone()Z
    .registers 2

    .line 146
    iget-boolean v0, p0, Ltextwarrior/common/FindThread;->_isDone:Z

    return v0
.end method

.method protected declared-synchronized notifyComplete(Ljava/lang/Object;)V
    .registers 5

    monitor-enter p0

    const/4 v0, 0x1

    .line 160
    :try_start_2
    iput-boolean v0, p0, Ltextwarrior/common/FindThread;->_isDone:Z

    .line 161
    iget-object v0, p0, Ltextwarrior/common/FindThread;->_progressObservers:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ltextwarrior/common/ProgressObserver;

    .line 162
    iget v2, p0, Ltextwarrior/common/FindThread;->_requestCode:I

    invoke-interface {v1, v2, p1}, Ltextwarrior/common/ProgressObserver;->onComplete(ILjava/lang/Object;)V
    :try_end_1b
    .catchall {:try_start_2 .. :try_end_1b} :catchall_1e

    goto :goto_a

    .line 164
    :cond_1c
    monitor-exit p0

    return-void

    :catchall_1e
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public final declared-synchronized registerObserver(Ltextwarrior/common/ProgressObserver;)V
    .registers 3

    monitor-enter p0

    .line 151
    :try_start_1
    iget-object v0, p0, Ltextwarrior/common/FindThread;->_progressObservers:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_8

    .line 152
    monitor-exit p0

    return-void

    :catchall_8
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public final declared-synchronized removeObservers()V
    .registers 2

    monitor-enter p0

    .line 156
    :try_start_1
    iget-object v0, p0, Ltextwarrior/common/FindThread;->_progressObservers:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->clear()V
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_8

    .line 157
    monitor-exit p0

    return-void

    :catchall_8
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public run()V
    .registers 10

    const/4 v0, 0x0

    .line 76
    iput-boolean v0, p0, Ltextwarrior/common/FindThread;->_isDone:Z

    .line 77
    new-instance v1, Ltextwarrior/common/FindThread$FindResults;

    iget-object v2, p0, Ltextwarrior/common/FindThread;->_searchText:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    invoke-direct {v1, v2}, Ltextwarrior/common/FindThread$FindResults;-><init>(I)V

    iput-object v1, p0, Ltextwarrior/common/FindThread;->_results:Ltextwarrior/common/FindThread$FindResults;

    .line 79
    iget v2, p0, Ltextwarrior/common/FindThread;->_requestCode:I

    const/4 v3, 0x4

    if-eq v2, v3, :cond_63

    const/16 v3, 0x8

    if-eq v2, v3, :cond_4b

    const/16 v1, 0x10

    if-eq v2, v1, :cond_23

    const-string v1, "Invalid request code for FindThread"

    .line 111
    invoke-static {v0, v1}, Ltextwarrior/common/TextWarriorException;->assertVerbose(ZLjava/lang/String;)V

    goto :goto_7a

    .line 99
    :cond_23
    iget-object v2, p0, Ltextwarrior/common/FindThread;->FINDER:Ltextwarrior/common/SearchStrategy;

    iget-object v3, p0, Ltextwarrior/common/FindThread;->_src:Ltextwarrior/common/DocumentProvider;

    iget-object v4, p0, Ltextwarrior/common/FindThread;->_searchText:Ljava/lang/String;

    iget-object v5, p0, Ltextwarrior/common/FindThread;->_replacementText:Ljava/lang/String;

    iget v6, p0, Ltextwarrior/common/FindThread;->_start:I

    iget-boolean v7, p0, Ltextwarrior/common/FindThread;->_isCaseSensitive:Z

    iget-boolean v8, p0, Ltextwarrior/common/FindThread;->_isWholeWord:Z

    invoke-interface/range {v2 .. v8}, Ltextwarrior/common/SearchStrategy;->replaceAll(Ltextwarrior/common/DocumentProvider;Ljava/lang/String;Ljava/lang/String;IZZ)Ltextwarrior/common/Pair;

    move-result-object v0

    .line 106
    iget-object v1, p0, Ltextwarrior/common/FindThread;->_results:Ltextwarrior/common/FindThread$FindResults;

    invoke-virtual {v0}, Ltextwarrior/common/Pair;->getFirst()I

    move-result v2

    iput v2, v1, Ltextwarrior/common/FindThread$FindResults;->replacementCount:I

    .line 107
    iget-object v1, p0, Ltextwarrior/common/FindThread;->_results:Ltextwarrior/common/FindThread$FindResults;

    invoke-virtual {v0}, Ltextwarrior/common/Pair;->getSecond()I

    move-result v0

    iput v0, v1, Ltextwarrior/common/FindThread$FindResults;->newStartPosition:I

    .line 108
    iget-object v0, p0, Ltextwarrior/common/FindThread;->_results:Ltextwarrior/common/FindThread$FindResults;

    invoke-virtual {p0, v0}, Ltextwarrior/common/FindThread;->notifyComplete(Ljava/lang/Object;)V

    goto :goto_7a

    .line 90
    :cond_4b
    iget-object v2, p0, Ltextwarrior/common/FindThread;->FINDER:Ltextwarrior/common/SearchStrategy;

    iget-object v3, p0, Ltextwarrior/common/FindThread;->_src:Ltextwarrior/common/DocumentProvider;

    iget-object v4, p0, Ltextwarrior/common/FindThread;->_searchText:Ljava/lang/String;

    iget v5, p0, Ltextwarrior/common/FindThread;->_start:I

    iget-boolean v6, p0, Ltextwarrior/common/FindThread;->_isCaseSensitive:Z

    iget-boolean v7, p0, Ltextwarrior/common/FindThread;->_isWholeWord:Z

    invoke-interface/range {v2 .. v7}, Ltextwarrior/common/SearchStrategy;->wrappedFindBackwards(Ltextwarrior/common/DocumentProvider;Ljava/lang/String;IZZ)I

    move-result v0

    iput v0, v1, Ltextwarrior/common/FindThread$FindResults;->foundOffset:I

    .line 96
    iget-object v0, p0, Ltextwarrior/common/FindThread;->_results:Ltextwarrior/common/FindThread$FindResults;

    invoke-virtual {p0, v0}, Ltextwarrior/common/FindThread;->notifyComplete(Ljava/lang/Object;)V

    goto :goto_7a

    .line 81
    :cond_63
    iget-object v2, p0, Ltextwarrior/common/FindThread;->FINDER:Ltextwarrior/common/SearchStrategy;

    iget-object v3, p0, Ltextwarrior/common/FindThread;->_src:Ltextwarrior/common/DocumentProvider;

    iget-object v4, p0, Ltextwarrior/common/FindThread;->_searchText:Ljava/lang/String;

    iget v5, p0, Ltextwarrior/common/FindThread;->_start:I

    iget-boolean v6, p0, Ltextwarrior/common/FindThread;->_isCaseSensitive:Z

    iget-boolean v7, p0, Ltextwarrior/common/FindThread;->_isWholeWord:Z

    invoke-interface/range {v2 .. v7}, Ltextwarrior/common/SearchStrategy;->wrappedFind(Ltextwarrior/common/DocumentProvider;Ljava/lang/String;IZZ)I

    move-result v0

    iput v0, v1, Ltextwarrior/common/FindThread$FindResults;->foundOffset:I

    .line 87
    iget-object v0, p0, Ltextwarrior/common/FindThread;->_results:Ltextwarrior/common/FindThread$FindResults;

    invoke-virtual {p0, v0}, Ltextwarrior/common/FindThread;->notifyComplete(Ljava/lang/Object;)V

    :goto_7a
    return-void
.end method

###### Class textwarrior.common.FindThread.FindResults (textwarrior.common.FindThread$FindResults)
.class public Ltextwarrior/common/FindThread$FindResults;
.super Ljava/lang/Object;
.source "FindThread.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltextwarrior/common/FindThread;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "FindResults"
.end annotation


# instance fields
.field public foundOffset:I

.field public newStartPosition:I

.field public replacementCount:I

.field public searchTextLength:I


# direct methods
.method public constructor <init>(I)V
    .registers 3

    .line 189
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 184
    iput v0, p0, Ltextwarrior/common/FindThread$FindResults;->foundOffset:I

    const/4 v0, 0x0

    .line 185
    iput v0, p0, Ltextwarrior/common/FindThread$FindResults;->replacementCount:I

    .line 186
    iput v0, p0, Ltextwarrior/common/FindThread$FindResults;->newStartPosition:I

    .line 190
    iput p1, p0, Ltextwarrior/common/FindThread$FindResults;->searchTextLength:I

    return-void
.end method
