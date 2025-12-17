package cn.bizzan.ui.setting;

import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.support.v7.widget.LinearLayoutManager;
import android.support.v7.widget.RecyclerView;
import android.view.View;
import android.widget.ImageButton;
import android.widget.LinearLayout;

import com.chad.library.adapter.base.BaseQuickAdapter;
import com.gyf.immersionbar.ImmersionBar;
import cn.bizzan.R;
import cn.bizzan.adapter.LanguageAdapter;
import cn.bizzan.app.MyApplication;
import cn.bizzan.base.BaseActivity;
import cn.bizzan.ui.home.MainActivity;
import cn.bizzan.ui.wallet.WalletDialogFragment;
import cn.bizzan.utils.WonderfulToastUtils;

import java.util.ArrayList;
import java.util.List;

import butterknife.BindView;
import butterknife.ButterKnife;

public class LanguageActivity extends BaseActivity implements View.OnClickListener {

    @BindView(R.id.llTitle)
    LinearLayout llTitle;
    @BindView(R.id.ibBack)
    ImageButton ibBack;
    @BindView(R.id.rv_language)
    RecyclerView rvLanguage;
    private LanguageAdapter adapter;

    private List<String> list = new ArrayList<>();

    public static void actionStart(Context context) {
        Intent intent = new Intent(context, LanguageActivity.class);
        context.startActivity(intent);
    }

    @Override
    protected int getActivityLayoutId() {
        return R.layout.activity_language;
    }

    @Override
    protected void initViews(Bundle savedInstanceState) {
//        findViewById(R.id.btn_en).setOnClickListener(this);
//        findViewById(R.id.btn_zh).setOnClickListener(this);
        ibBack.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View view) {
                finish();
            }
        });
    }

    @Override
    protected void obtainData() {
        list.add("简体中文");
        list.add("繁体中文");//繁体中文
        list.add("English");//英语
        list.add("한국어");//韩语
        list.add("日本語");//日语
        list.add("français");//法语
        list.add("italiano");//意大利语
        list.add("Español");//西班牙语
        list.add("Tiếng Việt");//越南语
        list.add("ไทย");//泰语
        list.add("русский");//俄语
    }

    @Override
    protected void fillWidget() {
        String language = PreferenceUtil.getString("language", "简体中文");
        LinearLayoutManager manager = new LinearLayoutManager(this, LinearLayoutManager.VERTICAL, false);
        rvLanguage.setLayoutManager(manager);
        adapter = new LanguageAdapter(R.layout.adapter_language, list,language);
        adapter.openLoadAnimation(BaseQuickAdapter.SCALEIN);
        adapter.isFirstOnly(true);
        adapter.setOnItemClickListener(new BaseQuickAdapter.OnItemClickListener() {
            @Override
            public void onItemClick(BaseQuickAdapter adapter, View view, int position) {
                switchLanguage(list.get(position));
                finish();
                Intent intent = new Intent(LanguageActivity.this, MainActivity.class);
                intent.setFlags(Intent.FLAG_ACTIVITY_CLEAR_TASK | Intent.FLAG_ACTIVITY_NEW_TASK);
                LanguageActivity.this.startActivity(intent);

            }
        });
        rvLanguage.setAdapter(adapter);
    }

    @Override
    protected void loadData() {

    }

    @Override
    public void onClick(View view) {
        switch (view.getId()) {
//            case R.id.btn_en:
//                switchLanguage("en");
//                break;
//            case R.id.btn_zh:
//                switchLanguage("ch");
//                break;
        }

//        //如果设置日/夜间模式，重新设置模式
//        boolean night = BaseActivity.PreferenceUtil.getboole("isnight",false);
//        if (night){
//            //日间
//            AppCompatDelegate.setDefaultNightMode(AppCompatDelegate.MODE_NIGHT_YES);
//            BaseActivity.PreferenceUtil.putBoole("isnight",false);
//        }else {
//            //夜间
//            AppCompatDelegate.setDefaultNightMode(AppCompatDelegate.MODE_NIGHT_NO);
//            BaseActivity.PreferenceUtil.putBoole("isnight",true);
//        }

        //更新语言后，destroy当前页面，重新绘制
        finish();
        Intent intent = new Intent(this, MainActivity.class);
        intent.setFlags(Intent.FLAG_ACTIVITY_CLEAR_TASK | Intent.FLAG_ACTIVITY_NEW_TASK);
        this.startActivity(intent);
    }

    @Override
    protected void initImmersionBar() {
        super.initImmersionBar();
        if (!isSetTitle) {
            ImmersionBar.setTitleBar(this, llTitle);
            isSetTitle = true;
        }
    }

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        // TODO: add setContentView(...) invocation
        ButterKnife.bind(this);
    }
}
