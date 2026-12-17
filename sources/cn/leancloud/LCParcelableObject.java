package cn.leancloud;

import android.os.Parcel;
import android.os.Parcelable;
import cn.leancloud.utils.LogUtil;

/* JADX INFO: loaded from: classes.dex */
public class LCParcelableObject implements Parcelable {
    private LCObject instance;
    private static final LCLogger LOGGER = LogUtil.getLogger(LCParcelableObject.class);
    public static final transient Parcelable.Creator<LCParcelableObject> CREATOR = LCObjectCreator.instance;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public LCParcelableObject(LCObject lCObject) {
        this.instance = lCObject;
    }

    public LCParcelableObject() {
        this.instance = null;
    }

    public LCObject object() {
        return this.instance;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        String archiveContent = ArchivedRequests.getArchiveContent(this.instance, false);
        parcel.writeString(this.instance.getClassName());
        parcel.writeString(archiveContent);
        LOGGER.d("writeToParcel with archivedContent: " + archiveContent);
    }

    public static class LCObjectCreator implements Parcelable.Creator<LCParcelableObject> {
        public static LCObjectCreator instance = new LCObjectCreator();

        private LCObjectCreator() {
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public LCParcelableObject createFromParcel(Parcel parcel) {
            String string = parcel.readString();
            String string2 = parcel.readString();
            LCParcelableObject.LOGGER.d("createFromParcel with archivedContent: " + string2 + ", className: " + string);
            return new LCParcelableObject(Transformer.transform(ArchivedRequests.parseAVObject(string2), string));
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public LCParcelableObject[] newArray(int i) {
            return new LCParcelableObject[i];
        }
    }
}
