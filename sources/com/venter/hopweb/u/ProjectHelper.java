package com.venter.hopweb.u;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import com.google.gson.JsonArray;
import com.google.gson.JsonElement;
import com.google.gson.JsonParser;
import com.google.gson.JsonPrimitive;
import com.umeng.analytics.pro.d;
import com.venter.hopweb.ProjectAdapter;
import java.io.File;
import java.io.FileReader;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.Metadata;
import kotlin.collections.ArraysKt;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import okhttp3.HttpUrl;
import org.eclipse.jgit.lib.BranchConfig;

/* JADX INFO: compiled from: ProjectHelper.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(d1 = {"\u0000\f\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\u0018\u0000 \u00032\u00020\u0001:\u0001\u0003B\u0005¢\u0006\u0002\u0010\u0002¨\u0006\u0004"}, d2 = {"Lcom/venter/hopweb/u/ProjectHelper;", "", "()V", "Companion", "app_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public final class ProjectHelper {

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);

    /* JADX INFO: compiled from: ProjectHelper.kt */
    @Metadata(d1 = {"\u0000<\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u0011\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010!\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0005\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u0019\u0010\u0003\u001a\b\u0012\u0004\u0012\u00020\u00050\u00042\u0006\u0010\u0006\u001a\u00020\u0007¢\u0006\u0002\u0010\bJ+\u0010\t\u001a\b\u0012\u0004\u0012\u00020\u00050\u00042\u0006\u0010\u0006\u001a\u00020\u00072\u0010\b\u0002\u0010\n\u001a\n\u0012\u0004\u0012\u00020\f\u0018\u00010\u000b¢\u0006\u0002\u0010\rJ\u0019\u0010\u000e\u001a\b\u0012\u0004\u0012\u00020\u00050\u00042\u0006\u0010\u0006\u001a\u00020\u0007¢\u0006\u0002\u0010\bJ\u0016\u0010\u000f\u001a\b\u0012\u0004\u0012\u00020\u00110\u00102\u0006\u0010\u0006\u001a\u00020\u0007H\u0002J\u0016\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0014\u001a\u00020\u0011J\u001e\u0010\u0015\u001a\u00020\u00132\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0016\u001a\u00020\u00112\u0006\u0010\u0017\u001a\u00020\u0011¨\u0006\u0018"}, d2 = {"Lcom/venter/hopweb/u/ProjectHelper$Companion;", "", "()V", "getAllDataBeanArray", "", "Lcom/venter/hopweb/ProjectAdapter$DataBean;", d.R, "Landroid/content/Context;", "(Landroid/content/Context;)[Lcom/venter/hopweb/ProjectAdapter$DataBean;", "getCustomDataBeanArray", "fileList", "", "Ljava/io/File;", "(Landroid/content/Context;Ljava/util/List;)[Lcom/venter/hopweb/ProjectAdapter$DataBean;", "getRecentDataArray", "getRecordNameList", "", "", "record", "", "projectName", "renameProject", "originProjectName", "newProjectName", "app_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        private final List<String> getRecordNameList(Context context) {
            JsonArray asJsonArray;
            try {
                asJsonArray = JsonParser.parseReader(new FileReader(new File(context.getFilesDir(), "project_record.json"))).getAsJsonArray();
            } catch (Exception unused) {
                asJsonArray = JsonParser.parseString(HttpUrl.PATH_SEGMENT_ENCODE_SET_URI).getAsJsonArray();
            }
            Intrinsics.checkNotNullExpressionValue(asJsonArray, "try {\n                Js…asJsonArray\n            }");
            List<JsonElement> mutableList = CollectionsKt.toMutableList(asJsonArray);
            int size = mutableList.size();
            for (int i = 0; i < size; i++) {
                if (!new File(Vers.getProjectsFolder(), ((JsonElement) mutableList.get(i)).getAsString()).exists()) {
                    mutableList.set(i, null);
                }
            }
            ArrayList arrayList = new ArrayList();
            for (JsonElement jsonElement : mutableList) {
                if (jsonElement != null) {
                    String asString = jsonElement.getAsString();
                    Intrinsics.checkNotNullExpressionValue(asString, "element.asString");
                    arrayList.add(asString);
                }
            }
            if (arrayList.size() > 8) {
                int size2 = arrayList.size() - 8;
                int i2 = 1;
                if (1 <= size2) {
                    while (true) {
                        arrayList.remove(0);
                        if (i2 == size2) {
                            break;
                        }
                        i2++;
                    }
                }
            }
            return arrayList;
        }

        public final void renameProject(Context context, String originProjectName, String newProjectName) {
            Intrinsics.checkNotNullParameter(context, "context");
            Intrinsics.checkNotNullParameter(originProjectName, "originProjectName");
            Intrinsics.checkNotNullParameter(newProjectName, "newProjectName");
            List<String> recordNameList = getRecordNameList(context);
            List<String> list = recordNameList;
            int i = 0;
            for (Object obj : list) {
                int i2 = i + 1;
                if (i < 0) {
                    CollectionsKt.throwIndexOverflow();
                }
                if (Intrinsics.areEqual((String) obj, originProjectName)) {
                    recordNameList.set(i, newProjectName);
                }
                i = i2;
            }
            File file = new File(context.getFilesDir(), "project_record.json");
            JsonArray jsonArray = new JsonArray();
            Iterator<T> it = list.iterator();
            while (it.hasNext()) {
                jsonArray.add(new JsonPrimitive((String) it.next()));
            }
            file.createNewFile();
            Utils.write(jsonArray.toString(), file);
            new File(Vers.getProjectsFolder(), originProjectName).renameTo(new File(Vers.getProjectsFolder(), newProjectName));
        }

        public final void record(Context context, String projectName) {
            Intrinsics.checkNotNullParameter(context, "context");
            Intrinsics.checkNotNullParameter(projectName, "projectName");
            File file = new File(context.getFilesDir(), "project_record.json");
            List<String> recordNameList = getRecordNameList(context);
            int size = recordNameList.size();
            for (int i = 0; i < size; i++) {
                if (Intrinsics.areEqual(recordNameList.get(i), projectName)) {
                    recordNameList.remove(i);
                    break;
                }
            }
            if (recordNameList.size() == 8) {
                recordNameList.remove(0);
            }
            recordNameList.add(projectName);
            JsonArray jsonArray = new JsonArray();
            Iterator<T> it = recordNameList.iterator();
            while (it.hasNext()) {
                jsonArray.add(new JsonPrimitive((String) it.next()));
            }
            file.createNewFile();
            Utils.write(jsonArray.toString(), file);
        }

        public final ProjectAdapter.DataBean[] getRecentDataArray(Context context) {
            Intrinsics.checkNotNullParameter(context, "context");
            List listAsReversedMutable = CollectionsKt.asReversedMutable(getRecordNameList(context));
            if (listAsReversedMutable.size() < 8) {
                File[] fileArrListFiles = Vers.getProjectsFolder().listFiles();
                File[] fileArr = fileArrListFiles != null ? (File[]) ArraysKt.sortedArray(fileArrListFiles) : null;
                Intrinsics.checkNotNull(fileArr);
                int length = fileArr.length;
                for (int i = 0; listAsReversedMutable.size() < 8 && listAsReversedMutable.size() < length && i < length; i++) {
                    if (!listAsReversedMutable.contains(fileArr[i].getName())) {
                        String name = fileArr[i].getName();
                        Intrinsics.checkNotNullExpressionValue(name, "allFilesArray[index].name");
                        listAsReversedMutable.add(name);
                    }
                }
            }
            ArrayList arrayList = new ArrayList();
            Iterator it = listAsReversedMutable.iterator();
            while (it.hasNext()) {
                arrayList.add(new File(Vers.getProjectsFolder(), (String) it.next()));
            }
            return getCustomDataBeanArray(context, arrayList);
        }

        public final ProjectAdapter.DataBean[] getAllDataBeanArray(Context context) {
            Intrinsics.checkNotNullParameter(context, "context");
            return getCustomDataBeanArray$default(this, context, null, 2, null);
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ ProjectAdapter.DataBean[] getCustomDataBeanArray$default(Companion companion, Context context, List list, int i, Object obj) {
            if ((i & 2) != 0) {
                list = null;
            }
            return companion.getCustomDataBeanArray(context, list);
        }

        public final ProjectAdapter.DataBean[] getCustomDataBeanArray(Context context, List<? extends File> fileList) {
            File[] fileArr;
            Bitmap iconBitmap;
            Intrinsics.checkNotNullParameter(context, "context");
            if (fileList == null || (fileArr = (File[]) fileList.toArray(new File[0])) == null) {
                File[] fileArrListFiles = Vers.getProjectsFolder().listFiles();
                fileArr = fileArrListFiles != null ? (File[]) ArraysKt.sortedArray(fileArrListFiles) : null;
                Intrinsics.checkNotNull(fileArr);
            }
            ArrayList arrayList = new ArrayList();
            for (File file : fileArr) {
                if (!file.isFile() && file.listFiles() != null) {
                    File file2 = new File(file, "favicon.png");
                    File[] fileArrListFiles2 = file.listFiles();
                    Intrinsics.checkNotNull(fileArrListFiles2);
                    for (File file3 : fileArrListFiles2) {
                        if (Utils.isBitmapPicture(file3)) {
                            String name = file3.getName();
                            Intrinsics.checkNotNullExpressionValue(name, "nowFile.name");
                            String[] strArr = (String[]) StringsKt.split$default((CharSequence) name, new String[]{BranchConfig.LOCAL_REPOSITORY}, false, 0, 6, (Object) null).toArray(new String[0]);
                            if (strArr.length == 2 && Intrinsics.areEqual(strArr[0], "favicon")) {
                                file2 = file3;
                                break;
                            }
                        }
                    }
                    Intrinsics.checkNotNull(file2);
                    if (file2.exists()) {
                        iconBitmap = BitmapFactory.decodeFile(file2.getPath());
                    } else {
                        iconBitmap = BitmapFactory.decodeFile(Vers.i.getHWFavicon(context).getPath());
                    }
                    if (iconBitmap == null || iconBitmap.getByteCount() >= 104857600) {
                        iconBitmap = BitmapFactory.decodeFile(Vers.i.getHWFavicon(context).getPath());
                    }
                    Intrinsics.checkNotNullExpressionValue(iconBitmap, "iconBitmap");
                    String name2 = file.getName();
                    Intrinsics.checkNotNullExpressionValue(name2, "file.name");
                    String fileLastTime = Utils.getFileLastTime(file);
                    Intrinsics.checkNotNullExpressionValue(fileLastTime, "getFileLastTime(file)");
                    Intrinsics.checkNotNullExpressionValue(file, "file");
                    arrayList.add(new ProjectAdapter.DataBean(iconBitmap, name2, fileLastTime, file));
                }
            }
            return (ProjectAdapter.DataBean[]) arrayList.toArray(new ProjectAdapter.DataBean[0]);
        }
    }
}
