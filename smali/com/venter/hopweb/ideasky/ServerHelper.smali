###### Class com.venter.hopweb.ideasky.ServerHelper (com.venter.hopweb.ideasky.ServerHelper)
.class public final Lcom/venter/hopweb/ideasky/ServerHelper;
.super Ljava/lang/Object;
.source "ServerHelper.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/venter/hopweb/ideasky/ServerHelper$Companion;,
        Lcom/venter/hopweb/ideasky/ServerHelper$OnDownloadMapGetListener;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0004\u0018\u0000 \u00032\u00020\u0001:\u0002\u0003\u0004B\u0005\u00a2\u0006\u0002\u0010\u0002\u00a8\u0006\u0005"
    }
    d2 = {
        "Lcom/venter/hopweb/ideasky/ServerHelper;",
        "",
        "()V",
        "Companion",
        "OnDownloadMapGetListener",
        "app_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x8,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final Companion:Lcom/venter/hopweb/ideasky/ServerHelper$Companion;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/venter/hopweb/ideasky/ServerHelper$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/venter/hopweb/ideasky/ServerHelper$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/venter/hopweb/ideasky/ServerHelper;->Companion:Lcom/venter/hopweb/ideasky/ServerHelper$Companion;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

###### Class com.venter.hopweb.ideasky.ServerHelper.Companion (com.venter.hopweb.ideasky.ServerHelper$Companion)
.class public final Lcom/venter/hopweb/ideasky/ServerHelper$Companion;
.super Ljava/lang/Object;
.source "ServerHelper.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/venter/hopweb/ideasky/ServerHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000H\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010 \n\u0002\u0008\u0004\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u000e\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006J\u000e\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\nJ\u000e\u0010\u000b\u001a\u00020\u00042\u0006\u0010\u000c\u001a\u00020\rJ\u000e\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u0011J\u000e\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0010\u001a\u00020\u0011J\u0016\u0010\u0014\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\t\u001a\u00020\nJ\u000e\u0010\u0015\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\nJ$\u0010\u0016\u001a\u0008\u0012\u0004\u0012\u00020\u000f0\u00172\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0018\u001a\u00020\u00112\u0006\u0010\t\u001a\u00020\nJ\u0016\u0010\u0019\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\t\u001a\u00020\nJ\u000e\u0010\u001a\u001a\u00020\u000f2\u0006\u0010\t\u001a\u00020\n\u00a8\u0006\u001b"
    }
    d2 = {
        "Lcom/venter/hopweb/ideasky/ServerHelper$Companion;",
        "",
        "()V",
        "applyDownloadMap",
        "",
        "runnable",
        "Ljava/lang/Runnable;",
        "getAllItemsJsonArray",
        "Lcom/google/gson/JsonArray;",
        "isGlobal",
        "",
        "getDownloadMap",
        "onDownloadMapGetListener",
        "Lcom/venter/hopweb/ideasky/ServerHelper$OnDownloadMapGetListener;",
        "getForwardLink",
        "",
        "rid",
        "",
        "getItemShortInf",
        "Lcom/venter/hopweb/ideasky/ShortInfModel;",
        "getPosterUrl",
        "getRecommendationsJsonArray",
        "getScreenshotUrlsList",
        "",
        "numberExcludePoster",
        "getSourceUrl",
        "getUploadInformation",
        "app_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x8,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 2

    invoke-direct {p0}, Lcom/venter/hopweb/ideasky/ServerHelper$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final applyDownloadMap(Ljava/lang/Runnable;)V
    .registers 3

    const-string v0, "runnable"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 132
    sget-object v0, Lcom/venter/hopweb/u/Vers;->ideaSkyDownloadMap:Ljava/util/Map;

    if-nez v0, :cond_14

    .line 134
    new-instance v0, Lcom/venter/hopweb/ideasky/ServerHelper$Companion$applyDownloadMap$1;

    invoke-direct {v0, p1}, Lcom/venter/hopweb/ideasky/ServerHelper$Companion$applyDownloadMap$1;-><init>(Ljava/lang/Runnable;)V

    check-cast v0, Lcom/venter/hopweb/ideasky/ServerHelper$OnDownloadMapGetListener;

    invoke-virtual {p0, v0}, Lcom/venter/hopweb/ideasky/ServerHelper$Companion;->getDownloadMap(Lcom/venter/hopweb/ideasky/ServerHelper$OnDownloadMapGetListener;)V

    goto :goto_17

    .line 143
    :cond_14
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :goto_17
    return-void
.end method

.method public final getAllItemsJsonArray(Z)Lcom/google/gson/JsonArray;
    .registers 3

    if-eqz p1, :cond_7

    .line 106
    sget-object p1, Lcom/venter/hopweb/u/Vers;->i:Lcom/venter/hopweb/u/Vers;

    iget-object p1, p1, Lcom/venter/hopweb/u/Vers;->ideaSkyGlobalUrl:Ljava/lang/String;

    goto :goto_b

    .line 108
    :cond_7
    sget-object p1, Lcom/venter/hopweb/u/Vers;->i:Lcom/venter/hopweb/u/Vers;

    iget-object p1, p1, Lcom/venter/hopweb/u/Vers;->ideaSkyUrl:Ljava/lang/String;

    :goto_b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "config/items_publish.json"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x6

    .line 104
    invoke-static {p1, v0}, Lcom/venter/hopweb/u/Utils;->getHtmlText(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    .line 103
    invoke-static {p1}, Lcom/google/gson/JsonParser;->parseString(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object p1

    const-string v0, "null cannot be cast to non-null type com.google.gson.JsonArray"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lcom/google/gson/JsonArray;

    return-object p1
.end method

.method public final getDownloadMap(Lcom/venter/hopweb/ideasky/ServerHelper$OnDownloadMapGetListener;)V
    .registers 6

    const-string v0, "onDownloadMapGetListener"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 149
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 152
    :try_start_a
    new-instance v1, Lcn/leancloud/LCQuery;

    const-string v2, "IdeaSky"

    invoke-direct {v1, v2}, Lcn/leancloud/LCQuery;-><init>(Ljava/lang/String;)V

    const-string v2, "Download"

    const/16 v3, 0x14

    .line 153
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcn/leancloud/LCQuery;->whereGreaterThanOrEqualTo(Ljava/lang/String;Ljava/lang/Object;)Lcn/leancloud/LCQuery;

    const/16 v2, 0x3e8

    .line 154
    invoke-virtual {v1, v2}, Lcn/leancloud/LCQuery;->limit(I)Lcn/leancloud/LCQuery;

    .line 155
    invoke-virtual {v1}, Lcn/leancloud/LCQuery;->findInBackground()Lio/reactivex/Observable;

    move-result-object v1

    new-instance v2, Lcom/venter/hopweb/ideasky/ServerHelper$Companion$getDownloadMap$1;

    invoke-direct {v2, p1, v0}, Lcom/venter/hopweb/ideasky/ServerHelper$Companion$getDownloadMap$1;-><init>(Lcom/venter/hopweb/ideasky/ServerHelper$OnDownloadMapGetListener;Ljava/util/HashMap;)V

    check-cast v2, Lio/reactivex/Observer;

    invoke-virtual {v1, v2}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/Observer;)V
    :try_end_2f
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_2f} :catch_30

    goto :goto_33

    .line 190
    :catch_30
    invoke-virtual {p1, v0}, Lcom/venter/hopweb/ideasky/ServerHelper$OnDownloadMapGetListener;->onGet(Ljava/util/HashMap;)V

    :goto_33
    return-void
.end method

.method public final getForwardLink(I)Ljava/lang/String;
    .registers 4

    .line 127
    sget-object v0, Lcom/venter/hopweb/u/Vers;->i:Lcom/venter/hopweb/u/Vers;

    iget-object v0, v0, Lcom/venter/hopweb/u/Vers;->supportWebsiteUrl:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "ideasky.html#"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "inideasky"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final getItemShortInf(I)Lcom/venter/hopweb/ideasky/ShortInfModel;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 21
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    const/4 v2, 0x0

    const-string v3, "1000"

    const/4 v4, 0x0

    invoke-static {v0, v3, v4, v1, v2}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x6

    const-string v2, "/inf.json"

    const-string v3, "items/"

    if-eqz v0, :cond_36

    .line 24
    sget-object v0, Lcom/venter/hopweb/u/Vers;->i:Lcom/venter/hopweb/u/Vers;

    iget-object v0, v0, Lcom/venter/hopweb/u/Vers;->ideaSkyGlobalUrl:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Lcom/venter/hopweb/u/Utils;->getHtmlText(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    goto :goto_57

    .line 26
    :cond_36
    sget-object v0, Lcom/venter/hopweb/u/Vers;->i:Lcom/venter/hopweb/u/Vers;

    iget-object v0, v0, Lcom/venter/hopweb/u/Vers;->ideaSkyUrl:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Lcom/venter/hopweb/u/Utils;->getHtmlText(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 28
    :goto_57
    invoke-static {v0}, Lcom/google/gson/JsonParser;->parseString(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type com.google.gson.JsonObject"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/google/gson/JsonObject;

    .line 29
    new-instance v1, Lcom/venter/hopweb/ideasky/ServerHelper$Companion$getItemShortInf$1;

    invoke-direct {v1, v0, p1}, Lcom/venter/hopweb/ideasky/ServerHelper$Companion$getItemShortInf$1;-><init>(Lcom/google/gson/JsonObject;I)V

    check-cast v1, Lcom/venter/hopweb/ideasky/ShortInfModel;

    return-object v1
.end method

.method public final getPosterUrl(IZ)Ljava/lang/String;
    .registers 6

    const-string v0, "/poster.png"

    const-string v1, "items/"

    if-eqz p2, :cond_24

    .line 64
    sget-object p2, Lcom/venter/hopweb/u/Vers;->i:Lcom/venter/hopweb/u/Vers;

    iget-object p2, p2, Lcom/venter/hopweb/u/Vers;->ideaSkyGlobalUrl:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 66
    :cond_24
    sget-object p2, Lcom/venter/hopweb/u/Vers;->i:Lcom/venter/hopweb/u/Vers;

    iget-object p2, p2, Lcom/venter/hopweb/u/Vers;->ideaSkyUrl:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final getRecommendationsJsonArray(Z)Lcom/google/gson/JsonArray;
    .registers 5

    const/4 v0, 0x6

    const-string v1, "config/recommendations.json"

    if-eqz p1, :cond_1f

    .line 95
    sget-object p1, Lcom/venter/hopweb/u/Vers;->i:Lcom/venter/hopweb/u/Vers;

    iget-object p1, p1, Lcom/venter/hopweb/u/Vers;->ideaSkyGlobalUrl:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v0}, Lcom/venter/hopweb/u/Utils;->getHtmlText(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    goto :goto_38

    .line 97
    :cond_1f
    sget-object p1, Lcom/venter/hopweb/u/Vers;->i:Lcom/venter/hopweb/u/Vers;

    iget-object p1, p1, Lcom/venter/hopweb/u/Vers;->ideaSkyUrl:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v0}, Lcom/venter/hopweb/u/Utils;->getHtmlText(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    .line 93
    :goto_38
    invoke-static {p1}, Lcom/google/gson/JsonParser;->parseString(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object p1

    const-string v0, "null cannot be cast to non-null type com.google.gson.JsonArray"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lcom/google/gson/JsonArray;

    return-object p1
.end method

.method public final getScreenshotUrlsList(IIZ)Ljava/util/List;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIZ)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 78
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/List;

    .line 79
    invoke-virtual {p0, p1, p3}, Lcom/venter/hopweb/ideasky/ServerHelper$Companion;->getPosterUrl(IZ)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v1, 0x1

    if-ge p2, v1, :cond_12

    return-object v0

    :cond_12
    if-gt v1, p2, :cond_72

    :goto_14
    const-string v2, ".png"

    const-string v3, "/"

    const-string v4, "items/"

    if-eqz p3, :cond_45

    .line 84
    sget-object v5, Lcom/venter/hopweb/u/Vers;->i:Lcom/venter/hopweb/u/Vers;

    iget-object v5, v5, Lcom/venter/hopweb/u/Vers;->ideaSkyGlobalUrl:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_6d

    .line 86
    :cond_45
    sget-object v5, Lcom/venter/hopweb/u/Vers;->i:Lcom/venter/hopweb/u/Vers;

    iget-object v5, v5, Lcom/venter/hopweb/u/Vers;->ideaSkyUrl:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_6d
    if-eq v1, p2, :cond_72

    add-int/lit8 v1, v1, 0x1

    goto :goto_14

    :cond_72
    return-object v0
.end method

.method public final getSourceUrl(IZ)Ljava/lang/String;
    .registers 6

    const-string v0, "/source.zip"

    const-string v1, "items/"

    if-eqz p2, :cond_24

    .line 71
    sget-object p2, Lcom/venter/hopweb/u/Vers;->i:Lcom/venter/hopweb/u/Vers;

    iget-object p2, p2, Lcom/venter/hopweb/u/Vers;->ideaSkyGlobalUrl:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 73
    :cond_24
    sget-object p2, Lcom/venter/hopweb/u/Vers;->i:Lcom/venter/hopweb/u/Vers;

    iget-object p2, p2, Lcom/venter/hopweb/u/Vers;->ideaSkyUrl:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final getUploadInformation(Z)Ljava/lang/String;
    .registers 6

    const-string v0, "getHtmlText(Vers.i.ideaS\u2026load_announcement.txt\",6)"

    const/4 v1, 0x6

    const-string v2, "config/upload_announcement.txt"

    if-eqz p1, :cond_24

    .line 117
    sget-object p1, Lcom/venter/hopweb/u/Vers;->i:Lcom/venter/hopweb/u/Vers;

    iget-object p1, p1, Lcom/venter/hopweb/u/Vers;->ideaSkyGlobalUrl:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v1}, Lcom/venter/hopweb/u/Utils;->getHtmlText(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1

    .line 121
    :cond_24
    sget-object p1, Lcom/venter/hopweb/u/Vers;->i:Lcom/venter/hopweb/u/Vers;

    iget-object p1, p1, Lcom/venter/hopweb/u/Vers;->ideaSkyUrl:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v1}, Lcom/venter/hopweb/u/Utils;->getHtmlText(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

###### Class com.venter.hopweb.ideasky.ServerHelper$Companion$applyDownloadMap$1 (com.venter.hopweb.ideasky.ServerHelper$Companion$applyDownloadMap$1)
.class public final Lcom/venter/hopweb/ideasky/ServerHelper$Companion$applyDownloadMap$1;
.super Lcom/venter/hopweb/ideasky/ServerHelper$OnDownloadMapGetListener;
.source "ServerHelper.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/ideasky/ServerHelper$Companion;->applyDownloadMap(Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001f\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0008\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J0\u0010\u0002\u001a\u00020\u00032&\u0010\u0004\u001a\"\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u0005j\u0010\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u0006\u0018\u0001`\u0007H\u0016\u00a8\u0006\u0008"
    }
    d2 = {
        "com/venter/hopweb/ideasky/ServerHelper$Companion$applyDownloadMap$1",
        "Lcom/venter/hopweb/ideasky/ServerHelper$OnDownloadMapGetListener;",
        "onGet",
        "",
        "downloadNumMap",
        "Ljava/util/HashMap;",
        "",
        "Lkotlin/collections/HashMap;",
        "app_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x8,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $runnable:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Ljava/lang/Runnable;)V
    .registers 2

    iput-object p1, p0, Lcom/venter/hopweb/ideasky/ServerHelper$Companion$applyDownloadMap$1;->$runnable:Ljava/lang/Runnable;

    .line 134
    invoke-direct {p0}, Lcom/venter/hopweb/ideasky/ServerHelper$OnDownloadMapGetListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onGet(Ljava/util/HashMap;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 136
    check-cast p1, Ljava/util/Map;

    sput-object p1, Lcom/venter/hopweb/u/Vers;->ideaSkyDownloadMap:Ljava/util/Map;

    .line 137
    iget-object p1, p0, Lcom/venter/hopweb/ideasky/ServerHelper$Companion$applyDownloadMap$1;->$runnable:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method

###### Class com.venter.hopweb.ideasky.ServerHelper$Companion$getDownloadMap$1 (com.venter.hopweb.ideasky.ServerHelper$Companion$getDownloadMap$1)
.class public final Lcom/venter/hopweb/ideasky/ServerHelper$Companion$getDownloadMap$1;
.super Ljava/lang/Object;
.source "ServerHelper.kt"

# interfaces
.implements Lio/reactivex/Observer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/ideasky/ServerHelper$Companion;->getDownloadMap(Lcom/venter/hopweb/ideasky/ServerHelper$OnDownloadMapGetListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/Observer<",
        "Ljava/util/List<",
        "+",
        "Lcn/leancloud/LCObject;",
        ">;>;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nServerHelper.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ServerHelper.kt\ncom/venter/hopweb/ideasky/ServerHelper$Companion$getDownloadMap$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,199:1\n1054#2:200\n*S KotlinDebug\n*F\n+ 1 ServerHelper.kt\ncom/venter/hopweb/ideasky/ServerHelper$Companion$getDownloadMap$1\n*L\n166#1:200\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000)\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0003\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u0012\u0012\u000e\u0012\u000c\u0012\u0006\u0012\u0004\u0018\u00010\u0003\u0018\u00010\u00020\u0001J\u0008\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u0006\u001a\u00020\u00052\u0006\u0010\u0007\u001a\u00020\u0008H\u0016J\u0018\u0010\t\u001a\u00020\u00052\u000e\u0010\n\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00030\u0002H\u0016J\u0010\u0010\u000b\u001a\u00020\u00052\u0006\u0010\u000c\u001a\u00020\rH\u0016\u00a8\u0006\u000e"
    }
    d2 = {
        "com/venter/hopweb/ideasky/ServerHelper$Companion$getDownloadMap$1",
        "Lio/reactivex/Observer;",
        "",
        "Lcn/leancloud/LCObject;",
        "onComplete",
        "",
        "onError",
        "e",
        "",
        "onNext",
        "t",
        "onSubscribe",
        "d",
        "Lio/reactivex/disposables/Disposable;",
        "app_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x8,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $map:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $onDownloadMapGetListener:Lcom/venter/hopweb/ideasky/ServerHelper$OnDownloadMapGetListener;


# direct methods
.method constructor <init>(Lcom/venter/hopweb/ideasky/ServerHelper$OnDownloadMapGetListener;Ljava/util/HashMap;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/venter/hopweb/ideasky/ServerHelper$OnDownloadMapGetListener;",
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/venter/hopweb/ideasky/ServerHelper$Companion$getDownloadMap$1;->$onDownloadMapGetListener:Lcom/venter/hopweb/ideasky/ServerHelper$OnDownloadMapGetListener;

    iput-object p2, p0, Lcom/venter/hopweb/ideasky/ServerHelper$Companion$getDownloadMap$1;->$map:Ljava/util/HashMap;

    .line 155
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete()V
    .registers 1

    return-void
.end method

.method public onError(Ljava/lang/Throwable;)V
    .registers 3

    const-string v0, "e"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 160
    iget-object p1, p0, Lcom/venter/hopweb/ideasky/ServerHelper$Companion$getDownloadMap$1;->$onDownloadMapGetListener:Lcom/venter/hopweb/ideasky/ServerHelper$OnDownloadMapGetListener;

    iget-object v0, p0, Lcom/venter/hopweb/ideasky/ServerHelper$Companion$getDownloadMap$1;->$map:Ljava/util/HashMap;

    invoke-virtual {p1, v0}, Lcom/venter/hopweb/ideasky/ServerHelper$OnDownloadMapGetListener;->onGet(Ljava/util/HashMap;)V

    return-void
.end method

.method public bridge synthetic onNext(Ljava/lang/Object;)V
    .registers 2

    .line 155
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Lcom/venter/hopweb/ideasky/ServerHelper$Companion$getDownloadMap$1;->onNext(Ljava/util/List;)V

    return-void
.end method

.method public onNext(Ljava/util/List;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lcn/leancloud/LCObject;",
            ">;)V"
        }
    .end annotation

    const-string v0, "t"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 164
    move-object v0, p1

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_65

    .line 166
    check-cast p1, Ljava/lang/Iterable;

    .line 200
    new-instance v0, Lcom/venter/hopweb/ideasky/ServerHelper$Companion$getDownloadMap$1$onNext$$inlined$sortedByDescending$1;

    invoke-direct {v0}, Lcom/venter/hopweb/ideasky/ServerHelper$Companion$getDownloadMap$1$onNext$$inlined$sortedByDescending$1;-><init>()V

    check-cast v0, Ljava/util/Comparator;

    invoke-static {p1, v0}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object p1

    .line 170
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/List;

    .line 172
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_28
    :goto_28
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5d

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcn/leancloud/LCObject;

    if-eqz v1, :cond_28

    .line 175
    iget-object v2, p0, Lcom/venter/hopweb/ideasky/ServerHelper$Companion$getDownloadMap$1;->$map:Ljava/util/HashMap;

    check-cast v2, Ljava/util/Map;

    const-string v3, "RID"

    invoke-virtual {v1, v3}, Lcn/leancloud/LCObject;->getInt(Ljava/lang/String;)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string v5, "Download"

    invoke-virtual {v1, v5}, Lcn/leancloud/LCObject;->getInt(Ljava/lang/String;)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v2, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 176
    invoke-virtual {v1, v3}, Lcn/leancloud/LCObject;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_28

    .line 179
    :cond_5d
    check-cast v0, Ljava/util/Collection;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->toIntArray(Ljava/util/Collection;)[I

    move-result-object p1

    sput-object p1, Lcom/venter/hopweb/u/Vers;->ideaSkyDownloadSortArray:[I

    .line 181
    :cond_65
    iget-object p1, p0, Lcom/venter/hopweb/ideasky/ServerHelper$Companion$getDownloadMap$1;->$onDownloadMapGetListener:Lcom/venter/hopweb/ideasky/ServerHelper$OnDownloadMapGetListener;

    iget-object v0, p0, Lcom/venter/hopweb/ideasky/ServerHelper$Companion$getDownloadMap$1;->$map:Ljava/util/HashMap;

    invoke-virtual {p1, v0}, Lcom/venter/hopweb/ideasky/ServerHelper$OnDownloadMapGetListener;->onGet(Ljava/util/HashMap;)V

    return-void
.end method

.method public onSubscribe(Lio/reactivex/disposables/Disposable;)V
    .registers 3

    const-string v0, "d"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

###### Class com.venter.hopweb.ideasky.ServerHelper$Companion$getDownloadMap$1$onNext$$inlined$sortedByDescending$1 (com.venter.hopweb.ideasky.ServerHelper$Companion$getDownloadMap$1$onNext$$inlined$sortedByDescending$1)
.class public final Lcom/venter/hopweb/ideasky/ServerHelper$Companion$getDownloadMap$1$onNext$$inlined$sortedByDescending$1;
.super Ljava/lang/Object;
.source "Comparisons.kt"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/ideasky/ServerHelper$Companion$getDownloadMap$1;->onNext(Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Comparator;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nComparisons.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Comparisons.kt\nkotlin/comparisons/ComparisonsKt__ComparisonsKt$compareByDescending$1\n+ 2 ServerHelper.kt\ncom/venter/hopweb/ideasky/ServerHelper$Companion$getDownloadMap$1\n*L\n1#1,328:1\n167#2:329\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0007\u0010\u0000\u001a\u00020\u0001\"\u0004\u0008\u0000\u0010\u00022\u000e\u0010\u0003\u001a\n \u0004*\u0004\u0018\u0001H\u0002H\u00022\u000e\u0010\u0005\u001a\n \u0004*\u0004\u0018\u0001H\u0002H\u0002H\n\u00a2\u0006\u0004\u0008\u0006\u0010\u0007\u00a8\u0006\u0008"
    }
    d2 = {
        "<anonymous>",
        "",
        "T",
        "a",
        "kotlin.jvm.PlatformType",
        "b",
        "compare",
        "(Ljava/lang/Object;Ljava/lang/Object;)I",
        "kotlin/comparisons/ComparisonsKt__ComparisonsKt$compareByDescending$1"
    }
    k = 0x3
    mv = {
        0x1,
        0x8,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)I"
        }
    .end annotation

    .line 121
    check-cast p2, Lcn/leancloud/LCObject;

    .line 329
    invoke-static {p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-string v0, "Download"

    invoke-virtual {p2, v0}, Lcn/leancloud/LCObject;->getInt(Ljava/lang/String;)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    .line 121
    check-cast p2, Ljava/lang/Comparable;

    check-cast p1, Lcn/leancloud/LCObject;

    .line 329
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p1, v0}, Lcn/leancloud/LCObject;->getInt(Ljava/lang/String;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 121
    check-cast p1, Ljava/lang/Comparable;

    invoke-static {p2, p1}, Lkotlin/comparisons/ComparisonsKt;->compareValues(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    return p1
.end method

###### Class com.venter.hopweb.ideasky.ServerHelper$Companion$getItemShortInf$1 (com.venter.hopweb.ideasky.ServerHelper$Companion$getItemShortInf$1)
.class public final Lcom/venter/hopweb/ideasky/ServerHelper$Companion$getItemShortInf$1;
.super Lcom/venter/hopweb/ideasky/ShortInfModel;
.source "ServerHelper.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/ideasky/ServerHelper$Companion;->getItemShortInf(I)Lcom/venter/hopweb/ideasky/ShortInfModel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0008\n\u0002\u0010\u0008\n\u0002\u0008\u000b*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001R\u001c\u0010\u0002\u001a\n \u0004*\u0004\u0018\u00010\u00030\u0003X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006R\u001c\u0010\u0007\u001a\n \u0004*\u0004\u0018\u00010\u00030\u0003X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\u0006R\u0014\u0010\t\u001a\u00020\u00038VX\u0096\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\n\u0010\u0006R\u0014\u0010\u000b\u001a\u00020\u000cX\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0014\u0010\u000f\u001a\u00020\u000c8VX\u0096\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0010\u0010\u000eR\u001c\u0010\u0011\u001a\n \u0004*\u0004\u0018\u00010\u00030\u0003X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0006R\u001c\u0010\u0013\u001a\n \u0004*\u0004\u0018\u00010\u00030\u0003X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u0006R\u0016\u0010\u0015\u001a\u0004\u0018\u00010\u00038VX\u0096\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0016\u0010\u0006\u00a8\u0006\u0017"
    }
    d2 = {
        "com/venter/hopweb/ideasky/ServerHelper$Companion$getItemShortInf$1",
        "Lcom/venter/hopweb/ideasky/ShortInfModel;",
        "author",
        "",
        "kotlin.jvm.PlatformType",
        "getAuthor",
        "()Ljava/lang/String;",
        "description",
        "getDescription",
        "longDescription",
        "getLongDescription",
        "rid",
        "",
        "getRid",
        "()I",
        "screenshotsNumber",
        "getScreenshotsNumber",
        "time",
        "getTime",
        "title",
        "getTitle",
        "websiteUrl",
        "getWebsiteUrl",
        "app_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x8,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $jsonObject:Lcom/google/gson/JsonObject;

.field private final author:Ljava/lang/String;

.field private final description:Ljava/lang/String;

.field private final rid:I

.field private final time:Ljava/lang/String;

.field private final title:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/google/gson/JsonObject;I)V
    .registers 4

    iput-object p1, p0, Lcom/venter/hopweb/ideasky/ServerHelper$Companion$getItemShortInf$1;->$jsonObject:Lcom/google/gson/JsonObject;

    .line 29
    invoke-direct {p0}, Lcom/venter/hopweb/ideasky/ShortInfModel;-><init>()V

    const-string v0, "title"

    .line 30
    invoke-virtual {p1, v0}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/venter/hopweb/ideasky/ServerHelper$Companion$getItemShortInf$1;->title:Ljava/lang/String;

    const-string v0, "description"

    .line 31
    invoke-virtual {p1, v0}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/venter/hopweb/ideasky/ServerHelper$Companion$getItemShortInf$1;->description:Ljava/lang/String;

    const-string v0, "author"

    .line 40
    invoke-virtual {p1, v0}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/venter/hopweb/ideasky/ServerHelper$Companion$getItemShortInf$1;->author:Ljava/lang/String;

    const-string v0, "time"

    .line 57
    invoke-virtual {p1, v0}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object p1

    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/venter/hopweb/ideasky/ServerHelper$Companion$getItemShortInf$1;->time:Ljava/lang/String;

    .line 58
    iput p2, p0, Lcom/venter/hopweb/ideasky/ServerHelper$Companion$getItemShortInf$1;->rid:I

    return-void
.end method


# virtual methods
.method public getAuthor()Ljava/lang/String;
    .registers 2

    .line 40
    iget-object v0, p0, Lcom/venter/hopweb/ideasky/ServerHelper$Companion$getItemShortInf$1;->author:Ljava/lang/String;

    return-object v0
.end method

.method public getDescription()Ljava/lang/String;
    .registers 2

    .line 31
    iget-object v0, p0, Lcom/venter/hopweb/ideasky/ServerHelper$Companion$getItemShortInf$1;->description:Ljava/lang/String;

    return-object v0
.end method

.method public getLongDescription()Ljava/lang/String;
    .registers 3

    .line 35
    iget-object v0, p0, Lcom/venter/hopweb/ideasky/ServerHelper$Companion$getItemShortInf$1;->$jsonObject:Lcom/google/gson/JsonObject;

    const-string v1, "long_description"

    invoke-virtual {v0, v1}, Lcom/google/gson/JsonObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 36
    iget-object v0, p0, Lcom/venter/hopweb/ideasky/ServerHelper$Companion$getItemShortInf$1;->$jsonObject:Lcom/google/gson/JsonObject;

    invoke-virtual {v0, v1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "jsonObject.get(\"long_description\").asString"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_1c

    :cond_1a
    const-string v0, ""

    :goto_1c
    return-object v0
.end method

.method public getRid()I
    .registers 2

    .line 58
    iget v0, p0, Lcom/venter/hopweb/ideasky/ServerHelper$Companion$getItemShortInf$1;->rid:I

    return v0
.end method

.method public getScreenshotsNumber()I
    .registers 3

    .line 52
    iget-object v0, p0, Lcom/venter/hopweb/ideasky/ServerHelper$Companion$getItemShortInf$1;->$jsonObject:Lcom/google/gson/JsonObject;

    const-string v1, "screenshots_number"

    invoke-virtual {v0, v1}, Lcom/google/gson/JsonObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 53
    iget-object v0, p0, Lcom/venter/hopweb/ideasky/ServerHelper$Companion$getItemShortInf$1;->$jsonObject:Lcom/google/gson/JsonObject;

    invoke-virtual {v0, v1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->getAsInt()I

    move-result v0

    goto :goto_16

    :cond_15
    const/4 v0, 0x0

    :goto_16
    return v0
.end method

.method public getTime()Ljava/lang/String;
    .registers 2

    .line 57
    iget-object v0, p0, Lcom/venter/hopweb/ideasky/ServerHelper$Companion$getItemShortInf$1;->time:Ljava/lang/String;

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .registers 2

    .line 30
    iget-object v0, p0, Lcom/venter/hopweb/ideasky/ServerHelper$Companion$getItemShortInf$1;->title:Ljava/lang/String;

    return-object v0
.end method

.method public getWebsiteUrl()Ljava/lang/String;
    .registers 3

    .line 44
    iget-object v0, p0, Lcom/venter/hopweb/ideasky/ServerHelper$Companion$getItemShortInf$1;->$jsonObject:Lcom/google/gson/JsonObject;

    const-string/jumbo v1, "website"

    invoke-virtual {v0, v1}, Lcom/google/gson/JsonObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 45
    iget-object v0, p0, Lcom/venter/hopweb/ideasky/ServerHelper$Companion$getItemShortInf$1;->$jsonObject:Lcom/google/gson/JsonObject;

    invoke-virtual {v0, v1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v0

    goto :goto_17

    :cond_16
    const/4 v0, 0x0

    :goto_17
    return-object v0
.end method

###### Class com.venter.hopweb.ideasky.ServerHelper.OnDownloadMapGetListener (com.venter.hopweb.ideasky.ServerHelper$OnDownloadMapGetListener)
.class public abstract Lcom/venter/hopweb/ideasky/ServerHelper$OnDownloadMapGetListener;
.super Ljava/lang/Object;
.source "ServerHelper.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/venter/hopweb/ideasky/ServerHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "OnDownloadMapGetListener"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0008\n\u0002\u0018\u0002\n\u0000\u0008&\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J0\u0010\u0003\u001a\u00020\u00042&\u0010\u0005\u001a\"\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007\u0018\u00010\u0006j\u0010\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007\u0018\u0001`\u0008H&\u00a8\u0006\t"
    }
    d2 = {
        "Lcom/venter/hopweb/ideasky/ServerHelper$OnDownloadMapGetListener;",
        "",
        "()V",
        "onGet",
        "",
        "downloadNumMap",
        "Ljava/util/HashMap;",
        "",
        "Lkotlin/collections/HashMap;",
        "app_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x8,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 195
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract onGet(Ljava/util/HashMap;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation
.end method
