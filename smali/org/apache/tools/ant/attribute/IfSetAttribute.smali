###### Class org.apache.tools.ant.attribute.IfSetAttribute (org.apache.tools.ant.attribute.IfSetAttribute)
.class public Lorg/apache/tools/ant/attribute/IfSetAttribute;
.super Lorg/apache/tools/ant/attribute/BaseIfAttribute;
.source "IfSetAttribute.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/attribute/IfSetAttribute$Unless;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 27
    invoke-direct {p0}, Lorg/apache/tools/ant/attribute/BaseIfAttribute;-><init>()V

    return-void
.end method


# virtual methods
.method public isEnabled(Lorg/apache/tools/ant/UnknownElement;Ljava/lang/String;)Z
    .registers 3

    .line 37
    invoke-virtual {p0}, Lorg/apache/tools/ant/attribute/IfSetAttribute;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object p1

    invoke-virtual {p1, p2}, Lorg/apache/tools/ant/Project;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_c

    const/4 p1, 0x1

    goto :goto_d

    :cond_c
    const/4 p1, 0x0

    :goto_d
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/attribute/IfSetAttribute;->convertResult(Z)Z

    move-result p1

    return p1
.end method

###### Class org.apache.tools.ant.attribute.IfSetAttribute.Unless (org.apache.tools.ant.attribute.IfSetAttribute$Unless)
.class public Lorg/apache/tools/ant/attribute/IfSetAttribute$Unless;
.super Lorg/apache/tools/ant/attribute/IfSetAttribute;
.source "IfSetAttribute.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/attribute/IfSetAttribute;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Unless"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 29
    invoke-direct {p0}, Lorg/apache/tools/ant/attribute/IfSetAttribute;-><init>()V

    const/4 v0, 0x0

    .line 30
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/attribute/IfSetAttribute$Unless;->setPositive(Z)V

    return-void
.end method
