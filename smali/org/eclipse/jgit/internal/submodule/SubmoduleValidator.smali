###### Class org.eclipse.jgit.internal.submodule.SubmoduleValidator (org.eclipse.jgit.internal.submodule.SubmoduleValidator)
.class public Lorg/eclipse/jgit/internal/submodule/SubmoduleValidator;
.super Ljava/lang/Object;
.source "SubmoduleValidator.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/internal/submodule/SubmoduleValidator$SubmoduleValidationException;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static assertValidGitModulesFile(Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/internal/submodule/SubmoduleValidator$SubmoduleValidationException;
        }
    .end annotation

    const-string v0, "submodule"

    .line 148
    new-instance v1, Lorg/eclipse/jgit/lib/Config;

    invoke-direct {v1}, Lorg/eclipse/jgit/lib/Config;-><init>()V

    .line 150
    :try_start_7
    invoke-virtual {v1, p0}, Lorg/eclipse/jgit/lib/Config;->fromText(Ljava/lang/String;)V

    .line 152
    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/lib/Config;->getSubsections(Ljava/lang/String;)Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 151
    :cond_12
    :goto_12
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_19

    return-void

    .line 152
    :cond_19
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 153
    invoke-static {v2}, Lorg/eclipse/jgit/internal/submodule/SubmoduleValidator;->assertValidSubmoduleName(Ljava/lang/String;)V

    const-string v3, "url"

    .line 155
    invoke-virtual {v1, v0, v2, v3}, Lorg/eclipse/jgit/lib/Config;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_2d

    .line 158
    invoke-static {v3}, Lorg/eclipse/jgit/internal/submodule/SubmoduleValidator;->assertValidSubmoduleUri(Ljava/lang/String;)V

    :cond_2d
    const-string v3, "path"

    .line 161
    invoke-virtual {v1, v0, v2, v3}, Lorg/eclipse/jgit/lib/Config;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_12

    .line 164
    invoke-static {v2}, Lorg/eclipse/jgit/internal/submodule/SubmoduleValidator;->assertValidSubmodulePath(Ljava/lang/String;)V
    :try_end_38
    .catch Lorg/eclipse/jgit/errors/ConfigInvalidException; {:try_start_7 .. :try_end_38} :catch_39

    goto :goto_12

    :catch_39
    move-exception p0

    .line 168
    new-instance v0, Lorg/eclipse/jgit/internal/submodule/SubmoduleValidator$SubmoduleValidationException;

    .line 169
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->invalidGitModules:Ljava/lang/String;

    sget-object v2, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->GITMODULES_PARSE:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 168
    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/internal/submodule/SubmoduleValidator$SubmoduleValidationException;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;)V

    .line 170
    invoke-virtual {v0, p0}, Lorg/eclipse/jgit/internal/submodule/SubmoduleValidator$SubmoduleValidationException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 171
    throw v0
.end method

.method public static assertValidSubmoduleName(Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/internal/submodule/SubmoduleValidator$SubmoduleValidationException;
        }
    .end annotation

    const-string v0, "/../"

    .line 76
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_51

    const-string v0, "\\..\\"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_51

    const-string v0, "../"

    .line 77
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_51

    const-string v0, "..\\"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_51

    const-string v0, "/.."

    .line 78
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_51

    const-string v0, "\\.."

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_51

    const-string v0, "-"

    .line 93
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3b

    return-void

    .line 94
    :cond_3b
    new-instance v0, Lorg/eclipse/jgit/internal/submodule/SubmoduleValidator$SubmoduleValidationException;

    .line 96
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->submoduleNameInvalid:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p0, v2, v1

    .line 95
    invoke-static {v3, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 97
    sget-object v1, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->GITMODULES_NAME:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 94
    invoke-direct {v0, p0, v1}, Lorg/eclipse/jgit/internal/submodule/SubmoduleValidator$SubmoduleValidationException;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;)V

    throw v0

    .line 88
    :cond_51
    new-instance v0, Lorg/eclipse/jgit/internal/submodule/SubmoduleValidator$SubmoduleValidationException;

    .line 89
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->invalidNameContainsDotDot:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p0, v2, v1

    invoke-static {v3, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 90
    sget-object v1, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->GITMODULES_NAME:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 88
    invoke-direct {v0, p0, v1}, Lorg/eclipse/jgit/internal/submodule/SubmoduleValidator$SubmoduleValidationException;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;)V

    throw v0
.end method

.method public static assertValidSubmodulePath(Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/internal/submodule/SubmoduleValidator$SubmoduleValidationException;
        }
    .end annotation

    const-string v0, "-"

    .line 129
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 130
    :cond_9
    new-instance v0, Lorg/eclipse/jgit/internal/submodule/SubmoduleValidator$SubmoduleValidationException;

    .line 132
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->submodulePathInvalid:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p0, v2, v3

    .line 131
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 133
    sget-object v1, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->GITMODULES_PATH:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 130
    invoke-direct {v0, p0, v1}, Lorg/eclipse/jgit/internal/submodule/SubmoduleValidator$SubmoduleValidationException;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;)V

    throw v0
.end method

.method public static assertValidSubmoduleUri(Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/internal/submodule/SubmoduleValidator$SubmoduleValidationException;
        }
    .end annotation

    const-string v0, "-"

    .line 111
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 112
    :cond_9
    new-instance v0, Lorg/eclipse/jgit/internal/submodule/SubmoduleValidator$SubmoduleValidationException;

    .line 114
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->submoduleUrlInvalid:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p0, v2, v3

    .line 113
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 115
    sget-object v1, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->GITMODULES_URL:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 112
    invoke-direct {v0, p0, v1}, Lorg/eclipse/jgit/internal/submodule/SubmoduleValidator$SubmoduleValidationException;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;)V

    throw v0
.end method

###### Class org.eclipse.jgit.internal.submodule.SubmoduleValidator.SubmoduleValidationException (org.eclipse.jgit.internal.submodule.SubmoduleValidator$SubmoduleValidationException)
.class public Lorg/eclipse/jgit/internal/submodule/SubmoduleValidator$SubmoduleValidationException;
.super Ljava/lang/Exception;
.source "SubmoduleValidator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/submodule/SubmoduleValidator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SubmoduleValidationException"
.end annotation


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private final fsckMessageId:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;


# direct methods
.method constructor <init>(Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;)V
    .registers 3

    .line 53
    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 54
    iput-object p2, p0, Lorg/eclipse/jgit/internal/submodule/SubmoduleValidator$SubmoduleValidationException;->fsckMessageId:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    return-void
.end method


# virtual methods
.method public getFsckMessageId()Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;
    .registers 2

    .line 62
    iget-object v0, p0, Lorg/eclipse/jgit/internal/submodule/SubmoduleValidator$SubmoduleValidationException;->fsckMessageId:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    return-object v0
.end method
