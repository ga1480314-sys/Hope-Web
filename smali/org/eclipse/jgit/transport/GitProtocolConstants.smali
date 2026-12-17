###### Class org.eclipse.jgit.transport.GitProtocolConstants (org.eclipse.jgit.transport.GitProtocolConstants)
.class public final Lorg/eclipse/jgit/transport/GitProtocolConstants;
.super Ljava/lang/Object;
.source "GitProtocolConstants.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;
    }
.end annotation


# static fields
.field public static final CAPABILITY_ATOMIC:Ljava/lang/String; = "atomic"

.field public static final CAPABILITY_DELETE_REFS:Ljava/lang/String; = "delete-refs"

.field public static final CAPABILITY_OFS_DELTA:Ljava/lang/String; = "ofs-delta"

.field public static final CAPABILITY_PUSH_CERT:Ljava/lang/String; = "push-cert"

.field public static final CAPABILITY_PUSH_OPTIONS:Ljava/lang/String; = "push-options"

.field public static final CAPABILITY_QUIET:Ljava/lang/String; = "quiet"

.field public static final CAPABILITY_REF_IN_WANT:Ljava/lang/String; = "ref-in-want"

.field public static final CAPABILITY_REPORT_STATUS:Ljava/lang/String; = "report-status"

.field public static final CAPABILITY_SERVER_OPTION:Ljava/lang/String; = "server-option"

.field public static final CAPABILITY_SIDE_BAND_64K:Ljava/lang/String; = "side-band-64k"

.field public static final COMMAND_FETCH:Ljava/lang/String; = "fetch"

.field public static final COMMAND_LS_REFS:Ljava/lang/String; = "ls-refs"

.field public static final COMMAND_OBJECT_INFO:Ljava/lang/String; = "object-info"

.field public static final OPTION_AGENT:Ljava/lang/String; = "agent"

.field public static final OPTION_ALLOW_REACHABLE_SHA1_IN_WANT:Ljava/lang/String; = "allow-reachable-sha1-in-want"

.field public static final OPTION_ALLOW_TIP_SHA1_IN_WANT:Ljava/lang/String; = "allow-tip-sha1-in-want"

.field public static final OPTION_DEEPEN_RELATIVE:Ljava/lang/String; = "deepen-relative"

.field public static final OPTION_FILTER:Ljava/lang/String; = "filter"

.field public static final OPTION_INCLUDE_TAG:Ljava/lang/String; = "include-tag"

.field public static final OPTION_MULTI_ACK:Ljava/lang/String; = "multi_ack"

.field public static final OPTION_MULTI_ACK_DETAILED:Ljava/lang/String; = "multi_ack_detailed"

.field public static final OPTION_NO_DONE:Ljava/lang/String; = "no-done"

.field public static final OPTION_NO_PROGRESS:Ljava/lang/String; = "no-progress"

.field public static final OPTION_OFS_DELTA:Ljava/lang/String; = "ofs-delta"

.field public static final OPTION_PUSH_CERT:Ljava/lang/String; = "push-cert"

.field public static final OPTION_SERVER_OPTION:Ljava/lang/String; = "server-option"

.field public static final OPTION_SHALLOW:Ljava/lang/String; = "shallow"

.field public static final OPTION_SIDEBAND_ALL:Ljava/lang/String; = "sideband-all"

.field public static final OPTION_SIDE_BAND:Ljava/lang/String; = "side-band"

.field public static final OPTION_SIDE_BAND_64K:Ljava/lang/String; = "side-band-64k"

.field public static final OPTION_SYMREF:Ljava/lang/String; = "symref"

.field public static final OPTION_THIN_PACK:Ljava/lang/String; = "thin-pack"

.field public static final OPTION_WAIT_FOR_DONE:Ljava/lang/String; = "wait-for-done"

.field public static final OPTION_WANT_REF:Ljava/lang/String; = "want-ref"

.field public static final PROTOCOL_ENVIRONMENT_VARIABLE:Ljava/lang/String; = "GIT_PROTOCOL"

.field public static final PROTOCOL_HEADER:Ljava/lang/String; = "Git-Protocol"

.field public static final REF_ATTR_PEELED:Ljava/lang/String; = "peeled:"

.field public static final REF_ATTR_SYMREF_TARGET:Ljava/lang/String; = "symref-target:"

.field public static final SECTION_ACKNOWLEDGMENTS:Ljava/lang/String; = "acknowledgments"

.field public static final SECTION_PACKFILE:Ljava/lang/String; = "packfile"

.field public static final VERSION_1:Ljava/lang/String; = "version 1"

.field public static final VERSION_2:Ljava/lang/String; = "version 2"

.field public static final VERSION_2_REQUEST:Ljava/lang/String; = "version=2"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 336
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

###### Class org.eclipse.jgit.transport.GitProtocolConstants.MultiAck (org.eclipse.jgit.transport.GitProtocolConstants$MultiAck)
.class final enum Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;
.super Ljava/lang/Enum;
.source "GitProtocolConstants.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/GitProtocolConstants;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "MultiAck"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum CONTINUE:Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;

.field public static final enum DETAILED:Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;

.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;

.field public static final enum OFF:Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 333
    new-instance v0, Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;

    const-string v1, "OFF"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;->OFF:Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;

    new-instance v1, Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;

    const-string v3, "CONTINUE"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;->CONTINUE:Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;

    new-instance v3, Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;

    const-string v5, "DETAILED"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;->DETAILED:Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;

    const/4 v5, 0x3

    new-array v5, v5, [Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    .line 332
    sput-object v5, Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;->ENUM$VALUES:[Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 332
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;->ENUM$VALUES:[Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
