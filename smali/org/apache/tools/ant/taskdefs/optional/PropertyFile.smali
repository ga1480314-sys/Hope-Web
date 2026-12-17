###### Class org.apache.tools.ant.taskdefs.optional.PropertyFile (org.apache.tools.ant.taskdefs.optional.PropertyFile)
.class public Lorg/apache/tools/ant/taskdefs/optional/PropertyFile;
.super Lorg/apache/tools/ant/Task;
.source "PropertyFile.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;,
        Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Unit;
    }
.end annotation


# instance fields
.field private comment:Ljava/lang/String;

.field private entries:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector<",
            "Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;",
            ">;"
        }
    .end annotation
.end field

.field private properties:Ljava/util/Properties;

.field private propertyfile:Ljava/io/File;

.field private useJDKProperties:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 135
    invoke-direct {p0}, Lorg/apache/tools/ant/Task;-><init>()V

    .line 149
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile;->entries:Ljava/util/Vector;

    return-void
.end method

.method private checkParam(Ljava/io/File;)Z
    .registers 2

    if-eqz p1, :cond_4

    const/4 p1, 0x1

    goto :goto_5

    :cond_4
    const/4 p1, 0x0

    :goto_5
    return p1
.end method

.method private checkParameters()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 217
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile;->propertyfile:Ljava/io/File;

    invoke-direct {p0, v0}, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile;->checkParam(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 218
    :cond_9
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "file token must not be null."

    .line 219
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v0
.end method

.method private executeOperation()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 184
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile;->entries:Ljava/util/Vector;

    new-instance v1, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$$ExternalSyntheticLambda0;-><init>(Lorg/apache/tools/ant/taskdefs/optional/PropertyFile;)V

    invoke-virtual {v0, v1}, Ljava/util/Vector;->forEach(Ljava/util/function/Consumer;)V

    return-void
.end method

.method private readFile()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    const-string v0, "Updating property file: "

    const-string v1, "Creating new property file: "

    .line 188
    iget-boolean v2, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile;->useJDKProperties:Z

    if-eqz v2, :cond_10

    .line 191
    new-instance v2, Ljava/util/Properties;

    invoke-direct {v2}, Ljava/util/Properties;-><init>()V

    iput-object v2, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile;->properties:Ljava/util/Properties;

    goto :goto_17

    .line 193
    :cond_10
    new-instance v2, Lorg/apache/tools/ant/util/LayoutPreservingProperties;

    invoke-direct {v2}, Lorg/apache/tools/ant/util/LayoutPreservingProperties;-><init>()V

    iput-object v2, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile;->properties:Ljava/util/Properties;

    .line 196
    :goto_17
    :try_start_17
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile;->propertyfile:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_6b

    .line 197
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile;->propertyfile:Ljava/io/File;

    .line 198
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 197
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile;->log(Ljava/lang/String;)V

    .line 199
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile;->propertyfile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    new-array v1, v3, [Ljava/nio/file/OpenOption;

    invoke-static {v0, v1}, Ljava/nio/file/Files;->newInputStream(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/io/InputStream;

    move-result-object v0
    :try_end_42
    .catch Ljava/io/IOException; {:try_start_17 .. :try_end_42} :catch_a2

    .line 200
    :try_start_42
    new-instance v1, Ljava/io/BufferedInputStream;

    invoke-direct {v1, v0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_47
    .catchall {:try_start_42 .. :try_end_47} :catchall_5f

    .line 201
    :try_start_47
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile;->properties:Ljava/util/Properties;

    invoke-virtual {v2, v1}, Ljava/util/Properties;->load(Ljava/io/InputStream;)V
    :try_end_4c
    .catchall {:try_start_47 .. :try_end_4c} :catchall_55

    .line 202
    :try_start_4c
    invoke-virtual {v1}, Ljava/io/BufferedInputStream;->close()V
    :try_end_4f
    .catchall {:try_start_4c .. :try_end_4f} :catchall_5f

    if-eqz v0, :cond_95

    :try_start_51
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_54
    .catch Ljava/io/IOException; {:try_start_51 .. :try_end_54} :catch_a2

    goto :goto_95

    :catchall_55
    move-exception v2

    .line 199
    :try_start_56
    invoke-virtual {v1}, Ljava/io/BufferedInputStream;->close()V
    :try_end_59
    .catchall {:try_start_56 .. :try_end_59} :catchall_5a

    goto :goto_5e

    :catchall_5a
    move-exception v1

    :try_start_5b
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_5e
    throw v2
    :try_end_5f
    .catchall {:try_start_5b .. :try_end_5f} :catchall_5f

    :catchall_5f
    move-exception v1

    if-eqz v0, :cond_6a

    :try_start_62
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_65
    .catchall {:try_start_62 .. :try_end_65} :catchall_66

    goto :goto_6a

    :catchall_66
    move-exception v0

    :try_start_67
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6a
    :goto_6a
    throw v1

    .line 204
    :cond_6b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile;->propertyfile:Ljava/io/File;

    .line 205
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 204
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile;->log(Ljava/lang/String;)V

    .line 206
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile;->propertyfile:Ljava/io/File;

    .line 207
    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    new-array v1, v3, [Ljava/nio/file/OpenOption;

    invoke-static {v0, v1}, Ljava/nio/file/Files;->newOutputStream(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/io/OutputStream;

    move-result-object v0
    :try_end_8d
    .catch Ljava/io/IOException; {:try_start_67 .. :try_end_8d} :catch_a2

    .line 208
    :try_start_8d
    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V
    :try_end_90
    .catchall {:try_start_8d .. :try_end_90} :catchall_96

    if-eqz v0, :cond_95

    .line 209
    :try_start_92
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_95
    .catch Ljava/io/IOException; {:try_start_92 .. :try_end_95} :catch_a2

    :cond_95
    :goto_95
    return-void

    :catchall_96
    move-exception v1

    if-eqz v0, :cond_a1

    .line 206
    :try_start_99
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_9c
    .catchall {:try_start_99 .. :try_end_9c} :catchall_9d

    goto :goto_a1

    :catchall_9d
    move-exception v0

    :try_start_9e
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_a1
    :goto_a1
    throw v1
    :try_end_a2
    .catch Ljava/io/IOException; {:try_start_9e .. :try_end_a2} :catch_a2

    :catch_a2
    move-exception v0

    .line 212
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    invoke-virtual {v0}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private writeFile()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 250
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 252
    :try_start_5
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile;->properties:Ljava/util/Properties;

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile;->comment:Ljava/lang/String;

    invoke-virtual {v1, v0, v2}, Ljava/util/Properties;->store(Ljava/io/OutputStream;Ljava/lang/String;)V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_c} :catch_48

    .line 257
    :try_start_c
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile;->propertyfile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/nio/file/OpenOption;

    invoke-static {v1, v2}, Ljava/nio/file/Files;->newOutputStream(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/io/OutputStream;

    move-result-object v1
    :try_end_19
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_19} :catch_32

    .line 258
    :try_start_19
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/OutputStream;->write([B)V
    :try_end_20
    .catchall {:try_start_19 .. :try_end_20} :catchall_26

    if-eqz v1, :cond_25

    .line 259
    :try_start_22
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_25
    .catch Ljava/io/IOException; {:try_start_22 .. :try_end_25} :catch_32

    :cond_25
    return-void

    :catchall_26
    move-exception v0

    if-eqz v1, :cond_31

    .line 257
    :try_start_29
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_2c
    .catchall {:try_start_29 .. :try_end_2c} :catchall_2d

    goto :goto_31

    :catchall_2d
    move-exception v1

    :try_start_2e
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_31
    :goto_31
    throw v0
    :try_end_32
    .catch Ljava/io/IOException; {:try_start_2e .. :try_end_32} :catch_32

    :catch_32
    move-exception v0

    .line 260
    :try_start_33
    invoke-static {}, Lorg/apache/tools/ant/util/FileUtils;->getFileUtils()Lorg/apache/tools/ant/util/FileUtils;

    move-result-object v1

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile;->propertyfile:Ljava/io/File;

    invoke-virtual {v1, v2}, Lorg/apache/tools/ant/util/FileUtils;->tryHardToDelete(Ljava/io/File;)Z

    .line 261
    throw v0
    :try_end_3d
    .catch Ljava/io/IOException; {:try_start_33 .. :try_end_3d} :catch_3d

    :catch_3d
    move-exception v0

    .line 264
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;Lorg/apache/tools/ant/Location;)V

    throw v1

    :catch_48
    move-exception v0

    .line 254
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;Lorg/apache/tools/ant/Location;)V

    throw v1
.end method


# virtual methods
.method public createEntry()Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;
    .registers 3

    .line 178
    new-instance v0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;

    invoke-direct {v0}, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;-><init>()V

    .line 179
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile;->entries:Ljava/util/Vector;

    invoke-virtual {v1, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-object v0
.end method

.method public execute()V
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 167
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile;->checkParameters()V

    .line 168
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile;->readFile()V

    .line 169
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile;->executeOperation()V

    .line 170
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile;->writeFile()V

    return-void
.end method

.method synthetic lambda$executeOperation$0$org-apache-tools-ant-taskdefs-optional-PropertyFile(Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;)V
    .registers 3

    .line 184
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile;->properties:Ljava/util/Properties;

    invoke-virtual {p1, v0}, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->executeOn(Ljava/util/Properties;)V

    return-void
.end method

.method public setComment(Ljava/lang/String;)V
    .registers 2

    .line 236
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile;->comment:Ljava/lang/String;

    return-void
.end method

.method public setFile(Ljava/io/File;)V
    .registers 2

    .line 228
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile;->propertyfile:Ljava/io/File;

    return-void
.end method

.method public setJDKProperties(Z)V
    .registers 2

    .line 245
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile;->useJDKProperties:Z

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.optional.PropertyFile.Entry (org.apache.tools.ant.taskdefs.optional.PropertyFile$Entry)
.class public Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;
.super Ljava/lang/Object;
.source "PropertyFile.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/optional/PropertyFile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Entry"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry$Type;,
        Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry$Operation;
    }
.end annotation


# static fields
.field private static final DEFAULT_DATE_VALUE:Ljava/lang/String; = "now"

.field private static final DEFAULT_INT_VALUE:I = 0x0

.field private static final DEFAULT_STRING_VALUE:Ljava/lang/String; = ""


# instance fields
.field private defaultValue:Ljava/lang/String;

.field private field:I

.field private key:Ljava/lang/String;

.field private newValue:Ljava/lang/String;

.field private operation:I

.field private pattern:Ljava/lang/String;

.field private type:I

.field private value:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 276
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 281
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->key:Ljava/lang/String;

    const/4 v1, 0x2

    .line 282
    iput v1, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->type:I

    .line 283
    iput v1, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->operation:I

    .line 284
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->value:Ljava/lang/String;

    .line 285
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->defaultValue:Ljava/lang/String;

    .line 286
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->newValue:Ljava/lang/String;

    .line 287
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->pattern:Ljava/lang/String;

    const/4 v0, 0x5

    .line 288
    iput v0, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->field:I

    return-void
.end method

.method private checkParameters()V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 525
    iget v0, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->type:I

    const/4 v1, 0x1

    const/4 v2, 0x2

    if-ne v0, v2, :cond_28

    iget v3, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->operation:I

    if-eq v3, v1, :cond_b

    goto :goto_28

    .line 527
    :cond_b
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "- is not supported for string properties (key:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->key:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 530
    :cond_28
    :goto_28
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->value:Ljava/lang/String;

    const/4 v4, 0x0

    if-nez v3, :cond_45

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->defaultValue:Ljava/lang/String;

    if-nez v3, :cond_45

    iget v3, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->operation:I

    const/4 v5, 0x3

    if-ne v3, v5, :cond_37

    goto :goto_45

    .line 531
    :cond_37
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-array v1, v1, [Ljava/lang/Object;

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->key:Ljava/lang/String;

    aput-object v2, v1, v4

    const-string v2, "\"value\" and/or \"default\" attribute must be specified (key: %s)"

    invoke-direct {v0, v2, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    .line 535
    :cond_45
    :goto_45
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->key:Ljava/lang/String;

    if-eqz v3, :cond_5f

    if-ne v0, v2, :cond_5e

    .line 538
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->pattern:Ljava/lang/String;

    if-nez v0, :cond_50

    goto :goto_5e

    .line 539
    :cond_50
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-array v1, v1, [Ljava/lang/Object;

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->key:Ljava/lang/String;

    aput-object v2, v1, v4

    const-string v2, "pattern is not supported for string properties (key: %s)"

    invoke-direct {v0, v2, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    :cond_5e
    :goto_5e
    return-void

    .line 536
    :cond_5f
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "key is mandatory"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private executeDate(Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 411
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 413
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->pattern:Ljava/lang/String;

    if-nez v1, :cond_d

    const-string/jumbo v1, "yyyy/MM/dd HH:mm"

    .line 414
    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->pattern:Ljava/lang/String;

    .line 416
    :cond_d
    new-instance v1, Ljava/text/SimpleDateFormat;

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->pattern:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 418
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->getCurrentValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v2, "now"

    if-nez p1, :cond_1d

    move-object p1, v2

    .line 423
    :cond_1d
    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2c

    .line 424
    new-instance p1, Ljava/util/Date;

    invoke-direct {p1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, p1}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    goto :goto_33

    .line 427
    :cond_2c
    :try_start_2c
    invoke-virtual {v1, p1}, Ljava/text/DateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V
    :try_end_33
    .catch Ljava/text/ParseException; {:try_start_2c .. :try_end_33} :catch_33

    .line 433
    :catch_33
    :goto_33
    iget p1, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->operation:I

    const/4 v2, 0x2

    if-eq p1, v2, :cond_62

    .line 436
    :try_start_38
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->value:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    .line 437
    iget v2, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->operation:I
    :try_end_40
    .catch Ljava/lang/NumberFormatException; {:try_start_38 .. :try_end_40} :catch_4b

    const/4 v3, 0x1

    if-ne v2, v3, :cond_45

    mul-int/lit8 p1, p1, -0x1

    .line 443
    :cond_45
    iget v2, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->field:I

    invoke-virtual {v0, v2, p1}, Ljava/util/Calendar;->add(II)V

    goto :goto_62

    .line 441
    :catch_4b
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Value not an integer on "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 446
    :cond_62
    :goto_62
    invoke-virtual {v0}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->newValue:Ljava/lang/String;

    return-void
.end method

.method private executeInteger(Ljava/lang/String;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 460
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->pattern:Ljava/lang/String;

    if-eqz v0, :cond_c

    new-instance v0, Ljava/text/DecimalFormat;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->pattern:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;)V

    goto :goto_11

    .line 461
    :cond_c
    new-instance v0, Ljava/text/DecimalFormat;

    invoke-direct {v0}, Ljava/text/DecimalFormat;-><init>()V

    :goto_11
    const/4 v1, 0x0

    .line 463
    :try_start_12
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->getCurrentValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_21

    .line 465
    invoke-virtual {v0, p1}, Ljava/text/DecimalFormat;->parse(Ljava/lang/String;)Ljava/lang/Number;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1
    :try_end_20
    .catch Ljava/lang/NumberFormatException; {:try_start_12 .. :try_end_20} :catch_21
    .catch Ljava/text/ParseException; {:try_start_12 .. :try_end_20} :catch_21

    goto :goto_22

    :catch_21
    :cond_21
    move p1, v1

    .line 473
    :goto_22
    iget v2, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->operation:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_29

    move v1, p1

    goto :goto_43

    .line 477
    :cond_29
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->value:Ljava/lang/String;

    const/4 v3, 0x1

    if-eqz v2, :cond_37

    .line 479
    :try_start_2e
    invoke-virtual {v0, v2}, Ljava/text/DecimalFormat;->parse(Ljava/lang/String;)Ljava/lang/Number;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2
    :try_end_36
    .catch Ljava/lang/NumberFormatException; {:try_start_2e .. :try_end_36} :catch_37
    .catch Ljava/text/ParseException; {:try_start_2e .. :try_end_36} :catch_37

    goto :goto_38

    :catch_37
    :cond_37
    move v2, v3

    .line 485
    :goto_38
    iget v4, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->operation:I

    if-nez v4, :cond_3f

    add-int v1, p1, v2

    goto :goto_43

    :cond_3f
    if-ne v4, v3, :cond_43

    sub-int v1, p1, v2

    :cond_43
    :goto_43
    int-to-long v1, v1

    .line 492
    invoke-virtual {v0, v1, v2}, Ljava/text/DecimalFormat;->format(J)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->newValue:Ljava/lang/String;

    return-void
.end method

.method private executeString(Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 505
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->getCurrentValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, ""

    if-nez p1, :cond_9

    move-object p1, v0

    .line 511
    :cond_9
    iget v1, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->operation:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_10

    move-object v0, p1

    goto :goto_25

    :cond_10
    if-nez v1, :cond_25

    .line 514
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->value:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 516
    :cond_25
    :goto_25
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->newValue:Ljava/lang/String;

    return-void
.end method

.method private getCurrentValue(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 547
    iget v0, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->operation:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_35

    .line 550
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->value:Ljava/lang/String;

    if-eqz v0, :cond_f

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->defaultValue:Ljava/lang/String;

    if-nez v1, :cond_f

    move-object v1, v0

    goto :goto_10

    :cond_f
    const/4 v1, 0x0

    :goto_10
    if-nez v0, :cond_19

    .line 556
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->defaultValue:Ljava/lang/String;

    if-eqz v2, :cond_19

    if-eqz p1, :cond_19

    move-object v1, p1

    :cond_19
    if-nez v0, :cond_22

    .line 562
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->defaultValue:Ljava/lang/String;

    if-eqz v2, :cond_22

    if-nez p1, :cond_22

    move-object v1, v2

    :cond_22
    if-eqz v0, :cond_2b

    .line 569
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->defaultValue:Ljava/lang/String;

    if-eqz v2, :cond_2b

    if-eqz p1, :cond_2b

    move-object v1, v0

    :cond_2b
    if-eqz v0, :cond_3a

    .line 576
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->defaultValue:Ljava/lang/String;

    if-eqz v0, :cond_3a

    if-nez p1, :cond_3a

    move-object v1, v0

    goto :goto_3a

    :cond_35
    if-nez p1, :cond_39

    .line 580
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->defaultValue:Ljava/lang/String;

    :cond_39
    move-object v1, p1

    :cond_3a
    :goto_3a
    return-object v1
.end method


# virtual methods
.method protected executeOn(Ljava/util/Properties;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 370
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->checkParameters()V

    .line 372
    iget v0, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->operation:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_e

    .line 373
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->key:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/util/Properties;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 378
    :cond_e
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->key:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/util/Properties;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 380
    :try_start_16
    iget v1, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->type:I

    if-nez v1, :cond_1e

    .line 381
    invoke-direct {p0, v0}, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->executeInteger(Ljava/lang/String;)V

    goto :goto_43

    :cond_1e
    const/4 v2, 0x1

    if-ne v1, v2, :cond_25

    .line 383
    invoke-direct {p0, v0}, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->executeDate(Ljava/lang/String;)V

    goto :goto_43

    :cond_25
    const/4 v3, 0x2

    if-ne v1, v3, :cond_2c

    .line 385
    invoke-direct {p0, v0}, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->executeString(Ljava/lang/String;)V

    goto :goto_43

    .line 387
    :cond_2c
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Unknown operation type: %d"

    new-array v2, v2, [Ljava/lang/Object;

    iget v3, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->type:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0
    :try_end_3f
    .catch Ljava/lang/NullPointerException; {:try_start_16 .. :try_end_3f} :catch_3f

    :catch_3f
    move-exception v0

    .line 392
    invoke-virtual {v0}, Ljava/lang/NullPointerException;->printStackTrace()V

    .line 395
    :goto_43
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->newValue:Ljava/lang/String;

    if-nez v0, :cond_4b

    const-string v0, ""

    .line 396
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->newValue:Ljava/lang/String;

    .line 400
    :cond_4b
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->key:Ljava/lang/String;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->newValue:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Ljava/util/Properties;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public setDefault(Ljava/lang/String;)V
    .registers 2

    .line 331
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->defaultValue:Ljava/lang/String;

    return-void
.end method

.method public setKey(Ljava/lang/String;)V
    .registers 2

    .line 295
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->key:Ljava/lang/String;

    return-void
.end method

.method public setOperation(Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry$Operation;)V
    .registers 2

    .line 313
    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry$Operation;->getValue()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry$Operation;->toOperation(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->operation:I

    return-void
.end method

.method public setPattern(Ljava/lang/String;)V
    .registers 2

    .line 340
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->pattern:Ljava/lang/String;

    return-void
.end method

.method public setType(Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry$Type;)V
    .registers 2

    .line 321
    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry$Type;->getValue()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry$Type;->toType(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->type:I

    return-void
.end method

.method public setUnit(Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Unit;)V
    .registers 2

    .line 361
    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Unit;->getCalendarField()I

    move-result p1

    iput p1, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->field:I

    return-void
.end method

.method public setValue(Ljava/lang/String;)V
    .registers 2

    .line 303
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;->value:Ljava/lang/String;

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.optional.PropertyFile.Entry.Operation (org.apache.tools.ant.taskdefs.optional.PropertyFile$Entry$Operation)
.class public Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry$Operation;
.super Lorg/apache/tools/ant/types/EnumeratedAttribute;
.source "PropertyFile.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Operation"
.end annotation


# static fields
.field public static final DECREMENT_OPER:I = 0x1

.field public static final DELETE_OPER:I = 0x3

.field public static final EQUALS_OPER:I = 0x2

.field public static final INCREMENT_OPER:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 589
    invoke-direct {p0}, Lorg/apache/tools/ant/types/EnumeratedAttribute;-><init>()V

    return-void
.end method

.method public static toOperation(Ljava/lang/String;)I
    .registers 2

    const-string v0, "+"

    .line 613
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 p0, 0x0

    return p0

    :cond_a
    const-string v0, "-"

    .line 616
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    const/4 p0, 0x1

    return p0

    :cond_14
    const-string v0, "del"

    .line 619
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1e

    const/4 p0, 0x3

    return p0

    :cond_1e
    const/4 p0, 0x2

    return p0
.end method


# virtual methods
.method public getValues()[Ljava/lang/String;
    .registers 5

    const-string v0, "="

    const-string v1, "del"

    const-string v2, "+"

    const-string v3, "-"

    .line 604
    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.apache.tools.ant.taskdefs.optional.PropertyFile.Entry.Type (org.apache.tools.ant.taskdefs.optional.PropertyFile$Entry$Type)
.class public Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry$Type;
.super Lorg/apache/tools/ant/types/EnumeratedAttribute;
.source "PropertyFile.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Type"
.end annotation


# static fields
.field public static final DATE_TYPE:I = 0x1

.field public static final INTEGER_TYPE:I = 0x0

.field public static final STRING_TYPE:I = 0x2


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 629
    invoke-direct {p0}, Lorg/apache/tools/ant/types/EnumeratedAttribute;-><init>()V

    return-void
.end method

.method public static toType(Ljava/lang/String;)I
    .registers 2

    const-string v0, "int"

    .line 651
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 p0, 0x0

    return p0

    :cond_a
    const-string v0, "date"

    .line 654
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_14

    const/4 p0, 0x1

    return p0

    :cond_14
    const/4 p0, 0x2

    return p0
.end method


# virtual methods
.method public getValues()[Ljava/lang/String;
    .registers 4

    const-string v0, "date"

    const-string v1, "string"

    const-string v2, "int"

    .line 642
    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.apache.tools.ant.taskdefs.optional.PropertyFile.Unit (org.apache.tools.ant.taskdefs.optional.PropertyFile$Unit)
.class public Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Unit;
.super Lorg/apache/tools/ant/types/EnumeratedAttribute;
.source "PropertyFile.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/optional/PropertyFile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Unit"
.end annotation


# static fields
.field private static final DAY:Ljava/lang/String; = "day"

.field private static final HOUR:Ljava/lang/String; = "hour"

.field private static final MILLISECOND:Ljava/lang/String; = "millisecond"

.field private static final MINUTE:Ljava/lang/String; = "minute"

.field private static final MONTH:Ljava/lang/String; = "month"

.field private static final SECOND:Ljava/lang/String; = "second"

.field private static final UNITS:[Ljava/lang/String;

.field private static final WEEK:Ljava/lang/String; = "week"

.field private static final YEAR:Ljava/lang/String; = "year"


# instance fields
.field private calendarFields:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 8

    const-string v0, "millisecond"

    const-string v1, "second"

    const-string v2, "minute"

    const-string v3, "hour"

    const-string v4, "day"

    const-string/jumbo v5, "week"

    const-string v6, "month"

    const-string/jumbo v7, "year"

    .line 678
    filled-new-array/range {v0 .. v7}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Unit;->UNITS:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 4

    .line 684
    invoke-direct {p0}, Lorg/apache/tools/ant/types/EnumeratedAttribute;-><init>()V

    .line 681
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Unit;->calendarFields:Ljava/util/Map;

    const/16 v1, 0xe

    .line 686
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "millisecond"

    .line 685
    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 687
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Unit;->calendarFields:Ljava/util/Map;

    const/16 v1, 0xd

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "second"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 688
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Unit;->calendarFields:Ljava/util/Map;

    const/16 v1, 0xc

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "minute"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 689
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Unit;->calendarFields:Ljava/util/Map;

    const/16 v1, 0xb

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "hour"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 690
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Unit;->calendarFields:Ljava/util/Map;

    const/4 v1, 0x5

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "day"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 691
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Unit;->calendarFields:Ljava/util/Map;

    const/4 v1, 0x3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string/jumbo v2, "week"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 692
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Unit;->calendarFields:Ljava/util/Map;

    const/4 v1, 0x2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "month"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 693
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Unit;->calendarFields:Ljava/util/Map;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string/jumbo v2, "year"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public getCalendarField()I
    .registers 3

    .line 701
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Unit;->calendarFields:Ljava/util/Map;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Unit;->getValue()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public getValues()[Ljava/lang/String;
    .registers 2

    .line 707
    sget-object v0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Unit;->UNITS:[Ljava/lang/String;

    return-object v0
.end method

###### Class org.apache.tools.ant.taskdefs.optional.PropertyFile$$ExternalSyntheticLambda0 (org.apache.tools.ant.taskdefs.optional.PropertyFile$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lorg/apache/tools/ant/taskdefs/optional/PropertyFile;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/tools/ant/taskdefs/optional/PropertyFile;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$$ExternalSyntheticLambda0;->f$0:Lorg/apache/tools/ant/taskdefs/optional/PropertyFile;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$$ExternalSyntheticLambda0;->f$0:Lorg/apache/tools/ant/taskdefs/optional/PropertyFile;

    check-cast p1, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/taskdefs/optional/PropertyFile;->lambda$executeOperation$0$org-apache-tools-ant-taskdefs-optional-PropertyFile(Lorg/apache/tools/ant/taskdefs/optional/PropertyFile$Entry;)V

    return-void
.end method
