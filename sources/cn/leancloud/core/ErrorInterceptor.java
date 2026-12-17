package cn.leancloud.core;

import java.io.IOException;
import okhttp3.Interceptor;
import okhttp3.Response;

/* JADX INFO: loaded from: classes.dex */
public class ErrorInterceptor implements Interceptor {
    private void throwError(Response response, int i) throws IOException {
    }

    @Override // okhttp3.Interceptor
    public Response intercept(Interceptor.Chain chain) throws IOException {
        Response responseProceed = chain.proceed(chain.request());
        int iCode = responseProceed.code();
        if (iCode >= 300) {
            throwError(responseProceed, iCode);
        }
        return responseProceed;
    }
}
