###### Class com.sun.mail.util.MimeUtil (com.sun.mail.util.MimeUtil)
.class public Lcom/sun/mail/util/MimeUtil;
.super Ljava/lang/Object;
.source "MimeUtil.java"


# static fields
.field private static final cleanContentType:Ljava/lang/reflect/Method;


# direct methods
.method static constructor <clinit>()V
    .registers 6

    const/4 v0, 0x0

    :try_start_1
    const-string v1, "mail.mime.contenttypehandler"

    .line 37
    invoke-static {v1}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_33

    .line 39
    invoke-static {}, Lcom/sun/mail/util/MimeUtil;->getContextClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2
    :try_end_d
    .catch Ljava/lang/ClassNotFoundException; {:try_start_1 .. :try_end_d} :catch_33
    .catch Ljava/lang/NoSuchMethodException; {:try_start_1 .. :try_end_d} :catch_33
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_d} :catch_33
    .catchall {:try_start_1 .. :try_end_d} :catchall_2f

    const/4 v3, 0x0

    if-eqz v2, :cond_15

    .line 43
    :try_start_10
    invoke-static {v1, v3, v2}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v2
    :try_end_14
    .catch Ljava/lang/ClassNotFoundException; {:try_start_10 .. :try_end_14} :catch_15
    .catch Ljava/lang/NoSuchMethodException; {:try_start_10 .. :try_end_14} :catch_33
    .catch Ljava/lang/RuntimeException; {:try_start_10 .. :try_end_14} :catch_33
    .catchall {:try_start_10 .. :try_end_14} :catchall_2f

    goto :goto_16

    :catch_15
    :cond_15
    move-object v2, v0

    :goto_16
    if-nez v2, :cond_1c

    .line 47
    :try_start_18
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    :cond_1c
    const-string v1, "cleanContentType"

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Class;

    .line 48
    const-class v5, Ljavax/mail/internet/MimePart;

    aput-object v5, v4, v3

    const-class v3, Ljava/lang/String;

    const/4 v5, 0x1

    aput-object v3, v4, v5

    invoke-virtual {v2, v1, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0
    :try_end_2e
    .catch Ljava/lang/ClassNotFoundException; {:try_start_18 .. :try_end_2e} :catch_33
    .catch Ljava/lang/NoSuchMethodException; {:try_start_18 .. :try_end_2e} :catch_33
    .catch Ljava/lang/RuntimeException; {:try_start_18 .. :try_end_2e} :catch_33
    .catchall {:try_start_18 .. :try_end_2e} :catchall_2f

    goto :goto_33

    :catchall_2f
    move-exception v1

    .line 58
    sput-object v0, Lcom/sun/mail/util/MimeUtil;->cleanContentType:Ljava/lang/reflect/Method;

    .line 59
    throw v1

    .line 58
    :catch_33
    :cond_33
    :goto_33
    sput-object v0, Lcom/sun/mail/util/MimeUtil;->cleanContentType:Ljava/lang/reflect/Method;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static cleanContentType(Ljavax/mail/internet/MimePart;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 75
    sget-object v0, Lcom/sun/mail/util/MimeUtil;->cleanContentType:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_15

    const/4 v1, 0x2

    :try_start_5
    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    const/4 p0, 0x1

    aput-object p1, v1, p0

    const/4 p0, 0x0

    .line 77
    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_14} :catch_15

    return-object p0

    :catch_15
    :cond_15
    return-object p1
.end method

.method private static getContextClassLoader()Ljava/lang/ClassLoader;
    .registers 1

    .line 92
    new-instance v0, Lcom/sun/mail/util/MimeUtil$1;

    invoke-direct {v0}, Lcom/sun/mail/util/MimeUtil$1;-><init>()V

    .line 93
    invoke-static {v0}, Ljava/security/AccessController;->doPrivileged(Ljava/security/PrivilegedAction;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ClassLoader;

    return-object v0
.end method

###### Class com.sun.mail.util.MimeUtil.AnonymousClass1 (com.sun.mail.util.MimeUtil$1)
.class Lcom/sun/mail/util/MimeUtil$1;
.super Ljava/lang/Object;
.source "MimeUtil.java"

# interfaces
.implements Ljava/security/PrivilegedAction;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sun/mail/util/MimeUtil;->getContextClassLoader()Ljava/lang/ClassLoader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/security/PrivilegedAction<",
        "Ljava/lang/ClassLoader;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 93
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()Ljava/lang/ClassLoader;
    .registers 2

    .line 98
    :try_start_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getContextClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0
    :try_end_8
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_8} :catch_9

    goto :goto_a

    :catch_9
    const/4 v0, 0x0

    :goto_a
    return-object v0
.end method

.method public bridge synthetic run()Ljava/lang/Object;
    .registers 2

    .line 93
    invoke-virtual {p0}, Lcom/sun/mail/util/MimeUtil$1;->run()Ljava/lang/ClassLoader;

    move-result-object v0

    return-object v0
.end method
