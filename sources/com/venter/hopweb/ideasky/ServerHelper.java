package com.venter.hopweb.ideasky;

import cn.leancloud.LCObject;
import cn.leancloud.LCQuery;
import com.google.gson.JsonArray;
import com.google.gson.JsonElement;
import com.google.gson.JsonObject;
import com.google.gson.JsonParser;
import com.venter.hopweb.u.Utils;
import com.venter.hopweb.u.Vers;
import io.reactivex.Observer;
import io.reactivex.disposables.Disposable;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.HashMap;
import java.util.List;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.comparisons.ComparisonsKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import org.bouncycastle.i18n.MessageBundle;

/* JADX INFO: compiled from: ServerHelper.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(d1 = {"\u0000\f\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0004\u0018\u0000 \u00032\u00020\u0001:\u0002\u0003\u0004B\u0005¢\u0006\u0002\u0010\u0002¨\u0006\u0005"}, d2 = {"Lcom/venter/hopweb/ideasky/ServerHelper;", "", "()V", "Companion", "OnDownloadMapGetListener", "app_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public final class ServerHelper {

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);

    /* JADX INFO: compiled from: ServerHelper.kt */
    @Metadata(d1 = {"\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\b\n\u0002\u0018\u0002\n\u0000\b&\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J0\u0010\u0003\u001a\u00020\u00042&\u0010\u0005\u001a\"\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007\u0018\u00010\u0006j\u0010\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007\u0018\u0001`\bH&¨\u0006\t"}, d2 = {"Lcom/venter/hopweb/ideasky/ServerHelper$OnDownloadMapGetListener;", "", "()V", "onGet", "", "downloadNumMap", "Ljava/util/HashMap;", "", "Lkotlin/collections/HashMap;", "app_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
    public static abstract class OnDownloadMapGetListener {
        public abstract void onGet(HashMap<Integer, Integer> downloadNumMap);
    }

    /* JADX INFO: compiled from: ServerHelper.kt */
    @Metadata(d1 = {"\u0000H\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010 \n\u0002\b\u0004\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u000e\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006J\u000e\u0010\u0007\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\nJ\u000e\u0010\u000b\u001a\u00020\u00042\u0006\u0010\f\u001a\u00020\rJ\u000e\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u0011J\u000e\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0010\u001a\u00020\u0011J\u0016\u0010\u0014\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\t\u001a\u00020\nJ\u000e\u0010\u0015\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\nJ$\u0010\u0016\u001a\b\u0012\u0004\u0012\u00020\u000f0\u00172\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0018\u001a\u00020\u00112\u0006\u0010\t\u001a\u00020\nJ\u0016\u0010\u0019\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\t\u001a\u00020\nJ\u000e\u0010\u001a\u001a\u00020\u000f2\u0006\u0010\t\u001a\u00020\n¨\u0006\u001b"}, d2 = {"Lcom/venter/hopweb/ideasky/ServerHelper$Companion;", "", "()V", "applyDownloadMap", "", "runnable", "Ljava/lang/Runnable;", "getAllItemsJsonArray", "Lcom/google/gson/JsonArray;", "isGlobal", "", "getDownloadMap", "onDownloadMapGetListener", "Lcom/venter/hopweb/ideasky/ServerHelper$OnDownloadMapGetListener;", "getForwardLink", "", "rid", "", "getItemShortInf", "Lcom/venter/hopweb/ideasky/ShortInfModel;", "getPosterUrl", "getRecommendationsJsonArray", "getScreenshotUrlsList", "", "numberExcludePoster", "getSourceUrl", "getUploadInformation", "app_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public final ShortInfModel getItemShortInf(final int rid) throws Exception {
            String htmlText;
            if (StringsKt.startsWith$default(String.valueOf(rid), "1000", false, 2, (Object) null)) {
                htmlText = Utils.getHtmlText(Vers.i.ideaSkyGlobalUrl + "items/" + rid + "/inf.json", 6);
            } else {
                htmlText = Utils.getHtmlText(Vers.i.ideaSkyUrl + "items/" + rid + "/inf.json", 6);
            }
            JsonElement string = JsonParser.parseString(htmlText);
            Intrinsics.checkNotNull(string, "null cannot be cast to non-null type com.google.gson.JsonObject");
            final JsonObject jsonObject = (JsonObject) string;
            return new ShortInfModel(rid) { // from class: com.venter.hopweb.ideasky.ServerHelper$Companion$getItemShortInf$1
                private final String author;
                private final String description;
                private final int rid;
                private final String time;
                private final String title;

                {
                    this.title = this.$jsonObject.get(MessageBundle.TITLE_ENTRY).getAsString();
                    this.description = this.$jsonObject.get("description").getAsString();
                    this.author = this.$jsonObject.get("author").getAsString();
                    this.time = this.$jsonObject.get("time").getAsString();
                    this.rid = rid;
                }

                @Override // com.venter.hopweb.ideasky.ShortInfModel
                public String getTitle() {
                    return this.title;
                }

                @Override // com.venter.hopweb.ideasky.ShortInfModel
                public String getDescription() {
                    return this.description;
                }

                @Override // com.venter.hopweb.ideasky.ShortInfModel
                public String getLongDescription() {
                    if (!this.$jsonObject.has("long_description")) {
                        return "";
                    }
                    String asString = this.$jsonObject.get("long_description").getAsString();
                    Intrinsics.checkNotNullExpressionValue(asString, "jsonObject.get(\"long_description\").asString");
                    return asString;
                }

                @Override // com.venter.hopweb.ideasky.ShortInfModel
                public String getAuthor() {
                    return this.author;
                }

                @Override // com.venter.hopweb.ideasky.ShortInfModel
                public String getWebsiteUrl() {
                    if (this.$jsonObject.has("website")) {
                        return this.$jsonObject.get("website").getAsString();
                    }
                    return null;
                }

                @Override // com.venter.hopweb.ideasky.ShortInfModel
                public int getScreenshotsNumber() {
                    if (this.$jsonObject.has("screenshots_number")) {
                        return this.$jsonObject.get("screenshots_number").getAsInt();
                    }
                    return 0;
                }

                @Override // com.venter.hopweb.ideasky.ShortInfModel
                public String getTime() {
                    return this.time;
                }

                @Override // com.venter.hopweb.ideasky.ShortInfModel
                public int getRid() {
                    return this.rid;
                }
            };
        }

        public final String getPosterUrl(int rid, boolean isGlobal) {
            if (isGlobal) {
                return Vers.i.ideaSkyGlobalUrl + "items/" + rid + "/poster.png";
            }
            return Vers.i.ideaSkyUrl + "items/" + rid + "/poster.png";
        }

        public final String getSourceUrl(int rid, boolean isGlobal) {
            if (isGlobal) {
                return Vers.i.ideaSkyGlobalUrl + "items/" + rid + "/source.zip";
            }
            return Vers.i.ideaSkyUrl + "items/" + rid + "/source.zip";
        }

        public final List<String> getScreenshotUrlsList(int rid, int numberExcludePoster, boolean isGlobal) {
            ArrayList arrayList = new ArrayList();
            arrayList.add(getPosterUrl(rid, isGlobal));
            int i = 1;
            if (numberExcludePoster >= 1 && 1 <= numberExcludePoster) {
                while (true) {
                    if (isGlobal) {
                        arrayList.add(Vers.i.ideaSkyGlobalUrl + "items/" + rid + "/" + i + ".png");
                    } else {
                        arrayList.add(Vers.i.ideaSkyUrl + "items/" + rid + "/" + i + ".png");
                    }
                    if (i == numberExcludePoster) {
                        break;
                    }
                    i++;
                }
            }
            return arrayList;
        }

        public final JsonArray getRecommendationsJsonArray(boolean isGlobal) {
            String htmlText;
            if (isGlobal) {
                htmlText = Utils.getHtmlText(Vers.i.ideaSkyGlobalUrl + "config/recommendations.json", 6);
            } else {
                htmlText = Utils.getHtmlText(Vers.i.ideaSkyUrl + "config/recommendations.json", 6);
            }
            JsonElement string = JsonParser.parseString(htmlText);
            Intrinsics.checkNotNull(string, "null cannot be cast to non-null type com.google.gson.JsonArray");
            return (JsonArray) string;
        }

        public final JsonArray getAllItemsJsonArray(boolean isGlobal) {
            String str;
            if (isGlobal) {
                str = Vers.i.ideaSkyGlobalUrl;
            } else {
                str = Vers.i.ideaSkyUrl;
            }
            JsonElement string = JsonParser.parseString(Utils.getHtmlText(str + "config/items_publish.json", 6));
            Intrinsics.checkNotNull(string, "null cannot be cast to non-null type com.google.gson.JsonArray");
            return (JsonArray) string;
        }

        public final String getUploadInformation(boolean isGlobal) {
            if (isGlobal) {
                String htmlText = Utils.getHtmlText(Vers.i.ideaSkyGlobalUrl + "config/upload_announcement.txt", 6);
                Intrinsics.checkNotNullExpressionValue(htmlText, "getHtmlText(Vers.i.ideaS…load_announcement.txt\",6)");
                return htmlText;
            }
            String htmlText2 = Utils.getHtmlText(Vers.i.ideaSkyUrl + "config/upload_announcement.txt", 6);
            Intrinsics.checkNotNullExpressionValue(htmlText2, "getHtmlText(Vers.i.ideaS…load_announcement.txt\",6)");
            return htmlText2;
        }

        public final String getForwardLink(int rid) {
            return Vers.i.supportWebsiteUrl + "ideasky.html#" + rid + "inideasky";
        }

        public final void applyDownloadMap(final Runnable runnable) {
            Intrinsics.checkNotNullParameter(runnable, "runnable");
            if (Vers.ideaSkyDownloadMap == null) {
                getDownloadMap(new OnDownloadMapGetListener() { // from class: com.venter.hopweb.ideasky.ServerHelper$Companion$applyDownloadMap$1
                    @Override // com.venter.hopweb.ideasky.ServerHelper.OnDownloadMapGetListener
                    public void onGet(HashMap<Integer, Integer> downloadNumMap) {
                        Vers.ideaSkyDownloadMap = downloadNumMap;
                        runnable.run();
                    }
                });
            } else {
                runnable.run();
            }
        }

        public final void getDownloadMap(final OnDownloadMapGetListener onDownloadMapGetListener) {
            Intrinsics.checkNotNullParameter(onDownloadMapGetListener, "onDownloadMapGetListener");
            final HashMap<Integer, Integer> map = new HashMap<>();
            try {
                LCQuery lCQuery = new LCQuery("IdeaSky");
                lCQuery.whereGreaterThanOrEqualTo("Download", 20);
                lCQuery.limit(1000);
                lCQuery.findInBackground().subscribe(new Observer<List<? extends LCObject>>() { // from class: com.venter.hopweb.ideasky.ServerHelper$Companion$getDownloadMap$1
                    @Override // io.reactivex.Observer
                    public void onComplete() {
                    }

                    @Override // io.reactivex.Observer
                    public void onSubscribe(Disposable d) {
                        Intrinsics.checkNotNullParameter(d, "d");
                    }

                    @Override // io.reactivex.Observer
                    public void onError(Throwable e) {
                        Intrinsics.checkNotNullParameter(e, "e");
                        onDownloadMapGetListener.onGet(map);
                    }

                    @Override // io.reactivex.Observer
                    public void onNext(List<? extends LCObject> t) {
                        Intrinsics.checkNotNullParameter(t, "t");
                        if (!t.isEmpty()) {
                            List<LCObject> listSortedWith = CollectionsKt.sortedWith(t, new Comparator() { // from class: com.venter.hopweb.ideasky.ServerHelper$Companion$getDownloadMap$1$onNext$$inlined$sortedByDescending$1
                                /* JADX WARN: Multi-variable type inference failed */
                                @Override // java.util.Comparator
                                public final int compare(T t2, T t3) {
                                    LCObject lCObject = (LCObject) t3;
                                    Intrinsics.checkNotNull(lCObject);
                                    Integer numValueOf = Integer.valueOf(lCObject.getInt("Download"));
                                    LCObject lCObject2 = (LCObject) t2;
                                    Intrinsics.checkNotNull(lCObject2);
                                    return ComparisonsKt.compareValues(numValueOf, Integer.valueOf(lCObject2.getInt("Download")));
                                }
                            });
                            ArrayList arrayList = new ArrayList();
                            for (LCObject lCObject : listSortedWith) {
                                if (lCObject != null) {
                                    map.put(Integer.valueOf(lCObject.getInt("RID")), Integer.valueOf(lCObject.getInt("Download")));
                                    arrayList.add(Integer.valueOf(lCObject.getInt("RID")));
                                }
                            }
                            Vers.ideaSkyDownloadSortArray = CollectionsKt.toIntArray(arrayList);
                        }
                        onDownloadMapGetListener.onGet(map);
                    }
                });
            } catch (Exception unused) {
                onDownloadMapGetListener.onGet(map);
            }
        }
    }
}
