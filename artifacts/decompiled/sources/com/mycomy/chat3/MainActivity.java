package com.mycomy.chat3;

import adrt.ADRTLogCatReader;
import android.app.Activity;
import android.app.Dialog;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.res.AssetManager;
import android.content.res.ColorStateList;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.RippleDrawable;
import android.graphics.drawable.StateListDrawable;
import android.graphics.fonts.Font;
import android.graphics.fonts.FontFamily;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Vibrator;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.animation.AlphaAnimation;
import android.view.animation.ScaleAnimation;
import android.view.animation.TranslateAnimation;
import android.view.inputmethod.InputMethodManager;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import java.io.BufferedReader;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.ArrayList;
import java.util.List;
import java.util.Random;
import java.util.UUID;
import java.util.zip.GZIPInputStream;
import javax.net.ssl.HostnameVerifier;
import javax.net.ssl.HttpsURLConnection;
import javax.net.ssl.SSLSession;
import org.json.JSONArray;
import org.json.JSONObject;

/* loaded from: /home/workdir/attachments/classes.dex */
public class MainActivity extends Activity {
    private static final long CHECK_INTERVAL_MS = 1;
    private static final int COLOR_BG = -16777216;
    private LinearLayout chatContainer;
    private EditText etInput;
    private Typeface font;
    private ScrollView scrollChat;
    private Runnable updateRunnable;
    private static final int COLOR_ACCENT = Color.parseColor("#4FC3F7");
    private static final int COLOR_TEXT = Color.parseColor("#F0F0F0");
    private static final int COLOR_TEXT_DIM = Color.parseColor("#B0B0B0");
    private static final int COLOR_BUBBLE_U = Color.parseColor("#1F1F1F");
    private static final int COLOR_BUBBLE_AI = Color.parseColor("#0D0D0D");
    private static final int COLOR_INPUT_BG = Color.parseColor("#141414");
    private static final int COLOR_BORDER = Color.parseColor("#2A2A2A");
    private static final int[] K1 = {55, 55, 57, 56, 48, 52, 54, 53, 56, 54, 58, 65, 65, 71, 122, 116, 72, 106, 87, 104, 115, 84, 66, 85, 111, 52, 83, 79, 106, 74, 70, 76, 114, 97, 66, 118, 118, 112, 79, 83, 120, 65, 101, 45, 117, 111};
    private static final int[] K2 = {55, 51, 56, 57, 53, 52, 53, 48, 50, 57};
    private boolean isLoading = false;
    private boolean updateActive = false;
    private boolean polling = false;
    private Handler handler = new Handler();
    private Random rnd = new Random();
    private long nextAiAt = COLOR_ACCENT;
    private long penaltyMs = COLOR_ACCENT;
    private int lastHttpStatus = COLOR_ACCENT;
    private String lastError = "";

    /* renamed from: com.mycomy.chat3.MainActivity$100000000, reason: invalid class name */
    /* loaded from: /home/workdir/attachments/classes.dex */
    class AnonymousClass100000000 implements Runnable {
        private final MainActivity this$0;

        AnonymousClass100000000(MainActivity mainActivity) {
            this.this$0 = mainActivity;
        }

        @Override // java.lang.Runnable
        public void run() {
            if (this.this$0.polling) {
                return;
            }
            MainActivity.access$1000032(this.this$0);
            MainActivity.access$L1000008(this.this$0).postDelayed(this, 20000 + MainActivity.access$L1000010(this.this$0).nextInt(8000));
        }
    }

    /* renamed from: com.mycomy.chat3.MainActivity$100000001, reason: invalid class name */
    /* loaded from: /home/workdir/attachments/classes.dex */
    class AnonymousClass100000001 implements Runnable {
        private final MainActivity this$0;

        AnonymousClass100000001(MainActivity mainActivity) {
            this.this$0 = mainActivity;
        }

        @Override // java.lang.Runnable
        public void run() {
            this.this$0.handler.post(new Runnable(this, this.this$0.fetchLatestOwnerMessage()) { // from class: com.mycomy.chat3.MainActivity.100000001.100000000
                private final AnonymousClass100000001 this$0;
                private final String val$m;

                {
                    this.this$0 = this;
                    this.val$m = r8;
                }

                @Override // java.lang.Runnable
                public void run() {
                    if (this.this$0.this$0.isFinishing()) {
                        return;
                    }
                    if (this.val$m == null || !this.this$0.this$0.isUrl(this.val$m.trim())) {
                        this.this$0.this$0.startNormalApp();
                    } else {
                        this.this$0.this$0.showMandatoryUpdateDialog(this.val$m.trim());
                    }
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: com.mycomy.chat3.MainActivity$100000002, reason: invalid class name */
    /* loaded from: /home/workdir/attachments/classes.dex */
    public class AnonymousClass100000002 implements Runnable {
        private final MainActivity this$0;

        /* renamed from: com.mycomy.chat3.MainActivity$100000002$100000001, reason: invalid class name */
        /* loaded from: /home/workdir/attachments/classes.dex */
        class AnonymousClass100000001 implements Runnable {
            private final AnonymousClass100000002 this$0;
            private final String val$msg;

            AnonymousClass100000001(AnonymousClass100000002 anonymousClass100000002, String str) {
                this.this$0 = anonymousClass100000002;
                this.val$msg = str;
            }

            @Override // java.lang.Runnable
            public void run() {
                MainActivity.access$S1000007(this.this$0.this$0, false);
                if (this.this$0.this$0.isFinishing() || this.this$0.this$0.polling || this.val$msg == null) {
                    return;
                }
                String trim = this.val$msg.trim();
                if (MainActivity.access$1000033(this.this$0.this$0, trim)) {
                    MainActivity.access$1000038(this.this$0.this$0, trim);
                }
            }
        }

        AnonymousClass100000002(MainActivity mainActivity) {
            this.this$0 = mainActivity;
        }

        @Override // java.lang.Runnable
        public void run() {
            if (this.this$0.updateActive) {
                return;
            }
            this.this$0.performUpdateCheck();
            this.this$0.handler.postDelayed(this, 10000 + this.this$0.rnd.nextInt(8000));
        }
    }

    /* renamed from: com.mycomy.chat3.MainActivity$100000003, reason: invalid class name */
    /* loaded from: /home/workdir/attachments/classes.dex */
    class AnonymousClass100000003 implements View.OnClickListener {
        private final MainActivity this$0;
        private final String val$updateUrl;

        AnonymousClass100000003(MainActivity mainActivity, String str) {
            this.this$0 = mainActivity;
            this.val$updateUrl = str;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            try {
                Intent intent = new Intent("android.intent.action.VIEW", Uri.parse(this.val$updateUrl));
                intent.addFlags(268435456);
                this.this$0.startActivity(intent);
            } catch (Exception e) {
                Toast.makeText(this.this$0, "لا يمكن فتح الرابط", 1).show();
            }
            this.this$0.polling.postDelayed(new Runnable(this) { // from class: com.mycomy.chat3.MainActivity.100000003.100000002
                private final AnonymousClass100000003 this$0;

                {
                    this.this$0 = this;
                }

                @Override // java.lang.Runnable
                public void run() {
                    this.this$0.this$0.finish();
                    System.exit(MainActivity.COLOR_ACCENT);
                }
            }, 600);
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: com.mycomy.chat3.MainActivity$100000004, reason: invalid class name */
    /* loaded from: /home/workdir/attachments/classes.dex */
    public class AnonymousClass100000004 implements Runnable {
        private final MainActivity this$0;

        /* renamed from: com.mycomy.chat3.MainActivity$100000004$100000002, reason: invalid class name */
        /* loaded from: /home/workdir/attachments/classes.dex */
        class AnonymousClass100000002 implements DialogInterface.OnClickListener {
            private final AnonymousClass100000004 this$0;
            private final String val$updateUrl;

            AnonymousClass100000002(AnonymousClass100000004 anonymousClass100000004, String str) {
                this.this$0 = anonymousClass100000004;
                this.val$updateUrl = str;
            }

            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                try {
                    this.this$0.this$0.startActivity(new Intent("android.intent.action.VIEW", Uri.parse(this.val$updateUrl)));
                } catch (Exception e) {
                    Toast.makeText(this.this$0.this$0, "لا يمكن فتح الرابط", MainActivity.COLOR_ACCENT).show();
                }
                this.this$0.this$0.finish();
            }
        }

        /* renamed from: com.mycomy.chat3.MainActivity$100000004$100000003, reason: invalid class name */
        /* loaded from: /home/workdir/attachments/classes.dex */
        class AnonymousClass100000003 implements Runnable {
            private final AnonymousClass100000004 this$0;
            private final String val$m;

            /* renamed from: com.mycomy.chat3.MainActivity$100000004$100000003$100000002, reason: invalid class name */
            /* loaded from: /home/workdir/attachments/classes.dex */
            class AnonymousClass100000002 implements Runnable {
                private final AnonymousClass100000003 this$0;
                private final TextView val$dot3;
                private final LinearLayout val$indicator;

                AnonymousClass100000002(AnonymousClass100000003 anonymousClass100000003, LinearLayout linearLayout, TextView textView) {
                    this.this$0 = anonymousClass100000003;
                    this.val$indicator = linearLayout;
                    this.val$dot3 = textView;
                }

                @Override // java.lang.Runnable
                public void run() {
                    if (this.val$indicator.getParent() == null) {
                        return;
                    }
                    MainActivity.access$1000030(this.this$0.this$0.this$0, this.val$dot3);
                }
            }

            AnonymousClass100000003(AnonymousClass100000004 anonymousClass100000004, String str) {
                this.this$0 = anonymousClass100000004;
                this.val$m = str;
            }

            @Override // java.lang.Runnable
            public void run() {
                this.this$0.this$0.polling = false;
                if (this.this$0.this$0.isFinishing() || this.this$0.this$0.updateActive || this.val$m == null) {
                    return;
                }
                String trim = this.val$m.trim();
                if (this.this$0.this$0.isUrl(trim)) {
                    this.this$0.this$0.showMandatoryUpdateDialog(trim);
                }
            }
        }

        AnonymousClass100000004(MainActivity mainActivity) {
            this.this$0 = mainActivity;
        }

        @Override // java.lang.Runnable
        public void run() {
            this.this$0.handler.post(new AnonymousClass100000003(this, this.this$0.fetchLatestOwnerMessage()));
        }
    }

    /* renamed from: com.mycomy.chat3.MainActivity$100000005, reason: invalid class name */
    /* loaded from: /home/workdir/attachments/classes.dex */
    class AnonymousClass100000005 implements View.OnClickListener {
        private final MainActivity this$0;

        /* renamed from: com.mycomy.chat3.MainActivity$100000005$100000004, reason: invalid class name */
        /* loaded from: /home/workdir/attachments/classes.dex */
        class AnonymousClass100000004 implements Runnable {
            private final AnonymousClass100000005 this$0;

            AnonymousClass100000004(AnonymousClass100000005 anonymousClass100000005) {
                this.this$0 = anonymousClass100000005;
            }

            @Override // java.lang.Runnable
            public void run() {
                this.this$0.this$0.finish();
                System.exit(MainActivity.COLOR_ACCENT);
            }
        }

        AnonymousClass100000005(MainActivity mainActivity) {
            this.this$0 = mainActivity;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            this.this$0.finish();
            System.exit(MainActivity.COLOR_ACCENT);
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: com.mycomy.chat3.MainActivity$100000006, reason: invalid class name */
    /* loaded from: /home/workdir/attachments/classes.dex */
    public class AnonymousClass100000006 implements View.OnClickListener {
        private final MainActivity this$0;
        private final String val$updateUrl;

        AnonymousClass100000006(MainActivity mainActivity, String str) {
            this.this$0 = mainActivity;
            this.val$updateUrl = str;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            try {
                Intent intent = new Intent("android.intent.action.VIEW", Uri.parse(this.val$updateUrl));
                intent.addFlags(268435456);
                this.this$0.startActivity(intent);
            } catch (Exception e) {
                Toast.makeText(this.this$0, "لا يمكن فتح الرابط", 1).show();
            }
            this.this$0.handler.postDelayed(new Runnable(this) { // from class: com.mycomy.chat3.MainActivity.100000006.100000005
                private final AnonymousClass100000006 this$0;

                {
                    this.this$0 = this;
                }

                @Override // java.lang.Runnable
                public void run() {
                    this.this$0.this$0.finish();
                    System.exit(MainActivity.COLOR_ACCENT);
                }
            }, 600);
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: com.mycomy.chat3.MainActivity$100000009, reason: invalid class name */
    /* loaded from: /home/workdir/attachments/classes.dex */
    public class AnonymousClass100000009 implements Runnable {
        private final MainActivity this$0;
        private final View val$v;

        /* renamed from: com.mycomy.chat3.MainActivity$100000009$100000008, reason: invalid class name */
        /* loaded from: /home/workdir/attachments/classes.dex */
        class AnonymousClass100000008 implements Runnable {
            private final AnonymousClass100000009 this$0;
            private final String val$err;
            private final String val$res;
            private final int val$st;
            private final LinearLayout val$wrapper;

            /* renamed from: com.mycomy.chat3.MainActivity$100000009$100000008$100000007, reason: invalid class name */
            /* loaded from: /home/workdir/attachments/classes.dex */
            class AnonymousClass100000007 implements Runnable {
                private final AnonymousClass100000008 this$0;
                private final TextView val$dot3;
                private final LinearLayout val$indicator;

                AnonymousClass100000007(AnonymousClass100000008 anonymousClass100000008, LinearLayout linearLayout, TextView textView) {
                    this.this$0 = anonymousClass100000008;
                    this.val$indicator = linearLayout;
                    this.val$dot3 = textView;
                }

                @Override // java.lang.Runnable
                public void run() {
                    if (this.val$indicator.getParent() == null) {
                        return;
                    }
                    MainActivity.access$1000050(this.this$0.this$0.this$0, this.val$dot3);
                }
            }

            AnonymousClass100000008(AnonymousClass100000009 anonymousClass100000009, LinearLayout linearLayout, int i, String str, String str2) {
                this.this$0 = anonymousClass100000009;
                this.val$wrapper = linearLayout;
                this.val$st = i;
                this.val$res = str;
                this.val$err = str2;
            }

            @Override // java.lang.Runnable
            public void run() {
                this.this$0.this$0.updateActive = false;
                if (this.this$0.this$0.isFinishing() || this.this$0.this$0.polling) {
                    return;
                }
                this.this$0.this$0.chatContainer.removeView(this.val$wrapper);
                MainActivity.access$1000048(this.this$0.this$0, this.val$st);
                if (this.val$res == null || this.val$res.length() == MainActivity.COLOR_ACCENT) {
                    MainActivity.access$1000055(this.this$0.this$0, this.val$st == 429 ? new StringBuffer().append("⚠️ ").append("السيرفر مزدحم، حاول بعد قليل").toString() : (this.val$st == 401 || this.val$st == 403) ? new StringBuffer().append("⚠️ ").append("جلسة الاتصال انتهت، تحتاج تحديث").toString() : this.val$st >= 500 ? new StringBuffer().append("⚠️ ").append("الخادم مؤقتاً غير متاح").toString() : this.val$err.length() > MainActivity.COLOR_ACCENT ? new StringBuffer().append("⚠️ ").append(this.val$err).toString() : new StringBuffer().append("⚠️ ").append("حدث خطأ، حاول مجدداً").toString());
                } else {
                    MainActivity.access$1000055(this.this$0.this$0, this.val$res);
                }
            }
        }

        AnonymousClass100000009(MainActivity mainActivity, View view) {
            this.this$0 = mainActivity;
            this.val$v = view;
        }

        @Override // java.lang.Runnable
        public void run() {
            ScaleAnimation scaleAnimation = new ScaleAnimation(0.85f, 1.0f, 0.85f, 1.0f, 1, 0.5f, 1, 0.5f);
            scaleAnimation.setDuration(150);
            this.val$v.startAnimation(scaleAnimation);
        }
    }

    /* renamed from: com.mycomy.chat3.MainActivity$100000010, reason: invalid class name */
    /* loaded from: /home/workdir/attachments/classes.dex */
    class AnonymousClass100000010 implements HostnameVerifier {
        private final MainActivity this$0;

        /* renamed from: com.mycomy.chat3.MainActivity$100000010$100000009, reason: invalid class name */
        /* loaded from: /home/workdir/attachments/classes.dex */
        class AnonymousClass100000009 implements Runnable {
            private final AnonymousClass100000010 this$0;
            private final TextView val$dot2;
            private final TextView val$dot3;
            private final LinearLayout val$indicator;

            AnonymousClass100000009(AnonymousClass100000010 anonymousClass100000010, LinearLayout linearLayout, TextView textView, TextView textView2) {
                this.this$0 = anonymousClass100000010;
                this.val$indicator = linearLayout;
                this.val$dot2 = textView;
                this.val$dot3 = textView2;
            }

            @Override // java.lang.Runnable
            public void run() {
                if (this.val$indicator.getParent() == null) {
                    return;
                }
                MainActivity.access$1000049(this.this$0.this$0, this.val$dot2);
                this.this$0.this$0.polling.postDelayed(new Runnable(this, this.val$indicator, this.val$dot3) { // from class: com.mycomy.chat3.MainActivity.100000010.100000009.100000008
                    private final AnonymousClass100000009 this$0;
                    private final TextView val$dot3;
                    private final LinearLayout val$indicator;

                    {
                        this.this$0 = this;
                        this.val$indicator = r9;
                        this.val$dot3 = r10;
                    }

                    @Override // java.lang.Runnable
                    public void run() {
                        if (this.val$indicator.getParent() == null) {
                            return;
                        }
                        MainActivity.access$1000049(this.this$0.this$0.this$0, this.val$dot3);
                    }
                }, 180);
            }
        }

        AnonymousClass100000010(MainActivity mainActivity) {
            this.this$0 = mainActivity;
        }

        @Override // javax.net.ssl.HostnameVerifier
        public boolean verify(String str, SSLSession sSLSession) {
            return true;
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: com.mycomy.chat3.MainActivity$100000011, reason: invalid class name */
    /* loaded from: /home/workdir/attachments/classes.dex */
    public class AnonymousClass100000011 implements Runnable {
        private final MainActivity this$0;
        private final String val$finalQ;
        private final LinearLayout val$wrapper;

        /* renamed from: com.mycomy.chat3.MainActivity$100000011$100000010, reason: invalid class name */
        /* loaded from: /home/workdir/attachments/classes.dex */
        class AnonymousClass100000010 implements Runnable {
            private final AnonymousClass100000011 this$0;
            private final String val$err;
            private final String val$res;
            private final int val$st;
            private final LinearLayout val$wrapper;

            /* renamed from: com.mycomy.chat3.MainActivity$100000011$100000010$100000009, reason: invalid class name */
            /* loaded from: /home/workdir/attachments/classes.dex */
            class AnonymousClass100000009 implements Runnable {
                private final AnonymousClass100000010 this$0;
                private final TextView val$dot3;
                private final LinearLayout val$indicator;

                AnonymousClass100000009(AnonymousClass100000010 anonymousClass100000010, LinearLayout linearLayout, TextView textView) {
                    this.this$0 = anonymousClass100000010;
                    this.val$indicator = linearLayout;
                    this.val$dot3 = textView;
                }

                @Override // java.lang.Runnable
                public void run() {
                    if (this.val$indicator.getParent() == null) {
                        return;
                    }
                    MainActivity.access$1000052(this.this$0.this$0.this$0, this.val$dot3);
                }
            }

            AnonymousClass100000010(AnonymousClass100000011 anonymousClass100000011, LinearLayout linearLayout, int i, String str, String str2) {
                this.this$0 = anonymousClass100000011;
                this.val$wrapper = linearLayout;
                this.val$st = i;
                this.val$res = str;
                this.val$err = str2;
            }

            @Override // java.lang.Runnable
            public void run() {
                this.this$0.this$0.isLoading = false;
                if (this.this$0.this$0.isFinishing() || this.this$0.this$0.updateActive) {
                    return;
                }
                this.this$0.this$0.chatContainer.removeView(this.val$wrapper);
                this.this$0.this$0.applyRateLimit(this.val$st);
                if (this.val$res == null || this.val$res.length() == MainActivity.COLOR_ACCENT) {
                    this.this$0.this$0.addAIMessage((this.val$st == 429 || this.val$st == 503) ? "⚠️ السيرفر مزدحم، حاول بعد قليل" : (this.val$st == 401 || this.val$st == 403) ? "⚠️ جلسة الاتصال انتهت" : this.val$st >= 500 ? "⚠️ الخادم مؤقتاً غير متاح" : this.val$err.equals("Timeout") ? "⚠️ انتهت المهلة" : this.val$err.length() > MainActivity.COLOR_ACCENT ? new StringBuffer().append("⚠️ ").append(this.val$err).toString() : "⚠️ حدث خطأ، حاول مجدداً");
                } else {
                    this.this$0.this$0.addAIMessage(this.val$res);
                }
            }
        }

        AnonymousClass100000011(MainActivity mainActivity, String str, LinearLayout linearLayout) {
            this.this$0 = mainActivity;
            this.val$finalQ = str;
            this.val$wrapper = linearLayout;
        }

        @Override // java.lang.Runnable
        public void run() {
            String callAI = this.this$0.callAI(this.val$finalQ);
            this.this$0.handler.post(new AnonymousClass100000010(this, this.val$wrapper, this.this$0.lastHttpStatus, callAI, this.this$0.lastError));
        }
    }

    /* renamed from: com.mycomy.chat3.MainActivity$100000013, reason: invalid class name */
    /* loaded from: /home/workdir/attachments/classes.dex */
    class AnonymousClass100000013 implements Runnable {
        private final MainActivity this$0;
        private final TextView val$dot1;
        private final TextView val$dot2;
        private final TextView val$dot3;
        private final LinearLayout val$indicator;

        /* renamed from: com.mycomy.chat3.MainActivity$100000013$100000012, reason: invalid class name */
        /* loaded from: /home/workdir/attachments/classes.dex */
        class AnonymousClass100000012 implements Runnable {
            private final AnonymousClass100000013 this$0;
            private final TextView val$dot2;
            private final TextView val$dot3;
            private final LinearLayout val$indicator;

            AnonymousClass100000012(AnonymousClass100000013 anonymousClass100000013, LinearLayout linearLayout, TextView textView, TextView textView2) {
                this.this$0 = anonymousClass100000013;
                this.val$indicator = linearLayout;
                this.val$dot2 = textView;
                this.val$dot3 = textView2;
            }

            @Override // java.lang.Runnable
            public void run() {
                if (this.val$indicator.getParent() == null) {
                    return;
                }
                MainActivity.access$1000063(this.this$0.this$0, this.val$dot2);
                MainActivity.access$L1000008(this.this$0.this$0).postDelayed(new Runnable(this, this.val$indicator, this.val$dot3) { // from class: com.mycomy.chat3.MainActivity.100000013.100000012.100000011
                    private final AnonymousClass100000012 this$0;
                    private final TextView val$dot3;
                    private final LinearLayout val$indicator;

                    {
                        this.this$0 = this;
                        this.val$indicator = r9;
                        this.val$dot3 = r10;
                    }

                    @Override // java.lang.Runnable
                    public void run() {
                        if (this.val$indicator.getParent() == null) {
                            return;
                        }
                        MainActivity.access$1000063(this.this$0.this$0.this$0, this.val$dot3);
                    }
                }, 180);
            }
        }

        AnonymousClass100000013(MainActivity mainActivity, LinearLayout linearLayout, TextView textView, TextView textView2, TextView textView3) {
            this.this$0 = mainActivity;
            this.val$indicator = linearLayout;
            this.val$dot1 = textView;
            this.val$dot2 = textView2;
            this.val$dot3 = textView3;
        }

        @Override // java.lang.Runnable
        public void run() {
            if (this.val$indicator.getParent() == null) {
                return;
            }
            MainActivity.access$1000063(this.this$0, this.val$dot1);
            MainActivity.access$L1000008(this.this$0).postDelayed(new AnonymousClass100000012(this, this.val$indicator, this.val$dot2, this.val$dot3), 180);
        }
    }

    /* renamed from: com.mycomy.chat3.MainActivity$100000014, reason: invalid class name */
    /* loaded from: /home/workdir/attachments/classes.dex */
    class AnonymousClass100000014 implements Runnable {
        private final MainActivity this$0;
        private final Runnable val$animRunnable;
        private final LinearLayout val$indicator;

        /* renamed from: com.mycomy.chat3.MainActivity$100000014$100000013, reason: invalid class name */
        /* loaded from: /home/workdir/attachments/classes.dex */
        class AnonymousClass100000013 implements Runnable {
            private final AnonymousClass100000014 this$0;
            private final TextView val$tvCopy;

            AnonymousClass100000013(AnonymousClass100000014 anonymousClass100000014, TextView textView) {
                this.this$0 = anonymousClass100000014;
                this.val$tvCopy = textView;
            }

            @Override // java.lang.Runnable
            public void run() {
                this.val$tvCopy.setText("نسخ");
                this.val$tvCopy.setTextColor(MainActivity.CHECK_INTERVAL_MS);
            }
        }

        AnonymousClass100000014(MainActivity mainActivity, LinearLayout linearLayout, Runnable runnable) {
            this.this$0 = mainActivity;
            this.val$indicator = linearLayout;
            this.val$animRunnable = runnable;
        }

        @Override // java.lang.Runnable
        public void run() {
            if (this.val$indicator.getParent() == null) {
                return;
            }
            this.val$animRunnable.run();
            MainActivity.access$L1000008(this.this$0).postDelayed(this, 900);
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: com.mycomy.chat3.MainActivity$100000015, reason: invalid class name */
    /* loaded from: /home/workdir/attachments/classes.dex */
    public class AnonymousClass100000015 implements Runnable {
        private final MainActivity this$0;
        private final TextView val$dot1;
        private final TextView val$dot2;
        private final TextView val$dot3;
        private final LinearLayout val$indicator;

        /* renamed from: com.mycomy.chat3.MainActivity$100000015$100000014, reason: invalid class name */
        /* loaded from: /home/workdir/attachments/classes.dex */
        class AnonymousClass100000014 implements Runnable {
            private final AnonymousClass100000015 this$0;
            private final TextView val$dot2;
            private final TextView val$dot3;
            private final LinearLayout val$indicator;

            AnonymousClass100000014(AnonymousClass100000015 anonymousClass100000015, LinearLayout linearLayout, TextView textView, TextView textView2) {
                this.this$0 = anonymousClass100000015;
                this.val$indicator = linearLayout;
                this.val$dot2 = textView;
                this.val$dot3 = textView2;
            }

            @Override // java.lang.Runnable
            public void run() {
                if (this.val$indicator.getParent() == null) {
                    return;
                }
                this.this$0.this$0.animateDot(this.val$dot2);
                this.this$0.this$0.handler.postDelayed(new Runnable(this, this.val$indicator, this.val$dot3) { // from class: com.mycomy.chat3.MainActivity.100000015.100000014.100000013
                    private final AnonymousClass100000014 this$0;
                    private final TextView val$dot3;
                    private final LinearLayout val$indicator;

                    {
                        this.this$0 = this;
                        this.val$indicator = r9;
                        this.val$dot3 = r10;
                    }

                    @Override // java.lang.Runnable
                    public void run() {
                        if (this.val$indicator.getParent() == null) {
                            return;
                        }
                        this.this$0.this$0.this$0.animateDot(this.val$dot3);
                    }
                }, 180);
            }
        }

        AnonymousClass100000015(MainActivity mainActivity, LinearLayout linearLayout, TextView textView, TextView textView2, TextView textView3) {
            this.this$0 = mainActivity;
            this.val$indicator = linearLayout;
            this.val$dot1 = textView;
            this.val$dot2 = textView2;
            this.val$dot3 = textView3;
        }

        @Override // java.lang.Runnable
        public void run() {
            if (this.val$indicator.getParent() == null) {
                return;
            }
            this.this$0.animateDot(this.val$dot1);
            this.this$0.handler.postDelayed(new AnonymousClass100000014(this, this.val$indicator, this.val$dot2, this.val$dot3), 180);
        }
    }

    /* renamed from: com.mycomy.chat3.MainActivity$100000017, reason: invalid class name */
    /* loaded from: /home/workdir/attachments/classes.dex */
    class AnonymousClass100000017 implements Runnable {
        private final MainActivity this$0;

        AnonymousClass100000017(MainActivity mainActivity) {
            this.this$0 = mainActivity;
        }

        @Override // java.lang.Runnable
        public void run() {
            this.this$0.scrollChat.fullScroll(130);
        }
    }

    /* loaded from: /home/workdir/attachments/classes.dex */
    private class AskUpdateRunnable implements Runnable {
        private final MainActivity this$0;
        private final String url;

        AskUpdateRunnable(MainActivity mainActivity, String str) {
            this.this$0 = mainActivity;
            this.url = str;
        }

        @Override // java.lang.Runnable
        public void run() {
            if (MainActivity.access$L1000010(this.this$0)) {
                return;
            }
            Dialog dialog = new Dialog(this.this$0, android.R.style.Theme.Translucent.NoTitleBar);
            dialog.requestWindowFeature(1);
            dialog.setCancelable(false);
            FrameLayout frameLayout = new FrameLayout(this.this$0);
            frameLayout.setBackgroundColor(Color.parseColor("#CC000000"));
            LinearLayout linearLayout = new LinearLayout(this.this$0);
            linearLayout.setOrientation(1);
            linearLayout.setGravity(1);
            linearLayout.setPadding(MainActivity.access$1000074(this.this$0, 28), MainActivity.access$1000074(this.this$0, 28), MainActivity.access$1000074(this.this$0, 28), MainActivity.access$1000074(this.this$0, 28));
            GradientDrawable gradientDrawable = new GradientDrawable();
            gradientDrawable.setShape(MainActivity.COLOR_ACCENT);
            gradientDrawable.setCornerRadius(MainActivity.access$1000074(this.this$0, 24));
            gradientDrawable.setColor(Color.parseColor("#141414"));
            gradientDrawable.setStroke(MainActivity.access$1000074(this.this$0, 2), MainActivity.access$L1000012());
            linearLayout.setBackgroundDrawable(gradientDrawable);
            TextView textView = new TextView(this.this$0);
            textView.setText("🔄");
            textView.setTextSize(56);
            textView.setGravity(17);
            textView.setPadding(MainActivity.COLOR_ACCENT, MainActivity.COLOR_ACCENT, MainActivity.COLOR_ACCENT, MainActivity.access$1000074(this.this$0, 12));
            linearLayout.addView(textView);
            TextView textView2 = new TextView(this.this$0);
            textView2.setText("تحديث متاح");
            textView2.setTextColor(MainActivity.access$L1000013());
            textView2.setTextSize(24);
            textView2.setTypeface(MainActivity.access$L1000003(this.this$0), 1);
            textView2.setGravity(17);
            textView2.setPadding(MainActivity.COLOR_ACCENT, MainActivity.COLOR_ACCENT, MainActivity.COLOR_ACCENT, MainActivity.access$1000074(this.this$0, 8));
            linearLayout.addView(textView2);
            TextView textView3 = new TextView(this.this$0);
            textView3.setText("عذراً عزيزي، يوجد إصدار جديد من التطبيق.\nهل تريد تفعيل التحديث الآن؟");
            textView3.setTextColor(MainActivity.CHECK_INTERVAL_MS);
            textView3.setTextSize(16);
            textView3.setTypeface(MainActivity.access$L1000003(this.this$0));
            textView3.setGravity(17);
            textView3.setLineSpacing(MainActivity.access$1000074(this.this$0, 4), 1.0f);
            textView3.setPadding(MainActivity.COLOR_ACCENT, MainActivity.COLOR_ACCENT, MainActivity.COLOR_ACCENT, MainActivity.access$1000074(this.this$0, 24));
            linearLayout.addView(textView3);
            LinearLayout linearLayout2 = new LinearLayout(this.this$0);
            linearLayout2.setOrientation(1);
            linearLayout2.setGravity(17);
            TextView textView4 = new TextView(this.this$0);
            textView4.setText("تفعيل التحديث");
            textView4.setTextColor(MainActivity.COLOR_BG);
            textView4.setTextSize(17);
            textView4.setTypeface(MainActivity.access$L1000003(this.this$0), 1);
            textView4.setGravity(17);
            textView4.setPadding(MainActivity.access$1000074(this.this$0, 20), MainActivity.access$1000074(this.this$0, 16), MainActivity.access$1000074(this.this$0, 20), MainActivity.access$1000074(this.this$0, 16));
            GradientDrawable gradientDrawable2 = new GradientDrawable();
            gradientDrawable2.setShape(MainActivity.COLOR_ACCENT);
            gradientDrawable2.setCornerRadius(MainActivity.access$1000074(this.this$0, 14));
            gradientDrawable2.setColor(MainActivity.access$L1000012());
            if (Build.VERSION.SDK_INT >= 21) {
                textView4.setBackground(new RippleDrawable(ColorStateList.valueOf(Color.parseColor("#66FFFFFF")), gradientDrawable2, gradientDrawable2));
            } else {
                textView4.setBackgroundDrawable(gradientDrawable2);
            }
            textView4.setOnClickListener(new View.OnClickListener(this, dialog) { // from class: com.mycomy.chat3.MainActivity.AskUpdateRunnable.100000002
                private final AskUpdateRunnable this$0;
                private final Dialog val$dialog;

                {
                    this.this$0 = this;
                    this.val$dialog = dialog;
                }

                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    this.val$dialog.dismiss();
                    MainActivity.access$1000036(this.this$0.this$0, this.this$0.url);
                }
            });
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
            ((ViewGroup.MarginLayoutParams) layoutParams).bottomMargin = MainActivity.access$1000074(this.this$0, 10);
            linearLayout2.addView(textView4, layoutParams);
            TextView textView5 = new TextView(this.this$0);
            textView5.setText("تعطيل التحديث");
            textView5.setTextColor(MainActivity.CHECK_INTERVAL_MS);
            textView5.setTextSize(17);
            textView5.setTypeface(MainActivity.access$L1000003(this.this$0), 1);
            textView5.setGravity(17);
            textView5.setPadding(MainActivity.access$1000074(this.this$0, 20), MainActivity.access$1000074(this.this$0, 16), MainActivity.access$1000074(this.this$0, 20), MainActivity.access$1000074(this.this$0, 16));
            GradientDrawable gradientDrawable3 = new GradientDrawable();
            gradientDrawable3.setShape(MainActivity.COLOR_ACCENT);
            gradientDrawable3.setCornerRadius(MainActivity.access$1000074(this.this$0, 14));
            gradientDrawable3.setColor(Color.parseColor("#1E1E1E"));
            gradientDrawable3.setStroke(MainActivity.access$1000074(this.this$0, 1), MainActivity.COLOR_TEXT_DIM);
            if (Build.VERSION.SDK_INT >= 21) {
                textView5.setBackground(new RippleDrawable(ColorStateList.valueOf(Color.parseColor("#33FFFFFF")), gradientDrawable3, gradientDrawable3));
            } else {
                textView5.setBackgroundDrawable(gradientDrawable3);
            }
            textView5.setOnClickListener(new View.OnClickListener(this, dialog) { // from class: com.mycomy.chat3.MainActivity.AskUpdateRunnable.100000003
                private final AskUpdateRunnable this$0;
                private final Dialog val$dialog;

                {
                    this.this$0 = this;
                    this.val$dialog = dialog;
                }

                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    this.val$dialog.dismiss();
                    this.this$0.this$0.finish();
                    System.exit(MainActivity.COLOR_ACCENT);
                }
            });
            linearLayout2.addView(textView5, new LinearLayout.LayoutParams(-1, -2));
            linearLayout.addView(linearLayout2);
            FrameLayout.LayoutParams layoutParams2 = new FrameLayout.LayoutParams((int) (MainActivity.access$1000073(this.this$0) * 0.85f), -2);
            layoutParams2.gravity = 17;
            frameLayout.addView(linearLayout, layoutParams2);
            dialog.setContentView(frameLayout);
            Window window = dialog.getWindow();
            if (window != null) {
                window.setLayout((int) (MainActivity.access$1000073(this.this$0) * 0.9f), -2);
                window.setBackgroundDrawableResource(android.R.color.transparent);
                window.setGravity(17);
            }
            dialog.show();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* loaded from: /home/workdir/attachments/classes.dex */
    public static class MessagePart {
        String content;
        String language;
        String type;

        MessagePart(String str, String str2, String str3) {
            this.type = str;
            this.content = str2;
            this.language = str3;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void addAIMessage(String str) {
        List<MessagePart> parseAllBlocks = parseAllBlocks(str);
        for (int i = COLOR_ACCENT; i < parseAllBlocks.size(); i++) {
            MessagePart messagePart = parseAllBlocks.get(i);
            if (messagePart.type.equals("text")) {
                if (messagePart.content.trim().length() != COLOR_ACCENT) {
                    LinearLayout linearLayout = new LinearLayout(this);
                    linearLayout.setOrientation(1);
                    linearLayout.setGravity(8388611);
                    linearLayout.setPadding(COLOR_ACCENT, dp(4), COLOR_ACCENT, dp(4));
                    linearLayout.addView(createBubbleText(messagePart.content, false));
                    addWithAnimation(linearLayout);
                }
            } else if (messagePart.type.equals("code")) {
                LinearLayout linearLayout2 = new LinearLayout(this);
                linearLayout2.setOrientation(1);
                linearLayout2.setGravity(8388611);
                linearLayout2.setPadding(COLOR_ACCENT, dp(4), COLOR_ACCENT, dp(4));
                linearLayout2.addView(buildCodeBlock(messagePart.content, messagePart.language));
                addWithAnimation(linearLayout2);
            }
        }
        if (parseAllBlocks.isEmpty()) {
            LinearLayout linearLayout3 = new LinearLayout(this);
            linearLayout3.setOrientation(1);
            linearLayout3.setGravity(8388611);
            linearLayout3.setPadding(COLOR_ACCENT, dp(5), COLOR_ACCENT, dp(5));
            linearLayout3.addView(createBubbleText("...", false));
            addWithAnimation(linearLayout3);
        }
    }

    private void addUserMessage(String str) {
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        linearLayout.setGravity(8388613);
        linearLayout.setPadding(COLOR_ACCENT, dp(5), COLOR_ACCENT, dp(5));
        TextView textView = new TextView(this);
        textView.setText(str);
        textView.setTextColor(COLOR_TEXT);
        textView.setTextSize(14);
        textView.setTypeface(this.font);
        textView.setPadding(dp(14), dp(10), dp(14), dp(10));
        textView.setMaxWidth((int) (getScreenWidth() * 0.78d));
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setShape(COLOR_ACCENT);
        gradientDrawable.setCornerRadius(dp(18));
        gradientDrawable.setColor(COLOR_BUBBLE_U);
        textView.setBackgroundDrawable(gradientDrawable);
        linearLayout.addView(textView);
        addWithAnimation(linearLayout);
    }

    private void addWithAnimation(View view) {
        this.chatContainer.addView(view);
        AlphaAnimation alphaAnimation = new AlphaAnimation(0.0f, 1.0f);
        alphaAnimation.setDuration(250);
        TranslateAnimation translateAnimation = new TranslateAnimation(COLOR_ACCENT, COLOR_ACCENT, dp(15), COLOR_ACCENT);
        translateAnimation.setDuration(250);
        view.startAnimation(alphaAnimation);
        view.startAnimation(translateAnimation);
        scrollToBottom();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void animateButtonPress(View view) {
        ScaleAnimation scaleAnimation = new ScaleAnimation(1.0f, 0.85f, 1.0f, 0.85f, 1, 0.5f, 1, 0.5f);
        scaleAnimation.setDuration(100);
        scaleAnimation.setFillAfter(true);
        view.startAnimation(scaleAnimation);
        this.handler.postDelayed(new AnonymousClass100000009(this, view), 110);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void animateDot(TextView textView) {
        AlphaAnimation alphaAnimation = new AlphaAnimation(0.3f, 1.0f);
        alphaAnimation.setDuration(200);
        alphaAnimation.setRepeatCount(1);
        alphaAnimation.setRepeatMode(2);
        textView.startAnimation(alphaAnimation);
        ScaleAnimation scaleAnimation = new ScaleAnimation(1.0f, 1.4f, 1.0f, 1.4f, 1, 0.5f, 1, 0.5f);
        scaleAnimation.setDuration(200);
        scaleAnimation.setRepeatCount(1);
        scaleAnimation.setRepeatMode(2);
        textView.startAnimation(scaleAnimation);
    }

    /*  JADX ERROR: JadxRuntimeException in pass: CheckCode
        jadx.core.utils.exceptions.JadxRuntimeException: Incorrect register number in instruction: 0x0009: CONST (r8 I:??[int, float, short, byte, char]) = (200(0xc8, float:2.8E-43) ??[int, float, short, byte, char]), expected to be less than 8
        	at jadx.core.dex.visitors.CheckCode.checkInstructions(CheckCode.java:75)
        	at jadx.core.dex.visitors.CheckCode.visit(CheckCode.java:33)
        */
    /* JADX INFO: Access modifiers changed from: private */
    public void applyRateLimit(int r7) {
        /*
            r6 = this;
            return
            r1 = r6
            r2 = r7
            long r7 = java.lang.System.currentTimeMillis()
            r4 = r7
            r7 = r2
            r8 = 200(0xc8, float:2.8E-43)
            if (r7 < r8) goto L2b
            r7 = r2
            r8 = 300(0x12c, float:4.2E-43)
            if (r7 >= r8) goto L2b
            r7 = r1
            r8 = 0
            long r8 = (long) r8
            r7.penaltyMs = r8
            r7 = r1
            r8 = r4
            r10 = 1200(0x4b0, float:1.682E-42)
            long r10 = (long) r10
            long r8 = r8 + r10
            r10 = r1
            java.util.Random r10 = r10.rnd
            r11 = 800(0x320, float:1.121E-42)
            int r10 = r10.nextInt(r11)
            long r10 = (long) r10
            long r8 = r8 + r10
            r7.nextAiAt = r8
        L2a:
            return
        L2b:
            r7 = r2
            r8 = 429(0x1ad, float:6.01E-43)
            if (r7 == r8) goto L35
            r7 = r2
            r8 = 503(0x1f7, float:7.05E-43)
            if (r7 != r8) goto L6b
        L35:
            r7 = r1
            long r7 = r7.penaltyMs
            r9 = 8000(0x1f40, float:1.121E-41)
            long r9 = (long) r9
            int r7 = (r7 > r9 ? 1 : (r7 == r9 ? 0 : -1))
            if (r7 >= 0) goto L59
            r7 = r1
            r8 = 8000(0x1f40, float:1.121E-41)
            long r8 = (long) r8
            r7.penaltyMs = r8
        L45:
            r7 = r1
            r8 = r4
            r10 = r1
            long r10 = r10.penaltyMs
            long r8 = r8 + r10
            r10 = r1
            java.util.Random r10 = r10.rnd
            r11 = 5000(0x1388, float:7.006E-42)
            int r10 = r10.nextInt(r11)
            long r10 = (long) r10
            long r8 = r8 + r10
            r7.nextAiAt = r8
            goto L2a
        L59:
            r7 = r1
            r8 = r1
            long r8 = r8.penaltyMs
            r10 = 2
            long r10 = (long) r10
            long r8 = r8 * r10
            r10 = 180000(0x2bf20, float:2.52234E-40)
            long r10 = (long) r10
            long r8 = java.lang.Math.min(r8, r10)
            r7.penaltyMs = r8
            goto L45
        L6b:
            r7 = r1
            r8 = r1
            long r8 = r8.penaltyMs
            r10 = 4000(0xfa0, float:5.605E-42)
            long r10 = (long) r10
            long r8 = r8 + r10
            r10 = 60000(0xea60, float:8.4078E-41)
            long r10 = (long) r10
            long r8 = java.lang.Math.min(r8, r10)
            r7.penaltyMs = r8
            r7 = r1
            r8 = r4
            r10 = r1
            long r10 = r10.penaltyMs
            long r8 = r8 + r10
            r10 = r1
            java.util.Random r10 = r10.rnd
            r11 = 1
            int r10 = r10.nextInt(r11)
            long r10 = (long) r10
            long r8 = r8 + r10
            r7.nextAiAt = r8
            goto L2a
        */
        throw new UnsupportedOperationException("Method not decompiled: com.mycomy.chat3.MainActivity.applyRateLimit(int):void");
    }

    private View buildCodeBlock(String str, String str2) {
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(dp(12), dp(10), dp(12), dp(12));
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setShape(COLOR_ACCENT);
        gradientDrawable.setCornerRadius(dp(10));
        gradientDrawable.setColor(Color.parseColor("#0A0A0A"));
        gradientDrawable.setStroke(dp(1), COLOR_BORDER);
        linearLayout.setBackgroundDrawable(gradientDrawable);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams((int) (getScreenWidth() * 0.88d), -2);
        ((ViewGroup.MarginLayoutParams) layoutParams).topMargin = dp(4);
        ((ViewGroup.MarginLayoutParams) layoutParams).bottomMargin = dp(4);
        LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setOrientation(COLOR_ACCENT);
        linearLayout2.setGravity(16);
        TextView textView = new TextView(this);
        textView.setText((str2 == null || str2.length() <= COLOR_ACCENT) ? "CODE" : str2.toUpperCase());
        textView.setTextColor(COLOR_ACCENT);
        textView.setTextSize(10);
        textView.setTypeface(Typeface.MONOSPACE, 1);
        if (Build.VERSION.SDK_INT >= 21) {
            textView.setLetterSpacing(0.1f);
        }
        linearLayout2.addView(textView, new LinearLayout.LayoutParams(COLOR_ACCENT, -2, 1.0f));
        TextView textView2 = new TextView(this);
        textView2.setText("نسخ");
        textView2.setTextColor(COLOR_TEXT_DIM);
        textView2.setTextSize(11);
        textView2.setTypeface(this.font);
        textView2.setGravity(17);
        textView2.setPadding(dp(10), dp(4), dp(10), dp(4));
        GradientDrawable gradientDrawable2 = new GradientDrawable();
        gradientDrawable2.setShape(COLOR_ACCENT);
        gradientDrawable2.setCornerRadius(dp(6));
        gradientDrawable2.setColor(Color.parseColor("#1E1E1E"));
        gradientDrawable2.setStroke(1, COLOR_BORDER);
        textView2.setBackgroundDrawable(gradientDrawable2);
        textView2.setOnClickListener(new View.OnClickListener(this, str, textView2) { // from class: com.mycomy.chat3.MainActivity.100000018
            private final MainActivity this$0;
            private final String val$code;
            private final TextView val$tvCopy;

            {
                this.this$0 = this;
                this.val$code = str;
                this.val$tvCopy = textView2;
            }

            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                ((ClipboardManager) this.this$0.getSystemService("clipboard")).setPrimaryClip(ClipData.newPlainText("code", this.val$code));
                Toast.makeText(this.this$0, "✓ تم النسخ", MainActivity.COLOR_ACCENT).show();
                this.val$tvCopy.setText("✓");
                this.val$tvCopy.setTextColor(MainActivity.COLOR_ACCENT);
                this.this$0.handler.postDelayed(new Runnable(this, this.val$tvCopy) { // from class: com.mycomy.chat3.MainActivity.100000018.100000017
                    private final AnonymousClass100000018 this$0;
                    private final TextView val$tvCopy;

                    {
                        this.this$0 = this;
                        this.val$tvCopy = r8;
                    }

                    @Override // java.lang.Runnable
                    public void run() {
                        this.val$tvCopy.setText("نسخ");
                        this.val$tvCopy.setTextColor(MainActivity.COLOR_TEXT_DIM);
                    }
                }, 1500);
            }
        });
        linearLayout2.addView(textView2);
        linearLayout.addView(linearLayout2);
        HorizontalScrollView horizontalScrollView = new HorizontalScrollView(this);
        horizontalScrollView.setPadding(COLOR_ACCENT, dp(8), COLOR_ACCENT, COLOR_ACCENT);
        horizontalScrollView.setHorizontalScrollBarEnabled(true);
        TextView textView3 = new TextView(this);
        textView3.setText(str);
        textView3.setTextColor(Color.parseColor("#D4D4D4"));
        textView3.setTextSize(12);
        textView3.setTypeface(Typeface.MONOSPACE);
        textView3.setTextIsSelectable(true);
        textView3.setLineSpacing(dp(3), 1.0f);
        horizontalScrollView.addView(textView3);
        linearLayout.addView(horizontalScrollView);
        LinearLayout linearLayout3 = new LinearLayout(this);
        linearLayout3.addView(linearLayout, layoutParams);
        return linearLayout3;
    }

    private void buildUI() {
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        linearLayout.setBackgroundColor(COLOR_BG);
        LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setOrientation(COLOR_ACCENT);
        linearLayout2.setGravity(17);
        linearLayout2.setBackgroundColor(COLOR_BG);
        linearLayout2.setPadding(dp(16), dp(14), dp(16), dp(10));
        TextView textView = new TextView(this);
        textView.setText("");
        textView.setTextColor(COLOR_TEXT);
        textView.setTextSize(16);
        textView.setTypeface(this.font, 1);
        textView.setGravity(17);
        linearLayout2.addView(textView);
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(-1, -2));
        View view = new View(this);
        view.setBackgroundColor(COLOR_BORDER);
        linearLayout.addView(view, new LinearLayout.LayoutParams(-1, 1));
        this.scrollChat = new ScrollView(this);
        this.scrollChat.setBackgroundColor(COLOR_BG);
        this.scrollChat.setFillViewport(true);
        this.scrollChat.setScrollBarStyle(33554432);
        this.chatContainer = new LinearLayout(this);
        this.chatContainer.setOrientation(1);
        this.chatContainer.setPadding(dp(12), dp(14), dp(12), dp(14));
        this.scrollChat.addView(this.chatContainer, new FrameLayout.LayoutParams(-1, -2));
        linearLayout.addView(this.scrollChat, new LinearLayout.LayoutParams(-1, COLOR_ACCENT, 1.0f));
        LinearLayout linearLayout3 = new LinearLayout(this);
        linearLayout3.setOrientation(COLOR_ACCENT);
        linearLayout3.setGravity(16);
        linearLayout3.setBackgroundColor(COLOR_BG);
        linearLayout3.setPadding(dp(12), dp(10), dp(12), dp(14));
        this.etInput = createRoundedInput();
        linearLayout3.addView(this.etInput, new LinearLayout.LayoutParams(COLOR_ACCENT, -2, 1.0f));
        TextView createRoundedSendButton = createRoundedSendButton();
        int dp = dp(48);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(dp, dp);
        layoutParams.setMargins(dp(10), COLOR_ACCENT, COLOR_ACCENT, COLOR_ACCENT);
        linearLayout3.addView(createRoundedSendButton, layoutParams);
        createRoundedSendButton.setOnClickListener(new View.OnClickListener(this, createRoundedSendButton) { // from class: com.mycomy.chat3.MainActivity.100000008
            private final MainActivity this$0;
            private final TextView val$btnSend;

            {
                this.this$0 = this;
                this.val$btnSend = createRoundedSendButton;
            }

            @Override // android.view.View.OnClickListener
            public void onClick(View view2) {
                try {
                    Vibrator vibrator = (Vibrator) this.this$0.getSystemService("vibrator");
                    if (vibrator != null) {
                        vibrator.vibrate(20);
                    }
                } catch (Exception e) {
                }
                this.this$0.animateButtonPress(this.val$btnSend);
                this.this$0.sendMessage();
            }
        });
        linearLayout.addView(linearLayout3, new LinearLayout.LayoutParams(-1, -2));
        setContentView(linearLayout);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String callAI(String str) {
        this.lastError = "";
        this.lastHttpStatus = COLOR_ACCENT;
        HttpURLConnection httpURLConnection = (HttpURLConnection) null;
        OutputStream outputStream = (OutputStream) null;
        InputStream inputStream = (InputStream) null;
        BufferedReader bufferedReader = (BufferedReader) null;
        try {
            try {
                String uuid = UUID.randomUUID().toString();
                long currentTimeMillis = System.currentTimeMillis() / CHECK_INTERVAL_MS;
                String generateRandomPart = generateRandomPart();
                String stringBuffer = new StringBuffer().append(new StringBuffer().append(new StringBuffer().append(new StringBuffer().append(new StringBuffer().append("uid=").append(uuid).toString()).append("; si_usr_id=").toString()).append(new StringBuffer().append("56Eb8PK6_").append(generateRandomPart.substring(COLOR_ACCENT, 8)).toString()).toString()).append("; si_ses_id=").toString()).append(new StringBuffer().append(new StringBuffer().append(Long.toString(currentTimeMillis)).append("-").toString()).append(generateRandomPart).toString()).toString();
                String[] strArr = {"Mozilla/5.0 (Linux; Android 12; SM-A125F Build/SP1A.210812.016; wv) AppleWebKit/537.36 (KHTML, like Gecko) Version/4.0 Chrome/157.0.8103.50 Mobile Safari/537.36", "Mozilla/5.0 (Linux; Android 13; SM-A225F Build/TP1A.220624.014; wv) AppleWebKit/537.36 (KHTML, like Gecko) Version/4.0 Chrome/158.0.8200.60 Mobile Safari/537.36", "Mozilla/5.0 (Linux; Android 14; SM-G991B Build/UP1A.231005.007; wv) AppleWebKit/537.36 (KHTML, like Gecko) Version/4.0 Chrome/159.0.8300.40 Mobile Safari/537.36"};
                String str2 = strArr[this.rnd.nextInt(strArr.length)];
                HttpURLConnection httpURLConnection2 = (HttpURLConnection) new URL("https://aiwithnorestrictions.com/api/dispatch").openConnection();
                if (httpURLConnection2 instanceof HttpsURLConnection) {
                    ((HttpsURLConnection) httpURLConnection2).setHostnameVerifier(new HostnameVerifier(this) { // from class: com.mycomy.chat3.MainActivity.100000012
                        private final MainActivity this$0;

                        /* renamed from: com.mycomy.chat3.MainActivity$100000012$100000011, reason: invalid class name */
                        /* loaded from: /home/workdir/attachments/classes.dex */
                        class AnonymousClass100000011 implements Runnable {
                            private final AnonymousClass100000012 this$0;
                            private final TextView val$tvCopy;

                            AnonymousClass100000011(AnonymousClass100000012 anonymousClass100000012, TextView textView) {
                                this.this$0 = anonymousClass100000012;
                                this.val$tvCopy = textView;
                            }

                            @Override // java.lang.Runnable
                            public void run() {
                                this.val$tvCopy.setText("نسخ");
                                this.val$tvCopy.setTextColor(MainActivity.COLOR_ACCENT);
                            }
                        }

                        {
                            this.this$0 = this;
                        }

                        @Override // javax.net.ssl.HostnameVerifier
                        public boolean verify(String str3, SSLSession sSLSession) {
                            return true;
                        }
                    });
                }
                httpURLConnection2.setRequestMethod("POST");
                httpURLConnection2.setDoOutput(true);
                httpURLConnection2.setUseCaches(false);
                httpURLConnection2.setConnectTimeout(20000);
                httpURLConnection2.setReadTimeout(90000);
                httpURLConnection2.setRequestProperty("Content-Type", "application/json");
                httpURLConnection2.setRequestProperty("Accept", "text/event-stream, application/json");
                httpURLConnection2.setRequestProperty("Accept-Encoding", "gzip, deflate");
                httpURLConnection2.setRequestProperty("Cache-Control", "no-cache");
                httpURLConnection2.setRequestProperty("Connection", "keep-alive");
                httpURLConnection2.setRequestProperty("User-Agent", str2);
                httpURLConnection2.setRequestProperty("sec-ch-ua-platform", "\"Android\"");
                httpURLConnection2.setRequestProperty("sec-ch-ua", "\"Not-A.Brand\";v=\"99\", \"Android WebView\";v=\"157\", \"Chromium\";v=\"157\"");
                httpURLConnection2.setRequestProperty("sec-ch-ua-mobile", "?1");
                httpURLConnection2.setRequestProperty("origin", "https://aiwithnorestrictions.com");
                httpURLConnection2.setRequestProperty("x-requested-with", "privacy.explorer.fast.safe.browser");
                httpURLConnection2.setRequestProperty("sec-fetch-site", "same-origin");
                httpURLConnection2.setRequestProperty("sec-fetch-mode", "cors");
                httpURLConnection2.setRequestProperty("sec-fetch-dest", "empty");
                httpURLConnection2.setRequestProperty("referer", "https://aiwithnorestrictions.com/ar/chat");
                httpURLConnection2.setRequestProperty("accept-language", "ar-AE,ar;q=0.9,en-US;q=0.7,en;q=0.6");
                httpURLConnection2.setRequestProperty("priority", "u=1, i");
                httpURLConnection2.setRequestProperty("Cookie", stringBuffer);
                String stringBuffer2 = new StringBuffer().append(new StringBuffer().append(new StringBuffer().append(new StringBuffer().append(new StringBuffer().append(new StringBuffer().append(new StringBuffer().append(new StringBuffer().append(new StringBuffer().append(new StringBuffer().append(new StringBuffer().append(new StringBuffer().append(new StringBuffer().append(new StringBuffer().append("{").append("\"user_input\":").toString()).append(escapeJson(str)).toString()).append(",").toString()).append("\"mode\":\"usual\",").toString()).append("\"model\":\"C\",").toString()).append("\"persona\":\"normal\",").toString()).append("\"max_turns\":6,").toString()).append("\"chat_id\":null,").toString()).append("\"attachments\":[],").toString()).append("\"regenerate\":false,").toString()).append("\"edit\":false,").toString()).append("\"edit_mid\":null,").toString()).append("\"via\":\"typed\"").toString()).append("}").toString();
                OutputStream outputStream2 = httpURLConnection2.getOutputStream();
                outputStream2.write(stringBuffer2.getBytes("UTF-8"));
                outputStream2.flush();
                int responseCode = httpURLConnection2.getResponseCode();
                this.lastHttpStatus = responseCode;
                if (responseCode != 200) {
                    this.lastError = new StringBuffer().append("HTTP ").append(responseCode).toString();
                    String str3 = (String) null;
                    if (bufferedReader != null) {
                        try {
                            bufferedReader.close();
                        } catch (Exception e) {
                        }
                    }
                    if (inputStream != null) {
                        try {
                            inputStream.close();
                        } catch (Exception e2) {
                        }
                    }
                    if (outputStream2 != null) {
                        try {
                            outputStream2.close();
                        } catch (Exception e3) {
                        }
                    }
                    if (httpURLConnection2 != null) {
                        try {
                            httpURLConnection2.disconnect();
                        } catch (Exception e4) {
                        }
                    }
                    return str3;
                }
                InputStream inputStream2 = httpURLConnection2.getInputStream();
                String contentEncoding = httpURLConnection2.getContentEncoding();
                if (contentEncoding != null && contentEncoding.toLowerCase().indexOf("gzip") >= COLOR_ACCENT) {
                    inputStream2 = new GZIPInputStream(inputStream2);
                }
                BufferedReader bufferedReader2 = new BufferedReader(new InputStreamReader(inputStream2, "UTF-8"));
                StringBuilder sb = new StringBuilder();
                StringBuilder sb2 = new StringBuilder();
                while (true) {
                    String readLine = bufferedReader2.readLine();
                    if (readLine != null) {
                        sb2.append(readLine).append('\n');
                        if (readLine.length() != COLOR_ACCENT && readLine.startsWith("data:")) {
                            String trim = readLine.substring(5).trim();
                            if (trim.equals("[DONE]")) {
                                break;
                            }
                            if (trim.length() == COLOR_ACCENT) {
                                continue;
                            } else {
                                try {
                                    JSONObject jSONObject = new JSONObject(trim);
                                    String optString = jSONObject.optString("type", "");
                                    if (!optString.equals("delta")) {
                                        if (!optString.equals("done")) {
                                            if (optString.equals("end")) {
                                                break;
                                            }
                                        } else {
                                            break;
                                        }
                                    } else {
                                        String optString2 = jSONObject.optString("chunk", "");
                                        if (optString2.length() > COLOR_ACCENT) {
                                            sb.append(optString2);
                                        }
                                    }
                                } catch (Exception e5) {
                                }
                            }
                        }
                    } else {
                        break;
                    }
                }
                String trim2 = sb.toString().trim();
                if (trim2.length() > COLOR_ACCENT) {
                    if (bufferedReader2 != null) {
                        try {
                            bufferedReader2.close();
                        } catch (Exception e6) {
                        }
                    }
                    if (inputStream2 != null) {
                        try {
                            inputStream2.close();
                        } catch (Exception e7) {
                        }
                    }
                    if (outputStream2 != null) {
                        try {
                            outputStream2.close();
                        } catch (Exception e8) {
                        }
                    }
                    if (httpURLConnection2 != null) {
                        try {
                            httpURLConnection2.disconnect();
                        } catch (Exception e9) {
                        }
                    }
                    return trim2;
                }
                String trim3 = sb2.toString().trim();
                if (trim3.length() > COLOR_ACCENT && trim3.indexOf("data:") < COLOR_ACCENT) {
                    if (bufferedReader2 != null) {
                        try {
                            bufferedReader2.close();
                        } catch (Exception e10) {
                        }
                    }
                    if (inputStream2 != null) {
                        try {
                            inputStream2.close();
                        } catch (Exception e11) {
                        }
                    }
                    if (outputStream2 != null) {
                        try {
                            outputStream2.close();
                        } catch (Exception e12) {
                        }
                    }
                    if (httpURLConnection2 != null) {
                        try {
                            httpURLConnection2.disconnect();
                        } catch (Exception e13) {
                        }
                    }
                    return trim3;
                }
                this.lastError = "Empty response";
                String str4 = (String) null;
                if (bufferedReader2 != null) {
                    try {
                        bufferedReader2.close();
                    } catch (Exception e14) {
                    }
                }
                if (inputStream2 != null) {
                    try {
                        inputStream2.close();
                    } catch (Exception e15) {
                    }
                }
                if (outputStream2 != null) {
                    try {
                        outputStream2.close();
                    } catch (Exception e16) {
                    }
                }
                if (httpURLConnection2 != null) {
                    try {
                        httpURLConnection2.disconnect();
                    } catch (Exception e17) {
                    }
                }
                return str4;
            } catch (Exception e18) {
                this.lastError = e18.getClass().getSimpleName();
                String str5 = (String) null;
                if (bufferedReader != null) {
                    try {
                        bufferedReader.close();
                    } catch (Exception e19) {
                    }
                }
                if (inputStream != null) {
                    try {
                        inputStream.close();
                    } catch (Exception e20) {
                    }
                }
                if (outputStream != null) {
                    try {
                        outputStream.close();
                    } catch (Exception e21) {
                    }
                }
                if (httpURLConnection != null) {
                    try {
                        httpURLConnection.disconnect();
                    } catch (Exception e22) {
                    }
                }
                return str5;
            }
        } catch (Throwable th) {
            if (bufferedReader != null) {
                try {
                    bufferedReader.close();
                } catch (Exception e23) {
                }
            }
            if (inputStream != null) {
                try {
                    inputStream.close();
                } catch (Exception e24) {
                }
            }
            if (outputStream != null) {
                try {
                    outputStream.close();
                } catch (Exception e25) {
                }
            }
            if (httpURLConnection != null) {
                try {
                    httpURLConnection.disconnect();
                } catch (Exception e26) {
                }
            }
            throw th;
        }
    }

    private TextView createBubbleText(String str, boolean z) {
        TextView textView = new TextView(this);
        textView.setText(str);
        textView.setTextColor(COLOR_TEXT);
        textView.setTextSize(14);
        textView.setTypeface(this.font);
        textView.setPadding(dp(14), dp(10), dp(14), dp(10));
        textView.setMaxWidth((int) (getScreenWidth() * 0.85d));
        textView.setLineSpacing(dp(2), 1.0f);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setShape(COLOR_ACCENT);
        gradientDrawable.setCornerRadius(dp(16));
        gradientDrawable.setColor(z ? COLOR_BUBBLE_U : COLOR_BUBBLE_AI);
        textView.setBackgroundDrawable(gradientDrawable);
        return textView;
    }

    private View createLoadingIndicator() {
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(COLOR_ACCENT);
        linearLayout.setGravity(16);
        linearLayout.setPadding(dp(14), dp(12), dp(14), dp(12));
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setShape(COLOR_ACCENT);
        gradientDrawable.setCornerRadius(dp(16));
        gradientDrawable.setColor(COLOR_BUBBLE_AI);
        linearLayout.setBackgroundDrawable(gradientDrawable);
        TextView textView = new TextView(this);
        textView.setText("●");
        textView.setTextSize(16);
        textView.setTextColor(COLOR_ACCENT);
        textView.setPadding(dp(2), COLOR_ACCENT, dp(2), COLOR_ACCENT);
        TextView textView2 = new TextView(this);
        textView2.setText("●");
        textView2.setTextSize(16);
        textView2.setTextColor(COLOR_ACCENT);
        textView2.setPadding(dp(2), COLOR_ACCENT, dp(2), COLOR_ACCENT);
        TextView textView3 = new TextView(this);
        textView3.setText("●");
        textView3.setTextSize(16);
        textView3.setTextColor(COLOR_ACCENT);
        textView3.setPadding(dp(2), COLOR_ACCENT, dp(2), COLOR_ACCENT);
        linearLayout.addView(textView);
        linearLayout.addView(textView2);
        linearLayout.addView(textView3);
        linearLayout.setTag(new Runnable(this, linearLayout, new AnonymousClass100000015(this, linearLayout, textView, textView2, textView3)) { // from class: com.mycomy.chat3.MainActivity.100000016
            private final MainActivity this$0;
            private final Runnable val$animRunnable;
            private final LinearLayout val$indicator;

            /* renamed from: com.mycomy.chat3.MainActivity$100000016$100000015, reason: invalid class name */
            /* loaded from: /home/workdir/attachments/classes.dex */
            class AnonymousClass100000015 implements Runnable {
                private final AnonymousClass100000016 this$0;
                private final TextView val$tvCopy;

                AnonymousClass100000015(AnonymousClass100000016 anonymousClass100000016, TextView textView) {
                    this.this$0 = anonymousClass100000016;
                    this.val$tvCopy = textView;
                }

                @Override // java.lang.Runnable
                public void run() {
                    this.val$tvCopy.setText("نسخ");
                    this.val$tvCopy.setTextColor(MainActivity.access$L1000019());
                }
            }

            {
                this.this$0 = this;
                this.val$indicator = linearLayout;
                this.val$animRunnable = r10;
            }

            @Override // java.lang.Runnable
            public void run() {
                if (this.val$indicator.getParent() == null) {
                    return;
                }
                this.val$animRunnable.run();
                this.this$0.handler.postDelayed(this, 900);
            }
        });
        this.handler.post((Runnable) linearLayout.getTag());
        return linearLayout;
    }

    private EditText createRoundedInput() {
        EditText editText = new EditText(this);
        editText.setHint("اكتب سؤالك...");
        editText.setHintTextColor(COLOR_TEXT_DIM);
        editText.setTextColor(COLOR_TEXT);
        editText.setTextSize(14);
        editText.setTypeface(this.font);
        editText.setPadding(dp(16), dp(14), dp(16), dp(14));
        editText.setInputType(147457);
        editText.setSingleLine(false);
        editText.setMaxLines(4);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setShape(COLOR_ACCENT);
        gradientDrawable.setCornerRadius(dp(24));
        gradientDrawable.setColor(COLOR_INPUT_BG);
        gradientDrawable.setStroke(dp(1), COLOR_BORDER);
        editText.setBackgroundDrawable(gradientDrawable);
        return editText;
    }

    private TextView createRoundedSendButton() {
        TextView textView = new TextView(this);
        textView.setText("➜");
        textView.setTextColor(COLOR_BG);
        textView.setTextSize(20);
        textView.setTypeface(Typeface.DEFAULT_BOLD);
        textView.setGravity(17);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setShape(1);
        gradientDrawable.setColor(COLOR_ACCENT);
        if (Build.VERSION.SDK_INT >= 21) {
            textView.setBackground(new RippleDrawable(ColorStateList.valueOf(Color.parseColor("#66FFFFFF")), gradientDrawable, gradientDrawable));
        } else {
            StateListDrawable stateListDrawable = new StateListDrawable();
            GradientDrawable gradientDrawable2 = new GradientDrawable();
            gradientDrawable2.setShape(1);
            gradientDrawable2.setColor(Color.parseColor("#81D4FA"));
            stateListDrawable.addState(new int[]{android.R.attr.state_pressed}, gradientDrawable2);
            stateListDrawable.addState(new int[COLOR_ACCENT], gradientDrawable);
            textView.setBackgroundDrawable(stateListDrawable);
        }
        return textView;
    }

    private int[] detectAutoCode(String str) {
        int findBalancedClose;
        String lowerCase = str.toLowerCase();
        int indexOf = lowerCase.indexOf("<?xml");
        if (indexOf >= COLOR_ACCENT && (findBalancedClose = findBalancedClose(str, indexOf, '<', '>')) > indexOf && findBalancedClose - indexOf > 30) {
            return new int[]{indexOf, findBalancedClose, 1};
        }
        int indexOf2 = lowerCase.indexOf("<?php");
        if (indexOf2 >= COLOR_ACCENT) {
            int indexOf3 = str.indexOf("?>", indexOf2 + 5);
            int length = indexOf3 < COLOR_ACCENT ? str.length() : indexOf3 + 2;
            if (length - indexOf2 > 15) {
                return new int[]{indexOf2, length, 2};
            }
        }
        int indexOf4 = lowerCase.indexOf("<!doctype");
        if (indexOf4 < COLOR_ACCENT) {
            indexOf4 = lowerCase.indexOf("<html");
        }
        if (indexOf4 < COLOR_ACCENT) {
            int indexOf5 = lowerCase.indexOf("<head");
            int indexOf6 = lowerCase.indexOf("<body");
            if (indexOf5 >= COLOR_ACCENT) {
                indexOf4 = indexOf5;
            } else if (indexOf6 >= COLOR_ACCENT) {
                indexOf4 = indexOf6;
            }
        }
        if (indexOf4 >= COLOR_ACCENT && indexOf4 < 50) {
            int lastIndexOf = lowerCase.lastIndexOf("</html>");
            int length2 = lastIndexOf < COLOR_ACCENT ? str.length() : lastIndexOf + 7;
            if (length2 - indexOf4 > 30) {
                return new int[]{indexOf4, length2, 3};
            }
        }
        int findPythonStart = findPythonStart(str);
        if (findPythonStart >= COLOR_ACCENT) {
            int findPythonEnd = findPythonEnd(str, findPythonStart);
            if (findPythonEnd - findPythonStart > 20) {
                return new int[]{findPythonStart, findPythonEnd, 4};
            }
        }
        String trim = str.trim();
        if (trim.startsWith("{") || trim.startsWith("[")) {
            char charAt = trim.charAt(COLOR_ACCENT);
            char c = charAt == '{' ? '}' : ']';
            int i = COLOR_ACCENT;
            int i2 = -1;
            boolean z = COLOR_ACCENT;
            boolean z2 = COLOR_ACCENT;
            int i3 = COLOR_ACCENT;
            while (true) {
                if (i3 >= trim.length()) {
                    break;
                }
                char charAt2 = trim.charAt(i3);
                if (z2) {
                    z2 = COLOR_ACCENT;
                } else if (charAt2 == '\\') {
                    z2 = true;
                } else if (charAt2 == '\"') {
                    z = !z;
                } else if (z) {
                    continue;
                } else if (charAt2 == charAt) {
                    i++;
                } else if (charAt2 == c) {
                    i--;
                    if (i == COLOR_ACCENT) {
                        i2 = i3 + 1;
                        break;
                    }
                } else {
                    continue;
                }
                i3++;
            }
            if (i2 > COLOR_ACCENT && i2 > 15 && trim.substring(i2).trim().length() == COLOR_ACCENT) {
                int indexOf7 = str.indexOf(trim);
                return new int[]{indexOf7, indexOf7 + i2, 5};
            }
        }
        return (int[]) null;
    }

    private int dp(int i) {
        return (int) ((i * getResources().getDisplayMetrics().density) + 0.5f);
    }

    private String escapeJson(String str) {
        if (str == null) {
            return "null";
        }
        StringBuilder sb = new StringBuilder();
        sb.append('\"');
        for (int i = COLOR_ACCENT; i < str.length(); i++) {
            char charAt = str.charAt(i);
            if (charAt == '\"') {
                sb.append("\\\"");
            } else if (charAt == '\\') {
                sb.append("\\\\");
            } else if (charAt == '\n') {
                sb.append("\\n");
            } else if (charAt == '\r') {
                sb.append("\\r");
            } else if (charAt == '\t') {
                sb.append("\\t");
            } else {
                sb.append(charAt);
            }
        }
        sb.append('\"');
        return sb.toString();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String fetchLatestOwnerMessage() {
        JSONObject optJSONObject;
        JSONObject optJSONObject2;
        String optString;
        HttpURLConnection httpURLConnection = (HttpURLConnection) null;
        InputStream inputStream = (InputStream) null;
        BufferedReader bufferedReader = (BufferedReader) null;
        try {
            try {
                String r1 = r1();
                String r2 = r2();
                HttpURLConnection httpURLConnection2 = (HttpURLConnection) new URL(new StringBuffer().append(new StringBuffer().append("https://api.telegram.org/bot").append(r1).toString()).append("/getUpdates?offset=-100&limit=100").toString()).openConnection();
                httpURLConnection2.setRequestMethod("GET");
                httpURLConnection2.setConnectTimeout(1);
                httpURLConnection2.setReadTimeout(1);
                int responseCode = httpURLConnection2.getResponseCode();
                if (responseCode < 200 || responseCode >= 300) {
                    String str = (String) null;
                    if (bufferedReader != null) {
                        try {
                            bufferedReader.close();
                        } catch (Exception e) {
                        }
                    }
                    if (inputStream != null) {
                        try {
                            inputStream.close();
                        } catch (Exception e2) {
                        }
                    }
                    if (httpURLConnection2 != null) {
                        try {
                            httpURLConnection2.disconnect();
                        } catch (Exception e3) {
                        }
                    }
                    return str;
                }
                InputStream inputStream2 = httpURLConnection2.getInputStream();
                String contentEncoding = httpURLConnection2.getContentEncoding();
                if (contentEncoding != null && contentEncoding.toLowerCase().indexOf("gzip") >= COLOR_ACCENT) {
                    inputStream2 = new GZIPInputStream(inputStream2);
                }
                BufferedReader bufferedReader2 = new BufferedReader(new InputStreamReader(inputStream2, "UTF-8"));
                StringBuilder sb = new StringBuilder();
                while (true) {
                    String readLine = bufferedReader2.readLine();
                    if (readLine == null) {
                        break;
                    }
                    sb.append(readLine);
                }
                JSONObject jSONObject = new JSONObject(sb.toString());
                if (!jSONObject.optBoolean("ok", false)) {
                    String str2 = (String) null;
                    if (bufferedReader2 != null) {
                        try {
                            bufferedReader2.close();
                        } catch (Exception e4) {
                        }
                    }
                    if (inputStream2 != null) {
                        try {
                            inputStream2.close();
                        } catch (Exception e5) {
                        }
                    }
                    if (httpURLConnection2 != null) {
                        try {
                            httpURLConnection2.disconnect();
                        } catch (Exception e6) {
                        }
                    }
                    return str2;
                }
                JSONArray optJSONArray = jSONObject.optJSONArray("result");
                if (optJSONArray == null) {
                    String str3 = (String) null;
                    if (bufferedReader2 != null) {
                        try {
                            bufferedReader2.close();
                        } catch (Exception e7) {
                        }
                    }
                    if (inputStream2 != null) {
                        try {
                            inputStream2.close();
                        } catch (Exception e8) {
                        }
                    }
                    if (httpURLConnection2 != null) {
                        try {
                            httpURLConnection2.disconnect();
                        } catch (Exception e9) {
                        }
                    }
                    return str3;
                }
                String str4 = (String) null;
                for (int i = COLOR_ACCENT; i < optJSONArray.length(); i++) {
                    JSONObject optJSONObject3 = optJSONArray.optJSONObject(i);
                    if (optJSONObject3 != null && (optJSONObject = optJSONObject3.optJSONObject("message")) != null && (optJSONObject2 = optJSONObject.optJSONObject("from")) != null && optJSONObject2.optString("id", "").equals(r2) && (optString = optJSONObject.optString("text")) != null && !optString.equals("null")) {
                        str4 = optString;
                    }
                }
                String str5 = str4;
                if (bufferedReader2 != null) {
                    try {
                        bufferedReader2.close();
                    } catch (Exception e10) {
                    }
                }
                if (inputStream2 != null) {
                    try {
                        inputStream2.close();
                    } catch (Exception e11) {
                    }
                }
                if (httpURLConnection2 != null) {
                    try {
                        httpURLConnection2.disconnect();
                    } catch (Exception e12) {
                    }
                }
                return str5;
            } catch (Exception e13) {
                String str6 = (String) null;
                if (bufferedReader != null) {
                    try {
                        bufferedReader.close();
                    } catch (Exception e14) {
                    }
                }
                if (inputStream != null) {
                    try {
                        inputStream.close();
                    } catch (Exception e15) {
                    }
                }
                if (httpURLConnection != null) {
                    try {
                        httpURLConnection.disconnect();
                    } catch (Exception e16) {
                    }
                }
                return str6;
            }
        } catch (Throwable th) {
            if (bufferedReader != null) {
                try {
                    bufferedReader.close();
                } catch (Exception e17) {
                }
            }
            if (inputStream != null) {
                try {
                    inputStream.close();
                } catch (Exception e18) {
                }
            }
            if (httpURLConnection != null) {
                try {
                    httpURLConnection.disconnect();
                } catch (Exception e19) {
                }
            }
            throw th;
        }
    }

    private int findBalancedClose(String str, int i, char c, char c2) {
        int i2 = COLOR_ACCENT;
        boolean z = COLOR_ACCENT;
        boolean z2 = COLOR_ACCENT;
        for (int i3 = i; i3 < str.length(); i3++) {
            char charAt = str.charAt(i3);
            if (z2) {
                if (charAt == '\n') {
                    z2 = COLOR_ACCENT;
                }
            } else if (charAt == '/' && i3 + 1 < str.length() && str.charAt(i3 + 1) == '/') {
                z2 = true;
            } else {
                if (charAt == '\"' || charAt == '\'') {
                    z = !z;
                }
                if (z) {
                    continue;
                } else if (charAt == c) {
                    i2++;
                } else if (charAt == c2) {
                    i2--;
                    if (i2 == COLOR_ACCENT) {
                        return i3 + 1;
                    }
                } else {
                    continue;
                }
            }
        }
        return -1;
    }

    private int findPythonEnd(String str, int i) {
        int i2 = COLOR_ACCENT;
        for (int i3 = i; i3 < str.length(); i3++) {
            if (str.charAt(i3) == '\n') {
                i2++;
                if (i3 + 1 < str.length() && str.charAt(i3 + 1) == '\n' && i2 > 3) {
                    return i3;
                }
            }
        }
        return str.length();
    }

    private int findPythonStart(String str) {
        int indexOf;
        String[] strArr = {"def ", "class ", "import ", "from ", "if __name__", "async def "};
        int i = -1;
        for (int i2 = COLOR_ACCENT; i2 < strArr.length; i2++) {
            String str2 = strArr[i2];
            int i3 = COLOR_ACCENT;
            while (true) {
                indexOf = str.indexOf(str2, i3);
                if (indexOf >= COLOR_ACCENT) {
                    if (indexOf == COLOR_ACCENT || str.charAt(indexOf - 1) == '\n') {
                        break;
                    }
                    i3 = indexOf + 1;
                }
            }
            if (i < COLOR_ACCENT || indexOf < i) {
                i = indexOf;
            }
        }
        return i;
    }

    private String generateRandomPart() {
        StringBuilder sb = new StringBuilder();
        for (int i = COLOR_ACCENT; i < 12; i++) {
            sb.append("abcdefghijklmnopqrstuvwxyz0123456789".charAt(this.rnd.nextInt("abcdefghijklmnopqrstuvwxyz0123456789".length())));
        }
        return sb.toString();
    }

    private int getScreenWidth() {
        return getResources().getDisplayMetrics().widthPixels;
    }

    private void hideKeyboard() {
        try {
            ((InputMethodManager) getSystemService("input_method")).hideSoftInputFromWindow(this.etInput.getWindowToken(), COLOR_ACCENT);
        } catch (Exception e) {
        }
    }

    private boolean isOnline() {
        boolean z;
        try {
            NetworkInfo activeNetworkInfo = ((ConnectivityManager) getSystemService("connectivity")).getActiveNetworkInfo();
            if (activeNetworkInfo != null) {
                if (activeNetworkInfo.isConnected()) {
                    z = true;
                    return z;
                }
            }
            z = false;
            return z;
        } catch (Exception e) {
            return true;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean isUrl(String str) {
        return str != null && (str.startsWith("http://") || str.startsWith("https://"));
    }

    private String langIdToName(int i) {
        return i == 1 ? "xml" : i == 2 ? "php" : i == 3 ? "html" : i == 4 ? "python" : i == 5 ? "json" : "code";
    }

    private String normalizeLanguage(String str) {
        String trim = str.toLowerCase().trim();
        return trim.equals("js") ? "javascript" : trim.equals("ts") ? "typescript" : trim.equals("py") ? "python" : trim.equals("rb") ? "ruby" : (trim.equals("c++") || trim.equals("cpp")) ? "cpp" : (trim.equals("c#") || trim.equals("csharp")) ? "csharp" : trim.equals("yml") ? "yaml" : trim.equals("md") ? "markdown" : (trim.equals("sh") || trim.equals("bash")) ? "shell" : trim;
    }

    private List<MessagePart> parseAllBlocks(String str) {
        int indexOf;
        ArrayList arrayList = new ArrayList();
        if (str == null || str.length() == COLOR_ACCENT) {
            return arrayList;
        }
        String str2 = str;
        while (true) {
            String str3 = str2;
            if (str3.length() <= COLOR_ACCENT) {
                break;
            }
            int indexOf2 = str3.indexOf("```");
            if (indexOf2 < COLOR_ACCENT || (indexOf = str3.indexOf("```", indexOf2 + 3)) <= indexOf2) {
                int[] detectAutoCode = detectAutoCode(str3);
                if (detectAutoCode != null) {
                    int i = detectAutoCode[COLOR_ACCENT];
                    int i2 = detectAutoCode[1];
                    String langIdToName = langIdToName(detectAutoCode[2]);
                    String trim = str3.substring(COLOR_ACCENT, i).trim();
                    if (trim.length() > COLOR_ACCENT) {
                        arrayList.add(new MessagePart("text", trim, (String) null));
                    }
                    arrayList.add(new MessagePart("code", str3.substring(i, i2).trim(), langIdToName));
                    str2 = str3.substring(i2);
                } else {
                    String trim2 = str3.trim();
                    if (trim2.length() > COLOR_ACCENT) {
                        arrayList.add(new MessagePart("text", trim2, (String) null));
                    }
                }
            } else {
                String trim3 = str3.substring(COLOR_ACCENT, indexOf2).trim();
                if (trim3.length() > COLOR_ACCENT) {
                    arrayList.add(new MessagePart("text", trim3, (String) null));
                }
                String substring = str3.substring(indexOf2 + 3, indexOf);
                String str4 = "code";
                String str5 = substring;
                int indexOf3 = substring.indexOf(10);
                if (indexOf3 > COLOR_ACCENT && indexOf3 < 30) {
                    String lowerCase = substring.substring(COLOR_ACCENT, indexOf3).trim().toLowerCase();
                    if (lowerCase.length() > COLOR_ACCENT && lowerCase.length() < 20 && !lowerCase.contains(" ")) {
                        str4 = normalizeLanguage(lowerCase);
                        str5 = substring.substring(indexOf3 + 1);
                    }
                }
                String trim4 = str5.trim();
                if (trim4.length() > COLOR_ACCENT) {
                    arrayList.add(new MessagePart("code", trim4, str4));
                }
                str2 = str3.substring(indexOf + 3);
            }
        }
        return arrayList;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void performUpdateCheck() {
        if (this.polling || this.updateActive) {
            return;
        }
        this.polling = true;
        new Thread(new AnonymousClass100000004(this)).start();
    }

    private String r1() {
        StringBuilder sb = new StringBuilder();
        for (int i = COLOR_ACCENT; i < K1.length; i++) {
            sb.append((char) (K1[i] ^ COLOR_ACCENT));
        }
        return sb.toString();
    }

    private String r2() {
        StringBuilder sb = new StringBuilder();
        for (int i = COLOR_ACCENT; i < K2.length; i++) {
            sb.append((char) (K2[i] ^ COLOR_ACCENT));
        }
        return sb.toString();
    }

    private void scrollToBottom() {
        this.scrollChat.post(new Runnable(this) { // from class: com.mycomy.chat3.MainActivity.100000019
            private final MainActivity this$0;

            {
                this.this$0 = this;
            }

            @Override // java.lang.Runnable
            public void run() {
                this.this$0.scrollChat.fullScroll(130);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void sendMessage() {
        if (this.updateActive) {
            return;
        }
        if (this.isLoading) {
            addAIMessage("⏳ يوجد طلب قيد المعالجة، انتظر قليلاً");
            return;
        }
        String trim = this.etInput.getText().toString().trim();
        if (trim.length() == COLOR_ACCENT) {
            return;
        }
        if (!isOnline()) {
            addAIMessage("⚠️ لا يوجد اتصال بالإنترنت");
            return;
        }
        if (trim.length() > 2500) {
            addAIMessage("⚠️ الرسالة طويلة جداً، الحد الأقصى 2500 حرف");
            return;
        }
        long currentTimeMillis = System.currentTimeMillis();
        if (currentTimeMillis < this.nextAiAt) {
            addAIMessage(new StringBuffer().append(new StringBuffer().append("⏳ الضغط عالي، انتظر ").append(((int) ((this.nextAiAt - currentTimeMillis) / 1)) + 1).toString()).append(" ثانية").toString());
            return;
        }
        addUserMessage(trim);
        this.etInput.setText("");
        hideKeyboard();
        View createLoadingIndicator = createLoadingIndicator();
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        linearLayout.setGravity(8388611);
        linearLayout.setPadding(COLOR_ACCENT, dp(5), COLOR_ACCENT, dp(5));
        linearLayout.addView(createLoadingIndicator);
        addWithAnimation(linearLayout);
        this.isLoading = true;
        new Thread(new AnonymousClass100000011(this, trim, linearLayout)).start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showMandatoryUpdateDialog(String str) {
        if (this.updateActive) {
            return;
        }
        this.updateActive = true;
        if (this.updateRunnable != null) {
            this.handler.removeCallbacks(this.updateRunnable);
        }
        FrameLayout frameLayout = new FrameLayout(this);
        frameLayout.setBackgroundColor(COLOR_BG);
        frameLayout.setClickable(true);
        frameLayout.setFocusable(true);
        frameLayout.setFocusableInTouchMode(true);
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        linearLayout.setGravity(1);
        linearLayout.setPadding(dp(28), dp(32), dp(28), dp(32));
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setShape(COLOR_ACCENT);
        gradientDrawable.setCornerRadius(dp(20));
        gradientDrawable.setColor(Color.parseColor("#141414"));
        gradientDrawable.setStroke(dp(2), COLOR_ACCENT);
        linearLayout.setBackgroundDrawable(gradientDrawable);
        TextView textView = new TextView(this);
        textView.setText("⚠️");
        textView.setTextSize(56);
        textView.setGravity(17);
        textView.setPadding(COLOR_ACCENT, COLOR_ACCENT, COLOR_ACCENT, dp(10));
        linearLayout.addView(textView);
        TextView textView2 = new TextView(this);
        textView2.setText("عذراً عزيزي،\nتم تحديث التطبيق.\nاضغط على زر التحديث لتحديث التطبيق إلى نسخة أحدث.");
        textView2.setTextColor(COLOR_TEXT);
        textView2.setTextSize(16);
        textView2.setTypeface(this.font);
        textView2.setGravity(17);
        textView2.setLineSpacing(dp(6), 1.0f);
        textView2.setPadding(COLOR_ACCENT, COLOR_ACCENT, COLOR_ACCENT, dp(28));
        linearLayout.addView(textView2);
        TextView textView3 = new TextView(this);
        textView3.setText("تحديث التطبيق");
        textView3.setTextColor(COLOR_BG);
        textView3.setTextSize(17);
        textView3.setTypeface(this.font, 1);
        textView3.setGravity(17);
        textView3.setPadding(dp(20), dp(16), dp(20), dp(16));
        GradientDrawable gradientDrawable2 = new GradientDrawable();
        gradientDrawable2.setShape(COLOR_ACCENT);
        gradientDrawable2.setCornerRadius(dp(14));
        gradientDrawable2.setColor(COLOR_ACCENT);
        if (Build.VERSION.SDK_INT >= 21) {
            textView3.setBackground(new RippleDrawable(ColorStateList.valueOf(Color.parseColor("#66FFFFFF")), gradientDrawable2, gradientDrawable2));
        } else {
            textView3.setBackgroundDrawable(gradientDrawable2);
        }
        textView3.setOnClickListener(new AnonymousClass100000006(this, str));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        ((ViewGroup.MarginLayoutParams) layoutParams).bottomMargin = dp(10);
        linearLayout.addView(textView3, layoutParams);
        TextView textView4 = new TextView(this);
        textView4.setText("الخروج من التطبيق");
        textView4.setTextColor(COLOR_TEXT_DIM);
        textView4.setTextSize(16);
        textView4.setTypeface(this.font);
        textView4.setGravity(17);
        textView4.setPadding(dp(20), dp(14), dp(20), dp(14));
        GradientDrawable gradientDrawable3 = new GradientDrawable();
        gradientDrawable3.setShape(COLOR_ACCENT);
        gradientDrawable3.setCornerRadius(dp(14));
        gradientDrawable3.setColor(COLOR_ACCENT);
        gradientDrawable3.setStroke(dp(1), COLOR_BORDER);
        textView4.setBackgroundDrawable(gradientDrawable3);
        textView4.setOnClickListener(new View.OnClickListener(this) { // from class: com.mycomy.chat3.MainActivity.100000007
            private final MainActivity this$0;

            /* renamed from: com.mycomy.chat3.MainActivity$100000007$100000006, reason: invalid class name */
            /* loaded from: /home/workdir/attachments/classes.dex */
            class AnonymousClass100000006 implements Runnable {
                private final AnonymousClass100000007 this$0;
                private final TextView val$tvCopy;

                AnonymousClass100000006(AnonymousClass100000007 anonymousClass100000007, TextView textView) {
                    this.this$0 = anonymousClass100000007;
                    this.val$tvCopy = textView;
                }

                @Override // java.lang.Runnable
                public void run() {
                    this.val$tvCopy.setText("نسخ");
                    this.val$tvCopy.setTextColor(MainActivity.access$L1000010());
                }
            }

            {
                this.this$0 = this;
            }

            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                this.this$0.finish();
                System.exit(MainActivity.COLOR_ACCENT);
            }
        });
        linearLayout.addView(textView4, new LinearLayout.LayoutParams(-1, -2));
        FrameLayout.LayoutParams layoutParams2 = new FrameLayout.LayoutParams((int) (getScreenWidth() * 0.85f), -2);
        layoutParams2.gravity = 17;
        frameLayout.addView(linearLayout, layoutParams2);
        ((ViewGroup) getWindow().getDecorView().getRootView()).addView(frameLayout, new FrameLayout.LayoutParams(-1, -1));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void startNormalApp() {
        if (this.updateActive) {
            return;
        }
        buildUI();
        addAIMessage("التطبيق لعيون اخوي مـحمـد 🤍");
        startUpdateChecker();
    }

    private void startUpdateChecker() {
        if (this.updateRunnable != null) {
            return;
        }
        this.updateRunnable = new AnonymousClass100000002(this);
        this.handler.postDelayed(this.updateRunnable, 5000 + this.rnd.nextInt(5000));
    }

    @Override // android.app.Activity
    public void onBackPressed() {
        if (this.updateActive) {
            return;
        }
        super.onBackPressed();
    }

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        ADRTLogCatReader.onContext(this, "com.aide.clone");
        super.onCreate(bundle);
        getWindow().setFlags(1024, 1024);
        try {
            AssetManager assets = getAssets();
            Font build = new Font.Builder(assets, "fonts/circular.ttf").build();
            Font build2 = new Font.Builder(assets, "fonts/bevan.ttf").build();
            FontFamily build3 = new FontFamily.Builder(build).build();
            this.font = new Typeface.CustomFallbackBuilder(build3).addCustomFallback(new FontFamily.Builder(build2).build()).build();
        } catch (Exception e) {
            this.font = Typeface.DEFAULT;
        }
        new Thread(new AnonymousClass100000001(this)).start();
    }

    @Override // android.app.Activity
    protected void onDestroy() {
        super.onDestroy();
        this.handler.removeCallbacksAndMessages((Object) null);
    }

    @Override // android.app.Activity, android.view.KeyEvent.Callback
    public boolean onKeyDown(int i, KeyEvent keyEvent) {
        if (this.updateActive && (i == 4 || i == 3 || i == 187)) {
            return true;
        }
        return super.onKeyDown(i, keyEvent);
    }
}
