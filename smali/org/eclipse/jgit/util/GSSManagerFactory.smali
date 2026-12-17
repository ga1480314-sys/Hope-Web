###### Class org.eclipse.jgit.util.GSSManagerFactory (org.eclipse.jgit.util.GSSManagerFactory)
.class public abstract Lorg/eclipse/jgit/util/GSSManagerFactory;
.super Ljava/lang/Object;
.source "GSSManagerFactory.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/util/GSSManagerFactory$DefaultGSSManagerFactory;,
        Lorg/eclipse/jgit/util/GSSManagerFactory$SunGSSManagerFactory;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static detect()Lorg/eclipse/jgit/util/GSSManagerFactory;
    .registers 2

    .line 31
    invoke-static {}, Lorg/eclipse/jgit/util/GSSManagerFactory$SunGSSManagerFactory;->isSupported()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_d

    new-instance v0, Lorg/eclipse/jgit/util/GSSManagerFactory$SunGSSManagerFactory;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/util/GSSManagerFactory$SunGSSManagerFactory;-><init>(Lorg/eclipse/jgit/util/GSSManagerFactory$SunGSSManagerFactory;)V

    goto :goto_12

    .line 32
    :cond_d
    new-instance v0, Lorg/eclipse/jgit/util/GSSManagerFactory$DefaultGSSManagerFactory;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/util/GSSManagerFactory$DefaultGSSManagerFactory;-><init>(Lorg/eclipse/jgit/util/GSSManagerFactory$DefaultGSSManagerFactory;)V

    :goto_12
    return-object v0
.end method


# virtual methods
.method public abstract newInstance(Ljava/net/URL;)Lorg/ietf/jgss/GSSManager;
.end method

###### Class org.eclipse.jgit.util.GSSManagerFactory.DefaultGSSManagerFactory (org.eclipse.jgit.util.GSSManagerFactory$DefaultGSSManagerFactory)
.class Lorg/eclipse/jgit/util/GSSManagerFactory$DefaultGSSManagerFactory;
.super Lorg/eclipse/jgit/util/GSSManagerFactory;
.source "GSSManagerFactory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/util/GSSManagerFactory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "DefaultGSSManagerFactory"
.end annotation


# static fields
.field private static final INSTANCE:Lorg/ietf/jgss/GSSManager;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 51
    invoke-static {}, Lorg/ietf/jgss/GSSManager;->getInstance()Lorg/ietf/jgss/GSSManager;

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/util/GSSManagerFactory$DefaultGSSManagerFactory;->INSTANCE:Lorg/ietf/jgss/GSSManager;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 50
    invoke-direct {p0}, Lorg/eclipse/jgit/util/GSSManagerFactory;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/eclipse/jgit/util/GSSManagerFactory$DefaultGSSManagerFactory;)V
    .registers 2

    .line 50
    invoke-direct {p0}, Lorg/eclipse/jgit/util/GSSManagerFactory$DefaultGSSManagerFactory;-><init>()V

    return-void
.end method


# virtual methods
.method public newInstance(Ljava/net/URL;)Lorg/ietf/jgss/GSSManager;
    .registers 2

    .line 55
    sget-object p1, Lorg/eclipse/jgit/util/GSSManagerFactory$DefaultGSSManagerFactory;->INSTANCE:Lorg/ietf/jgss/GSSManager;

    return-object p1
.end method

###### Class org.eclipse.jgit.util.GSSManagerFactory.SunGSSManagerFactory (org.eclipse.jgit.util.GSSManagerFactory$SunGSSManagerFactory)
.class Lorg/eclipse/jgit/util/GSSManagerFactory$SunGSSManagerFactory;
.super Lorg/eclipse/jgit/util/GSSManagerFactory;
.source "GSSManagerFactory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/util/GSSManagerFactory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SunGSSManagerFactory"
.end annotation


# static fields
.field private static GSS_MANAGER_IMPL_CONSTRUCTOR:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "*>;"
        }
    .end annotation
.end field

.field private static HTTP_CALLER_CONSTRUCTOR:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "*>;"
        }
    .end annotation
.end field

.field private static HTTP_CALLER_INFO_CONSTRUCTOR:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "*>;"
        }
    .end annotation
.end field

.field private static IS_SUPPORTED:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 68
    :try_start_0
    invoke-static {}, Lorg/eclipse/jgit/util/GSSManagerFactory$SunGSSManagerFactory;->init()V

    const/4 v0, 0x1

    .line 69
    sput-boolean v0, Lorg/eclipse/jgit/util/GSSManagerFactory$SunGSSManagerFactory;->IS_SUPPORTED:Z
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_6} :catch_7

    goto :goto_a

    :catch_7
    const/4 v0, 0x0

    .line 71
    sput-boolean v0, Lorg/eclipse/jgit/util/GSSManagerFactory$SunGSSManagerFactory;->IS_SUPPORTED:Z

    :goto_a
    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 59
    invoke-direct {p0}, Lorg/eclipse/jgit/util/GSSManagerFactory;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/eclipse/jgit/util/GSSManagerFactory$SunGSSManagerFactory;)V
    .registers 2

    .line 59
    invoke-direct {p0}, Lorg/eclipse/jgit/util/GSSManagerFactory$SunGSSManagerFactory;-><init>()V

    return-void
.end method

.method private static init()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ClassNotFoundException;,
            Ljava/lang/NoSuchMethodException;
        }
    .end annotation

    const-string v0, "sun.net.www.protocol.http.HttpCallerInfo"

    .line 78
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Class;

    .line 80
    const-class v3, Ljava/net/URL;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    .line 79
    sput-object v2, Lorg/eclipse/jgit/util/GSSManagerFactory$SunGSSManagerFactory;->HTTP_CALLER_INFO_CONSTRUCTOR:Ljava/lang/reflect/Constructor;

    const-string v2, "sun.security.jgss.HttpCaller"

    .line 83
    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    new-array v3, v1, [Ljava/lang/Class;

    aput-object v0, v3, v4

    .line 85
    invoke-virtual {v2, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    .line 84
    sput-object v0, Lorg/eclipse/jgit/util/GSSManagerFactory$SunGSSManagerFactory;->HTTP_CALLER_CONSTRUCTOR:Ljava/lang/reflect/Constructor;

    const-string v0, "sun.security.jgss.GSSCaller"

    .line 88
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v2, "sun.security.jgss.GSSManagerImpl"

    .line 90
    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    new-array v1, v1, [Ljava/lang/Class;

    aput-object v0, v1, v4

    .line 92
    invoke-virtual {v2, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    .line 91
    sput-object v0, Lorg/eclipse/jgit/util/GSSManagerFactory$SunGSSManagerFactory;->GSS_MANAGER_IMPL_CONSTRUCTOR:Ljava/lang/reflect/Constructor;

    return-void
.end method

.method public static isSupported()Z
    .registers 1

    .line 102
    sget-boolean v0, Lorg/eclipse/jgit/util/GSSManagerFactory$SunGSSManagerFactory;->IS_SUPPORTED:Z

    return v0
.end method


# virtual methods
.method public newInstance(Ljava/net/URL;)Lorg/ietf/jgss/GSSManager;
    .registers 6

    .line 108
    :try_start_0
    sget-object v0, Lorg/eclipse/jgit/util/GSSManagerFactory$SunGSSManagerFactory;->HTTP_CALLER_INFO_CONSTRUCTOR:Ljava/lang/reflect/Constructor;

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    .line 109
    invoke-virtual {v0, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 110
    sget-object v0, Lorg/eclipse/jgit/util/GSSManagerFactory$SunGSSManagerFactory;->HTTP_CALLER_CONSTRUCTOR:Ljava/lang/reflect/Constructor;

    new-array v2, v1, [Ljava/lang/Object;

    aput-object p1, v2, v3

    .line 111
    invoke-virtual {v0, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 113
    sget-object v0, Lorg/eclipse/jgit/util/GSSManagerFactory$SunGSSManagerFactory;->GSS_MANAGER_IMPL_CONSTRUCTOR:Ljava/lang/reflect/Constructor;

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p1, v1, v3

    .line 114
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/ietf/jgss/GSSManager;
    :try_end_22
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_22} :catch_29
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_22} :catch_27
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_22} :catch_25
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_22} :catch_23

    return-object p1

    :catch_23
    move-exception p1

    goto :goto_2a

    :catch_25
    move-exception p1

    goto :goto_2a

    :catch_27
    move-exception p1

    goto :goto_2a

    :catch_29
    move-exception p1

    .line 117
    :goto_2a
    new-instance v0, Ljava/lang/Error;

    invoke-direct {v0, p1}, Ljava/lang/Error;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method
