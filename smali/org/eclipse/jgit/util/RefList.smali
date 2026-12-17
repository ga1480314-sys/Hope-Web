###### Class org.eclipse.jgit.util.RefList (org.eclipse.jgit.util.RefList)
.class public Lorg/eclipse/jgit/util/RefList;
.super Ljava/lang/Object;
.source "RefList.java"

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/util/RefList$Builder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T::",
        "Lorg/eclipse/jgit/lib/Ref;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/lang/Iterable<",
        "Lorg/eclipse/jgit/lib/Ref;",
        ">;"
    }
.end annotation


# static fields
.field private static final EMPTY:Lorg/eclipse/jgit/util/RefList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/util/RefList<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field final cnt:I

.field final list:[Lorg/eclipse/jgit/lib/Ref;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 41
    new-instance v0, Lorg/eclipse/jgit/util/RefList;

    const/4 v1, 0x0

    new-array v2, v1, [Lorg/eclipse/jgit/lib/Ref;

    invoke-direct {v0, v2, v1}, Lorg/eclipse/jgit/util/RefList;-><init>([Lorg/eclipse/jgit/lib/Ref;I)V

    sput-object v0, Lorg/eclipse/jgit/util/RefList;->EMPTY:Lorg/eclipse/jgit/util/RefList;

    return-void
.end method

.method protected constructor <init>(Lorg/eclipse/jgit/util/RefList;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/util/RefList<",
            "TT;>;)V"
        }
    .end annotation

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 69
    iget-object v0, p1, Lorg/eclipse/jgit/util/RefList;->list:[Lorg/eclipse/jgit/lib/Ref;

    iput-object v0, p0, Lorg/eclipse/jgit/util/RefList;->list:[Lorg/eclipse/jgit/lib/Ref;

    .line 70
    iget p1, p1, Lorg/eclipse/jgit/util/RefList;->cnt:I

    iput p1, p0, Lorg/eclipse/jgit/util/RefList;->cnt:I

    return-void
.end method

.method constructor <init>([Lorg/eclipse/jgit/lib/Ref;I)V
    .registers 3

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    iput-object p1, p0, Lorg/eclipse/jgit/util/RefList;->list:[Lorg/eclipse/jgit/lib/Ref;

    .line 59
    iput p2, p0, Lorg/eclipse/jgit/util/RefList;->cnt:I

    return-void
.end method

.method public static emptyList()Lorg/eclipse/jgit/util/RefList;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">()",
            "Lorg/eclipse/jgit/util/RefList<",
            "TT;>;"
        }
    .end annotation

    .line 50
    sget-object v0, Lorg/eclipse/jgit/util/RefList;->EMPTY:Lorg/eclipse/jgit/util/RefList;

    return-object v0
.end method

.method static synthetic lambda$0()Lorg/eclipse/jgit/util/RefList$Builder;
    .registers 1

    .line 316
    new-instance v0, Lorg/eclipse/jgit/util/RefList$Builder;

    invoke-direct {v0}, Lorg/eclipse/jgit/util/RefList$Builder;-><init>()V

    return-object v0
.end method

.method static synthetic lambda$2(Lorg/eclipse/jgit/util/RefList$Builder;Lorg/eclipse/jgit/util/RefList$Builder;)Lorg/eclipse/jgit/util/RefList$Builder;
    .registers 3

    .line 318
    new-instance v0, Lorg/eclipse/jgit/util/RefList$Builder;

    invoke-direct {v0}, Lorg/eclipse/jgit/util/RefList$Builder;-><init>()V

    .line 319
    invoke-virtual {v0, p0}, Lorg/eclipse/jgit/util/RefList$Builder;->addAll(Lorg/eclipse/jgit/util/RefList$Builder;)V

    .line 320
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/util/RefList$Builder;->addAll(Lorg/eclipse/jgit/util/RefList$Builder;)V

    return-object v0
.end method

.method static synthetic lambda$3(Ljava/util/function/BinaryOperator;Lorg/eclipse/jgit/util/RefList$Builder;)Lorg/eclipse/jgit/util/RefList;
    .registers 2

    if-eqz p0, :cond_8

    .line 324
    invoke-virtual {p1}, Lorg/eclipse/jgit/util/RefList$Builder;->sort()V

    .line 325
    invoke-virtual {p1, p0}, Lorg/eclipse/jgit/util/RefList$Builder;->dedupe(Ljava/util/function/BinaryOperator;)V

    .line 327
    :cond_8
    invoke-virtual {p1}, Lorg/eclipse/jgit/util/RefList$Builder;->toRefList()Lorg/eclipse/jgit/util/RefList;

    move-result-object p0

    return-object p0
.end method

.method public static toRefList(Ljava/util/function/BinaryOperator;)Ljava/util/stream/Collector;
    .registers 5
    .param p0    # Ljava/util/function/BinaryOperator;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">(",
            "Ljava/util/function/BinaryOperator<",
            "TT;>;)",
            "Ljava/util/stream/Collector<",
            "TT;*",
            "Lorg/eclipse/jgit/util/RefList<",
            "TT;>;>;"
        }
    .end annotation

    .line 316
    new-instance v0, Lorg/eclipse/jgit/util/RefList$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/eclipse/jgit/util/RefList$$ExternalSyntheticLambda0;-><init>()V

    .line 317
    new-instance v1, Lorg/eclipse/jgit/util/RefList$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lorg/eclipse/jgit/util/RefList$$ExternalSyntheticLambda1;-><init>()V

    new-instance v2, Lorg/eclipse/jgit/util/RefList$$ExternalSyntheticLambda2;

    invoke-direct {v2}, Lorg/eclipse/jgit/util/RefList$$ExternalSyntheticLambda2;-><init>()V

    .line 322
    new-instance v3, Lorg/eclipse/jgit/util/RefList$$ExternalSyntheticLambda3;

    invoke-direct {v3, p0}, Lorg/eclipse/jgit/util/RefList$$ExternalSyntheticLambda3;-><init>(Ljava/util/function/BinaryOperator;)V

    const/4 p0, 0x0

    new-array p0, p0, [Ljava/util/stream/Collector$Characteristics;

    .line 315
    invoke-static {v0, v1, v2, v3, p0}, Ljava/util/stream/Collector;->of(Ljava/util/function/Supplier;Ljava/util/function/BiConsumer;Ljava/util/function/BinaryOperator;Ljava/util/function/Function;[Ljava/util/stream/Collector$Characteristics;)Ljava/util/stream/Collector;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final add(ILorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/util/RefList;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITT;)",
            "Lorg/eclipse/jgit/util/RefList<",
            "TT;>;"
        }
    .end annotation

    if-gez p1, :cond_5

    add-int/lit8 p1, p1, 0x1

    neg-int p1, p1

    .line 241
    :cond_5
    iget v0, p0, Lorg/eclipse/jgit/util/RefList;->cnt:I

    add-int/lit8 v0, v0, 0x1

    new-array v0, v0, [Lorg/eclipse/jgit/lib/Ref;

    if-lez p1, :cond_13

    .line 243
    iget-object v1, p0, Lorg/eclipse/jgit/util/RefList;->list:[Lorg/eclipse/jgit/lib/Ref;

    const/4 v2, 0x0

    invoke-static {v1, v2, v0, v2, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 244
    :cond_13
    aput-object p2, v0, p1

    .line 245
    iget p2, p0, Lorg/eclipse/jgit/util/RefList;->cnt:I

    if-ge p1, p2, :cond_21

    .line 246
    iget-object v1, p0, Lorg/eclipse/jgit/util/RefList;->list:[Lorg/eclipse/jgit/lib/Ref;

    add-int/lit8 v2, p1, 0x1

    sub-int/2addr p2, p1

    invoke-static {v1, p1, v0, v2, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 247
    :cond_21
    new-instance p1, Lorg/eclipse/jgit/util/RefList;

    iget p2, p0, Lorg/eclipse/jgit/util/RefList;->cnt:I

    add-int/lit8 p2, p2, 0x1

    invoke-direct {p1, v0, p2}, Lorg/eclipse/jgit/util/RefList;-><init>([Lorg/eclipse/jgit/lib/Ref;I)V

    return-object p1
.end method

.method public final asList()Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation

    .line 104
    iget-object v0, p0, Lorg/eclipse/jgit/util/RefList;->list:[Lorg/eclipse/jgit/lib/Ref;

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    iget v2, p0, Lorg/eclipse/jgit/util/RefList;->cnt:I

    invoke-interface {v0, v1, v2}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v0

    .line 105
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public final contains(Ljava/lang/String;)Z
    .registers 2

    .line 161
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/util/RefList;->find(Ljava/lang/String;)I

    move-result p1

    if-ltz p1, :cond_8

    const/4 p1, 0x1

    return p1

    :cond_8
    const/4 p1, 0x0

    return p1
.end method

.method public final copy(I)Lorg/eclipse/jgit/util/RefList$Builder;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lorg/eclipse/jgit/util/RefList$Builder<",
            "TT;>;"
        }
    .end annotation

    .line 199
    new-instance v0, Lorg/eclipse/jgit/util/RefList$Builder;

    const/16 v1, 0x10

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/util/RefList$Builder;-><init>(I)V

    .line 200
    iget-object v1, p0, Lorg/eclipse/jgit/util/RefList;->list:[Lorg/eclipse/jgit/lib/Ref;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, p1}, Lorg/eclipse/jgit/util/RefList$Builder;->addAll([Lorg/eclipse/jgit/lib/Ref;II)V

    return-object v0
.end method

.method public final find(Ljava/lang/String;)I
    .registers 6

    .line 136
    iget v0, p0, Lorg/eclipse/jgit/util/RefList;->cnt:I

    if-nez v0, :cond_6

    const/4 p1, -0x1

    return p1

    :cond_6
    const/4 v1, 0x0

    :cond_7
    add-int v2, v1, v0

    ushr-int/lit8 v2, v2, 0x1

    .line 142
    iget-object v3, p0, Lorg/eclipse/jgit/util/RefList;->list:[Lorg/eclipse/jgit/lib/Ref;

    aget-object v3, v3, v2

    invoke-static {v3, p1}, Lorg/eclipse/jgit/lib/RefComparator;->compareTo(Lorg/eclipse/jgit/lib/Ref;Ljava/lang/String;)I

    move-result v3

    if-gez v3, :cond_19

    add-int/lit8 v2, v2, 0x1

    move v1, v2

    goto :goto_1d

    :cond_19
    if-nez v3, :cond_1c

    return v2

    :cond_1c
    move v0, v2

    :goto_1d
    if-lt v1, v0, :cond_7

    add-int/lit8 v1, v1, 0x1

    neg-int p1, v1

    return p1
.end method

.method public final get(I)Lorg/eclipse/jgit/lib/Ref;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation

    .line 185
    iget-object v0, p0, Lorg/eclipse/jgit/util/RefList;->list:[Lorg/eclipse/jgit/lib/Ref;

    aget-object p1, v0, p1

    return-object p1
.end method

.method public final get(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation

    .line 172
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/util/RefList;->find(Ljava/lang/String;)I

    move-result p1

    if-ltz p1, :cond_b

    .line 173
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/util/RefList;->get(I)Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    goto :goto_c

    :cond_b
    const/4 p1, 0x0

    :goto_c
    return-object p1
.end method

.method public final isEmpty()Z
    .registers 2

    .line 123
    iget v0, p0, Lorg/eclipse/jgit/util/RefList;->cnt:I

    if-nez v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public iterator()Ljava/util/Iterator;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation

    .line 76
    new-instance v0, Lorg/eclipse/jgit/util/RefList$1;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/util/RefList$1;-><init>(Lorg/eclipse/jgit/util/RefList;)V

    return-object v0
.end method

.method public final put(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/util/RefList;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)",
            "Lorg/eclipse/jgit/util/RefList<",
            "TT;>;"
        }
    .end annotation

    .line 283
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/util/RefList;->find(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_f

    .line 285
    invoke-virtual {p0, v0, p1}, Lorg/eclipse/jgit/util/RefList;->set(ILorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/util/RefList;

    move-result-object p1

    return-object p1

    .line 286
    :cond_f
    invoke-virtual {p0, v0, p1}, Lorg/eclipse/jgit/util/RefList;->add(ILorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/util/RefList;

    move-result-object p1

    return-object p1
.end method

.method public final remove(I)Lorg/eclipse/jgit/util/RefList;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lorg/eclipse/jgit/util/RefList<",
            "TT;>;"
        }
    .end annotation

    .line 261
    iget v0, p0, Lorg/eclipse/jgit/util/RefList;->cnt:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_a

    .line 262
    invoke-static {}, Lorg/eclipse/jgit/util/RefList;->emptyList()Lorg/eclipse/jgit/util/RefList;

    move-result-object p1

    return-object p1

    :cond_a
    sub-int/2addr v0, v1

    .line 263
    new-array v0, v0, [Lorg/eclipse/jgit/lib/Ref;

    if-lez p1, :cond_15

    .line 265
    iget-object v2, p0, Lorg/eclipse/jgit/util/RefList;->list:[Lorg/eclipse/jgit/lib/Ref;

    const/4 v3, 0x0

    invoke-static {v2, v3, v0, v3, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_15
    add-int/lit8 v2, p1, 0x1

    .line 266
    iget v3, p0, Lorg/eclipse/jgit/util/RefList;->cnt:I

    if-ge v2, v3, :cond_21

    .line 267
    iget-object v4, p0, Lorg/eclipse/jgit/util/RefList;->list:[Lorg/eclipse/jgit/lib/Ref;

    sub-int/2addr v3, v2

    invoke-static {v4, v2, v0, p1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 268
    :cond_21
    new-instance p1, Lorg/eclipse/jgit/util/RefList;

    iget v2, p0, Lorg/eclipse/jgit/util/RefList;->cnt:I

    sub-int/2addr v2, v1

    invoke-direct {p1, v0, v2}, Lorg/eclipse/jgit/util/RefList;-><init>([Lorg/eclipse/jgit/lib/Ref;I)V

    return-object p1
.end method

.method public final set(ILorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/util/RefList;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITT;)",
            "Lorg/eclipse/jgit/util/RefList<",
            "TT;>;"
        }
    .end annotation

    .line 217
    iget v0, p0, Lorg/eclipse/jgit/util/RefList;->cnt:I

    new-array v1, v0, [Lorg/eclipse/jgit/lib/Ref;

    .line 218
    iget-object v2, p0, Lorg/eclipse/jgit/util/RefList;->list:[Lorg/eclipse/jgit/lib/Ref;

    const/4 v3, 0x0

    invoke-static {v2, v3, v1, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 219
    aput-object p2, v1, p1

    .line 220
    new-instance p1, Lorg/eclipse/jgit/util/RefList;

    iget p2, p0, Lorg/eclipse/jgit/util/RefList;->cnt:I

    invoke-direct {p1, v1, p2}, Lorg/eclipse/jgit/util/RefList;-><init>([Lorg/eclipse/jgit/lib/Ref;I)V

    return-object p1
.end method

.method public final size()I
    .registers 2

    .line 114
    iget v0, p0, Lorg/eclipse/jgit/util/RefList;->cnt:I

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 292
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 294
    iget v1, p0, Lorg/eclipse/jgit/util/RefList;->cnt:I

    if-lez v1, :cond_28

    .line 295
    iget-object v1, p0, Lorg/eclipse/jgit/util/RefList;->list:[Lorg/eclipse/jgit/lib/Ref;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/4 v1, 0x1

    .line 296
    :goto_14
    iget v2, p0, Lorg/eclipse/jgit/util/RefList;->cnt:I

    if-lt v1, v2, :cond_19

    goto :goto_28

    :cond_19
    const-string v2, ", "

    .line 297
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 298
    iget-object v2, p0, Lorg/eclipse/jgit/util/RefList;->list:[Lorg/eclipse/jgit/lib/Ref;

    aget-object v2, v2, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_14

    :cond_28
    :goto_28
    const/16 v1, 0x5d

    .line 301
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 302
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.util.RefList.AnonymousClass1 (org.eclipse.jgit.util.RefList$1)
.class Lorg/eclipse/jgit/util/RefList$1;
.super Ljava/lang/Object;
.source "RefList.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/util/RefList;->iterator()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Lorg/eclipse/jgit/lib/Ref;",
        ">;"
    }
.end annotation


# instance fields
.field private idx:I

.field final synthetic this$0:Lorg/eclipse/jgit/util/RefList;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/util/RefList;)V
    .registers 2

    .line 76
    iput-object p1, p0, Lorg/eclipse/jgit/util/RefList$1;->this$0:Lorg/eclipse/jgit/util/RefList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .registers 3

    .line 81
    iget v0, p0, Lorg/eclipse/jgit/util/RefList$1;->idx:I

    iget-object v1, p0, Lorg/eclipse/jgit/util/RefList$1;->this$0:Lorg/eclipse/jgit/util/RefList;

    iget v1, v1, Lorg/eclipse/jgit/util/RefList;->cnt:I

    if-ge v0, v1, :cond_a

    const/4 v0, 0x1

    return v0

    :cond_a
    const/4 v0, 0x0

    return v0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .registers 2

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/RefList$1;->next()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    return-object v0
.end method

.method public next()Lorg/eclipse/jgit/lib/Ref;
    .registers 4

    .line 86
    iget v0, p0, Lorg/eclipse/jgit/util/RefList$1;->idx:I

    iget-object v1, p0, Lorg/eclipse/jgit/util/RefList$1;->this$0:Lorg/eclipse/jgit/util/RefList;

    iget v1, v1, Lorg/eclipse/jgit/util/RefList;->cnt:I

    if-ge v0, v1, :cond_15

    .line 87
    iget-object v0, p0, Lorg/eclipse/jgit/util/RefList$1;->this$0:Lorg/eclipse/jgit/util/RefList;

    iget-object v0, v0, Lorg/eclipse/jgit/util/RefList;->list:[Lorg/eclipse/jgit/lib/Ref;

    iget v1, p0, Lorg/eclipse/jgit/util/RefList$1;->idx:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/eclipse/jgit/util/RefList$1;->idx:I

    aget-object v0, v0, v1

    return-object v0

    .line 88
    :cond_15
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public remove()V
    .registers 2

    .line 93
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

###### Class org.eclipse.jgit.util.RefList.Builder (org.eclipse.jgit.util.RefList$Builder)
.class public Lorg/eclipse/jgit/util/RefList$Builder;
.super Ljava/lang/Object;
.source "RefList.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/util/RefList;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T::",
        "Lorg/eclipse/jgit/lib/Ref;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private list:[Lorg/eclipse/jgit/lib/Ref;

.field private size:I


# direct methods
.method public constructor <init>()V
    .registers 2

    const/16 v0, 0x10

    .line 344
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/util/RefList$Builder;-><init>(I)V

    return-void
.end method

.method public constructor <init>(I)V
    .registers 3

    .line 354
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x10

    .line 355
    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    new-array p1, p1, [Lorg/eclipse/jgit/lib/Ref;

    iput-object p1, p0, Lorg/eclipse/jgit/util/RefList$Builder;->list:[Lorg/eclipse/jgit/lib/Ref;

    return-void
.end method


# virtual methods
.method public add(Lorg/eclipse/jgit/lib/Ref;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 395
    iget-object v0, p0, Lorg/eclipse/jgit/util/RefList$Builder;->list:[Lorg/eclipse/jgit/lib/Ref;

    array-length v1, v0

    iget v2, p0, Lorg/eclipse/jgit/util/RefList$Builder;->size:I

    if-ne v1, v2, :cond_11

    mul-int/lit8 v1, v2, 0x2

    .line 396
    new-array v1, v1, [Lorg/eclipse/jgit/lib/Ref;

    const/4 v3, 0x0

    .line 397
    invoke-static {v0, v3, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 398
    iput-object v1, p0, Lorg/eclipse/jgit/util/RefList$Builder;->list:[Lorg/eclipse/jgit/lib/Ref;

    .line 400
    :cond_11
    iget-object v0, p0, Lorg/eclipse/jgit/util/RefList$Builder;->list:[Lorg/eclipse/jgit/lib/Ref;

    iget v1, p0, Lorg/eclipse/jgit/util/RefList$Builder;->size:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/eclipse/jgit/util/RefList$Builder;->size:I

    aput-object p1, v0, v1

    return-void
.end method

.method public addAll(Lorg/eclipse/jgit/util/RefList$Builder;)V
    .registers 4

    .line 410
    iget-object v0, p1, Lorg/eclipse/jgit/util/RefList$Builder;->list:[Lorg/eclipse/jgit/lib/Ref;

    const/4 v1, 0x0

    iget p1, p1, Lorg/eclipse/jgit/util/RefList$Builder;->size:I

    invoke-virtual {p0, v0, v1, p1}, Lorg/eclipse/jgit/util/RefList$Builder;->addAll([Lorg/eclipse/jgit/lib/Ref;II)V

    return-void
.end method

.method public addAll([Lorg/eclipse/jgit/lib/Ref;II)V
    .registers 8

    .line 427
    iget-object v0, p0, Lorg/eclipse/jgit/util/RefList$Builder;->list:[Lorg/eclipse/jgit/lib/Ref;

    array-length v0, v0

    iget v1, p0, Lorg/eclipse/jgit/util/RefList$Builder;->size:I

    add-int v2, v1, p3

    if-ge v0, v2, :cond_1c

    mul-int/lit8 v0, v1, 0x2

    add-int/2addr v1, p3

    .line 428
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    new-array v0, v0, [Lorg/eclipse/jgit/lib/Ref;

    .line 429
    iget-object v1, p0, Lorg/eclipse/jgit/util/RefList$Builder;->list:[Lorg/eclipse/jgit/lib/Ref;

    iget v2, p0, Lorg/eclipse/jgit/util/RefList$Builder;->size:I

    const/4 v3, 0x0

    invoke-static {v1, v3, v0, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 430
    iput-object v0, p0, Lorg/eclipse/jgit/util/RefList$Builder;->list:[Lorg/eclipse/jgit/lib/Ref;

    .line 432
    :cond_1c
    iget-object v0, p0, Lorg/eclipse/jgit/util/RefList$Builder;->list:[Lorg/eclipse/jgit/lib/Ref;

    iget v1, p0, Lorg/eclipse/jgit/util/RefList$Builder;->size:I

    invoke-static {p1, p2, v0, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 433
    iget p1, p0, Lorg/eclipse/jgit/util/RefList$Builder;->size:I

    add-int/2addr p1, p3

    iput p1, p0, Lorg/eclipse/jgit/util/RefList$Builder;->size:I

    return-void
.end method

.method dedupe(Ljava/util/function/BinaryOperator;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/BinaryOperator<",
            "TT;>;)V"
        }
    .end annotation

    .line 460
    iget v0, p0, Lorg/eclipse/jgit/util/RefList$Builder;->size:I

    if-nez v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    const/4 v1, 0x0

    move v2, v0

    .line 464
    :goto_8
    iget v3, p0, Lorg/eclipse/jgit/util/RefList$Builder;->size:I

    if-lt v2, v3, :cond_17

    add-int/2addr v1, v0

    .line 474
    iput v1, p0, Lorg/eclipse/jgit/util/RefList$Builder;->size:I

    .line 475
    iget-object p1, p0, Lorg/eclipse/jgit/util/RefList$Builder;->list:[Lorg/eclipse/jgit/lib/Ref;

    array-length v0, p1

    const/4 v2, 0x0

    invoke-static {p1, v1, v0, v2}, Ljava/util/Arrays;->fill([Ljava/lang/Object;IILjava/lang/Object;)V

    return-void

    .line 465
    :cond_17
    sget-object v3, Lorg/eclipse/jgit/lib/RefComparator;->INSTANCE:Lorg/eclipse/jgit/lib/RefComparator;

    iget-object v4, p0, Lorg/eclipse/jgit/util/RefList$Builder;->list:[Lorg/eclipse/jgit/lib/Ref;

    aget-object v5, v4, v1

    .line 466
    aget-object v4, v4, v2

    .line 465
    invoke-virtual {v3, v5, v4}, Lorg/eclipse/jgit/lib/RefComparator;->compare(Lorg/eclipse/jgit/lib/Ref;Lorg/eclipse/jgit/lib/Ref;)I

    move-result v3

    if-nez v3, :cond_34

    .line 467
    iget-object v3, p0, Lorg/eclipse/jgit/util/RefList$Builder;->list:[Lorg/eclipse/jgit/lib/Ref;

    .line 468
    aget-object v4, v3, v1

    aget-object v5, v3, v2

    invoke-interface {p1, v4, v5}, Ljava/util/function/BinaryOperator;->apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/eclipse/jgit/lib/Ref;

    .line 467
    aput-object v4, v3, v1

    goto :goto_3c

    .line 470
    :cond_34
    iget-object v3, p0, Lorg/eclipse/jgit/util/RefList$Builder;->list:[Lorg/eclipse/jgit/lib/Ref;

    add-int/lit8 v1, v1, 0x1

    aget-object v4, v3, v2

    aput-object v4, v3, v1

    :goto_3c
    add-int/lit8 v2, v2, 0x1

    goto :goto_8
.end method

.method public get(I)Lorg/eclipse/jgit/lib/Ref;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation

    .line 372
    iget-object v0, p0, Lorg/eclipse/jgit/util/RefList$Builder;->list:[Lorg/eclipse/jgit/lib/Ref;

    aget-object p1, v0, p1

    return-object p1
.end method

.method public remove(I)V
    .registers 5

    .line 382
    iget-object v0, p0, Lorg/eclipse/jgit/util/RefList$Builder;->list:[Lorg/eclipse/jgit/lib/Ref;

    add-int/lit8 v1, p1, 0x1

    iget v2, p0, Lorg/eclipse/jgit/util/RefList$Builder;->size:I

    sub-int/2addr v2, v1

    invoke-static {v0, v1, v0, p1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 383
    iget p1, p0, Lorg/eclipse/jgit/util/RefList$Builder;->size:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lorg/eclipse/jgit/util/RefList$Builder;->size:I

    return-void
.end method

.method public set(ILorg/eclipse/jgit/lib/Ref;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITT;)V"
        }
    .end annotation

    .line 445
    iget-object v0, p0, Lorg/eclipse/jgit/util/RefList$Builder;->list:[Lorg/eclipse/jgit/lib/Ref;

    aput-object p2, v0, p1

    return-void
.end method

.method public size()I
    .registers 2

    .line 360
    iget v0, p0, Lorg/eclipse/jgit/util/RefList$Builder;->size:I

    return v0
.end method

.method public sort()V
    .registers 5

    .line 450
    iget-object v0, p0, Lorg/eclipse/jgit/util/RefList$Builder;->list:[Lorg/eclipse/jgit/lib/Ref;

    iget v1, p0, Lorg/eclipse/jgit/util/RefList$Builder;->size:I

    sget-object v2, Lorg/eclipse/jgit/lib/RefComparator;->INSTANCE:Lorg/eclipse/jgit/lib/RefComparator;

    const/4 v3, 0x0

    invoke-static {v0, v3, v1, v2}, Ljava/util/Arrays;->sort([Ljava/lang/Object;IILjava/util/Comparator;)V

    return-void
.end method

.method public toRefList()Lorg/eclipse/jgit/util/RefList;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/eclipse/jgit/util/RefList<",
            "TT;>;"
        }
    .end annotation

    .line 480
    new-instance v0, Lorg/eclipse/jgit/util/RefList;

    iget-object v1, p0, Lorg/eclipse/jgit/util/RefList$Builder;->list:[Lorg/eclipse/jgit/lib/Ref;

    iget v2, p0, Lorg/eclipse/jgit/util/RefList$Builder;->size:I

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/util/RefList;-><init>([Lorg/eclipse/jgit/lib/Ref;I)V

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    .line 485
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/RefList$Builder;->toRefList()Lorg/eclipse/jgit/util/RefList;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/RefList;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.util.RefList$$ExternalSyntheticLambda0 (org.eclipse.jgit.util.RefList$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/util/RefList$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 2

    invoke-static {}, Lorg/eclipse/jgit/util/RefList;->lambda$0()Lorg/eclipse/jgit/util/RefList$Builder;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.util.RefList$$ExternalSyntheticLambda1 (org.eclipse.jgit.util.RefList$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/eclipse/jgit/util/RefList$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BiConsumer;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 3

    check-cast p1, Lorg/eclipse/jgit/util/RefList$Builder;

    check-cast p2, Lorg/eclipse/jgit/lib/Ref;

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/util/RefList$Builder;->add(Lorg/eclipse/jgit/lib/Ref;)V

    return-void
.end method

###### Class org.eclipse.jgit.util.RefList$$ExternalSyntheticLambda2 (org.eclipse.jgit.util.RefList$$ExternalSyntheticLambda2)
.class public final synthetic Lorg/eclipse/jgit/util/RefList$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BinaryOperator;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lorg/eclipse/jgit/util/RefList$Builder;

    check-cast p2, Lorg/eclipse/jgit/util/RefList$Builder;

    invoke-static {p1, p2}, Lorg/eclipse/jgit/util/RefList;->lambda$2(Lorg/eclipse/jgit/util/RefList$Builder;Lorg/eclipse/jgit/util/RefList$Builder;)Lorg/eclipse/jgit/util/RefList$Builder;

    move-result-object p1

    return-object p1
.end method

###### Class org.eclipse.jgit.util.RefList$$ExternalSyntheticLambda3 (org.eclipse.jgit.util.RefList$$ExternalSyntheticLambda3)
.class public final synthetic Lorg/eclipse/jgit/util/RefList$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Ljava/util/function/BinaryOperator;


# direct methods
.method public synthetic constructor <init>(Ljava/util/function/BinaryOperator;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/util/RefList$$ExternalSyntheticLambda3;->f$0:Ljava/util/function/BinaryOperator;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lorg/eclipse/jgit/util/RefList$$ExternalSyntheticLambda3;->f$0:Ljava/util/function/BinaryOperator;

    check-cast p1, Lorg/eclipse/jgit/util/RefList$Builder;

    invoke-static {v0, p1}, Lorg/eclipse/jgit/util/RefList;->lambda$3(Ljava/util/function/BinaryOperator;Lorg/eclipse/jgit/util/RefList$Builder;)Lorg/eclipse/jgit/util/RefList;

    move-result-object p1

    return-object p1
.end method
