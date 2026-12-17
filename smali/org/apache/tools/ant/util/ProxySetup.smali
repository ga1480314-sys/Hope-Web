###### Class org.apache.tools.ant.util.ProxySetup (org.apache.tools.ant.util.ProxySetup)
.class public Lorg/apache/tools/ant/util/ProxySetup;
.super Ljava/lang/Object;
.source "ProxySetup.java"


# static fields
.field public static final FTP_NON_PROXY_HOSTS:Ljava/lang/String; = "ftp.nonProxyHosts"

.field public static final FTP_PROXY_HOST:Ljava/lang/String; = "ftp.proxyHost"

.field public static final FTP_PROXY_PORT:Ljava/lang/String; = "ftp.proxyPort"

.field public static final HTTPS_NON_PROXY_HOSTS:Ljava/lang/String; = "https.nonProxyHosts"

.field public static final HTTPS_PROXY_HOST:Ljava/lang/String; = "https.proxyHost"

.field public static final HTTPS_PROXY_PORT:Ljava/lang/String; = "https.proxyPort"

.field public static final HTTP_NON_PROXY_HOSTS:Ljava/lang/String; = "http.nonProxyHosts"

.field public static final HTTP_PROXY_HOST:Ljava/lang/String; = "http.proxyHost"

.field public static final HTTP_PROXY_PASSWORD:Ljava/lang/String; = "http.proxyPassword"

.field public static final HTTP_PROXY_PORT:Ljava/lang/String; = "http.proxyPort"

.field public static final HTTP_PROXY_USERNAME:Ljava/lang/String; = "http.proxyUser"

.field public static final SOCKS_PROXY_HOST:Ljava/lang/String; = "socksProxyHost"

.field public static final SOCKS_PROXY_PASSWORD:Ljava/lang/String; = "java.net.socks.password"

.field public static final SOCKS_PROXY_PORT:Ljava/lang/String; = "socksProxyPort"

.field public static final SOCKS_PROXY_USERNAME:Ljava/lang/String; = "java.net.socks.username"

.field public static final USE_SYSTEM_PROXIES:Ljava/lang/String; = "java.net.useSystemProxies"


# instance fields
.field private owner:Lorg/apache/tools/ant/Project;


# direct methods
.method public constructor <init>(Lorg/apache/tools/ant/Project;)V
    .registers 2

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 75
    iput-object p1, p0, Lorg/apache/tools/ant/util/ProxySetup;->owner:Lorg/apache/tools/ant/Project;

    return-void
.end method

.method public static getSystemProxySetting()Ljava/lang/String;
    .registers 1

    :try_start_0
    const-string v0, "java.net.useSystemProxies"

    .line 84
    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_6
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    :catch_7
    const/4 v0, 0x0

    return-object v0
.end method


# virtual methods
.method public enableProxies()V
    .registers 6

    .line 98
    invoke-static {}, Lorg/apache/tools/ant/util/ProxySetup;->getSystemProxySetting()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_45

    .line 99
    iget-object v0, p0, Lorg/apache/tools/ant/util/ProxySetup;->owner:Lorg/apache/tools/ant/Project;

    const-string v1, "java.net.useSystemProxies"

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/Project;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_16

    .line 100
    invoke-static {v0}, Lorg/apache/tools/ant/Project;->toBoolean(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_18

    :cond_16
    const-string v0, "true"

    .line 103
    :cond_18
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "setting java.net.useSystemProxies to "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 105
    :try_start_27
    iget-object v3, p0, Lorg/apache/tools/ant/util/ProxySetup;->owner:Lorg/apache/tools/ant/Project;

    const/4 v4, 0x4

    invoke-virtual {v3, v2, v4}, Lorg/apache/tools/ant/Project;->log(Ljava/lang/String;I)V

    .line 106
    invoke-static {v1, v0}, Ljava/lang/System;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    :try_end_30
    .catch Ljava/lang/SecurityException; {:try_start_27 .. :try_end_30} :catch_31

    goto :goto_45

    .line 110
    :catch_31
    iget-object v0, p0, Lorg/apache/tools/ant/util/ProxySetup;->owner:Lorg/apache/tools/ant/Project;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Security Exception when "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/Project;->log(Ljava/lang/String;)V

    :cond_45
    :goto_45
    return-void
.end method
