###### Class org.eclipse.jgit.attributes.FilterCommandRegistry (org.eclipse.jgit.attributes.FilterCommandRegistry)
.class public Lorg/eclipse/jgit/attributes/FilterCommandRegistry;
.super Ljava/lang/Object;
.source "FilterCommandRegistry.java"


# static fields
.field private static filterCommandRegistry:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/attributes/FilterCommandFactory;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 27
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/attributes/FilterCommandRegistry;->filterCommandRegistry:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static createFilterCommand(Ljava/lang/String;Lorg/eclipse/jgit/lib/Repository;Ljava/io/InputStream;Ljava/io/OutputStream;)Lorg/eclipse/jgit/attributes/FilterCommand;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 114
    sget-object v0, Lorg/eclipse/jgit/attributes/FilterCommandRegistry;->filterCommandRegistry:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/attributes/FilterCommandFactory;

    if-nez p0, :cond_c

    const/4 p0, 0x0

    goto :goto_10

    .line 115
    :cond_c
    invoke-interface {p0, p1, p2, p3}, Lorg/eclipse/jgit/attributes/FilterCommandFactory;->create(Lorg/eclipse/jgit/lib/Repository;Ljava/io/InputStream;Ljava/io/OutputStream;)Lorg/eclipse/jgit/attributes/FilterCommand;

    move-result-object p0

    :goto_10
    return-object p0
.end method

.method public static getRegisteredFilterCommands()Ljava/util/Set;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 86
    sget-object v0, Lorg/eclipse/jgit/attributes/FilterCommandRegistry;->filterCommandRegistry:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public static isRegistered(Ljava/lang/String;)Z
    .registers 2

    .line 75
    sget-object v0, Lorg/eclipse/jgit/attributes/FilterCommandRegistry;->filterCommandRegistry:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static register(Ljava/lang/String;Lorg/eclipse/jgit/attributes/FilterCommandFactory;)Lorg/eclipse/jgit/attributes/FilterCommandFactory;
    .registers 3

    .line 49
    sget-object v0, Lorg/eclipse/jgit/attributes/FilterCommandRegistry;->filterCommandRegistry:Ljava/util/Map;

    invoke-interface {v0, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/attributes/FilterCommandFactory;

    return-object p0
.end method

.method public static unregister(Ljava/lang/String;)Lorg/eclipse/jgit/attributes/FilterCommandFactory;
    .registers 2

    .line 62
    sget-object v0, Lorg/eclipse/jgit/attributes/FilterCommandRegistry;->filterCommandRegistry:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/attributes/FilterCommandFactory;

    return-object p0
.end method
