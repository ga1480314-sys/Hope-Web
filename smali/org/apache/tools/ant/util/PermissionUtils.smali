###### Class org.apache.tools.ant.util.PermissionUtils (org.apache.tools.ant.util.PermissionUtils)
.class public Lorg/apache/tools/ant/util/PermissionUtils;
.super Ljava/lang/Object;
.source "PermissionUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/util/PermissionUtils$FileType;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addPermissions(Ljava/util/Set;Ljava/lang/String;J)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/nio/file/attribute/PosixFilePermission;",
            ">;",
            "Ljava/lang/String;",
            "J)V"
        }
    .end annotation

    const-wide/16 v0, 0x1

    and-long v2, p2, v0

    cmp-long v0, v2, v0

    if-nez v0, :cond_22

    .line 189
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "_EXECUTE"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/nio/file/attribute/PosixFilePermission;->valueOf(Ljava/lang/String;)Ljava/nio/file/attribute/PosixFilePermission;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_22
    const-wide/16 v0, 0x2

    and-long v2, p2, v0

    cmp-long v0, v2, v0

    if-nez v0, :cond_44

    .line 192
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "_WRITE"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/nio/file/attribute/PosixFilePermission;->valueOf(Ljava/lang/String;)Ljava/nio/file/attribute/PosixFilePermission;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_44
    const-wide/16 v0, 0x4

    and-long/2addr p2, v0

    cmp-long p2, p2, v0

    if-nez p2, :cond_65

    .line 195
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "_READ"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/nio/file/attribute/PosixFilePermission;->valueOf(Ljava/lang/String;)Ljava/nio/file/attribute/PosixFilePermission;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_65
    return-void
.end method

.method public static getPermissions(Lorg/apache/tools/ant/types/Resource;Ljava/util/function/Function;)Ljava/util/Set;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/tools/ant/types/Resource;",
            "Ljava/util/function/Function<",
            "Ljava/nio/file/Path;",
            "Ljava/util/Set<",
            "Ljava/nio/file/attribute/PosixFilePermission;",
            ">;>;)",
            "Ljava/util/Set<",
            "Ljava/nio/file/attribute/PosixFilePermission;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 155
    const-class v0, Lorg/apache/tools/ant/types/resources/FileProvider;

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/Resource;->as(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/resources/FileProvider;

    if-eqz v0, :cond_31

    .line 157
    invoke-interface {v0}, Lorg/apache/tools/ant/types/resources/FileProvider;->getFile()Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p0

    .line 158
    const-class v0, Ljava/nio/file/attribute/PosixFileAttributeView;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/nio/file/LinkOption;

    .line 159
    invoke-static {p0, v0, v1}, Ljava/nio/file/Files;->getFileAttributeView(Ljava/nio/file/Path;Ljava/lang/Class;[Ljava/nio/file/LinkOption;)Ljava/nio/file/attribute/FileAttributeView;

    move-result-object v0

    check-cast v0, Ljava/nio/file/attribute/PosixFileAttributeView;

    if-eqz v0, :cond_28

    .line 161
    invoke-interface {v0}, Ljava/nio/file/attribute/PosixFileAttributeView;->readAttributes()Ljava/nio/file/attribute/PosixFileAttributes;

    move-result-object p0

    invoke-interface {p0}, Ljava/nio/file/attribute/PosixFileAttributes;->permissions()Ljava/util/Set;

    move-result-object p0

    return-object p0

    :cond_28
    if-eqz p1, :cond_40

    .line 163
    invoke-interface {p1, p0}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Set;

    return-object p0

    .line 165
    :cond_31
    instance-of p1, p0, Lorg/apache/tools/ant/types/resources/ArchiveResource;

    if-eqz p1, :cond_40

    .line 166
    check-cast p0, Lorg/apache/tools/ant/types/resources/ArchiveResource;

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ArchiveResource;->getMode()I

    move-result p0

    invoke-static {p0}, Lorg/apache/tools/ant/util/PermissionUtils;->permissionsFromMode(I)Ljava/util/Set;

    move-result-object p0

    return-object p0

    .line 168
    :cond_40
    const-class p0, Ljava/nio/file/attribute/PosixFilePermission;

    invoke-static {p0}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object p0

    return-object p0
.end method

.method public static modeFromPermissions(Ljava/util/Set;Lorg/apache/tools/ant/util/PermissionUtils$FileType;)I
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/nio/file/attribute/PosixFilePermission;",
            ">;",
            "Lorg/apache/tools/ant/util/PermissionUtils$FileType;",
            ")I"
        }
    .end annotation

    .line 56
    sget-object v0, Lorg/apache/tools/ant/util/PermissionUtils$1;->$SwitchMap$org$apache$tools$ant$util$PermissionUtils$FileType:[I

    invoke-virtual {p1}, Lorg/apache/tools/ant/util/PermissionUtils$FileType;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    const/4 v1, 0x3

    if-eq p1, v0, :cond_18

    const/4 v0, 0x2

    if-eq p1, v0, :cond_15

    if-eq p1, v1, :cond_13

    const/4 p1, 0x0

    goto :goto_1a

    :cond_13
    const/4 p1, 0x4

    goto :goto_1a

    :cond_15
    const/16 p1, 0x8

    goto :goto_1a

    :cond_18
    const/16 p1, 0xa

    :goto_1a
    shl-int/2addr p1, v1

    shl-int/2addr p1, v1

    int-to-long v2, p1

    const-string p1, "OWNER"

    .line 73
    invoke-static {p0, p1}, Lorg/apache/tools/ant/util/PermissionUtils;->modeFromPermissions(Ljava/util/Set;Ljava/lang/String;)J

    move-result-wide v4

    or-long/2addr v2, v4

    long-to-int p1, v2

    shl-int/2addr p1, v1

    int-to-long v2, p1

    const-string p1, "GROUP"

    .line 75
    invoke-static {p0, p1}, Lorg/apache/tools/ant/util/PermissionUtils;->modeFromPermissions(Ljava/util/Set;Ljava/lang/String;)J

    move-result-wide v4

    or-long/2addr v2, v4

    long-to-int p1, v2

    shl-int/2addr p1, v1

    int-to-long v0, p1

    const-string p1, "OTHERS"

    .line 77
    invoke-static {p0, p1}, Lorg/apache/tools/ant/util/PermissionUtils;->modeFromPermissions(Ljava/util/Set;Ljava/lang/String;)J

    move-result-wide p0

    or-long/2addr p0, v0

    long-to-int p0, p0

    return p0
.end method

.method private static modeFromPermissions(Ljava/util/Set;Ljava/lang/String;)J
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/nio/file/attribute/PosixFilePermission;",
            ">;",
            "Ljava/lang/String;",
            ")J"
        }
    .end annotation

    .line 174
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "_READ"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/nio/file/attribute/PosixFilePermission;->valueOf(Ljava/lang/String;)Ljava/nio/file/attribute/PosixFilePermission;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_20

    const-wide/16 v0, 0x4

    goto :goto_22

    :cond_20
    const-wide/16 v0, 0x0

    .line 177
    :goto_22
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "_WRITE"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/nio/file/attribute/PosixFilePermission;->valueOf(Ljava/lang/String;)Ljava/nio/file/attribute/PosixFilePermission;

    move-result-object v2

    invoke-interface {p0, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_42

    const-wide/16 v2, 0x2

    or-long/2addr v0, v2

    .line 180
    :cond_42
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, "_EXECUTE"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/nio/file/attribute/PosixFilePermission;->valueOf(Ljava/lang/String;)Ljava/nio/file/attribute/PosixFilePermission;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_62

    const-wide/16 p0, 0x1

    or-long/2addr v0, p0

    :cond_62
    return-wide v0
.end method

.method public static permissionsFromMode(I)Ljava/util/Set;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Set<",
            "Ljava/nio/file/attribute/PosixFilePermission;",
            ">;"
        }
    .end annotation

    .line 88
    const-class v0, Ljava/nio/file/attribute/PosixFilePermission;

    invoke-static {v0}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v0

    const-string v1, "OTHERS"

    int-to-long v2, p0

    .line 89
    invoke-static {v0, v1, v2, v3}, Lorg/apache/tools/ant/util/PermissionUtils;->addPermissions(Ljava/util/Set;Ljava/lang/String;J)V

    shr-int/lit8 v1, p0, 0x3

    int-to-long v1, v1

    const-string v3, "GROUP"

    .line 90
    invoke-static {v0, v3, v1, v2}, Lorg/apache/tools/ant/util/PermissionUtils;->addPermissions(Ljava/util/Set;Ljava/lang/String;J)V

    shr-int/lit8 p0, p0, 0x6

    int-to-long v1, p0

    const-string p0, "OWNER"

    .line 91
    invoke-static {v0, p0, v1, v2}, Lorg/apache/tools/ant/util/PermissionUtils;->addPermissions(Ljava/util/Set;Ljava/lang/String;J)V

    return-object v0
.end method

.method public static setPermissions(Lorg/apache/tools/ant/types/Resource;Ljava/util/Set;Ljava/util/function/Consumer;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/tools/ant/types/Resource;",
            "Ljava/util/Set<",
            "Ljava/nio/file/attribute/PosixFilePermission;",
            ">;",
            "Ljava/util/function/Consumer<",
            "Ljava/nio/file/Path;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 116
    const-class v0, Lorg/apache/tools/ant/types/resources/FileProvider;

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/Resource;->as(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/resources/FileProvider;

    if-eqz v0, :cond_29

    .line 118
    invoke-interface {v0}, Lorg/apache/tools/ant/types/resources/FileProvider;->getFile()Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p0

    .line 119
    const-class v0, Ljava/nio/file/attribute/PosixFileAttributeView;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/nio/file/LinkOption;

    .line 120
    invoke-static {p0, v0, v1}, Ljava/nio/file/Files;->getFileAttributeView(Ljava/nio/file/Path;Ljava/lang/Class;[Ljava/nio/file/LinkOption;)Ljava/nio/file/attribute/FileAttributeView;

    move-result-object v0

    check-cast v0, Ljava/nio/file/attribute/PosixFileAttributeView;

    if-eqz v0, :cond_23

    .line 122
    invoke-interface {v0, p1}, Ljava/nio/file/attribute/PosixFileAttributeView;->setPermissions(Ljava/util/Set;)V

    goto :goto_3b

    :cond_23
    if-eqz p2, :cond_3b

    .line 124
    invoke-interface {p2, p0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    goto :goto_3b

    .line 126
    :cond_29
    instance-of p2, p0, Lorg/apache/tools/ant/types/resources/ArchiveResource;

    if-eqz p2, :cond_3b

    .line 127
    move-object p2, p0

    check-cast p2, Lorg/apache/tools/ant/types/resources/ArchiveResource;

    .line 128
    invoke-static {p0}, Lorg/apache/tools/ant/util/PermissionUtils$FileType;->of(Lorg/apache/tools/ant/types/Resource;)Lorg/apache/tools/ant/util/PermissionUtils$FileType;

    move-result-object p0

    .line 127
    invoke-static {p1, p0}, Lorg/apache/tools/ant/util/PermissionUtils;->modeFromPermissions(Ljava/util/Set;Lorg/apache/tools/ant/util/PermissionUtils$FileType;)I

    move-result p0

    invoke-virtual {p2, p0}, Lorg/apache/tools/ant/types/resources/ArchiveResource;->setMode(I)V

    :cond_3b
    :goto_3b
    return-void
.end method

###### Class org.apache.tools.ant.util.PermissionUtils.AnonymousClass1 (org.apache.tools.ant.util.PermissionUtils$1)
.class synthetic Lorg/apache/tools/ant/util/PermissionUtils$1;
.super Ljava/lang/Object;
.source "PermissionUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/util/PermissionUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$org$apache$tools$ant$util$PermissionUtils$FileType:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 56
    invoke-static {}, Lorg/apache/tools/ant/util/PermissionUtils$FileType;->values()[Lorg/apache/tools/ant/util/PermissionUtils$FileType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lorg/apache/tools/ant/util/PermissionUtils$1;->$SwitchMap$org$apache$tools$ant$util$PermissionUtils$FileType:[I

    :try_start_9
    sget-object v1, Lorg/apache/tools/ant/util/PermissionUtils$FileType;->SYMLINK:Lorg/apache/tools/ant/util/PermissionUtils$FileType;

    invoke-virtual {v1}, Lorg/apache/tools/ant/util/PermissionUtils$FileType;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Lorg/apache/tools/ant/util/PermissionUtils$1;->$SwitchMap$org$apache$tools$ant$util$PermissionUtils$FileType:[I

    sget-object v1, Lorg/apache/tools/ant/util/PermissionUtils$FileType;->REGULAR_FILE:Lorg/apache/tools/ant/util/PermissionUtils$FileType;

    invoke-virtual {v1}, Lorg/apache/tools/ant/util/PermissionUtils$FileType;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    :try_start_1d
    sget-object v0, Lorg/apache/tools/ant/util/PermissionUtils$1;->$SwitchMap$org$apache$tools$ant$util$PermissionUtils$FileType:[I

    sget-object v1, Lorg/apache/tools/ant/util/PermissionUtils$FileType;->DIR:Lorg/apache/tools/ant/util/PermissionUtils$FileType;

    invoke-virtual {v1}, Lorg/apache/tools/ant/util/PermissionUtils$FileType;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_28} :catch_28

    :catch_28
    return-void
.end method

###### Class org.apache.tools.ant.util.PermissionUtils.FileType (org.apache.tools.ant.util.PermissionUtils$FileType)
.class public final enum Lorg/apache/tools/ant/util/PermissionUtils$FileType;
.super Ljava/lang/Enum;
.source "PermissionUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/util/PermissionUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "FileType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/apache/tools/ant/util/PermissionUtils$FileType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/apache/tools/ant/util/PermissionUtils$FileType;

.field public static final enum DIR:Lorg/apache/tools/ant/util/PermissionUtils$FileType;

.field public static final enum OTHER:Lorg/apache/tools/ant/util/PermissionUtils$FileType;

.field public static final enum REGULAR_FILE:Lorg/apache/tools/ant/util/PermissionUtils$FileType;

.field public static final enum SYMLINK:Lorg/apache/tools/ant/util/PermissionUtils$FileType;


# direct methods
.method private static synthetic $values()[Lorg/apache/tools/ant/util/PermissionUtils$FileType;
    .registers 3

    const/4 v0, 0x4

    new-array v0, v0, [Lorg/apache/tools/ant/util/PermissionUtils$FileType;

    const/4 v1, 0x0

    .line 203
    sget-object v2, Lorg/apache/tools/ant/util/PermissionUtils$FileType;->REGULAR_FILE:Lorg/apache/tools/ant/util/PermissionUtils$FileType;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lorg/apache/tools/ant/util/PermissionUtils$FileType;->DIR:Lorg/apache/tools/ant/util/PermissionUtils$FileType;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lorg/apache/tools/ant/util/PermissionUtils$FileType;->SYMLINK:Lorg/apache/tools/ant/util/PermissionUtils$FileType;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Lorg/apache/tools/ant/util/PermissionUtils$FileType;->OTHER:Lorg/apache/tools/ant/util/PermissionUtils$FileType;

    aput-object v2, v0, v1

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 205
    new-instance v0, Lorg/apache/tools/ant/util/PermissionUtils$FileType;

    const-string v1, "REGULAR_FILE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/util/PermissionUtils$FileType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/apache/tools/ant/util/PermissionUtils$FileType;->REGULAR_FILE:Lorg/apache/tools/ant/util/PermissionUtils$FileType;

    .line 207
    new-instance v0, Lorg/apache/tools/ant/util/PermissionUtils$FileType;

    const-string v1, "DIR"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/util/PermissionUtils$FileType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/apache/tools/ant/util/PermissionUtils$FileType;->DIR:Lorg/apache/tools/ant/util/PermissionUtils$FileType;

    .line 209
    new-instance v0, Lorg/apache/tools/ant/util/PermissionUtils$FileType;

    const-string v1, "SYMLINK"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/util/PermissionUtils$FileType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/apache/tools/ant/util/PermissionUtils$FileType;->SYMLINK:Lorg/apache/tools/ant/util/PermissionUtils$FileType;

    .line 211
    new-instance v0, Lorg/apache/tools/ant/util/PermissionUtils$FileType;

    const-string v1, "OTHER"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/util/PermissionUtils$FileType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/apache/tools/ant/util/PermissionUtils$FileType;->OTHER:Lorg/apache/tools/ant/util/PermissionUtils$FileType;

    .line 203
    invoke-static {}, Lorg/apache/tools/ant/util/PermissionUtils$FileType;->$values()[Lorg/apache/tools/ant/util/PermissionUtils$FileType;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/util/PermissionUtils$FileType;->$VALUES:[Lorg/apache/tools/ant/util/PermissionUtils$FileType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 203
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static of(Ljava/nio/file/Path;)Lorg/apache/tools/ant/util/PermissionUtils$FileType;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 221
    const-class v0, Ljava/nio/file/attribute/BasicFileAttributes;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/nio/file/LinkOption;

    .line 222
    invoke-static {p0, v0, v1}, Ljava/nio/file/Files;->readAttributes(Ljava/nio/file/Path;Ljava/lang/Class;[Ljava/nio/file/LinkOption;)Ljava/nio/file/attribute/BasicFileAttributes;

    move-result-object p0

    .line 223
    invoke-interface {p0}, Ljava/nio/file/attribute/BasicFileAttributes;->isRegularFile()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 224
    sget-object p0, Lorg/apache/tools/ant/util/PermissionUtils$FileType;->REGULAR_FILE:Lorg/apache/tools/ant/util/PermissionUtils$FileType;

    return-object p0

    .line 225
    :cond_12
    invoke-interface {p0}, Ljava/nio/file/attribute/BasicFileAttributes;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 226
    sget-object p0, Lorg/apache/tools/ant/util/PermissionUtils$FileType;->DIR:Lorg/apache/tools/ant/util/PermissionUtils$FileType;

    return-object p0

    .line 227
    :cond_1b
    invoke-interface {p0}, Ljava/nio/file/attribute/BasicFileAttributes;->isSymbolicLink()Z

    move-result p0

    if-eqz p0, :cond_24

    .line 228
    sget-object p0, Lorg/apache/tools/ant/util/PermissionUtils$FileType;->SYMLINK:Lorg/apache/tools/ant/util/PermissionUtils$FileType;

    return-object p0

    .line 230
    :cond_24
    sget-object p0, Lorg/apache/tools/ant/util/PermissionUtils$FileType;->OTHER:Lorg/apache/tools/ant/util/PermissionUtils$FileType;

    return-object p0
.end method

.method public static of(Lorg/apache/tools/ant/types/Resource;)Lorg/apache/tools/ant/util/PermissionUtils$FileType;
    .registers 1

    .line 240
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Resource;->isDirectory()Z

    move-result p0

    if-eqz p0, :cond_9

    .line 241
    sget-object p0, Lorg/apache/tools/ant/util/PermissionUtils$FileType;->DIR:Lorg/apache/tools/ant/util/PermissionUtils$FileType;

    return-object p0

    .line 243
    :cond_9
    sget-object p0, Lorg/apache/tools/ant/util/PermissionUtils$FileType;->REGULAR_FILE:Lorg/apache/tools/ant/util/PermissionUtils$FileType;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/apache/tools/ant/util/PermissionUtils$FileType;
    .registers 2

    .line 203
    const-class v0, Lorg/apache/tools/ant/util/PermissionUtils$FileType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/apache/tools/ant/util/PermissionUtils$FileType;

    return-object p0
.end method

.method public static values()[Lorg/apache/tools/ant/util/PermissionUtils$FileType;
    .registers 1

    .line 203
    sget-object v0, Lorg/apache/tools/ant/util/PermissionUtils$FileType;->$VALUES:[Lorg/apache/tools/ant/util/PermissionUtils$FileType;

    invoke-virtual {v0}, [Lorg/apache/tools/ant/util/PermissionUtils$FileType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/apache/tools/ant/util/PermissionUtils$FileType;

    return-object v0
.end method
