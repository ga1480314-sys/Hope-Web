###### Class org.eclipse.jgit.transport.DaemonService (org.eclipse.jgit.transport.DaemonService)
.class public abstract Lorg/eclipse/jgit/transport/DaemonService;
.super Ljava/lang/Object;
.source "DaemonService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/transport/DaemonService$ServiceConfig;
    }
.end annotation


# instance fields
.field private final command:Ljava/lang/String;

.field private final configKey:Lorg/eclipse/jgit/lib/Config$SectionParser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/lib/Config$SectionParser<",
            "Lorg/eclipse/jgit/transport/DaemonService$ServiceConfig;",
            ">;"
        }
    .end annotation
.end field

.field private enabled:Z

.field private overridable:Z


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "git-"

    .line 38
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_c

    goto :goto_19

    :cond_c
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_19
    iput-object p1, p0, Lorg/eclipse/jgit/transport/DaemonService;->command:Ljava/lang/String;

    .line 39
    new-instance p1, Lorg/eclipse/jgit/transport/DaemonService$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0, p2}, Lorg/eclipse/jgit/transport/DaemonService$$ExternalSyntheticLambda0;-><init>(Lorg/eclipse/jgit/transport/DaemonService;Ljava/lang/String;)V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/DaemonService;->configKey:Lorg/eclipse/jgit/lib/Config$SectionParser;

    const/4 p1, 0x1

    .line 40
    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/DaemonService;->overridable:Z

    return-void
.end method

.method private isEnabledFor(Lorg/eclipse/jgit/lib/Repository;)Z
    .registers 3

    .line 136
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/DaemonService;->isOverridable()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 137
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object p1

    iget-object v0, p0, Lorg/eclipse/jgit/transport/DaemonService;->configKey:Lorg/eclipse/jgit/lib/Config$SectionParser;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/lib/StoredConfig;->get(Lorg/eclipse/jgit/lib/Config$SectionParser;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/transport/DaemonService$ServiceConfig;

    iget-boolean p1, p1, Lorg/eclipse/jgit/transport/DaemonService$ServiceConfig;->enabled:Z

    return p1

    .line 138
    :cond_15
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/DaemonService;->isEnabled()Z

    move-result p1

    return p1
.end method


# virtual methods
.method execute(Lorg/eclipse/jgit/transport/DaemonClient;Ljava/lang/String;Ljava/util/Collection;)V
    .registers 6
    .param p3    # Ljava/util/Collection;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/transport/DaemonClient;",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/transport/resolver/ServiceNotEnabledException;,
            Lorg/eclipse/jgit/transport/resolver/ServiceNotAuthorizedException;
        }
    .end annotation

    .line 122
    iget-object v0, p0, Lorg/eclipse/jgit/transport/DaemonService;->command:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p2, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    .line 123
    :try_start_d
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/DaemonClient;->getDaemon()Lorg/eclipse/jgit/transport/Daemon;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Lorg/eclipse/jgit/transport/Daemon;->openRepository(Lorg/eclipse/jgit/transport/DaemonClient;Ljava/lang/String;)Lorg/eclipse/jgit/lib/Repository;

    move-result-object p2
    :try_end_15
    .catchall {:try_start_d .. :try_end_15} :catchall_2c

    .line 124
    :try_start_15
    invoke-direct {p0, p2}, Lorg/eclipse/jgit/transport/DaemonService;->isEnabledFor(Lorg/eclipse/jgit/lib/Repository;)Z

    move-result v1

    if-eqz v1, :cond_1e

    .line 125
    invoke-virtual {p0, p1, p2, p3}, Lorg/eclipse/jgit/transport/DaemonService;->execute(Lorg/eclipse/jgit/transport/DaemonClient;Lorg/eclipse/jgit/lib/Repository;Ljava/util/Collection;)V
    :try_end_1e
    .catchall {:try_start_15 .. :try_end_1e} :catchall_24

    :cond_1e
    if-eqz p2, :cond_5c

    .line 127
    :try_start_20
    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/Repository;->close()V

    goto :goto_5c

    :catchall_24
    move-exception p3

    move-object v0, p3

    if-eqz p2, :cond_2b

    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/Repository;->close()V

    :cond_2b
    throw v0
    :try_end_2c
    .catchall {:try_start_20 .. :try_end_2c} :catchall_2c

    :catchall_2c
    move-exception p2

    if-eqz v0, :cond_35

    if-eq v0, p2, :cond_34

    :try_start_31
    invoke-virtual {v0, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_34
    move-object p2, v0

    :cond_35
    throw p2
    :try_end_36
    .catch Lorg/eclipse/jgit/transport/ServiceMayNotContinueException; {:try_start_31 .. :try_end_36} :catch_36

    :catch_36
    move-exception p2

    .line 130
    new-instance p3, Lorg/eclipse/jgit/transport/PacketLineOut;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/DaemonClient;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p1

    invoke-direct {p3, p1}, Lorg/eclipse/jgit/transport/PacketLineOut;-><init>(Ljava/io/OutputStream;)V

    .line 131
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "ERR "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Lorg/eclipse/jgit/transport/ServiceMayNotContinueException;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\n"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Lorg/eclipse/jgit/transport/PacketLineOut;->writeString(Ljava/lang/String;)V

    :cond_5c
    :goto_5c
    return-void
.end method

.method abstract execute(Lorg/eclipse/jgit/transport/DaemonClient;Lorg/eclipse/jgit/lib/Repository;Ljava/util/Collection;)V
    .param p3    # Ljava/util/Collection;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/transport/DaemonClient;",
            "Lorg/eclipse/jgit/lib/Repository;",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/transport/resolver/ServiceNotEnabledException;,
            Lorg/eclipse/jgit/transport/resolver/ServiceNotAuthorizedException;
        }
    .end annotation
.end method

.method public getCommandName()Ljava/lang/String;
    .registers 2

    .line 102
    iget-object v0, p0, Lorg/eclipse/jgit/transport/DaemonService;->command:Ljava/lang/String;

    return-object v0
.end method

.method public handles(Ljava/lang/String;)Z
    .registers 5

    .line 113
    iget-object v0, p0, Lorg/eclipse/jgit/transport/DaemonService;->command:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    add-int/2addr v0, v1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v0, v2, :cond_25

    .line 114
    iget-object v0, p0, Lorg/eclipse/jgit/transport/DaemonService;->command:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v2, 0x20

    if-ne v0, v2, :cond_25

    .line 115
    iget-object v0, p0, Lorg/eclipse/jgit/transport/DaemonService;->command:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_25

    return v1

    :cond_25
    const/4 p1, 0x0

    return p1
.end method

.method public isEnabled()Z
    .registers 2

    .line 58
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/DaemonService;->enabled:Z

    return v0
.end method

.method public isOverridable()Z
    .registers 2

    .line 80
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/DaemonService;->overridable:Z

    return v0
.end method

.method synthetic lambda$0$org-eclipse-jgit-transport-DaemonService(Ljava/lang/String;Lorg/eclipse/jgit/lib/Config;)Lorg/eclipse/jgit/transport/DaemonService$ServiceConfig;
    .registers 4

    .line 39
    new-instance v0, Lorg/eclipse/jgit/transport/DaemonService$ServiceConfig;

    invoke-direct {v0, p0, p2, p1}, Lorg/eclipse/jgit/transport/DaemonService$ServiceConfig;-><init>(Lorg/eclipse/jgit/transport/DaemonService;Lorg/eclipse/jgit/lib/Config;Ljava/lang/String;)V

    return-object v0
.end method

.method public setEnabled(Z)V
    .registers 2

    .line 69
    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/DaemonService;->enabled:Z

    return-void
.end method

.method public setOverridable(Z)V
    .registers 2

    .line 93
    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/DaemonService;->overridable:Z

    return-void
.end method

###### Class org.eclipse.jgit.transport.DaemonService.ServiceConfig (org.eclipse.jgit.transport.DaemonService$ServiceConfig)
.class Lorg/eclipse/jgit/transport/DaemonService$ServiceConfig;
.super Ljava/lang/Object;
.source "DaemonService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/DaemonService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ServiceConfig"
.end annotation


# instance fields
.field final enabled:Z


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/transport/DaemonService;Lorg/eclipse/jgit/lib/Config;Ljava/lang/String;)V
    .registers 5

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "daemon"

    .line 48
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/DaemonService;->isEnabled()Z

    move-result p1

    invoke-virtual {p2, v0, p3, p1}, Lorg/eclipse/jgit/lib/Config;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/DaemonService$ServiceConfig;->enabled:Z

    return-void
.end method

###### Class org.eclipse.jgit.transport.DaemonService$$ExternalSyntheticLambda0 (org.eclipse.jgit.transport.DaemonService$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/transport/DaemonService$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/eclipse/jgit/lib/Config$SectionParser;


# instance fields
.field public final synthetic f$0:Lorg/eclipse/jgit/transport/DaemonService;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lorg/eclipse/jgit/transport/DaemonService;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/DaemonService$$ExternalSyntheticLambda0;->f$0:Lorg/eclipse/jgit/transport/DaemonService;

    iput-object p2, p0, Lorg/eclipse/jgit/transport/DaemonService$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final parse(Lorg/eclipse/jgit/lib/Config;)Ljava/lang/Object;
    .registers 4

    iget-object v0, p0, Lorg/eclipse/jgit/transport/DaemonService$$ExternalSyntheticLambda0;->f$0:Lorg/eclipse/jgit/transport/DaemonService;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/DaemonService$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lorg/eclipse/jgit/transport/DaemonService;->lambda$0$org-eclipse-jgit-transport-DaemonService(Ljava/lang/String;Lorg/eclipse/jgit/lib/Config;)Lorg/eclipse/jgit/transport/DaemonService$ServiceConfig;

    move-result-object p1

    return-object p1
.end method
