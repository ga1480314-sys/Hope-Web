package cn.leancloud.service;

import io.reactivex.Observable;
import retrofit2.http.GET;
import retrofit2.http.Query;

/* JADX INFO: loaded from: classes.dex */
public interface AppRouterService {
    @GET("/v1/route")
    Observable<RTMConnectionServerResponse> getRTMConnectionServer(@Query("appId") String str, @Query("installationId") String str2, @Query("secure") int i);

    @GET("/2/route")
    Observable<AppAccessEndpoint> getRouter(@Query("appId") String str);
}
