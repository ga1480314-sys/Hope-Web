###### Class textwarrior.common.LanguageCpp (textwarrior.common.LanguageCpp)
.class public Ltextwarrior/common/LanguageCpp;
.super Ltextwarrior/common/Language;
.source "LanguageCpp.java"


# static fields
.field public static _theOne:Ltextwarrior/common/Language;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 11
    invoke-direct {p0}, Ltextwarrior/common/Language;-><init>()V

    return-void
.end method

.method public static getInstance()Ltextwarrior/common/Language;
    .registers 1

    .line 14
    sget-object v0, Ltextwarrior/common/LanguageCpp;->_theOne:Ltextwarrior/common/Language;

    if-nez v0, :cond_b

    .line 15
    new-instance v0, Ltextwarrior/common/LanguageCpp;

    invoke-direct {v0}, Ltextwarrior/common/LanguageCpp;-><init>()V

    sput-object v0, Ltextwarrior/common/LanguageCpp;->_theOne:Ltextwarrior/common/Language;

    .line 17
    :cond_b
    sget-object v0, Ltextwarrior/common/LanguageCpp;->_theOne:Ltextwarrior/common/Language;

    return-object v0
.end method
