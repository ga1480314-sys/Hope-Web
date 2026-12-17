###### Class textwarrior.common.UndoStack (textwarrior.common.UndoStack)
.class public Ltextwarrior/common/UndoStack;
.super Ljava/lang/Object;
.source "UndoStack.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ltextwarrior/common/UndoStack$Command;,
        Ltextwarrior/common/UndoStack$InsertCommand;,
        Ltextwarrior/common/UndoStack$DeleteCommand;
    }
.end annotation


# instance fields
.field private _buf:Ltextwarrior/common/TextBuffer;

.field private _groupId:I

.field private _isBatchEdit:Z

.field _lastEditTime:J

.field private _stack:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Ltextwarrior/common/UndoStack$Command;",
            ">;"
        }
    .end annotation
.end field

.field private _top:I


# direct methods
.method static bridge synthetic -$$Nest$fget_buf(Ltextwarrior/common/UndoStack;)Ltextwarrior/common/TextBuffer;
    .registers 1

    iget-object p0, p0, Ltextwarrior/common/UndoStack;->_buf:Ltextwarrior/common/TextBuffer;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mtrimStack(Ltextwarrior/common/UndoStack;)V
    .registers 1

    invoke-direct {p0}, Ltextwarrior/common/UndoStack;->trimStack()V

    return-void
.end method

.method public constructor <init>(Ltextwarrior/common/TextBuffer;)V
    .registers 4

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Ltextwarrior/common/UndoStack;->_stack:Ljava/util/LinkedList;

    const/4 v0, 0x0

    .line 54
    iput-boolean v0, p0, Ltextwarrior/common/UndoStack;->_isBatchEdit:Z

    .line 56
    iput v0, p0, Ltextwarrior/common/UndoStack;->_groupId:I

    .line 58
    iput v0, p0, Ltextwarrior/common/UndoStack;->_top:I

    const-wide/16 v0, -0x1

    .line 60
    iput-wide v0, p0, Ltextwarrior/common/UndoStack;->_lastEditTime:J

    .line 63
    iput-object p1, p0, Ltextwarrior/common/UndoStack;->_buf:Ltextwarrior/common/TextBuffer;

    return-void
.end method

.method private push(Ltextwarrior/common/UndoStack$Command;)V
    .registers 3

    .line 184
    invoke-direct {p0}, Ltextwarrior/common/UndoStack;->trimStack()V

    .line 185
    iget v0, p0, Ltextwarrior/common/UndoStack;->_top:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ltextwarrior/common/UndoStack;->_top:I

    .line 186
    iget-object v0, p0, Ltextwarrior/common/UndoStack;->_stack:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private trimStack()V
    .registers 3

    .line 190
    :goto_0
    iget-object v0, p0, Ltextwarrior/common/UndoStack;->_stack:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    iget v1, p0, Ltextwarrior/common/UndoStack;->_top:I

    if-le v0, v1, :cond_10

    .line 191
    iget-object v0, p0, Ltextwarrior/common/UndoStack;->_stack:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->removeLast()Ljava/lang/Object;

    goto :goto_0

    :cond_10
    return-void
.end method


# virtual methods
.method public beginBatchEdit()V
    .registers 2

    const/4 v0, 0x1

    .line 208
    iput-boolean v0, p0, Ltextwarrior/common/UndoStack;->_isBatchEdit:Z

    return-void
.end method

.method public final canRedo()Z
    .registers 3

    .line 200
    iget v0, p0, Ltextwarrior/common/UndoStack;->_top:I

    iget-object v1, p0, Ltextwarrior/common/UndoStack;->_stack:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->size()I

    move-result v1

    if-ge v0, v1, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method public final canUndo()Z
    .registers 2

    .line 196
    iget v0, p0, Ltextwarrior/common/UndoStack;->_top:I

    if-lez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method public captureDelete(IIJ)V
    .registers 8

    .line 160
    invoke-virtual {p0}, Ltextwarrior/common/UndoStack;->canUndo()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_21

    .line 161
    iget-object v0, p0, Ltextwarrior/common/UndoStack;->_stack:Ljava/util/LinkedList;

    iget v2, p0, Ltextwarrior/common/UndoStack;->_top:I

    sub-int/2addr v2, v1

    invoke-virtual {v0, v2}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ltextwarrior/common/UndoStack$Command;

    .line 163
    instance-of v2, v0, Ltextwarrior/common/UndoStack$DeleteCommand;

    if-eqz v2, :cond_1e

    .line 164
    invoke-virtual {v0, p1, p2, p3, p4}, Ltextwarrior/common/UndoStack$Command;->merge(IIJ)Z

    move-result v2

    if-eqz v2, :cond_1e

    move v0, v1

    goto :goto_22

    .line 168
    :cond_1e
    invoke-virtual {v0}, Ltextwarrior/common/UndoStack$Command;->recordData()V

    :cond_21
    const/4 v0, 0x0

    :goto_22
    if-nez v0, :cond_37

    .line 173
    new-instance v0, Ltextwarrior/common/UndoStack$DeleteCommand;

    iget v2, p0, Ltextwarrior/common/UndoStack;->_groupId:I

    invoke-direct {v0, p0, p1, p2, v2}, Ltextwarrior/common/UndoStack$DeleteCommand;-><init>(Ltextwarrior/common/UndoStack;III)V

    invoke-direct {p0, v0}, Ltextwarrior/common/UndoStack;->push(Ltextwarrior/common/UndoStack$Command;)V

    .line 175
    iget-boolean p1, p0, Ltextwarrior/common/UndoStack;->_isBatchEdit:Z

    if-nez p1, :cond_37

    .line 176
    iget p1, p0, Ltextwarrior/common/UndoStack;->_groupId:I

    add-int/2addr p1, v1

    iput p1, p0, Ltextwarrior/common/UndoStack;->_groupId:I

    .line 180
    :cond_37
    iput-wide p3, p0, Ltextwarrior/common/UndoStack;->_lastEditTime:J

    return-void
.end method

.method public captureInsert(IIJ)V
    .registers 8

    .line 130
    invoke-virtual {p0}, Ltextwarrior/common/UndoStack;->canUndo()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_21

    .line 131
    iget-object v0, p0, Ltextwarrior/common/UndoStack;->_stack:Ljava/util/LinkedList;

    iget v2, p0, Ltextwarrior/common/UndoStack;->_top:I

    sub-int/2addr v2, v1

    invoke-virtual {v0, v2}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ltextwarrior/common/UndoStack$Command;

    .line 133
    instance-of v2, v0, Ltextwarrior/common/UndoStack$InsertCommand;

    if-eqz v2, :cond_1e

    .line 134
    invoke-virtual {v0, p1, p2, p3, p4}, Ltextwarrior/common/UndoStack$Command;->merge(IIJ)Z

    move-result v2

    if-eqz v2, :cond_1e

    move v0, v1

    goto :goto_22

    .line 138
    :cond_1e
    invoke-virtual {v0}, Ltextwarrior/common/UndoStack$Command;->recordData()V

    :cond_21
    const/4 v0, 0x0

    :goto_22
    if-nez v0, :cond_37

    .line 143
    new-instance v0, Ltextwarrior/common/UndoStack$InsertCommand;

    iget v2, p0, Ltextwarrior/common/UndoStack;->_groupId:I

    invoke-direct {v0, p0, p1, p2, v2}, Ltextwarrior/common/UndoStack$InsertCommand;-><init>(Ltextwarrior/common/UndoStack;III)V

    invoke-direct {p0, v0}, Ltextwarrior/common/UndoStack;->push(Ltextwarrior/common/UndoStack$Command;)V

    .line 145
    iget-boolean p1, p0, Ltextwarrior/common/UndoStack;->_isBatchEdit:Z

    if-nez p1, :cond_37

    .line 146
    iget p1, p0, Ltextwarrior/common/UndoStack;->_groupId:I

    add-int/2addr p1, v1

    iput p1, p0, Ltextwarrior/common/UndoStack;->_groupId:I

    .line 150
    :cond_37
    iput-wide p3, p0, Ltextwarrior/common/UndoStack;->_lastEditTime:J

    return-void
.end method

.method public endBatchEdit()V
    .registers 2

    const/4 v0, 0x0

    .line 212
    iput-boolean v0, p0, Ltextwarrior/common/UndoStack;->_isBatchEdit:Z

    .line 213
    iget v0, p0, Ltextwarrior/common/UndoStack;->_groupId:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ltextwarrior/common/UndoStack;->_groupId:I

    return-void
.end method

.method public isBatchEdit()Z
    .registers 2

    .line 204
    iget-boolean v0, p0, Ltextwarrior/common/UndoStack;->_isBatchEdit:Z

    return v0
.end method

.method public redo()I
    .registers 5

    .line 101
    invoke-virtual {p0}, Ltextwarrior/common/UndoStack;->canRedo()Z

    move-result v0

    if-eqz v0, :cond_38

    .line 102
    iget-object v0, p0, Ltextwarrior/common/UndoStack;->_stack:Ljava/util/LinkedList;

    iget v1, p0, Ltextwarrior/common/UndoStack;->_top:I

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ltextwarrior/common/UndoStack$Command;

    .line 103
    iget v1, v0, Ltextwarrior/common/UndoStack$Command;->_group:I

    .line 105
    :goto_12
    iget-object v2, p0, Ltextwarrior/common/UndoStack;->_stack:Ljava/util/LinkedList;

    iget v3, p0, Ltextwarrior/common/UndoStack;->_top:I

    invoke-virtual {v2, v3}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ltextwarrior/common/UndoStack$Command;

    .line 106
    iget v3, v2, Ltextwarrior/common/UndoStack$Command;->_group:I

    if-eq v3, v1, :cond_21

    goto :goto_31

    .line 111
    :cond_21
    invoke-virtual {v2}, Ltextwarrior/common/UndoStack$Command;->redo()V

    .line 112
    iget v0, p0, Ltextwarrior/common/UndoStack;->_top:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ltextwarrior/common/UndoStack;->_top:I

    .line 114
    invoke-virtual {p0}, Ltextwarrior/common/UndoStack;->canRedo()Z

    move-result v0

    if-nez v0, :cond_36

    move-object v0, v2

    .line 116
    :goto_31
    invoke-virtual {v0}, Ltextwarrior/common/UndoStack$Command;->findRedoPosition()I

    move-result v0

    return v0

    :cond_36
    move-object v0, v2

    goto :goto_12

    :cond_38
    const/4 v0, -0x1

    return v0
.end method

.method public undo()I
    .registers 5

    .line 73
    invoke-virtual {p0}, Ltextwarrior/common/UndoStack;->canUndo()Z

    move-result v0

    if-eqz v0, :cond_3c

    .line 74
    iget-object v0, p0, Ltextwarrior/common/UndoStack;->_stack:Ljava/util/LinkedList;

    iget v1, p0, Ltextwarrior/common/UndoStack;->_top:I

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ltextwarrior/common/UndoStack$Command;

    .line 75
    iget v1, v0, Ltextwarrior/common/UndoStack$Command;->_group:I

    .line 77
    :goto_14
    iget-object v2, p0, Ltextwarrior/common/UndoStack;->_stack:Ljava/util/LinkedList;

    iget v3, p0, Ltextwarrior/common/UndoStack;->_top:I

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {v2, v3}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ltextwarrior/common/UndoStack$Command;

    .line 78
    iget v3, v2, Ltextwarrior/common/UndoStack$Command;->_group:I

    if-eq v3, v1, :cond_25

    goto :goto_35

    .line 83
    :cond_25
    invoke-virtual {v2}, Ltextwarrior/common/UndoStack$Command;->undo()V

    .line 84
    iget v0, p0, Ltextwarrior/common/UndoStack;->_top:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Ltextwarrior/common/UndoStack;->_top:I

    .line 86
    invoke-virtual {p0}, Ltextwarrior/common/UndoStack;->canUndo()Z

    move-result v0

    if-nez v0, :cond_3a

    move-object v0, v2

    .line 88
    :goto_35
    invoke-virtual {v0}, Ltextwarrior/common/UndoStack$Command;->findUndoPosition()I

    move-result v0

    return v0

    :cond_3a
    move-object v0, v2

    goto :goto_14

    :cond_3c
    const/4 v0, -0x1

    return v0
.end method

###### Class textwarrior.common.UndoStack.Command (textwarrior.common.UndoStack$Command)
.class abstract Ltextwarrior/common/UndoStack$Command;
.super Ljava/lang/Object;
.source "UndoStack.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltextwarrior/common/UndoStack;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x402
    name = "Command"
.end annotation


# static fields
.field public static final MERGE_TIME:J = 0x3b9aca00L


# instance fields
.field public _data:Ljava/lang/String;

.field public _group:I

.field public _length:I

.field public _start:I

.field final synthetic this$0:Ltextwarrior/common/UndoStack;


# direct methods
.method private constructor <init>(Ltextwarrior/common/UndoStack;)V
    .registers 2

    .line 218
    iput-object p1, p0, Ltextwarrior/common/UndoStack$Command;->this$0:Ltextwarrior/common/UndoStack;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Ltextwarrior/common/UndoStack;Ltextwarrior/common/UndoStack$Command-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Ltextwarrior/common/UndoStack$Command;-><init>(Ltextwarrior/common/UndoStack;)V

    return-void
.end method


# virtual methods
.method public abstract findRedoPosition()I
.end method

.method public abstract findUndoPosition()I
.end method

.method public abstract merge(IIJ)Z
.end method

.method public abstract recordData()V
.end method

.method public abstract redo()V
.end method

.method public abstract undo()V
.end method

###### Class textwarrior.common.UndoStack.CommandIA (textwarrior.common.UndoStack$Command-IA)
.class public final synthetic Ltextwarrior/common/UndoStack$Command-IA;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

###### Class textwarrior.common.UndoStack.DeleteCommand (textwarrior.common.UndoStack$DeleteCommand)
.class Ltextwarrior/common/UndoStack$DeleteCommand;
.super Ltextwarrior/common/UndoStack$Command;
.source "UndoStack.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltextwarrior/common/UndoStack;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DeleteCommand"
.end annotation


# instance fields
.field final synthetic this$0:Ltextwarrior/common/UndoStack;


# direct methods
.method public constructor <init>(Ltextwarrior/common/UndoStack;III)V
    .registers 6

    .line 320
    iput-object p1, p0, Ltextwarrior/common/UndoStack$DeleteCommand;->this$0:Ltextwarrior/common/UndoStack;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Ltextwarrior/common/UndoStack$Command;-><init>(Ltextwarrior/common/UndoStack;Ltextwarrior/common/UndoStack$Command-IA;)V

    .line 321
    iput p2, p0, Ltextwarrior/common/UndoStack$DeleteCommand;->_start:I

    .line 322
    iput p3, p0, Ltextwarrior/common/UndoStack$DeleteCommand;->_length:I

    .line 323
    iput p4, p0, Ltextwarrior/common/UndoStack$DeleteCommand;->_group:I

    return-void
.end method


# virtual methods
.method public findRedoPosition()I
    .registers 2

    .line 369
    iget v0, p0, Ltextwarrior/common/UndoStack$DeleteCommand;->_start:I

    return v0
.end method

.method public findUndoPosition()I
    .registers 3

    .line 374
    iget v0, p0, Ltextwarrior/common/UndoStack$DeleteCommand;->_start:I

    iget v1, p0, Ltextwarrior/common/UndoStack$DeleteCommand;->_length:I

    add-int/2addr v0, v1

    return v0
.end method

.method public merge(IIJ)Z
    .registers 9

    .line 328
    iget-object v0, p0, Ltextwarrior/common/UndoStack$DeleteCommand;->this$0:Ltextwarrior/common/UndoStack;

    iget-wide v0, v0, Ltextwarrior/common/UndoStack;->_lastEditTime:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    const/4 v1, 0x0

    if-gez v0, :cond_c

    return v1

    .line 332
    :cond_c
    iget-object v0, p0, Ltextwarrior/common/UndoStack$DeleteCommand;->this$0:Ltextwarrior/common/UndoStack;

    iget-wide v2, v0, Ltextwarrior/common/UndoStack;->_lastEditTime:J

    sub-long/2addr p3, v2

    const-wide/32 v2, 0x3b9aca00

    cmp-long p3, p3, v2

    if-gez p3, :cond_2f

    iget p3, p0, Ltextwarrior/common/UndoStack$DeleteCommand;->_start:I

    iget p4, p0, Ltextwarrior/common/UndoStack$DeleteCommand;->_length:I

    sub-int/2addr p3, p4

    sub-int/2addr p3, p2

    const/4 p4, 0x1

    add-int/2addr p3, p4

    if-ne p1, p3, :cond_2f

    .line 334
    iput p1, p0, Ltextwarrior/common/UndoStack$DeleteCommand;->_start:I

    .line 335
    iget p1, p0, Ltextwarrior/common/UndoStack$DeleteCommand;->_length:I

    add-int/2addr p1, p2

    iput p1, p0, Ltextwarrior/common/UndoStack$DeleteCommand;->_length:I

    .line 336
    iget-object p1, p0, Ltextwarrior/common/UndoStack$DeleteCommand;->this$0:Ltextwarrior/common/UndoStack;

    invoke-static {p1}, Ltextwarrior/common/UndoStack;->-$$Nest$mtrimStack(Ltextwarrior/common/UndoStack;)V

    return p4

    :cond_2f
    return v1
.end method

.method public recordData()V
    .registers 4

    .line 346
    new-instance v0, Ljava/lang/String;

    iget-object v1, p0, Ltextwarrior/common/UndoStack$DeleteCommand;->this$0:Ltextwarrior/common/UndoStack;

    invoke-static {v1}, Ltextwarrior/common/UndoStack;->-$$Nest$fget_buf(Ltextwarrior/common/UndoStack;)Ltextwarrior/common/TextBuffer;

    move-result-object v1

    iget v2, p0, Ltextwarrior/common/UndoStack$DeleteCommand;->_length:I

    invoke-virtual {v1, v2}, Ltextwarrior/common/TextBuffer;->gapSubSequence(I)[C

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>([C)V

    iput-object v0, p0, Ltextwarrior/common/UndoStack$DeleteCommand;->_data:Ljava/lang/String;

    return-void
.end method

.method public redo()V
    .registers 8

    .line 364
    iget-object v0, p0, Ltextwarrior/common/UndoStack$DeleteCommand;->this$0:Ltextwarrior/common/UndoStack;

    invoke-static {v0}, Ltextwarrior/common/UndoStack;->-$$Nest$fget_buf(Ltextwarrior/common/UndoStack;)Ltextwarrior/common/TextBuffer;

    move-result-object v1

    iget v2, p0, Ltextwarrior/common/UndoStack$DeleteCommand;->_start:I

    iget v3, p0, Ltextwarrior/common/UndoStack$DeleteCommand;->_length:I

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v1 .. v6}, Ltextwarrior/common/TextBuffer;->delete(IIJZ)V

    return-void
.end method

.method public undo()V
    .registers 8

    .line 351
    iget-object v0, p0, Ltextwarrior/common/UndoStack$DeleteCommand;->_data:Ljava/lang/String;

    if-nez v0, :cond_13

    .line 352
    invoke-virtual {p0}, Ltextwarrior/common/UndoStack$DeleteCommand;->recordData()V

    .line 353
    iget-object v0, p0, Ltextwarrior/common/UndoStack$DeleteCommand;->this$0:Ltextwarrior/common/UndoStack;

    invoke-static {v0}, Ltextwarrior/common/UndoStack;->-$$Nest$fget_buf(Ltextwarrior/common/UndoStack;)Ltextwarrior/common/TextBuffer;

    move-result-object v0

    iget v1, p0, Ltextwarrior/common/UndoStack$DeleteCommand;->_length:I

    invoke-virtual {v0, v1}, Ltextwarrior/common/TextBuffer;->shiftGapStart(I)V

    goto :goto_27

    .line 357
    :cond_13
    iget-object v0, p0, Ltextwarrior/common/UndoStack$DeleteCommand;->this$0:Ltextwarrior/common/UndoStack;

    invoke-static {v0}, Ltextwarrior/common/UndoStack;->-$$Nest$fget_buf(Ltextwarrior/common/UndoStack;)Ltextwarrior/common/TextBuffer;

    move-result-object v1

    iget-object v0, p0, Ltextwarrior/common/UndoStack$DeleteCommand;->_data:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v2

    iget v3, p0, Ltextwarrior/common/UndoStack$DeleteCommand;->_start:I

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v1 .. v6}, Ltextwarrior/common/TextBuffer;->insert([CIJZ)V

    :goto_27
    return-void
.end method

###### Class textwarrior.common.UndoStack.InsertCommand (textwarrior.common.UndoStack$InsertCommand)
.class Ltextwarrior/common/UndoStack$InsertCommand;
.super Ltextwarrior/common/UndoStack$Command;
.source "UndoStack.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltextwarrior/common/UndoStack;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "InsertCommand"
.end annotation


# instance fields
.field final synthetic this$0:Ltextwarrior/common/UndoStack;


# direct methods
.method public constructor <init>(Ltextwarrior/common/UndoStack;III)V
    .registers 6

    .line 257
    iput-object p1, p0, Ltextwarrior/common/UndoStack$InsertCommand;->this$0:Ltextwarrior/common/UndoStack;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Ltextwarrior/common/UndoStack$Command;-><init>(Ltextwarrior/common/UndoStack;Ltextwarrior/common/UndoStack$Command-IA;)V

    .line 258
    iput p2, p0, Ltextwarrior/common/UndoStack$InsertCommand;->_start:I

    .line 259
    iput p3, p0, Ltextwarrior/common/UndoStack$InsertCommand;->_length:I

    .line 260
    iput p4, p0, Ltextwarrior/common/UndoStack$InsertCommand;->_group:I

    return-void
.end method


# virtual methods
.method public findRedoPosition()I
    .registers 3

    .line 305
    iget v0, p0, Ltextwarrior/common/UndoStack$InsertCommand;->_start:I

    iget v1, p0, Ltextwarrior/common/UndoStack$InsertCommand;->_length:I

    add-int/2addr v0, v1

    return v0
.end method

.method public findUndoPosition()I
    .registers 2

    .line 310
    iget v0, p0, Ltextwarrior/common/UndoStack$InsertCommand;->_start:I

    return v0
.end method

.method public merge(IIJ)Z
    .registers 9

    .line 265
    iget-object v0, p0, Ltextwarrior/common/UndoStack$InsertCommand;->this$0:Ltextwarrior/common/UndoStack;

    iget-wide v0, v0, Ltextwarrior/common/UndoStack;->_lastEditTime:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    const/4 v1, 0x0

    if-gez v0, :cond_c

    return v1

    .line 269
    :cond_c
    iget-object v0, p0, Ltextwarrior/common/UndoStack$InsertCommand;->this$0:Ltextwarrior/common/UndoStack;

    iget-wide v2, v0, Ltextwarrior/common/UndoStack;->_lastEditTime:J

    sub-long/2addr p3, v2

    const-wide/32 v2, 0x3b9aca00

    cmp-long p3, p3, v2

    if-gez p3, :cond_2b

    iget p3, p0, Ltextwarrior/common/UndoStack$InsertCommand;->_start:I

    iget p4, p0, Ltextwarrior/common/UndoStack$InsertCommand;->_length:I

    add-int/2addr p3, p4

    if-ne p1, p3, :cond_2b

    .line 271
    iget p1, p0, Ltextwarrior/common/UndoStack$InsertCommand;->_length:I

    add-int/2addr p1, p2

    iput p1, p0, Ltextwarrior/common/UndoStack$InsertCommand;->_length:I

    .line 272
    iget-object p1, p0, Ltextwarrior/common/UndoStack$InsertCommand;->this$0:Ltextwarrior/common/UndoStack;

    invoke-static {p1}, Ltextwarrior/common/UndoStack;->-$$Nest$mtrimStack(Ltextwarrior/common/UndoStack;)V

    const/4 p1, 0x1

    return p1

    :cond_2b
    return v1
.end method

.method public recordData()V
    .registers 4

    .line 282
    iget-object v0, p0, Ltextwarrior/common/UndoStack$InsertCommand;->this$0:Ltextwarrior/common/UndoStack;

    invoke-static {v0}, Ltextwarrior/common/UndoStack;->-$$Nest$fget_buf(Ltextwarrior/common/UndoStack;)Ltextwarrior/common/TextBuffer;

    move-result-object v0

    iget v1, p0, Ltextwarrior/common/UndoStack$InsertCommand;->_start:I

    iget v2, p0, Ltextwarrior/common/UndoStack$InsertCommand;->_length:I

    invoke-virtual {v0, v1, v2}, Ltextwarrior/common/TextBuffer;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ltextwarrior/common/UndoStack$InsertCommand;->_data:Ljava/lang/String;

    return-void
.end method

.method public redo()V
    .registers 8

    .line 300
    iget-object v0, p0, Ltextwarrior/common/UndoStack$InsertCommand;->this$0:Ltextwarrior/common/UndoStack;

    invoke-static {v0}, Ltextwarrior/common/UndoStack;->-$$Nest$fget_buf(Ltextwarrior/common/UndoStack;)Ltextwarrior/common/TextBuffer;

    move-result-object v1

    iget-object v0, p0, Ltextwarrior/common/UndoStack$InsertCommand;->_data:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v2

    iget v3, p0, Ltextwarrior/common/UndoStack$InsertCommand;->_start:I

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v1 .. v6}, Ltextwarrior/common/TextBuffer;->insert([CIJZ)V

    return-void
.end method

.method public undo()V
    .registers 8

    .line 287
    iget-object v0, p0, Ltextwarrior/common/UndoStack$InsertCommand;->_data:Ljava/lang/String;

    if-nez v0, :cond_14

    .line 288
    invoke-virtual {p0}, Ltextwarrior/common/UndoStack$InsertCommand;->recordData()V

    .line 289
    iget-object v0, p0, Ltextwarrior/common/UndoStack$InsertCommand;->this$0:Ltextwarrior/common/UndoStack;

    invoke-static {v0}, Ltextwarrior/common/UndoStack;->-$$Nest$fget_buf(Ltextwarrior/common/UndoStack;)Ltextwarrior/common/TextBuffer;

    move-result-object v0

    iget v1, p0, Ltextwarrior/common/UndoStack$InsertCommand;->_length:I

    neg-int v1, v1

    invoke-virtual {v0, v1}, Ltextwarrior/common/TextBuffer;->shiftGapStart(I)V

    goto :goto_24

    .line 293
    :cond_14
    iget-object v0, p0, Ltextwarrior/common/UndoStack$InsertCommand;->this$0:Ltextwarrior/common/UndoStack;

    invoke-static {v0}, Ltextwarrior/common/UndoStack;->-$$Nest$fget_buf(Ltextwarrior/common/UndoStack;)Ltextwarrior/common/TextBuffer;

    move-result-object v1

    iget v2, p0, Ltextwarrior/common/UndoStack$InsertCommand;->_start:I

    iget v3, p0, Ltextwarrior/common/UndoStack$InsertCommand;->_length:I

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v1 .. v6}, Ltextwarrior/common/TextBuffer;->delete(IIJZ)V

    :goto_24
    return-void
.end method
