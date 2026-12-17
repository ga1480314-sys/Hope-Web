package cn.leancloud.core;

import cn.leancloud.LCCloud;
import cn.leancloud.utils.StringUtil;
import com.umeng.commonsdk.statistics.SdkVersion;
import java.io.IOException;
import okhttp3.Interceptor;
import okhttp3.Request;
import okhttp3.Response;
import org.eclipse.jgit.transport.WalkEncryption;

/* JADX INFO: loaded from: classes.dex */
public class RequestPaddingInterceptor implements Interceptor {
    private static final String DEFAULT_CONTENT_TYPE = "application/json";
    private static final String HEADER_KEY_ACCEPT = "Accept";
    private static final String HEADER_KEY_CONTENT_TYPE = "Content-Type";
    public static final String HEADER_KEY_LC_APPID = "X-LC-Id";
    public static final String HEADER_KEY_LC_APPKEY = "X-LC-Key";
    public static final String HEADER_KEY_LC_HOOKKEY = "X-LC-Hook-Key";
    private static final String HEADER_KEY_LC_PROD_MODE = "X-LC-Prod";
    public static final String HEADER_KEY_LC_SIGN = "X-LC-Sign";
    private static final String HEADER_KEY_USER_AGENT = "User-Agent";
    private static RequestSignature requestSignature = new GeneralRequestSignature();

    public static void changeRequestSignature(RequestSignature requestSignature2) {
        requestSignature = requestSignature2;
    }

    @Override // okhttp3.Interceptor
    public Response intercept(Interceptor.Chain chain) throws IOException {
        Request.Builder builderHeader = chain.request().newBuilder().header(HEADER_KEY_LC_PROD_MODE, LCCloud.isProductionMode() ? SdkVersion.MINI_VERSION : WalkEncryption.Vals.DEFAULT_VERS).header(HEADER_KEY_LC_APPID, LeanCloud.getApplicationId()).header(HEADER_KEY_LC_SIGN, requestSignature.generateSign()).header("Accept", DEFAULT_CONTENT_TYPE).header("Content-Type", DEFAULT_CONTENT_TYPE).header("User-Agent", AppConfiguration.getUserAgent());
        if (!StringUtil.isEmpty(LeanCloud.getHookKey())) {
            builderHeader = builderHeader.header(HEADER_KEY_LC_HOOKKEY, LeanCloud.getHookKey());
        }
        return chain.proceed(builderHeader.build());
    }
}
