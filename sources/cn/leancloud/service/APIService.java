package cn.leancloud.service;

import cn.leancloud.LCFile;
import cn.leancloud.LCFriendship;
import cn.leancloud.LCLeaderboardResult;
import cn.leancloud.LCObject;
import cn.leancloud.LCRole;
import cn.leancloud.LCStatisticResult;
import cn.leancloud.LCStatus;
import cn.leancloud.LCUser;
import cn.leancloud.json.JSONObject;
import cn.leancloud.query.LCQueryResult;
import cn.leancloud.search.LCSearchResponse;
import cn.leancloud.sms.LCCaptchaDigest;
import cn.leancloud.sms.LCCaptchaValidateResult;
import cn.leancloud.types.LCDate;
import cn.leancloud.types.LCNull;
import cn.leancloud.upload.FileUploadToken;
import io.reactivex.Observable;
import java.util.List;
import java.util.Map;
import retrofit2.Call;
import retrofit2.http.Body;
import retrofit2.http.DELETE;
import retrofit2.http.GET;
import retrofit2.http.HTTP;
import retrofit2.http.Header;
import retrofit2.http.POST;
import retrofit2.http.PUT;
import retrofit2.http.Path;
import retrofit2.http.Query;
import retrofit2.http.QueryMap;

/* JADX INFO: loaded from: classes.dex */
public interface APIService {
    public static final String HEADER_KEY_LC_SESSIONTOKEN = "X-LC-Session";

    @PUT("/1.1/users/friendshipRequests/{requestId}/accept")
    Observable<LCObject> acceptFriendshipRequest(@Header(HEADER_KEY_LC_SESSIONTOKEN) String str, @Path("requestId") String str2, @Body JSONObject jSONObject);

    @POST("/1.1/users/friendshipRequests")
    Observable<LCObject> applyFriendship(@Header(HEADER_KEY_LC_SESSIONTOKEN) String str, @Body JSONObject jSONObject);

    @POST("/1.1/batch")
    Observable<List<Map<String, Object>>> batchCreate(@Header(HEADER_KEY_LC_SESSIONTOKEN) String str, @Body JSONObject jSONObject);

    @POST("/1.1/batch/save")
    Observable<JSONObject> batchUpdate(@Header(HEADER_KEY_LC_SESSIONTOKEN) String str, @Body JSONObject jSONObject);

    @POST("/1.1/users/self/friendBlocklist/{objectId}")
    Observable<JSONObject> blockFriendByObjectId(@Header(HEADER_KEY_LC_SESSIONTOKEN) String str, @Path(LCObject.KEY_OBJECT_ID) String str2);

    @GET("/1.1/users/me")
    Observable<LCUser> checkAuthenticated(@Header(HEADER_KEY_LC_SESSIONTOKEN) String str, @QueryMap Map<String, String> map);

    @POST("/1.1/functions/{name}")
    Observable<Map<String, Object>> cloudFunction(@Header(HEADER_KEY_LC_SESSIONTOKEN) String str, @Path("name") String str2, @Body Map<String, Object> map);

    @GET("/1.1/cloudQuery")
    Observable<LCQueryResult> cloudQuery(@Header(HEADER_KEY_LC_SESSIONTOKEN) String str, @QueryMap Map<String, String> map);

    @POST("/1.1/call/{name}")
    Observable<Map<String, Object>> cloudRPC(@Header(HEADER_KEY_LC_SESSIONTOKEN) String str, @Path("name") String str2, @Body Object obj);

    @POST("/1.1/leaderboard/leaderboards")
    Observable<LCObject> createLeaderboard(@Body Map<String, Object> map);

    @POST("/1.1/classes/{className}")
    Observable<LCObject> createObject(@Header(HEADER_KEY_LC_SESSIONTOKEN) String str, @Path(LCObject.KEY_CLASSNAME) String str2, @Body JSONObject jSONObject, @Query("fetchWhenSave") boolean z, @Query("where") JSONObject jSONObject2);

    @POST("/1.1/roles")
    Observable<LCRole> createRole(@Body JSONObject jSONObject);

    @POST("/1.1/fileTokens")
    Observable<FileUploadToken> createUploadToken(@Header(HEADER_KEY_LC_SESSIONTOKEN) String str, @Body JSONObject jSONObject);

    @GET("/1.1/date")
    Observable<LCDate> currentTimeMillis();

    @PUT("/1.1/users/friendshipRequests/{requestId}/decline")
    Observable<LCObject> declineFriendshipRequest(@Header(HEADER_KEY_LC_SESSIONTOKEN) String str, @Path("requestId") String str2);

    @DELETE("/1.1/subscribe/statuses/inbox")
    Observable<LCNull> deleteInboxStatus(@Header(HEADER_KEY_LC_SESSIONTOKEN) String str, @QueryMap Map<String, Object> map);

    @HTTP(hasBody = true, method = "DELETE", path = "/1.1/classes/{className}/{objectId}")
    Observable<LCNull> deleteObject(@Header(HEADER_KEY_LC_SESSIONTOKEN) String str, @Path(LCObject.KEY_CLASSNAME) String str2, @Path(LCObject.KEY_OBJECT_ID) String str3, @Body Map<String, Object> map);

    @DELETE("/1.1/statuses/{statusId}")
    Observable<LCNull> deleteStatus(@Header(HEADER_KEY_LC_SESSIONTOKEN) String str, @Path("statusId") String str2);

    @HTTP(hasBody = true, method = "DELETE", path = "/1.1/{endpointClass}/{objectId}")
    Observable<LCNull> deleteWholeObject(@Header(HEADER_KEY_LC_SESSIONTOKEN) String str, @Path("endpointClass") String str2, @Path(LCObject.KEY_OBJECT_ID) String str3, @Body Map<String, Object> map);

    @DELETE("/1.1/leaderboard/leaderboards/{statisticName}")
    Observable<LCObject> destroyLeaderboard(@Path("statisticName") String str);

    @GET("/1.1/files/{objectId}")
    Observable<LCFile> fetchFile(@Header(HEADER_KEY_LC_SESSIONTOKEN) String str, @Path(LCObject.KEY_OBJECT_ID) String str2);

    @GET("/1.1/leaderboard/leaderboards/{statisticName}")
    Observable<LCObject> fetchLeaderboard(@Path("statisticName") String str);

    @GET("/1.1/classes/{className}/{objectId}")
    Observable<LCObject> fetchObject(@Header(HEADER_KEY_LC_SESSIONTOKEN) String str, @Path(LCObject.KEY_CLASSNAME) String str2, @Path(LCObject.KEY_OBJECT_ID) String str3);

    @GET("/1.1/classes/{className}/{objectId}")
    Observable<LCObject> fetchObject(@Header(HEADER_KEY_LC_SESSIONTOKEN) String str, @Path(LCObject.KEY_CLASSNAME) String str2, @Path(LCObject.KEY_OBJECT_ID) String str3, @Query("include") String str4);

    @GET("/1.1/statuses/{statusId}")
    Observable<LCStatus> fetchSingleStatus(@Header(HEADER_KEY_LC_SESSIONTOKEN) String str, @Path("statusId") String str2);

    @GET("/1.1/statuses")
    Observable<LCQueryResult> fetchStatuses(@Header(HEADER_KEY_LC_SESSIONTOKEN) String str, @QueryMap Map<String, String> map);

    @POST("/1.1/fileCallback")
    Call<LCNull> fileCallback(@Header(HEADER_KEY_LC_SESSIONTOKEN) String str, @Body JSONObject jSONObject);

    @GET("/1.1/classes/{className}")
    Observable<List<? extends LCObject>> findObjects(@Header(HEADER_KEY_LC_SESSIONTOKEN) String str, @Path(LCObject.KEY_CLASSNAME) String str2);

    @POST("/1.1/users/{followee}/friendship/{follower}")
    Observable<JSONObject> followUser(@Header(HEADER_KEY_LC_SESSIONTOKEN) String str, @Path("followee") String str2, @Path("follower") String str3, @Body Map<String, Object> map);

    @GET("/1.1/leaderboard/users/self/statistics")
    Observable<LCStatisticResult> getAuthenticatedUserStatistics(@Header(HEADER_KEY_LC_SESSIONTOKEN) String str);

    @GET("/1.1/users/self/friendBlocklist")
    Observable<LCQueryResult> getBlockListOfFriend(@Header(HEADER_KEY_LC_SESSIONTOKEN) String str, @QueryMap Map<String, String> map);

    @GET("/1.1/leaderboard/entities/{entityId}/statistics")
    Observable<LCStatisticResult> getEntityStatistics(@Path("entityId") String str, @Query("statistics") String str2);

    @GET("/1.1/users/{userId}/followers")
    Observable<LCQueryResult> getFollowers(@Header(HEADER_KEY_LC_SESSIONTOKEN) String str, @Path("userId") String str2, @QueryMap Map<String, String> map);

    @GET("/1.1/users/{userId}/followersAndFollowees")
    Observable<JSONObject> getFollowersAndFollowees(@Header(HEADER_KEY_LC_SESSIONTOKEN) String str, @Path("userId") String str2);

    @GET("/1.1/users/self/friends")
    Observable<LCQueryResult> getFriends(@Header(HEADER_KEY_LC_SESSIONTOKEN) String str, @QueryMap Map<String, String> map);

    @GET("/1.1/subscribe/statuses/count")
    Observable<JSONObject> getInboxCount(@Header(HEADER_KEY_LC_SESSIONTOKEN) String str, @QueryMap Map<String, String> map);

    @GET("/1.1/leaderboard/leaderboards/{memberType}/{statisticName}/ranks/{entityId}")
    Observable<LCLeaderboardResult> getLeaderboardAroundResults(@Path("memberType") String str, @Path("statisticName") String str2, @Path("entityId") String str3, @QueryMap Map<String, Object> map);

    @GET("/1.1/leaderboard/leaderboards/{memberType}/{statisticName}/ranks")
    Observable<LCLeaderboardResult> getLeaderboardResults(@Path("memberType") String str, @Path("statisticName") String str2, @QueryMap Map<String, Object> map);

    @GET("/1.1/leaderboard/objects/{objectId}/statistics")
    Observable<LCStatisticResult> getObjectStatistics(@Path(LCObject.KEY_OBJECT_ID) String str, @Query("statistics") String str2);

    @GET("/1.1/leaderboard/users/{userId}/statistics")
    Observable<LCStatisticResult> getUserStatistics(@Path("userId") String str, @Query("statistics") String str2);

    @GET("/1.1/{endpointClass}/{objectId}")
    Observable<LCObject> getWholeObject(@Header(HEADER_KEY_LC_SESSIONTOKEN) String str, @Path("endpointClass") String str2, @Path(LCObject.KEY_OBJECT_ID) String str3, @Query("include") String str4);

    @POST("/1.1/login")
    Observable<LCUser> login(@Body JSONObject jSONObject);

    @POST("/1.1/statuses")
    Observable<LCStatus> postStatus(@Header(HEADER_KEY_LC_SESSIONTOKEN) String str, @Body Map<String, Object> map);

    @POST("/1.1/leaderboard/{memberType}/statistics/{statisticName}")
    Observable<LCStatisticResult> queryGroupStatistics(@Path("memberType") String str, @Path("statisticName") String str2, @Body Map<String, Object> map);

    @GET("/1.1/subscribe/statuses")
    Observable<LCQueryResult> queryInbox(@Header(HEADER_KEY_LC_SESSIONTOKEN) String str, @QueryMap Map<String, String> map);

    @POST("/1.1/leaderboard/leaderboards/{memberType}/{statisticName}/group/ranks/{targetId}")
    Observable<LCLeaderboardResult> queryLeaderboardAroundInGroupResults(@Path("memberType") String str, @Path("statisticName") String str2, @Path("targetId") String str3, @QueryMap Map<String, Object> map, @Body Map<String, Object> map2);

    @POST("/1.1/leaderboard/leaderboards/{memberType}/{statisticName}/group/ranks")
    Observable<LCLeaderboardResult> queryLeaderboardGroupResults(@Path("memberType") String str, @Path("statisticName") String str2, @QueryMap Map<String, Object> map, @Body Map<String, Object> map2);

    @GET("/1.1/classes/{className}")
    Observable<LCQueryResult> queryObjects(@Header(HEADER_KEY_LC_SESSIONTOKEN) String str, @Path(LCObject.KEY_CLASSNAME) String str2, @QueryMap Map<String, String> map);

    @GET("/1.1/{endPoint}")
    Observable<LCQueryResult> queryObjectsByCustomEndPoint(@Header(HEADER_KEY_LC_SESSIONTOKEN) String str, @Path(encoded = true, value = "endPoint") String str2, @QueryMap Map<String, String> map);

    @GET("/1.1/users")
    Observable<LCQueryResult> queryUsers(@Header(HEADER_KEY_LC_SESSIONTOKEN) String str, @QueryMap Map<String, String> map);

    @PUT("/1.1/users/{objectId}/refreshSessionToken")
    Observable<LCUser> refreshSessionToken(@Header(HEADER_KEY_LC_SESSIONTOKEN) String str, @Path(LCObject.KEY_OBJECT_ID) String str2);

    @GET("/1.1/requestCaptcha")
    Observable<LCCaptchaDigest> requestCaptcha(@QueryMap Map<String, String> map);

    @POST("/1.1/requestEmailVerify")
    Observable<LCNull> requestEmailVerify(@Body Map<String, String> map);

    @POST("/1.1/requestLoginSmsCode")
    Observable<LCNull> requestLoginSmsCode(@Body Map<String, String> map);

    @POST("/1.1/requestMobilePhoneVerify")
    Observable<LCNull> requestMobilePhoneVerify(@Body Map<String, String> map);

    @POST("/1.1/requestPasswordReset")
    Observable<LCNull> requestResetPassword(@Body Map<String, String> map);

    @POST("/1.1/requestPasswordResetBySmsCode")
    Observable<LCNull> requestResetPasswordBySmsCode(@Body Map<String, String> map);

    @POST("/1.1/requestSmsCode")
    Observable<LCNull> requestSMSCode(@Body Map<String, Object> map);

    @POST("/1.1/requestChangePhoneNumber")
    Observable<LCNull> requestSMSCodeForUpdatingPhoneNumber(@Header(HEADER_KEY_LC_SESSIONTOKEN) String str, @Body Map<String, Object> map);

    @POST("/1.1/subscribe/statuses/resetUnreadCount")
    Observable<LCNull> resetInboxUnreadCount(@Header(HEADER_KEY_LC_SESSIONTOKEN) String str);

    @PUT("/1.1/leaderboard/leaderboards/{statisticName}/incrementVersion")
    Observable<LCObject> resetLeaderboard(@Path("statisticName") String str);

    @PUT("/1.1/resetPasswordBySmsCode/{smsCode}")
    Observable<LCNull> resetPasswordBySmsCode(@Path("smsCode") String str, @Body Map<String, String> map);

    @GET("/storage/1.1/users/tap-support/identity")
    Observable<JSONObject> retrieveShortToken(@Header(HEADER_KEY_LC_SESSIONTOKEN) String str);

    @POST("/1.1/{endpointClass}")
    Observable<LCObject> saveWholeObject(@Header(HEADER_KEY_LC_SESSIONTOKEN) String str, @Path("endpointClass") String str2, @Body JSONObject jSONObject, @Query("fetchWhenSave") boolean z, @Query("where") JSONObject jSONObject2);

    @PUT("/1.1/{endpointClass}/{objectId}")
    Observable<LCObject> saveWholeObject(@Header(HEADER_KEY_LC_SESSIONTOKEN) String str, @Path("endpointClass") String str2, @Path(LCObject.KEY_OBJECT_ID) String str3, @Body JSONObject jSONObject, @Query("fetchWhenSave") boolean z, @Query("where") JSONObject jSONObject2);

    @GET("/1.1/search/select")
    Observable<LCSearchResponse> search(@Header(HEADER_KEY_LC_SESSIONTOKEN) String str, @QueryMap Map<String, String> map);

    @POST("/1.1/users")
    Observable<LCUser> signup(@Body JSONObject jSONObject);

    @POST("/1.1/users")
    Observable<LCUser> signup(@Body JSONObject jSONObject, @Query("failOnNotExist") boolean z);

    @POST("/1.1/usersByMobilePhone")
    Observable<LCUser> signupByMobilePhone(@Body JSONObject jSONObject);

    @GET("/1.1/users/strictlyQuery")
    Observable<LCQueryResult> strictlyQueryUsers(@Header(HEADER_KEY_LC_SESSIONTOKEN) String str, @QueryMap Map<String, String> map);

    @DELETE("/1.1/users/self/friendBlocklist/{objectId}")
    Observable<JSONObject> unblockFriendByObjectId(@Header(HEADER_KEY_LC_SESSIONTOKEN) String str, @Path(LCObject.KEY_OBJECT_ID) String str2);

    @DELETE("/1.1/users/{followee}/friendship/{follower}")
    Observable<JSONObject> unfollowUser(@Header(HEADER_KEY_LC_SESSIONTOKEN) String str, @Path("followee") String str2, @Path("follower") String str3);

    @POST("/1.1/leaderboard/users/self/statistics")
    Observable<LCStatisticResult> updateAuthenticatedUserStatistics(@Header(HEADER_KEY_LC_SESSIONTOKEN) String str, @Body List<Map<String, Object>> list, @Query("overwrite") int i);

    @POST("/1.1/leaderboard/entities/{entityId}/statistics")
    Observable<LCStatisticResult> updateEntityStatistics(@Path("entityId") String str, @Body List<Map<String, Object>> list, @Query("overwrite") int i);

    @PUT("/1.1/users/{followee}/friendship/{friendId}")
    Observable<LCFriendship> updateFriendship(@Header(HEADER_KEY_LC_SESSIONTOKEN) String str, @Path("followee") String str2, @Path("friendId") String str3, @Body Map<String, Object> map);

    @PUT("/1.1/leaderboard/leaderboards/{statisticName}")
    Observable<LCObject> updateLeaderboard(@Path("statisticName") String str, @Body Map<String, Object> map);

    @PUT("/1.1/classes/{className}/{objectId}")
    Observable<LCObject> updateObject(@Header(HEADER_KEY_LC_SESSIONTOKEN) String str, @Path(LCObject.KEY_CLASSNAME) String str2, @Path(LCObject.KEY_OBJECT_ID) String str3, @Body JSONObject jSONObject, @Query("fetchWhenSave") boolean z, @Query("where") JSONObject jSONObject2);

    @POST("/1.1/leaderboard/objects/{objectId}/statistics")
    Observable<LCStatisticResult> updateObjectStatistics(@Path(LCObject.KEY_OBJECT_ID) String str, @Body List<Map<String, Object>> list, @Query("overwrite") int i);

    @PUT("/1.1/users/{objectId}/updatePassword")
    Observable<LCUser> updatePassword(@Header(HEADER_KEY_LC_SESSIONTOKEN) String str, @Path(LCObject.KEY_OBJECT_ID) String str2, @Body JSONObject jSONObject);

    @POST("/1.1/leaderboard/users/{userId}/statistics")
    Observable<LCStatisticResult> updateUserStatistics(@Path("userId") String str, @Body List<Map<String, Object>> list, @Query("overwrite") int i);

    @POST("/1.1/verifyCaptcha")
    Observable<LCCaptchaValidateResult> verifyCaptcha(@Body Map<String, String> map);

    @POST("/1.1/verifyMobilePhone/{verifyCode}")
    Observable<LCNull> verifyMobilePhone(@Path("verifyCode") String str);

    @POST("/1.1/verifySmsCode/{code}")
    Observable<LCNull> verifySMSCode(@Path("code") String str, @Body Map<String, Object> map);

    @POST("/1.1/changePhoneNumber")
    Observable<LCNull> verifySMSCodeForUpdatingPhoneNumber(@Header(HEADER_KEY_LC_SESSIONTOKEN) String str, @Body Map<String, Object> map);
}
