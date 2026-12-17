###### Class org.eclipse.jgit.util.Monitoring (org.eclipse.jgit.util.Monitoring)
.class public Lorg/eclipse/jgit/util/Monitoring;
.super Ljava/lang/Object;
.source "Monitoring.java"


# static fields
.field private static final LOG:Lorg/slf4j/Logger;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 36
    const-class v0, Lorg/eclipse/jgit/util/Monitoring;

    invoke-static {v0}, Lorg/slf4j/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/slf4j/Logger;

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/util/Monitoring;->LOG:Lorg/slf4j/Logger;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static objectName(Ljava/lang/Class;Ljava/lang/String;)Ljavax/management/ObjectName;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/management/MalformedObjectNameException;
        }
    .end annotation

    .line 86
    new-instance v0, Ljavax/management/ObjectName;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    .line 87
    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    aput-object p0, v1, p1

    const-string p0, "org.eclipse.jgit/%s:type=%s"

    .line 86
    invoke-static {p0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljavax/management/ObjectName;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public static registerMBean(Ljava/lang/Object;Ljava/lang/String;)Ljavax/management/ObjectInstance;
    .registers 10
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    const/4 v0, 0x0

    .line 52
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getInterfaces()[Ljava/lang/Class;

    move-result-object v1

    .line 53
    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    move v5, v4

    :goto_d
    if-lt v4, v2, :cond_10

    goto :goto_26

    :cond_10
    aget-object v5, v1, v4

    .line 54
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v6

    invoke-virtual {v6}, Lorg/eclipse/jgit/util/SystemReader;->getUserConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v6

    const-string v7, "jmx"

    .line 57
    invoke-virtual {v5}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v5

    .line 55
    invoke-virtual {v6, v7, v5, v3}, Lorg/eclipse/jgit/lib/StoredConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v5
    :try_end_24
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_24} :catch_5b
    .catch Lorg/eclipse/jgit/errors/ConfigInvalidException; {:try_start_1 .. :try_end_24} :catch_59

    if-eqz v5, :cond_56

    :goto_26
    if-nez v5, :cond_29

    return-object v0

    .line 69
    :cond_29
    invoke-static {}, Ljava/lang/management/ManagementFactory;->getPlatformMBeanServer()Ljavax/management/MBeanServer;

    move-result-object v1

    .line 71
    :try_start_2d
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-static {v2, p1}, Lorg/eclipse/jgit/util/Monitoring;->objectName(Ljava/lang/Class;Ljava/lang/String;)Ljavax/management/ObjectName;

    move-result-object p1

    .line 72
    invoke-interface {v1, p1}, Ljavax/management/MBeanServer;->isRegistered(Ljavax/management/ObjectName;)Z

    move-result v2

    if-eqz v2, :cond_3e

    .line 73
    invoke-interface {v1, p1}, Ljavax/management/MBeanServer;->unregisterMBean(Ljavax/management/ObjectName;)V

    .line 75
    :cond_3e
    invoke-interface {v1, p0, p1}, Ljavax/management/MBeanServer;->registerMBean(Ljava/lang/Object;Ljavax/management/ObjectName;)Ljavax/management/ObjectInstance;

    move-result-object p0
    :try_end_42
    .catch Ljavax/management/MalformedObjectNameException; {:try_start_2d .. :try_end_42} :catch_4b
    .catch Ljavax/management/InstanceAlreadyExistsException; {:try_start_2d .. :try_end_42} :catch_49
    .catch Ljavax/management/MBeanRegistrationException; {:try_start_2d .. :try_end_42} :catch_47
    .catch Ljavax/management/NotCompliantMBeanException; {:try_start_2d .. :try_end_42} :catch_45
    .catch Ljavax/management/InstanceNotFoundException; {:try_start_2d .. :try_end_42} :catch_43

    return-object p0

    :catch_43
    move-exception p0

    goto :goto_4c

    :catch_45
    move-exception p0

    goto :goto_4c

    :catch_47
    move-exception p0

    goto :goto_4c

    :catch_49
    move-exception p0

    goto :goto_4c

    :catch_4b
    move-exception p0

    .line 79
    :goto_4c
    sget-object p1, Lorg/eclipse/jgit/util/Monitoring;->LOG:Lorg/slf4j/Logger;

    invoke-virtual {p0}, Ljavax/management/JMException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1, p0}, Lorg/slf4j/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v0

    :cond_56
    add-int/lit8 v4, v4, 0x1

    goto :goto_d

    :catch_59
    move-exception p0

    goto :goto_5c

    :catch_5b
    move-exception p0

    .line 63
    :goto_5c
    sget-object p1, Lorg/eclipse/jgit/util/Monitoring;->LOG:Lorg/slf4j/Logger;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1, p0}, Lorg/slf4j/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v0
.end method
