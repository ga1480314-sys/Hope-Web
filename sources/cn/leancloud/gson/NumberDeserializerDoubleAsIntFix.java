package cn.leancloud.gson;

import com.google.gson.JsonDeserializationContext;
import com.google.gson.JsonDeserializer;
import com.google.gson.JsonElement;
import com.google.gson.JsonParseException;
import com.google.gson.JsonPrimitive;
import java.lang.reflect.Type;

/* JADX INFO: loaded from: classes.dex */
public class NumberDeserializerDoubleAsIntFix implements JsonDeserializer<Number> {
    /* JADX WARN: Can't rename method to resolve collision */
    @Override // com.google.gson.JsonDeserializer
    public Number deserialize(JsonElement jsonElement, Type type, JsonDeserializationContext jsonDeserializationContext) throws JsonParseException {
        return (Number) read(jsonElement);
    }

    public static Object parsePrecisionNumber(Number number) {
        if (number == null) {
            return null;
        }
        if (Math.floor(number.doubleValue()) != Math.ceil(number.doubleValue())) {
            return Double.valueOf(number.doubleValue());
        }
        double dCeil = Math.ceil(number.doubleValue());
        if (dCeil == number.intValue()) {
            return Integer.valueOf(number.intValue());
        }
        if (dCeil == number.longValue()) {
            return Long.valueOf(number.longValue());
        }
        return Double.valueOf(number.doubleValue());
    }

    public Object read(JsonElement jsonElement) {
        if (!jsonElement.isJsonPrimitive()) {
            return null;
        }
        JsonPrimitive asJsonPrimitive = jsonElement.getAsJsonPrimitive();
        if (asJsonPrimitive.isBoolean()) {
            return Boolean.valueOf(asJsonPrimitive.getAsBoolean());
        }
        if (asJsonPrimitive.isString()) {
            return asJsonPrimitive.getAsString();
        }
        if (asJsonPrimitive.isNumber()) {
            return parsePrecisionNumber(asJsonPrimitive.getAsNumber());
        }
        return null;
    }
}
