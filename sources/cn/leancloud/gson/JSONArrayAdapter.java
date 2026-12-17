package cn.leancloud.gson;

import cn.leancloud.json.JSONArray;
import com.google.gson.JsonArray;
import com.google.gson.JsonElement;
import com.google.gson.TypeAdapter;
import com.google.gson.stream.JsonReader;
import com.google.gson.stream.JsonWriter;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public class JSONArrayAdapter extends TypeAdapter<JSONArray> {
    @Override // com.google.gson.TypeAdapter
    public void write(JsonWriter jsonWriter, JSONArray jSONArray) throws IOException {
        if (jSONArray instanceof GsonArray) {
            GsonWrapper.getAdapter(JsonElement.class).write(jsonWriter, ((GsonArray) jSONArray).getRawObject());
        } else {
            jsonWriter.nullValue();
        }
    }

    /* JADX WARN: Can't rename method to resolve collision */
    @Override // com.google.gson.TypeAdapter
    public JSONArray read(JsonReader jsonReader) throws IOException {
        return new GsonArray((JsonArray) ((JsonElement) GsonWrapper.getAdapter(JsonElement.class).read(jsonReader)));
    }
}
