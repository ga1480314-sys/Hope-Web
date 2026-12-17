###### Class org.apache.tools.ant.taskdefs.optional.depend.ClassFileUtils (org.apache.tools.ant.taskdefs.optional.depend.ClassFileUtils)
.class public Lorg/apache/tools/ant/taskdefs/optional/depend/ClassFileUtils;
.super Ljava/lang/Object;
.source "ClassFileUtils.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static convertDotName(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    const/16 v0, 0x2e

    const/16 v1, 0x2f

    .line 49
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static convertSlashName(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    const/16 v0, 0x5c

    const/16 v1, 0x2e

    .line 38
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x2f

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
