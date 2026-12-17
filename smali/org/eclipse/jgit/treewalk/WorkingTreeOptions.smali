###### Class org.eclipse.jgit.treewalk.WorkingTreeOptions (org.eclipse.jgit.treewalk.WorkingTreeOptions)
.class public Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;
.super Ljava/lang/Object;
.source "WorkingTreeOptions.java"


# static fields
.field public static final KEY:Lorg/eclipse/jgit/lib/Config$SectionParser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/lib/Config$SectionParser<",
            "Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final autoCRLF:Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;

.field private final checkStat:Lorg/eclipse/jgit/lib/CoreConfig$CheckStat;

.field private final dirNoGitLinks:Z

.field private final eol:Lorg/eclipse/jgit/lib/CoreConfig$EOL;

.field private final fileMode:Z

.field private final hideDotFiles:Lorg/eclipse/jgit/lib/CoreConfig$HideDotFiles;

.field private final symlinks:Lorg/eclipse/jgit/lib/CoreConfig$SymLinks;


# direct methods
.method public static synthetic $r8$lambda$qZ18-d6SD3CDiJmf_hCE3in3izU(Lorg/eclipse/jgit/lib/Config;)Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;
    .registers 2

    new-instance v0, Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;-><init>(Lorg/eclipse/jgit/lib/Config;)V

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 28
    new-instance v0, Lorg/eclipse/jgit/treewalk/WorkingTreeOptions$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/eclipse/jgit/treewalk/WorkingTreeOptions$$ExternalSyntheticLambda0;-><init>()V

    .line 27
    sput-object v0, Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;->KEY:Lorg/eclipse/jgit/lib/Config$SectionParser;

    return-void
.end method

.method private constructor <init>(Lorg/eclipse/jgit/lib/Config;)V
    .registers 6

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "filemode"

    const/4 v1, 0x1

    const-string v2, "core"

    .line 45
    invoke-virtual {p1, v2, v0, v1}, Lorg/eclipse/jgit/lib/Config;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;->fileMode:Z

    const-string v0, "autocrlf"

    .line 48
    sget-object v1, Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;->FALSE:Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;

    const/4 v3, 0x0

    .line 47
    invoke-virtual {p1, v2, v3, v0, v1}, Lorg/eclipse/jgit/lib/Config;->getEnum(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Enum;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;

    iput-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;->autoCRLF:Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;

    const-string v0, "eol"

    .line 50
    sget-object v1, Lorg/eclipse/jgit/lib/CoreConfig$EOL;->NATIVE:Lorg/eclipse/jgit/lib/CoreConfig$EOL;

    .line 49
    invoke-virtual {p1, v2, v3, v0, v1}, Lorg/eclipse/jgit/lib/Config;->getEnum(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Enum;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/lib/CoreConfig$EOL;

    iput-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;->eol:Lorg/eclipse/jgit/lib/CoreConfig$EOL;

    const-string v0, "checkstat"

    .line 52
    sget-object v1, Lorg/eclipse/jgit/lib/CoreConfig$CheckStat;->DEFAULT:Lorg/eclipse/jgit/lib/CoreConfig$CheckStat;

    .line 51
    invoke-virtual {p1, v2, v3, v0, v1}, Lorg/eclipse/jgit/lib/Config;->getEnum(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Enum;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/lib/CoreConfig$CheckStat;

    iput-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;->checkStat:Lorg/eclipse/jgit/lib/CoreConfig$CheckStat;

    const-string v0, "symlinks"

    .line 54
    sget-object v1, Lorg/eclipse/jgit/lib/CoreConfig$SymLinks;->TRUE:Lorg/eclipse/jgit/lib/CoreConfig$SymLinks;

    .line 53
    invoke-virtual {p1, v2, v3, v0, v1}, Lorg/eclipse/jgit/lib/Config;->getEnum(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Enum;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/lib/CoreConfig$SymLinks;

    iput-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;->symlinks:Lorg/eclipse/jgit/lib/CoreConfig$SymLinks;

    const-string v0, "hidedotfiles"

    .line 57
    sget-object v1, Lorg/eclipse/jgit/lib/CoreConfig$HideDotFiles;->DOTGITONLY:Lorg/eclipse/jgit/lib/CoreConfig$HideDotFiles;

    .line 55
    invoke-virtual {p1, v2, v3, v0, v1}, Lorg/eclipse/jgit/lib/Config;->getEnum(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Enum;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/lib/CoreConfig$HideDotFiles;

    iput-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;->hideDotFiles:Lorg/eclipse/jgit/lib/CoreConfig$HideDotFiles;

    const-string v0, "dirNoGitLinks"

    const/4 v1, 0x0

    .line 58
    invoke-virtual {p1, v2, v3, v0, v1}, Lorg/eclipse/jgit/lib/Config;->getBoolean(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;->dirNoGitLinks:Z

    return-void
.end method


# virtual methods
.method public getAutoCRLF()Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;
    .registers 2

    .line 80
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;->autoCRLF:Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;

    return-object v0
.end method

.method public getCheckStat()Lorg/eclipse/jgit/lib/CoreConfig$CheckStat;
    .registers 2

    .line 100
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;->checkStat:Lorg/eclipse/jgit/lib/CoreConfig$CheckStat;

    return-object v0
.end method

.method public getEOL()Lorg/eclipse/jgit/lib/CoreConfig$EOL;
    .registers 2

    .line 90
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;->eol:Lorg/eclipse/jgit/lib/CoreConfig$EOL;

    return-object v0
.end method

.method public getHideDotFiles()Lorg/eclipse/jgit/lib/CoreConfig$HideDotFiles;
    .registers 2

    .line 120
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;->hideDotFiles:Lorg/eclipse/jgit/lib/CoreConfig$HideDotFiles;

    return-object v0
.end method

.method public getSymLinks()Lorg/eclipse/jgit/lib/CoreConfig$SymLinks;
    .registers 2

    .line 110
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;->symlinks:Lorg/eclipse/jgit/lib/CoreConfig$SymLinks;

    return-object v0
.end method

.method public isDirNoGitLinks()Z
    .registers 2

    .line 130
    iget-boolean v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;->dirNoGitLinks:Z

    return v0
.end method

.method public isFileMode()Z
    .registers 2

    .line 71
    iget-boolean v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;->fileMode:Z

    return v0
.end method

###### Class org.eclipse.jgit.treewalk.WorkingTreeOptions$$ExternalSyntheticLambda0 (org.eclipse.jgit.treewalk.WorkingTreeOptions$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/treewalk/WorkingTreeOptions$$ExternalSyntheticLambda0;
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

    invoke-static {p1}, Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;->$r8$lambda$qZ18-d6SD3CDiJmf_hCE3in3izU(Lorg/eclipse/jgit/lib/Config;)Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;

    move-result-object p1

    return-object p1
.end method
