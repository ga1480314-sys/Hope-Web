package cn.leancloud.gson;

import cn.leancloud.upload.FileUploadToken;
import com.google.gson.TypeAdapter;
import com.google.gson.stream.JsonReader;
import com.google.gson.stream.JsonToken;
import com.google.gson.stream.JsonWriter;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
@Deprecated
public class FileUploadTokenAdapter extends TypeAdapter<FileUploadToken> {
    private static final String FIELD_BUCKET = "bucket";
    private static final String FIELD_KEY = "key";
    private static final String FIELD_OBJECTID = "objectId";
    private static final String FIELD_PROVIDER = "provider";
    private static final String FIELD_TOKEN = "token";
    private static final String FIELD_UPLOAD_URL = "upload_url";
    private static final String FIELD_URL = "url";

    @Override // com.google.gson.TypeAdapter
    public void write(JsonWriter jsonWriter, FileUploadToken fileUploadToken) throws IOException {
        jsonWriter.beginObject();
        jsonWriter.name(FIELD_BUCKET).value(fileUploadToken.getBucket());
        jsonWriter.name("objectId").value(fileUploadToken.getObjectId());
        jsonWriter.name(FIELD_UPLOAD_URL).value(fileUploadToken.getUploadUrl());
        jsonWriter.name("provider").value(fileUploadToken.getProvider());
        jsonWriter.name(FIELD_TOKEN).value(fileUploadToken.getToken());
        jsonWriter.name("url").value(fileUploadToken.getUrl());
        jsonWriter.name(FIELD_KEY).value(fileUploadToken.getKey());
        jsonWriter.endObject();
        jsonWriter.flush();
    }

    /* JADX WARN: Can't rename method to resolve collision */
    @Override // com.google.gson.TypeAdapter
    public FileUploadToken read(JsonReader jsonReader) throws IOException {
        FileUploadToken fileUploadToken = new FileUploadToken();
        jsonReader.beginObject();
        String strNextName = null;
        while (jsonReader.hasNext()) {
            if (jsonReader.peek().equals(JsonToken.NAME)) {
                strNextName = jsonReader.nextName();
            }
            jsonReader.peek();
            String strNextString = jsonReader.nextString();
            if (FIELD_BUCKET.equals(strNextName)) {
                fileUploadToken.setBucket(strNextString);
            }
            if ("objectId".equals(strNextName)) {
                fileUploadToken.setObjectId(strNextString);
            }
            if (FIELD_UPLOAD_URL.equals(strNextName)) {
                fileUploadToken.setUploadUrl(strNextString);
            }
            if ("provider".equals(strNextName)) {
                fileUploadToken.setProvider(strNextString);
            }
            if (FIELD_TOKEN.equals(strNextName)) {
                fileUploadToken.setToken(strNextString);
            }
            if ("url".equals(strNextName)) {
                fileUploadToken.setUrl(strNextString);
            }
            if (FIELD_KEY.equals(strNextName)) {
                fileUploadToken.setKey(strNextString);
            }
        }
        jsonReader.endObject();
        return fileUploadToken;
    }
}
