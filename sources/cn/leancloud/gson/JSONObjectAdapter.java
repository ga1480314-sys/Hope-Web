package cn.leancloud.gson;

import cn.leancloud.json.JSONObject;
import com.google.gson.JsonElement;
import com.google.gson.JsonObject;
import com.google.gson.TypeAdapter;
import com.google.gson.stream.JsonReader;
import com.google.gson.stream.JsonWriter;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public class JSONObjectAdapter extends TypeAdapter<JSONObject> {
    @Override // com.google.gson.TypeAdapter
    public void write(JsonWriter jsonWriter, JSONObject jSONObject) throws IOException {
        if (!(jSONObject instanceof GsonObject)) {
            jsonWriter.nullValue();
        } else {
            GsonWrapper.getAdapter(JsonElement.class).write(jsonWriter, ((GsonObject) jSONObject).getRawObject());
        }
    }

    /* JADX WARN: Can't rename method to resolve collision */
    @Override // com.google.gson.TypeAdapter
    public JSONObject read(JsonReader jsonReader) throws IOException {
        return new GsonObject((JsonObject) ((JsonElement) GsonWrapper.getAdapter(JsonElement.class).read(jsonReader)));
    }
}
