###### Class com.venter.hopweb.GitHouse (com.venter.hopweb.GitHouse)
.class public final Lcom/venter/hopweb/GitHouse;
.super Ljava/lang/Object;
.source "GitHouse.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/venter/hopweb/GitHouse$CreditModel;,
        Lcom/venter/hopweb/GitHouse$LinkGitHubButton;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000N\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0018\u00002\u00020\u0001:\u0002)*B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u0016\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u00082\u0006\u0010\u000e\u001a\u00020\u000fJ\u001e\u0010\u0010\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u00082\u0006\u0010\u0011\u001a\u00020\u000f2\u0006\u0010\u0012\u001a\u00020\u000fJ*\u0010\u0013\u001a\u00020\u000c2\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u00152\u0006\u0010\u0012\u001a\u00020\u000f2\u0008\u0010\u0016\u001a\u0004\u0018\u00010\u000f2\u0006\u0010\r\u001a\u00020\u0008J\u0010\u0010\u0017\u001a\u0004\u0018\u00010\u000f2\u0006\u0010\r\u001a\u00020\u0008J\u000e\u0010\u0018\u001a\u00020\u000f2\u0006\u0010\r\u001a\u00020\u0008J\u000e\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\r\u001a\u00020\u0008J\u000e\u0010\u001b\u001a\u00020\u001c2\u0006\u0010\r\u001a\u00020\u0008J\u0012\u0010\u001d\u001a\u0004\u0018\u00010\u001e2\u0006\u0010\r\u001a\u00020\u0008H\u0002J&\u0010\u001f\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u00082\u0006\u0010\u0014\u001a\u00020\u00152\u0006\u0010 \u001a\u00020\u000f2\u0006\u0010\u0016\u001a\u00020\u000fJ.\u0010!\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u00082\u0006\u0010\u0014\u001a\u00020\u00152\u0006\u0010 \u001a\u00020\u000f2\u0006\u0010\u0016\u001a\u00020\u000f2\u0006\u0010\"\u001a\u00020\u001cJ\u0008\u0010#\u001a\u0004\u0018\u00010\u0015J\u000e\u0010$\u001a\u00020\u000c2\u0006\u0010\u0014\u001a\u00020\u0015J\u0006\u0010%\u001a\u00020\u000cJ\u000e\u0010&\u001a\u00020\u000c2\u0006\u0010\'\u001a\u00020(R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006R\u0011\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\n\u00a8\u0006+"
    }
    d2 = {
        "Lcom/venter/hopweb/GitHouse;",
        "",
        "context",
        "Landroid/content/Context;",
        "(Landroid/content/Context;)V",
        "getContext",
        "()Landroid/content/Context;",
        "creditConfig",
        "Ljava/io/File;",
        "getCreditConfig",
        "()Ljava/io/File;",
        "addAllAndCommit",
        "",
        "localFolder",
        "message",
        "",
        "addRemote",
        "name",
        "uri",
        "clone",
        "creditModel",
        "Lcom/venter/hopweb/GitHouse$CreditModel;",
        "branch",
        "getBranchFirst",
        "getRemoteNameFirst",
        "getRemoteSize",
        "",
        "initRepo",
        "",
        "openRepo",
        "Lorg/eclipse/jgit/api/Git;",
        "pull",
        "remote",
        "push",
        "isForcing",
        "readCredentialsProvider",
        "saveCredentialsProvider",
        "showAndroidLowVersionDialog",
        "showLinkToGitHubDialog",
        "runAfterOK",
        "Ljava/lang/Runnable;",
        "CreditModel",
        "LinkGitHubButton",
        "app_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x8,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private final context:Landroid/content/Context;

.field private final creditConfig:Ljava/io/File;


# direct methods
.method public static synthetic $r8$lambda$8rs2RCQR-9rcgtmmMLaGiumbHgg(Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/GitHouse;Ljava/lang/Runnable;Landroid/content/DialogInterface;I)V
    .registers 5

    invoke-static {p0, p1, p2, p3, p4}, Lcom/venter/hopweb/GitHouse;->showLinkToGitHubDialog$lambda$0(Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/GitHouse;Ljava/lang/Runnable;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$_qgI9Jw5XJZItQhTip1V-KSAPuM(Lcom/venter/hopweb/GitHouse;Landroid/view/View;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/venter/hopweb/GitHouse;->showLinkToGitHubDialog$lambda$1(Lcom/venter/hopweb/GitHouse;Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/GitHouse;->context:Landroid/content/Context;

    .line 35
    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p1

    const-string v1, "git_credit.json"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/venter/hopweb/GitHouse;->creditConfig:Ljava/io/File;

    return-void
.end method

.method private final openRepo(Ljava/io/File;)Lorg/eclipse/jgit/api/Git;
    .registers 5

    .line 187
    :try_start_0
    new-instance v0, Lorg/eclipse/jgit/storage/file/FileRepositoryBuilder;

    invoke-direct {v0}, Lorg/eclipse/jgit/storage/file/FileRepositoryBuilder;-><init>()V

    .line 188
    new-instance v1, Ljava/io/File;

    const-string v2, ".git"

    invoke-direct {v1, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/storage/file/FileRepositoryBuilder;->setGitDir(Ljava/io/File;)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/storage/file/FileRepositoryBuilder;

    .line 189
    invoke-virtual {p1}, Lorg/eclipse/jgit/storage/file/FileRepositoryBuilder;->build()Lorg/eclipse/jgit/lib/Repository;

    move-result-object p1

    .line 190
    new-instance v0, Lorg/eclipse/jgit/api/Git;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/api/Git;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_1b
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_1b} :catch_1c

    goto :goto_1d

    :catch_1c
    const/4 v0, 0x0

    :goto_1d
    return-object v0
.end method

.method private static final showLinkToGitHubDialog$lambda$0(Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/GitHouse;Ljava/lang/Runnable;Landroid/content/DialogInterface;I)V
    .registers 5

    const-string p3, "$textLayout"

    invoke-static {p0, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p3, "this$0"

    invoke-static {p1, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p3, "$runAfterOK"

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p3, "$"

    .line 205
    invoke-virtual {p0, p3}, Lcom/venter/hopweb/w/base/TextLayout;->getText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    if-nez p3, :cond_20

    .line 207
    iget-object p0, p1, Lcom/venter/hopweb/GitHouse;->context:Landroid/content/Context;

    const p1, 0x7f100067

    invoke-static {p0, p1}, Lcom/venter/hopweb/u/Utils;->toast(Landroid/content/Context;I)V

    return-void

    .line 211
    :cond_20
    new-instance p3, Lcom/venter/hopweb/GitHouse$showLinkToGitHubDialog$1$creditModel$1;

    invoke-direct {p3, p0}, Lcom/venter/hopweb/GitHouse$showLinkToGitHubDialog$1$creditModel$1;-><init>(Lcom/venter/hopweb/w/base/TextLayout;)V

    .line 216
    check-cast p3, Lcom/venter/hopweb/GitHouse$CreditModel;

    invoke-virtual {p1, p3}, Lcom/venter/hopweb/GitHouse;->saveCredentialsProvider(Lcom/venter/hopweb/GitHouse$CreditModel;)V

    .line 218
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method private static final showLinkToGitHubDialog$lambda$1(Lcom/venter/hopweb/GitHouse;Landroid/view/View;)V
    .registers 2

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 223
    sget-object p1, Lcom/venter/hopweb/u/Vers;->i:Lcom/venter/hopweb/u/Vers;

    iget-object p1, p1, Lcom/venter/hopweb/u/Vers;->linkGitHubUrl:Ljava/lang/String;

    iget-object p0, p0, Lcom/venter/hopweb/GitHouse;->context:Landroid/content/Context;

    invoke-static {p1, p0}, Lcom/venter/hopweb/u/Utils;->openUrl(Ljava/lang/String;Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public final addAllAndCommit(Ljava/io/File;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "localFolder"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "message"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 105
    invoke-direct {p0, p1}, Lcom/venter/hopweb/GitHouse;->openRepo(Ljava/io/File;)Lorg/eclipse/jgit/api/Git;

    move-result-object p1

    .line 106
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p1}, Lorg/eclipse/jgit/api/Git;->add()Lorg/eclipse/jgit/api/AddCommand;

    move-result-object v0

    const-string v1, "."

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/api/AddCommand;->addFilepattern(Ljava/lang/String;)Lorg/eclipse/jgit/api/AddCommand;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/api/AddCommand;->call()Lorg/eclipse/jgit/dircache/DirCache;

    .line 107
    invoke-virtual {p1}, Lorg/eclipse/jgit/api/Git;->add()Lorg/eclipse/jgit/api/AddCommand;

    move-result-object v0

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/api/AddCommand;->setUpdate(Z)Lorg/eclipse/jgit/api/AddCommand;

    move-result-object v0

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/api/AddCommand;->addFilepattern(Ljava/lang/String;)Lorg/eclipse/jgit/api/AddCommand;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/api/AddCommand;->call()Lorg/eclipse/jgit/dircache/DirCache;

    .line 108
    invoke-virtual {p1}, Lorg/eclipse/jgit/api/Git;->commit()Lorg/eclipse/jgit/api/CommitCommand;

    move-result-object p1

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/api/CommitCommand;->setMessage(Ljava/lang/String;)Lorg/eclipse/jgit/api/CommitCommand;

    move-result-object p1

    invoke-virtual {p1}, Lorg/eclipse/jgit/api/CommitCommand;->call()Lorg/eclipse/jgit/revwalk/RevCommit;

    return-void
.end method

.method public final addRemote(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "localFolder"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "name"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "uri"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 99
    invoke-direct {p0, p1}, Lcom/venter/hopweb/GitHouse;->openRepo(Ljava/io/File;)Lorg/eclipse/jgit/api/Git;

    move-result-object p1

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p1}, Lorg/eclipse/jgit/api/Git;->remoteAdd()Lorg/eclipse/jgit/api/RemoteAddCommand;

    move-result-object p1

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/api/RemoteAddCommand;->setName(Ljava/lang/String;)Lorg/eclipse/jgit/api/RemoteAddCommand;

    move-result-object p1

    new-instance p2, Lorg/eclipse/jgit/transport/URIish;

    invoke-direct {p2, p3}, Lorg/eclipse/jgit/transport/URIish;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/api/RemoteAddCommand;->setUri(Lorg/eclipse/jgit/transport/URIish;)Lorg/eclipse/jgit/api/RemoteAddCommand;

    move-result-object p1

    invoke-virtual {p1}, Lorg/eclipse/jgit/api/RemoteAddCommand;->call()Lorg/eclipse/jgit/transport/RemoteConfig;

    return-void
.end method

.method public final clone(Lcom/venter/hopweb/GitHouse$CreditModel;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "uri"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "localFolder"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 66
    invoke-static {}, Lorg/eclipse/jgit/api/Git;->cloneRepository()Lorg/eclipse/jgit/api/CloneCommand;

    move-result-object v0

    .line 67
    invoke-virtual {v0, p2}, Lorg/eclipse/jgit/api/CloneCommand;->setURI(Ljava/lang/String;)Lorg/eclipse/jgit/api/CloneCommand;

    move-result-object p2

    .line 68
    invoke-virtual {p2, p4}, Lorg/eclipse/jgit/api/CloneCommand;->setDirectory(Ljava/io/File;)Lorg/eclipse/jgit/api/CloneCommand;

    move-result-object p2

    if-eqz p1, :cond_2a

    .line 71
    new-instance p4, Lorg/eclipse/jgit/transport/UsernamePasswordCredentialsProvider;

    invoke-virtual {p1}, Lcom/venter/hopweb/GitHouse$CreditModel;->getUsername()Ljava/lang/String;

    move-result-object v0

    .line 72
    invoke-virtual {p1}, Lcom/venter/hopweb/GitHouse$CreditModel;->getPassword()Ljava/lang/String;

    move-result-object p1

    .line 71
    invoke-direct {p4, v0, p1}, Lorg/eclipse/jgit/transport/UsernamePasswordCredentialsProvider;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    check-cast p4, Lorg/eclipse/jgit/transport/CredentialsProvider;

    invoke-virtual {p2, p4}, Lorg/eclipse/jgit/api/CloneCommand;->setCredentialsProvider(Lorg/eclipse/jgit/transport/CredentialsProvider;)Lorg/eclipse/jgit/api/GitCommand;

    :cond_2a
    if-eqz p3, :cond_2f

    .line 76
    invoke-virtual {p2, p3}, Lorg/eclipse/jgit/api/CloneCommand;->setBranch(Ljava/lang/String;)Lorg/eclipse/jgit/api/CloneCommand;

    .line 78
    :cond_2f
    invoke-virtual {p2}, Lorg/eclipse/jgit/api/CloneCommand;->call()Lorg/eclipse/jgit/api/Git;

    move-result-object p1

    .line 79
    invoke-virtual {p1}, Lorg/eclipse/jgit/api/Git;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object p2

    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/Repository;->close()V

    .line 80
    invoke-virtual {p1}, Lorg/eclipse/jgit/api/Git;->close()V

    return-void
.end method

.method public final getBranchFirst(Ljava/io/File;)Ljava/lang/String;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "localFolder"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 114
    invoke-direct {p0, p1}, Lcom/venter/hopweb/GitHouse;->openRepo(Ljava/io/File;)Lorg/eclipse/jgit/api/Git;

    move-result-object p1

    .line 115
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p1}, Lorg/eclipse/jgit/api/Git;->branchList()Lorg/eclipse/jgit/api/ListBranchCommand;

    move-result-object p1

    invoke-virtual {p1}, Lorg/eclipse/jgit/api/ListBranchCommand;->call()Ljava/util/List;

    move-result-object p1

    .line 116
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_1c

    const/4 p1, 0x0

    return-object p1

    :cond_1c
    const/4 v0, 0x0

    .line 117
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/lib/Ref;

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p1

    const-string v0, "list[0].name"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v1, p1

    check-cast v1, Ljava/lang/CharSequence;

    const-string p1, "/"

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x6

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object p1

    const/4 v0, 0x2

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public final getContext()Landroid/content/Context;
    .registers 2

    .line 29
    iget-object v0, p0, Lcom/venter/hopweb/GitHouse;->context:Landroid/content/Context;

    return-object v0
.end method

.method public final getCreditConfig()Ljava/io/File;
    .registers 2

    .line 35
    iget-object v0, p0, Lcom/venter/hopweb/GitHouse;->creditConfig:Ljava/io/File;

    return-object v0
.end method

.method public final getRemoteNameFirst(Ljava/io/File;)Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "localFolder"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 92
    invoke-direct {p0, p1}, Lcom/venter/hopweb/GitHouse;->openRepo(Ljava/io/File;)Lorg/eclipse/jgit/api/Git;

    move-result-object p1

    .line 93
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p1}, Lorg/eclipse/jgit/api/Git;->remoteList()Lorg/eclipse/jgit/api/RemoteListCommand;

    move-result-object p1

    invoke-virtual {p1}, Lorg/eclipse/jgit/api/RemoteListCommand;->call()Ljava/util/List;

    move-result-object p1

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/transport/RemoteConfig;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/RemoteConfig;->getName()Ljava/lang/String;

    move-result-object p1

    const-string v0, "git!!.remoteList().call()[0].name"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method public final getRemoteSize(Ljava/io/File;)I
    .registers 3

    const-string v0, "localFolder"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 85
    invoke-direct {p0, p1}, Lcom/venter/hopweb/GitHouse;->openRepo(Ljava/io/File;)Lorg/eclipse/jgit/api/Git;

    move-result-object p1

    if-nez p1, :cond_d

    const/4 p1, 0x0

    return p1

    .line 86
    :cond_d
    invoke-virtual {p1}, Lorg/eclipse/jgit/api/Git;->remoteList()Lorg/eclipse/jgit/api/RemoteListCommand;

    move-result-object p1

    invoke-virtual {p1}, Lorg/eclipse/jgit/api/RemoteListCommand;->call()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    return p1
.end method

.method public final initRepo(Ljava/io/File;)Z
    .registers 3

    const-string v0, "localFolder"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 175
    :try_start_5
    invoke-static {}, Lorg/eclipse/jgit/api/Git;->init()Lorg/eclipse/jgit/api/InitCommand;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/api/InitCommand;->setDirectory(Ljava/io/File;)Lorg/eclipse/jgit/api/InitCommand;

    move-result-object p1

    invoke-virtual {p1}, Lorg/eclipse/jgit/api/InitCommand;->call()Lorg/eclipse/jgit/api/Git;
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_10} :catch_12

    const/4 p1, 0x1

    goto :goto_13

    :catch_12
    const/4 p1, 0x0

    :goto_13
    return p1
.end method

.method public final pull(Ljava/io/File;Lcom/venter/hopweb/GitHouse$CreditModel;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "localFolder"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "creditModel"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "remote"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "branch"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 164
    invoke-direct {p0, p1}, Lcom/venter/hopweb/GitHouse;->openRepo(Ljava/io/File;)Lorg/eclipse/jgit/api/Git;

    move-result-object p1

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p1}, Lorg/eclipse/jgit/api/Git;->pull()Lorg/eclipse/jgit/api/PullCommand;

    move-result-object p1

    .line 165
    invoke-virtual {p1, p3}, Lorg/eclipse/jgit/api/PullCommand;->setRemote(Ljava/lang/String;)Lorg/eclipse/jgit/api/PullCommand;

    move-result-object p1

    .line 166
    invoke-virtual {p1, p4}, Lorg/eclipse/jgit/api/PullCommand;->setRemoteBranchName(Ljava/lang/String;)Lorg/eclipse/jgit/api/PullCommand;

    move-result-object p1

    .line 167
    new-instance p3, Lorg/eclipse/jgit/transport/UsernamePasswordCredentialsProvider;

    invoke-virtual {p2}, Lcom/venter/hopweb/GitHouse$CreditModel;->getUsername()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p2}, Lcom/venter/hopweb/GitHouse$CreditModel;->getPassword()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p3, p4, p2}, Lorg/eclipse/jgit/transport/UsernamePasswordCredentialsProvider;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    check-cast p3, Lorg/eclipse/jgit/transport/CredentialsProvider;

    invoke-virtual {p1, p3}, Lorg/eclipse/jgit/api/PullCommand;->setCredentialsProvider(Lorg/eclipse/jgit/transport/CredentialsProvider;)Lorg/eclipse/jgit/api/GitCommand;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/api/PullCommand;

    .line 168
    invoke-virtual {p1}, Lorg/eclipse/jgit/api/PullCommand;->call()Lorg/eclipse/jgit/api/PullResult;

    return-void
.end method

.method public final push(Ljava/io/File;Lcom/venter/hopweb/GitHouse$CreditModel;Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v0, p3

    move-object/from16 v1, p4

    const-string v2, "localFolder"

    move-object/from16 v3, p1

    invoke-static {v3, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "creditModel"

    move-object/from16 v4, p2

    invoke-static {v4, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "remote"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "branch"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 132
    invoke-direct/range {p0 .. p1}, Lcom/venter/hopweb/GitHouse;->openRepo(Ljava/io/File;)Lorg/eclipse/jgit/api/Git;

    move-result-object v2

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 136
    invoke-virtual {v2}, Lorg/eclipse/jgit/api/Git;->branchList()Lorg/eclipse/jgit/api/ListBranchCommand;

    move-result-object v3

    invoke-virtual {v3}, Lorg/eclipse/jgit/api/ListBranchCommand;->call()Ljava/util/List;

    move-result-object v3

    const-string v5, "git.branchList().call()"

    invoke-static {v3, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 137
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_34
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz v5, :cond_68

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/eclipse/jgit/lib/Ref;

    .line 139
    invoke-interface {v5}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v8, "ref.name"

    invoke-static {v5, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v9, v5

    check-cast v9, Ljava/lang/CharSequence;

    const-string v5, "/"

    filled-new-array {v5}, [Ljava/lang/String;

    move-result-object v10

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x6

    const/4 v14, 0x0

    invoke-static/range {v9 .. v14}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v5

    invoke-static {v5}, Lkotlin/collections/CollectionsKt;->last(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_34

    move v3, v6

    goto :goto_69

    :cond_68
    move v3, v7

    :goto_69
    if-nez v3, :cond_76

    .line 148
    invoke-virtual {v2}, Lorg/eclipse/jgit/api/Git;->branchCreate()Lorg/eclipse/jgit/api/CreateBranchCommand;

    move-result-object v3

    .line 149
    invoke-virtual {v3, v1}, Lorg/eclipse/jgit/api/CreateBranchCommand;->setName(Ljava/lang/String;)Lorg/eclipse/jgit/api/CreateBranchCommand;

    move-result-object v3

    .line 150
    invoke-virtual {v3}, Lorg/eclipse/jgit/api/CreateBranchCommand;->call()Lorg/eclipse/jgit/lib/Ref;

    .line 153
    :cond_76
    invoke-virtual {v2}, Lorg/eclipse/jgit/api/Git;->push()Lorg/eclipse/jgit/api/PushCommand;

    move-result-object v2

    .line 154
    invoke-virtual {v2, v0}, Lorg/eclipse/jgit/api/PushCommand;->setRemote(Ljava/lang/String;)Lorg/eclipse/jgit/api/PushCommand;

    move-result-object v0

    move/from16 v2, p5

    .line 155
    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/api/PushCommand;->setForce(Z)Lorg/eclipse/jgit/api/PushCommand;

    move-result-object v0

    new-array v2, v6, [Lorg/eclipse/jgit/transport/RefSpec;

    .line 156
    new-instance v3, Lorg/eclipse/jgit/transport/RefSpec;

    invoke-direct {v3, v1}, Lorg/eclipse/jgit/transport/RefSpec;-><init>(Ljava/lang/String;)V

    aput-object v3, v2, v7

    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/api/PushCommand;->setRefSpecs([Lorg/eclipse/jgit/transport/RefSpec;)Lorg/eclipse/jgit/api/PushCommand;

    move-result-object v0

    .line 157
    new-instance v1, Lorg/eclipse/jgit/transport/UsernamePasswordCredentialsProvider;

    invoke-virtual/range {p2 .. p2}, Lcom/venter/hopweb/GitHouse$CreditModel;->getUsername()Ljava/lang/String;

    move-result-object v2

    invoke-virtual/range {p2 .. p2}, Lcom/venter/hopweb/GitHouse$CreditModel;->getPassword()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lorg/eclipse/jgit/transport/UsernamePasswordCredentialsProvider;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    check-cast v1, Lorg/eclipse/jgit/transport/CredentialsProvider;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/api/PushCommand;->setCredentialsProvider(Lorg/eclipse/jgit/transport/CredentialsProvider;)Lorg/eclipse/jgit/api/GitCommand;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/api/PushCommand;

    .line 158
    invoke-virtual {v0}, Lorg/eclipse/jgit/api/PushCommand;->call()Ljava/lang/Iterable;

    return-void
.end method

.method public final readCredentialsProvider()Lcom/venter/hopweb/GitHouse$CreditModel;
    .registers 3

    .line 49
    :try_start_0
    iget-object v0, p0, Lcom/venter/hopweb/GitHouse;->creditConfig:Ljava/io/File;

    invoke-static {v0}, Lcom/venter/hopweb/u/Utils;->read(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/google/gson/JsonParser;->parseString(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v0

    .line 50
    new-instance v1, Lcom/venter/hopweb/GitHouse$readCredentialsProvider$creditModel$1;

    invoke-direct {v1, v0}, Lcom/venter/hopweb/GitHouse$readCredentialsProvider$creditModel$1;-><init>(Lcom/google/gson/JsonObject;)V

    .line 55
    check-cast v1, Lcom/venter/hopweb/GitHouse$CreditModel;
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_15} :catch_16

    goto :goto_17

    :catch_16
    const/4 v1, 0x0

    :goto_17
    return-object v1
.end method

.method public final saveCredentialsProvider(Lcom/venter/hopweb/GitHouse$CreditModel;)V
    .registers 5

    const-string v0, "creditModel"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 39
    iget-object v0, p0, Lcom/venter/hopweb/GitHouse;->creditConfig:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->createNewFile()Z

    .line 40
    new-instance v0, Lcom/google/gson/JsonObject;

    invoke-direct {v0}, Lcom/google/gson/JsonObject;-><init>()V

    const-string v1, "username"

    .line 41
    invoke-virtual {p1}, Lcom/venter/hopweb/GitHouse$CreditModel;->getUsername()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "password"

    .line 42
    invoke-virtual {p1}, Lcom/venter/hopweb/GitHouse$CreditModel;->getPassword()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 43
    invoke-virtual {v0}, Lcom/google/gson/JsonObject;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/venter/hopweb/GitHouse;->creditConfig:Ljava/io/File;

    invoke-static {p1, v0}, Lcom/venter/hopweb/u/Utils;->write(Ljava/lang/String;Ljava/io/File;)V

    return-void
.end method

.method public final showAndroidLowVersionDialog()V
    .registers 5

    .line 122
    new-instance v0, Lcom/venter/hopweb/w/Dl;

    iget-object v1, p0, Lcom/venter/hopweb/GitHouse;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;)V

    .line 123
    iget-object v1, v0, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    const v2, 0x7f100075

    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    const v2, 0x7f100129

    .line 124
    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    const v2, 0x7f10012e

    const/4 v3, 0x0

    .line 125
    invoke-virtual {v1, v2, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 126
    invoke-virtual {v0}, Lcom/venter/hopweb/w/Dl;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method public final showLinkToGitHubDialog(Ljava/lang/Runnable;)V
    .registers 7

    const-string v0, "runAfterOK"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 198
    new-instance v0, Lcom/venter/hopweb/w/base/TextLayout;

    iget-object v1, p0, Lcom/venter/hopweb/GitHouse;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/venter/hopweb/w/base/TextLayout;-><init>(Landroid/content/Context;)V

    const v1, 0x7f10012a

    const/4 v2, -0x1

    const/4 v3, 0x0

    .line 199
    invoke-virtual {v0, v2, v3, v1, v3}, Lcom/venter/hopweb/w/base/TextLayout;->build(ILjava/lang/String;ILjava/lang/Object;)V

    .line 201
    new-instance v1, Lcom/venter/hopweb/w/Dl;

    iget-object v2, p0, Lcom/venter/hopweb/GitHouse;->context:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;)V

    .line 202
    iget-object v2, v1, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    const v4, 0x7f100171

    invoke-virtual {v2, v4}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v2

    .line 203
    move-object v4, v0

    check-cast v4, Landroid/view/View;

    invoke-virtual {v2, v4}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v2

    .line 204
    new-instance v4, Lcom/venter/hopweb/GitHouse$$ExternalSyntheticLambda0;

    invoke-direct {v4, v0, p0, p1}, Lcom/venter/hopweb/GitHouse$$ExternalSyntheticLambda0;-><init>(Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/GitHouse;Ljava/lang/Runnable;)V

    const p1, 0x104000a

    invoke-virtual {v2, p1, v4}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    const v0, 0x7f100133

    .line 220
    invoke-virtual {p1, v0, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setNeutralButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 221
    invoke-virtual {v1}, Lcom/venter/hopweb/w/Dl;->show()Landroidx/appcompat/app/AlertDialog;

    move-result-object p1

    const/4 v0, -0x3

    .line 222
    invoke-virtual {p1, v0}, Landroidx/appcompat/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p1

    new-instance v0, Lcom/venter/hopweb/GitHouse$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/venter/hopweb/GitHouse$$ExternalSyntheticLambda1;-><init>(Lcom/venter/hopweb/GitHouse;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

###### Class com.venter.hopweb.GitHouse.CreditModel (com.venter.hopweb.GitHouse$CreditModel)
.class public abstract Lcom/venter/hopweb/GitHouse$CreditModel;
.super Ljava/lang/Object;
.source "GitHouse.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/venter/hopweb/GitHouse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "CreditModel"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0008\u0008&\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002R\u0018\u0010\u0003\u001a\u00020\u0004X\u00a6\u000e\u00a2\u0006\u000c\u001a\u0004\u0008\u0005\u0010\u0006\"\u0004\u0008\u0007\u0010\u0008R\u0018\u0010\t\u001a\u00020\u0004X\u00a6\u000e\u00a2\u0006\u000c\u001a\u0004\u0008\n\u0010\u0006\"\u0004\u0008\u000b\u0010\u0008\u00a8\u0006\u000c"
    }
    d2 = {
        "Lcom/venter/hopweb/GitHouse$CreditModel;",
        "",
        "()V",
        "password",
        "",
        "getPassword",
        "()Ljava/lang/String;",
        "setPassword",
        "(Ljava/lang/String;)V",
        "username",
        "getUsername",
        "setUsername",
        "app_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x8,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract getPassword()Ljava/lang/String;
.end method

.method public abstract getUsername()Ljava/lang/String;
.end method

.method public abstract setPassword(Ljava/lang/String;)V
.end method

.method public abstract setUsername(Ljava/lang/String;)V
.end method

###### Class com.venter.hopweb.GitHouse.LinkGitHubButton (com.venter.hopweb.GitHouse$LinkGitHubButton)
.class public final Lcom/venter/hopweb/GitHouse$LinkGitHubButton;
.super Lcom/google/android/material/card/MaterialCardView;
.source "GitHouse.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/venter/hopweb/GitHouse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "LinkGitHubButton"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004\u00a8\u0006\u0005"
    }
    d2 = {
        "Lcom/venter/hopweb/GitHouse$LinkGitHubButton;",
        "Lcom/google/android/material/card/MaterialCardView;",
        "context",
        "Landroid/content/Context;",
        "(Landroid/content/Context;)V",
        "app_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x8,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 8

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 227
    invoke-direct {p0, p1}, Lcom/google/android/material/card/MaterialCardView;-><init>(Landroid/content/Context;)V

    const/high16 v0, 0x41a00000    # 20.0f

    .line 230
    invoke-static {p1, v0}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0, v1}, Lcom/venter/hopweb/GitHouse$LinkGitHubButton;->setRadius(F)V

    .line 231
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v1, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {p0, v1}, Lcom/venter/hopweb/GitHouse$LinkGitHubButton;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v1, 0x1

    .line 233
    invoke-virtual {p0, v1}, Lcom/venter/hopweb/GitHouse$LinkGitHubButton;->setClickable(Z)V

    .line 234
    invoke-virtual {p0, v1}, Lcom/venter/hopweb/GitHouse$LinkGitHubButton;->setFocusable(Z)V

    const/4 v1, 0x0

    .line 235
    invoke-virtual {p0, v1}, Lcom/venter/hopweb/GitHouse$LinkGitHubButton;->setCardElevation(F)V

    const v1, 0x7f05001f

    .line 236
    invoke-static {p1, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/venter/hopweb/GitHouse$LinkGitHubButton;->setCardBackgroundColor(I)V

    const/high16 v1, 0x41200000    # 10.0f

    .line 238
    invoke-static {p1, v1}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x40a00000    # 5.0f

    invoke-static {p1, v3}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v4

    .line 239
    invoke-static {p1, v1}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p1, v3}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v5

    .line 237
    invoke-virtual {p0, v2, v4, v1, v5}, Lcom/venter/hopweb/GitHouse$LinkGitHubButton;->setContentPadding(IIII)V

    .line 242
    new-instance v1, Landroid/widget/ImageView;

    invoke-direct {v1, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 244
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 245
    invoke-static {p1, v0}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v4

    .line 246
    invoke-static {p1, v0}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v0

    .line 244
    invoke-direct {v2, v4, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v2, Landroid/view/ViewGroup$LayoutParams;

    .line 243
    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 249
    move-object v0, v1

    check-cast v0, Landroid/view/View;

    invoke-static {p1, v3}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v2

    const/4 v3, 0x0

    invoke-static {v0, v3, v3, v2, v3}, Lcom/venter/hopweb/u/Utils;->setMargin(Landroid/view/View;IIII)V

    const v2, 0x7f0700b9

    .line 251
    invoke-static {p1, v2}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 252
    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    const v4, 0x7f0502d9

    .line 253
    invoke-static {p1, v4}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 254
    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 256
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/high16 v2, 0x41500000    # 13.0f

    .line 257
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 258
    invoke-static {p1, v4}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const v2, 0x7f100171

    .line 259
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    .line 261
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 262
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 p1, 0x11

    .line 263
    invoke-virtual {v2, p1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 265
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 266
    check-cast v1, Landroid/view/View;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 268
    check-cast v2, Landroid/view/View;

    invoke-virtual {p0, v2}, Lcom/venter/hopweb/GitHouse$LinkGitHubButton;->addView(Landroid/view/View;)V

    return-void
.end method

###### Class com.venter.hopweb.GitHouse$$ExternalSyntheticLambda0 (com.venter.hopweb.GitHouse$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/venter/hopweb/GitHouse$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/w/base/TextLayout;

.field public final synthetic f$1:Lcom/venter/hopweb/GitHouse;

.field public final synthetic f$2:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/GitHouse;Ljava/lang/Runnable;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/GitHouse$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/w/base/TextLayout;

    iput-object p2, p0, Lcom/venter/hopweb/GitHouse$$ExternalSyntheticLambda0;->f$1:Lcom/venter/hopweb/GitHouse;

    iput-object p3, p0, Lcom/venter/hopweb/GitHouse$$ExternalSyntheticLambda0;->f$2:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    iget-object v0, p0, Lcom/venter/hopweb/GitHouse$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/w/base/TextLayout;

    iget-object v1, p0, Lcom/venter/hopweb/GitHouse$$ExternalSyntheticLambda0;->f$1:Lcom/venter/hopweb/GitHouse;

    iget-object v2, p0, Lcom/venter/hopweb/GitHouse$$ExternalSyntheticLambda0;->f$2:Ljava/lang/Runnable;

    invoke-static {v0, v1, v2, p1, p2}, Lcom/venter/hopweb/GitHouse;->$r8$lambda$8rs2RCQR-9rcgtmmMLaGiumbHgg(Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/GitHouse;Ljava/lang/Runnable;Landroid/content/DialogInterface;I)V

    return-void
.end method

###### Class com.venter.hopweb.GitHouse$$ExternalSyntheticLambda1 (com.venter.hopweb.GitHouse$$ExternalSyntheticLambda1)
.class public final synthetic Lcom/venter/hopweb/GitHouse$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/GitHouse;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/GitHouse;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/GitHouse$$ExternalSyntheticLambda1;->f$0:Lcom/venter/hopweb/GitHouse;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/GitHouse$$ExternalSyntheticLambda1;->f$0:Lcom/venter/hopweb/GitHouse;

    invoke-static {v0, p1}, Lcom/venter/hopweb/GitHouse;->$r8$lambda$_qgI9Jw5XJZItQhTip1V-KSAPuM(Lcom/venter/hopweb/GitHouse;Landroid/view/View;)V

    return-void
.end method

###### Class com.venter.hopweb.GitHouse$readCredentialsProvider$creditModel$1 (com.venter.hopweb.GitHouse$readCredentialsProvider$creditModel$1)
.class public final Lcom/venter/hopweb/GitHouse$readCredentialsProvider$creditModel$1;
.super Lcom/venter/hopweb/GitHouse$CreditModel;
.source "GitHouse.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/GitHouse;->readCredentialsProvider()Lcom/venter/hopweb/GitHouse$CreditModel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0013\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\t*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001R\"\u0010\u0002\u001a\n \u0004*\u0004\u0018\u00010\u00030\u0003X\u0096\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\"\u0004\u0008\u0007\u0010\u0008R\"\u0010\t\u001a\n \u0004*\u0004\u0018\u00010\u00030\u0003X\u0096\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\n\u0010\u0006\"\u0004\u0008\u000b\u0010\u0008\u00a8\u0006\u000c"
    }
    d2 = {
        "com/venter/hopweb/GitHouse$readCredentialsProvider$creditModel$1",
        "Lcom/venter/hopweb/GitHouse$CreditModel;",
        "password",
        "",
        "kotlin.jvm.PlatformType",
        "getPassword",
        "()Ljava/lang/String;",
        "setPassword",
        "(Ljava/lang/String;)V",
        "username",
        "getUsername",
        "setUsername",
        "app_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x8,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private password:Ljava/lang/String;

.field private username:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/google/gson/JsonObject;)V
    .registers 3

    .line 50
    invoke-direct {p0}, Lcom/venter/hopweb/GitHouse$CreditModel;-><init>()V

    const-string v0, "username"

    .line 52
    invoke-virtual {p1, v0}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/venter/hopweb/GitHouse$readCredentialsProvider$creditModel$1;->username:Ljava/lang/String;

    const-string v0, "password"

    .line 53
    invoke-virtual {p1, v0}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object p1

    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/venter/hopweb/GitHouse$readCredentialsProvider$creditModel$1;->password:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getPassword()Ljava/lang/String;
    .registers 2

    .line 53
    iget-object v0, p0, Lcom/venter/hopweb/GitHouse$readCredentialsProvider$creditModel$1;->password:Ljava/lang/String;

    return-object v0
.end method

.method public getUsername()Ljava/lang/String;
    .registers 2

    .line 52
    iget-object v0, p0, Lcom/venter/hopweb/GitHouse$readCredentialsProvider$creditModel$1;->username:Ljava/lang/String;

    return-object v0
.end method

.method public setPassword(Ljava/lang/String;)V
    .registers 2

    .line 53
    iput-object p1, p0, Lcom/venter/hopweb/GitHouse$readCredentialsProvider$creditModel$1;->password:Ljava/lang/String;

    return-void
.end method

.method public setUsername(Ljava/lang/String;)V
    .registers 2

    .line 52
    iput-object p1, p0, Lcom/venter/hopweb/GitHouse$readCredentialsProvider$creditModel$1;->username:Ljava/lang/String;

    return-void
.end method

###### Class com.venter.hopweb.GitHouse$showLinkToGitHubDialog$1$creditModel$1 (com.venter.hopweb.GitHouse$showLinkToGitHubDialog$1$creditModel$1)
.class public final Lcom/venter/hopweb/GitHouse$showLinkToGitHubDialog$1$creditModel$1;
.super Lcom/venter/hopweb/GitHouse$CreditModel;
.source "GitHouse.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/GitHouse;->showLinkToGitHubDialog(Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0013\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\t*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001R\"\u0010\u0002\u001a\n \u0004*\u0004\u0018\u00010\u00030\u0003X\u0096\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\"\u0004\u0008\u0007\u0010\u0008R\u001a\u0010\t\u001a\u00020\u0003X\u0096\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\n\u0010\u0006\"\u0004\u0008\u000b\u0010\u0008\u00a8\u0006\u000c"
    }
    d2 = {
        "com/venter/hopweb/GitHouse$showLinkToGitHubDialog$1$creditModel$1",
        "Lcom/venter/hopweb/GitHouse$CreditModel;",
        "password",
        "",
        "kotlin.jvm.PlatformType",
        "getPassword",
        "()Ljava/lang/String;",
        "setPassword",
        "(Ljava/lang/String;)V",
        "username",
        "getUsername",
        "setUsername",
        "app_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x8,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private password:Ljava/lang/String;

.field private username:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/venter/hopweb/w/base/TextLayout;)V
    .registers 3

    .line 211
    invoke-direct {p0}, Lcom/venter/hopweb/GitHouse$CreditModel;-><init>()V

    const-string v0, "PRIVATE-TOKEN"

    .line 212
    iput-object v0, p0, Lcom/venter/hopweb/GitHouse$showLinkToGitHubDialog$1$creditModel$1;->username:Ljava/lang/String;

    const-string v0, "$"

    .line 213
    invoke-virtual {p1, v0}, Lcom/venter/hopweb/w/base/TextLayout;->getText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/venter/hopweb/GitHouse$showLinkToGitHubDialog$1$creditModel$1;->password:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getPassword()Ljava/lang/String;
    .registers 2

    .line 213
    iget-object v0, p0, Lcom/venter/hopweb/GitHouse$showLinkToGitHubDialog$1$creditModel$1;->password:Ljava/lang/String;

    return-object v0
.end method

.method public getUsername()Ljava/lang/String;
    .registers 2

    .line 212
    iget-object v0, p0, Lcom/venter/hopweb/GitHouse$showLinkToGitHubDialog$1$creditModel$1;->username:Ljava/lang/String;

    return-object v0
.end method

.method public setPassword(Ljava/lang/String;)V
    .registers 2

    .line 213
    iput-object p1, p0, Lcom/venter/hopweb/GitHouse$showLinkToGitHubDialog$1$creditModel$1;->password:Ljava/lang/String;

    return-void
.end method

.method public setUsername(Ljava/lang/String;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 212
    iput-object p1, p0, Lcom/venter/hopweb/GitHouse$showLinkToGitHubDialog$1$creditModel$1;->username:Ljava/lang/String;

    return-void
.end method
