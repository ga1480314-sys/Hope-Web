package com.venter.hopweb;

import android.content.DialogInterface;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.os.Bundle;
import android.os.Environment;
import android.view.KeyEvent;
import android.view.Menu;
import android.view.MenuItem;
import android.webkit.CookieManager;
import android.webkit.DownloadListener;
import android.webkit.JavascriptInterface;
import android.webkit.JsPromptResult;
import android.webkit.JsResult;
import android.webkit.ValueCallback;
import android.webkit.WebChromeClient;
import android.webkit.WebResourceRequest;
import android.webkit.WebResourceResponse;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.EditText;
import android.widget.LinearLayout;
import androidx.appcompat.app.AlertDialog;
import com.venter.filepicker.FilePicker;
import com.venter.filepicker.OnSelectedListener;
import com.venter.hopweb.databinding.PreviewBinding;
import com.venter.hopweb.u.Base64;
import com.venter.hopweb.u.Settings;
import com.venter.hopweb.u.Utils;
import com.venter.hopweb.u.Vers;
import com.venter.hopweb.w.Dl;
import com.venter.hopweb.w.base.TextLayout;
import java.io.BufferedInputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStreamReader;
import java.net.URISyntaxException;
import java.net.URLConnection;
import org.apache.tools.ant.taskdefs.XSLTLiaison;
import org.jsoup.Jsoup;
import org.jsoup.nodes.Document;

/* JADX INFO: loaded from: classes2.dex */
public class PreviewActivity extends BaseActivity {
    private PreviewBinding binding;
    WebView webView;
    private Boolean isFirstPage = true;
    private String firstUrl = "";

    @Override // com.venter.hopweb.BaseActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        PreviewBinding previewBindingInflate = PreviewBinding.inflate(getLayoutInflater());
        this.binding = previewBindingInflate;
        setContentView(previewBindingInflate.getRoot());
        setSupportActionBar(this.binding.toolbar);
        WebView webView = new WebView(this);
        this.webView = webView;
        webView.setLayoutParams(new LinearLayout.LayoutParams(-1, -1));
        this.binding.lyWebviewCup.addView(this.webView);
        this.binding.toolbar.controlProgressBar(true);
        this.binding.toolbar.setSubtitle((CharSequence) null);
        AnonymousClass1 anonymousClass1 = new AnonymousClass1();
        this.webView.addJavascriptInterface(this, "Android");
        AnonymousClass2 anonymousClass2 = new AnonymousClass2();
        WebSettings settings = this.webView.getSettings();
        settings.setJavaScriptEnabled(true);
        settings.setDomStorageEnabled(true);
        settings.setDatabaseEnabled(true);
        CookieManager.getInstance().setAcceptThirdPartyCookies(this.webView, true);
        settings.setSupportZoom(true);
        settings.setBuiltInZoomControls(true);
        settings.setDisplayZoomControls(false);
        settings.setLoadsImagesAutomatically(true);
        settings.setAllowFileAccess(true);
        settings.setAllowContentAccess(true);
        settings.setMixedContentMode(0);
        settings.setBlockNetworkImage(false);
        settings.setAllowFileAccess(true);
        settings.setAllowContentAccess(true);
        settings.setBlockNetworkLoads(false);
        settings.setAllowFileAccessFromFileURLs(true);
        settings.setAllowUniversalAccessFromFileURLs(true);
        this.webView.setDownloadListener(new DownloadListener() { // from class: com.venter.hopweb.PreviewActivity$$ExternalSyntheticLambda1
            @Override // android.webkit.DownloadListener
            public final void onDownloadStart(String str, String str2, String str3, String str4, long j) {
                this.f$0.lambda$onCreate$0(str, str2, str3, str4, j);
            }
        });
        this.webView.setWebChromeClient(anonymousClass1);
        this.webView.setWebViewClient(anonymousClass2);
        preview();
    }

    /* JADX INFO: renamed from: com.venter.hopweb.PreviewActivity$1, reason: invalid class name */
    class AnonymousClass1 extends WebChromeClient {
        AnonymousClass1() {
        }

        @Override // android.webkit.WebChromeClient
        public void onReceivedTitle(WebView webView, String str) {
            super.onReceivedTitle(webView, str);
            PreviewActivity.this.binding.toolbar.setTitle(str);
        }

        @Override // android.webkit.WebChromeClient
        public void onReceivedIcon(WebView webView, Bitmap bitmap) {
            super.onReceivedIcon(webView, bitmap);
            PreviewActivity.this.binding.toolbar.setLogo(new BitmapDrawable(PreviewActivity.this.getResources(), bitmap));
        }

        @Override // android.webkit.WebChromeClient
        public boolean onJsAlert(WebView webView, String str, String str2, JsResult jsResult) {
            PreviewActivity previewActivity = PreviewActivity.this;
            new Dl(previewActivity, "Alert", str2, previewActivity.getString(android.R.string.ok));
            jsResult.confirm();
            return true;
        }

        @Override // android.webkit.WebChromeClient
        public boolean onJsConfirm(WebView webView, String str, String str2, final JsResult jsResult) {
            Dl dl = new Dl(PreviewActivity.this);
            dl.builder.setTitle("Confirm").setMessage(str2).setPositiveButton(android.R.string.yes, new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.PreviewActivity$1$$ExternalSyntheticLambda2
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    jsResult.confirm();
                }
            }).setNegativeButton(android.R.string.no, new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.PreviewActivity$1$$ExternalSyntheticLambda3
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    jsResult.cancel();
                }
            }).setCancelable(false);
            dl.show();
            return true;
        }

        @Override // android.webkit.WebChromeClient
        public boolean onJsPrompt(WebView webView, String str, String str2, String str3, final JsPromptResult jsPromptResult) {
            final EditText editText = new EditText(PreviewActivity.this);
            editText.setText(str3);
            Dl dl = new Dl(PreviewActivity.this);
            dl.builder.setTitle("Prompt").setMessage(str2).setView(editText).setPositiveButton(android.R.string.yes, new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.PreviewActivity$1$$ExternalSyntheticLambda0
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    jsPromptResult.confirm(editText.getText().toString());
                }
            }).setNegativeButton(android.R.string.no, new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.PreviewActivity$1$$ExternalSyntheticLambda1
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    jsPromptResult.cancel();
                }
            }).setCancelable(false);
            dl.show();
            return true;
        }

        @Override // android.webkit.WebChromeClient
        public boolean onShowFileChooser(WebView webView, final ValueCallback<Uri[]> valueCallback, WebChromeClient.FileChooserParams fileChooserParams) {
            PreviewActivity previewActivity = PreviewActivity.this;
            FilePicker filePicker = new FilePicker(previewActivity, previewActivity.isNightMode);
            filePicker.setOnSelectedListener(new OnSelectedListener() { // from class: com.venter.hopweb.PreviewActivity$1$$ExternalSyntheticLambda4
                @Override // com.venter.filepicker.OnSelectedListener
                public final void run(AlertDialog alertDialog, File file) {
                    PreviewActivity.AnonymousClass1.lambda$onShowFileChooser$4(valueCallback, alertDialog, file);
                }
            });
            filePicker.show();
            filePicker.getDialog().setOnCancelListener(new DialogInterface.OnCancelListener() { // from class: com.venter.hopweb.PreviewActivity$1$$ExternalSyntheticLambda5
                @Override // android.content.DialogInterface.OnCancelListener
                public final void onCancel(DialogInterface dialogInterface) {
                    valueCallback.onReceiveValue(null);
                }
            });
            return true;
        }

        static /* synthetic */ void lambda$onShowFileChooser$4(ValueCallback valueCallback, AlertDialog alertDialog, File file) {
            alertDialog.dismiss();
            valueCallback.onReceiveValue(new Uri[]{Uri.fromFile(file)});
        }
    }

    /* JADX INFO: renamed from: com.venter.hopweb.PreviewActivity$2, reason: invalid class name */
    class AnonymousClass2 extends WebViewClient {
        AnonymousClass2() {
        }

        @Override // android.webkit.WebViewClient
        public void onPageStarted(WebView webView, String str, Bitmap bitmap) {
            super.onPageStarted(webView, str, bitmap);
            PreviewActivity.this.runOnUiThread(new Runnable() { // from class: com.venter.hopweb.PreviewActivity$2$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.lambda$onPageStarted$0();
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void lambda$onPageStarted$0() {
            PreviewActivity.this.binding.toolbar.controlProgressBar(true);
            PreviewActivity.this.binding.toolbar.setSubtitle((CharSequence) null);
        }

        @Override // android.webkit.WebViewClient
        public void onPageFinished(WebView webView, final String str) {
            super.onPageFinished(webView, str);
            if (PreviewActivity.this.isFirstPage.booleanValue()) {
                PreviewActivity.this.firstUrl = str;
            }
            PreviewActivity.this.runOnUiThread(new Runnable() { // from class: com.venter.hopweb.PreviewActivity$2$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.lambda$onPageFinished$1(str);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void lambda$onPageFinished$1(String str) {
            PreviewActivity.this.binding.toolbar.controlProgressBar(false);
            if (PreviewActivity.this.getIntent().getBooleanExtra("isPHPOffline", false) && str.equals(PreviewActivity.this.firstUrl)) {
                PreviewActivity.this.binding.toolbar.setSubtitle(R.string.php_offline_tip);
            }
        }

        @Override // android.webkit.WebViewClient
        public boolean shouldOverrideUrlLoading(WebView webView, String str) {
            try {
                PreviewActivity.this.binding.toolbar.setLogo((Drawable) null);
                PreviewActivity.this.isFirstPage = false;
                if (str.startsWith("intent://")) {
                    try {
                        Intent uri = Intent.parseUri(str, 1);
                        uri.addCategory("android.intent.category.BROWSABLE");
                        uri.setComponent(null);
                        uri.setSelector(null);
                        if (PreviewActivity.this.getPackageManager().queryIntentActivities(uri, 0).size() > 0) {
                            PreviewActivity.this.startActivityIfNeeded(uri, -1);
                        }
                        return true;
                    } catch (URISyntaxException e) {
                        e.printStackTrace();
                    }
                } else {
                    if (str.startsWith("blob:")) {
                        webView.evaluateJavascript("(function() {var xhr = new XMLHttpRequest();xhr.open('GET', '" + str + "', true);xhr.responseType = 'blob';xhr.onload = function(e) {  if (this.status == 200) {    var blob = this.response;    var reader = new FileReader();    reader.readAsDataURL(blob);    reader.onloadend = function() {      var base64data = reader.result.replace('data:text/plain;base64,', '');      Android.downloadFileFromBase64(base64data);    }  }};xhr.send();})()", null);
                        return true;
                    }
                    if (!str.startsWith("http://") && !str.startsWith("https://") && !str.startsWith(XSLTLiaison.FILE_PROTOCOL_PREFIX) && !str.startsWith("ftp://") && !str.startsWith("ftps://") && !str.startsWith("sftp://") && !str.startsWith("javascript:") && !str.equals("about:blank")) {
                        try {
                            Intent intent = new Intent("android.intent.action.VIEW", Uri.parse(str));
                            intent.setFlags(805306368);
                            PreviewActivity.this.startActivity(intent);
                        } catch (Exception e2) {
                            e2.printStackTrace();
                        }
                        return true;
                    }
                    return false;
                }
            } catch (Exception e3) {
                e3.printStackTrace();
            }
            e3.printStackTrace();
            return false;
        }

        @Override // android.webkit.WebViewClient
        public WebResourceResponse shouldInterceptRequest(WebView webView, WebResourceRequest webResourceRequest) {
            if (PreviewActivity.this.getIntent().getStringExtra("url") == null) {
                try {
                    if (ExplorerManager.projectFile != null && !webResourceRequest.getUrl().getPath().startsWith(ExplorerManager.projectFile.getPath() + "/")) {
                        BufferedInputStream bufferedInputStream = new BufferedInputStream(new FileInputStream(new File(ExplorerManager.projectFile.getPath() + webResourceRequest.getUrl().getPath())));
                        return new WebResourceResponse(URLConnection.guessContentTypeFromStream(bufferedInputStream), "UTF-8", bufferedInputStream);
                    }
                } catch (Exception unused) {
                    return super.shouldInterceptRequest(webView, webResourceRequest);
                }
            }
            return super.shouldInterceptRequest(webView, webResourceRequest);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onCreate$0(String str, String str2, String str3, String str4, long j) {
        if (str.startsWith("blob:")) {
            this.webView.evaluateJavascript("(function() {var xhr = new XMLHttpRequest();xhr.open('GET', '" + str + "', true);xhr.responseType = 'blob';xhr.onload = function(e) {  if (this.status == 200) {    var blob = this.response;    var reader = new FileReader();    reader.readAsDataURL(blob);    reader.onloadend = function() {      var base64data = reader.result.replace('data:text/plain;base64,', '');      Android.downloadFileFromBase64(base64data);    }  }};xhr.send();})()", null);
        } else {
            Utils.downloadBySystem(this, str, str3, str4);
        }
    }

    private void preview() {
        WebSettings settings = this.webView.getSettings();
        if (Vers.isPreviewWithPCMode) {
            settings.setUserAgentString("Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/114.0.0.0 Safari/537.36");
            settings.setUseWideViewPort(false);
            settings.setLoadWithOverviewMode(true);
            this.webView.setInitialScale(100);
        } else {
            settings.setUserAgentString(WebSettings.getDefaultUserAgent(this));
            settings.setUseWideViewPort(true);
            settings.setLoadWithOverviewMode(false);
            this.webView.setInitialScale(0);
        }
        if (!getIntent().getBooleanExtra("isLoadFromCode", false)) {
            this.webView.loadUrl(getIntent().getStringExtra("url"));
            return;
        }
        try {
            String stringExtra = getIntent().getStringExtra("html");
            this.webView.loadDataWithBaseURL(getIntent().getStringExtra("baseUrl"), getJsControlScript(stringExtra), "text/html", "UTF-8", null);
        } catch (Exception e) {
            Utils.showError(this, e);
        }
    }

    private String getJsControlScript(String str) throws IOException {
        if (Settings.i.control_js == 2) {
            return str;
        }
        String str2 = "<script>(function(){" + Utils.read(new InputStreamReader(getAssets().open(Settings.i.getControlJsPath(Settings.i.control_js)))) + "})();</script>";
        Document document = Jsoup.parse(str);
        document.head().prepend(str2);
        return document.html();
    }

    @Override // android.app.Activity
    public boolean onCreateOptionsMenu(Menu menu) {
        menu.add(1, 1, 1, R.string.refresh);
        menu.add(1, 2, 2, Vers.isPreviewWithPCMode ? R.string.using_phone_mode : R.string.using_pc_mode);
        menu.add(1, 3, 3, R.string.open_with_browser);
        menu.add(1, 4, 4, R.string.close);
        return true;
    }

    @Override // android.app.Activity
    public boolean onOptionsItemSelected(MenuItem menuItem) {
        int itemId = menuItem.getItemId();
        if (itemId == 1) {
            preview();
        } else if (itemId == 2) {
            Vers.isPreviewWithPCMode = !Vers.isPreviewWithPCMode;
            menuItem.setTitle(Vers.isPreviewWithPCMode ? R.string.using_phone_mode : R.string.using_pc_mode);
            preview();
        } else if (itemId == 3) {
            String url = this.webView.getUrl();
            if (url == null || url.equals("about:blank")) {
                url = getIntent().getStringExtra("url");
            }
            if (url == null || url.startsWith(XSLTLiaison.FILE_PROTOCOL_PREFIX)) {
                toast(R.string.cannot_browser);
            } else {
                Utils.openUrl(url, this);
            }
        } else if (itemId == 4) {
            finish();
        }
        return super.onOptionsItemSelected(menuItem);
    }

    @Override // com.venter.hopweb.BaseActivity, androidx.appcompat.app.AppCompatActivity, android.app.Activity, android.view.KeyEvent.Callback
    public boolean onKeyDown(int i, KeyEvent keyEvent) {
        if (i != 4) {
            return false;
        }
        WebView webView = this.webView;
        if (webView != null && webView.canGoBack()) {
            this.webView.goBack();
            return false;
        }
        this.webView.destroy();
        this.webView = null;
        finish();
        return false;
    }

    @JavascriptInterface
    public void downloadFileFromBase64(final String str) {
        runOnUiThread(new Runnable() { // from class: com.venter.hopweb.PreviewActivity$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$downloadFileFromBase64$2(str);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$downloadFileFromBase64$2(final String str) {
        final TextLayout textLayout = new TextLayout(this);
        textLayout.build(-1, null, R.string.filename, null);
        Dl dl = new Dl(this);
        dl.builder.setTitle(R.string.save_data_as).setView(textLayout).setPositiveButton(android.R.string.ok, new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.PreviewActivity$$ExternalSyntheticLambda2
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                this.f$0.lambda$downloadFileFromBase64$1(textLayout, str, dialogInterface, i);
            }
        }).setNegativeButton(android.R.string.cancel, (DialogInterface.OnClickListener) null);
        dl.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$downloadFileFromBase64$1(TextLayout textLayout, String str, DialogInterface dialogInterface, int i) {
        if (textLayout.Acet.getText().toString().trim().equals("")) {
            return;
        }
        File file = new File(Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS), textLayout.Acet.getText().toString());
        byte[] bArrDecode = Base64.decode(str);
        try {
            file.createNewFile();
            Utils.write(bArrDecode, file);
            Utils.toast(this, R.string.done);
        } catch (IOException e) {
            Utils.showError(this, e);
        }
    }
}
