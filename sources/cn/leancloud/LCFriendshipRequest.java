package cn.leancloud;

import cn.leancloud.annotation.LCClassName;
import cn.leancloud.utils.ErrorUtils;
import io.reactivex.Observable;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
@LCClassName(LCFriendshipRequest.CLASS_NAME)
public class LCFriendshipRequest extends LCObject {
    public static final String ATTR_FRIEND = "friend";
    public static final String ATTR_STATUS = "status";
    public static final String ATTR_USER = "user";
    public static final String CLASS_NAME = "_FriendshipRequest";
    public static final String INTERNAL_STATUS_ACCEPTED = "accepted";
    public static final String INTERNAL_STATUS_DECLINED = "declined";
    public static final int STATUS_ACCEPTED = 2;
    public static final int STATUS_ANY = 7;
    public static final int STATUS_DECLINED = 4;
    public static final int STATUS_PENDING = 1;

    enum RequestStatus {
        Pending,
        Accepted,
        Declined
    }

    public LCFriendshipRequest() {
        super(CLASS_NAME);
    }

    public LCFriendshipRequest(LCFriendshipRequest lCFriendshipRequest) {
        super(lCFriendshipRequest);
    }

    public void setFriend(LCUser lCUser) {
        put(ATTR_FRIEND, lCUser);
    }

    public LCUser getFriend() {
        return (LCUser) getLCObject(ATTR_FRIEND);
    }

    public LCUser getSourceUser() {
        return (LCUser) getLCObject("user");
    }

    public void setSourceUser(LCUser lCUser) {
        put("user", lCUser);
    }

    public Observable<? extends LCObject> accept(Map<String, Object> map) {
        LCUser lCUserCurrentUser = LCUser.currentUser();
        if (lCUserCurrentUser == null) {
            logger.d("current user is null.");
            return Observable.error(ErrorUtils.propagateException(LCException.SESSION_MISSING, "No valid session token, make sure signUp or login has been called."));
        }
        return lCUserCurrentUser.acceptFriendshipRequest(this, map);
    }

    public Observable<? extends LCObject> decline() {
        LCUser lCUserCurrentUser = LCUser.currentUser();
        if (lCUserCurrentUser == null) {
            logger.d("current user is null.");
            return Observable.error(ErrorUtils.propagateException(LCException.SESSION_MISSING, "No valid session token, make sure signUp or login has been called."));
        }
        return lCUserCurrentUser.declineFriendshipRequest(this);
    }

    @Override // cn.leancloud.LCObject
    public Observable<? extends LCObject> saveInBackground(LCSaveOption lCSaveOption) {
        return Observable.error(ErrorUtils.propagateException(119, "save operation isn't allowed in AVFriendshipRequest class."));
    }
}
