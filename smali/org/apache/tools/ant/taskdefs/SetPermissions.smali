###### Class org.apache.tools.ant.taskdefs.SetPermissions (org.apache.tools.ant.taskdefs.SetPermissions)
.class public Lorg/apache/tools/ant/taskdefs/SetPermissions;
.super Lorg/apache/tools/ant/Task;
.source "SetPermissions.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;
    }
.end annotation


# instance fields
.field private failonerror:Z

.field private nonPosixMode:Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;

.field private final permissions:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/nio/file/attribute/PosixFilePermission;",
            ">;"
        }
    .end annotation
.end field

.field private resources:Lorg/apache/tools/ant/types/resources/Resources;


# direct methods
.method public static synthetic $r8$lambda$U_QlcWB8Xuvutp-FPuoHlo0M96U(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$X14yI0DKSIkku-nNGcfd2Se_NAM(Lorg/apache/tools/ant/taskdefs/SetPermissions;Ljava/nio/file/Path;)V
    .registers 2

    invoke-direct {p0, p1}, Lorg/apache/tools/ant/taskdefs/SetPermissions;->posixPermissionsNotSupported(Ljava/nio/file/Path;)V

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 54
    invoke-direct {p0}, Lorg/apache/tools/ant/Task;-><init>()V

    .line 55
    const-class v0, Ljava/nio/file/attribute/PosixFilePermission;

    .line 56
    invoke-static {v0}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/SetPermissions;->permissions:Ljava/util/Set;

    const/4 v0, 0x0

    .line 57
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/SetPermissions;->resources:Lorg/apache/tools/ant/types/resources/Resources;

    const/4 v0, 0x1

    .line 58
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/SetPermissions;->failonerror:Z

    .line 59
    sget-object v0, Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;->fail:Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/SetPermissions;->nonPosixMode:Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;

    return-void
.end method

.method private isWritable()Z
    .registers 3

    .line 226
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/SetPermissions;->permissions:Ljava/util/Set;

    sget-object v1, Ljava/nio/file/attribute/PosixFilePermission;->OWNER_WRITE:Ljava/nio/file/attribute/PosixFilePermission;

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_21

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/SetPermissions;->permissions:Ljava/util/Set;

    sget-object v1, Ljava/nio/file/attribute/PosixFilePermission;->GROUP_WRITE:Ljava/nio/file/attribute/PosixFilePermission;

    .line 227
    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_21

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/SetPermissions;->permissions:Ljava/util/Set;

    sget-object v1, Ljava/nio/file/attribute/PosixFilePermission;->OTHERS_WRITE:Ljava/nio/file/attribute/PosixFilePermission;

    .line 228
    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1f

    goto :goto_21

    :cond_1f
    const/4 v0, 0x0

    goto :goto_22

    :cond_21
    :goto_21
    const/4 v0, 0x1

    :goto_22
    return v0
.end method

.method static synthetic lambda$setPermissions$0(Ljava/lang/String;)Z
    .registers 1

    .line 90
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method static synthetic lambda$setPermissions$1(Ljava/lang/String;)Ljava/nio/file/attribute/PosixFilePermission;
    .registers 2

    .line 91
    const-class v0, Ljava/nio/file/attribute/PosixFilePermission;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Ljava/nio/file/attribute/PosixFilePermission;

    return-object p0
.end method

.method private varargs maybeThrowException(Ljava/lang/Exception;Ljava/lang/String;[Ljava/lang/Object;)V
    .registers 4

    .line 170
    invoke-static {p2, p3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    .line 171
    iget-boolean p3, p0, Lorg/apache/tools/ant/taskdefs/SetPermissions;->failonerror:Z

    if-eqz p3, :cond_15

    .line 172
    instance-of p3, p1, Lorg/apache/tools/ant/BuildException;

    if-eqz p3, :cond_f

    .line 173
    check-cast p1, Lorg/apache/tools/ant/BuildException;

    throw p1

    .line 175
    :cond_f
    new-instance p3, Lorg/apache/tools/ant/BuildException;

    invoke-direct {p3, p2, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p3

    .line 177
    :cond_15
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "Warning: "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Lorg/apache/tools/ant/taskdefs/SetPermissions;->log(Ljava/lang/String;I)V

    return-void
.end method

.method private posixPermissionsNotSupported(Ljava/nio/file/Path;)V
    .registers 7

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string v3, "the associated path \'%s\' does not support the PosixFileAttributeView"

    .line 181
    invoke-static {v3, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 184
    sget-object v3, Lorg/apache/tools/ant/taskdefs/SetPermissions$1;->$SwitchMap$org$apache$tools$ant$taskdefs$SetPermissions$NonPosixMode:[I

    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/SetPermissions;->nonPosixMode:Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;

    invoke-virtual {v4}, Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;->ordinal()I

    move-result v4

    aget v3, v3, v4

    if-eq v3, v0, :cond_3d

    const/4 v4, 0x2

    if-eq v3, v4, :cond_2a

    const/4 v1, 0x3

    if-eq v3, v1, :cond_26

    const/4 v0, 0x4

    if-eq v3, v0, :cond_22

    goto :goto_3c

    .line 194
    :cond_22
    invoke-direct {p0, p1, v2}, Lorg/apache/tools/ant/taskdefs/SetPermissions;->tryDos(Ljava/nio/file/Path;Z)V

    goto :goto_3c

    .line 191
    :cond_26
    invoke-direct {p0, p1, v0}, Lorg/apache/tools/ant/taskdefs/SetPermissions;->tryDos(Ljava/nio/file/Path;Z)V

    goto :goto_3c

    .line 188
    :cond_2a
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Warning: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, v2}, Lorg/apache/tools/ant/taskdefs/SetPermissions;->log(Ljava/lang/String;I)V

    :goto_3c
    return-void

    .line 186
    :cond_3d
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    invoke-direct {p1, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private tryDos(Ljava/nio/file/Path;Z)V
    .registers 8

    const-string v0, "Falling back to DosFileAttributeView"

    const/4 v1, 0x4

    .line 200
    invoke-virtual {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/SetPermissions;->log(Ljava/lang/String;I)V

    .line 201
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/SetPermissions;->isWritable()Z

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    .line 202
    const-class v2, Ljava/nio/file/attribute/DosFileAttributeView;

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/nio/file/LinkOption;

    invoke-static {p1, v2, v4}, Ljava/nio/file/Files;->getFileAttributeView(Ljava/nio/file/Path;Ljava/lang/Class;[Ljava/nio/file/LinkOption;)Ljava/nio/file/attribute/FileAttributeView;

    move-result-object v2

    check-cast v2, Ljava/nio/file/attribute/DosFileAttributeView;

    if-eqz v2, :cond_3a

    .line 205
    :try_start_19
    invoke-interface {v2, v0}, Ljava/nio/file/attribute/DosFileAttributeView;->setReadOnly(Z)V
    :try_end_1c
    .catch Ljava/io/IOException; {:try_start_19 .. :try_end_1c} :catch_28
    .catch Ljava/lang/SecurityException; {:try_start_19 .. :try_end_1c} :catch_1d

    goto :goto_58

    :catch_1d
    new-array p2, v1, [Ljava/lang/Object;

    aput-object p1, p2, v3

    const/4 p1, 0x0

    const-string v0, "the SecurityManager denies role accessUserInformation or write access for SecurityManager.checkWrite for resource \'%s\'"

    .line 210
    invoke-direct {p0, p1, v0, p2}, Lorg/apache/tools/ant/taskdefs/SetPermissions;->maybeThrowException(Ljava/lang/Exception;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_58

    :catch_28
    move-exception p2

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p1, v0, v3

    .line 208
    invoke-virtual {p2}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v1

    const-string p1, "Failed to set permissions on \'%s\' due to %s"

    .line 207
    invoke-direct {p0, p2, p1, v0}, Lorg/apache/tools/ant/taskdefs/SetPermissions;->maybeThrowException(Ljava/lang/Exception;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_58

    :cond_3a
    new-array v0, v1, [Ljava/lang/Object;

    aput-object p1, v0, v3

    const-string p1, "the associated path \'%s\' does not support the DosFileAttributeView"

    .line 215
    invoke-static {p1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    if-nez p2, :cond_59

    .line 221
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Warning: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, v3}, Lorg/apache/tools/ant/taskdefs/SetPermissions;->log(Ljava/lang/String;I)V

    :goto_58
    return-void

    .line 219
    :cond_59
    new-instance p2, Lorg/apache/tools/ant/BuildException;

    invoke-direct {p2, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p2
.end method


# virtual methods
.method public add(Lorg/apache/tools/ant/types/ResourceCollection;)V
    .registers 3

    .line 134
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/SetPermissions;->resources:Lorg/apache/tools/ant/types/resources/Resources;

    if-nez v0, :cond_b

    .line 135
    new-instance v0, Lorg/apache/tools/ant/types/resources/Resources;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/resources/Resources;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/SetPermissions;->resources:Lorg/apache/tools/ant/types/resources/Resources;

    .line 137
    :cond_b
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/SetPermissions;->resources:Lorg/apache/tools/ant/types/resources/Resources;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/resources/Resources;->add(Lorg/apache/tools/ant/types/ResourceCollection;)V

    return-void
.end method

.method public execute()V
    .registers 10

    .line 142
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/SetPermissions;->resources:Lorg/apache/tools/ant/types/resources/Resources;

    if-eqz v0, :cond_60

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 147
    :try_start_7
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/Resources;->iterator()Ljava/util/Iterator;

    move-result-object v0
    :try_end_b
    .catch Ljava/lang/ClassCastException; {:try_start_7 .. :try_end_b} :catch_4e
    .catch Ljava/lang/SecurityException; {:try_start_7 .. :try_end_b} :catch_43
    .catch Lorg/apache/tools/ant/BuildException; {:try_start_7 .. :try_end_b} :catch_38

    move-object v4, v2

    :goto_c
    :try_start_c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/apache/tools/ant/types/Resource;
    :try_end_18
    .catch Ljava/lang/ClassCastException; {:try_start_c .. :try_end_18} :catch_4e
    .catch Ljava/lang/SecurityException; {:try_start_c .. :try_end_18} :catch_44
    .catch Lorg/apache/tools/ant/BuildException; {:try_start_c .. :try_end_18} :catch_38

    .line 150
    :try_start_18
    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/SetPermissions;->permissions:Ljava/util/Set;

    new-instance v6, Lorg/apache/tools/ant/taskdefs/SetPermissions$$ExternalSyntheticLambda0;

    invoke-direct {v6, p0}, Lorg/apache/tools/ant/taskdefs/SetPermissions$$ExternalSyntheticLambda0;-><init>(Lorg/apache/tools/ant/taskdefs/SetPermissions;)V

    invoke-static {v5, v4, v6}, Lorg/apache/tools/ant/util/PermissionUtils;->setPermissions(Lorg/apache/tools/ant/types/Resource;Ljava/util/Set;Ljava/util/function/Consumer;)V
    :try_end_22
    .catch Ljava/io/IOException; {:try_start_18 .. :try_end_22} :catch_25
    .catch Ljava/lang/ClassCastException; {:try_start_18 .. :try_end_22} :catch_4e
    .catch Ljava/lang/SecurityException; {:try_start_18 .. :try_end_22} :catch_23
    .catch Lorg/apache/tools/ant/BuildException; {:try_start_18 .. :try_end_22} :catch_38

    goto :goto_36

    :catch_23
    move-object v4, v5

    goto :goto_44

    :catch_25
    move-exception v4

    :try_start_26
    const-string v6, "Failed to set permissions on \'%s\' due to %s"

    const/4 v7, 0x2

    new-array v7, v7, [Ljava/lang/Object;

    aput-object v5, v7, v3

    .line 152
    invoke-virtual {v4}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v8

    aput-object v8, v7, v1

    invoke-direct {p0, v4, v6, v7}, Lorg/apache/tools/ant/taskdefs/SetPermissions;->maybeThrowException(Ljava/lang/Exception;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_36
    .catch Ljava/lang/ClassCastException; {:try_start_26 .. :try_end_36} :catch_4e
    .catch Ljava/lang/SecurityException; {:try_start_26 .. :try_end_36} :catch_23
    .catch Lorg/apache/tools/ant/BuildException; {:try_start_26 .. :try_end_36} :catch_38

    :goto_36
    move-object v4, v5

    goto :goto_c

    :catch_38
    move-exception v0

    .line 165
    invoke-virtual {v0}, Lorg/apache/tools/ant/BuildException;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    invoke-direct {p0, v0, v1, v2}, Lorg/apache/tools/ant/taskdefs/SetPermissions;->maybeThrowException(Ljava/lang/Exception;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_5f

    :catch_43
    move-object v4, v2

    :catch_44
    :goto_44
    new-array v0, v1, [Ljava/lang/Object;

    aput-object v4, v0, v3

    const-string v1, "the SecurityManager denies role accessUserInformation or write access for SecurityManager.checkWrite for resource \'%s\'"

    .line 160
    invoke-direct {p0, v2, v1, v0}, Lorg/apache/tools/ant/taskdefs/SetPermissions;->maybeThrowException(Ljava/lang/Exception;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_5f

    :catch_4e
    new-array v0, v1, [Ljava/lang/Object;

    .line 156
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/SetPermissions;->permissions:Ljava/util/Set;

    const-string v4, ", "

    .line 158
    invoke-static {v1, v4}, Lorg/apache/tools/ant/util/StringUtils;->join(Ljava/util/Collection;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v3

    const-string v1, "some specified permissions are not of type PosixFilePermission: %s"

    .line 156
    invoke-direct {p0, v2, v1, v0}, Lorg/apache/tools/ant/taskdefs/SetPermissions;->maybeThrowException(Ljava/lang/Exception;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_5f
    :goto_5f
    return-void

    .line 143
    :cond_60
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "At least one resource-collection is required"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setFailOnError(Z)V
    .registers 2

    .line 115
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/SetPermissions;->failonerror:Z

    return-void
.end method

.method public setMode(Ljava/lang/String;)V
    .registers 3

    const/16 v0, 0x8

    .line 102
    invoke-static {p1, v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result p1

    .line 103
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/SetPermissions;->permissions:Ljava/util/Set;

    invoke-static {p1}, Lorg/apache/tools/ant/util/PermissionUtils;->permissionsFromMode(I)Ljava/util/Set;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method public setNonPosixMode(Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;)V
    .registers 2

    .line 126
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/SetPermissions;->nonPosixMode:Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;

    return-void
.end method

.method public setPermissions(Ljava/lang/String;)V
    .registers 4

    if-eqz p1, :cond_34

    const-string v0, ","

    .line 88
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lorg/apache/tools/ant/taskdefs/SetPermissions$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lorg/apache/tools/ant/taskdefs/SetPermissions$$ExternalSyntheticLambda1;-><init>()V

    .line 89
    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lorg/apache/tools/ant/taskdefs/SetPermissions$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lorg/apache/tools/ant/taskdefs/SetPermissions$$ExternalSyntheticLambda2;-><init>()V

    .line 90
    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lorg/apache/tools/ant/taskdefs/SetPermissions$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lorg/apache/tools/ant/taskdefs/SetPermissions$$ExternalSyntheticLambda3;-><init>()V

    .line 91
    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p1

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/SetPermissions;->permissions:Ljava/util/Set;

    .line 92
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lorg/apache/tools/ant/taskdefs/SetPermissions$$ExternalSyntheticLambda4;

    invoke-direct {v1, v0}, Lorg/apache/tools/ant/taskdefs/SetPermissions$$ExternalSyntheticLambda4;-><init>(Ljava/util/Set;)V

    invoke-interface {p1, v1}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    :cond_34
    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.SetPermissions.AnonymousClass1 (org.apache.tools.ant.taskdefs.SetPermissions$1)
.class synthetic Lorg/apache/tools/ant/taskdefs/SetPermissions$1;
.super Ljava/lang/Object;
.source "SetPermissions.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/SetPermissions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$org$apache$tools$ant$taskdefs$SetPermissions$NonPosixMode:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 184
    invoke-static {}, Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;->values()[Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lorg/apache/tools/ant/taskdefs/SetPermissions$1;->$SwitchMap$org$apache$tools$ant$taskdefs$SetPermissions$NonPosixMode:[I

    :try_start_9
    sget-object v1, Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;->fail:Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;

    invoke-virtual {v1}, Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Lorg/apache/tools/ant/taskdefs/SetPermissions$1;->$SwitchMap$org$apache$tools$ant$taskdefs$SetPermissions$NonPosixMode:[I

    sget-object v1, Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;->pass:Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;

    invoke-virtual {v1}, Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    :try_start_1d
    sget-object v0, Lorg/apache/tools/ant/taskdefs/SetPermissions$1;->$SwitchMap$org$apache$tools$ant$taskdefs$SetPermissions$NonPosixMode:[I

    sget-object v1, Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;->tryDosOrFail:Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;

    invoke-virtual {v1}, Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_28} :catch_28

    :catch_28
    :try_start_28
    sget-object v0, Lorg/apache/tools/ant/taskdefs/SetPermissions$1;->$SwitchMap$org$apache$tools$ant$taskdefs$SetPermissions$NonPosixMode:[I

    sget-object v1, Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;->tryDosOrPass:Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;

    invoke-virtual {v1}, Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_33
    .catch Ljava/lang/NoSuchFieldError; {:try_start_28 .. :try_end_33} :catch_33

    :catch_33
    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.SetPermissions.NonPosixMode (org.apache.tools.ant.taskdefs.SetPermissions$NonPosixMode)
.class public final enum Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;
.super Ljava/lang/Enum;
.source "SetPermissions.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/SetPermissions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "NonPosixMode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;

.field public static final enum fail:Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;

.field public static final enum pass:Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;

.field public static final enum tryDosOrFail:Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;

.field public static final enum tryDosOrPass:Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;


# direct methods
.method private static synthetic $values()[Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;
    .registers 3

    const/4 v0, 0x4

    new-array v0, v0, [Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;

    const/4 v1, 0x0

    .line 65
    sget-object v2, Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;->fail:Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;->pass:Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;->tryDosOrFail:Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;->tryDosOrPass:Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;

    aput-object v2, v0, v1

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 67
    new-instance v0, Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;

    const-string v1, "fail"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;->fail:Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;

    .line 69
    new-instance v0, Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;

    const-string v1, "pass"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;->pass:Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;

    .line 74
    new-instance v0, Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;

    const-string v1, "tryDosOrFail"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;->tryDosOrFail:Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;

    .line 79
    new-instance v0, Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;

    const-string v1, "tryDosOrPass"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;->tryDosOrPass:Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;

    .line 65
    invoke-static {}, Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;->$values()[Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;->$VALUES:[Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 65
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;
    .registers 2

    .line 65
    const-class v0, Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;

    return-object p0
.end method

.method public static values()[Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;
    .registers 1

    .line 65
    sget-object v0, Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;->$VALUES:[Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;

    invoke-virtual {v0}, [Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/apache/tools/ant/taskdefs/SetPermissions$NonPosixMode;

    return-object v0
.end method

###### Class org.apache.tools.ant.taskdefs.SetPermissions$$ExternalSyntheticLambda0 (org.apache.tools.ant.taskdefs.SetPermissions$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/SetPermissions$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lorg/apache/tools/ant/taskdefs/SetPermissions;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/tools/ant/taskdefs/SetPermissions;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/SetPermissions$$ExternalSyntheticLambda0;->f$0:Lorg/apache/tools/ant/taskdefs/SetPermissions;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/SetPermissions$$ExternalSyntheticLambda0;->f$0:Lorg/apache/tools/ant/taskdefs/SetPermissions;

    check-cast p1, Ljava/nio/file/Path;

    invoke-static {v0, p1}, Lorg/apache/tools/ant/taskdefs/SetPermissions;->$r8$lambda$X14yI0DKSIkku-nNGcfd2Se_NAM(Lorg/apache/tools/ant/taskdefs/SetPermissions;Ljava/nio/file/Path;)V

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.SetPermissions$$ExternalSyntheticLambda1 (org.apache.tools.ant.taskdefs.SetPermissions$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/SetPermissions$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lorg/apache/tools/ant/taskdefs/SetPermissions;->$r8$lambda$U_QlcWB8Xuvutp-FPuoHlo0M96U(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.taskdefs.SetPermissions$$ExternalSyntheticLambda2 (org.apache.tools.ant.taskdefs.SetPermissions$$ExternalSyntheticLambda2)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/SetPermissions$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lorg/apache/tools/ant/taskdefs/SetPermissions;->lambda$setPermissions$0(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

###### Class org.apache.tools.ant.taskdefs.SetPermissions$$ExternalSyntheticLambda3 (org.apache.tools.ant.taskdefs.SetPermissions$$ExternalSyntheticLambda3)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/SetPermissions$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lorg/apache/tools/ant/taskdefs/SetPermissions;->lambda$setPermissions$1(Ljava/lang/String;)Ljava/nio/file/attribute/PosixFilePermission;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.taskdefs.SetPermissions$$ExternalSyntheticLambda4 (org.apache.tools.ant.taskdefs.SetPermissions$$ExternalSyntheticLambda4)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/SetPermissions$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Ljava/util/Set;


# direct methods
.method public synthetic constructor <init>(Ljava/util/Set;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/SetPermissions$$ExternalSyntheticLambda4;->f$0:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/SetPermissions$$ExternalSyntheticLambda4;->f$0:Ljava/util/Set;

    check-cast p1, Ljava/nio/file/attribute/PosixFilePermission;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method
