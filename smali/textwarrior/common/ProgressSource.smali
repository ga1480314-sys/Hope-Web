###### Class textwarrior.common.ProgressSource (textwarrior.common.ProgressSource)
.class public interface abstract Ltextwarrior/common/ProgressSource;
.super Ljava/lang/Object;
.source "ProgressSource.java"


# static fields
.field public static final ANALYZE_TEXT:I = 0x20

.field public static final ERROR_INDEX_OUT_OF_RANGE:I = 0x2

.field public static final ERROR_OUT_OF_MEMORY:I = 0x1

.field public static final ERROR_UNKNOWN:I = 0x0

.field public static final FIND:I = 0x4

.field public static final FIND_BACKWARDS:I = 0x8

.field public static final NONE:I = 0x0

.field public static final READ:I = 0x1

.field public static final REPLACE_ALL:I = 0x10

.field public static final WRITE:I = 0x2


# virtual methods
.method public abstract forceStop()V
.end method

.method public abstract getCurrent()I
.end method

.method public abstract getMax()I
.end method

.method public abstract getMin()I
.end method

.method public abstract isDone()Z
.end method

.method public abstract registerObserver(Ltextwarrior/common/ProgressObserver;)V
.end method

.method public abstract removeObservers()V
.end method
