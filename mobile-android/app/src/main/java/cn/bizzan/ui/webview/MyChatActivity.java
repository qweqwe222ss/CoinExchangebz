package cn.bizzan.ui.webview;

import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.support.v7.app.AppCompatActivity;
import android.webkit.WebView;
import android.webkit.WebViewClient;

import butterknife.BindView;
import butterknife.ButterKnife;
import butterknife.OnClick;
import cn.bizzan.R;

public class MyChatActivity extends AppCompatActivity {

    @BindView(R.id.web)
    WebView web;

    public static void actionStart(Context context) {
        Intent intent = new Intent(context, MyChatActivity.class);
        context.startActivity(intent);
    }

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_my_chat);
        ButterKnife.bind(this);

        web.setWebViewClient(new WebViewClient() {
            //设置在webView点击打开的新网页在当前界面显示,而不跳转到新的浏览器中
            @Override
            public boolean shouldOverrideUrlLoading(WebView view, String url) {
                view.loadUrl(url);
                return true;
            }
        });
        web.getSettings().setJavaScriptEnabled(true);  //设置WebView属性,运行执行js脚本
        web.loadUrl("http://www.baidu.com");          //调用loadView方法为WebView加入链接

    }

    @OnClick(R.id.ibBack)
    public void onViewClicked() {
        finish();
    }
}
