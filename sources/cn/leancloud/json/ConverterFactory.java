package cn.leancloud.json;

import retrofit2.Converter;

/* JADX INFO: loaded from: classes.dex */
public interface ConverterFactory {
    JSONParser createJSONParser();

    Converter.Factory generateRetrofitConverterFactory();
}
