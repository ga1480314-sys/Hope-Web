###### Class org.eclipse.jgit.diff.DiffConfig (org.eclipse.jgit.diff.DiffConfig)
.class public Lorg/eclipse/jgit/diff/DiffConfig;
.super Ljava/lang/Object;
.source "DiffConfig.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/diff/DiffConfig$RenameDetectionType;
    }
.end annotation


# static fields
.field public static final KEY:Lorg/eclipse/jgit/lib/Config$SectionParser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/lib/Config$SectionParser<",
            "Lorg/eclipse/jgit/diff/DiffConfig;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final noPrefix:Z

.field private final renameDetectionType:Lorg/eclipse/jgit/diff/DiffConfig$RenameDetectionType;

.field private final renameLimit:I


# direct methods
.method public static synthetic $r8$lambda$H0xkakYp3L3r2LVwYyIgUnSp6LM(Lorg/eclipse/jgit/lib/Config;)Lorg/eclipse/jgit/diff/DiffConfig;
    .registers 2

    new-instance v0, Lorg/eclipse/jgit/diff/DiffConfig;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/diff/DiffConfig;-><init>(Lorg/eclipse/jgit/lib/Config;)V

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 26
    new-instance v0, Lorg/eclipse/jgit/diff/DiffConfig$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/eclipse/jgit/diff/DiffConfig$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/diff/DiffConfig;->KEY:Lorg/eclipse/jgit/lib/Config$SectionParser;

    return-void
.end method

.method private constructor <init>(Lorg/eclipse/jgit/lib/Config;)V
    .registers 5

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "noprefix"

    const/4 v1, 0x0

    const-string v2, "diff"

    .line 47
    invoke-virtual {p1, v2, v0, v1}, Lorg/eclipse/jgit/lib/Config;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lorg/eclipse/jgit/diff/DiffConfig;->noPrefix:Z

    const/4 v0, 0x0

    const-string v1, "renames"

    .line 49
    invoke-virtual {p1, v2, v0, v1}, Lorg/eclipse/jgit/lib/Config;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/eclipse/jgit/diff/DiffConfig;->parseRenameDetectionType(Ljava/lang/String;)Lorg/eclipse/jgit/diff/DiffConfig$RenameDetectionType;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/diff/DiffConfig;->renameDetectionType:Lorg/eclipse/jgit/diff/DiffConfig$RenameDetectionType;

    const-string v0, "renamelimit"

    const/16 v1, 0x190

    .line 51
    invoke-virtual {p1, v2, v0, v1}, Lorg/eclipse/jgit/lib/Config;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lorg/eclipse/jgit/diff/DiffConfig;->renameLimit:I

    return-void
.end method

.method private static parseRenameDetectionType(Ljava/lang/String;)Lorg/eclipse/jgit/diff/DiffConfig$RenameDetectionType;
    .registers 6

    if-nez p0, :cond_5

    .line 94
    sget-object p0, Lorg/eclipse/jgit/diff/DiffConfig$RenameDetectionType;->FALSE:Lorg/eclipse/jgit/diff/DiffConfig$RenameDetectionType;

    return-object p0

    :cond_5
    const-string v0, "copy"

    .line 95
    invoke-static {v0, p0}, Lorg/eclipse/jgit/util/StringUtils;->equalsIgnoreCase(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_48

    const-string v0, "copies"

    .line 98
    invoke-static {v0, p0}, Lorg/eclipse/jgit/util/StringUtils;->equalsIgnoreCase(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_16

    goto :goto_48

    .line 104
    :cond_16
    invoke-static {p0}, Lorg/eclipse/jgit/util/StringUtils;->toBooleanOrNull(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    if-eqz v0, :cond_28

    .line 110
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_25

    .line 111
    sget-object p0, Lorg/eclipse/jgit/diff/DiffConfig$RenameDetectionType;->TRUE:Lorg/eclipse/jgit/diff/DiffConfig$RenameDetectionType;

    return-object p0

    .line 113
    :cond_25
    sget-object p0, Lorg/eclipse/jgit/diff/DiffConfig$RenameDetectionType;->FALSE:Lorg/eclipse/jgit/diff/DiffConfig$RenameDetectionType;

    return-object p0

    .line 106
    :cond_28
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 107
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->enumValueNotSupported2:Ljava/lang/String;

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    const-string v4, "diff"

    aput-object v4, v2, v3

    const/4 v3, 0x1

    const-string v4, "renames"

    aput-object v4, v2, v3

    const/4 v3, 0x2

    aput-object p0, v2, v3

    .line 106
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 101
    :cond_48
    :goto_48
    sget-object p0, Lorg/eclipse/jgit/diff/DiffConfig$RenameDetectionType;->COPY:Lorg/eclipse/jgit/diff/DiffConfig$RenameDetectionType;

    return-object p0
.end method


# virtual methods
.method public getRenameDetectionType()Lorg/eclipse/jgit/diff/DiffConfig$RenameDetectionType;
    .registers 2

    .line 79
    iget-object v0, p0, Lorg/eclipse/jgit/diff/DiffConfig;->renameDetectionType:Lorg/eclipse/jgit/diff/DiffConfig$RenameDetectionType;

    return-object v0
.end method

.method public getRenameLimit()I
    .registers 2

    .line 88
    iget v0, p0, Lorg/eclipse/jgit/diff/DiffConfig;->renameLimit:I

    return v0
.end method

.method public isNoPrefix()Z
    .registers 2

    .line 61
    iget-boolean v0, p0, Lorg/eclipse/jgit/diff/DiffConfig;->noPrefix:Z

    return v0
.end method

.method public isRenameDetectionEnabled()Z
    .registers 3

    .line 70
    iget-object v0, p0, Lorg/eclipse/jgit/diff/DiffConfig;->renameDetectionType:Lorg/eclipse/jgit/diff/DiffConfig$RenameDetectionType;

    sget-object v1, Lorg/eclipse/jgit/diff/DiffConfig$RenameDetectionType;->FALSE:Lorg/eclipse/jgit/diff/DiffConfig$RenameDetectionType;

    if-eq v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

###### Class org.eclipse.jgit.diff.DiffConfig.RenameDetectionType (org.eclipse.jgit.diff.DiffConfig$RenameDetectionType)
.class public final enum Lorg/eclipse/jgit/diff/DiffConfig$RenameDetectionType;
.super Ljava/lang/Enum;
.source "DiffConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/diff/DiffConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "RenameDetectionType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/diff/DiffConfig$RenameDetectionType;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum COPY:Lorg/eclipse/jgit/diff/DiffConfig$RenameDetectionType;

.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/diff/DiffConfig$RenameDetectionType;

.field public static final enum FALSE:Lorg/eclipse/jgit/diff/DiffConfig$RenameDetectionType;

.field public static final enum TRUE:Lorg/eclipse/jgit/diff/DiffConfig$RenameDetectionType;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 30
    new-instance v0, Lorg/eclipse/jgit/diff/DiffConfig$RenameDetectionType;

    const-string v1, "FALSE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/diff/DiffConfig$RenameDetectionType;-><init>(Ljava/lang/String;I)V

    .line 31
    sput-object v0, Lorg/eclipse/jgit/diff/DiffConfig$RenameDetectionType;->FALSE:Lorg/eclipse/jgit/diff/DiffConfig$RenameDetectionType;

    .line 33
    new-instance v1, Lorg/eclipse/jgit/diff/DiffConfig$RenameDetectionType;

    const-string v3, "TRUE"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/diff/DiffConfig$RenameDetectionType;-><init>(Ljava/lang/String;I)V

    .line 34
    sput-object v1, Lorg/eclipse/jgit/diff/DiffConfig$RenameDetectionType;->TRUE:Lorg/eclipse/jgit/diff/DiffConfig$RenameDetectionType;

    .line 36
    new-instance v3, Lorg/eclipse/jgit/diff/DiffConfig$RenameDetectionType;

    const-string v5, "COPY"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/eclipse/jgit/diff/DiffConfig$RenameDetectionType;-><init>(Ljava/lang/String;I)V

    .line 37
    sput-object v3, Lorg/eclipse/jgit/diff/DiffConfig$RenameDetectionType;->COPY:Lorg/eclipse/jgit/diff/DiffConfig$RenameDetectionType;

    const/4 v5, 0x3

    new-array v5, v5, [Lorg/eclipse/jgit/diff/DiffConfig$RenameDetectionType;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    .line 29
    sput-object v5, Lorg/eclipse/jgit/diff/DiffConfig$RenameDetectionType;->ENUM$VALUES:[Lorg/eclipse/jgit/diff/DiffConfig$RenameDetectionType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 29
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/diff/DiffConfig$RenameDetectionType;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/diff/DiffConfig$RenameDetectionType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/diff/DiffConfig$RenameDetectionType;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/diff/DiffConfig$RenameDetectionType;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/diff/DiffConfig$RenameDetectionType;->ENUM$VALUES:[Lorg/eclipse/jgit/diff/DiffConfig$RenameDetectionType;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/diff/DiffConfig$RenameDetectionType;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method

###### Class org.eclipse.jgit.diff.DiffConfig$$ExternalSyntheticLambda0 (org.eclipse.jgit.diff.DiffConfig$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/diff/DiffConfig$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/eclipse/jgit/lib/Config$SectionParser;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final parse(Lorg/eclipse/jgit/lib/Config;)Ljava/lang/Object;
    .registers 2

    invoke-static {p1}, Lorg/eclipse/jgit/diff/DiffConfig;->$r8$lambda$H0xkakYp3L3r2LVwYyIgUnSp6LM(Lorg/eclipse/jgit/lib/Config;)Lorg/eclipse/jgit/diff/DiffConfig;

    move-result-object p1

    return-object p1
.end method
