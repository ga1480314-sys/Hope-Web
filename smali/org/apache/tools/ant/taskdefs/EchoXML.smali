###### Class org.apache.tools.ant.taskdefs.EchoXML (org.apache.tools.ant.taskdefs.EchoXML)
.class public Lorg/apache/tools/ant/taskdefs/EchoXML;
.super Lorg/apache/tools/ant/util/XMLFragment;
.source "EchoXML.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/taskdefs/EchoXML$NamespacePolicy;
    }
.end annotation


# static fields
.field private static final ERROR_NO_XML:Ljava/lang/String; = "No nested XML specified"


# instance fields
.field private append:Z

.field private file:Ljava/io/File;

.field private namespacePolicy:Lorg/apache/tools/ant/taskdefs/EchoXML$NamespacePolicy;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 43
    invoke-direct {p0}, Lorg/apache/tools/ant/util/XMLFragment;-><init>()V

    .line 47
    sget-object v0, Lorg/apache/tools/ant/taskdefs/EchoXML$NamespacePolicy;->DEFAULT:Lorg/apache/tools/ant/taskdefs/EchoXML$NamespacePolicy;

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/EchoXML;->namespacePolicy:Lorg/apache/tools/ant/taskdefs/EchoXML$NamespacePolicy;

    return-void
.end method


# virtual methods
.method public execute()V
    .registers 5

    .line 79
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/EchoXML;->getFragment()Lorg/w3c/dom/DocumentFragment;

    move-result-object v0

    invoke-interface {v0}, Lorg/w3c/dom/DocumentFragment;->getFirstChild()Lorg/w3c/dom/Node;

    move-result-object v0

    if-eqz v0, :cond_4e

    .line 84
    new-instance v1, Lorg/apache/tools/ant/util/DOMElementWriter;

    iget-boolean v2, p0, Lorg/apache/tools/ant/taskdefs/EchoXML;->append:Z

    xor-int/lit8 v2, v2, 0x1

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/EchoXML;->namespacePolicy:Lorg/apache/tools/ant/taskdefs/EchoXML$NamespacePolicy;

    invoke-virtual {v3}, Lorg/apache/tools/ant/taskdefs/EchoXML$NamespacePolicy;->getPolicy()Lorg/apache/tools/ant/util/DOMElementWriter$XmlNamespacePolicy;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lorg/apache/tools/ant/util/DOMElementWriter;-><init>(ZLorg/apache/tools/ant/util/DOMElementWriter$XmlNamespacePolicy;)V

    .line 85
    :try_start_19
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/EchoXML;->file:Ljava/io/File;

    if-nez v2, :cond_24

    new-instance v2, Lorg/apache/tools/ant/taskdefs/LogOutputStream;

    const/4 v3, 0x2

    invoke-direct {v2, p0, v3}, Lorg/apache/tools/ant/taskdefs/LogOutputStream;-><init>(Lorg/apache/tools/ant/ProjectComponent;I)V

    goto :goto_2e

    .line 86
    :cond_24
    invoke-virtual {v2}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v2

    iget-boolean v3, p0, Lorg/apache/tools/ant/taskdefs/EchoXML;->append:Z

    invoke-static {v2, v3}, Lorg/apache/tools/ant/util/FileUtils;->newOutputStream(Ljava/nio/file/Path;Z)Ljava/io/OutputStream;

    move-result-object v2
    :try_end_2e
    .catch Lorg/apache/tools/ant/BuildException; {:try_start_19 .. :try_end_2e} :catch_4c
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_2e} :catch_45

    .line 87
    :goto_2e
    :try_start_2e
    check-cast v0, Lorg/w3c/dom/Element;

    invoke-virtual {v1, v0, v2}, Lorg/apache/tools/ant/util/DOMElementWriter;->write(Lorg/w3c/dom/Element;Ljava/io/OutputStream;)V
    :try_end_33
    .catchall {:try_start_2e .. :try_end_33} :catchall_39

    if-eqz v2, :cond_38

    .line 88
    :try_start_35
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_38
    .catch Lorg/apache/tools/ant/BuildException; {:try_start_35 .. :try_end_38} :catch_4c
    .catch Ljava/lang/Exception; {:try_start_35 .. :try_end_38} :catch_45

    :cond_38
    return-void

    :catchall_39
    move-exception v0

    if-eqz v2, :cond_44

    .line 85
    :try_start_3c
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_3f
    .catchall {:try_start_3c .. :try_end_3f} :catchall_40

    goto :goto_44

    :catchall_40
    move-exception v1

    :try_start_41
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_44
    :goto_44
    throw v0
    :try_end_45
    .catch Lorg/apache/tools/ant/BuildException; {:try_start_41 .. :try_end_45} :catch_4c
    .catch Ljava/lang/Exception; {:try_start_41 .. :try_end_45} :catch_45

    :catch_45
    move-exception v0

    .line 91
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :catch_4c
    move-exception v0

    .line 89
    throw v0

    .line 81
    :cond_4e
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "No nested XML specified"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setAppend(Z)V
    .registers 2

    .line 72
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/EchoXML;->append:Z

    return-void
.end method

.method public setFile(Ljava/io/File;)V
    .registers 2

    .line 55
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/EchoXML;->file:Ljava/io/File;

    return-void
.end method

.method public setNamespacePolicy(Lorg/apache/tools/ant/taskdefs/EchoXML$NamespacePolicy;)V
    .registers 2

    .line 64
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/EchoXML;->namespacePolicy:Lorg/apache/tools/ant/taskdefs/EchoXML$NamespacePolicy;

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.EchoXML.NamespacePolicy (org.apache.tools.ant.taskdefs.EchoXML$NamespacePolicy)
.class public Lorg/apache/tools/ant/taskdefs/EchoXML$NamespacePolicy;
.super Lorg/apache/tools/ant/types/EnumeratedAttribute;
.source "EchoXML.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/EchoXML;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "NamespacePolicy"
.end annotation


# static fields
.field private static final ALL:Ljava/lang/String; = "all"

.field public static final DEFAULT:Lorg/apache/tools/ant/taskdefs/EchoXML$NamespacePolicy;

.field private static final ELEMENTS:Ljava/lang/String; = "elementsOnly"

.field private static final IGNORE:Ljava/lang/String; = "ignore"


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 100
    new-instance v0, Lorg/apache/tools/ant/taskdefs/EchoXML$NamespacePolicy;

    const-string v1, "ignore"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/taskdefs/EchoXML$NamespacePolicy;-><init>(Ljava/lang/String;)V

    sput-object v0, Lorg/apache/tools/ant/taskdefs/EchoXML$NamespacePolicy;->DEFAULT:Lorg/apache/tools/ant/taskdefs/EchoXML$NamespacePolicy;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 103
    invoke-direct {p0}, Lorg/apache/tools/ant/types/EnumeratedAttribute;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 106
    invoke-direct {p0}, Lorg/apache/tools/ant/types/EnumeratedAttribute;-><init>()V

    .line 107
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/taskdefs/EchoXML$NamespacePolicy;->setValue(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getPolicy()Lorg/apache/tools/ant/util/DOMElementWriter$XmlNamespacePolicy;
    .registers 5

    .line 117
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/EchoXML$NamespacePolicy;->getValue()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ignore"

    .line 118
    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_f

    .line 119
    sget-object v0, Lorg/apache/tools/ant/util/DOMElementWriter$XmlNamespacePolicy;->IGNORE:Lorg/apache/tools/ant/util/DOMElementWriter$XmlNamespacePolicy;

    return-object v0

    :cond_f
    const-string v1, "elementsOnly"

    .line 121
    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1a

    .line 122
    sget-object v0, Lorg/apache/tools/ant/util/DOMElementWriter$XmlNamespacePolicy;->ONLY_QUALIFY_ELEMENTS:Lorg/apache/tools/ant/util/DOMElementWriter$XmlNamespacePolicy;

    return-object v0

    :cond_1a
    const-string v1, "all"

    .line 125
    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_25

    .line 126
    sget-object v0, Lorg/apache/tools/ant/util/DOMElementWriter$XmlNamespacePolicy;->QUALIFY_ALL:Lorg/apache/tools/ant/util/DOMElementWriter$XmlNamespacePolicy;

    return-object v0

    .line 128
    :cond_25
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Invalid namespace policy: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public getValues()[Ljava/lang/String;
    .registers 4

    const-string v0, "elementsOnly"

    const-string v1, "all"

    const-string v2, "ignore"

    .line 113
    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
