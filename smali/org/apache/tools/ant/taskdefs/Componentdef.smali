###### Class org.apache.tools.ant.taskdefs.Componentdef (org.apache.tools.ant.taskdefs.Componentdef)
.class public Lorg/apache/tools/ant/taskdefs/Componentdef;
.super Lorg/apache/tools/ant/taskdefs/Definer;
.source "Componentdef.java"


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 37
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Definer;-><init>()V

    const/4 v0, 0x1

    .line 38
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/taskdefs/Componentdef;->setRestrict(Z)V

    return-void
.end method
