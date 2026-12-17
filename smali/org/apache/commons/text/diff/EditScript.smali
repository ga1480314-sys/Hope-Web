###### Class org.apache.commons.text.diff.EditScript (org.apache.commons.text.diff.EditScript)
.class public Lorg/apache/commons/text/diff/EditScript;
.super Ljava/lang/Object;
.source "EditScript.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private final commands:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/apache/commons/text/diff/EditCommand<",
            "TT;>;>;"
        }
    .end annotation
.end field

.field private lcsLength:I

.field private modifications:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/apache/commons/text/diff/EditScript;->commands:Ljava/util/List;

    const/4 v0, 0x0

    .line 64
    iput v0, p0, Lorg/apache/commons/text/diff/EditScript;->lcsLength:I

    .line 65
    iput v0, p0, Lorg/apache/commons/text/diff/EditScript;->modifications:I

    return-void
.end method

.method static synthetic lambda$visit$0(Lorg/apache/commons/text/diff/CommandVisitor;Lorg/apache/commons/text/diff/EditCommand;)V
    .registers 2

    .line 130
    invoke-virtual {p1, p0}, Lorg/apache/commons/text/diff/EditCommand;->accept(Lorg/apache/commons/text/diff/CommandVisitor;)V

    return-void
.end method


# virtual methods
.method public append(Lorg/apache/commons/text/diff/DeleteCommand;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/commons/text/diff/DeleteCommand<",
            "TT;>;)V"
        }
    .end annotation

    .line 74
    iget-object v0, p0, Lorg/apache/commons/text/diff/EditScript;->commands:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 75
    iget p1, p0, Lorg/apache/commons/text/diff/EditScript;->modifications:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/apache/commons/text/diff/EditScript;->modifications:I

    return-void
.end method

.method public append(Lorg/apache/commons/text/diff/InsertCommand;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/commons/text/diff/InsertCommand<",
            "TT;>;)V"
        }
    .end annotation

    .line 84
    iget-object v0, p0, Lorg/apache/commons/text/diff/EditScript;->commands:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 85
    iget p1, p0, Lorg/apache/commons/text/diff/EditScript;->modifications:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/apache/commons/text/diff/EditScript;->modifications:I

    return-void
.end method

.method public append(Lorg/apache/commons/text/diff/KeepCommand;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/commons/text/diff/KeepCommand<",
            "TT;>;)V"
        }
    .end annotation

    .line 94
    iget-object v0, p0, Lorg/apache/commons/text/diff/EditScript;->commands:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 95
    iget p1, p0, Lorg/apache/commons/text/diff/EditScript;->lcsLength:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/apache/commons/text/diff/EditScript;->lcsLength:I

    return-void
.end method

.method public getLCSLength()I
    .registers 2

    .line 106
    iget v0, p0, Lorg/apache/commons/text/diff/EditScript;->lcsLength:I

    return v0
.end method

.method public getModifications()I
    .registers 2

    .line 117
    iget v0, p0, Lorg/apache/commons/text/diff/EditScript;->modifications:I

    return v0
.end method

.method public visit(Lorg/apache/commons/text/diff/CommandVisitor;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/commons/text/diff/CommandVisitor<",
            "TT;>;)V"
        }
    .end annotation

    .line 130
    iget-object v0, p0, Lorg/apache/commons/text/diff/EditScript;->commands:Ljava/util/List;

    new-instance v1, Lorg/apache/commons/text/diff/EditScript$$ExternalSyntheticLambda0;

    invoke-direct {v1, p1}, Lorg/apache/commons/text/diff/EditScript$$ExternalSyntheticLambda0;-><init>(Lorg/apache/commons/text/diff/CommandVisitor;)V

    invoke-interface {v0, v1}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    return-void
.end method

###### Class org.apache.commons.text.diff.EditScript$$ExternalSyntheticLambda0 (org.apache.commons.text.diff.EditScript$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/apache/commons/text/diff/EditScript$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lorg/apache/commons/text/diff/CommandVisitor;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/commons/text/diff/CommandVisitor;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/commons/text/diff/EditScript$$ExternalSyntheticLambda0;->f$0:Lorg/apache/commons/text/diff/CommandVisitor;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Lorg/apache/commons/text/diff/EditScript$$ExternalSyntheticLambda0;->f$0:Lorg/apache/commons/text/diff/CommandVisitor;

    check-cast p1, Lorg/apache/commons/text/diff/EditCommand;

    invoke-static {v0, p1}, Lorg/apache/commons/text/diff/EditScript;->lambda$visit$0(Lorg/apache/commons/text/diff/CommandVisitor;Lorg/apache/commons/text/diff/EditCommand;)V

    return-void
.end method
