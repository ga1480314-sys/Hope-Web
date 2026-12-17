###### Class org.apache.tools.ant.types.resources.selectors.Type (org.apache.tools.ant.types.resources.selectors.Type)
.class public Lorg/apache/tools/ant/types/resources/selectors/Type;
.super Ljava/lang/Object;
.source "Type.java"

# interfaces
.implements Lorg/apache/tools/ant/types/resources/selectors/ResourceSelector;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/types/resources/selectors/Type$FileDir;
    }
.end annotation


# static fields
.field public static final ANY:Lorg/apache/tools/ant/types/resources/selectors/Type;

.field private static final ANY_ATTR:Ljava/lang/String; = "any"

.field public static final DIR:Lorg/apache/tools/ant/types/resources/selectors/Type;

.field private static final DIR_ATTR:Ljava/lang/String; = "dir"

.field public static final FILE:Lorg/apache/tools/ant/types/resources/selectors/Type;

.field private static final FILE_ATTR:Ljava/lang/String; = "file"


# instance fields
.field private type:Lorg/apache/tools/ant/types/resources/selectors/Type$FileDir;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 35
    new-instance v0, Lorg/apache/tools/ant/types/resources/selectors/Type;

    new-instance v1, Lorg/apache/tools/ant/types/resources/selectors/Type$FileDir;

    const-string v2, "file"

    invoke-direct {v1, v2}, Lorg/apache/tools/ant/types/resources/selectors/Type$FileDir;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/types/resources/selectors/Type;-><init>(Lorg/apache/tools/ant/types/resources/selectors/Type$FileDir;)V

    sput-object v0, Lorg/apache/tools/ant/types/resources/selectors/Type;->FILE:Lorg/apache/tools/ant/types/resources/selectors/Type;

    .line 38
    new-instance v0, Lorg/apache/tools/ant/types/resources/selectors/Type;

    new-instance v1, Lorg/apache/tools/ant/types/resources/selectors/Type$FileDir;

    const-string v2, "dir"

    invoke-direct {v1, v2}, Lorg/apache/tools/ant/types/resources/selectors/Type$FileDir;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/types/resources/selectors/Type;-><init>(Lorg/apache/tools/ant/types/resources/selectors/Type$FileDir;)V

    sput-object v0, Lorg/apache/tools/ant/types/resources/selectors/Type;->DIR:Lorg/apache/tools/ant/types/resources/selectors/Type;

    .line 41
    new-instance v0, Lorg/apache/tools/ant/types/resources/selectors/Type;

    new-instance v1, Lorg/apache/tools/ant/types/resources/selectors/Type$FileDir;

    const-string v2, "any"

    invoke-direct {v1, v2}, Lorg/apache/tools/ant/types/resources/selectors/Type$FileDir;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/types/resources/selectors/Type;-><init>(Lorg/apache/tools/ant/types/resources/selectors/Type$FileDir;)V

    sput-object v0, Lorg/apache/tools/ant/types/resources/selectors/Type;->ANY:Lorg/apache/tools/ant/types/resources/selectors/Type;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 73
    iput-object v0, p0, Lorg/apache/tools/ant/types/resources/selectors/Type;->type:Lorg/apache/tools/ant/types/resources/selectors/Type$FileDir;

    return-void
.end method

.method public constructor <init>(Lorg/apache/tools/ant/types/resources/selectors/Type$FileDir;)V
    .registers 3

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 73
    iput-object v0, p0, Lorg/apache/tools/ant/types/resources/selectors/Type;->type:Lorg/apache/tools/ant/types/resources/selectors/Type$FileDir;

    .line 86
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/types/resources/selectors/Type;->setType(Lorg/apache/tools/ant/types/resources/selectors/Type$FileDir;)V

    return-void
.end method


# virtual methods
.method public isSelected(Lorg/apache/tools/ant/types/Resource;)Z
    .registers 5

    .line 103
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/selectors/Type;->type:Lorg/apache/tools/ant/types/resources/selectors/Type$FileDir;

    if-eqz v0, :cond_1a

    .line 106
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/selectors/Type$FileDir;->getIndex()I

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eq v0, v1, :cond_19

    .line 107
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Resource;->isDirectory()Z

    move-result p1

    if-eqz p1, :cond_15

    if-ne v0, v2, :cond_18

    goto :goto_19

    :cond_15
    if-nez v0, :cond_18

    goto :goto_19

    :cond_18
    const/4 v2, 0x0

    :cond_19
    :goto_19
    return v2

    .line 104
    :cond_1a
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "The type attribute is required."

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setType(Lorg/apache/tools/ant/types/resources/selectors/Type$FileDir;)V
    .registers 2

    .line 94
    iput-object p1, p0, Lorg/apache/tools/ant/types/resources/selectors/Type;->type:Lorg/apache/tools/ant/types/resources/selectors/Type$FileDir;

    return-void
.end method

###### Class org.apache.tools.ant.types.resources.selectors.Type.FileDir (org.apache.tools.ant.types.resources.selectors.Type$FileDir)
.class public Lorg/apache/tools/ant/types/resources/selectors/Type$FileDir;
.super Lorg/apache/tools/ant/types/EnumeratedAttribute;
.source "Type.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/types/resources/selectors/Type;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "FileDir"
.end annotation


# static fields
.field private static final VALUES:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const-string v0, "dir"

    const-string v1, "any"

    const-string v2, "file"

    .line 47
    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/types/resources/selectors/Type$FileDir;->VALUES:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 52
    invoke-direct {p0}, Lorg/apache/tools/ant/types/EnumeratedAttribute;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 59
    invoke-direct {p0}, Lorg/apache/tools/ant/types/EnumeratedAttribute;-><init>()V

    .line 60
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/types/resources/selectors/Type$FileDir;->setValue(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getValues()[Ljava/lang/String;
    .registers 2

    .line 69
    sget-object v0, Lorg/apache/tools/ant/types/resources/selectors/Type$FileDir;->VALUES:[Ljava/lang/String;

    return-object v0
.end method
