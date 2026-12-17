###### Class org.eclipse.jgit.lib.RebaseTodoLine (org.eclipse.jgit.lib.RebaseTodoLine)
.class public Lorg/eclipse/jgit/lib/RebaseTodoLine;
.super Ljava/lang/Object;
.source "RebaseTodoLine.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;
    }
.end annotation


# instance fields
.field action:Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

.field comment:Ljava/lang/String;

.field final commit:Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

.field shortMessage:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 3

    .line 101
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 102
    sget-object v0, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->COMMENT:Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    iput-object v0, p0, Lorg/eclipse/jgit/lib/RebaseTodoLine;->action:Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    .line 103
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/lib/RebaseTodoLine;->setComment(Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 104
    iput-object p1, p0, Lorg/eclipse/jgit/lib/RebaseTodoLine;->commit:Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    .line 105
    iput-object p1, p0, Lorg/eclipse/jgit/lib/RebaseTodoLine;->shortMessage:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;Lorg/eclipse/jgit/lib/AbbreviatedObjectId;Ljava/lang/String;)V
    .registers 4

    .line 118
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 120
    iput-object p1, p0, Lorg/eclipse/jgit/lib/RebaseTodoLine;->action:Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    .line 121
    iput-object p2, p0, Lorg/eclipse/jgit/lib/RebaseTodoLine;->commit:Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    .line 122
    iput-object p3, p0, Lorg/eclipse/jgit/lib/RebaseTodoLine;->shortMessage:Ljava/lang/String;

    const/4 p1, 0x0

    .line 123
    iput-object p1, p0, Lorg/eclipse/jgit/lib/RebaseTodoLine;->comment:Ljava/lang/String;

    return-void
.end method

.method private static createInvalidCommentException(Ljava/lang/String;)Ljava/lang/IllegalArgumentException;
    .registers 5

    .line 200
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 202
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->argumentIsNotAValidCommentString:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p0, v2, v3

    .line 201
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 200
    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public getAction()Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;
    .registers 2

    .line 132
    iget-object v0, p0, Lorg/eclipse/jgit/lib/RebaseTodoLine;->action:Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    return-object v0
.end method

.method public getComment()Ljava/lang/String;
    .registers 2

    .line 245
    iget-object v0, p0, Lorg/eclipse/jgit/lib/RebaseTodoLine;->comment:Ljava/lang/String;

    return-object v0
.end method

.method public getCommit()Lorg/eclipse/jgit/lib/AbbreviatedObjectId;
    .registers 2

    .line 212
    iget-object v0, p0, Lorg/eclipse/jgit/lib/RebaseTodoLine;->commit:Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    return-object v0
.end method

.method public getShortMessage()Ljava/lang/String;
    .registers 2

    .line 223
    iget-object v0, p0, Lorg/eclipse/jgit/lib/RebaseTodoLine;->shortMessage:Ljava/lang/String;

    return-object v0
.end method

.method public setAction(Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/IllegalTodoFileModification;
        }
    .end annotation

    .line 148
    sget-object v0, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->COMMENT:Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    iget-object v1, p0, Lorg/eclipse/jgit/lib/RebaseTodoLine;->action:Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_52

    sget-object v0, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->COMMENT:Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_52

    .line 150
    iget-object v0, p0, Lorg/eclipse/jgit/lib/RebaseTodoLine;->comment:Ljava/lang/String;

    if-nez v0, :cond_84

    .line 153
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "# "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/eclipse/jgit/lib/RebaseTodoLine;->action:Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    invoke-static {v1}, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->access$2(Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 154
    iget-object v2, p0, Lorg/eclipse/jgit/lib/RebaseTodoLine;->commit:Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    const-string v3, "null"

    if-nez v2, :cond_35

    move-object v2, v3

    goto :goto_39

    :cond_35
    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->name()Ljava/lang/String;

    move-result-object v2

    :goto_39
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 155
    iget-object v1, p0, Lorg/eclipse/jgit/lib/RebaseTodoLine;->shortMessage:Ljava/lang/String;

    if-nez v1, :cond_46

    goto :goto_47

    :cond_46
    move-object v3, v1

    :goto_47
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 153
    iput-object v0, p0, Lorg/eclipse/jgit/lib/RebaseTodoLine;->comment:Ljava/lang/String;

    goto :goto_84

    .line 156
    :cond_52
    sget-object v0, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->COMMENT:Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    iget-object v1, p0, Lorg/eclipse/jgit/lib/RebaseTodoLine;->action:Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_84

    sget-object v0, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->COMMENT:Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_84

    .line 158
    iget-object v0, p0, Lorg/eclipse/jgit/lib/RebaseTodoLine;->commit:Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    if-eqz v0, :cond_69

    goto :goto_84

    .line 159
    :cond_69
    new-instance v0, Lorg/eclipse/jgit/errors/IllegalTodoFileModification;

    .line 160
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->cannotChangeActionOnComment:Ljava/lang/String;

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    iget-object v4, p0, Lorg/eclipse/jgit/lib/RebaseTodoLine;->action:Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    aput-object v4, v2, v3

    const/4 v3, 0x1

    aput-object p1, v2, v3

    .line 159
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/errors/IllegalTodoFileModification;-><init>(Ljava/lang/String;)V

    throw v0

    .line 163
    :cond_84
    :goto_84
    iput-object p1, p0, Lorg/eclipse/jgit/lib/RebaseTodoLine;->action:Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    return-void
.end method

.method public setComment(Ljava/lang/String;)V
    .registers 3

    if-nez p1, :cond_6

    const/4 p1, 0x0

    .line 183
    iput-object p1, p0, Lorg/eclipse/jgit/lib/RebaseTodoLine;->comment:Ljava/lang/String;

    return-void

    :cond_6
    const-string v0, "\n"

    .line 187
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_31

    const-string v0, "\r"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_31

    .line 190
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_2e

    const-string v0, "#"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_29

    goto :goto_2e

    .line 195
    :cond_29
    invoke-static {p1}, Lorg/eclipse/jgit/lib/RebaseTodoLine;->createInvalidCommentException(Ljava/lang/String;)Ljava/lang/IllegalArgumentException;

    move-result-object p1

    throw p1

    .line 191
    :cond_2e
    :goto_2e
    iput-object p1, p0, Lorg/eclipse/jgit/lib/RebaseTodoLine;->comment:Ljava/lang/String;

    return-void

    .line 188
    :cond_31
    invoke-static {p1}, Lorg/eclipse/jgit/lib/RebaseTodoLine;->createInvalidCommentException(Ljava/lang/String;)Ljava/lang/IllegalArgumentException;

    move-result-object p1

    throw p1
.end method

.method public setShortMessage(Ljava/lang/String;)V
    .registers 2

    .line 233
    iput-object p1, p0, Lorg/eclipse/jgit/lib/RebaseTodoLine;->shortMessage:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    .line 252
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Step["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 253
    iget-object v1, p0, Lorg/eclipse/jgit/lib/RebaseTodoLine;->action:Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    .line 254
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 255
    iget-object v2, p0, Lorg/eclipse/jgit/lib/RebaseTodoLine;->commit:Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    const-string v3, "null"

    if-nez v2, :cond_1a

    move-object v2, v3

    :cond_1a
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 256
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 257
    iget-object v2, p0, Lorg/eclipse/jgit/lib/RebaseTodoLine;->shortMessage:Ljava/lang/String;

    if-nez v2, :cond_27

    goto :goto_28

    :cond_27
    move-object v3, v2

    :goto_28
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 258
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 259
    iget-object v1, p0, Lorg/eclipse/jgit/lib/RebaseTodoLine;->comment:Ljava/lang/String;

    if-nez v1, :cond_36

    const-string v1, ""

    :cond_36
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 252
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.lib.RebaseTodoLine.Action (org.eclipse.jgit.lib.RebaseTodoLine$Action)
.class public final enum Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;
.super Ljava/lang/Enum;
.source "RebaseTodoLine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/RebaseTodoLine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Action"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum COMMENT:Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

.field public static final enum EDIT:Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

.field public static final enum FIXUP:Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

.field public static final enum PICK:Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

.field public static final enum REWORD:Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

.field public static final enum SQUASH:Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;


# instance fields
.field private final shortToken:Ljava/lang/String;

.field private final token:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 15

    .line 29
    new-instance v0, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    const-string v1, "pick"

    const-string v2, "p"

    const-string v3, "PICK"

    const/4 v4, 0x0

    .line 30
    invoke-direct {v0, v3, v4, v1, v2}, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->PICK:Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    .line 32
    new-instance v1, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    const-string v2, "reword"

    const-string v3, "r"

    const-string v5, "REWORD"

    const/4 v6, 0x1

    .line 33
    invoke-direct {v1, v5, v6, v2, v3}, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v1, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->REWORD:Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    .line 35
    new-instance v2, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    const-string v3, "edit"

    const-string v5, "e"

    const-string v7, "EDIT"

    const/4 v8, 0x2

    .line 36
    invoke-direct {v2, v7, v8, v3, v5}, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v2, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->EDIT:Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    .line 38
    new-instance v3, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    const-string v5, "squash"

    const-string v7, "s"

    const-string v9, "SQUASH"

    const/4 v10, 0x3

    .line 39
    invoke-direct {v3, v9, v10, v5, v7}, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v3, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->SQUASH:Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    .line 41
    new-instance v5, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    const-string v7, "fixup"

    const-string v9, "f"

    const-string v11, "FIXUP"

    const/4 v12, 0x4

    .line 42
    invoke-direct {v5, v11, v12, v7, v9}, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v5, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->FIXUP:Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    .line 44
    new-instance v7, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    const-string v9, "comment"

    const-string v11, "#"

    const-string v13, "COMMENT"

    const/4 v14, 0x5

    .line 48
    invoke-direct {v7, v13, v14, v9, v11}, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v7, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->COMMENT:Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    const/4 v9, 0x6

    new-array v9, v9, [Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    aput-object v0, v9, v4

    aput-object v1, v9, v6

    aput-object v2, v9, v8

    aput-object v3, v9, v10

    aput-object v5, v9, v12

    aput-object v7, v9, v14

    .line 28
    sput-object v9, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->ENUM$VALUES:[Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 54
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 55
    iput-object p3, p0, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->token:Ljava/lang/String;

    .line 56
    iput-object p4, p0, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->shortToken:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$2(Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;)Ljava/lang/String;
    .registers 1

    .line 50
    iget-object p0, p0, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->token:Ljava/lang/String;

    return-object p0
.end method

.method public static parse(Ljava/lang/String;)Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;
    .registers 7

    .line 76
    invoke-static {}, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->values()[Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_7
    if-ge v3, v1, :cond_20

    aget-object v4, v0, v3

    .line 77
    iget-object v5, v4, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->token:Ljava/lang/String;

    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1f

    .line 78
    iget-object v5, v4, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->shortToken:Ljava/lang/String;

    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1c

    goto :goto_1f

    :cond_1c
    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    :cond_1f
    :goto_1f
    return-object v4

    .line 81
    :cond_20
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 82
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->unknownOrUnsupportedCommand:Ljava/lang/String;

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    aput-object p0, v3, v2

    .line 83
    invoke-static {}, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->values()[Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    move-result-object p0

    const/4 v2, 0x1

    aput-object p0, v3, v2

    .line 81
    invoke-static {v1, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->ENUM$VALUES:[Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 3

    .line 68
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Action["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->token:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toToken()Ljava/lang/String;
    .registers 2

    .line 63
    iget-object v0, p0, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->token:Ljava/lang/String;

    return-object v0
.end method
