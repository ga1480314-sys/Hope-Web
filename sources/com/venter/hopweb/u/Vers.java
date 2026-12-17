package com.venter.hopweb.u;

import android.content.Context;
import android.os.Environment;
import com.venter.hopweb.R;
import com.venter.hopweb.u.server.database.DatabaseServerHelper;
import com.venter.hopweb.u.server.php.PHPServerHelper;
import com.venter.hopweb.w.ProgressDialog;
import java.io.File;
import java.util.Map;
import org.apache.tools.ant.taskdefs.Manifest;

/* JADX INFO: loaded from: classes2.dex */
public class Vers {
    public static DatabaseServerHelper databaseServerHelper;
    public static boolean hasUpdateAtBootChecking;
    public static Vers i;
    public static boolean isArm;
    public static boolean isArm64;
    public static boolean isForPlay;
    public static boolean isGlobal;
    public static PHPServerHelper phpServerHelper;
    public Object[][] OaAdd;
    public Object[][] OaAddJS;
    public Object[][] OaAddPub;
    public String[] cssNames;
    public String galaxyStoreUrl;
    public String ideaSkyGlobalUrl;
    public String ideaSkyUrl;
    public boolean isPlayingExplorerAnim;
    public float largeSize;
    public String linkGitHubUrl;
    public float mediumSize;
    public String playUrl;
    public ProgressDialog progressDialog;
    public String serverUrl;
    public float smallSize;
    public String supportWebsiteUrl;
    public String venterWebsiteUrl;
    public static FileType[] fileTypesIndexedArray = {FileType.FOLDER, FileType.TEXT, FileType.HTML, FileType.CSS, FileType.JS, FileType.PHP, FileType.PHP_WEB, FileType.XML, FileType.JSON};
    public static Map<String, Object> restoreMap = null;
    public static boolean isPreviewWithPCMode = false;
    public static Map<Integer, Integer> ideaSkyDownloadMap = null;
    public static int[] ideaSkyDownloadSortArray = null;
    public String[] imgType = {".png", ".jpg", ".jpeg", ".ico", ".bmp"};
    public String[] webImgType = {".svg", ".gif", ".webp"};

    public enum FileType {
        FOLDER,
        TEXT,
        HTML,
        CSS,
        JS,
        PHP,
        PHP_WEB,
        XML,
        JSON
    }

    public Vers() {
        Object[] objArr = {Integer.valueOf(R.string.add_ID), null, 0, null, "id=\"$\""};
        Object[] objArr2 = {Integer.valueOf(R.string.add_class), "Class", 0, null, "class=\"$\""};
        Object[] objArr3 = {Integer.valueOf(R.string.style), "Style", 3, null, "style=\"$\""};
        Object[] objArr4 = {Integer.valueOf(R.string.add_dir), "Dir", 4, "ltr|rtl|auto", "dir=\"$\""};
        Object[] objArr5 = {Integer.valueOf(R.string.add_draggable), "Draggable", 4, "true|false|auto", "draggable=\"$\""};
        Object[] objArr6 = {Integer.valueOf(R.string.add_dropzone), "Dropzone", 4, "copy|move|link", "dropzone=\"$\""};
        Object[] objArr7 = {Integer.valueOf(R.string.add_accesskey), "Accesskey", 0, Integer.valueOf(R.string.key_code), "accesskey=\"$\""};
        Object[] objArr8 = {Integer.valueOf(R.string.add_contenteditable), "Contenteditable", 4, "true|false", "contenteditable=\"$\""};
        Integer numValueOf = Integer.valueOf(R.string.lang_code);
        this.OaAddPub = new Object[][]{objArr, objArr2, objArr3, objArr4, objArr5, objArr6, objArr7, objArr8, new Object[]{Integer.valueOf(R.string.add_lang), "Language", 0, numValueOf, "lang=\"$\""}, new Object[]{Integer.valueOf(R.string.add_title), "Title", 0, null, "title=\"$\""}};
        Object[] objArr9 = {Integer.valueOf(R.string.add_em_div), "<div>", null, "<div $></div>"};
        Object[] objArr10 = {Integer.valueOf(R.string.add_down), "Download", 0, null, "download=\"$\""};
        Object[] objArr11 = {Integer.valueOf(R.string.add_href), "Href", 0, null, "href=\"$\""};
        Object[] objArr12 = {Integer.valueOf(R.string.add_target), "Target", 4, "_blank|_self|_parent|_top|new", "target=\"$\""};
        Integer numValueOf2 = Integer.valueOf(R.string.add_mime);
        this.OaAdd = new Object[][]{objArr9, new Object[]{Integer.valueOf(R.string.add_em_a), "<a>", new Object[][]{objArr10, objArr11, objArr12, new Object[]{Integer.valueOf(R.string.add_a_type), "Type", 0, numValueOf2, "type=\"$\""}, new Object[]{Integer.valueOf(R.string.add_a_rel), "Rel", 4, "alternate|stylesheet|start|next|prev|contents|index|glossary|copyright|chapter|section|subsection|appendix|help|bookmark|nofollow|licence|tag|friend", "rel=\"$\""}}, "<a $></a>"}, new Object[]{Integer.valueOf(R.string.add_em_img), "<img>", new Object[][]{new Object[]{Integer.valueOf(R.string.add_img_alt), "Alt", 0, null, "alt=\"$\""}, new Object[]{Integer.valueOf(R.string.add_img_src), "Src", 0, null, "src=\"$\""}, new Object[]{Integer.valueOf(R.string.width), "Width", 2, null, "width=\"$\""}, new Object[]{Integer.valueOf(R.string.height), "Height", 2, null, "height=\"$\""}}, "<img $/>"}, new Object[]{Integer.valueOf(R.string.add_em_style_text), "<h1>-<h6>,<del>,<em>...", new Object[][]{new Object[]{Integer.valueOf(R.string.add_text_style), "Format", 5, "abbr|b|bdi|bdo|blockquote|cite|code|del|dfn|em|h1|h2|h3|h4|h5|h6|i|ins|kbd|mark|meter|nobr|pre|progress|q|rp|rt|ruby|s|samp|small|strike|strong|sub|sup|time|u|var|wbr", "$"}}, "<$>"}, new Object[]{Integer.valueOf(R.string.add_em_hr), "<hr>", null, "<hr/>"}, new Object[]{Integer.valueOf(R.string.add_em_br), "<br>", null, "<br/>"}, new Object[]{Integer.valueOf(R.string.add_em_table), "<table>", null, null}, new Object[]{Integer.valueOf(R.string.add_em_script), "<script>", new Object[][]{new Object[]{Integer.valueOf(R.string.add_script_async), "Async", 4, "async", "$"}, new Object[]{Integer.valueOf(R.string.add_script_charset), "Charset", 0, Integer.valueOf(R.string.add_script_charset_ex), "charset=\"$\""}, new Object[]{Integer.valueOf(R.string.add_script_defer), "Defer", 4, "defer", "$"}, new Object[]{Integer.valueOf(R.string.add_script_src), "Src", 0, null, "src=\"$\""}, new Object[]{Integer.valueOf(R.string.add_script_type), "Type", 0, numValueOf2, "type=\"$\""}}, "<script $>\n    </script>"}, new Object[]{Integer.valueOf(R.string.add_em_meta), "<meta>", new Object[][]{new Object[]{Integer.valueOf(R.string.add_meta_charset), "Charset", 0, Integer.valueOf(R.string.add_script_charset_ex), "charset=\"$\""}, new Object[]{Integer.valueOf(R.string.add_meta_content), "Content", 0, null, "content=\"$\""}, new Object[]{Integer.valueOf(R.string.add_meta_http_equiv), "Http-Equiv", 4, "content-type|default-style|refresh", "http-equiv=\"$\""}, new Object[]{Integer.valueOf(R.string.add_meta_name), Manifest.ATTRIBUTE_NAME, 4, "application-name|author|description|generator|keywords|theme-color|viewport", "name=\"$\""}}, "<meta $/>"}, new Object[]{Integer.valueOf(R.string.add_link), "<link>", new Object[][]{new Object[]{Integer.valueOf(R.string.link_href), "Href", 0, null, "href=\"$\""}, new Object[]{Integer.valueOf(R.string.link_lang), "Hreflang", 0, numValueOf, "hreflang=\"$\""}, new Object[]{Integer.valueOf(R.string.link_rel), "Rel", 5, "alternate|author|help|icon|shortcut icon|licence|next|pingback|prefetch|prev|search|sidebar|stylesheet", "rel=\"$\""}, new Object[]{Integer.valueOf(R.string.link_type), "Type", 0, numValueOf2, "type=\"$\""}}, "<link $/>"}, new Object[]{Integer.valueOf(R.string.add_css), "CSS", null, null}, new Object[]{Integer.valueOf(R.string.add_audio), "<audio>", new Object[][]{new Object[]{Integer.valueOf(R.string.add_media_src), "Src", 0, null, "src=\"$\""}, new Object[]{Integer.valueOf(R.string.add_media_autoplay), "Autoplay", 4, "autoplay", "$"}, new Object[]{Integer.valueOf(R.string.add_media_controls), "Controls", 4, "controls", "$"}, new Object[]{Integer.valueOf(R.string.add_media_loop), "Loop", 4, "loop", "$"}, new Object[]{Integer.valueOf(R.string.add_media_muted), "Muted", 4, "muted", "$"}, new Object[]{Integer.valueOf(R.string.add_media_preload), "Preload", 4, "auto|metadata|none", "preload=\"$\""}}, "<audio $></audio>"}, new Object[]{Integer.valueOf(R.string.add_video), "<video>", new Object[][]{new Object[]{Integer.valueOf(R.string.add_media_src), "Src", 0, null, "src=\"$\""}, new Object[]{Integer.valueOf(R.string.add_media_autoplay), "Autoplay", 4, "autoplay", "$"}, new Object[]{Integer.valueOf(R.string.add_media_controls), "Controls", 4, "controls", "$"}, new Object[]{Integer.valueOf(R.string.add_media_loop), "Loop", 4, "loop", "$"}, new Object[]{Integer.valueOf(R.string.add_media_muted), "Muted", 4, "muted", "$"}, new Object[]{Integer.valueOf(R.string.add_media_preload), "Preload", 4, "auto|metadata|none", "preload=\"$\""}, new Object[]{Integer.valueOf(R.string.add_video_poster), "Poster", 0, null, "poster=\"$\""}, new Object[]{Integer.valueOf(R.string.width), "Width", 2, null, "width=\"$\""}, new Object[]{Integer.valueOf(R.string.height), "Height", 2, null, "height=\"$\""}}, "<video $></video>"}};
        this.OaAddJS = new Object[][]{new Object[]{Integer.valueOf(R.string.add_js_loadurl), "window.location.href= string_url ;"}, new Object[]{Integer.valueOf(R.string.add_js_back), "window.history.back();"}, new Object[]{Integer.valueOf(R.string.add_js_forward), "window.history.forward();"}, new Object[]{Integer.valueOf(R.string.add_js_find_em_id), "document.getElementById( string_id );"}, new Object[]{Integer.valueOf(R.string.add_js_find_em_class), "document.getElementsByClassName( string_className );"}, new Object[]{Integer.valueOf(R.string.add_js_create_em), "document.getElementById( string_id ).parentNode.appendChild(document.createElement( string_element ));"}, new Object[]{Integer.valueOf(R.string.add_js_remove_em), "document.getElementById( string_id ).parentNode.removeChild(document.getElementById( string_id ));"}, new Object[]{Integer.valueOf(R.string.add_js_alert), "alert( string_msg );"}, new Object[]{Integer.valueOf(R.string.add_js_log), "console.log( string_log );"}, new Object[]{Integer.valueOf(R.string.add_js_favorite), "window.external.addFavorite( string_url , string_name );"}, new Object[]{Integer.valueOf(R.string.add_js_StrToInt), "parseInt( string , num_radix );"}, new Object[]{Integer.valueOf(R.string.add_js_StrToFloat), "parseFloat( string , num_radix );"}};
        this.playUrl = "https://play.google.com/store/apps/details?id=com.venter.hopweb";
        this.galaxyStoreUrl = "https://galaxy.store/hopweb";
        this.supportWebsiteUrl = "https://venter.top/hopweb/";
        this.venterWebsiteUrl = "https://venter.top/";
        this.serverUrl = "https://dev.azure.com/venter-azure/e22c28f5-0a4d-4c87-b91f-4344981b17d7/_apis/git/repositories/5208349f-42f7-4437-8784-0ae66e66a14c/items?path=/server/hopweb/";
        this.ideaSkyUrl = "https://dev.azure.com/venter-azure/608dd287-b72f-479c-b6b3-280bbf4e0e0f/_apis/git/repositories/77366e4e-8c15-46b7-8761-95bac3532138/items?path=/";
        this.ideaSkyGlobalUrl = "https://dev.azure.com/venter-azure/88c2c166-781d-4ec1-815a-5f27f51093d0/_apis/git/repositories/d27d9fcb-92a5-4494-8a43-6aee721b03a2/items?path=/";
        this.linkGitHubUrl = this.supportWebsiteUrl + "doc/language-selector.html#link-github";
        this.isPlayingExplorerAnim = false;
        this.largeSize = 20.0f;
        this.mediumSize = 16.0f;
        this.smallSize = 13.0f;
    }

    public File getHWFavicon(Context context) {
        return new File(context.getFilesDir(), "doc_icon.png");
    }

    public static File getVenterFolder() {
        return new File(Environment.getExternalStorageDirectory(), "Venter");
    }

    public static File getProjectsFolder() {
        return new File(getVenterFolder(), "HopWeb/Projects");
    }

    public static File getClubIDFile(Context context) {
        return new File(context.getFilesDir(), "club_id_inf.json");
    }

    public String updateInfUrl() {
        String str = isGlobal ? "update_galaxystore" : "update";
        if (isForPlay) {
            str = "update_playstore";
        }
        return this.serverUrl + str + "/lastest_version.txt";
    }

    public String updateUrl() {
        String str = isGlobal ? "update_galaxystore" : "update";
        if (isForPlay) {
            str = "update_playstore";
        }
        return this.serverUrl + str + "/update_url.txt";
    }
}
