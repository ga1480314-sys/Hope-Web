package cn.leancloud;

import cn.leancloud.annotation.LCClassName;
import cn.leancloud.cache.PersistenceUtil;
import cn.leancloud.callback.FollowersAndFolloweesCallback;
import cn.leancloud.callback.LCCallback;
import cn.leancloud.core.AppConfiguration;
import cn.leancloud.core.PaasClient;
import cn.leancloud.gson.ObjectDeserializer;
import cn.leancloud.json.JSON;
import cn.leancloud.json.JSONObject;
import cn.leancloud.ops.Utils;
import cn.leancloud.query.QueryConditions;
import cn.leancloud.sms.LCSMS;
import cn.leancloud.sms.LCSMSOption;
import cn.leancloud.types.LCNull;
import cn.leancloud.utils.ErrorUtils;
import cn.leancloud.utils.LCUtils;
import cn.leancloud.utils.StringUtil;
import io.reactivex.Observable;
import io.reactivex.Observer;
import io.reactivex.disposables.Disposable;
import io.reactivex.functions.Function;
import java.io.File;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedList;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
@LCClassName("_User")
public class LCUser extends LCObject {
    public static final String ATTR_EMAIL = "email";
    public static final String ATTR_MOBILEPHONE = "mobilePhoneNumber";
    private static final String ATTR_MOBILEPHONE_VERIFIED = "mobilePhoneVerified";
    private static final String ATTR_PASSWORD = "password";
    public static final String ATTR_SESSION_TOKEN = "sessionToken";
    private static final String ATTR_SMSCODE = "smsCode";
    public static final String ATTR_USERNAME = "username";
    private static final String AUTHDATA_ATTR_MAIN_ACCOUNT = "main_account";
    private static final String AUTHDATA_ATTR_UNIONID = "unionid";
    private static final String AUTHDATA_ATTR_UNIONID_PLATFORM = "platform";
    private static final String AUTHDATA_PLATFORM_ANONYMOUS = "anonymous";
    private static final String AUTHDATA_TAG = "authData";
    public static final String CLASS_NAME = "_User";
    public static final String FOLLOWEE_TAG = "followee";
    public static final String FOLLOWER_TAG = "follower";
    private static final String ILLEGALARGUMENT_MSG_FORMAT = "illegal parameter. %s must not null/empty.";
    private static final String PARAM_ATTR_FRIENDSHIP = "friendship";
    private static transient boolean enableAutomatic = false;
    private static Class<? extends LCUser> subClazz;

    public enum SNS_PLATFORM {
        FACEBOOK("facebook"),
        TWITTER("twitter"),
        QQ("qq"),
        WEIBO("weibo"),
        WECHAT("weixin");

        private String name;

        SNS_PLATFORM(String str) {
            this.name = str;
        }

        public String getName() {
            return this.name;
        }
    }

    public LCUser() {
        super("_User");
    }

    public static LCUser currentUser() {
        return getCurrentUser();
    }

    public String getEmail() {
        return (String) get("email");
    }

    public void setEmail(String str) {
        put("email", str);
    }

    public String getUsername() {
        return (String) get(ATTR_USERNAME);
    }

    public void setUsername(String str) {
        put(ATTR_USERNAME, str);
    }

    public String getPassword() {
        return (String) get("password");
    }

    public void setPassword(String str) {
        put("password", str);
    }

    public String getMobilePhoneNumber() {
        return (String) get(ATTR_MOBILEPHONE);
    }

    public void setMobilePhoneNumber(String str) {
        put(ATTR_MOBILEPHONE, str);
    }

    public boolean isMobilePhoneVerified() {
        return getBoolean(ATTR_MOBILEPHONE_VERIFIED);
    }

    public String getSessionToken() {
        return (String) get(ATTR_SESSION_TOKEN);
    }

    public void internalChangeSessionToken(String str) {
        getServerData().put(ATTR_SESSION_TOKEN, str);
    }

    public boolean isAuthenticated() {
        return !StringUtil.isEmpty(getSessionToken());
    }

    private void updateCurrentUserCache() {
        String sessionToken = getSessionToken();
        LCUser lCUserCurrentUser = currentUser();
        if (lCUserCurrentUser == null || StringUtil.isEmpty(lCUserCurrentUser.getObjectId()) || !lCUserCurrentUser.getObjectId().equals(getObjectId()) || StringUtil.isEmpty(sessionToken)) {
            return;
        }
        changeCurrentUser(this, true);
    }

    @Override // cn.leancloud.LCObject
    protected void onSaveSuccess() {
        super.onSaveSuccess();
        updateCurrentUserCache();
    }

    @Override // cn.leancloud.LCObject
    protected void onSaveFailure() {
        super.onSaveFailure();
    }

    @Override // cn.leancloud.LCObject
    protected void onDataSynchronized() {
        super.onDataSynchronized();
        updateCurrentUserCache();
    }

    public boolean isAnonymous() {
        JSONObject jSONObject = getJSONObject(AUTHDATA_TAG);
        return jSONObject != null && jSONObject.size() == 1 && jSONObject.containsKey(AUTHDATA_PLATFORM_ANONYMOUS);
    }

    public void signUp() {
        signUpInBackground().blockingSubscribe();
    }

    public Observable<LCUser> signUpInBackground() {
        JSONObject jSONObjectGenerateChangedParam = generateChangedParam();
        logger.d("signup param: " + jSONObjectGenerateChangedParam.toJSONString());
        return PaasClient.getStorageClient().signUp(jSONObjectGenerateChangedParam).map(new Function<LCUser, LCUser>() { // from class: cn.leancloud.LCUser.1
            @Override // io.reactivex.functions.Function
            public LCUser apply(LCUser lCUser) throws Exception {
                LCUser.this.mergeRawData(lCUser, true);
                LCUser.this.onSaveSuccess();
                return LCUser.this;
            }
        });
    }

    public static LCUser signUpOrLoginByMobilePhone(String str, String str2) {
        return signUpOrLoginByMobilePhone(str, str2, internalUserClazz());
    }

    public static <T extends LCUser> T signUpOrLoginByMobilePhone(String str, String str2, Class<T> cls) {
        return (T) signUpOrLoginByMobilePhoneInBackground(str, str2, cls).blockingSingle();
    }

    public static Observable<? extends LCUser> signUpOrLoginByMobilePhoneInBackground(String str, String str2) {
        return signUpOrLoginByMobilePhoneInBackground(str, str2, internalUserClazz());
    }

    public static <T extends LCUser> Observable<T> signUpOrLoginByMobilePhoneInBackground(String str, String str2, Class<T> cls) {
        if (StringUtil.isEmpty(str)) {
            return Observable.error(new IllegalArgumentException(String.format(ILLEGALARGUMENT_MSG_FORMAT, ATTR_MOBILEPHONE)));
        }
        if (StringUtil.isEmpty(str2)) {
            return Observable.error(new IllegalArgumentException(String.format(ILLEGALARGUMENT_MSG_FORMAT, ATTR_SMSCODE)));
        }
        if (cls == null) {
            return Observable.error(new IllegalArgumentException(String.format(ILLEGALARGUMENT_MSG_FORMAT, "clazz")));
        }
        return PaasClient.getStorageClient().signUpOrLoginByMobilephone(JSONObject.Builder.create(createUserMap(null, null, null, str, str2)), cls);
    }

    public static Observable<? extends LCUser> logIn(String str, String str2) {
        return logIn(str, str2, internalUserClazz());
    }

    public static Observable<? extends LCUser> logInAnonymously() {
        String installationId = LCInstallation.getCurrentInstallation().getInstallationId();
        HashMap map = new HashMap();
        map.put("id", installationId);
        return loginWithAuthData(map, AUTHDATA_PLATFORM_ANONYMOUS);
    }

    public static <T extends LCUser> Observable<T> logIn(String str, String str2, Class<T> cls) {
        return PaasClient.getStorageClient().logIn(JSONObject.Builder.create(createUserMap(str, str2, null, null, null)), cls);
    }

    public static Observable<? extends LCUser> loginByMobilePhoneNumber(String str, String str2) {
        return loginByMobilePhoneNumber(str, str2, internalUserClazz());
    }

    public static Observable<? extends LCUser> loginByEmail(String str, String str2) {
        return PaasClient.getStorageClient().logIn(JSONObject.Builder.create(createUserMapAFAP(null, str2, str, null, null)), internalUserClazz());
    }

    public static <T extends LCUser> Observable<T> loginByMobilePhoneNumber(String str, String str2, Class<T> cls) {
        return PaasClient.getStorageClient().logIn(JSONObject.Builder.create(createUserMap(null, str2, null, str, null)), cls);
    }

    public static Observable<? extends LCUser> loginBySMSCode(String str, String str2) {
        return loginBySMSCode(str, str2, internalUserClazz());
    }

    public static <T extends LCUser> Observable<T> loginBySMSCode(String str, String str2, Class<T> cls) {
        return PaasClient.getStorageClient().logIn(JSONObject.Builder.create(createUserMap(null, null, null, str, str2)), cls);
    }

    private static Map<String, Object> createUserMap(String str, String str2, String str3, String str4, String str5) {
        HashMap map = new HashMap();
        if (StringUtil.isEmpty(str) && StringUtil.isEmpty(str4)) {
            throw new IllegalArgumentException("Blank username and blank mobile phone number");
        }
        if (!StringUtil.isEmpty(str)) {
            map.put(ATTR_USERNAME, str);
        }
        if (!StringUtil.isEmpty(str2)) {
            map.put("password", str2);
        }
        if (!StringUtil.isEmpty(str3)) {
            map.put("email", str3);
        }
        if (!StringUtil.isEmpty(str4)) {
            map.put(ATTR_MOBILEPHONE, str4);
        }
        if (!StringUtil.isEmpty(str5)) {
            map.put(ATTR_SMSCODE, str5);
        }
        return map;
    }

    private static HashMap<String, Object> createUserMapAFAP(String str, String str2, String str3, String str4, String str5) {
        HashMap<String, Object> map = new HashMap<>();
        if (!StringUtil.isEmpty(str)) {
            map.put(ATTR_USERNAME, str);
        }
        if (!StringUtil.isEmpty(str2)) {
            map.put("password", str2);
        }
        if (!StringUtil.isEmpty(str3)) {
            map.put("email", str3);
        }
        if (!StringUtil.isEmpty(str4)) {
            map.put(ATTR_MOBILEPHONE, str4);
        }
        if (!StringUtil.isEmpty(str5)) {
            map.put(ATTR_SMSCODE, str5);
        }
        return map;
    }

    public static Observable<? extends LCUser> loginWithAuthData(Map<String, Object> map, String str) {
        return loginWithAuthData(internalUserClazz(), map, str);
    }

    public static Observable<? extends LCUser> loginWithAuthData(Map<String, Object> map, String str, String str2, String str3, boolean z) {
        return loginWithAuthData(internalUserClazz(), map, str, str2, str3, z);
    }

    public static <T extends LCUser> Observable<T> loginWithAuthData(final Class<T> cls, Map<String, Object> map, String str) {
        if (cls == null) {
            return Observable.error(new IllegalArgumentException(String.format(ILLEGALARGUMENT_MSG_FORMAT, "clazz")));
        }
        if (map == null || map.isEmpty()) {
            return Observable.error(new IllegalArgumentException(String.format(ILLEGALARGUMENT_MSG_FORMAT, AUTHDATA_TAG)));
        }
        if (StringUtil.isEmpty(str)) {
            return Observable.error(new IllegalArgumentException(String.format(ILLEGALARGUMENT_MSG_FORMAT, AUTHDATA_ATTR_UNIONID_PLATFORM)));
        }
        HashMap map2 = new HashMap();
        HashMap map3 = new HashMap();
        map3.put(str, map);
        map2.put(AUTHDATA_TAG, map3);
        return (Observable<T>) PaasClient.getStorageClient().signUp(JSONObject.Builder.create(map2)).map(new Function<LCUser, T>() { // from class: cn.leancloud.LCUser.2
            /* JADX WARN: Incorrect return type in method signature: (Lcn/leancloud/LCUser;)TT; */
            @Override // io.reactivex.functions.Function
            public LCUser apply(LCUser lCUser) throws Exception {
                LCUser lCUser2 = (LCUser) Transformer.transform(lCUser, cls);
                LCUser.changeCurrentUser(lCUser2, true);
                return lCUser2;
            }
        });
    }

    public static <T extends LCUser> Observable<T> loginWithAuthData(Class<T> cls, Map<String, Object> map, String str, String str2, String str3, boolean z) {
        if (StringUtil.isEmpty(str2)) {
            return Observable.error(new IllegalArgumentException(String.format(ILLEGALARGUMENT_MSG_FORMAT, "unionId")));
        }
        if (StringUtil.isEmpty(str3)) {
            return Observable.error(new IllegalArgumentException(String.format(ILLEGALARGUMENT_MSG_FORMAT, "unionIdPlatform")));
        }
        if (map == null || map.isEmpty()) {
            return Observable.error(new IllegalArgumentException(String.format(ILLEGALARGUMENT_MSG_FORMAT, AUTHDATA_TAG)));
        }
        map.put(AUTHDATA_ATTR_UNIONID, str2);
        map.put(AUTHDATA_ATTR_UNIONID_PLATFORM, str3);
        if (z) {
            map.put(AUTHDATA_ATTR_MAIN_ACCOUNT, Boolean.valueOf(z));
        }
        return loginWithAuthData(cls, map, str);
    }

    public Observable<LCUser> loginWithAuthData(Map<String, Object> map, String str, boolean z) {
        if (map == null || map.isEmpty()) {
            return Observable.error(new IllegalArgumentException(String.format(ILLEGALARGUMENT_MSG_FORMAT, AUTHDATA_TAG)));
        }
        if (StringUtil.isEmpty(str)) {
            return Observable.error(new IllegalArgumentException(String.format(ILLEGALARGUMENT_MSG_FORMAT, AUTHDATA_ATTR_UNIONID_PLATFORM)));
        }
        HashMap<String, Object> mapCreateUserMapAFAP = createUserMapAFAP(getUsername(), null, getEmail(), getMobilePhoneNumber(), null);
        HashMap map2 = new HashMap();
        map2.put(str, map);
        mapCreateUserMapAFAP.put(AUTHDATA_TAG, map2);
        return PaasClient.getStorageClient().signUpWithFlag(JSONObject.Builder.create(mapCreateUserMapAFAP), z).map(new Function<LCUser, LCUser>() { // from class: cn.leancloud.LCUser.3
            @Override // io.reactivex.functions.Function
            public LCUser apply(LCUser lCUser) throws Exception {
                LCUser.this.resetByRawData(lCUser);
                LCUser.changeCurrentUser(LCUser.this, true);
                return LCUser.this;
            }
        });
    }

    public Observable<LCUser> loginWithAuthData(Map<String, Object> map, String str, String str2, String str3, boolean z, boolean z2) {
        if (map == null || map.isEmpty()) {
            return Observable.error(new IllegalArgumentException(String.format(ILLEGALARGUMENT_MSG_FORMAT, AUTHDATA_TAG)));
        }
        if (StringUtil.isEmpty(str2)) {
            return Observable.error(new IllegalArgumentException(String.format(ILLEGALARGUMENT_MSG_FORMAT, "unionId")));
        }
        if (StringUtil.isEmpty(str3)) {
            return Observable.error(new IllegalArgumentException(String.format(ILLEGALARGUMENT_MSG_FORMAT, "unionIdPlatform")));
        }
        map.put(AUTHDATA_ATTR_UNIONID, str2);
        map.put(AUTHDATA_ATTR_UNIONID_PLATFORM, str3);
        if (z) {
            map.put(AUTHDATA_ATTR_MAIN_ACCOUNT, Boolean.valueOf(z));
        }
        return loginWithAuthData(map, str, z2);
    }

    public Observable<LCUser> associateWithAuthData(Map<String, Object> map, String str) {
        if (map == null || map.isEmpty()) {
            return Observable.error(new IllegalArgumentException(String.format(ILLEGALARGUMENT_MSG_FORMAT, AUTHDATA_TAG)));
        }
        if (StringUtil.isEmpty(str)) {
            return Observable.error(new IllegalArgumentException(String.format(ILLEGALARGUMENT_MSG_FORMAT, AUTHDATA_ATTR_UNIONID_PLATFORM)));
        }
        HashMap map2 = new HashMap();
        Object obj = get(AUTHDATA_TAG);
        if (obj instanceof Map) {
            map2.putAll((Map) obj);
        }
        map2.put(str, map);
        put(AUTHDATA_TAG, map2);
        return saveInBackground(new LCSaveOption().setFetchWhenSave(true));
    }

    public Observable<LCUser> associateWithAuthData(Map<String, Object> map, String str, String str2, String str3, boolean z) {
        if (map == null || map.isEmpty()) {
            return Observable.error(new IllegalArgumentException(String.format(ILLEGALARGUMENT_MSG_FORMAT, AUTHDATA_TAG)));
        }
        if (StringUtil.isEmpty(str2)) {
            return Observable.error(new IllegalArgumentException(String.format(ILLEGALARGUMENT_MSG_FORMAT, "unionId")));
        }
        if (StringUtil.isEmpty(str3)) {
            return Observable.error(new IllegalArgumentException(String.format(ILLEGALARGUMENT_MSG_FORMAT, "unionIdPlatform")));
        }
        map.put(AUTHDATA_ATTR_UNIONID, str2);
        map.put(AUTHDATA_ATTR_UNIONID_PLATFORM, str3);
        if (z) {
            map.put(AUTHDATA_ATTR_MAIN_ACCOUNT, true);
        }
        return associateWithAuthData(map, str);
    }

    public Observable<LCUser> dissociateWithAuthData(final String str) {
        if (StringUtil.isEmpty(str)) {
            return Observable.error(new IllegalArgumentException(String.format(ILLEGALARGUMENT_MSG_FORMAT, AUTHDATA_ATTR_UNIONID_PLATFORM)));
        }
        if (StringUtil.isEmpty(getObjectId()) || !isAuthenticated()) {
            return Observable.error(new LCException(LCException.SESSION_MISSING, "the user object missing a valid session"));
        }
        remove("authData." + str);
        return saveInBackground().map(new Function<LCObject, LCUser>() { // from class: cn.leancloud.LCUser.4
            @Override // io.reactivex.functions.Function
            public LCUser apply(LCObject lCObject) throws Exception {
                Map map = (Map) LCUser.this.get(LCUser.AUTHDATA_TAG);
                if (map != null) {
                    map.remove(str);
                }
                return LCUser.this;
            }
        });
    }

    public Observable<Boolean> checkAuthenticatedInBackground() {
        String sessionToken = getSessionToken();
        if (StringUtil.isEmpty(sessionToken)) {
            logger.d("sessionToken is not existed.");
            return Observable.just(false);
        }
        return PaasClient.getStorageClient().checkAuthenticated(sessionToken);
    }

    public Observable<Boolean> refreshSessionTokenInBackground() {
        return PaasClient.getStorageClient().refreshSessionToken(this);
    }

    public static Observable<JSONObject> retrieveShortTokenInBackground(String str) {
        return PaasClient.getStorageClient().retrieveShortToken(str);
    }

    public static LCUser becomeWithSessionToken(String str) {
        return becomeWithSessionToken(str, false);
    }

    public static LCUser becomeWithSessionToken(String str, boolean z) {
        return becomeWithSessionTokenInBackground(str, z).blockingFirst();
    }

    public static Observable<? extends LCUser> becomeWithSessionTokenInBackground(String str) {
        return becomeWithSessionTokenInBackground(str, false);
    }

    public static Observable<? extends LCUser> becomeWithSessionTokenInBackground(String str, boolean z) {
        return becomeWithSessionTokenInBackground(str, z, internalUserClazz());
    }

    public static <T extends LCUser> T becomeWithSessionToken(String str, Class<T> cls) {
        return (T) becomeWithSessionToken(str, false, cls);
    }

    public static <T extends LCUser> T becomeWithSessionToken(String str, boolean z, Class<T> cls) {
        return (T) becomeWithSessionTokenInBackground(str, z, cls).blockingFirst();
    }

    public static <T extends LCUser> Observable<T> becomeWithSessionTokenInBackground(String str, Class<T> cls) {
        return becomeWithSessionTokenInBackground(str, false, cls);
    }

    public static <T extends LCUser> Observable<T> becomeWithSessionTokenInBackground(String str, final boolean z, Class<T> cls) {
        return (Observable<T>) PaasClient.getStorageClient().createUserBySession(str, cls).map(new Function<T, T>() { // from class: cn.leancloud.LCUser.5
            /* JADX WARN: Incorrect return type in method signature: (TT;)TT; */
            @Override // io.reactivex.functions.Function
            public LCUser apply(LCUser lCUser) throws Exception {
                if (z) {
                    LCUser.changeCurrentUser(lCUser, true);
                }
                return lCUser;
            }
        });
    }

    public static LCUser createWithSessionToken(String str, String str2) throws LCException {
        return createWithSessionToken(LCUser.class, str, str2);
    }

    public static <T extends LCUser> T createWithSessionToken(Class<T> cls, String str, String str2) throws LCException {
        T t = (T) LCObject.createWithoutData(cls, str);
        if (t != null) {
            t.internalChangeSessionToken(str2);
            changeCurrentUser(t, true);
        }
        return t;
    }

    public static void logOut() {
        changeCurrentUser(null, true);
    }

    public static <T extends LCUser> LCQuery<T> getUserQuery(Class<T> cls) {
        return new LCQuery<>("_User", cls);
    }

    public static LCQuery<LCUser> getQuery() {
        return getQuery(LCUser.class);
    }

    public static Observable<List<LCUser>> strictlyFind(QueryConditions queryConditions) {
        HashMap map = new HashMap();
        if (queryConditions != null) {
            map.putAll(queryConditions.assembleParameters());
        }
        return PaasClient.getStorageClient().strictlyQueryUsers(getCurrentUser(), map);
    }

    public Observable<List<LCRole>> getRolesInBackground() {
        LCQuery lCQuery = new LCQuery(LCRole.CLASS_NAME);
        lCQuery.whereEqualTo("users", this);
        return lCQuery.findInBackground();
    }

    public static void enableAutomaticUser() {
        enableAutomatic = true;
    }

    public static boolean isEnableAutomatic() {
        return enableAutomatic;
    }

    public static void disableAutomaticUser() {
        enableAutomatic = false;
    }

    private static File currentUserArchivePath() {
        return new File(AppConfiguration.getDocumentDir() + "/currentUser");
    }

    private static boolean userArchiveExist() {
        return currentUserArchivePath().exists();
    }

    public static synchronized void changeCurrentUser(LCUser lCUser, boolean z) {
        if (AppConfiguration.isIncognitoMode()) {
            return;
        }
        if (lCUser != null) {
            lCUser.removeOperationForKey("password");
        }
        File fileCurrentUserArchivePath = currentUserArchivePath();
        if (lCUser != null && z) {
            String jSONString = lCUser.toJSONString();
            logger.d(jSONString);
            PersistenceUtil.sharedInstance().saveContentToFile(jSONString, fileCurrentUserArchivePath);
        } else if (z) {
            PersistenceUtil.sharedInstance().removeLock(fileCurrentUserArchivePath.getAbsolutePath());
            if (!fileCurrentUserArchivePath.delete()) {
                logger.w("failed to delete currentUser cache file.");
            }
        }
        PaasClient.getStorageClient().setCurrentUser(lCUser);
    }

    public static LCUser getCurrentUser() {
        return getCurrentUser(internalUserClazz());
    }

    public static <T extends LCUser> T getCurrentUser(Class<T> cls) {
        T tNewInstance;
        Exception e;
        LCUser lCUser;
        Exception e2;
        if (AppConfiguration.isIncognitoMode()) {
            return null;
        }
        T t = (T) PaasClient.getStorageClient().getCurrentUser();
        if (t != null && cls.isAssignableFrom(t.getClass())) {
            return t;
        }
        if (userArchiveExist()) {
            File fileCurrentUserArchivePath = currentUserArchivePath();
            synchronized (LCUser.class) {
                String contentFromFile = PersistenceUtil.sharedInstance().readContentFromFile(fileCurrentUserArchivePath);
                if (!StringUtil.isEmpty(contentFromFile)) {
                    if (contentFromFile.indexOf("@type") >= 0 || contentFromFile.indexOf(ObjectDeserializer.KEY_VERSION) >= 0) {
                        try {
                            lCUser = (LCUser) LCObject.parseLCObject(contentFromFile);
                            try {
                                PaasClient.getStorageClient().setCurrentUser(lCUser);
                            } catch (Exception e3) {
                                e2 = e3;
                                logger.w("failed to deserialize AVUser instance.", e2);
                            }
                        } catch (Exception e4) {
                            lCUser = t;
                            e2 = e4;
                        }
                    } else {
                        try {
                            lCUser = (LCUser) Transformer.transform((LCObject) JSON.parseObject(contentFromFile, LCObject.class), cls);
                            changeCurrentUser(lCUser, true);
                        } catch (Exception e5) {
                            logger.w(e5);
                        }
                    }
                    t = (T) lCUser;
                }
            }
        }
        if (enableAutomatic && t == null) {
            try {
                tNewInstance = cls.newInstance();
                try {
                    changeCurrentUser(tNewInstance, true);
                } catch (Exception e6) {
                    e = e6;
                    logger.w(e);
                }
            } catch (Exception e7) {
                tNewInstance = t;
                e = e7;
            }
            t = tNewInstance;
        }
        return (T) Transformer.transform(t, cls);
    }

    public static Observable<LCNull> requestPasswordResetInBackground(String str) {
        return PaasClient.getStorageClient().requestResetPassword(str);
    }

    public static Observable<LCNull> requestPasswordResetBySmsCodeInBackground(String str) {
        return requestPasswordResetBySmsCodeInBackground(str, null);
    }

    public static Observable<LCNull> requestPasswordResetBySmsCodeInBackground(String str, String str2) {
        return PaasClient.getStorageClient().requestResetPasswordBySmsCode(str, str2);
    }

    public static Observable<LCNull> resetPasswordBySmsCodeInBackground(String str, String str2) {
        return PaasClient.getStorageClient().resetPasswordBySmsCode(str, str2);
    }

    public Observable<LCNull> updatePasswordInBackground(String str, String str2) {
        return PaasClient.getStorageClient().updatePassword(this, str, str2);
    }

    public static Observable<LCNull> requestEmailVerifyInBackground(String str) {
        return PaasClient.getStorageClient().requestEmailVerify(str);
    }

    public static Observable<LCNull> requestMobilePhoneVerifyInBackground(String str) {
        if (StringUtil.isEmpty(str) || !LCSMS.checkMobilePhoneNumber(str)) {
            return Observable.error(new IllegalArgumentException("mobile phone number is empty or invalid"));
        }
        return requestMobilePhoneVerifyInBackground(str, null);
    }

    public static Observable<LCNull> requestMobilePhoneVerifyInBackground(String str, String str2) {
        if (StringUtil.isEmpty(str) || !LCSMS.checkMobilePhoneNumber(str)) {
            return Observable.error(new IllegalArgumentException("mobile phone number is empty or invalid"));
        }
        return PaasClient.getStorageClient().requestMobilePhoneVerify(str, str2);
    }

    public static Observable<LCNull> requestLoginSmsCodeInBackground(String str) {
        if (StringUtil.isEmpty(str) || !LCSMS.checkMobilePhoneNumber(str)) {
            return Observable.error(new IllegalArgumentException("mobile phone number is empty or invalid"));
        }
        return requestLoginSmsCodeInBackground(str, null);
    }

    public static Observable<LCNull> requestLoginSmsCodeInBackground(String str, String str2) {
        if (StringUtil.isEmpty(str) || !LCSMS.checkMobilePhoneNumber(str)) {
            return Observable.error(new IllegalArgumentException("mobile phone number is empty or invalid"));
        }
        return PaasClient.getStorageClient().requestLoginSmsCode(str, str2);
    }

    public static Observable<LCNull> verifyMobilePhoneInBackground(String str) {
        return PaasClient.getStorageClient().verifyMobilePhone(str);
    }

    public static Observable<LCNull> requestSMSCodeForUpdatingPhoneNumberInBackground(String str, LCSMSOption lCSMSOption) {
        return requestSMSCodeForUpdatingPhoneNumberInBackground(null, str, lCSMSOption);
    }

    public static Observable<LCNull> requestSMSCodeForUpdatingPhoneNumberInBackground(LCUser lCUser, String str, LCSMSOption lCSMSOption) {
        if (StringUtil.isEmpty(str) || !LCSMS.checkMobilePhoneNumber(str)) {
            return Observable.error(new IllegalArgumentException("mobile phone number is empty or invalid"));
        }
        return PaasClient.getStorageClient().requestSMSCodeForUpdatingPhoneNumber(lCUser, str, lCSMSOption == null ? new HashMap<>() : lCSMSOption.getOptionMap());
    }

    public static Observable<LCNull> verifySMSCodeForUpdatingPhoneNumberInBackground(String str, String str2) {
        return verifySMSCodeForUpdatingPhoneNumberInBackground(null, str, str2);
    }

    public static Observable<LCNull> verifySMSCodeForUpdatingPhoneNumberInBackground(LCUser lCUser, String str, String str2) {
        if (StringUtil.isEmpty(str) || StringUtil.isEmpty(str2)) {
            return Observable.error(new IllegalArgumentException("code or mobilePhone is empty"));
        }
        return PaasClient.getStorageClient().verifySMSCodeForUpdatingPhoneNumber(lCUser, str, str2);
    }

    private boolean checkUserAuthentication(LCCallback lCCallback) {
        if (isAuthenticated() && !StringUtil.isEmpty(getObjectId())) {
            return true;
        }
        if (lCCallback == null) {
            return false;
        }
        lCCallback.internalDone(ErrorUtils.propagateException(LCException.SESSION_MISSING, "No valid session token, make sure signUp or login has been called."));
        return false;
    }

    public Observable<JSONObject> followInBackground(String str) {
        return followInBackground((LCUser) null, str);
    }

    public Observable<JSONObject> followInBackground(LCUser lCUser, String str) {
        return followInBackground(lCUser, str, new HashMap());
    }

    public Observable<JSONObject> followInBackground(String str, Map<String, Object> map) {
        return followInBackground(null, str, map);
    }

    public Observable<JSONObject> followInBackground(LCUser lCUser, String str, Map<String, Object> map) {
        if (!checkUserAuthentication(null)) {
            return Observable.error(ErrorUtils.propagateException(LCException.SESSION_MISSING, "No valid session token, make sure signUp or login has been called."));
        }
        return PaasClient.getStorageClient().followUser(lCUser, getObjectId(), str, map);
    }

    public Observable<JSONObject> unfollowInBackground(String str) {
        return unfollowInBackground(null, str);
    }

    public Observable<JSONObject> unfollowInBackground(LCUser lCUser, String str) {
        if (!checkUserAuthentication(null)) {
            return Observable.error(ErrorUtils.propagateException(LCException.SESSION_MISSING, "No valid session token, make sure signUp or login has been called."));
        }
        return PaasClient.getStorageClient().unfollowUser(lCUser, getObjectId(), str);
    }

    public LCQuery<LCObject> followerQuery() {
        return followerQuery(getObjectId(), LCObject.class);
    }

    public LCQuery<LCObject> followeeQuery() {
        return followeeQuery(getObjectId(), LCObject.class);
    }

    public static <T extends LCObject> LCQuery<T> followerQuery(String str, Class<T> cls) {
        if (StringUtil.isEmpty(str)) {
            throw new IllegalArgumentException("Blank user objectId");
        }
        LCQuery<T> lCQuery = new LCQuery<>("_Follower", cls);
        lCQuery.whereEqualTo("user", createWithoutData("_User", str));
        lCQuery.include("follower");
        return lCQuery;
    }

    public static <T extends LCObject> LCQuery<T> followeeQuery(String str, Class<T> cls) {
        if (StringUtil.isEmpty(str)) {
            throw new IllegalArgumentException("Blank user objectId");
        }
        LCQuery<T> lCQuery = new LCQuery<>(LCFriendship.CLASS_NAME, cls);
        lCQuery.whereEqualTo("user", createWithoutData("_User", str));
        lCQuery.include("followee");
        return lCQuery;
    }

    public LCQuery<LCFriendship> friendshipQuery(boolean z) {
        String objectId = getObjectId();
        if (StringUtil.isEmpty(objectId)) {
            logger.d("user object id is empty.");
            return null;
        }
        LCQuery<LCFriendship> lCQuery = new LCQuery<>(LCFriendship.CLASS_NAME);
        if (z) {
            lCQuery.whereEqualTo("followee", createWithoutData("_User", objectId));
            lCQuery.include("user");
        } else {
            lCQuery.whereEqualTo("user", createWithoutData("_User", objectId));
            lCQuery.include("followee");
            lCQuery.setEndPoint("users/self/friends");
        }
        lCQuery.whereEqualTo(LCFriendship.ATTR_FRIEND_STATUS, true);
        return lCQuery;
    }

    public Observable<List<LCFriendship>> queryFriendship() {
        return queryFriendship(0, 0, null);
    }

    public Observable<List<LCFriendship>> queryFriendship(int i, int i2, String str) {
        QueryConditions queryConditions = new QueryConditions();
        queryConditions.whereEqualTo(LCFriendship.ATTR_FRIEND_STATUS, true);
        if (i > 0) {
            queryConditions.setSkip(i);
        }
        if (i2 > 0) {
            queryConditions.setLimit(i2);
        }
        if (!StringUtil.isEmpty(str)) {
            queryConditions.setOrder(str);
        }
        queryConditions.include("followee");
        return PaasClient.getStorageClient().queryFriendship(this, queryConditions.assembleParameters());
    }

    public Observable<LCFriendshipRequest> applyFriendshipInBackground(LCUser lCUser, Map<String, Object> map) {
        return applyFriendshipInBackground(null, lCUser, map);
    }

    public Observable<LCFriendshipRequest> applyFriendshipInBackground(LCUser lCUser, LCUser lCUser2, Map<String, Object> map) {
        if (!checkUserAuthentication(null)) {
            logger.d("current user isn't authenticated.");
            return Observable.error(ErrorUtils.propagateException(LCException.SESSION_MISSING, "No valid session token, make sure signUp or login has been called."));
        }
        if (lCUser2 == null || StringUtil.isEmpty(lCUser2.getObjectId())) {
            return Observable.error(ErrorUtils.propagateException(LCException.INVALID_PARAMETER, "friend user is invalid."));
        }
        HashMap map2 = new HashMap();
        map2.put("user", Utils.getParsedObject(this));
        map2.put(LCFriendshipRequest.ATTR_FRIEND, Utils.getParsedObject(lCUser2));
        if (map != null && map.size() > 0) {
            map2.put(PARAM_ATTR_FRIENDSHIP, map);
        }
        return PaasClient.getStorageClient().applyFriendshipRequest(lCUser, JSONObject.Builder.create(map2));
    }

    public Observable<LCFriendship> updateFriendship(LCFriendship lCFriendship) {
        return updateFriendship(null, lCFriendship);
    }

    public Observable<LCFriendship> updateFriendship(LCUser lCUser, LCFriendship lCFriendship) {
        if (!checkUserAuthentication(null)) {
            logger.d("current user isn't authenticated.");
            return Observable.error(ErrorUtils.propagateException(LCException.SESSION_MISSING, "No valid session token, make sure signUp or login has been called."));
        }
        if (lCFriendship == null || StringUtil.isEmpty(lCFriendship.getObjectId())) {
            return Observable.error(ErrorUtils.propagateException(LCException.INVALID_PARAMETER, "friendship request(objectId) is invalid."));
        }
        if (lCFriendship.getFollowee() == null || StringUtil.isEmpty(lCFriendship.getFollowee().getObjectId())) {
            return Observable.error(ErrorUtils.propagateException(LCException.INVALID_PARAMETER, "friendship request(followee) is invalid."));
        }
        JSONObject jSONObjectGenerateChangedParam = lCFriendship.generateChangedParam();
        if (jSONObjectGenerateChangedParam == null || jSONObjectGenerateChangedParam.size() < 1) {
            logger.d("nothing is changed within friendship.");
            return Observable.just(lCFriendship);
        }
        HashMap map = new HashMap();
        map.put(PARAM_ATTR_FRIENDSHIP, jSONObjectGenerateChangedParam);
        return PaasClient.getStorageClient().updateFriendship(lCUser, getObjectId(), lCFriendship.getFollowee().getObjectId(), map);
    }

    public Observable<JSONObject> blockFriendInBackground(String str) {
        if (!checkUserAuthentication(null)) {
            return Observable.error(ErrorUtils.propagateException(LCException.SESSION_MISSING, "No valid session token, make sure signUp or login has been called."));
        }
        if (StringUtil.isEmpty(str)) {
            return Observable.error(ErrorUtils.propagateException(LCException.INVALID_PARAMETER, "objectId is invalid."));
        }
        return PaasClient.getStorageClient().blockFriend(this, str);
    }

    public Observable<JSONObject> unblockFriendInBackground(String str) {
        if (!checkUserAuthentication(null)) {
            return Observable.error(ErrorUtils.propagateException(LCException.SESSION_MISSING, "No valid session token, make sure signUp or login has been called."));
        }
        if (StringUtil.isEmpty(str)) {
            return Observable.error(ErrorUtils.propagateException(LCException.INVALID_PARAMETER, "objectId is invalid."));
        }
        return PaasClient.getStorageClient().unblockFriend(this, str);
    }

    public LCQuery<LCObject> friendshipBlockQuery() {
        return friendshipBlockQuery(LCObject.class);
    }

    public static <T extends LCObject> LCQuery<T> friendshipBlockQuery(Class<T> cls) {
        LCQuery<T> lCQuery = new LCQuery<>(LCBlockRelation.CLASS_NAME, cls);
        lCQuery.include(LCBlockRelation.ATTR_BLOCK_USER);
        return lCQuery;
    }

    public Observable<LCFriendshipRequest> acceptFriendshipRequest(LCFriendshipRequest lCFriendshipRequest, Map<String, Object> map) {
        return acceptFriendshipRequest(null, lCFriendshipRequest, map);
    }

    public Observable<LCFriendshipRequest> acceptFriendshipRequest(LCUser lCUser, LCFriendshipRequest lCFriendshipRequest, Map<String, Object> map) {
        if (!checkUserAuthentication(null)) {
            logger.d("current user isn't authenticated.");
            return Observable.error(ErrorUtils.propagateException(LCException.SESSION_MISSING, "No valid session token, make sure signUp or login has been called."));
        }
        if (lCFriendshipRequest == null || StringUtil.isEmpty(lCFriendshipRequest.getObjectId())) {
            return Observable.error(ErrorUtils.propagateException(LCException.INVALID_PARAMETER, "friendship request(objectId) is invalid."));
        }
        HashMap map2 = new HashMap();
        if (map != null && map.size() > 0) {
            map2.put(PARAM_ATTR_FRIENDSHIP, map);
        }
        return PaasClient.getStorageClient().acceptFriendshipRequest(lCUser, lCFriendshipRequest, JSONObject.Builder.create(map2));
    }

    public Observable<LCFriendshipRequest> declineFriendshipRequest(LCFriendshipRequest lCFriendshipRequest) {
        return declineFriendshipRequest(null, lCFriendshipRequest);
    }

    public Observable<LCFriendshipRequest> declineFriendshipRequest(LCUser lCUser, LCFriendshipRequest lCFriendshipRequest) {
        if (!checkUserAuthentication(null)) {
            logger.d("current user isn't authenticated.");
            return Observable.error(ErrorUtils.propagateException(LCException.SESSION_MISSING, "No valid session token, make sure signUp or login has been called."));
        }
        if (lCFriendshipRequest == null || StringUtil.isEmpty(lCFriendshipRequest.getObjectId())) {
            return Observable.error(ErrorUtils.propagateException(LCException.INVALID_PARAMETER, "friendship request(objectId) is invalid."));
        }
        return PaasClient.getStorageClient().declineFriendshipRequest(lCUser, lCFriendshipRequest);
    }

    public LCQuery<LCFriendshipRequest> friendshipRequestQuery(int i, boolean z, boolean z2) {
        if (!checkUserAuthentication(null)) {
            logger.d("current user isn't authenticated.");
            return null;
        }
        ArrayList arrayList = new ArrayList(1);
        if ((i & 1) == 1) {
            arrayList.add(LCFriendshipRequest.RequestStatus.Pending.name().toLowerCase());
        }
        if ((i & 2) == 2) {
            arrayList.add(LCFriendshipRequest.RequestStatus.Accepted.name().toLowerCase());
        }
        if ((i & 4) == 4) {
            arrayList.add(LCFriendshipRequest.RequestStatus.Declined.name().toLowerCase());
        }
        if (arrayList.size() < 1) {
            logger.d("status parameter is invalid.");
            return null;
        }
        LCQuery<LCFriendshipRequest> lCQuery = new LCQuery<>(LCFriendshipRequest.CLASS_NAME);
        lCQuery.whereContainedIn("status", arrayList);
        if (z2) {
            lCQuery.whereEqualTo(LCFriendshipRequest.ATTR_FRIEND, this);
            if (z) {
                lCQuery.include("user");
            }
        } else {
            lCQuery.whereEqualTo("user", this);
            if (z) {
                lCQuery.include(LCFriendshipRequest.ATTR_FRIEND);
            }
        }
        lCQuery.addDescendingOrder(LCObject.KEY_UPDATED_AT);
        return lCQuery;
    }

    private void processResultList(List<JSONObject> list, List<LCUser> list2, String str) {
        for (JSONObject jSONObject : list) {
            if (jSONObject != null) {
                list2.add((LCUser) Utils.parseObjectFromMap((Map) jSONObject.get(str)));
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Map<String, List<LCUser>> parseFollowerAndFollowee(JSONObject jSONObject) {
        HashMap map = new HashMap();
        if (jSONObject != null) {
            List<JSONObject> objectListFromMapList = LCUtils.getObjectListFromMapList((List) jSONObject.get("followers"));
            if (objectListFromMapList != null && objectListFromMapList.size() > 0) {
                LinkedList linkedList = new LinkedList();
                processResultList(objectListFromMapList, linkedList, "follower");
                map.put("follower", linkedList);
            }
            List<JSONObject> objectListFromMapList2 = LCUtils.getObjectListFromMapList((List) jSONObject.get("followees"));
            if (objectListFromMapList2 != null && objectListFromMapList2.size() > 0) {
                LinkedList linkedList2 = new LinkedList();
                processResultList(objectListFromMapList2, linkedList2, "followee");
                map.put("followee", linkedList2);
            }
        }
        return map;
    }

    public void getFollowersAndFolloweesInBackground(FollowersAndFolloweesCallback followersAndFolloweesCallback) {
        getFollowersAndFolloweesInBackground(null, followersAndFolloweesCallback);
    }

    public void getFollowersAndFolloweesInBackground(LCUser lCUser, final FollowersAndFolloweesCallback followersAndFolloweesCallback) {
        if (followersAndFolloweesCallback != null && checkUserAuthentication(followersAndFolloweesCallback)) {
            PaasClient.getStorageClient().getFollowersAndFollowees(lCUser, getObjectId()).subscribe(new Observer<JSONObject>() { // from class: cn.leancloud.LCUser.6
                @Override // io.reactivex.Observer
                public void onComplete() {
                }

                @Override // io.reactivex.Observer
                public void onSubscribe(Disposable disposable) {
                }

                @Override // io.reactivex.Observer
                public void onNext(JSONObject jSONObject) {
                    if (jSONObject != null) {
                        followersAndFolloweesCallback.done(LCUser.this.parseFollowerAndFollowee(jSONObject), null);
                    } else {
                        followersAndFolloweesCallback.done(null, null);
                    }
                }

                @Override // io.reactivex.Observer
                public void onError(Throwable th) {
                    followersAndFolloweesCallback.done(null, new LCException(th));
                }
            });
        }
    }

    public static void alwaysUseSubUserClass(Class<? extends LCUser> cls) {
        registerSubclass(cls);
        subClazz = cls;
    }

    private static Class internalUserClazz() {
        Class<? extends LCUser> cls = subClazz;
        return cls == null ? LCUser.class : cls;
    }

    public static <T extends LCUser> T cast(LCUser lCUser, Class<T> cls) {
        try {
            return (T) LCObject.cast(lCUser, cls);
        } catch (Exception unused) {
            return null;
        }
    }
}
