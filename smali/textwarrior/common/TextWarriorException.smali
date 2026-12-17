###### Class textwarrior.common.TextWarriorException (textwarrior.common.TextWarriorException)
.class public Ltextwarrior/common/TextWarriorException;
.super Ljava/lang/Exception;
.source "TextWarriorException.java"


# static fields
.field private static final NDEBUG:Z = false

.field private static final serialVersionUID:J = -0x747d2c8d40a500d3L


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 18
    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public static assertVerbose(ZLjava/lang/String;)V
    .registers 3

    if-nez p0, :cond_13

    .line 45
    sget-object p0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v0, "TextWarrior assertion failed: "

    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    .line 46
    sget-object p0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {p0, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    const-string p0, "lua"

    .line 47
    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_13
    return-void
.end method

.method public static fail(Ljava/lang/String;)V
    .registers 2

    const/4 v0, 0x0

    .line 22
    invoke-static {v0, p0}, Ltextwarrior/common/TextWarriorException;->assertVerbose(ZLjava/lang/String;)V

    return-void
.end method
