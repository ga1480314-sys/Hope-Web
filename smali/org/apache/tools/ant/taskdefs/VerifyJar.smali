###### Class org.apache.tools.ant.taskdefs.VerifyJar (org.apache.tools.ant.taskdefs.VerifyJar)
.class public Lorg/apache/tools/ant/taskdefs/VerifyJar;
.super Lorg/apache/tools/ant/taskdefs/AbstractJarSignerTask;
.source "VerifyJar.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/taskdefs/VerifyJar$BufferingOutputFilter;,
        Lorg/apache/tools/ant/taskdefs/VerifyJar$BufferingOutputFilterReader;
    }
.end annotation


# static fields
.field public static final ERROR_NO_FILE:Ljava/lang/String; = "Not found :"

.field public static final ERROR_NO_VERIFY:Ljava/lang/String; = "Failed to verify "

.field private static final VERIFIED_TEXT:Ljava/lang/String; = "jar verified."


# instance fields
.field private certificates:Z

.field private outputCache:Lorg/apache/tools/ant/taskdefs/VerifyJar$BufferingOutputFilter;

.field private savedStorePass:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 42
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/AbstractJarSignerTask;-><init>()V

    const/4 v0, 0x0

    .line 59
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/VerifyJar;->certificates:Z

    .line 60
    new-instance v0, Lorg/apache/tools/ant/taskdefs/VerifyJar$BufferingOutputFilter;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/taskdefs/VerifyJar$BufferingOutputFilter;-><init>(Lorg/apache/tools/ant/taskdefs/VerifyJar$1;)V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/VerifyJar;->outputCache:Lorg/apache/tools/ant/taskdefs/VerifyJar$BufferingOutputFilter;

    .line 62
    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/VerifyJar;->savedStorePass:Ljava/lang/String;

    return-void
.end method

.method private verifyOneJar(Ljava/io/File;)V
    .registers 5

    .line 146
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_94

    .line 149
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/VerifyJar;->createJarSigner()Lorg/apache/tools/ant/taskdefs/ExecTask;

    move-result-object v0

    .line 151
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/taskdefs/VerifyJar;->setCommonOptions(Lorg/apache/tools/ant/taskdefs/ExecTask;)V

    .line 152
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/taskdefs/VerifyJar;->bindToKeystore(Lorg/apache/tools/ant/taskdefs/ExecTask;)V

    .line 153
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/VerifyJar;->savedStorePass:Ljava/lang/String;

    if-eqz v1, :cond_1e

    const-string v1, "-storepass"

    .line 154
    invoke-virtual {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/VerifyJar;->addValue(Lorg/apache/tools/ant/taskdefs/ExecTask;Ljava/lang/String;)V

    .line 155
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/VerifyJar;->savedStorePass:Ljava/lang/String;

    invoke-virtual {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/VerifyJar;->addValue(Lorg/apache/tools/ant/taskdefs/ExecTask;Ljava/lang/String;)V

    :cond_1e
    const-string v1, "-verify"

    .line 159
    invoke-virtual {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/VerifyJar;->addValue(Lorg/apache/tools/ant/taskdefs/ExecTask;Ljava/lang/String;)V

    .line 161
    iget-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/VerifyJar;->certificates:Z

    if-eqz v1, :cond_2c

    const-string v1, "-certs"

    .line 162
    invoke-virtual {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/VerifyJar;->addValue(Lorg/apache/tools/ant/taskdefs/ExecTask;Ljava/lang/String;)V

    .line 166
    :cond_2c
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/VerifyJar;->addValue(Lorg/apache/tools/ant/taskdefs/ExecTask;Ljava/lang/String;)V

    .line 168
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/VerifyJar;->alias:Ljava/lang/String;

    if-eqz v1, :cond_3c

    .line 169
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/VerifyJar;->alias:Ljava/lang/String;

    invoke-virtual {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/VerifyJar;->addValue(Lorg/apache/tools/ant/taskdefs/ExecTask;Ljava/lang/String;)V

    .line 172
    :cond_3c
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Verifying JAR: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/apache/tools/ant/taskdefs/VerifyJar;->log(Ljava/lang/String;)V

    .line 173
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/VerifyJar;->outputCache:Lorg/apache/tools/ant/taskdefs/VerifyJar$BufferingOutputFilter;

    invoke-virtual {v1}, Lorg/apache/tools/ant/taskdefs/VerifyJar$BufferingOutputFilter;->clear()V

    .line 176
    :try_start_57
    invoke-virtual {v0}, Lorg/apache/tools/ant/taskdefs/ExecTask;->execute()V
    :try_end_5a
    .catch Lorg/apache/tools/ant/BuildException; {:try_start_57 .. :try_end_5a} :catch_5c

    const/4 v0, 0x0

    goto :goto_5d

    :catch_5c
    move-exception v0

    .line 180
    :goto_5d
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/VerifyJar;->outputCache:Lorg/apache/tools/ant/taskdefs/VerifyJar$BufferingOutputFilter;

    invoke-virtual {v1}, Lorg/apache/tools/ant/taskdefs/VerifyJar$BufferingOutputFilter;->toString()Ljava/lang/String;

    move-result-object v1

    if-eqz v0, :cond_76

    const-string/jumbo v2, "zip file closed"

    .line 183
    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_75

    const-string v0, "You are running jarsigner against a JVM with a known bug that manifests as an IllegalStateException."

    const/4 v2, 0x1

    .line 184
    invoke-virtual {p0, v0, v2}, Lorg/apache/tools/ant/taskdefs/VerifyJar;->log(Ljava/lang/String;I)V

    goto :goto_76

    .line 188
    :cond_75
    throw v0

    :cond_76
    :goto_76
    const-string v0, "jar verified."

    .line 191
    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_7f

    return-void

    .line 192
    :cond_7f
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to verify "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 147
    :cond_94
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Not found :"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method protected beginExecution()V
    .registers 2

    .line 121
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/VerifyJar;->storepass:Ljava/lang/String;

    if-eqz v0, :cond_c

    .line 122
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/VerifyJar;->storepass:Ljava/lang/String;

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/VerifyJar;->savedStorePass:Ljava/lang/String;

    const/4 v0, 0x0

    .line 123
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/taskdefs/VerifyJar;->setStorepass(Ljava/lang/String;)V

    .line 125
    :cond_c
    invoke-super {p0}, Lorg/apache/tools/ant/taskdefs/AbstractJarSignerTask;->beginExecution()V

    return-void
.end method

.method protected endExecution()V
    .registers 2

    .line 133
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/VerifyJar;->savedStorePass:Ljava/lang/String;

    if-eqz v0, :cond_a

    .line 134
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/taskdefs/VerifyJar;->setStorepass(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 135
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/VerifyJar;->savedStorePass:Ljava/lang/String;

    .line 137
    :cond_a
    invoke-super {p0}, Lorg/apache/tools/ant/taskdefs/AbstractJarSignerTask;->endExecution()V

    return-void
.end method

.method public execute()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 79
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/VerifyJar;->jar:Ljava/io/File;

    const/4 v1, 0x1

    if-eqz v0, :cond_7

    move v0, v1

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    if-nez v0, :cond_19

    .line 81
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/VerifyJar;->hasResources()Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_19

    .line 82
    :cond_11
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "jar must be set through jar attribute or nested filesets"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 85
    :cond_19
    :goto_19
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/VerifyJar;->beginExecution()V

    .line 88
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/VerifyJar;->getRedirector()Lorg/apache/tools/ant/types/RedirectorElement;

    move-result-object v0

    .line 89
    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/RedirectorElement;->setAlwaysLog(Z)V

    .line 90
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/RedirectorElement;->createOutputFilterChain()Lorg/apache/tools/ant/types/FilterChain;

    move-result-object v0

    .line 91
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/VerifyJar;->outputCache:Lorg/apache/tools/ant/taskdefs/VerifyJar$BufferingOutputFilter;

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/FilterChain;->add(Lorg/apache/tools/ant/filters/ChainableReader;)V

    .line 94
    :try_start_2c
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/VerifyJar;->createUnifiedSourcePath()Lorg/apache/tools/ant/types/Path;

    move-result-object v0

    .line 95
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Path;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_34
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_50

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/apache/tools/ant/types/Resource;

    .line 96
    const-class v2, Lorg/apache/tools/ant/types/resources/FileProvider;

    invoke-virtual {v1, v2}, Lorg/apache/tools/ant/types/Resource;->as(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/apache/tools/ant/types/resources/FileProvider;

    .line 97
    invoke-interface {v1}, Lorg/apache/tools/ant/types/resources/FileProvider;->getFile()Ljava/io/File;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/apache/tools/ant/taskdefs/VerifyJar;->verifyOneJar(Ljava/io/File;)V
    :try_end_4f
    .catchall {:try_start_2c .. :try_end_4f} :catchall_54

    goto :goto_34

    .line 100
    :cond_50
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/VerifyJar;->endExecution()V

    return-void

    :catchall_54
    move-exception v0

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/VerifyJar;->endExecution()V

    .line 101
    throw v0
.end method

.method public setCertificates(Z)V
    .registers 2

    .line 69
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/VerifyJar;->certificates:Z

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.VerifyJar.AnonymousClass1 (org.apache.tools.ant.taskdefs.VerifyJar$1)
.class synthetic Lorg/apache/tools/ant/taskdefs/VerifyJar$1;
.super Ljava/lang/Object;
.source "VerifyJar.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/VerifyJar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation

###### Class org.apache.tools.ant.taskdefs.VerifyJar.BufferingOutputFilter (org.apache.tools.ant.taskdefs.VerifyJar$BufferingOutputFilter)
.class Lorg/apache/tools/ant/taskdefs/VerifyJar$BufferingOutputFilter;
.super Ljava/lang/Object;
.source "VerifyJar.java"

# interfaces
.implements Lorg/apache/tools/ant/filters/ChainableReader;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/VerifyJar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "BufferingOutputFilter"
.end annotation


# instance fields
.field private buffer:Lorg/apache/tools/ant/taskdefs/VerifyJar$BufferingOutputFilterReader;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 199
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/apache/tools/ant/taskdefs/VerifyJar$1;)V
    .registers 2

    .line 199
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/VerifyJar$BufferingOutputFilter;-><init>()V

    return-void
.end method


# virtual methods
.method public chain(Ljava/io/Reader;)Ljava/io/Reader;
    .registers 3

    .line 205
    new-instance v0, Lorg/apache/tools/ant/taskdefs/VerifyJar$BufferingOutputFilterReader;

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/taskdefs/VerifyJar$BufferingOutputFilterReader;-><init>(Ljava/io/Reader;)V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/VerifyJar$BufferingOutputFilter;->buffer:Lorg/apache/tools/ant/taskdefs/VerifyJar$BufferingOutputFilterReader;

    return-object v0
.end method

.method public clear()V
    .registers 2

    .line 215
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/VerifyJar$BufferingOutputFilter;->buffer:Lorg/apache/tools/ant/taskdefs/VerifyJar$BufferingOutputFilterReader;

    if-eqz v0, :cond_7

    .line 216
    invoke-virtual {v0}, Lorg/apache/tools/ant/taskdefs/VerifyJar$BufferingOutputFilterReader;->clear()V

    :cond_7
    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    .line 211
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/VerifyJar$BufferingOutputFilter;->buffer:Lorg/apache/tools/ant/taskdefs/VerifyJar$BufferingOutputFilterReader;

    invoke-virtual {v0}, Lorg/apache/tools/ant/taskdefs/VerifyJar$BufferingOutputFilterReader;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.apache.tools.ant.taskdefs.VerifyJar.BufferingOutputFilterReader (org.apache.tools.ant.taskdefs.VerifyJar$BufferingOutputFilterReader)
.class Lorg/apache/tools/ant/taskdefs/VerifyJar$BufferingOutputFilterReader;
.super Ljava/io/Reader;
.source "VerifyJar.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/VerifyJar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "BufferingOutputFilterReader"
.end annotation


# instance fields
.field private buffer:Ljava/lang/StringBuffer;

.field private next:Ljava/io/Reader;


# direct methods
.method public constructor <init>(Ljava/io/Reader;)V
    .registers 3

    .line 230
    invoke-direct {p0}, Ljava/io/Reader;-><init>()V

    .line 228
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/VerifyJar$BufferingOutputFilterReader;->buffer:Ljava/lang/StringBuffer;

    .line 231
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/VerifyJar$BufferingOutputFilterReader;->next:Ljava/io/Reader;

    return-void
.end method


# virtual methods
.method public clear()V
    .registers 2

    .line 255
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/VerifyJar$BufferingOutputFilterReader;->buffer:Ljava/lang/StringBuffer;

    return-void
.end method

.method public close()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 246
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/VerifyJar$BufferingOutputFilterReader;->next:Ljava/io/Reader;

    invoke-virtual {v0}, Ljava/io/Reader;->close()V

    return-void
.end method

.method public read([CII)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 237
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/VerifyJar$BufferingOutputFilterReader;->next:Ljava/io/Reader;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/Reader;->read([CII)I

    move-result v0

    .line 239
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/VerifyJar$BufferingOutputFilterReader;->buffer:Ljava/lang/StringBuffer;

    invoke-virtual {v1, p1, p2, p3}, Ljava/lang/StringBuffer;->append([CII)Ljava/lang/StringBuffer;

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    .line 251
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/VerifyJar$BufferingOutputFilterReader;->buffer:Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
