###### Class org.eclipse.jgit.transport.SshConfigStore (org.eclipse.jgit.transport.SshConfigStore)
.class public interface abstract Lorg/eclipse/jgit/transport/SshConfigStore;
.super Ljava/lang/Object;
.source "SshConfigStore.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/transport/SshConfigStore$HostConfig;
    }
.end annotation


# static fields
.field public static final EMPTY_CONFIG:Lorg/eclipse/jgit/transport/SshConfigStore$HostConfig;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 91
    new-instance v0, Lorg/eclipse/jgit/transport/SshConfigStore$1;

    invoke-direct {v0}, Lorg/eclipse/jgit/transport/SshConfigStore$1;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/transport/SshConfigStore;->EMPTY_CONFIG:Lorg/eclipse/jgit/transport/SshConfigStore$HostConfig;

    return-void
.end method


# virtual methods
.method public abstract lookup(Ljava/lang/String;ILjava/lang/String;)Lorg/eclipse/jgit/transport/SshConfigStore$HostConfig;
.end method

###### Class org.eclipse.jgit.transport.SshConfigStore.AnonymousClass1 (org.eclipse.jgit.transport.SshConfigStore$1)
.class Lorg/eclipse/jgit/transport/SshConfigStore$1;
.super Ljava/lang/Object;
.source "SshConfigStore.java"

# interfaces
.implements Lorg/eclipse/jgit/transport/SshConfigStore$HostConfig;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/SshConfigStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 91
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getMultiValuedOptions()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 110
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public getOptions()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 105
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public getValue(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    const/4 p1, 0x0

    return-object p1
.end method

.method public getValues(Ljava/lang/String;)Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 100
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

###### Class org.eclipse.jgit.transport.SshConfigStore.HostConfig (org.eclipse.jgit.transport.SshConfigStore$HostConfig)
.class public interface abstract Lorg/eclipse/jgit/transport/SshConfigStore$HostConfig;
.super Ljava/lang/Object;
.source "SshConfigStore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/SshConfigStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "HostConfig"
.end annotation


# virtual methods
.method public abstract getMultiValuedOptions()Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end method

.method public abstract getOptions()Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getValue(Ljava/lang/String;)Ljava/lang/String;
.end method

.method public abstract getValues(Ljava/lang/String;)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method
