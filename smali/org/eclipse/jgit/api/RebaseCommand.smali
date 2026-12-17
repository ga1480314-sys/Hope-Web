###### Class org.eclipse.jgit.api.RebaseCommand (org.eclipse.jgit.api.RebaseCommand)
.class public Lorg/eclipse/jgit/api/RebaseCommand;
.super Lorg/eclipse/jgit/api/GitCommand;
.source "RebaseCommand.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/api/RebaseCommand$InteractiveHandler;,
        Lorg/eclipse/jgit/api/RebaseCommand$Operation;,
        Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/api/GitCommand<",
        "Lorg/eclipse/jgit/api/RebaseResult;",
        ">;"
    }
.end annotation


# static fields
.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$api$CherryPickResult$CherryPickStatus:[I = null

.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$api$RebaseCommand$Operation:[I = null

.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$lib$RebaseTodoLine$Action:[I = null

.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result:[I = null

.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$lib$RepositoryState:[I = null

.field static final synthetic $assertionsDisabled:Z = false

.field private static final AMEND:Ljava/lang/String; = "amend"

.field private static final AUTHOR_SCRIPT:Ljava/lang/String; = "author-script"

.field private static final AUTOSTASH:Ljava/lang/String; = "autostash"

.field private static final AUTOSTASH_MSG:Ljava/lang/String; = "On {0}: autostash"

.field private static final CURRENT_COMMIT:Ljava/lang/String; = "current-commit"

.field private static final DONE:Ljava/lang/String; = "done"

.field private static final GIT_AUTHOR_DATE:Ljava/lang/String; = "GIT_AUTHOR_DATE"

.field private static final GIT_AUTHOR_EMAIL:Ljava/lang/String; = "GIT_AUTHOR_EMAIL"

.field private static final GIT_AUTHOR_NAME:Ljava/lang/String; = "GIT_AUTHOR_NAME"

.field private static final GIT_REBASE_TODO:Ljava/lang/String; = "git-rebase-todo"

.field private static final HEAD_NAME:Ljava/lang/String; = "head-name"

.field private static final INTERACTIVE:Ljava/lang/String; = "interactive"

.field private static final MESSAGE:Ljava/lang/String; = "message"

.field private static final MESSAGE_FIXUP:Ljava/lang/String; = "message-fixup"

.field private static final MESSAGE_SQUASH:Ljava/lang/String; = "message-squash"

.field private static final ONTO:Ljava/lang/String; = "onto"

.field private static final ONTO_NAME:Ljava/lang/String; = "onto_name"

.field private static final PATCH:Ljava/lang/String; = "patch"

.field private static final QUIET:Ljava/lang/String; = "quiet"

.field private static final REBASE_APPLY:Ljava/lang/String; = "rebase-apply"

.field private static final REBASE_HEAD:Ljava/lang/String; = "orig-head"

.field private static final REBASE_HEAD_LEGACY:Ljava/lang/String; = "head"

.field public static final REBASE_MERGE:Ljava/lang/String; = "rebase-merge"

.field private static final REFLOG_PREFIX:Ljava/lang/String; = "rebase:"

.field private static final REWRITTEN:Ljava/lang/String; = "rewritten"

.field public static final STOPPED_SHA:Ljava/lang/String; = "stopped-sha"


# instance fields
.field private contentStrategy:Lorg/eclipse/jgit/merge/ContentMergeStrategy;

.field private interactiveHandler:Lorg/eclipse/jgit/api/RebaseCommand$InteractiveHandler;

.field private lastStepWasForward:Z

.field private monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

.field private newHead:Lorg/eclipse/jgit/revwalk/RevCommit;

.field private operation:Lorg/eclipse/jgit/api/RebaseCommand$Operation;

.field private preserveMerges:Z

.field private final rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

.field private stopAfterInitialization:Z

.field private strategy:Lorg/eclipse/jgit/merge/MergeStrategy;

.field private upstreamCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

.field private upstreamCommitName:Ljava/lang/String;

.field private final walk:Lorg/eclipse/jgit/revwalk/RevWalk;


# direct methods
.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$api$CherryPickResult$CherryPickStatus()[I
    .registers 3

    .line 92
    sget-object v0, Lorg/eclipse/jgit/api/RebaseCommand;->$SWITCH_TABLE$org$eclipse$jgit$api$CherryPickResult$CherryPickStatus:[I

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-static {}, Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;->values()[Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;->CONFLICTING:Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;

    invoke-virtual {v1}, Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_15} :catch_15

    :catch_15
    :try_start_15
    sget-object v1, Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;->FAILED:Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;

    invoke-virtual {v1}, Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_1e} :catch_1e

    :catch_1e
    :try_start_1e
    sget-object v1, Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;->OK:Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;

    invoke-virtual {v1}, Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_27
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_27} :catch_27

    :catch_27
    sput-object v0, Lorg/eclipse/jgit/api/RebaseCommand;->$SWITCH_TABLE$org$eclipse$jgit$api$CherryPickResult$CherryPickStatus:[I

    return-object v0
.end method

.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$api$RebaseCommand$Operation()[I
    .registers 3

    .line 92
    sget-object v0, Lorg/eclipse/jgit/api/RebaseCommand;->$SWITCH_TABLE$org$eclipse$jgit$api$RebaseCommand$Operation:[I

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-static {}, Lorg/eclipse/jgit/api/RebaseCommand$Operation;->values()[Lorg/eclipse/jgit/api/RebaseCommand$Operation;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Lorg/eclipse/jgit/api/RebaseCommand$Operation;->ABORT:Lorg/eclipse/jgit/api/RebaseCommand$Operation;

    invoke-virtual {v1}, Lorg/eclipse/jgit/api/RebaseCommand$Operation;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_15} :catch_15

    :catch_15
    :try_start_15
    sget-object v1, Lorg/eclipse/jgit/api/RebaseCommand$Operation;->BEGIN:Lorg/eclipse/jgit/api/RebaseCommand$Operation;

    invoke-virtual {v1}, Lorg/eclipse/jgit/api/RebaseCommand$Operation;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_1e} :catch_1e

    :catch_1e
    :try_start_1e
    sget-object v1, Lorg/eclipse/jgit/api/RebaseCommand$Operation;->CONTINUE:Lorg/eclipse/jgit/api/RebaseCommand$Operation;

    invoke-virtual {v1}, Lorg/eclipse/jgit/api/RebaseCommand$Operation;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_27
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_27} :catch_27

    :catch_27
    :try_start_27
    sget-object v1, Lorg/eclipse/jgit/api/RebaseCommand$Operation;->PROCESS_STEPS:Lorg/eclipse/jgit/api/RebaseCommand$Operation;

    invoke-virtual {v1}, Lorg/eclipse/jgit/api/RebaseCommand$Operation;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_30
    .catch Ljava/lang/NoSuchFieldError; {:try_start_27 .. :try_end_30} :catch_30

    :catch_30
    :try_start_30
    sget-object v1, Lorg/eclipse/jgit/api/RebaseCommand$Operation;->SKIP:Lorg/eclipse/jgit/api/RebaseCommand$Operation;

    invoke-virtual {v1}, Lorg/eclipse/jgit/api/RebaseCommand$Operation;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_39
    .catch Ljava/lang/NoSuchFieldError; {:try_start_30 .. :try_end_39} :catch_39

    :catch_39
    sput-object v0, Lorg/eclipse/jgit/api/RebaseCommand;->$SWITCH_TABLE$org$eclipse$jgit$api$RebaseCommand$Operation:[I

    return-object v0
.end method

.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$lib$RebaseTodoLine$Action()[I
    .registers 3

    .line 92
    sget-object v0, Lorg/eclipse/jgit/api/RebaseCommand;->$SWITCH_TABLE$org$eclipse$jgit$lib$RebaseTodoLine$Action:[I

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-static {}, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->values()[Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->COMMENT:Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_15} :catch_15

    :catch_15
    :try_start_15
    sget-object v1, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->EDIT:Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_1e} :catch_1e

    :catch_1e
    :try_start_1e
    sget-object v1, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->FIXUP:Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_27
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_27} :catch_27

    :catch_27
    :try_start_27
    sget-object v1, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->PICK:Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_30
    .catch Ljava/lang/NoSuchFieldError; {:try_start_27 .. :try_end_30} :catch_30

    :catch_30
    :try_start_30
    sget-object v1, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->REWORD:Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_39
    .catch Ljava/lang/NoSuchFieldError; {:try_start_30 .. :try_end_39} :catch_39

    :catch_39
    :try_start_39
    sget-object v1, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->SQUASH:Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_42
    .catch Ljava/lang/NoSuchFieldError; {:try_start_39 .. :try_end_42} :catch_42

    :catch_42
    sput-object v0, Lorg/eclipse/jgit/api/RebaseCommand;->$SWITCH_TABLE$org$eclipse$jgit$lib$RebaseTodoLine$Action:[I

    return-object v0
.end method

.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result()[I
    .registers 3

    .line 92
    sget-object v0, Lorg/eclipse/jgit/api/RebaseCommand;->$SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result:[I

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-static {}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->values()[Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->FAST_FORWARD:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_15} :catch_15

    :catch_15
    :try_start_15
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->FORCED:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_1e} :catch_1e

    :catch_1e
    :try_start_1e
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->IO_FAILURE:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    const/16 v2, 0x9

    aput v2, v0, v1
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_28} :catch_28

    :catch_28
    :try_start_28
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->LOCK_FAILURE:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_31
    .catch Ljava/lang/NoSuchFieldError; {:try_start_28 .. :try_end_31} :catch_31

    :catch_31
    :try_start_31
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->NEW:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_3a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_31 .. :try_end_3a} :catch_3a

    :catch_3a
    :try_start_3a
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->NOT_ATTEMPTED:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_43
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3a .. :try_end_43} :catch_43

    :catch_43
    :try_start_43
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->NO_CHANGE:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_4c
    .catch Ljava/lang/NoSuchFieldError; {:try_start_43 .. :try_end_4c} :catch_4c

    :catch_4c
    :try_start_4c
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->REJECTED:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x7

    aput v2, v0, v1
    :try_end_55
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4c .. :try_end_55} :catch_55

    :catch_55
    :try_start_55
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->REJECTED_CURRENT_BRANCH:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    const/16 v2, 0x8

    aput v2, v0, v1
    :try_end_5f
    .catch Ljava/lang/NoSuchFieldError; {:try_start_55 .. :try_end_5f} :catch_5f

    :catch_5f
    :try_start_5f
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->REJECTED_MISSING_OBJECT:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    const/16 v2, 0xb

    aput v2, v0, v1
    :try_end_69
    .catch Ljava/lang/NoSuchFieldError; {:try_start_5f .. :try_end_69} :catch_69

    :catch_69
    :try_start_69
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->REJECTED_OTHER_REASON:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    const/16 v2, 0xc

    aput v2, v0, v1
    :try_end_73
    .catch Ljava/lang/NoSuchFieldError; {:try_start_69 .. :try_end_73} :catch_73

    :catch_73
    :try_start_73
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->RENAMED:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    const/16 v2, 0xa

    aput v2, v0, v1
    :try_end_7d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_73 .. :try_end_7d} :catch_7d

    :catch_7d
    sput-object v0, Lorg/eclipse/jgit/api/RebaseCommand;->$SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result:[I

    return-object v0
.end method

.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$lib$RepositoryState()[I
    .registers 3

    .line 92
    sget-object v0, Lorg/eclipse/jgit/api/RebaseCommand;->$SWITCH_TABLE$org$eclipse$jgit$lib$RepositoryState:[I

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-static {}, Lorg/eclipse/jgit/lib/RepositoryState;->values()[Lorg/eclipse/jgit/lib/RepositoryState;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Lorg/eclipse/jgit/lib/RepositoryState;->APPLY:Lorg/eclipse/jgit/lib/RepositoryState;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RepositoryState;->ordinal()I

    move-result v1

    const/16 v2, 0xb

    aput v2, v0, v1
    :try_end_16
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_16} :catch_16

    :catch_16
    :try_start_16
    sget-object v1, Lorg/eclipse/jgit/lib/RepositoryState;->BARE:Lorg/eclipse/jgit/lib/RepositoryState;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RepositoryState;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_1f
    .catch Ljava/lang/NoSuchFieldError; {:try_start_16 .. :try_end_1f} :catch_1f

    :catch_1f
    :try_start_1f
    sget-object v1, Lorg/eclipse/jgit/lib/RepositoryState;->BISECTING:Lorg/eclipse/jgit/lib/RepositoryState;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RepositoryState;->ordinal()I

    move-result v1

    const/16 v2, 0xe

    aput v2, v0, v1
    :try_end_29
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1f .. :try_end_29} :catch_29

    :catch_29
    :try_start_29
    sget-object v1, Lorg/eclipse/jgit/lib/RepositoryState;->CHERRY_PICKING:Lorg/eclipse/jgit/lib/RepositoryState;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RepositoryState;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_32
    .catch Ljava/lang/NoSuchFieldError; {:try_start_29 .. :try_end_32} :catch_32

    :catch_32
    :try_start_32
    sget-object v1, Lorg/eclipse/jgit/lib/RepositoryState;->CHERRY_PICKING_RESOLVED:Lorg/eclipse/jgit/lib/RepositoryState;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RepositoryState;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_3b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_32 .. :try_end_3b} :catch_3b

    :catch_3b
    :try_start_3b
    sget-object v1, Lorg/eclipse/jgit/lib/RepositoryState;->MERGING:Lorg/eclipse/jgit/lib/RepositoryState;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RepositoryState;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_44
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3b .. :try_end_44} :catch_44

    :catch_44
    :try_start_44
    sget-object v1, Lorg/eclipse/jgit/lib/RepositoryState;->MERGING_RESOLVED:Lorg/eclipse/jgit/lib/RepositoryState;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RepositoryState;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_4d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_44 .. :try_end_4d} :catch_4d

    :catch_4d
    :try_start_4d
    sget-object v1, Lorg/eclipse/jgit/lib/RepositoryState;->REBASING:Lorg/eclipse/jgit/lib/RepositoryState;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RepositoryState;->ordinal()I

    move-result v1

    const/16 v2, 0x9

    aput v2, v0, v1
    :try_end_57
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4d .. :try_end_57} :catch_57

    :catch_57
    :try_start_57
    sget-object v1, Lorg/eclipse/jgit/lib/RepositoryState;->REBASING_INTERACTIVE:Lorg/eclipse/jgit/lib/RepositoryState;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RepositoryState;->ordinal()I

    move-result v1

    const/16 v2, 0xd

    aput v2, v0, v1
    :try_end_61
    .catch Ljava/lang/NoSuchFieldError; {:try_start_57 .. :try_end_61} :catch_61

    :catch_61
    :try_start_61
    sget-object v1, Lorg/eclipse/jgit/lib/RepositoryState;->REBASING_MERGE:Lorg/eclipse/jgit/lib/RepositoryState;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RepositoryState;->ordinal()I

    move-result v1

    const/16 v2, 0xc

    aput v2, v0, v1
    :try_end_6b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_61 .. :try_end_6b} :catch_6b

    :catch_6b
    :try_start_6b
    sget-object v1, Lorg/eclipse/jgit/lib/RepositoryState;->REBASING_REBASING:Lorg/eclipse/jgit/lib/RepositoryState;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RepositoryState;->ordinal()I

    move-result v1

    const/16 v2, 0xa

    aput v2, v0, v1
    :try_end_75
    .catch Ljava/lang/NoSuchFieldError; {:try_start_6b .. :try_end_75} :catch_75

    :catch_75
    :try_start_75
    sget-object v1, Lorg/eclipse/jgit/lib/RepositoryState;->REVERTING:Lorg/eclipse/jgit/lib/RepositoryState;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RepositoryState;->ordinal()I

    move-result v1

    const/4 v2, 0x7

    aput v2, v0, v1
    :try_end_7e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_75 .. :try_end_7e} :catch_7e

    :catch_7e
    :try_start_7e
    sget-object v1, Lorg/eclipse/jgit/lib/RepositoryState;->REVERTING_RESOLVED:Lorg/eclipse/jgit/lib/RepositoryState;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RepositoryState;->ordinal()I

    move-result v1

    const/16 v2, 0x8

    aput v2, v0, v1
    :try_end_88
    .catch Ljava/lang/NoSuchFieldError; {:try_start_7e .. :try_end_88} :catch_88

    :catch_88
    :try_start_88
    sget-object v1, Lorg/eclipse/jgit/lib/RepositoryState;->SAFE:Lorg/eclipse/jgit/lib/RepositoryState;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RepositoryState;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_91
    .catch Ljava/lang/NoSuchFieldError; {:try_start_88 .. :try_end_91} :catch_91

    :catch_91
    sput-object v0, Lorg/eclipse/jgit/api/RebaseCommand;->$SWITCH_TABLE$org$eclipse$jgit$lib$RepositoryState:[I

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method protected constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 4

    .line 229
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/GitCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    .line 194
    sget-object v0, Lorg/eclipse/jgit/api/RebaseCommand$Operation;->BEGIN:Lorg/eclipse/jgit/api/RebaseCommand$Operation;

    iput-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->operation:Lorg/eclipse/jgit/api/RebaseCommand$Operation;

    .line 200
    sget-object v0, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    iput-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    const/4 v0, 0x0

    .line 208
    iput-boolean v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->stopAfterInitialization:Z

    .line 214
    sget-object v1, Lorg/eclipse/jgit/merge/MergeStrategy;->RECURSIVE:Lorg/eclipse/jgit/merge/ThreeWayMergeStrategy;

    iput-object v1, p0, Lorg/eclipse/jgit/api/RebaseCommand;->strategy:Lorg/eclipse/jgit/merge/MergeStrategy;

    .line 218
    iput-boolean v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->preserveMerges:Z

    .line 230
    new-instance v0, Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    iput-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    .line 231
    new-instance v0, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->getDirectory()Ljava/io/File;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;-><init>(Ljava/io/File;)V

    iput-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    return-void
.end method

.method private abort(Lorg/eclipse/jgit/api/RebaseResult;)Lorg/eclipse/jgit/api/RebaseResult;
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    .line 1323
    invoke-direct {p0}, Lorg/eclipse/jgit/api/RebaseCommand;->getOriginalHead()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_f

    .line 1325
    :try_start_7
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object v2

    goto :goto_10

    :catchall_c
    move-exception p1

    goto/16 :goto_112

    :cond_f
    move-object v2, v1

    .line 1326
    :goto_10
    iget-object v3, p0, Lorg/eclipse/jgit/api/RebaseCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    .line 1327
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->abortingRebase:Ljava/lang/String;

    const/4 v5, 0x1

    new-array v6, v5, [Ljava/lang/Object;

    const/4 v7, 0x0

    aput-object v2, v6, v7

    .line 1326
    invoke-static {v4, v6}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4, v7}, Lorg/eclipse/jgit/lib/ProgressMonitor;->beginTask(Ljava/lang/String;I)V

    if-eqz v2, :cond_106

    .line 1334
    iget-object v3, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v3, v2}, Lorg/eclipse/jgit/lib/Repository;->resolve(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    .line 1335
    iget-object v3, p0, Lorg/eclipse/jgit/api/RebaseCommand;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v3, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v2

    .line 1336
    invoke-virtual {p1}, Lorg/eclipse/jgit/api/RebaseResult;->getStatus()Lorg/eclipse/jgit/api/RebaseResult$Status;

    move-result-object v3

    sget-object v4, Lorg/eclipse/jgit/api/RebaseResult$Status;->FAILED:Lorg/eclipse/jgit/api/RebaseResult$Status;

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/api/RebaseResult$Status;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_3d
    .catchall {:try_start_7 .. :try_end_3d} :catchall_c

    const-string v4, "HEAD"

    if-eqz v3, :cond_63

    .line 1337
    :try_start_41
    iget-object v3, p0, Lorg/eclipse/jgit/api/RebaseCommand;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object v6, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v6, v4}, Lorg/eclipse/jgit/lib/Repository;->resolve(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v6

    invoke-virtual {v3, v6}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v3

    .line 1338
    new-instance v6, Lorg/eclipse/jgit/dircache/DirCacheCheckout;

    iget-object v8, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v3}, Lorg/eclipse/jgit/revwalk/RevCommit;->getTree()Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object v3

    .line 1339
    iget-object v9, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v9}, Lorg/eclipse/jgit/lib/Repository;->lockDirCache()Lorg/eclipse/jgit/dircache/DirCache;

    move-result-object v9

    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/RevCommit;->getTree()Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object v2

    .line 1338
    invoke-direct {v6, v8, v3, v9, v2}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/dircache/DirCache;Lorg/eclipse/jgit/lib/ObjectId;)V

    goto :goto_74

    .line 1341
    :cond_63
    new-instance v6, Lorg/eclipse/jgit/dircache/DirCacheCheckout;

    iget-object v3, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    iget-object v8, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v8}, Lorg/eclipse/jgit/lib/Repository;->lockDirCache()Lorg/eclipse/jgit/dircache/DirCache;

    move-result-object v8

    .line 1342
    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/RevCommit;->getTree()Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object v2

    .line 1341
    invoke-direct {v6, v3, v8, v2}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/dircache/DirCache;Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 1344
    :goto_74
    invoke-virtual {v6, v7}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->setFailOnConflict(Z)V

    .line 1345
    invoke-virtual {v6}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->checkout()Z

    .line 1346
    iget-object v2, p0, Lorg/eclipse/jgit/api/RebaseCommand;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_7f
    .catchall {:try_start_41 .. :try_end_7f} :catchall_c

    .line 1348
    iget-object v2, p0, Lorg/eclipse/jgit/api/RebaseCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-interface {v2}, Lorg/eclipse/jgit/lib/ProgressMonitor;->endTask()V

    .line 1351
    :try_start_84
    iget-object v2, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    const-string v3, "head-name"

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->readFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1352
    iget-object v3, p0, Lorg/eclipse/jgit/api/RebaseCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    .line 1353
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v6

    iget-object v6, v6, Lorg/eclipse/jgit/internal/JGitText;->resettingHead:Ljava/lang/String;

    new-array v8, v5, [Ljava/lang/Object;

    aput-object v2, v8, v7

    .line 1352
    invoke-static {v6, v8}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v3, v6, v7}, Lorg/eclipse/jgit/lib/ProgressMonitor;->beginTask(Ljava/lang/String;I)V

    .line 1357
    iget-object v3, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v3, v4, v7}, Lorg/eclipse/jgit/lib/Repository;->updateRef(Ljava/lang/String;Z)Lorg/eclipse/jgit/lib/RefUpdate;

    move-result-object v3

    const-string v4, "rebase: aborting"

    .line 1358
    invoke-virtual {v3, v4, v7}, Lorg/eclipse/jgit/lib/RefUpdate;->setRefLogMessage(Ljava/lang/String;Z)V

    const-string v4, "refs/"

    .line 1359
    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_b7

    .line 1361
    invoke-virtual {v3, v2}, Lorg/eclipse/jgit/lib/RefUpdate;->link(Ljava/lang/String;)Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object v0

    goto :goto_be

    .line 1363
    :cond_b7
    invoke-virtual {v3, v0}, Lorg/eclipse/jgit/lib/RefUpdate;->setNewObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 1364
    invoke-virtual {v3}, Lorg/eclipse/jgit/lib/RefUpdate;->forceUpdate()Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object v0

    .line 1367
    :goto_be
    invoke-static {}, Lorg/eclipse/jgit/api/RebaseCommand;->$SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result()[I

    move-result-object v2

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v0

    aget v0, v2, v0

    const/4 v2, 0x3

    if-eq v0, v2, :cond_de

    const/4 v2, 0x5

    if-eq v0, v2, :cond_de

    const/4 v2, 0x6

    if-ne v0, v2, :cond_d2

    goto :goto_de

    .line 1373
    :cond_d2
    new-instance p1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 1374
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->abortingRebaseFailed:Ljava/lang/String;

    .line 1373
    invoke-direct {p1, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1376
    :cond_de
    :goto_de
    invoke-direct {p0}, Lorg/eclipse/jgit/api/RebaseCommand;->autoStashApply()Z

    move-result v0

    .line 1378
    iget-object v2, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    invoke-virtual {v2}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->getDir()Ljava/io/File;

    move-result-object v2

    invoke-static {v2, v5}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;I)V

    .line 1379
    iget-object v2, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v2, v1}, Lorg/eclipse/jgit/lib/Repository;->writeCherryPickHead(Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 1380
    iget-object v2, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v2, v1}, Lorg/eclipse/jgit/lib/Repository;->writeMergeHeads(Ljava/util/List;)V

    if-eqz v0, :cond_f9

    .line 1382
    sget-object p1, Lorg/eclipse/jgit/api/RebaseResult;->STASH_APPLY_CONFLICTS_RESULT:Lorg/eclipse/jgit/api/RebaseResult;
    :try_end_f9
    .catchall {:try_start_84 .. :try_end_f9} :catchall_ff

    .line 1386
    :cond_f9
    iget-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/ProgressMonitor;->endTask()V

    return-object p1

    :catchall_ff
    move-exception p1

    iget-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/ProgressMonitor;->endTask()V

    .line 1387
    throw p1

    .line 1332
    :cond_106
    :try_start_106
    new-instance p1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 1333
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->abortingRebaseFailedNoOrigHead:Ljava/lang/String;

    .line 1332
    invoke-direct {p1, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_112
    .catchall {:try_start_106 .. :try_end_112} :catchall_c

    .line 1348
    :goto_112
    iget-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/ProgressMonitor;->endTask()V

    .line 1349
    throw p1
.end method

.method private autoStash()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 361
    iget-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v0

    const-string v1, "rebase"

    const-string v2, "autostash"

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lorg/eclipse/jgit/lib/StoredConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_53

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 366
    invoke-direct {p0}, Lorg/eclipse/jgit/api/RebaseCommand;->getHead()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v1

    invoke-static {v1}, Lorg/eclipse/jgit/api/RebaseCommand;->getHeadName(Lorg/eclipse/jgit/lib/Ref;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lorg/eclipse/jgit/lib/Repository;->shortenRefName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v3

    const-string v1, "On {0}: autostash"

    .line 363
    invoke-static {v1, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 367
    iget-object v1, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-static {v1}, Lorg/eclipse/jgit/api/Git;->wrap(Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/api/Git;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/api/Git;->stashCreate()Lorg/eclipse/jgit/api/StashCreateCommand;

    move-result-object v1

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Lorg/eclipse/jgit/api/StashCreateCommand;->setRef(Ljava/lang/String;)Lorg/eclipse/jgit/api/StashCreateCommand;

    move-result-object v1

    .line 368
    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/api/StashCreateCommand;->setWorkingDirectoryMessage(Ljava/lang/String;)Lorg/eclipse/jgit/api/StashCreateCommand;

    move-result-object v0

    .line 370
    invoke-virtual {v0}, Lorg/eclipse/jgit/api/StashCreateCommand;->call()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    if-eqz v0, :cond_53

    .line 372
    iget-object v1, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    invoke-virtual {v1}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->getDir()Ljava/io/File;

    move-result-object v1

    invoke-static {v1}, Lorg/eclipse/jgit/util/FileUtils;->mkdir(Ljava/io/File;)V

    .line 373
    iget-object v1, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevCommit;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->createFile(Ljava/lang/String;Ljava/lang/String;)V

    :cond_53
    return-void
.end method

.method private autoStashApply()Z
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    .line 380
    iget-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    const-string v1, "autostash"

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->getFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_7b

    .line 381
    iget-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->readFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 382
    :try_start_16
    iget-object v3, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-static {v3}, Lorg/eclipse/jgit/api/Git;->wrap(Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/api/Git;

    move-result-object v3
    :try_end_1c
    .catchall {:try_start_16 .. :try_end_1c} :catchall_40

    .line 383
    :try_start_1c
    invoke-virtual {v3}, Lorg/eclipse/jgit/api/Git;->stashApply()Lorg/eclipse/jgit/api/StashApplyCommand;

    move-result-object v4

    invoke-virtual {v4, v0}, Lorg/eclipse/jgit/api/StashApplyCommand;->setStashRef(Ljava/lang/String;)Lorg/eclipse/jgit/api/StashApplyCommand;

    move-result-object v4

    .line 384
    invoke-virtual {v4, v1}, Lorg/eclipse/jgit/api/StashApplyCommand;->ignoreRepositoryState(Z)Lorg/eclipse/jgit/api/StashApplyCommand;

    move-result-object v4

    iget-object v5, p0, Lorg/eclipse/jgit/api/RebaseCommand;->strategy:Lorg/eclipse/jgit/merge/MergeStrategy;

    invoke-virtual {v4, v5}, Lorg/eclipse/jgit/api/StashApplyCommand;->setStrategy(Lorg/eclipse/jgit/merge/MergeStrategy;)Lorg/eclipse/jgit/api/StashApplyCommand;

    move-result-object v4

    .line 385
    invoke-virtual {v4}, Lorg/eclipse/jgit/api/StashApplyCommand;->call()Lorg/eclipse/jgit/lib/ObjectId;
    :try_end_31
    .catchall {:try_start_1c .. :try_end_31} :catchall_37

    if-eqz v3, :cond_7b

    .line 386
    :try_start_33
    invoke-virtual {v3}, Lorg/eclipse/jgit/api/Git;->close()V
    :try_end_36
    .catchall {:try_start_33 .. :try_end_36} :catchall_40

    goto :goto_7b

    :catchall_37
    move-exception v4

    if-eqz v3, :cond_3d

    :try_start_3a
    invoke-virtual {v3}, Lorg/eclipse/jgit/api/Git;->close()V

    :cond_3d
    throw v4
    :try_end_3e
    .catchall {:try_start_3a .. :try_end_3e} :catchall_3e

    :catchall_3e
    move-exception v3

    goto :goto_42

    :catchall_40
    move-exception v3

    move-object v4, v2

    :goto_42
    if-eqz v4, :cond_4a

    if-eq v4, v3, :cond_49

    :try_start_46
    invoke-virtual {v4, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_49
    move-object v3, v4

    :cond_4a
    throw v3
    :try_end_4b
    .catch Lorg/eclipse/jgit/api/errors/StashApplyFailureException; {:try_start_46 .. :try_end_4b} :catch_4b

    .line 388
    :catch_4b
    :try_start_4b
    new-instance v3, Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object v4, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v3, v4}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_52
    .catchall {:try_start_4b .. :try_end_52} :catchall_71

    .line 389
    :try_start_52
    iget-object v4, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v4, v0}, Lorg/eclipse/jgit/lib/Repository;->resolve(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    .line 390
    invoke-virtual {v3, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    .line 391
    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevCommit;->getAuthorIdent()Lorg/eclipse/jgit/lib/PersonIdent;

    move-result-object v4

    .line 392
    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevCommit;->getShortMessage()Ljava/lang/String;

    move-result-object v5

    .line 391
    invoke-direct {p0, v0, v4, v5}, Lorg/eclipse/jgit/api/RebaseCommand;->updateStashRef(Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/PersonIdent;Ljava/lang/String;)V
    :try_end_67
    .catchall {:try_start_52 .. :try_end_67} :catchall_6b

    .line 393
    :try_start_67
    invoke-virtual {v3}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    goto :goto_7c

    :catchall_6b
    move-exception v0

    move-object v2, v0

    invoke-virtual {v3}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    throw v2
    :try_end_71
    .catchall {:try_start_67 .. :try_end_71} :catchall_71

    :catchall_71
    move-exception v0

    if-eqz v2, :cond_7a

    if-eq v2, v0, :cond_79

    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_79
    move-object v0, v2

    :cond_7a
    throw v0

    :cond_7b
    :goto_7b
    const/4 v1, 0x0

    :goto_7c
    return v1
.end method

.method private calculatePickList(Lorg/eclipse/jgit/revwalk/RevCommit;)Ljava/util/List;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/revwalk/RevCommit;",
            ")",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/revwalk/RevCommit;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1150
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 1151
    :try_start_6
    new-instance v2, Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object v3, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v2, v3}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_d
    .catchall {:try_start_6 .. :try_end_d} :catchall_d0

    .line 1152
    :try_start_d
    sget-object v3, Lorg/eclipse/jgit/revwalk/RevSort;->TOPO_KEEP_BRANCH_TOGETHER:Lorg/eclipse/jgit/revwalk/RevSort;

    const/4 v4, 0x1

    invoke-virtual {v2, v3, v4}, Lorg/eclipse/jgit/revwalk/RevWalk;->sort(Lorg/eclipse/jgit/revwalk/RevSort;Z)V

    .line 1153
    sget-object v3, Lorg/eclipse/jgit/revwalk/RevSort;->COMMIT_TIME_DESC:Lorg/eclipse/jgit/revwalk/RevSort;

    invoke-virtual {v2, v3, v4}, Lorg/eclipse/jgit/revwalk/RevWalk;->sort(Lorg/eclipse/jgit/revwalk/RevSort;Z)V

    .line 1154
    iget-object v3, p0, Lorg/eclipse/jgit/api/RebaseCommand;->upstreamCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/revwalk/RevWalk;->lookupCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/revwalk/RevWalk;->markUninteresting(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    .line 1155
    invoke-virtual {v2, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->lookupCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/revwalk/RevWalk;->markStart(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    .line 1156
    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->iterator()Ljava/util/Iterator;

    move-result-object v3

    .line 1157
    :cond_2c
    :goto_2c
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5
    :try_end_30
    .catchall {:try_start_d .. :try_end_30} :catchall_ca

    if-nez v5, :cond_b5

    .line 1163
    :try_start_32
    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_35
    .catchall {:try_start_32 .. :try_end_35} :catchall_d0

    .line 1164
    invoke-static {v0}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    .line 1166
    iget-boolean v1, p0, Lorg/eclipse/jgit/api/RebaseCommand;->preserveMerges:Z

    if-eqz v1, :cond_b4

    .line 1169
    iget-object v1, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    invoke-virtual {v1}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->getRewrittenDir()Ljava/io/File;

    move-result-object v1

    const/4 v2, 0x0

    .line 1170
    invoke-static {v1, v2}, Lorg/eclipse/jgit/util/FileUtils;->mkdir(Ljava/io/File;Z)V

    .line 1171
    iget-object v3, p0, Lorg/eclipse/jgit/api/RebaseCommand;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v3}, Lorg/eclipse/jgit/revwalk/RevWalk;->reset()V

    .line 1172
    iget-object v3, p0, Lorg/eclipse/jgit/api/RebaseCommand;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    sget-object v4, Lorg/eclipse/jgit/revwalk/filter/RevFilter;->MERGE_BASE:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/revwalk/RevWalk;->setRevFilter(Lorg/eclipse/jgit/revwalk/filter/RevFilter;)V

    .line 1173
    iget-object v3, p0, Lorg/eclipse/jgit/api/RebaseCommand;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object v4, p0, Lorg/eclipse/jgit/api/RebaseCommand;->upstreamCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/revwalk/RevWalk;->markStart(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    .line 1174
    iget-object v3, p0, Lorg/eclipse/jgit/api/RebaseCommand;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v3, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->markStart(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    .line 1176
    :goto_5e
    iget-object p1, p0, Lorg/eclipse/jgit/api/RebaseCommand;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p1

    if-nez p1, :cond_a6

    .line 1180
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    .line 1181
    :goto_6a
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-nez p1, :cond_71

    goto :goto_b4

    .line 1182
    :cond_71
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    move-object v4, p1

    check-cast v4, Lorg/eclipse/jgit/revwalk/RevCommit;

    move p1, v2

    .line 1183
    :goto_79
    invoke-virtual {v4}, Lorg/eclipse/jgit/revwalk/RevCommit;->getParentCount()I

    move-result v5

    if-lt p1, v5, :cond_83

    .line 1192
    invoke-interface {v3}, Ljava/util/Iterator;->remove()V

    goto :goto_6a

    .line 1184
    :cond_83
    new-instance v5, Ljava/io/File;

    .line 1185
    invoke-virtual {v4, p1}, Lorg/eclipse/jgit/revwalk/RevCommit;->getParent(I)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v6

    invoke-virtual {v6}, Lorg/eclipse/jgit/revwalk/RevCommit;->getName()Ljava/lang/String;

    move-result-object v6

    .line 1184
    invoke-direct {v5, v1, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1185
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_a3

    .line 1187
    new-instance p1, Ljava/io/File;

    invoke-virtual {v4}, Lorg/eclipse/jgit/revwalk/RevCommit;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p1, v1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->createNewFile()Z

    goto :goto_6a

    :cond_a3
    add-int/lit8 p1, p1, 0x1

    goto :goto_79

    .line 1177
    :cond_a6
    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevCommit;->getName()Ljava/lang/String;

    move-result-object p1

    .line 1178
    iget-object v3, p0, Lorg/eclipse/jgit/api/RebaseCommand;->upstreamCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

    invoke-virtual {v3}, Lorg/eclipse/jgit/revwalk/RevCommit;->getName()Ljava/lang/String;

    move-result-object v3

    .line 1177
    invoke-static {v1, p1, v3}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->access$2(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_5e

    :cond_b4
    :goto_b4
    return-object v0

    .line 1158
    :cond_b5
    :try_start_b5
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 1159
    iget-boolean v6, p0, Lorg/eclipse/jgit/api/RebaseCommand;->preserveMerges:Z

    if-nez v6, :cond_c5

    invoke-virtual {v5}, Lorg/eclipse/jgit/revwalk/RevCommit;->getParentCount()I

    move-result v6

    if-ne v6, v4, :cond_2c

    .line 1160
    :cond_c5
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_c8
    .catchall {:try_start_b5 .. :try_end_c8} :catchall_ca

    goto/16 :goto_2c

    :catchall_ca
    move-exception p1

    move-object v1, p1

    .line 1163
    :try_start_cc
    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    throw v1
    :try_end_d0
    .catchall {:try_start_cc .. :try_end_d0} :catchall_d0

    :catchall_d0
    move-exception p1

    if-eqz v1, :cond_d9

    if-eq v1, p1, :cond_d8

    invoke-virtual {v1, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_d8
    move-object p1, v1

    :cond_d9
    throw p1
.end method

.method private checkParameters()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/WrongRepositoryStateException;
        }
    .end annotation

    .line 1286
    iget-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->operation:Lorg/eclipse/jgit/api/RebaseCommand$Operation;

    sget-object v1, Lorg/eclipse/jgit/api/RebaseCommand$Operation;->PROCESS_STEPS:Lorg/eclipse/jgit/api/RebaseCommand$Operation;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v0, v1, :cond_35

    .line 1287
    iget-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    const-string v1, "done"

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->getFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_17

    goto :goto_35

    .line 1288
    :cond_17
    new-instance v0, Lorg/eclipse/jgit/api/errors/WrongRepositoryStateException;

    .line 1289
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->wrongRepositoryState:Ljava/lang/String;

    new-array v3, v3, [Ljava/lang/Object;

    iget-object v4, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    .line 1290
    invoke-virtual {v4}, Lorg/eclipse/jgit/lib/Repository;->getRepositoryState()Lorg/eclipse/jgit/lib/RepositoryState;

    move-result-object v4

    invoke-virtual {v4}, Lorg/eclipse/jgit/lib/RepositoryState;->name()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v2

    .line 1288
    invoke-static {v1, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/errors/WrongRepositoryStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1292
    :cond_35
    :goto_35
    iget-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->operation:Lorg/eclipse/jgit/api/RebaseCommand$Operation;

    sget-object v1, Lorg/eclipse/jgit/api/RebaseCommand$Operation;->BEGIN:Lorg/eclipse/jgit/api/RebaseCommand$Operation;

    if-eq v0, v1, :cond_6d

    .line 1294
    invoke-static {}, Lorg/eclipse/jgit/api/RebaseCommand;->$SWITCH_TABLE$org$eclipse$jgit$lib$RepositoryState()[I

    move-result-object v0

    iget-object v1, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/Repository;->getRepositoryState()Lorg/eclipse/jgit/lib/RepositoryState;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RepositoryState;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_ba

    .line 1301
    :pswitch_4e
    new-instance v0, Lorg/eclipse/jgit/api/errors/WrongRepositoryStateException;

    .line 1302
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->wrongRepositoryState:Ljava/lang/String;

    new-array v3, v3, [Ljava/lang/Object;

    iget-object v4, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    .line 1303
    invoke-virtual {v4}, Lorg/eclipse/jgit/lib/Repository;->getRepositoryState()Lorg/eclipse/jgit/lib/RepositoryState;

    move-result-object v4

    invoke-virtual {v4}, Lorg/eclipse/jgit/lib/RepositoryState;->name()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v2

    .line 1301
    invoke-static {v1, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/errors/WrongRepositoryStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_6c
    return-void

    .line 1306
    :cond_6d
    invoke-static {}, Lorg/eclipse/jgit/api/RebaseCommand;->$SWITCH_TABLE$org$eclipse$jgit$lib$RepositoryState()[I

    move-result-object v0

    iget-object v1, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/Repository;->getRepositoryState()Lorg/eclipse/jgit/lib/RepositoryState;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RepositoryState;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x2

    if-ne v0, v1, :cond_9b

    .line 1308
    iget-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->upstreamCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

    if-eqz v0, :cond_85

    return-void

    .line 1309
    :cond_85
    new-instance v0, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 1310
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->missingRequiredParameter:Ljava/lang/String;

    new-array v3, v3, [Ljava/lang/Object;

    const-string v4, "upstream"

    aput-object v4, v3, v2

    invoke-static {v1, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 1309
    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1314
    :cond_9b
    new-instance v0, Lorg/eclipse/jgit/api/errors/WrongRepositoryStateException;

    .line 1315
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->wrongRepositoryState:Ljava/lang/String;

    new-array v3, v3, [Ljava/lang/Object;

    iget-object v4, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    .line 1316
    invoke-virtual {v4}, Lorg/eclipse/jgit/lib/Repository;->getRepositoryState()Lorg/eclipse/jgit/lib/RepositoryState;

    move-result-object v4

    invoke-virtual {v4}, Lorg/eclipse/jgit/lib/RepositoryState;->name()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v2

    .line 1314
    invoke-static {v1, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/errors/WrongRepositoryStateException;-><init>(Ljava/lang/String;)V

    throw v0

    nop

    :pswitch_data_ba
    .packed-switch 0x9
        :pswitch_6c
        :pswitch_6c
        :pswitch_4e
        :pswitch_6c
        :pswitch_6c
    .end packed-switch
.end method

.method private checkSteps(Ljava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/RebaseTodoLine;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/InvalidRebaseStepException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 695
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 697
    :cond_7
    sget-object v0, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->SQUASH:Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    const/4 v1, 0x0

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/lib/RebaseTodoLine;

    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/RebaseTodoLine;->getAction()Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2c

    .line 698
    sget-object v0, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->FIXUP:Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/lib/RebaseTodoLine;

    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/RebaseTodoLine;->getAction()Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4a

    .line 699
    :cond_2c
    iget-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    const-string v2, "done"

    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->getFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_4b

    .line 700
    iget-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->readFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_4b

    :cond_4a
    return-void

    .line 701
    :cond_4b
    new-instance v0, Lorg/eclipse/jgit/api/errors/InvalidRebaseStepException;

    .line 702
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->cannotSquashFixupWithoutPreviousCommit:Ljava/lang/String;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    .line 703
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/lib/RebaseTodoLine;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/RebaseTodoLine;->getAction()Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    move-result-object p1

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->name()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v3, v1

    .line 701
    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/api/errors/InvalidRebaseStepException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private checkoutCommit(Ljava/lang/String;Lorg/eclipse/jgit/revwalk/RevCommit;)Z
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/api/errors/CheckoutConflictException;
        }
    .end annotation

    const-string v0, "HEAD"

    .line 1407
    :try_start_2
    iget-object v1, p0, Lorg/eclipse/jgit/api/RebaseCommand;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object v2, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v2, v0}, Lorg/eclipse/jgit/lib/Repository;->resolve(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v1

    .line 1408
    new-instance v2, Lorg/eclipse/jgit/dircache/DirCacheCheckout;

    iget-object v3, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevCommit;->getTree()Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object v4

    .line 1409
    iget-object v5, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v5}, Lorg/eclipse/jgit/lib/Repository;->lockDirCache()Lorg/eclipse/jgit/dircache/DirCache;

    move-result-object v5

    invoke-virtual {p2}, Lorg/eclipse/jgit/revwalk/RevCommit;->getTree()Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object v6

    .line 1408
    invoke-direct {v2, v3, v4, v5, v6}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/dircache/DirCache;Lorg/eclipse/jgit/lib/ObjectId;)V

    const/4 v3, 0x1

    .line 1410
    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->setFailOnConflict(Z)V

    .line 1411
    iget-object v4, p0, Lorg/eclipse/jgit/api/RebaseCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-virtual {v2, v4}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->setProgressMonitor(Lorg/eclipse/jgit/lib/ProgressMonitor;)V
    :try_end_2c
    .catchall {:try_start_2 .. :try_end_2c} :catchall_9a

    .line 1413
    :try_start_2c
    invoke-virtual {v2}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->checkout()Z
    :try_end_2f
    .catch Lorg/eclipse/jgit/errors/CheckoutConflictException; {:try_start_2c .. :try_end_2f} :catch_8f
    .catchall {:try_start_2c .. :try_end_2f} :catchall_9a

    .line 1418
    :try_start_2f
    iget-object v2, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v2, v0, v3}, Lorg/eclipse/jgit/lib/Repository;->updateRef(Ljava/lang/String;Z)Lorg/eclipse/jgit/lib/RefUpdate;

    move-result-object v0

    .line 1419
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/RefUpdate;->setExpectedOldObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 1420
    invoke-virtual {v0, p2}, Lorg/eclipse/jgit/lib/RefUpdate;->setNewObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 1422
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "checkout: moving from "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1423
    invoke-static {p1}, Lorg/eclipse/jgit/lib/Repository;->shortenRefName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " to "

    .line 1424
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p2}, Lorg/eclipse/jgit/revwalk/RevCommit;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 1422
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    .line 1421
    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/lib/RefUpdate;->setRefLogMessage(Ljava/lang/String;Z)V

    .line 1425
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/RefUpdate;->forceUpdate()Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object p1

    .line 1426
    invoke-static {}, Lorg/eclipse/jgit/api/RebaseCommand;->$SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result()[I

    move-result-object p2

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result p1

    aget p1, p2, p1

    const/4 p2, 0x3

    if-eq p1, p2, :cond_84

    const/4 p2, 0x5

    if-eq p1, p2, :cond_84

    const/4 p2, 0x6

    if-ne p1, p2, :cond_78

    goto :goto_84

    .line 1432
    :cond_78
    new-instance p1, Ljava/io/IOException;

    .line 1433
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->couldNotRewindToUpstreamCommit:Ljava/lang/String;

    .line 1432
    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_84
    .catchall {:try_start_2f .. :try_end_84} :catchall_9a

    .line 1436
    :cond_84
    :goto_84
    iget-object p1, p0, Lorg/eclipse/jgit/api/RebaseCommand;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    .line 1437
    iget-object p1, p0, Lorg/eclipse/jgit/api/RebaseCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/ProgressMonitor;->endTask()V

    return v3

    :catch_8f
    move-exception p1

    .line 1415
    :try_start_90
    new-instance p2, Lorg/eclipse/jgit/api/errors/CheckoutConflictException;

    invoke-virtual {v2}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->getConflicts()Ljava/util/List;

    move-result-object v0

    invoke-direct {p2, v0, p1}, Lorg/eclipse/jgit/api/errors/CheckoutConflictException;-><init>(Ljava/util/List;Lorg/eclipse/jgit/errors/CheckoutConflictException;)V

    throw p2
    :try_end_9a
    .catchall {:try_start_90 .. :try_end_9a} :catchall_9a

    :catchall_9a
    move-exception p1

    .line 1436
    iget-object p2, p0, Lorg/eclipse/jgit/api/RebaseCommand;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {p2}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    .line 1437
    iget-object p2, p0, Lorg/eclipse/jgit/api/RebaseCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-interface {p2}, Lorg/eclipse/jgit/lib/ProgressMonitor;->endTask()V

    .line 1438
    throw p1
.end method

.method private checkoutCurrentHead()Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/api/errors/NoHeadException;
        }
    .end annotation

    .line 911
    iget-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    const-string v1, "HEAD^{tree}"

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/Repository;->resolve(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    if-eqz v0, :cond_87

    .line 915
    iget-object v1, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/Repository;->lockDirCache()Lorg/eclipse/jgit/dircache/DirCache;

    move-result-object v1

    .line 917
    :try_start_10
    new-instance v2, Lorg/eclipse/jgit/dircache/DirCacheCheckout;

    iget-object v3, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v2, v3, v1, v0}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/dircache/DirCache;Lorg/eclipse/jgit/lib/ObjectId;)V

    const/4 v0, 0x0

    .line 918
    invoke-virtual {v2, v0}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->setFailOnConflict(Z)V

    .line 919
    iget-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-virtual {v2, v0}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->setProgressMonitor(Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    .line 920
    invoke-virtual {v2}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->checkout()Z

    move-result v0

    if-eqz v0, :cond_57

    .line 922
    invoke-virtual {v2}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->getToBeDeleted()Ljava/util/List;

    move-result-object v0

    .line 923
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2e
    :goto_2e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_35

    goto :goto_57

    :cond_35
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 924
    new-instance v3, Ljava/io/File;

    iget-object v4, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v4}, Lorg/eclipse/jgit/lib/Repository;->getWorkTree()Ljava/io/File;

    move-result-object v4

    invoke-direct {v3, v4, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 925
    iget-object v2, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/Repository;->getFS()Lorg/eclipse/jgit/util/FS;

    move-result-object v2

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/util/FS;->exists(Ljava/io/File;)Z

    move-result v2

    if-eqz v2, :cond_2e

    const/4 v2, 0x3

    .line 926
    invoke-static {v3, v2}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;I)V
    :try_end_56
    .catchall {:try_start_10 .. :try_end_56} :catchall_82

    goto :goto_2e

    .line 931
    :cond_57
    :goto_57
    invoke-virtual {v1}, Lorg/eclipse/jgit/dircache/DirCache;->unlock()V

    const/4 v0, 0x0

    .line 933
    :try_start_5b
    new-instance v1, Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object v2, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v1, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_62
    .catchall {:try_start_5b .. :try_end_62} :catchall_77

    .line 934
    :try_start_62
    iget-object v2, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    const-string v3, "HEAD"

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/lib/Repository;->resolve(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v2
    :try_end_6e
    .catchall {:try_start_62 .. :try_end_6e} :catchall_72

    .line 936
    :try_start_6e
    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    return-object v2

    :catchall_72
    move-exception v0

    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    throw v0
    :try_end_77
    .catchall {:try_start_6e .. :try_end_77} :catchall_77

    :catchall_77
    move-exception v1

    if-eqz v0, :cond_80

    if-eq v0, v1, :cond_81

    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_81

    :cond_80
    move-object v0, v1

    :cond_81
    :goto_81
    throw v0

    :catchall_82
    move-exception v0

    .line 931
    invoke-virtual {v1}, Lorg/eclipse/jgit/dircache/DirCache;->unlock()V

    .line 932
    throw v0

    .line 913
    :cond_87
    new-instance v0, Lorg/eclipse/jgit/api/errors/NoHeadException;

    .line 914
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->cannotRebaseWithoutCurrentHead:Ljava/lang/String;

    .line 913
    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/errors/NoHeadException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private cherryPickCommit(Lorg/eclipse/jgit/revwalk/RevCommit;)Lorg/eclipse/jgit/api/RebaseResult;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/api/errors/GitAPIException;,
            Lorg/eclipse/jgit/api/errors/NoMessageException;,
            Lorg/eclipse/jgit/api/errors/UnmergedPathsException;,
            Lorg/eclipse/jgit/api/errors/ConcurrentRefUpdateException;,
            Lorg/eclipse/jgit/api/errors/WrongRepositoryStateException;,
            Lorg/eclipse/jgit/api/errors/NoHeadException;
        }
    .end annotation

    .line 479
    :try_start_0
    iget-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    .line 480
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->applyingCommit:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    .line 481
    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevCommit;->getShortMessage()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    .line 479
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, v4}, Lorg/eclipse/jgit/lib/ProgressMonitor;->beginTask(Ljava/lang/String;I)V

    .line 482
    iget-boolean v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->preserveMerges:Z

    if-eqz v0, :cond_27

    .line 483
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/RebaseCommand;->cherryPickCommitPreservingMerges(Lorg/eclipse/jgit/revwalk/RevCommit;)Lorg/eclipse/jgit/api/RebaseResult;

    move-result-object p1
    :try_end_21
    .catchall {:try_start_0 .. :try_end_21} :catchall_2c

    .line 487
    :goto_21
    iget-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/ProgressMonitor;->endTask()V

    return-object p1

    .line 485
    :cond_27
    :try_start_27
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/RebaseCommand;->cherryPickCommitFlattening(Lorg/eclipse/jgit/revwalk/RevCommit;)Lorg/eclipse/jgit/api/RebaseResult;

    move-result-object p1
    :try_end_2b
    .catchall {:try_start_27 .. :try_end_2b} :catchall_2c

    goto :goto_21

    :catchall_2c
    move-exception p1

    .line 487
    iget-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/ProgressMonitor;->endTask()V

    .line 488
    throw p1
.end method

.method private cherryPickCommitFlattening(Lorg/eclipse/jgit/revwalk/RevCommit;)Lorg/eclipse/jgit/api/RebaseResult;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/api/errors/GitAPIException;,
            Lorg/eclipse/jgit/api/errors/NoMessageException;,
            Lorg/eclipse/jgit/api/errors/UnmergedPathsException;,
            Lorg/eclipse/jgit/api/errors/ConcurrentRefUpdateException;,
            Lorg/eclipse/jgit/api/errors/WrongRepositoryStateException;,
            Lorg/eclipse/jgit/api/errors/NoHeadException;
        }
    .end annotation

    .line 498
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/api/RebaseCommand;->tryFastForward(Lorg/eclipse/jgit/revwalk/RevCommit;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->newHead:Lorg/eclipse/jgit/revwalk/RevCommit;

    const/4 v1, 0x1

    if-eqz v0, :cond_b

    move v0, v1

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    .line 499
    :goto_c
    iput-boolean v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->lastStepWasForward:Z

    const/4 v2, 0x0

    if-nez v0, :cond_99

    .line 504
    invoke-direct {p0}, Lorg/eclipse/jgit/api/RebaseCommand;->getOurCommitName()Ljava/lang/String;

    move-result-object v0

    .line 505
    :try_start_15
    new-instance v3, Lorg/eclipse/jgit/api/Git;

    iget-object v4, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v3, v4}, Lorg/eclipse/jgit/api/Git;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_1c
    .catchall {:try_start_15 .. :try_end_1c} :catchall_8f

    .line 506
    :try_start_1c
    invoke-virtual {v3}, Lorg/eclipse/jgit/api/Git;->cherryPick()Lorg/eclipse/jgit/api/CherryPickCommand;

    move-result-object v4

    .line 507
    invoke-virtual {v4, p1}, Lorg/eclipse/jgit/api/CherryPickCommand;->include(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/api/CherryPickCommand;

    move-result-object v4

    .line 508
    invoke-virtual {v4, v0}, Lorg/eclipse/jgit/api/CherryPickCommand;->setOurCommitName(Ljava/lang/String;)Lorg/eclipse/jgit/api/CherryPickCommand;

    move-result-object v0

    const-string v4, "rebase:"

    .line 509
    invoke-virtual {v0, v4}, Lorg/eclipse/jgit/api/CherryPickCommand;->setReflogPrefix(Ljava/lang/String;)Lorg/eclipse/jgit/api/CherryPickCommand;

    move-result-object v0

    .line 510
    iget-object v4, p0, Lorg/eclipse/jgit/api/RebaseCommand;->strategy:Lorg/eclipse/jgit/merge/MergeStrategy;

    invoke-virtual {v0, v4}, Lorg/eclipse/jgit/api/CherryPickCommand;->setStrategy(Lorg/eclipse/jgit/merge/MergeStrategy;)Lorg/eclipse/jgit/api/CherryPickCommand;

    move-result-object v0

    .line 511
    iget-object v4, p0, Lorg/eclipse/jgit/api/RebaseCommand;->contentStrategy:Lorg/eclipse/jgit/merge/ContentMergeStrategy;

    invoke-virtual {v0, v4}, Lorg/eclipse/jgit/api/CherryPickCommand;->setContentMergeStrategy(Lorg/eclipse/jgit/merge/ContentMergeStrategy;)Lorg/eclipse/jgit/api/CherryPickCommand;

    move-result-object v0

    .line 512
    invoke-virtual {v0}, Lorg/eclipse/jgit/api/CherryPickCommand;->call()Lorg/eclipse/jgit/api/CherryPickResult;

    move-result-object v0

    .line 513
    invoke-static {}, Lorg/eclipse/jgit/api/RebaseCommand;->$SWITCH_TABLE$org$eclipse$jgit$api$CherryPickResult$CherryPickStatus()[I

    move-result-object v4

    invoke-virtual {v0}, Lorg/eclipse/jgit/api/CherryPickResult;->getStatus()Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;

    move-result-object v5

    invoke-virtual {v5}, Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;->ordinal()I

    move-result v5

    aget v4, v4, v5

    if-eq v4, v1, :cond_7f

    const/4 v1, 0x2

    if-eq v4, v1, :cond_5f

    const/4 v0, 0x3

    if-eq v4, v0, :cond_55

    goto :goto_85

    .line 521
    :cond_55
    sget-object v0, Lorg/eclipse/jgit/api/RebaseResult$Status;->STOPPED:Lorg/eclipse/jgit/api/RebaseResult$Status;

    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/api/RebaseCommand;->stop(Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/api/RebaseResult$Status;)Lorg/eclipse/jgit/api/RebaseResult;

    move-result-object p1
    :try_end_5b
    .catchall {:try_start_1c .. :try_end_5b} :catchall_89

    .line 525
    :try_start_5b
    invoke-virtual {v3}, Lorg/eclipse/jgit/api/Git;->close()V
    :try_end_5e
    .catchall {:try_start_5b .. :try_end_5e} :catchall_8f

    return-object p1

    .line 515
    :cond_5f
    :try_start_5f
    iget-object v1, p0, Lorg/eclipse/jgit/api/RebaseCommand;->operation:Lorg/eclipse/jgit/api/RebaseCommand$Operation;

    sget-object v4, Lorg/eclipse/jgit/api/RebaseCommand$Operation;->BEGIN:Lorg/eclipse/jgit/api/RebaseCommand$Operation;

    if-ne v1, v4, :cond_75

    .line 517
    invoke-virtual {v0}, Lorg/eclipse/jgit/api/CherryPickResult;->getFailingPaths()Ljava/util/Map;

    move-result-object p1

    invoke-static {p1}, Lorg/eclipse/jgit/api/RebaseResult;->failed(Ljava/util/Map;)Lorg/eclipse/jgit/api/RebaseResult;

    move-result-object p1

    .line 516
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/RebaseCommand;->abort(Lorg/eclipse/jgit/api/RebaseResult;)Lorg/eclipse/jgit/api/RebaseResult;

    move-result-object p1
    :try_end_71
    .catchall {:try_start_5f .. :try_end_71} :catchall_89

    .line 525
    :try_start_71
    invoke-virtual {v3}, Lorg/eclipse/jgit/api/Git;->close()V
    :try_end_74
    .catchall {:try_start_71 .. :try_end_74} :catchall_8f

    return-object p1

    .line 519
    :cond_75
    :try_start_75
    sget-object v0, Lorg/eclipse/jgit/api/RebaseResult$Status;->STOPPED:Lorg/eclipse/jgit/api/RebaseResult$Status;

    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/api/RebaseCommand;->stop(Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/api/RebaseResult$Status;)Lorg/eclipse/jgit/api/RebaseResult;

    move-result-object p1
    :try_end_7b
    .catchall {:try_start_75 .. :try_end_7b} :catchall_89

    .line 525
    :try_start_7b
    invoke-virtual {v3}, Lorg/eclipse/jgit/api/Git;->close()V
    :try_end_7e
    .catchall {:try_start_7b .. :try_end_7e} :catchall_8f

    return-object p1

    .line 523
    :cond_7f
    :try_start_7f
    invoke-virtual {v0}, Lorg/eclipse/jgit/api/CherryPickResult;->getNewHead()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/api/RebaseCommand;->newHead:Lorg/eclipse/jgit/revwalk/RevCommit;
    :try_end_85
    .catchall {:try_start_7f .. :try_end_85} :catchall_89

    .line 525
    :goto_85
    :try_start_85
    invoke-virtual {v3}, Lorg/eclipse/jgit/api/Git;->close()V

    goto :goto_99

    :catchall_89
    move-exception p1

    move-object v2, p1

    invoke-virtual {v3}, Lorg/eclipse/jgit/api/Git;->close()V

    throw v2
    :try_end_8f
    .catchall {:try_start_85 .. :try_end_8f} :catchall_8f

    :catchall_8f
    move-exception p1

    if-eqz v2, :cond_98

    if-eq v2, p1, :cond_97

    invoke-virtual {v2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_97
    move-object p1, v2

    :cond_98
    throw p1

    :cond_99
    :goto_99
    return-object v2
.end method

.method private cherryPickCommitPreservingMerges(Lorg/eclipse/jgit/revwalk/RevCommit;)Lorg/eclipse/jgit/api/RebaseResult;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/api/errors/GitAPIException;,
            Lorg/eclipse/jgit/api/errors/NoMessageException;,
            Lorg/eclipse/jgit/api/errors/UnmergedPathsException;,
            Lorg/eclipse/jgit/api/errors/ConcurrentRefUpdateException;,
            Lorg/eclipse/jgit/api/errors/WrongRepositoryStateException;,
            Lorg/eclipse/jgit/api/errors/NoHeadException;
        }
    .end annotation

    .line 535
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/RebaseCommand;->writeCurrentCommit(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    .line 537
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/RebaseCommand;->getNewParents(Lorg/eclipse/jgit/revwalk/RevCommit;)Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x1

    move v2, v1

    move v3, v2

    .line 539
    :goto_a
    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevCommit;->getParentCount()I

    move-result v4

    if-lt v2, v4, :cond_1a3

    const/4 v2, 0x0

    if-eqz v3, :cond_18

    .line 545
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/api/RebaseCommand;->tryFastForward(Lorg/eclipse/jgit/revwalk/RevCommit;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v4

    goto :goto_19

    :cond_18
    move-object v4, v2

    :goto_19
    iput-object v4, p0, Lorg/eclipse/jgit/api/RebaseCommand;->newHead:Lorg/eclipse/jgit/revwalk/RevCommit;

    const/4 v5, 0x0

    if-eqz v4, :cond_20

    move v4, v1

    goto :goto_21

    :cond_20
    move v4, v5

    .line 546
    :goto_21
    iput-boolean v4, p0, Lorg/eclipse/jgit/api/RebaseCommand;->lastStepWasForward:Z

    if-nez v4, :cond_1a2

    .line 548
    invoke-direct {p0}, Lorg/eclipse/jgit/api/RebaseCommand;->getHead()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v4

    invoke-interface {v4}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v4

    .line 551
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/eclipse/jgit/lib/AnyObjectId;

    invoke-static {v4, v6}, Lorg/eclipse/jgit/lib/AnyObjectId;->isEqual(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v6

    if-nez v6, :cond_46

    .line 552
    invoke-virtual {v4}, Lorg/eclipse/jgit/lib/ObjectId;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/eclipse/jgit/revwalk/RevCommit;

    invoke-direct {p0, v4, v6}, Lorg/eclipse/jgit/api/RebaseCommand;->checkoutCommit(Ljava/lang/String;Lorg/eclipse/jgit/revwalk/RevCommit;)Z

    .line 557
    :cond_46
    :try_start_46
    new-instance v4, Lorg/eclipse/jgit/api/Git;

    iget-object v6, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v4, v6}, Lorg/eclipse/jgit/api/Git;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_4d
    .catchall {:try_start_46 .. :try_end_4d} :catchall_198

    const-string v6, "rebase: "

    if-eqz v3, :cond_fa

    .line 559
    :try_start_51
    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevCommit;->getParentCount()I

    move-result v3

    if-le v3, v1, :cond_58

    move v5, v1

    .line 560
    :cond_58
    invoke-direct {p0}, Lorg/eclipse/jgit/api/RebaseCommand;->getOurCommitName()Ljava/lang/String;

    move-result-object v3

    .line 561
    invoke-virtual {v4}, Lorg/eclipse/jgit/api/Git;->cherryPick()Lorg/eclipse/jgit/api/CherryPickCommand;

    move-result-object v7

    .line 562
    invoke-virtual {v7, p1}, Lorg/eclipse/jgit/api/CherryPickCommand;->include(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/api/CherryPickCommand;

    move-result-object v7

    .line 563
    invoke-virtual {v7, v3}, Lorg/eclipse/jgit/api/CherryPickCommand;->setOurCommitName(Ljava/lang/String;)Lorg/eclipse/jgit/api/CherryPickCommand;

    move-result-object v3

    const-string v7, "rebase:"

    .line 564
    invoke-virtual {v3, v7}, Lorg/eclipse/jgit/api/CherryPickCommand;->setReflogPrefix(Ljava/lang/String;)Lorg/eclipse/jgit/api/CherryPickCommand;

    move-result-object v3

    .line 565
    iget-object v7, p0, Lorg/eclipse/jgit/api/RebaseCommand;->strategy:Lorg/eclipse/jgit/merge/MergeStrategy;

    invoke-virtual {v3, v7}, Lorg/eclipse/jgit/api/CherryPickCommand;->setStrategy(Lorg/eclipse/jgit/merge/MergeStrategy;)Lorg/eclipse/jgit/api/CherryPickCommand;

    move-result-object v3

    .line 566
    iget-object v7, p0, Lorg/eclipse/jgit/api/RebaseCommand;->contentStrategy:Lorg/eclipse/jgit/merge/ContentMergeStrategy;

    invoke-virtual {v3, v7}, Lorg/eclipse/jgit/api/CherryPickCommand;->setContentMergeStrategy(Lorg/eclipse/jgit/merge/ContentMergeStrategy;)Lorg/eclipse/jgit/api/CherryPickCommand;

    move-result-object v3

    if-eqz v5, :cond_85

    .line 568
    invoke-virtual {v3, v1}, Lorg/eclipse/jgit/api/CherryPickCommand;->setMainlineParentNumber(I)Lorg/eclipse/jgit/api/CherryPickCommand;

    .line 570
    invoke-virtual {v3, v1}, Lorg/eclipse/jgit/api/CherryPickCommand;->setNoCommit(Z)Lorg/eclipse/jgit/api/CherryPickCommand;

    .line 571
    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/api/RebaseCommand;->writeMergeInfo(Lorg/eclipse/jgit/revwalk/RevCommit;Ljava/util/List;)V

    .line 573
    :cond_85
    invoke-virtual {v3}, Lorg/eclipse/jgit/api/CherryPickCommand;->call()Lorg/eclipse/jgit/api/CherryPickResult;

    move-result-object v0

    .line 574
    invoke-static {}, Lorg/eclipse/jgit/api/RebaseCommand;->$SWITCH_TABLE$org$eclipse$jgit$api$CherryPickResult$CherryPickStatus()[I

    move-result-object v3

    invoke-virtual {v0}, Lorg/eclipse/jgit/api/CherryPickResult;->getStatus()Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;

    move-result-object v7

    invoke-virtual {v7}, Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;->ordinal()I

    move-result v7

    aget v3, v3, v7

    if-eq v3, v1, :cond_cb

    const/4 v1, 0x2

    if-eq v3, v1, :cond_ab

    const/4 v0, 0x3

    if-eq v3, v0, :cond_a1

    goto/16 :goto_15a

    .line 582
    :cond_a1
    sget-object v0, Lorg/eclipse/jgit/api/RebaseResult$Status;->STOPPED:Lorg/eclipse/jgit/api/RebaseResult$Status;

    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/api/RebaseCommand;->stop(Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/api/RebaseResult$Status;)Lorg/eclipse/jgit/api/RebaseResult;

    move-result-object p1
    :try_end_a7
    .catchall {:try_start_51 .. :try_end_a7} :catchall_192

    .line 623
    :try_start_a7
    invoke-virtual {v4}, Lorg/eclipse/jgit/api/Git;->close()V
    :try_end_aa
    .catchall {:try_start_a7 .. :try_end_aa} :catchall_198

    return-object p1

    .line 576
    :cond_ab
    :try_start_ab
    iget-object v1, p0, Lorg/eclipse/jgit/api/RebaseCommand;->operation:Lorg/eclipse/jgit/api/RebaseCommand$Operation;

    sget-object v3, Lorg/eclipse/jgit/api/RebaseCommand$Operation;->BEGIN:Lorg/eclipse/jgit/api/RebaseCommand$Operation;

    if-ne v1, v3, :cond_c1

    .line 578
    invoke-virtual {v0}, Lorg/eclipse/jgit/api/CherryPickResult;->getFailingPaths()Ljava/util/Map;

    move-result-object p1

    .line 577
    invoke-static {p1}, Lorg/eclipse/jgit/api/RebaseResult;->failed(Ljava/util/Map;)Lorg/eclipse/jgit/api/RebaseResult;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/RebaseCommand;->abort(Lorg/eclipse/jgit/api/RebaseResult;)Lorg/eclipse/jgit/api/RebaseResult;

    move-result-object p1
    :try_end_bd
    .catchall {:try_start_ab .. :try_end_bd} :catchall_192

    .line 623
    :try_start_bd
    invoke-virtual {v4}, Lorg/eclipse/jgit/api/Git;->close()V
    :try_end_c0
    .catchall {:try_start_bd .. :try_end_c0} :catchall_198

    return-object p1

    .line 580
    :cond_c1
    :try_start_c1
    sget-object v0, Lorg/eclipse/jgit/api/RebaseResult$Status;->STOPPED:Lorg/eclipse/jgit/api/RebaseResult$Status;

    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/api/RebaseCommand;->stop(Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/api/RebaseResult$Status;)Lorg/eclipse/jgit/api/RebaseResult;

    move-result-object p1
    :try_end_c7
    .catchall {:try_start_c1 .. :try_end_c7} :catchall_192

    .line 623
    :try_start_c7
    invoke-virtual {v4}, Lorg/eclipse/jgit/api/Git;->close()V
    :try_end_ca
    .catchall {:try_start_c7 .. :try_end_ca} :catchall_198

    return-object p1

    :cond_cb
    if-eqz v5, :cond_f3

    .line 587
    :try_start_cd
    invoke-virtual {v4}, Lorg/eclipse/jgit/api/Git;->commit()Lorg/eclipse/jgit/api/CommitCommand;

    move-result-object v0

    .line 588
    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevCommit;->getAuthorIdent()Lorg/eclipse/jgit/lib/PersonIdent;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/api/CommitCommand;->setAuthor(Lorg/eclipse/jgit/lib/PersonIdent;)Lorg/eclipse/jgit/api/CommitCommand;

    .line 589
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 590
    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevCommit;->getShortMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 589
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/api/CommitCommand;->setReflogComment(Ljava/lang/String;)Lorg/eclipse/jgit/api/CommitCommand;

    .line 591
    invoke-virtual {v0}, Lorg/eclipse/jgit/api/CommitCommand;->call()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/api/RebaseCommand;->newHead:Lorg/eclipse/jgit/revwalk/RevCommit;

    goto :goto_15a

    .line 593
    :cond_f3
    invoke-virtual {v0}, Lorg/eclipse/jgit/api/CherryPickResult;->getNewHead()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/api/RebaseCommand;->newHead:Lorg/eclipse/jgit/revwalk/RevCommit;

    goto :goto_15a

    .line 599
    :cond_fa
    invoke-virtual {v4}, Lorg/eclipse/jgit/api/Git;->merge()Lorg/eclipse/jgit/api/MergeCommand;

    move-result-object v3

    .line 600
    sget-object v7, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;->NO_FF:Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;

    invoke-virtual {v3, v7}, Lorg/eclipse/jgit/api/MergeCommand;->setFastForward(Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;)Lorg/eclipse/jgit/api/MergeCommand;

    move-result-object v3

    .line 601
    iget-object v7, p0, Lorg/eclipse/jgit/api/RebaseCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-virtual {v3, v7}, Lorg/eclipse/jgit/api/MergeCommand;->setProgressMonitor(Lorg/eclipse/jgit/lib/ProgressMonitor;)Lorg/eclipse/jgit/api/MergeCommand;

    move-result-object v3

    .line 602
    iget-object v7, p0, Lorg/eclipse/jgit/api/RebaseCommand;->strategy:Lorg/eclipse/jgit/merge/MergeStrategy;

    invoke-virtual {v3, v7}, Lorg/eclipse/jgit/api/MergeCommand;->setStrategy(Lorg/eclipse/jgit/merge/MergeStrategy;)Lorg/eclipse/jgit/api/MergeCommand;

    move-result-object v3

    .line 603
    iget-object v7, p0, Lorg/eclipse/jgit/api/RebaseCommand;->contentStrategy:Lorg/eclipse/jgit/merge/ContentMergeStrategy;

    invoke-virtual {v3, v7}, Lorg/eclipse/jgit/api/MergeCommand;->setContentMergeStrategy(Lorg/eclipse/jgit/merge/ContentMergeStrategy;)Lorg/eclipse/jgit/api/MergeCommand;

    move-result-object v3

    .line 604
    invoke-virtual {v3, v5}, Lorg/eclipse/jgit/api/MergeCommand;->setCommit(Z)Lorg/eclipse/jgit/api/MergeCommand;

    move-result-object v3

    .line 605
    :goto_11a
    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevCommit;->getParentCount()I

    move-result v5

    if-lt v1, v5, :cond_186

    .line 607
    invoke-virtual {v3}, Lorg/eclipse/jgit/api/MergeCommand;->call()Lorg/eclipse/jgit/api/MergeResult;

    move-result-object v0

    .line 608
    invoke-virtual {v0}, Lorg/eclipse/jgit/api/MergeResult;->getMergeStatus()Lorg/eclipse/jgit/api/MergeResult$MergeStatus;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/api/MergeResult$MergeStatus;->isSuccessful()Z

    move-result v1

    if-eqz v1, :cond_15e

    .line 609
    invoke-virtual {v4}, Lorg/eclipse/jgit/api/Git;->commit()Lorg/eclipse/jgit/api/CommitCommand;

    move-result-object v0

    .line 610
    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevCommit;->getAuthorIdent()Lorg/eclipse/jgit/lib/PersonIdent;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/api/CommitCommand;->setAuthor(Lorg/eclipse/jgit/lib/PersonIdent;)Lorg/eclipse/jgit/api/CommitCommand;

    .line 611
    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevCommit;->getFullMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/api/CommitCommand;->setMessage(Ljava/lang/String;)Lorg/eclipse/jgit/api/CommitCommand;

    .line 612
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 613
    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevCommit;->getShortMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 612
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/api/CommitCommand;->setReflogComment(Ljava/lang/String;)Lorg/eclipse/jgit/api/CommitCommand;

    .line 614
    invoke-virtual {v0}, Lorg/eclipse/jgit/api/CommitCommand;->call()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/api/RebaseCommand;->newHead:Lorg/eclipse/jgit/revwalk/RevCommit;
    :try_end_15a
    .catchall {:try_start_cd .. :try_end_15a} :catchall_192

    .line 623
    :goto_15a
    :try_start_15a
    invoke-virtual {v4}, Lorg/eclipse/jgit/api/Git;->close()V
    :try_end_15d
    .catchall {:try_start_15a .. :try_end_15d} :catchall_198

    goto :goto_1a2

    .line 616
    :cond_15e
    :try_start_15e
    iget-object v1, p0, Lorg/eclipse/jgit/api/RebaseCommand;->operation:Lorg/eclipse/jgit/api/RebaseCommand$Operation;

    sget-object v3, Lorg/eclipse/jgit/api/RebaseCommand$Operation;->BEGIN:Lorg/eclipse/jgit/api/RebaseCommand$Operation;

    if-ne v1, v3, :cond_17c

    .line 617
    invoke-virtual {v0}, Lorg/eclipse/jgit/api/MergeResult;->getMergeStatus()Lorg/eclipse/jgit/api/MergeResult$MergeStatus;

    move-result-object v1

    sget-object v3, Lorg/eclipse/jgit/api/MergeResult$MergeStatus;->FAILED:Lorg/eclipse/jgit/api/MergeResult$MergeStatus;

    if-ne v1, v3, :cond_17c

    .line 619
    invoke-virtual {v0}, Lorg/eclipse/jgit/api/MergeResult;->getFailingPaths()Ljava/util/Map;

    move-result-object p1

    invoke-static {p1}, Lorg/eclipse/jgit/api/RebaseResult;->failed(Ljava/util/Map;)Lorg/eclipse/jgit/api/RebaseResult;

    move-result-object p1

    .line 618
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/RebaseCommand;->abort(Lorg/eclipse/jgit/api/RebaseResult;)Lorg/eclipse/jgit/api/RebaseResult;

    move-result-object p1
    :try_end_178
    .catchall {:try_start_15e .. :try_end_178} :catchall_192

    .line 623
    :try_start_178
    invoke-virtual {v4}, Lorg/eclipse/jgit/api/Git;->close()V
    :try_end_17b
    .catchall {:try_start_178 .. :try_end_17b} :catchall_198

    return-object p1

    .line 620
    :cond_17c
    :try_start_17c
    sget-object v0, Lorg/eclipse/jgit/api/RebaseResult$Status;->STOPPED:Lorg/eclipse/jgit/api/RebaseResult$Status;

    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/api/RebaseCommand;->stop(Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/api/RebaseResult$Status;)Lorg/eclipse/jgit/api/RebaseResult;

    move-result-object p1
    :try_end_182
    .catchall {:try_start_17c .. :try_end_182} :catchall_192

    .line 623
    :try_start_182
    invoke-virtual {v4}, Lorg/eclipse/jgit/api/Git;->close()V
    :try_end_185
    .catchall {:try_start_182 .. :try_end_185} :catchall_198

    return-object p1

    .line 606
    :cond_186
    :try_start_186
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/eclipse/jgit/lib/AnyObjectId;

    invoke-virtual {v3, v5}, Lorg/eclipse/jgit/api/MergeCommand;->include(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/api/MergeCommand;
    :try_end_18f
    .catchall {:try_start_186 .. :try_end_18f} :catchall_192

    add-int/lit8 v1, v1, 0x1

    goto :goto_11a

    :catchall_192
    move-exception p1

    move-object v2, p1

    .line 623
    :try_start_194
    invoke-virtual {v4}, Lorg/eclipse/jgit/api/Git;->close()V

    throw v2
    :try_end_198
    .catchall {:try_start_194 .. :try_end_198} :catchall_198

    :catchall_198
    move-exception p1

    if-eqz v2, :cond_1a1

    if-eq v2, p1, :cond_1a0

    invoke-virtual {v2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1a0
    move-object p1, v2

    :cond_1a1
    throw p1

    :cond_1a2
    :goto_1a2
    return-object v2

    .line 540
    :cond_1a3
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 541
    invoke-virtual {p1, v2}, Lorg/eclipse/jgit/revwalk/RevCommit;->getParent(I)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v5

    .line 540
    invoke-virtual {v4, v5}, Lorg/eclipse/jgit/revwalk/RevCommit;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v4

    and-int/2addr v3, v4

    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_a
.end method

.method private static composeSquashMessage(ZLorg/eclipse/jgit/revwalk/RevCommit;Ljava/lang/String;I)Ljava/lang/String;
    .registers 8

    .line 806
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 807
    invoke-static {p3}, Lorg/eclipse/jgit/api/RebaseCommand;->getOrdinal(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    .line 808
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->setLength(I)V

    const-string v2, "# This is a combination of "

    .line 809
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " commits.\n"

    .line 810
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0xa

    .line 813
    invoke-virtual {p2, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {p2, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    .line 812
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\n"

    .line 814
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p0, :cond_4d

    const-string p0, "# This is the "

    .line 816
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, " commit message:\n"

    .line 817
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 818
    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevCommit;->getFullMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_6f

    :cond_4d
    const-string p0, "# The "

    .line 820
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, " commit message will be skipped:\n# "

    .line 821
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 822
    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevCommit;->getFullMessage()Ljava/lang/String;

    move-result-object p0

    const-string p1, "([\n\r])"

    const-string p2, "$1# "

    invoke-virtual {p0, p1, p2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 825
    :goto_6f
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private continueRebase()Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 946
    iget-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->readDirCache()Lorg/eclipse/jgit/dircache/DirCache;

    move-result-object v0

    .line 947
    invoke-virtual {v0}, Lorg/eclipse/jgit/dircache/DirCache;->hasUnmergedPaths()Z

    move-result v1

    if-nez v1, :cond_8f

    const/4 v1, 0x0

    .line 953
    :try_start_d
    new-instance v2, Lorg/eclipse/jgit/treewalk/TreeWalk;

    iget-object v3, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v2, v3}, Lorg/eclipse/jgit/treewalk/TreeWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_14
    .catchall {:try_start_d .. :try_end_14} :catchall_85

    .line 954
    :try_start_14
    invoke-virtual {v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->reset()V

    const/4 v3, 0x1

    .line 955
    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/treewalk/TreeWalk;->setRecursive(Z)V

    .line 956
    new-instance v3, Lorg/eclipse/jgit/dircache/DirCacheIterator;

    invoke-direct {v3, v0}, Lorg/eclipse/jgit/dircache/DirCacheIterator;-><init>(Lorg/eclipse/jgit/dircache/DirCache;)V

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/treewalk/TreeWalk;->addTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)I

    .line 957
    iget-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    const-string v3, "HEAD^{tree}"

    invoke-virtual {v0, v3}, Lorg/eclipse/jgit/lib/Repository;->resolve(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    if-eqz v0, :cond_73

    .line 962
    invoke-virtual {v2, v0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->addTree(Lorg/eclipse/jgit/lib/AnyObjectId;)I

    .line 964
    sget-object v0, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;->ANY_DIFF:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    invoke-virtual {v2, v0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->setFilter(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)V

    .line 966
    invoke-virtual {v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->next()Z

    move-result v0
    :try_end_39
    .catchall {:try_start_14 .. :try_end_39} :catchall_7f

    .line 967
    :try_start_39
    invoke-virtual {v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->close()V
    :try_end_3c
    .catchall {:try_start_39 .. :try_end_3c} :catchall_85

    if-eqz v0, :cond_72

    .line 969
    :try_start_3e
    new-instance v0, Lorg/eclipse/jgit/api/Git;

    iget-object v2, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v2}, Lorg/eclipse/jgit/api/Git;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_45
    .catchall {:try_start_3e .. :try_end_45} :catchall_68

    .line 970
    :try_start_45
    invoke-virtual {v0}, Lorg/eclipse/jgit/api/Git;->commit()Lorg/eclipse/jgit/api/CommitCommand;

    move-result-object v2

    .line 971
    iget-object v3, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    const-string v4, "message"

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->readFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/api/CommitCommand;->setMessage(Ljava/lang/String;)Lorg/eclipse/jgit/api/CommitCommand;

    .line 972
    invoke-direct {p0}, Lorg/eclipse/jgit/api/RebaseCommand;->parseAuthor()Lorg/eclipse/jgit/lib/PersonIdent;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/api/CommitCommand;->setAuthor(Lorg/eclipse/jgit/lib/PersonIdent;)Lorg/eclipse/jgit/api/CommitCommand;

    .line 973
    invoke-virtual {v2}, Lorg/eclipse/jgit/api/CommitCommand;->call()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v2
    :try_end_5f
    .catchall {:try_start_45 .. :try_end_5f} :catchall_63

    .line 974
    :try_start_5f
    invoke-virtual {v0}, Lorg/eclipse/jgit/api/Git;->close()V

    return-object v2

    :catchall_63
    move-exception v1

    invoke-virtual {v0}, Lorg/eclipse/jgit/api/Git;->close()V

    throw v1
    :try_end_68
    .catchall {:try_start_5f .. :try_end_68} :catchall_68

    :catchall_68
    move-exception v0

    if-eqz v1, :cond_71

    if-eq v1, v0, :cond_70

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_70
    move-object v0, v1

    :cond_71
    throw v0

    :cond_72
    return-object v1

    .line 959
    :cond_73
    :try_start_73
    new-instance v0, Lorg/eclipse/jgit/api/errors/NoHeadException;

    .line 960
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->cannotRebaseWithoutCurrentHead:Ljava/lang/String;

    .line 959
    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/errors/NoHeadException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_7f
    .catchall {:try_start_73 .. :try_end_7f} :catchall_7f

    :catchall_7f
    move-exception v0

    move-object v1, v0

    .line 967
    :try_start_81
    invoke-virtual {v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->close()V

    throw v1
    :try_end_85
    .catchall {:try_start_81 .. :try_end_85} :catchall_85

    :catchall_85
    move-exception v0

    if-eqz v1, :cond_8e

    if-eq v1, v0, :cond_8d

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_8d
    move-object v0, v1

    :cond_8e
    throw v0

    .line 949
    :cond_8f
    new-instance v0, Lorg/eclipse/jgit/api/errors/UnmergedPathsException;

    invoke-direct {v0}, Lorg/eclipse/jgit/api/errors/UnmergedPathsException;-><init>()V

    throw v0
.end method

.method private doSquashFixup(ZLorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/lib/RebaseTodoLine;Ljava/io/File;Ljava/io/File;)Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    .line 713
    invoke-virtual {p5}, Ljava/io/File;->exists()Z

    move-result p5

    const-string v0, "message-fixup"

    const-string v1, "message-squash"

    if-nez p5, :cond_28

    .line 715
    iget-object p5, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    const-string v2, "HEAD"

    invoke-virtual {p5, v2}, Lorg/eclipse/jgit/lib/Repository;->resolve(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p5

    .line 716
    iget-object v2, p0, Lorg/eclipse/jgit/api/RebaseCommand;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v2, p5}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p5

    .line 719
    invoke-virtual {p5}, Lorg/eclipse/jgit/revwalk/RevCommit;->getFullMessage()Ljava/lang/String;

    move-result-object v2

    .line 718
    invoke-direct {p0, v1, v2}, Lorg/eclipse/jgit/api/RebaseCommand;->initializeSquashFixupFile(Ljava/lang/String;Ljava/lang/String;)V

    if-nez p1, :cond_28

    .line 722
    invoke-virtual {p5}, Lorg/eclipse/jgit/revwalk/RevCommit;->getFullMessage()Ljava/lang/String;

    move-result-object p5

    .line 721
    invoke-direct {p0, v0, p5}, Lorg/eclipse/jgit/api/RebaseCommand;->initializeSquashFixupFile(Ljava/lang/String;Ljava/lang/String;)V

    .line 724
    :cond_28
    iget-object p5, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    .line 725
    invoke-virtual {p5, v1}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->readFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p5

    .line 727
    invoke-static {p5}, Lorg/eclipse/jgit/api/RebaseCommand;->parseSquashFixupSequenceCount(Ljava/lang/String;)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    .line 729
    invoke-static {p1, p2, p5, v2}, Lorg/eclipse/jgit/api/RebaseCommand;->composeSquashMessage(ZLorg/eclipse/jgit/revwalk/RevCommit;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    .line 731
    iget-object p2, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    invoke-virtual {p2, v1, p1}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->createFile(Ljava/lang/String;Ljava/lang/String;)V

    .line 732
    invoke-virtual {p4}, Ljava/io/File;->exists()Z

    move-result p2

    if-eqz p2, :cond_48

    .line 733
    iget-object p2, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    invoke-virtual {p2, v0, p1}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->createFile(Ljava/lang/String;Ljava/lang/String;)V

    .line 736
    :cond_48
    invoke-virtual {p4}, Ljava/io/File;->exists()Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    .line 735
    invoke-direct {p0, p1, p3}, Lorg/eclipse/jgit/api/RebaseCommand;->squashIntoPrevious(ZLorg/eclipse/jgit/lib/RebaseTodoLine;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p1

    return-object p1
.end method

.method private finishRebase(Lorg/eclipse/jgit/revwalk/RevCommit;Z)Lorg/eclipse/jgit/api/RebaseResult;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    .line 681
    iget-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    const-string v1, "head-name"

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->readFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 682
    iget-object v1, p0, Lorg/eclipse/jgit/api/RebaseCommand;->upstreamCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

    invoke-direct {p0, v0, p1, v1}, Lorg/eclipse/jgit/api/RebaseCommand;->updateHead(Ljava/lang/String;Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/revwalk/RevCommit;)V

    .line 683
    invoke-direct {p0}, Lorg/eclipse/jgit/api/RebaseCommand;->autoStashApply()Z

    move-result v0

    .line 684
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/RebaseCommand;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v1

    iget-object v2, p0, Lorg/eclipse/jgit/api/RebaseCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/lib/Repository;->autoGC(Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    .line 685
    iget-object v1, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    invoke-virtual {v1}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->getDir()Ljava/io/File;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;I)V

    if-eqz v0, :cond_29

    .line 687
    sget-object p1, Lorg/eclipse/jgit/api/RebaseResult;->STASH_APPLY_CONFLICTS_RESULT:Lorg/eclipse/jgit/api/RebaseResult;

    return-object p1

    :cond_29
    if-nez p2, :cond_31

    if-nez p1, :cond_2e

    goto :goto_31

    .line 690
    :cond_2e
    sget-object p1, Lorg/eclipse/jgit/api/RebaseResult;->OK_RESULT:Lorg/eclipse/jgit/api/RebaseResult;

    return-object p1

    .line 689
    :cond_31
    :goto_31
    sget-object p1, Lorg/eclipse/jgit/api/RebaseResult;->FAST_FORWARD_RESULT:Lorg/eclipse/jgit/api/RebaseResult;

    return-object p1
.end method

.method private getHead()Lorg/eclipse/jgit/lib/Ref;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/api/errors/RefNotFoundException;
        }
    .end annotation

    .line 1212
    iget-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    const-string v1, "HEAD"

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/Repository;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    if-eqz v0, :cond_11

    .line 1213
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    if-eqz v2, :cond_11

    return-object v0

    .line 1214
    :cond_11
    new-instance v0, Lorg/eclipse/jgit/api/errors/RefNotFoundException;

    .line 1215
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->refNotResolved:Ljava/lang/String;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    .line 1214
    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/errors/RefNotFoundException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static getHeadName(Lorg/eclipse/jgit/lib/Ref;)Ljava/lang/String;
    .registers 2

    .line 1200
    invoke-interface {p0}, Lorg/eclipse/jgit/lib/Ref;->isSymbolic()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 1201
    invoke-interface {p0}, Lorg/eclipse/jgit/lib/Ref;->getTarget()Lorg/eclipse/jgit/lib/Ref;

    move-result-object p0

    invoke-interface {p0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p0

    goto :goto_17

    .line 1203
    :cond_f
    invoke-interface {p0}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p0

    .line 1206
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectId;->getName()Ljava/lang/String;

    move-result-object p0

    :goto_17
    return-object p0
.end method

.method private getNewParents(Lorg/eclipse/jgit/revwalk/RevCommit;)Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/revwalk/RevCommit;",
            ")",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/revwalk/RevCommit;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 638
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 639
    :goto_6
    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevCommit;->getParentCount()I

    move-result v2

    if-lt v1, v2, :cond_d

    return-object v0

    .line 640
    :cond_d
    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/revwalk/RevCommit;->getParent(I)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v2

    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/RevCommit;->getName()Ljava/lang/String;

    move-result-object v2

    .line 641
    new-instance v3, Ljava/io/File;

    iget-object v4, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    invoke-virtual {v4}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->getRewrittenDir()Ljava/io/File;

    move-result-object v4

    invoke-direct {v3, v4, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_2e

    .line 642
    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/revwalk/RevCommit;->getParent(I)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5d

    .line 645
    :cond_2e
    iget-object v3, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    invoke-virtual {v3}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->getRewrittenDir()Ljava/io/File;

    move-result-object v3

    .line 644
    invoke-static {v3, v2}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->access$0(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 646
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_50

    .line 647
    iget-object v2, p0, Lorg/eclipse/jgit/api/RebaseCommand;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object v3, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    const-string v4, "HEAD"

    .line 648
    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/lib/Repository;->resolve(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    .line 647
    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5d

    .line 650
    :cond_50
    iget-object v3, p0, Lorg/eclipse/jgit/api/RebaseCommand;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    .line 651
    invoke-static {v2}, Lorg/eclipse/jgit/lib/ObjectId;->fromString(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    .line 650
    invoke-virtual {v3, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_5d
    add-int/lit8 v1, v1, 0x1

    goto :goto_6
.end method

.method private static getOrdinal(I)Ljava/lang/String;
    .registers 2

    .line 829
    rem-int/lit8 p0, p0, 0xa

    const/4 v0, 0x1

    if-eq p0, v0, :cond_14

    const/4 v0, 0x2

    if-eq p0, v0, :cond_11

    const/4 v0, 0x3

    if-eq p0, v0, :cond_e

    const-string p0, "th"

    return-object p0

    :cond_e
    const-string p0, "rd"

    return-object p0

    :cond_11
    const-string p0, "nd"

    return-object p0

    :cond_14
    const-string p0, "st"

    return-object p0
.end method

.method private getOriginalHead()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1392
    :try_start_0
    iget-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    const-string v1, "orig-head"

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->readFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/eclipse/jgit/lib/ObjectId;->fromString(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0
    :try_end_c
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_c} :catch_d

    return-object v0

    .line 1396
    :catch_d
    :try_start_d
    iget-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    const-string v1, "head"

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->readFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/eclipse/jgit/lib/ObjectId;->fromString(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0
    :try_end_19
    .catch Ljava/io/FileNotFoundException; {:try_start_d .. :try_end_19} :catch_1a

    return-object v0

    .line 1398
    :catch_1a
    iget-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->readOrigHead()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    return-object v0
.end method

.method private getOurCommitName()Ljava/lang/String;
    .registers 3

    .line 870
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Upstream, based on "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 871
    iget-object v1, p0, Lorg/eclipse/jgit/api/RebaseCommand;->upstreamCommitName:Ljava/lang/String;

    invoke-static {v1}, Lorg/eclipse/jgit/lib/Repository;->shortenRefName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 870
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private initFilesAndRewind()Lorg/eclipse/jgit/api/RebaseResult;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    .line 1074
    invoke-direct {p0}, Lorg/eclipse/jgit/api/RebaseCommand;->getHead()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    .line 1076
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_17d

    .line 1081
    invoke-static {v0}, Lorg/eclipse/jgit/api/RebaseCommand;->getHeadName(Lorg/eclipse/jgit/lib/Ref;)Ljava/lang/String;

    move-result-object v0

    .line 1082
    iget-object v4, p0, Lorg/eclipse/jgit/api/RebaseCommand;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v4, v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->lookupCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v4

    .line 1083
    iget-object v5, p0, Lorg/eclipse/jgit/api/RebaseCommand;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object v6, p0, Lorg/eclipse/jgit/api/RebaseCommand;->upstreamCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

    invoke-virtual {v6}, Lorg/eclipse/jgit/revwalk/RevCommit;->getId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v6

    invoke-virtual {v5, v6}, Lorg/eclipse/jgit/revwalk/RevWalk;->lookupCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v5

    .line 1085
    invoke-direct {p0}, Lorg/eclipse/jgit/api/RebaseCommand;->isInteractive()Z

    move-result v6

    if-nez v6, :cond_33

    iget-object v6, p0, Lorg/eclipse/jgit/api/RebaseCommand;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v6, v5, v4}, Lorg/eclipse/jgit/revwalk/RevWalk;->isMergedInto(Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/revwalk/RevCommit;)Z

    move-result v6

    if-eqz v6, :cond_33

    .line 1086
    sget-object v0, Lorg/eclipse/jgit/api/RebaseResult;->UP_TO_DATE_RESULT:Lorg/eclipse/jgit/api/RebaseResult;

    return-object v0

    .line 1087
    :cond_33
    invoke-direct {p0}, Lorg/eclipse/jgit/api/RebaseCommand;->isInteractive()Z

    move-result v6

    if-nez v6, :cond_6c

    iget-object v6, p0, Lorg/eclipse/jgit/api/RebaseCommand;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v6, v4, v5}, Lorg/eclipse/jgit/revwalk/RevWalk;->isMergedInto(Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/revwalk/RevCommit;)Z

    move-result v6

    if-eqz v6, :cond_6c

    .line 1089
    iget-object v1, p0, Lorg/eclipse/jgit/api/RebaseCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    .line 1090
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->resettingHead:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    .line 1091
    iget-object v6, p0, Lorg/eclipse/jgit/api/RebaseCommand;->upstreamCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

    invoke-virtual {v6}, Lorg/eclipse/jgit/revwalk/RevCommit;->getShortMessage()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v2, v3

    .line 1089
    invoke-static {v4, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v3}, Lorg/eclipse/jgit/lib/ProgressMonitor;->beginTask(Ljava/lang/String;I)V

    .line 1092
    iget-object v1, p0, Lorg/eclipse/jgit/api/RebaseCommand;->upstreamCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

    invoke-direct {p0, v0, v1}, Lorg/eclipse/jgit/api/RebaseCommand;->checkoutCommit(Ljava/lang/String;Lorg/eclipse/jgit/revwalk/RevCommit;)Z

    .line 1093
    iget-object v1, p0, Lorg/eclipse/jgit/api/RebaseCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-interface {v1}, Lorg/eclipse/jgit/lib/ProgressMonitor;->endTask()V

    .line 1095
    iget-object v1, p0, Lorg/eclipse/jgit/api/RebaseCommand;->upstreamCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

    invoke-direct {p0, v0, v1, v5}, Lorg/eclipse/jgit/api/RebaseCommand;->updateHead(Ljava/lang/String;Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/revwalk/RevCommit;)V

    .line 1096
    sget-object v0, Lorg/eclipse/jgit/api/RebaseResult;->FAST_FORWARD_RESULT:Lorg/eclipse/jgit/api/RebaseResult;

    return-object v0

    .line 1099
    :cond_6c
    iget-object v5, p0, Lorg/eclipse/jgit/api/RebaseCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v6

    iget-object v6, v6, Lorg/eclipse/jgit/internal/JGitText;->obtainingCommitsForCherryPick:Ljava/lang/String;

    invoke-interface {v5, v6, v3}, Lorg/eclipse/jgit/lib/ProgressMonitor;->beginTask(Ljava/lang/String;I)V

    .line 1103
    iget-object v5, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    invoke-virtual {v5}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->getDir()Ljava/io/File;

    move-result-object v5

    invoke-static {v5, v2}, Lorg/eclipse/jgit/util/FileUtils;->mkdir(Ljava/io/File;Z)V

    .line 1105
    iget-object v5, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v5, v1}, Lorg/eclipse/jgit/lib/Repository;->writeOrigHead(Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 1106
    iget-object v5, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    const-string v6, "orig-head"

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->createFile(Ljava/lang/String;Ljava/lang/String;)V

    .line 1107
    iget-object v5, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    const-string v6, "head"

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->createFile(Ljava/lang/String;Ljava/lang/String;)V

    .line 1108
    iget-object v5, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    const-string v6, "head-name"

    invoke-virtual {v5, v6, v0}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->createFile(Ljava/lang/String;Ljava/lang/String;)V

    .line 1109
    iget-object v5, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    iget-object v6, p0, Lorg/eclipse/jgit/api/RebaseCommand;->upstreamCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

    invoke-virtual {v6}, Lorg/eclipse/jgit/revwalk/RevCommit;->name()Ljava/lang/String;

    move-result-object v6

    const-string v7, "onto"

    invoke-virtual {v5, v7, v6}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->createFile(Ljava/lang/String;Ljava/lang/String;)V

    .line 1110
    iget-object v5, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    const-string v6, "onto_name"

    iget-object v7, p0, Lorg/eclipse/jgit/api/RebaseCommand;->upstreamCommitName:Ljava/lang/String;

    invoke-virtual {v5, v6, v7}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->createFile(Ljava/lang/String;Ljava/lang/String;)V

    .line 1111
    invoke-direct {p0}, Lorg/eclipse/jgit/api/RebaseCommand;->isInteractive()Z

    move-result v5

    const-string v6, ""

    if-nez v5, :cond_c4

    iget-boolean v5, p0, Lorg/eclipse/jgit/api/RebaseCommand;->preserveMerges:Z

    if-eqz v5, :cond_cb

    .line 1115
    :cond_c4
    iget-object v5, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    const-string v7, "interactive"

    invoke-virtual {v5, v7, v6}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->createFile(Ljava/lang/String;Ljava/lang/String;)V

    .line 1117
    :cond_cb
    iget-object v5, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    const-string v7, "quiet"

    invoke-virtual {v5, v7, v6}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->createFile(Ljava/lang/String;Ljava/lang/String;)V

    .line 1119
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 1120
    new-instance v6, Lorg/eclipse/jgit/lib/RebaseTodoLine;

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "# Created by EGit: rebasing "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v7, " onto "

    .line 1121
    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v7, p0, Lorg/eclipse/jgit/api/RebaseCommand;->upstreamCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

    invoke-virtual {v7}, Lorg/eclipse/jgit/revwalk/RevCommit;->name()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v6, v1}, Lorg/eclipse/jgit/lib/RebaseTodoLine;-><init>(Ljava/lang/String;)V

    .line 1120
    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1123
    invoke-direct {p0, v4}, Lorg/eclipse/jgit/api/RebaseCommand;->calculatePickList(Lorg/eclipse/jgit/revwalk/RevCommit;)Ljava/util/List;

    move-result-object v1

    .line 1124
    iget-object v4, p0, Lorg/eclipse/jgit/api/RebaseCommand;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v4}, Lorg/eclipse/jgit/revwalk/RevWalk;->getObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v4

    .line 1125
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_110
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_164

    .line 1128
    iget-object v1, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    iget-object v4, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    const-string v6, "git-rebase-todo"

    invoke-virtual {v4, v6}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4, v5, v3}, Lorg/eclipse/jgit/lib/Repository;->writeRebaseTodoFile(Ljava/lang/String;Ljava/util/List;Z)V

    .line 1131
    iget-object v1, p0, Lorg/eclipse/jgit/api/RebaseCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-interface {v1}, Lorg/eclipse/jgit/lib/ProgressMonitor;->endTask()V

    .line 1134
    iget-object v1, p0, Lorg/eclipse/jgit/api/RebaseCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->rewinding:Ljava/lang/String;

    new-array v5, v2, [Ljava/lang/Object;

    .line 1135
    iget-object v6, p0, Lorg/eclipse/jgit/api/RebaseCommand;->upstreamCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

    invoke-virtual {v6}, Lorg/eclipse/jgit/revwalk/RevCommit;->getShortMessage()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v5, v3

    .line 1134
    invoke-static {v4, v5}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4, v3}, Lorg/eclipse/jgit/lib/ProgressMonitor;->beginTask(Ljava/lang/String;I)V

    .line 1138
    :try_start_141
    iget-object v1, p0, Lorg/eclipse/jgit/api/RebaseCommand;->upstreamCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

    invoke-direct {p0, v0, v1}, Lorg/eclipse/jgit/api/RebaseCommand;->checkoutCommit(Ljava/lang/String;Lorg/eclipse/jgit/revwalk/RevCommit;)Z

    move-result v0
    :try_end_147
    .catchall {:try_start_141 .. :try_end_147} :catchall_159

    if-nez v0, :cond_152

    .line 1141
    iget-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    invoke-virtual {v0}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->getDir()Ljava/io/File;

    move-result-object v0

    invoke-static {v0, v2}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;I)V

    .line 1143
    :cond_152
    iget-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/ProgressMonitor;->endTask()V

    const/4 v0, 0x0

    return-object v0

    :catchall_159
    move-exception v0

    .line 1141
    iget-object v1, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    invoke-virtual {v1}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->getDir()Ljava/io/File;

    move-result-object v1

    invoke-static {v1, v2}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;I)V

    .line 1142
    throw v0

    .line 1125
    :cond_164
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 1126
    new-instance v7, Lorg/eclipse/jgit/lib/RebaseTodoLine;

    sget-object v8, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->PICK:Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    .line 1127
    invoke-virtual {v4, v6}, Lorg/eclipse/jgit/lib/ObjectReader;->abbreviate(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object v9

    invoke-virtual {v6}, Lorg/eclipse/jgit/revwalk/RevCommit;->getShortMessage()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v7, v8, v9, v6}, Lorg/eclipse/jgit/lib/RebaseTodoLine;-><init>(Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;Lorg/eclipse/jgit/lib/AbbreviatedObjectId;Ljava/lang/String;)V

    .line 1126
    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_110

    .line 1078
    :cond_17d
    new-instance v0, Lorg/eclipse/jgit/api/errors/RefNotFoundException;

    .line 1079
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->refNotResolved:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    const-string v4, "HEAD"

    aput-object v4, v2, v3

    .line 1078
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/errors/RefNotFoundException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private initializeSquashFixupFile(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 861
    iget-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    .line 864
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "# This is a combination of 1 commits.\n# The first commit\'s message is:\n"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 862
    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->createFile(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private isInteractive()Z
    .registers 2

    .line 1220
    iget-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->interactiveHandler:Lorg/eclipse/jgit/api/RebaseCommand$InteractiveHandler;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method private parseAuthor()Lorg/eclipse/jgit/lib/PersonIdent;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 980
    iget-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    const-string v1, "author-script"

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->getFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 983
    :try_start_8
    invoke-static {v0}, Lorg/eclipse/jgit/util/IO;->readFully(Ljava/io/File;)[B

    move-result-object v0
    :try_end_c
    .catch Ljava/io/FileNotFoundException; {:try_start_8 .. :try_end_c} :catch_11

    .line 990
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/api/RebaseCommand;->parseAuthor([B)Lorg/eclipse/jgit/lib/PersonIdent;

    move-result-object v0

    return-object v0

    :catch_11
    move-exception v1

    .line 985
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_1a

    const/4 v0, 0x0

    return-object v0

    .line 986
    :cond_1a
    throw v1
.end method

.method static parseSquashFixupSequenceCount(Ljava/lang/String;)I
    .registers 3

    const/16 v0, 0xa

    .line 851
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v1, 0x0

    .line 850
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    const-string v0, "This is a combination of (.*) commits"

    .line 852
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 853
    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 854
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-eqz v0, :cond_25

    const/4 v0, 0x1

    .line 856
    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    return p0

    .line 855
    :cond_25
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0
.end method

.method private popSteps(I)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p1, :cond_3

    return-void

    .line 1049
    :cond_3
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    .line 1050
    new-instance v1, Ljava/util/LinkedList;

    invoke-direct {v1}, Ljava/util/LinkedList;-><init>()V

    .line 1052
    iget-object v2, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    .line 1053
    iget-object v3, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    const-string v4, "git-rebase-todo"

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x1

    .line 1052
    invoke-virtual {v2, v3, v5}, Lorg/eclipse/jgit/lib/Repository;->readRebaseTodo(Ljava/lang/String;Z)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_20
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_46

    .line 1061
    iget-object p1, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    iget-object v2, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    invoke-virtual {v2, v4}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {p1, v2, v0, v3}, Lorg/eclipse/jgit/lib/Repository;->writeRebaseTodoFile(Ljava/lang/String;Ljava/util/List;Z)V

    .line 1063
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_45

    .line 1064
    iget-object p1, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    iget-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    const-string v2, "done"

    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0, v1, v5}, Lorg/eclipse/jgit/lib/Repository;->writeRebaseTodoFile(Ljava/lang/String;Ljava/util/List;Z)V

    :cond_45
    return-void

    .line 1052
    :cond_46
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/lib/RebaseTodoLine;

    .line 1054
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v6

    if-ge v6, p1, :cond_63

    .line 1055
    sget-object v6, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->COMMENT:Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    invoke-virtual {v3}, Lorg/eclipse/jgit/lib/RebaseTodoLine;->getAction()Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    move-result-object v7

    invoke-virtual {v6, v7}, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5f

    goto :goto_63

    .line 1058
    :cond_5f
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_20

    .line 1056
    :cond_63
    :goto_63
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_20
.end method

.method private processStep(Lorg/eclipse/jgit/lib/RebaseTodoLine;Z)Lorg/eclipse/jgit/api/RebaseResult;
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    .line 416
    sget-object v0, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->COMMENT:Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/RebaseTodoLine;->getAction()Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_e

    return-object v1

    .line 418
    :cond_e
    iget-boolean v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->preserveMerges:Z

    if-eqz v0, :cond_2f

    if-eqz p2, :cond_2f

    .line 420
    sget-object v0, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->EDIT:Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/RebaseTodoLine;->getAction()Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2c

    sget-object v0, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->PICK:Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    .line 421
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/RebaseTodoLine;->getAction()Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2f

    .line 422
    :cond_2c
    invoke-direct {p0}, Lorg/eclipse/jgit/api/RebaseCommand;->writeRewrittenHashes()V

    .line 424
    :cond_2f
    iget-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->newObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v0

    .line 426
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/RebaseTodoLine;->getCommit()Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/lib/ObjectReader;->resolve(Lorg/eclipse/jgit/lib/AbbreviatedObjectId;)Ljava/util/Collection;

    move-result-object v0

    .line 427
    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_11b

    .line 430
    iget-object v2, p0, Lorg/eclipse/jgit/api/RebaseCommand;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/lib/AnyObjectId;

    invoke-virtual {v2, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v6

    if-eqz p2, :cond_6c

    .line 432
    iget-object p2, p0, Lorg/eclipse/jgit/api/RebaseCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-interface {p2}, Lorg/eclipse/jgit/lib/ProgressMonitor;->isCancelled()Z

    move-result p2

    if-eqz p2, :cond_65

    .line 433
    sget-object p1, Lorg/eclipse/jgit/api/RebaseResult$Status;->STOPPED:Lorg/eclipse/jgit/api/RebaseResult$Status;

    invoke-static {p1, v6}, Lorg/eclipse/jgit/api/RebaseResult;->result(Lorg/eclipse/jgit/api/RebaseResult$Status;Lorg/eclipse/jgit/revwalk/RevCommit;)Lorg/eclipse/jgit/api/RebaseResult;

    move-result-object p1

    return-object p1

    .line 434
    :cond_65
    invoke-direct {p0, v6}, Lorg/eclipse/jgit/api/RebaseCommand;->cherryPickCommit(Lorg/eclipse/jgit/revwalk/RevCommit;)Lorg/eclipse/jgit/api/RebaseResult;

    move-result-object p2

    if-eqz p2, :cond_6c

    return-object p2

    .line 439
    :cond_6c
    invoke-static {}, Lorg/eclipse/jgit/api/RebaseCommand;->$SWITCH_TABLE$org$eclipse$jgit$lib$RebaseTodoLine$Action()[I

    move-result-object p2

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/RebaseTodoLine;->getAction()Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    move-result-object p1

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->ordinal()I

    move-result p1

    aget p1, p2, p1

    const/4 p2, 0x2

    if-eq p1, p2, :cond_e0

    const/4 p2, 0x3

    if-eq p1, p2, :cond_ce

    const/4 p2, 0x4

    const/4 v0, 0x0

    if-eq p1, p2, :cond_8a

    const/4 p2, 0x5

    if-eq p1, p2, :cond_88

    goto :goto_cd

    :cond_88
    move v5, v0

    goto :goto_8b

    :cond_8a
    move v5, v3

    .line 460
    :goto_8b
    invoke-direct {p0}, Lorg/eclipse/jgit/api/RebaseCommand;->resetSoftToParent()V

    .line 461
    iget-object p1, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    .line 462
    iget-object p2, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    const-string v2, "git-rebase-todo"

    invoke-virtual {p2, v2}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 461
    invoke-virtual {p1, p2, v0}, Lorg/eclipse/jgit/lib/Repository;->readRebaseTodo(Ljava/lang/String;Z)Ljava/util/List;

    move-result-object p1

    .line 463
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_a4

    move-object v7, v1

    goto :goto_ab

    :cond_a4
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/lib/RebaseTodoLine;

    move-object v7, p1

    .line 464
    :goto_ab
    iget-object p1, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    const-string p2, "message-fixup"

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->getFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v8

    .line 465
    iget-object p1, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    const-string p2, "message-squash"

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->getFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v9

    if-eqz v5, :cond_c6

    .line 466
    invoke-virtual {v8}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_c6

    .line 467
    invoke-virtual {v8}, Ljava/io/File;->delete()Z

    :cond_c6
    move-object v4, p0

    .line 468
    invoke-direct/range {v4 .. v9}, Lorg/eclipse/jgit/api/RebaseCommand;->doSquashFixup(ZLorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/lib/RebaseTodoLine;Ljava/io/File;Ljava/io/File;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/api/RebaseCommand;->newHead:Lorg/eclipse/jgit/revwalk/RevCommit;

    :goto_cd
    return-object v1

    .line 452
    :cond_ce
    iget-object p1, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    const-string p2, "amend"

    invoke-virtual {v6}, Lorg/eclipse/jgit/revwalk/RevCommit;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->createFile(Ljava/lang/String;Ljava/lang/String;)V

    .line 453
    sget-object p1, Lorg/eclipse/jgit/api/RebaseResult$Status;->EDIT:Lorg/eclipse/jgit/api/RebaseResult$Status;

    invoke-direct {p0, v6, p1}, Lorg/eclipse/jgit/api/RebaseCommand;->stop(Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/api/RebaseResult$Status;)Lorg/eclipse/jgit/api/RebaseResult;

    move-result-object p1

    return-object p1

    .line 443
    :cond_e0
    invoke-virtual {v6}, Lorg/eclipse/jgit/revwalk/RevCommit;->getFullMessage()Ljava/lang/String;

    move-result-object p1

    .line 444
    iget-object p2, p0, Lorg/eclipse/jgit/api/RebaseCommand;->interactiveHandler:Lorg/eclipse/jgit/api/RebaseCommand$InteractiveHandler;

    .line 445
    invoke-interface {p2, p1}, Lorg/eclipse/jgit/api/RebaseCommand$InteractiveHandler;->modifyCommitMessage(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 446
    :try_start_ea
    new-instance p2, Lorg/eclipse/jgit/api/Git;

    iget-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {p2, v0}, Lorg/eclipse/jgit/api/Git;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_f1
    .catchall {:try_start_ea .. :try_end_f1} :catchall_111

    .line 447
    :try_start_f1
    invoke-virtual {p2}, Lorg/eclipse/jgit/api/Git;->commit()Lorg/eclipse/jgit/api/CommitCommand;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/api/CommitCommand;->setMessage(Ljava/lang/String;)Lorg/eclipse/jgit/api/CommitCommand;

    move-result-object p1

    invoke-virtual {p1, v3}, Lorg/eclipse/jgit/api/CommitCommand;->setAmend(Z)Lorg/eclipse/jgit/api/CommitCommand;

    move-result-object p1

    .line 448
    invoke-virtual {p1, v3}, Lorg/eclipse/jgit/api/CommitCommand;->setNoVerify(Z)Lorg/eclipse/jgit/api/CommitCommand;

    move-result-object p1

    invoke-virtual {p1}, Lorg/eclipse/jgit/api/CommitCommand;->call()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p1

    .line 447
    iput-object p1, p0, Lorg/eclipse/jgit/api/RebaseCommand;->newHead:Lorg/eclipse/jgit/revwalk/RevCommit;
    :try_end_107
    .catchall {:try_start_f1 .. :try_end_107} :catchall_10b

    .line 449
    :try_start_107
    invoke-virtual {p2}, Lorg/eclipse/jgit/api/Git;->close()V

    return-object v1

    :catchall_10b
    move-exception p1

    move-object v1, p1

    invoke-virtual {p2}, Lorg/eclipse/jgit/api/Git;->close()V

    throw v1
    :try_end_111
    .catchall {:try_start_107 .. :try_end_111} :catchall_111

    :catchall_111
    move-exception p1

    if-eqz v1, :cond_11a

    if-eq v1, p1, :cond_119

    invoke-virtual {v1, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_119
    move-object p1, v1

    :cond_11a
    throw p1

    .line 428
    :cond_11b
    new-instance p1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 429
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->cannotResolveUniquelyAbbrevObjectId:Ljava/lang/String;

    .line 428
    invoke-direct {p1, p2}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private resetSoftToParent()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/api/errors/GitAPIException;,
            Lorg/eclipse/jgit/api/errors/CheckoutConflictException;
        }
    .end annotation

    .line 742
    iget-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    const-string v1, "ORIG_HEAD"

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/Repository;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_d

    move-object v0, v1

    goto :goto_11

    .line 743
    :cond_d
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    .line 744
    :goto_11
    :try_start_11
    iget-object v2, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-static {v2}, Lorg/eclipse/jgit/api/Git;->wrap(Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/api/Git;

    move-result-object v2
    :try_end_17
    .catchall {:try_start_11 .. :try_end_17} :catchall_3c

    .line 749
    :try_start_17
    invoke-virtual {v2}, Lorg/eclipse/jgit/api/Git;->reset()Lorg/eclipse/jgit/api/ResetCommand;

    move-result-object v3

    sget-object v4, Lorg/eclipse/jgit/api/ResetCommand$ResetType;->SOFT:Lorg/eclipse/jgit/api/ResetCommand$ResetType;

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/api/ResetCommand;->setMode(Lorg/eclipse/jgit/api/ResetCommand$ResetType;)Lorg/eclipse/jgit/api/ResetCommand;

    move-result-object v3

    const-string v4, "HEAD~1"

    .line 750
    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/api/ResetCommand;->setRef(Ljava/lang/String;)Lorg/eclipse/jgit/api/ResetCommand;

    move-result-object v3

    invoke-virtual {v3}, Lorg/eclipse/jgit/api/ResetCommand;->call()Lorg/eclipse/jgit/lib/Ref;
    :try_end_2a
    .catchall {:try_start_17 .. :try_end_2a} :catchall_35

    if-eqz v2, :cond_2f

    .line 751
    :try_start_2c
    invoke-virtual {v2}, Lorg/eclipse/jgit/api/Git;->close()V
    :try_end_2f
    .catchall {:try_start_2c .. :try_end_2f} :catchall_3c

    .line 754
    :cond_2f
    iget-object v1, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/lib/Repository;->writeOrigHead(Lorg/eclipse/jgit/lib/ObjectId;)V

    return-void

    :catchall_35
    move-exception v1

    if-eqz v2, :cond_3b

    .line 751
    :try_start_38
    invoke-virtual {v2}, Lorg/eclipse/jgit/api/Git;->close()V

    :cond_3b
    throw v1
    :try_end_3c
    .catchall {:try_start_38 .. :try_end_3c} :catchall_3c

    :catchall_3c
    move-exception v2

    if-eqz v1, :cond_45

    if-eq v1, v2, :cond_46

    :try_start_41
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_46

    :cond_45
    move-object v1, v2

    :cond_46
    :goto_46
    throw v1
    :try_end_47
    .catchall {:try_start_41 .. :try_end_47} :catchall_47

    :catchall_47
    move-exception v1

    .line 754
    iget-object v2, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v2, v0}, Lorg/eclipse/jgit/lib/Repository;->writeOrigHead(Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 755
    throw v1
.end method

.method private squashIntoPrevious(ZLorg/eclipse/jgit/lib/RebaseTodoLine;)Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    .line 762
    iget-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    const-string v1, "message-squash"

    .line 763
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->readFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    .line 765
    :try_start_9
    new-instance v3, Lorg/eclipse/jgit/api/Git;

    iget-object v4, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v3, v4}, Lorg/eclipse/jgit/api/Git;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_10
    .catchall {:try_start_9 .. :try_end_10} :catchall_78

    const/4 v4, 0x1

    if-eqz p2, :cond_3c

    .line 766
    :try_start_13
    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/RebaseTodoLine;->getAction()Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    move-result-object v5

    sget-object v6, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->FIXUP:Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    if-eq v5, v6, :cond_24

    .line 767
    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/RebaseTodoLine;->getAction()Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    move-result-object p2

    sget-object v5, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->SQUASH:Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    if-eq p2, v5, :cond_24

    goto :goto_3c

    .line 781
    :cond_24
    invoke-virtual {v3}, Lorg/eclipse/jgit/api/Git;->commit()Lorg/eclipse/jgit/api/CommitCommand;

    move-result-object p1

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/api/CommitCommand;->setMessage(Ljava/lang/String;)Lorg/eclipse/jgit/api/CommitCommand;

    move-result-object p1

    .line 782
    invoke-virtual {p1, v4}, Lorg/eclipse/jgit/api/CommitCommand;->setAmend(Z)Lorg/eclipse/jgit/api/CommitCommand;

    move-result-object p1

    invoke-virtual {p1, v4}, Lorg/eclipse/jgit/api/CommitCommand;->setNoVerify(Z)Lorg/eclipse/jgit/api/CommitCommand;

    move-result-object p1

    invoke-virtual {p1}, Lorg/eclipse/jgit/api/CommitCommand;->call()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p1

    goto :goto_70

    :catchall_39
    move-exception p1

    move-object v2, p1

    goto :goto_74

    :cond_3c
    :goto_3c
    if-eqz p1, :cond_44

    .line 770
    iget-object p1, p0, Lorg/eclipse/jgit/api/RebaseCommand;->interactiveHandler:Lorg/eclipse/jgit/api/RebaseCommand$InteractiveHandler;

    .line 771
    invoke-interface {p1, v0}, Lorg/eclipse/jgit/api/RebaseCommand$InteractiveHandler;->modifyCommitMessage(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 773
    :cond_44
    invoke-virtual {v3}, Lorg/eclipse/jgit/api/Git;->commit()Lorg/eclipse/jgit/api/CommitCommand;

    move-result-object p1

    .line 774
    invoke-static {v0}, Lorg/eclipse/jgit/api/RebaseCommand;->stripCommentLines(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/api/CommitCommand;->setMessage(Ljava/lang/String;)Lorg/eclipse/jgit/api/CommitCommand;

    move-result-object p1

    .line 775
    invoke-virtual {p1, v4}, Lorg/eclipse/jgit/api/CommitCommand;->setAmend(Z)Lorg/eclipse/jgit/api/CommitCommand;

    move-result-object p1

    invoke-virtual {p1, v4}, Lorg/eclipse/jgit/api/CommitCommand;->setNoVerify(Z)Lorg/eclipse/jgit/api/CommitCommand;

    move-result-object p1

    invoke-virtual {p1}, Lorg/eclipse/jgit/api/CommitCommand;->call()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p1

    .line 776
    iget-object p2, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    invoke-virtual {p2, v1}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->getFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object p2

    invoke-virtual {p2}, Ljava/io/File;->delete()Z

    .line 777
    iget-object p2, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    const-string v0, "message-fixup"

    invoke-virtual {p2, v0}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->getFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object p2

    invoke-virtual {p2}, Ljava/io/File;->delete()Z
    :try_end_70
    .catchall {:try_start_13 .. :try_end_70} :catchall_39

    .line 784
    :goto_70
    :try_start_70
    invoke-virtual {v3}, Lorg/eclipse/jgit/api/Git;->close()V

    return-object p1

    :goto_74
    invoke-virtual {v3}, Lorg/eclipse/jgit/api/Git;->close()V

    throw v2
    :try_end_78
    .catchall {:try_start_70 .. :try_end_78} :catchall_78

    :catchall_78
    move-exception p1

    if-eqz v2, :cond_81

    if-eq v2, p1, :cond_80

    invoke-virtual {v2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_80
    move-object p1, v2

    :cond_81
    throw p1
.end method

.method private stop(Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/api/RebaseResult$Status;)Lorg/eclipse/jgit/api/RebaseResult;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 995
    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevCommit;->getAuthorIdent()Lorg/eclipse/jgit/lib/PersonIdent;

    move-result-object v0

    .line 996
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/api/RebaseCommand;->toAuthorScript(Lorg/eclipse/jgit/lib/PersonIdent;)Ljava/lang/String;

    move-result-object v0

    .line 997
    iget-object v1, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    const-string v2, "author-script"

    invoke-virtual {v1, v2, v0}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->createFile(Ljava/lang/String;Ljava/lang/String;)V

    .line 998
    iget-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    const-string v1, "message"

    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevCommit;->getFullMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->createFile(Ljava/lang/String;Ljava/lang/String;)V

    .line 999
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/4 v1, 0x0

    .line 1000
    :try_start_20
    new-instance v2, Lorg/eclipse/jgit/diff/DiffFormatter;

    invoke-direct {v2, v0}, Lorg/eclipse/jgit/diff/DiffFormatter;-><init>(Ljava/io/OutputStream;)V
    :try_end_25
    .catchall {:try_start_20 .. :try_end_25} :catchall_6c

    .line 1001
    :try_start_25
    iget-object v3, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/diff/DiffFormatter;->setRepository(Lorg/eclipse/jgit/lib/Repository;)V

    const/4 v3, 0x0

    .line 1002
    invoke-virtual {p1, v3}, Lorg/eclipse/jgit/revwalk/RevCommit;->getParent(I)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v3

    invoke-virtual {v2, v3, p1}, Lorg/eclipse/jgit/diff/DiffFormatter;->format(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/AnyObjectId;)V
    :try_end_32
    .catchall {:try_start_25 .. :try_end_32} :catchall_66

    .line 1003
    :try_start_32
    invoke-virtual {v2}, Lorg/eclipse/jgit/diff/DiffFormatter;->close()V
    :try_end_35
    .catchall {:try_start_32 .. :try_end_35} :catchall_6c

    .line 1004
    iget-object v2, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    new-instance v3, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v3, v0, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const-string v0, "patch"

    invoke-virtual {v2, v0, v3}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->createFile(Ljava/lang/String;Ljava/lang/String;)V

    .line 1005
    iget-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    .line 1006
    iget-object v2, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/Repository;->newObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v2

    .line 1007
    invoke-virtual {v2, p1}, Lorg/eclipse/jgit/lib/ObjectReader;->abbreviate(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object v2

    .line 1008
    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->name()Ljava/lang/String;

    move-result-object v2

    const-string v3, "stopped-sha"

    .line 1005
    invoke-virtual {v0, v3, v2}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->createFile(Ljava/lang/String;Ljava/lang/String;)V

    .line 1011
    iget-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/Repository;->writeCherryPickHead(Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 1012
    invoke-static {p2, p1}, Lorg/eclipse/jgit/api/RebaseResult;->result(Lorg/eclipse/jgit/api/RebaseResult$Status;Lorg/eclipse/jgit/revwalk/RevCommit;)Lorg/eclipse/jgit/api/RebaseResult;

    move-result-object p1

    return-object p1

    :catchall_66
    move-exception p1

    move-object v1, p1

    .line 1003
    :try_start_68
    invoke-virtual {v2}, Lorg/eclipse/jgit/diff/DiffFormatter;->close()V

    throw v1
    :try_end_6c
    .catchall {:try_start_68 .. :try_end_6c} :catchall_6c

    :catchall_6c
    move-exception p1

    if-eqz v1, :cond_75

    if-eq v1, p1, :cond_74

    invoke-virtual {v1, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_74
    move-object p1, v1

    :cond_75
    throw p1
.end method

.method private static stripCommentLines(Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    .line 789
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\n"

    .line 790
    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    :goto_d
    if-lt v4, v3, :cond_2d

    .line 794
    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_28

    .line 795
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-lez p0, :cond_28

    add-int/lit8 p0, p0, -0x1

    .line 796
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v1

    const/16 v2, 0xa

    if-ne v1, v2, :cond_28

    .line 797
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->deleteCharAt(I)Ljava/lang/StringBuilder;

    .line 800
    :cond_28
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 790
    :cond_2d
    aget-object v5, v2, v4

    .line 791
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    const-string v7, "#"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_42

    .line 792
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_42
    add-int/lit8 v4, v4, 0x1

    goto :goto_d
.end method

.method private tryFastForward(Ljava/lang/String;Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/revwalk/RevCommit;)Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    .line 1252
    invoke-virtual {p3}, Lorg/eclipse/jgit/revwalk/RevCommit;->getParents()[Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_8
    if-lt v3, v1, :cond_91

    if-nez v4, :cond_e

    const/4 p1, 0x0

    return-object p1

    .line 1258
    :cond_e
    new-instance v0, Lorg/eclipse/jgit/api/CheckoutCommand;

    iget-object v1, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/CheckoutCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    .line 1260
    :try_start_15
    iget-object v1, p0, Lorg/eclipse/jgit/api/RebaseCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/api/CheckoutCommand;->setProgressMonitor(Lorg/eclipse/jgit/lib/ProgressMonitor;)Lorg/eclipse/jgit/api/CheckoutCommand;

    .line 1261
    invoke-virtual {p3}, Lorg/eclipse/jgit/revwalk/RevCommit;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/api/CheckoutCommand;->setName(Ljava/lang/String;)Lorg/eclipse/jgit/api/CheckoutCommand;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/api/CheckoutCommand;->call()Lorg/eclipse/jgit/lib/Ref;

    const-string v0, "refs/heads/"

    .line 1262
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7f

    .line 1263
    iget-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/Repository;->updateRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/RefUpdate;

    move-result-object p1

    .line 1264
    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/lib/RefUpdate;->setExpectedOldObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 1265
    invoke-virtual {p1, p3}, Lorg/eclipse/jgit/lib/RefUpdate;->setNewObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 1266
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Fast-forward from "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Lorg/eclipse/jgit/revwalk/RevCommit;->name()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " to "

    .line 1267
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p3}, Lorg/eclipse/jgit/revwalk/RevCommit;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 1266
    invoke-virtual {p1, p2, v2}, Lorg/eclipse/jgit/lib/RefUpdate;->setRefLogMessage(Ljava/lang/String;Z)V

    .line 1268
    iget-object p2, p0, Lorg/eclipse/jgit/api/RebaseCommand;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/lib/RefUpdate;->update(Lorg/eclipse/jgit/revwalk/RevWalk;)Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object p1

    .line 1269
    invoke-static {}, Lorg/eclipse/jgit/api/RebaseCommand;->$SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result()[I

    move-result-object p2

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result p1

    aget p1, p2, p1

    const/4 p2, 0x3

    if-eq p1, p2, :cond_7f

    const/4 p2, 0x5

    if-eq p1, p2, :cond_7f

    const/4 p2, 0x6

    if-ne p1, p2, :cond_77

    goto :goto_7f

    .line 1275
    :cond_77
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Could not fast-forward"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_7f
    .catch Lorg/eclipse/jgit/api/errors/RefAlreadyExistsException; {:try_start_15 .. :try_end_7f} :catch_86
    .catch Lorg/eclipse/jgit/api/errors/RefNotFoundException; {:try_start_15 .. :try_end_7f} :catch_84
    .catch Lorg/eclipse/jgit/api/errors/InvalidRefNameException; {:try_start_15 .. :try_end_7f} :catch_82
    .catch Lorg/eclipse/jgit/api/errors/CheckoutConflictException; {:try_start_15 .. :try_end_7f} :catch_80

    :cond_7f
    :goto_7f
    return-object p3

    :catch_80
    move-exception p1

    goto :goto_87

    :catch_82
    move-exception p1

    goto :goto_87

    :catch_84
    move-exception p1

    goto :goto_87

    :catch_86
    move-exception p1

    .line 1281
    :goto_87
    new-instance p2, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    invoke-virtual {p1}, Lorg/eclipse/jgit/api/errors/GitAPIException;->getMessage()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p2, p3, p1}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    .line 1252
    :cond_91
    aget-object v5, v0, v3

    .line 1253
    invoke-virtual {v5, p2}, Lorg/eclipse/jgit/revwalk/RevCommit;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v5

    if-eqz v5, :cond_9a

    const/4 v4, 0x1

    :cond_9a
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_8
.end method

.method private updateHead(Ljava/lang/String;Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/revwalk/RevCommit;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "refs/"

    .line 879
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_91

    .line 880
    iget-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/Repository;->updateRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/RefUpdate;

    move-result-object v0

    .line 881
    invoke-virtual {v0, p2}, Lorg/eclipse/jgit/lib/RefUpdate;->setNewObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 882
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "rebase finished: "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, " onto "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    .line 883
    invoke-virtual {p3}, Lorg/eclipse/jgit/revwalk/RevCommit;->getName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 p3, 0x0

    .line 882
    invoke-virtual {v0, p2, p3}, Lorg/eclipse/jgit/lib/RefUpdate;->setRefLogMessage(Ljava/lang/String;Z)V

    .line 884
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/RefUpdate;->forceUpdate()Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object p2

    .line 885
    invoke-static {}, Lorg/eclipse/jgit/api/RebaseCommand;->$SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result()[I

    move-result-object v0

    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result p2

    aget p2, v0, p2

    const/4 v0, 0x6

    const/4 v1, 0x5

    const/4 v2, 0x3

    if-eq p2, v2, :cond_56

    if-eq p2, v1, :cond_56

    if-ne p2, v0, :cond_4a

    goto :goto_56

    .line 891
    :cond_4a
    new-instance p1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 892
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->updatingHeadFailed:Ljava/lang/String;

    .line 891
    invoke-direct {p1, p2}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 894
    :cond_56
    :goto_56
    iget-object p2, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    const-string v3, "HEAD"

    invoke-virtual {p2, v3}, Lorg/eclipse/jgit/lib/Repository;->updateRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/RefUpdate;

    move-result-object p2

    .line 895
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "rebase finished: returning to "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3, p3}, Lorg/eclipse/jgit/lib/RefUpdate;->setRefLogMessage(Ljava/lang/String;Z)V

    .line 897
    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/lib/RefUpdate;->link(Ljava/lang/String;)Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object p1

    .line 898
    invoke-static {}, Lorg/eclipse/jgit/api/RebaseCommand;->$SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result()[I

    move-result-object p2

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result p1

    aget p1, p2, p1

    if-eq p1, v2, :cond_91

    if-eq p1, v1, :cond_91

    if-ne p1, v0, :cond_85

    goto :goto_91

    .line 904
    :cond_85
    new-instance p1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 905
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->updatingHeadFailed:Ljava/lang/String;

    .line 904
    invoke-direct {p1, p2}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_91
    :goto_91
    return-void
.end method

.method private updateStashRef(Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/PersonIdent;Ljava/lang/String;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 401
    iget-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    const-string v1, "refs/stash"

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/Repository;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    .line 402
    iget-object v2, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v2, v1}, Lorg/eclipse/jgit/lib/Repository;->updateRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/RefUpdate;

    move-result-object v1

    .line 403
    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/lib/RefUpdate;->setNewObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 404
    invoke-virtual {v1, p2}, Lorg/eclipse/jgit/lib/RefUpdate;->setRefLogIdent(Lorg/eclipse/jgit/lib/PersonIdent;)V

    const/4 p1, 0x0

    .line 405
    invoke-virtual {v1, p3, p1}, Lorg/eclipse/jgit/lib/RefUpdate;->setRefLogMessage(Ljava/lang/String;Z)V

    const/4 p1, 0x1

    .line 406
    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/lib/RefUpdate;->setForceRefLog(Z)V

    if-eqz v0, :cond_26

    .line 408
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/lib/RefUpdate;->setExpectedOldObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    goto :goto_2d

    .line 410
    :cond_26
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/lib/RefUpdate;->setExpectedOldObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 411
    :goto_2d
    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate;->forceUpdate()Lorg/eclipse/jgit/lib/RefUpdate$Result;

    return-void
.end method

.method private writeCurrentCommit(Lorg/eclipse/jgit/revwalk/RevCommit;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 658
    iget-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    const-string v1, "current-commit"

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->getFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 659
    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevCommit;->name()Ljava/lang/String;

    move-result-object p1

    .line 658
    invoke-static {v0, p1}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->access$1(Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method

.method private writeMergeInfo(Lorg/eclipse/jgit/revwalk/RevCommit;Ljava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/revwalk/RevCommit;",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/revwalk/RevCommit;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 631
    iget-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    const/4 v1, 0x1

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    invoke-interface {p2, v1, v2}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object p2

    invoke-virtual {v0, p2}, Lorg/eclipse/jgit/lib/Repository;->writeMergeHeads(Ljava/util/List;)V

    .line 632
    iget-object p2, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevCommit;->getFullMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/lib/Repository;->writeMergeCommitMsg(Ljava/lang/String;)V

    return-void
.end method

.method private writeRewrittenHashes()V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/RevisionSyntaxException;,
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/api/errors/RefNotFoundException;
        }
    .end annotation

    .line 664
    iget-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    const-string v1, "current-commit"

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->getFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 665
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_f

    return-void

    .line 668
    :cond_f
    invoke-direct {p0}, Lorg/eclipse/jgit/api/RebaseCommand;->getHead()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v2

    invoke-interface {v2}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    .line 671
    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/ObjectId;->getName()Ljava/lang/String;

    move-result-object v2

    .line 672
    iget-object v3, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    invoke-virtual {v3, v1}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->readFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "\n"

    .line 673
    invoke-virtual {v1, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v3, v1

    const/4 v4, 0x0

    :goto_29
    if-lt v4, v3, :cond_2f

    .line 676
    invoke-static {v0}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;)V

    return-void

    .line 673
    :cond_2f
    aget-object v5, v1, v4

    .line 675
    iget-object v6, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    invoke-virtual {v6}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->getRewrittenDir()Ljava/io/File;

    move-result-object v6

    invoke-static {v6, v5, v2}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->access$2(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_29
.end method


# virtual methods
.method public bridge synthetic call()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/RebaseCommand;->call()Lorg/eclipse/jgit/api/RebaseResult;

    move-result-object v0

    return-object v0
.end method

.method public call()Lorg/eclipse/jgit/api/RebaseResult;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;,
            Lorg/eclipse/jgit/api/errors/NoHeadException;,
            Lorg/eclipse/jgit/api/errors/RefNotFoundException;,
            Lorg/eclipse/jgit/api/errors/WrongRepositoryStateException;
        }
    .end annotation

    const-string v0, "git-rebase-todo"

    const/4 v1, 0x0

    .line 245
    iput-object v1, p0, Lorg/eclipse/jgit/api/RebaseCommand;->newHead:Lorg/eclipse/jgit/revwalk/RevCommit;

    const/4 v1, 0x0

    .line 246
    iput-boolean v1, p0, Lorg/eclipse/jgit/api/RebaseCommand;->lastStepWasForward:Z

    .line 247
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/RebaseCommand;->checkCallable()V

    .line 248
    invoke-direct {p0}, Lorg/eclipse/jgit/api/RebaseCommand;->checkParameters()V

    .line 250
    :try_start_e
    invoke-static {}, Lorg/eclipse/jgit/api/RebaseCommand;->$SWITCH_TABLE$org$eclipse$jgit$api$RebaseCommand$Operation()[I

    move-result-object v2

    iget-object v3, p0, Lorg/eclipse/jgit/api/RebaseCommand;->operation:Lorg/eclipse/jgit/api/RebaseCommand$Operation;

    invoke-virtual {v3}, Lorg/eclipse/jgit/api/RebaseCommand$Operation;->ordinal()I

    move-result v3

    aget v2, v2, v3
    :try_end_1a
    .catch Lorg/eclipse/jgit/api/errors/CheckoutConflictException; {:try_start_e .. :try_end_1a} :catch_1c5
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_1a} :catch_1ba

    const-string v3, "HEAD"

    const/4 v4, 0x1

    if-eq v2, v4, :cond_6f

    const/4 v5, 0x2

    if-eq v2, v5, :cond_3f

    const/4 v5, 0x3

    if-eq v2, v5, :cond_3f

    const/4 v5, 0x4

    if-eq v2, v5, :cond_2d

    const/4 v5, 0x5

    if-eq v2, v5, :cond_3f

    goto/16 :goto_db

    .line 253
    :cond_2d
    :try_start_2d
    sget-object v0, Lorg/eclipse/jgit/api/RebaseResult;->ABORTED_RESULT:Lorg/eclipse/jgit/api/RebaseResult;

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/api/RebaseCommand;->abort(Lorg/eclipse/jgit/api/RebaseResult;)Lorg/eclipse/jgit/api/RebaseResult;

    move-result-object v0
    :try_end_33
    .catch Ljava/io/IOException; {:try_start_2d .. :try_end_33} :catch_34
    .catch Lorg/eclipse/jgit/api/errors/CheckoutConflictException; {:try_start_2d .. :try_end_33} :catch_1c5

    return-object v0

    :catch_34
    move-exception v0

    .line 255
    :try_start_35
    new-instance v1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 260
    :cond_3f
    iget-object v2, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    const-string v5, "onto"

    invoke-virtual {v2, v5}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->readFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2
    :try_end_47
    .catch Lorg/eclipse/jgit/api/errors/CheckoutConflictException; {:try_start_35 .. :try_end_47} :catch_1c5
    .catch Ljava/io/IOException; {:try_start_35 .. :try_end_47} :catch_1ba

    .line 262
    :try_start_47
    iget-object v5, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    const-string v6, "onto_name"

    invoke-virtual {v5, v6}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->readFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, p0, Lorg/eclipse/jgit/api/RebaseCommand;->upstreamCommitName:Ljava/lang/String;
    :try_end_51
    .catch Ljava/io/FileNotFoundException; {:try_start_47 .. :try_end_51} :catch_52
    .catch Lorg/eclipse/jgit/api/errors/CheckoutConflictException; {:try_start_47 .. :try_end_51} :catch_1c5
    .catch Ljava/io/IOException; {:try_start_47 .. :try_end_51} :catch_1ba

    goto :goto_54

    .line 266
    :catch_52
    :try_start_52
    iput-object v2, p0, Lorg/eclipse/jgit/api/RebaseCommand;->upstreamCommitName:Ljava/lang/String;

    .line 268
    :goto_54
    iget-object v5, p0, Lorg/eclipse/jgit/api/RebaseCommand;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object v6, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    .line 269
    invoke-virtual {v6, v2}, Lorg/eclipse/jgit/lib/Repository;->resolve(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    .line 268
    invoke-virtual {v5, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v2

    iput-object v2, p0, Lorg/eclipse/jgit/api/RebaseCommand;->upstreamCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 270
    iget-object v2, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    invoke-virtual {v2}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->getRewrittenDir()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v2

    iput-boolean v2, p0, Lorg/eclipse/jgit/api/RebaseCommand;->preserveMerges:Z

    goto :goto_db

    .line 273
    :cond_6f
    invoke-direct {p0}, Lorg/eclipse/jgit/api/RebaseCommand;->autoStash()V

    .line 274
    iget-boolean v2, p0, Lorg/eclipse/jgit/api/RebaseCommand;->stopAfterInitialization:Z

    if-nez v2, :cond_8a

    .line 275
    iget-object v2, p0, Lorg/eclipse/jgit/api/RebaseCommand;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    .line 276
    iget-object v5, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v5, v3}, Lorg/eclipse/jgit/lib/Repository;->resolve(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v5

    invoke-virtual {v2, v5}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v5

    .line 277
    iget-object v6, p0, Lorg/eclipse/jgit/api/RebaseCommand;->upstreamCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 275
    invoke-virtual {v2, v5, v6}, Lorg/eclipse/jgit/revwalk/RevWalk;->isMergedInto(Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/revwalk/RevCommit;)Z

    move-result v2

    if-nez v2, :cond_b5

    .line 278
    :cond_8a
    iget-object v2, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-static {v2}, Lorg/eclipse/jgit/api/Git;->wrap(Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/api/Git;

    move-result-object v2

    .line 279
    invoke-virtual {v2}, Lorg/eclipse/jgit/api/Git;->status()Lorg/eclipse/jgit/api/StatusCommand;

    move-result-object v2

    sget-object v5, Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;->ALL:Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;

    invoke-virtual {v2, v5}, Lorg/eclipse/jgit/api/StatusCommand;->setIgnoreSubmodules(Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;)Lorg/eclipse/jgit/api/StatusCommand;

    move-result-object v2

    invoke-virtual {v2}, Lorg/eclipse/jgit/api/StatusCommand;->call()Lorg/eclipse/jgit/api/Status;

    move-result-object v2

    .line 280
    invoke-virtual {v2}, Lorg/eclipse/jgit/api/Status;->hasUncommittedChanges()Z

    move-result v5

    if-eqz v5, :cond_b5

    .line 281
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 282
    invoke-virtual {v2}, Lorg/eclipse/jgit/api/Status;->getUncommittedChanges()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 283
    invoke-static {v0}, Lorg/eclipse/jgit/api/RebaseResult;->uncommittedChanges(Ljava/util/List;)Lorg/eclipse/jgit/api/RebaseResult;

    move-result-object v0

    return-object v0

    .line 286
    :cond_b5
    invoke-direct {p0}, Lorg/eclipse/jgit/api/RebaseCommand;->initFilesAndRewind()Lorg/eclipse/jgit/api/RebaseResult;

    move-result-object v2

    .line 287
    iget-boolean v5, p0, Lorg/eclipse/jgit/api/RebaseCommand;->stopAfterInitialization:Z

    if-eqz v5, :cond_c0

    .line 288
    sget-object v0, Lorg/eclipse/jgit/api/RebaseResult;->INTERACTIVE_PREPARED_RESULT:Lorg/eclipse/jgit/api/RebaseResult;

    return-object v0

    :cond_c0
    if-eqz v2, :cond_db

    .line 290
    invoke-direct {p0}, Lorg/eclipse/jgit/api/RebaseCommand;->autoStashApply()Z

    .line 291
    iget-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    invoke-virtual {v0}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->getDir()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_da

    .line 292
    iget-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    invoke-virtual {v0}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->getDir()Ljava/io/File;

    move-result-object v0

    invoke-static {v0, v4}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;I)V

    :cond_da
    return-object v2

    .line 298
    :cond_db
    :goto_db
    iget-object v2, p0, Lorg/eclipse/jgit/api/RebaseCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-interface {v2}, Lorg/eclipse/jgit/lib/ProgressMonitor;->isCancelled()Z

    move-result v2

    if-eqz v2, :cond_ea

    .line 299
    sget-object v0, Lorg/eclipse/jgit/api/RebaseResult;->ABORTED_RESULT:Lorg/eclipse/jgit/api/RebaseResult;

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/api/RebaseCommand;->abort(Lorg/eclipse/jgit/api/RebaseResult;)Lorg/eclipse/jgit/api/RebaseResult;

    move-result-object v0

    return-object v0

    .line 301
    :cond_ea
    iget-object v2, p0, Lorg/eclipse/jgit/api/RebaseCommand;->operation:Lorg/eclipse/jgit/api/RebaseCommand$Operation;

    sget-object v5, Lorg/eclipse/jgit/api/RebaseCommand$Operation;->CONTINUE:Lorg/eclipse/jgit/api/RebaseCommand$Operation;

    if-ne v2, v5, :cond_14f

    .line 302
    invoke-direct {p0}, Lorg/eclipse/jgit/api/RebaseCommand;->continueRebase()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v2

    iput-object v2, p0, Lorg/eclipse/jgit/api/RebaseCommand;->newHead:Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 303
    iget-object v2, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    .line 304
    iget-object v5, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    const-string v6, "done"

    invoke-virtual {v5, v6}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 303
    invoke-virtual {v2, v5, v4}, Lorg/eclipse/jgit/lib/Repository;->readRebaseTodo(Ljava/lang/String;Z)Ljava/util/List;

    move-result-object v2

    .line 305
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    sub-int/2addr v5, v4

    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/lib/RebaseTodoLine;

    .line 306
    iget-object v5, p0, Lorg/eclipse/jgit/api/RebaseCommand;->newHead:Lorg/eclipse/jgit/revwalk/RevCommit;

    if-eqz v5, :cond_135

    .line 307
    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/RebaseTodoLine;->getAction()Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    move-result-object v5

    sget-object v6, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->PICK:Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    if-eq v5, v6, :cond_135

    .line 308
    new-instance v5, Lorg/eclipse/jgit/lib/RebaseTodoLine;

    .line 309
    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/RebaseTodoLine;->getAction()Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    move-result-object v6

    .line 310
    iget-object v7, p0, Lorg/eclipse/jgit/api/RebaseCommand;->newHead:Lorg/eclipse/jgit/revwalk/RevCommit;

    invoke-static {v7}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->fromObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object v7

    .line 311
    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/RebaseTodoLine;->getShortMessage()Ljava/lang/String;

    move-result-object v2

    .line 308
    invoke-direct {v5, v6, v7, v2}, Lorg/eclipse/jgit/lib/RebaseTodoLine;-><init>(Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;Lorg/eclipse/jgit/lib/AbbreviatedObjectId;Ljava/lang/String;)V

    .line 312
    invoke-direct {p0, v5, v1}, Lorg/eclipse/jgit/api/RebaseCommand;->processStep(Lorg/eclipse/jgit/lib/RebaseTodoLine;Z)Lorg/eclipse/jgit/api/RebaseResult;

    move-result-object v2

    if-eqz v2, :cond_135

    return-object v2

    .line 316
    :cond_135
    iget-object v2, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    const-string v5, "amend"

    invoke-virtual {v2, v5}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->getFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    .line 317
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_146

    .line 319
    invoke-static {v2}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;)V

    .line 321
    :cond_146
    iget-object v2, p0, Lorg/eclipse/jgit/api/RebaseCommand;->newHead:Lorg/eclipse/jgit/revwalk/RevCommit;

    if-nez v2, :cond_14f

    if-nez v5, :cond_14f

    .line 327
    sget-object v0, Lorg/eclipse/jgit/api/RebaseResult;->NOTHING_TO_COMMIT_RESULT:Lorg/eclipse/jgit/api/RebaseResult;

    return-object v0

    .line 331
    :cond_14f
    iget-object v2, p0, Lorg/eclipse/jgit/api/RebaseCommand;->operation:Lorg/eclipse/jgit/api/RebaseCommand$Operation;

    sget-object v5, Lorg/eclipse/jgit/api/RebaseCommand$Operation;->SKIP:Lorg/eclipse/jgit/api/RebaseCommand$Operation;

    if-ne v2, v5, :cond_15b

    .line 332
    invoke-direct {p0}, Lorg/eclipse/jgit/api/RebaseCommand;->checkoutCurrentHead()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v2

    iput-object v2, p0, Lorg/eclipse/jgit/api/RebaseCommand;->newHead:Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 334
    :cond_15b
    iget-object v2, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    .line 335
    iget-object v5, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    invoke-virtual {v5, v0}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 334
    invoke-virtual {v2, v5, v1}, Lorg/eclipse/jgit/lib/Repository;->readRebaseTodo(Ljava/lang/String;Z)Ljava/util/List;

    move-result-object v2

    .line 336
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_17e

    .line 337
    iget-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object v2, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/lib/Repository;->resolve(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    invoke-direct {p0, v0, v1}, Lorg/eclipse/jgit/api/RebaseCommand;->finishRebase(Lorg/eclipse/jgit/revwalk/RevCommit;Z)Lorg/eclipse/jgit/api/RebaseResult;

    move-result-object v0

    return-object v0

    .line 339
    :cond_17e
    invoke-direct {p0}, Lorg/eclipse/jgit/api/RebaseCommand;->isInteractive()Z

    move-result v3

    if-eqz v3, :cond_194

    .line 340
    iget-object v3, p0, Lorg/eclipse/jgit/api/RebaseCommand;->interactiveHandler:Lorg/eclipse/jgit/api/RebaseCommand$InteractiveHandler;

    invoke-interface {v3, v2}, Lorg/eclipse/jgit/api/RebaseCommand$InteractiveHandler;->prepareSteps(Ljava/util/List;)V

    .line 341
    iget-object v3, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    iget-object v5, p0, Lorg/eclipse/jgit/api/RebaseCommand;->rebaseState:Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;

    invoke-virtual {v5, v0}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0, v2, v1}, Lorg/eclipse/jgit/lib/Repository;->writeRebaseTodoFile(Ljava/lang/String;Ljava/util/List;Z)V

    .line 344
    :cond_194
    invoke-direct {p0, v2}, Lorg/eclipse/jgit/api/RebaseCommand;->checkSteps(Ljava/util/List;)V

    .line 345
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_19b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_1aa

    .line 352
    iget-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->newHead:Lorg/eclipse/jgit/revwalk/RevCommit;

    iget-boolean v1, p0, Lorg/eclipse/jgit/api/RebaseCommand;->lastStepWasForward:Z

    invoke-direct {p0, v0, v1}, Lorg/eclipse/jgit/api/RebaseCommand;->finishRebase(Lorg/eclipse/jgit/revwalk/RevCommit;Z)Lorg/eclipse/jgit/api/RebaseResult;

    move-result-object v0

    return-object v0

    .line 345
    :cond_1aa
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/lib/RebaseTodoLine;

    .line 346
    invoke-direct {p0, v4}, Lorg/eclipse/jgit/api/RebaseCommand;->popSteps(I)V

    .line 347
    invoke-direct {p0, v1, v4}, Lorg/eclipse/jgit/api/RebaseCommand;->processStep(Lorg/eclipse/jgit/lib/RebaseTodoLine;Z)Lorg/eclipse/jgit/api/RebaseResult;

    move-result-object v1
    :try_end_1b7
    .catch Lorg/eclipse/jgit/api/errors/CheckoutConflictException; {:try_start_52 .. :try_end_1b7} :catch_1c5
    .catch Ljava/io/IOException; {:try_start_52 .. :try_end_1b7} :catch_1ba

    if-eqz v1, :cond_19b

    return-object v1

    :catch_1ba
    move-exception v0

    .line 356
    new-instance v1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :catch_1c5
    move-exception v0

    .line 354
    invoke-virtual {v0}, Lorg/eclipse/jgit/api/errors/CheckoutConflictException;->getConflictingPaths()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lorg/eclipse/jgit/api/RebaseResult;->conflicts(Ljava/util/List;)Lorg/eclipse/jgit/api/RebaseResult;

    move-result-object v0

    return-object v0
.end method

.method parseAuthor([B)Lorg/eclipse/jgit/lib/PersonIdent;
    .registers 12

    .line 1650
    array-length v0, p1

    const/4 v1, 0x0

    if-nez v0, :cond_5

    return-object v1

    .line 1653
    :cond_5
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const/4 v2, 0x0

    move v3, v2

    .line 1654
    :goto_c
    array-length v4, p1

    if-lt v3, v4, :cond_10

    goto :goto_1f

    .line 1655
    :cond_10
    invoke-static {p1, v3}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result v4

    if-ne v4, v3, :cond_17

    goto :goto_1f

    :cond_17
    const/16 v5, 0x3d

    .line 1658
    invoke-static {p1, v3, v5}, Lorg/eclipse/jgit/util/RawParseUtils;->next([BIC)I

    move-result v5

    if-ne v5, v4, :cond_88

    :goto_1f
    const-string p1, "GIT_AUTHOR_NAME"

    .line 1667
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    move-object v4, p1

    check-cast v4, Ljava/lang/String;

    const-string p1, "GIT_AUTHOR_EMAIL"

    .line 1668
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    move-object v5, p1

    check-cast v5, Ljava/lang/String;

    const-string p1, "GIT_AUTHOR_DATE"

    .line 1669
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    const-string v0, "@"

    .line 1673
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/16 v3, 0x20

    .line 1678
    invoke-virtual {p1, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    invoke-virtual {p1, v0, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v6

    const-wide/16 v8, 0x3e8

    mul-long/2addr v6, v8

    .line 1679
    invoke-virtual {p1, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v3, 0x1

    add-int/2addr v0, v3

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 1681
    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v2, 0x2b

    if-ne v0, v2, :cond_64

    move v0, v3

    goto :goto_65

    :cond_64
    const/4 v0, -0x1

    :goto_65
    const/4 v2, 0x3

    .line 1683
    invoke-virtual {p1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    const/4 v8, 0x5

    .line 1684
    invoke-virtual {p1, v2, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    mul-int/lit8 v3, v3, 0x3c

    add-int/2addr v3, p1

    mul-int v8, v3, v0

    if-eqz v4, :cond_87

    if-eqz v5, :cond_87

    .line 1689
    new-instance p1, Lorg/eclipse/jgit/lib/PersonIdent;

    move-object v3, p1

    invoke-direct/range {v3 .. v8}, Lorg/eclipse/jgit/lib/PersonIdent;-><init>(Ljava/lang/String;Ljava/lang/String;JI)V

    return-object p1

    :cond_87
    return-object v1

    :cond_88
    add-int/lit8 v6, v5, -0x1

    .line 1661
    invoke-static {p1, v3, v6}, Lorg/eclipse/jgit/util/RawParseUtils;->decode([BII)Ljava/lang/String;

    move-result-object v3

    add-int/lit8 v5, v5, 0x1

    add-int/lit8 v6, v4, -0x2

    .line 1662
    invoke-static {p1, v5, v6}, Lorg/eclipse/jgit/util/RawParseUtils;->decode([BII)Ljava/lang/String;

    move-result-object v5

    .line 1664
    invoke-interface {v0, v3, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move v3, v4

    goto/16 :goto_c
.end method

.method public runInteractively(Lorg/eclipse/jgit/api/RebaseCommand$InteractiveHandler;)Lorg/eclipse/jgit/api/RebaseCommand;
    .registers 3

    const/4 v0, 0x0

    .line 1558
    invoke-virtual {p0, p1, v0}, Lorg/eclipse/jgit/api/RebaseCommand;->runInteractively(Lorg/eclipse/jgit/api/RebaseCommand$InteractiveHandler;Z)Lorg/eclipse/jgit/api/RebaseCommand;

    move-result-object p1

    return-object p1
.end method

.method public runInteractively(Lorg/eclipse/jgit/api/RebaseCommand$InteractiveHandler;Z)Lorg/eclipse/jgit/api/RebaseCommand;
    .registers 3

    .line 1580
    iput-boolean p2, p0, Lorg/eclipse/jgit/api/RebaseCommand;->stopAfterInitialization:Z

    .line 1581
    iput-object p1, p0, Lorg/eclipse/jgit/api/RebaseCommand;->interactiveHandler:Lorg/eclipse/jgit/api/RebaseCommand$InteractiveHandler;

    return-object p0
.end method

.method public setContentMergeStrategy(Lorg/eclipse/jgit/merge/ContentMergeStrategy;)Lorg/eclipse/jgit/api/RebaseCommand;
    .registers 2

    .line 1609
    iput-object p1, p0, Lorg/eclipse/jgit/api/RebaseCommand;->contentStrategy:Lorg/eclipse/jgit/merge/ContentMergeStrategy;

    return-object p0
.end method

.method public setOperation(Lorg/eclipse/jgit/api/RebaseCommand$Operation;)Lorg/eclipse/jgit/api/RebaseCommand;
    .registers 2

    .line 1523
    iput-object p1, p0, Lorg/eclipse/jgit/api/RebaseCommand;->operation:Lorg/eclipse/jgit/api/RebaseCommand$Operation;

    return-object p0
.end method

.method public setPreserveMerges(Z)Lorg/eclipse/jgit/api/RebaseCommand;
    .registers 2

    .line 1623
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/RebaseCommand;->preserveMerges:Z

    return-object p0
.end method

.method public setProgressMonitor(Lorg/eclipse/jgit/lib/ProgressMonitor;)Lorg/eclipse/jgit/api/RebaseCommand;
    .registers 2

    if-nez p1, :cond_4

    .line 1536
    sget-object p1, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    .line 1538
    :cond_4
    iput-object p1, p0, Lorg/eclipse/jgit/api/RebaseCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    return-object p0
.end method

.method public setStrategy(Lorg/eclipse/jgit/merge/MergeStrategy;)Lorg/eclipse/jgit/api/RebaseCommand;
    .registers 2

    .line 1594
    iput-object p1, p0, Lorg/eclipse/jgit/api/RebaseCommand;->strategy:Lorg/eclipse/jgit/merge/MergeStrategy;

    return-object p0
.end method

.method public setUpstream(Ljava/lang/String;)Lorg/eclipse/jgit/api/RebaseCommand;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/RefNotFoundException;
        }
    .end annotation

    .line 1486
    :try_start_0
    iget-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/Repository;->resolve(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    if-eqz v0, :cond_19

    .line 1490
    iget-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object v1, p0, Lorg/eclipse/jgit/api/RebaseCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/lib/Repository;->resolve(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->upstreamCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 1491
    iput-object p1, p0, Lorg/eclipse/jgit/api/RebaseCommand;->upstreamCommitName:Ljava/lang/String;

    return-object p0

    .line 1488
    :cond_19
    new-instance v0, Lorg/eclipse/jgit/api/errors/RefNotFoundException;

    .line 1489
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->refNotResolved:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    .line 1488
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/api/errors/RefNotFoundException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_2f
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_2f} :catch_2f

    :catch_2f
    move-exception p1

    .line 1494
    new-instance v0, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public setUpstream(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/api/RebaseCommand;
    .registers 7

    .line 1465
    :try_start_0
    iget-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->upstreamCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 1466
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->name()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->upstreamCommitName:Ljava/lang/String;
    :try_end_e
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_e} :catch_f

    return-object p0

    :catch_f
    move-exception v0

    .line 1468
    new-instance v1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 1469
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->couldNotReadObjectWhileParsingCommit:Ljava/lang/String;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    .line 1470
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->name()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v3, v4

    .line 1468
    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public setUpstream(Lorg/eclipse/jgit/revwalk/RevCommit;)Lorg/eclipse/jgit/api/RebaseCommand;
    .registers 2

    .line 1451
    iput-object p1, p0, Lorg/eclipse/jgit/api/RebaseCommand;->upstreamCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 1452
    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevCommit;->name()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/api/RebaseCommand;->upstreamCommitName:Ljava/lang/String;

    return-object p0
.end method

.method public setUpstreamName(Ljava/lang/String;)Lorg/eclipse/jgit/api/RebaseCommand;
    .registers 3

    .line 1507
    iget-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand;->upstreamCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

    if-eqz v0, :cond_7

    .line 1511
    iput-object p1, p0, Lorg/eclipse/jgit/api/RebaseCommand;->upstreamCommitName:Ljava/lang/String;

    return-object p0

    .line 1508
    :cond_7
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "setUpstreamName must be called after setUpstream."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method toAuthorScript(Lorg/eclipse/jgit/lib/PersonIdent;)Ljava/lang/String;
    .registers 4

    .line 1016
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x64

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v1, "GIT_AUTHOR_NAME=\'"

    .line 1017
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1019
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/PersonIdent;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\'\nGIT_AUTHOR_EMAIL=\'"

    .line 1020
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1023
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/PersonIdent;->getEmailAddress()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\'\nGIT_AUTHOR_DATE=\'@"

    .line 1024
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1030
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/PersonIdent;->toExternalString()Ljava/lang/String;

    move-result-object p1

    const/16 v1, 0x3e

    .line 1033
    invoke-virtual {p1, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    add-int/lit8 v1, v1, 0x2

    .line 1032
    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\'\n"

    .line 1034
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1035
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public tryFastForward(Lorg/eclipse/jgit/revwalk/RevCommit;)Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    .line 1235
    invoke-direct {p0}, Lorg/eclipse/jgit/api/RebaseCommand;->getHead()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    .line 1237
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    if-eqz v1, :cond_22

    .line 1241
    iget-object v2, p0, Lorg/eclipse/jgit/api/RebaseCommand;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v2, v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->lookupCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v1

    .line 1242
    iget-object v2, p0, Lorg/eclipse/jgit/api/RebaseCommand;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v2, p1, v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->isMergedInto(Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/revwalk/RevCommit;)Z

    move-result v2

    if-eqz v2, :cond_19

    return-object p1

    .line 1245
    :cond_19
    invoke-static {v0}, Lorg/eclipse/jgit/api/RebaseCommand;->getHeadName(Lorg/eclipse/jgit/lib/Ref;)Ljava/lang/String;

    move-result-object v0

    .line 1246
    invoke-direct {p0, v0, v1, p1}, Lorg/eclipse/jgit/api/RebaseCommand;->tryFastForward(Ljava/lang/String;Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/revwalk/RevCommit;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p1

    return-object p1

    .line 1239
    :cond_22
    new-instance p1, Lorg/eclipse/jgit/api/errors/RefNotFoundException;

    .line 1240
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->refNotResolved:Ljava/lang/String;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    const-string v3, "HEAD"

    aput-object v3, v1, v2

    .line 1239
    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Lorg/eclipse/jgit/api/errors/RefNotFoundException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class org.eclipse.jgit.api.RebaseCommand.InteractiveHandler (org.eclipse.jgit.api.RebaseCommand$InteractiveHandler)
.class public interface abstract Lorg/eclipse/jgit/api/RebaseCommand$InteractiveHandler;
.super Ljava/lang/Object;
.source "RebaseCommand.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/api/RebaseCommand;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "InteractiveHandler"
.end annotation


# virtual methods
.method public abstract modifyCommitMessage(Ljava/lang/String;)Ljava/lang/String;
.end method

.method public abstract prepareSteps(Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/RebaseTodoLine;",
            ">;)V"
        }
    .end annotation
.end method

###### Class org.eclipse.jgit.api.RebaseCommand.Operation (org.eclipse.jgit.api.RebaseCommand$Operation)
.class public final enum Lorg/eclipse/jgit/api/RebaseCommand$Operation;
.super Ljava/lang/Enum;
.source "RebaseCommand.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/api/RebaseCommand;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Operation"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/api/RebaseCommand$Operation;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum ABORT:Lorg/eclipse/jgit/api/RebaseCommand$Operation;

.field public static final enum BEGIN:Lorg/eclipse/jgit/api/RebaseCommand$Operation;

.field public static final enum CONTINUE:Lorg/eclipse/jgit/api/RebaseCommand$Operation;

.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/api/RebaseCommand$Operation;

.field public static final enum PROCESS_STEPS:Lorg/eclipse/jgit/api/RebaseCommand$Operation;

.field public static final enum SKIP:Lorg/eclipse/jgit/api/RebaseCommand$Operation;


# direct methods
.method static constructor <clinit>()V
    .registers 11

    .line 171
    new-instance v0, Lorg/eclipse/jgit/api/RebaseCommand$Operation;

    const-string v1, "BEGIN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/api/RebaseCommand$Operation;-><init>(Ljava/lang/String;I)V

    .line 174
    sput-object v0, Lorg/eclipse/jgit/api/RebaseCommand$Operation;->BEGIN:Lorg/eclipse/jgit/api/RebaseCommand$Operation;

    .line 175
    new-instance v1, Lorg/eclipse/jgit/api/RebaseCommand$Operation;

    const-string v3, "CONTINUE"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/api/RebaseCommand$Operation;-><init>(Ljava/lang/String;I)V

    .line 178
    sput-object v1, Lorg/eclipse/jgit/api/RebaseCommand$Operation;->CONTINUE:Lorg/eclipse/jgit/api/RebaseCommand$Operation;

    .line 179
    new-instance v3, Lorg/eclipse/jgit/api/RebaseCommand$Operation;

    const-string v5, "SKIP"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/eclipse/jgit/api/RebaseCommand$Operation;-><init>(Ljava/lang/String;I)V

    .line 182
    sput-object v3, Lorg/eclipse/jgit/api/RebaseCommand$Operation;->SKIP:Lorg/eclipse/jgit/api/RebaseCommand$Operation;

    .line 183
    new-instance v5, Lorg/eclipse/jgit/api/RebaseCommand$Operation;

    const-string v7, "ABORT"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lorg/eclipse/jgit/api/RebaseCommand$Operation;-><init>(Ljava/lang/String;I)V

    .line 186
    sput-object v5, Lorg/eclipse/jgit/api/RebaseCommand$Operation;->ABORT:Lorg/eclipse/jgit/api/RebaseCommand$Operation;

    .line 187
    new-instance v7, Lorg/eclipse/jgit/api/RebaseCommand$Operation;

    const-string v9, "PROCESS_STEPS"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lorg/eclipse/jgit/api/RebaseCommand$Operation;-><init>(Ljava/lang/String;I)V

    .line 191
    sput-object v7, Lorg/eclipse/jgit/api/RebaseCommand$Operation;->PROCESS_STEPS:Lorg/eclipse/jgit/api/RebaseCommand$Operation;

    const/4 v9, 0x5

    new-array v9, v9, [Lorg/eclipse/jgit/api/RebaseCommand$Operation;

    aput-object v0, v9, v2

    aput-object v1, v9, v4

    aput-object v3, v9, v6

    aput-object v5, v9, v8

    aput-object v7, v9, v10

    .line 170
    sput-object v9, Lorg/eclipse/jgit/api/RebaseCommand$Operation;->ENUM$VALUES:[Lorg/eclipse/jgit/api/RebaseCommand$Operation;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 170
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/api/RebaseCommand$Operation;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/api/RebaseCommand$Operation;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/api/RebaseCommand$Operation;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/api/RebaseCommand$Operation;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/api/RebaseCommand$Operation;->ENUM$VALUES:[Lorg/eclipse/jgit/api/RebaseCommand$Operation;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/api/RebaseCommand$Operation;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method

###### Class org.eclipse.jgit.api.RebaseCommand.RebaseState (org.eclipse.jgit.api.RebaseCommand$RebaseState)
.class Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;
.super Ljava/lang/Object;
.source "RebaseCommand.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/api/RebaseCommand;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "RebaseState"
.end annotation


# instance fields
.field private dir:Ljava/io/File;

.field private final repoDirectory:Ljava/io/File;


# direct methods
.method public constructor <init>(Ljava/io/File;)V
    .registers 2

    .line 1698
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1699
    iput-object p1, p0, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->repoDirectory:Ljava/io/File;

    return-void
.end method

.method static synthetic access$0(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1759
    invoke-static {p0, p1}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->readFile(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1(Ljava/io/File;Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1774
    invoke-static {p0, p1}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->appendToFile(Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1764
    invoke-static {p0, p1, p2}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->createFile(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static appendToFile(Ljava/io/File;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 1776
    :try_start_1
    new-instance v1, Ljava/io/FileOutputStream;

    const/4 v2, 0x1

    invoke-direct {v1, p0, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_1f

    .line 1777
    :try_start_7
    sget-object p0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, p0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/io/FileOutputStream;->write([B)V

    const/16 p0, 0xa

    .line 1778
    invoke-virtual {v1, p0}, Ljava/io/FileOutputStream;->write(I)V
    :try_end_15
    .catchall {:try_start_7 .. :try_end_15} :catchall_19

    .line 1779
    :try_start_15
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    return-void

    :catchall_19
    move-exception p0

    move-object v0, p0

    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    throw v0
    :try_end_1f
    .catchall {:try_start_15 .. :try_end_1f} :catchall_1f

    :catchall_1f
    move-exception p0

    if-eqz v0, :cond_28

    if-eq v0, p0, :cond_27

    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_27
    move-object p0, v0

    :cond_28
    throw p0
.end method

.method private static createFile(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1767
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 p0, 0x0

    .line 1768
    :try_start_6
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_b
    .catchall {:try_start_6 .. :try_end_b} :catchall_22

    .line 1769
    :try_start_b
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/FileOutputStream;->write([B)V

    const/16 p2, 0xa

    .line 1770
    invoke-virtual {p1, p2}, Ljava/io/FileOutputStream;->write(I)V
    :try_end_19
    .catchall {:try_start_b .. :try_end_19} :catchall_1d

    .line 1771
    :try_start_19
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V

    return-void

    :catchall_1d
    move-exception p0

    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V

    throw p0
    :try_end_22
    .catchall {:try_start_19 .. :try_end_22} :catchall_22

    :catchall_22
    move-exception p1

    if-eqz p0, :cond_2b

    if-eq p0, p1, :cond_2c

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_2c

    :cond_2b
    move-object p0, p1

    :cond_2c
    :goto_2c
    throw p0
.end method

.method private static readFile(Ljava/io/File;)Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1753
    invoke-static {p0}, Lorg/eclipse/jgit/util/IO;->readFully(Ljava/io/File;)[B

    move-result-object p0

    .line 1755
    array-length v0, p0

    invoke-static {p0, v0}, Lorg/eclipse/jgit/util/RawParseUtils;->prevLF([BI)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    const/4 v1, 0x0

    .line 1756
    invoke-static {p0, v1, v0}, Lorg/eclipse/jgit/util/RawParseUtils;->decode([BII)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static readFile(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1761
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->readFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public createFile(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1741
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->getDir()Ljava/io/File;

    move-result-object v0

    invoke-static {v0, p1, p2}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->createFile(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public getDir()Ljava/io/File;
    .registers 4

    .line 1703
    iget-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->dir:Ljava/io/File;

    if-nez v0, :cond_21

    .line 1704
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->repoDirectory:Ljava/io/File;

    const-string v2, "rebase-apply"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1705
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_16

    .line 1706
    iput-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->dir:Ljava/io/File;

    goto :goto_21

    .line 1708
    :cond_16
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->repoDirectory:Ljava/io/File;

    const-string v2, "rebase-merge"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1709
    iput-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->dir:Ljava/io/File;

    .line 1712
    :cond_21
    :goto_21
    iget-object v0, p0, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->dir:Ljava/io/File;

    return-object v0
.end method

.method public getFile(Ljava/lang/String;)Ljava/io/File;
    .registers 4

    .line 1745
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->getDir()Ljava/io/File;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public getPath(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 1749
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->getDir()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getRewrittenDir()Ljava/io/File;
    .registers 4

    .line 1720
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->getDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "rewritten"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public readFile(Ljava/lang/String;)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1725
    :try_start_0
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->getDir()Ljava/io/File;

    move-result-object v0

    invoke-static {v0, p1}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->readFile(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_8
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_8} :catch_9

    return-object p1

    :catch_9
    move-exception v0

    const-string v1, "onto_name"

    .line 1727
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_29

    const/16 p1, 0x5f

    const/16 v2, 0x2d

    .line 1731
    invoke-virtual {v1, p1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->getFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    .line 1732
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_29

    .line 1733
    invoke-static {p1}, Lorg/eclipse/jgit/api/RebaseCommand$RebaseState;->readFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1736
    :cond_29
    throw v0
.end method
