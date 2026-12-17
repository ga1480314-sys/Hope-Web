package com.venter.club.client;

import com.sun.mail.imap.IMAPStore;
import com.sun.mail.util.MailSSLSocketFactory;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLConnection;
import java.security.MessageDigest;
import java.util.Date;
import java.util.Properties;
import javax.mail.Authenticator;
import javax.mail.Message;
import javax.mail.MessagingException;
import javax.mail.PasswordAuthentication;
import javax.mail.Session;
import javax.mail.Transport;
import javax.mail.internet.InternetAddress;
import javax.mail.internet.MimeBodyPart;
import javax.mail.internet.MimeMessage;
import javax.mail.internet.MimeMultipart;
import kotlin.Metadata;
import kotlin.UByte;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.Charsets;
import org.apache.commons.codec.digest.MessageDigestAlgorithms;
import org.bouncycastle.i18n.MessageBundle;
import org.eclipse.jgit.transport.WalkEncryption;
import org.eclipse.jgit.util.HttpSupport;

/* JADX INFO: compiled from: Utils.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000\f\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\u0018\u0000 \u00032\u00020\u0001:\u0001\u0003B\u0005¢\u0006\u0002\u0010\u0002¨\u0006\u0004"}, d2 = {"Lcom/venter/club/client/Utils;", "", "()V", "Companion", "VenterClubClient_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public final class Utils {

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    private static final String venterClubUrl = "https://venter.top/club-front-api/";

    /* JADX INFO: compiled from: Utils.kt */
    @Metadata(d1 = {"\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0005\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0010\u0012\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0006\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u0018\u0010\u0007\u001a\u0004\u0018\u00010\u00042\u0006\u0010\b\u001a\u00020\u00042\u0006\u0010\t\u001a\u00020\nJ\u000e\u0010\u000b\u001a\u00020\u00042\u0006\u0010\f\u001a\u00020\u0004J\u000e\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u0010J\u001e\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u00042\u0006\u0010\u0014\u001a\u00020\u00042\u0006\u0010\u0015\u001a\u00020\u0004J\u000e\u0010\u0016\u001a\u00020\u00042\u0006\u0010\u0017\u001a\u00020\u000eR\u0014\u0010\u0003\u001a\u00020\u0004X\u0086D¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006¨\u0006\u0018"}, d2 = {"Lcom/venter/club/client/Utils$Companion;", "", "()V", "venterClubUrl", "", "getVenterClubUrl", "()Ljava/lang/String;", "getHtmlText", "url", "sec", "", "md5", "str", "readStream", "", "inputStream", "Ljava/io/InputStream;", "sendMail", "", MessageBundle.TITLE_ENTRY, "html", IMAPStore.ID_ADDRESS, "toHex", "byteArray", "VenterClubClient_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public final String getVenterClubUrl() {
            return Utils.venterClubUrl;
        }

        public final String md5(String str) {
            Intrinsics.checkNotNullParameter(str, "str");
            MessageDigest messageDigest = MessageDigest.getInstance(MessageDigestAlgorithms.MD5);
            byte[] bytes = str.getBytes(Charsets.UTF_8);
            Intrinsics.checkNotNullExpressionValue(bytes, "this as java.lang.String).getBytes(charset)");
            byte[] result = messageDigest.digest(bytes);
            Intrinsics.checkNotNullExpressionValue(result, "result");
            return toHex(result);
        }

        public final String toHex(byte[] byteArray) {
            Intrinsics.checkNotNullParameter(byteArray, "byteArray");
            StringBuilder sb = new StringBuilder();
            for (byte b : byteArray) {
                String hexString = Integer.toHexString(b & UByte.MAX_VALUE);
                if (hexString.length() == 1) {
                    sb.append(WalkEncryption.Vals.DEFAULT_VERS).append(hexString);
                } else {
                    sb.append(hexString);
                }
            }
            String string = sb.toString();
            Intrinsics.checkNotNullExpressionValue(string, "with(StringBuilder()) {\n….toString()\n            }");
            return string;
        }

        public final void sendMail(String title, String html, String address) throws MessagingException {
            Intrinsics.checkNotNullParameter(title, "title");
            Intrinsics.checkNotNullParameter(html, "html");
            Intrinsics.checkNotNullParameter(address, "address");
            Authenticator authenticator = new Authenticator() { // from class: com.venter.club.client.Utils$Companion$sendMail$authenticator$1
                @Override // javax.mail.Authenticator
                protected PasswordAuthentication getPasswordAuthentication() {
                    return new PasswordAuthentication("no-reply@venter.top", "rbCfB6CvGBCiJC4W");
                }
            };
            MailSSLSocketFactory mailSSLSocketFactory = new MailSSLSocketFactory();
            mailSSLSocketFactory.setTrustAllHosts(true);
            Properties properties = new Properties();
            Properties properties2 = properties;
            properties2.put("mail.smtp.host", "smtp.exmail.qq.com");
            properties2.put("mail.smtp.port", "465");
            properties2.put("mail.transport.protocol", "ssl");
            properties2.put("mail.smtp.auth", "true");
            properties2.put("mail.smtp.starttls.enable", "true");
            properties2.put("mail.smtp.ssl.enable", "true");
            properties2.put("mail.smtp.ssl.socketFactory", mailSSLSocketFactory);
            MimeMessage mimeMessage = new MimeMessage(Session.getDefaultInstance(properties, authenticator));
            mimeMessage.setFrom(new InternetAddress("no-reply@venter.top", "Venter Club"));
            mimeMessage.setRecipient(Message.RecipientType.TO, new InternetAddress(address));
            mimeMessage.setSubject(title);
            mimeMessage.setSentDate(new Date());
            MimeMultipart mimeMultipart = new MimeMultipart();
            MimeBodyPart mimeBodyPart = new MimeBodyPart();
            mimeBodyPart.setContent(html, "text/html; charset=utf-8");
            mimeMultipart.addBodyPart(mimeBodyPart);
            mimeMessage.setContent(mimeMultipart);
            Transport.send(mimeMessage);
        }

        public final String getHtmlText(String url, int sec) throws IOException {
            Intrinsics.checkNotNullParameter(url, "url");
            URLConnection uRLConnectionOpenConnection = new URL(url).openConnection();
            Intrinsics.checkNotNull(uRLConnectionOpenConnection, "null cannot be cast to non-null type java.net.HttpURLConnection");
            HttpURLConnection httpURLConnection = (HttpURLConnection) uRLConnectionOpenConnection;
            httpURLConnection.setConnectTimeout(sec * 1000);
            httpURLConnection.setRequestMethod(HttpSupport.METHOD_GET);
            if (httpURLConnection.getResponseCode() != 200) {
                return null;
            }
            InputStream inputStream = httpURLConnection.getInputStream();
            Intrinsics.checkNotNullExpressionValue(inputStream, "inputStream");
            return new String(readStream(inputStream), Charsets.UTF_8);
        }

        public final byte[] readStream(InputStream inputStream) throws IOException {
            Intrinsics.checkNotNullParameter(inputStream, "inputStream");
            byte[] bArr = new byte[1024];
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            while (true) {
                int i = inputStream.read(bArr);
                if (i != -1) {
                    byteArrayOutputStream.write(bArr, 0, i);
                } else {
                    inputStream.close();
                    byteArrayOutputStream.close();
                    byte[] byteArray = byteArrayOutputStream.toByteArray();
                    Intrinsics.checkNotNullExpressionValue(byteArray, "byteArrayOutputStream.toByteArray()");
                    return byteArray;
                }
            }
        }
    }
}
