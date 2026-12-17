package textwarrior.common;

/* JADX INFO: loaded from: classes3.dex */
public class LanguageCpp extends Language {
    public static Language _theOne;

    public static Language getInstance() {
        if (_theOne == null) {
            _theOne = new LanguageCpp();
        }
        return _theOne;
    }
}
