package cn.bizzan.ui.home;

import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.support.v7.widget.LinearLayoutManager;
import android.support.v7.widget.RecyclerView;
import android.text.Editable;
import android.view.View;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.TextView;

import com.chad.library.adapter.base.BaseQuickAdapter;
import com.google.gson.Gson;
import com.google.gson.reflect.TypeToken;
import com.gyf.immersionbar.ImmersionBar;
import cn.bizzan.R;
import cn.bizzan.adapter.SearchAdapter;
import cn.bizzan.adapter.TextWatcher;
import cn.bizzan.app.GlobalConstant;
import cn.bizzan.app.Injection;
import cn.bizzan.app.MyApplication;
import cn.bizzan.base.BaseActivity;
import cn.bizzan.entity.SearchBean;
import cn.bizzan.ui.home.presenter.ITwoContract;
import cn.bizzan.ui.home.presenter.SearchPresenter;
import cn.bizzan.ui.kline.KlineActivity;
import cn.bizzan.ui.login.LoginActivity;
import cn.bizzan.utils.SharedPreferenceInstance;
import cn.bizzan.utils.WonderfulCodeUtils;
import cn.bizzan.utils.WonderfulToastUtils;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.List;

import butterknife.BindView;
import butterknife.ButterKnife;

public class SearchActivity extends BaseActivity implements ITwoContract.SearchView {

    @BindView(R.id.evSearch)
    EditText evSearch;
    @BindView(R.id.tv_cancel)
    TextView tvCancel;
    @BindView(R.id.llTitle)
    LinearLayout llTitle;
    @BindView(R.id.rv_select)
    RecyclerView rvSelect;
    @BindView(R.id.ll_select)
    LinearLayout llSelect;
    @BindView(R.id.tv_empty)
    TextView tvEmpty;
    @BindView(R.id.rv_history)
    RecyclerView rvHistory;
    @BindView(R.id.ll_history)
    LinearLayout llHistory;
    private List<SearchBean> historybean = new ArrayList<>();
    private List<SearchBean> searchBeans;
    private List<SearchBean> addCoins = new ArrayList<>();
    private List<SearchBean> keepCoins = new ArrayList<>();
    private SearchAdapter adapter;
    private ITwoContract.SearchPresenter presenter;
    private Gson gson = new Gson();
    private SearchAdapter adapter_history;

    public static void actionStart(Context context, List<SearchBean> data) {
        Intent intent = new Intent(context, SearchActivity.class);
        intent.putExtra("data", (Serializable) data);
        context.startActivity(intent);
    }

    @Override
    protected int getActivityLayoutId() {
        return R.layout.activity_search;
    }

    @Override
    protected void initViews(Bundle savedInstanceState) {
        new SearchPresenter(Injection.provideTasksRepository(getApplicationContext()), this);
        searchBeans = (List<SearchBean>) getIntent().getSerializableExtra("data");
        keepCoins.addAll(searchBeans);
        if (evSearch == null) {
            return;
        }
        evSearch.addTextChangedListener(localChangeWatcher);

        String searchRecord = SharedPreferenceInstance.getInstance().getSearchRecord();
        if (!searchRecord.equals("")) {
            List<SearchBean> objs = gson.fromJson(searchRecord, new TypeToken<List<SearchBean>>() {
            }.getType());
            historybean.addAll(objs);
        }
        isshow();
        tvEmpty.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View view) {
                historybean.clear();
                adapter_history.notifyDataSetChanged();
                SharedPreferenceInstance.getInstance().saveSearchRecord(gson.toJson(historybean));
                isshow();
            }
        });
        tvCancel.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View view) {
                finish();
            }
        });
//        InputMethodManager imm = (InputMethodManager) getSystemService(Activity.INPUT_METHOD_SERVICE);
//        if (imm != null) {
//           imm.showSoftInput(evSearch,0);
//        }
    }

    @Override
    protected void obtainData() {

    }

    @Override
    protected void fillWidget() {
        LinearLayoutManager manager = new LinearLayoutManager(this, LinearLayoutManager.VERTICAL, false);
        rvHistory.setLayoutManager(manager);
        adapter_history = new SearchAdapter(historybean);
        adapter_history.setOnItemChildClickListener(new BaseQuickAdapter.OnItemChildClickListener() {
            @Override
            public void onItemChildClick(BaseQuickAdapter adapter, View view, int position) {
                switch (view.getId()) {
                    case R.id.ll_root:
                        if (historybean.get(position).getType().equals("2")) {
                            KlineActivity.actionStart(SearchActivity.this, historybean.get(position).getSymbol(), "2",historybean.get(position).isCollect());
                        } else {
                            KlineActivity.actionStart(SearchActivity.this, historybean.get(position).getSymbol(), "1",historybean.get(position).isCollect());
                        }
                        break;
                    case R.id.iv_collect:
                        if (MyApplication.getApp().isLogin()) {
                            if (historybean.get(position).isCollect()) {
                                presenter.delete(getToken(), historybean.get(position).getSymbol(), position);
                            } else {
                                presenter.add(getToken(), historybean.get(position).getSymbol(), position);
                            }
                        } else {
                            WonderfulToastUtils.showToast(R.string.text_xian_login);
                        }
                        break;
                }
            }
        });
        rvHistory.setAdapter(adapter_history);

        LinearLayoutManager manager2 = new LinearLayoutManager(this, LinearLayoutManager.VERTICAL, false);
        rvSelect.setLayoutManager(manager2);
        adapter = new SearchAdapter(searchBeans);
        adapter.setOnItemChildClickListener(new BaseQuickAdapter.OnItemChildClickListener() {
            @Override
            public void onItemChildClick(BaseQuickAdapter adapter, View view, int position) {
                switch (view.getId()) {
                    case R.id.ll_root:
                        if (searchBeans.get(position).getType().equals("2")) {
                            KlineActivity.actionStart(SearchActivity.this, searchBeans.get(position).getSymbol(), "2",searchBeans.get(position).isCollect());
                        } else {
                            KlineActivity.actionStart(SearchActivity.this, searchBeans.get(position).getSymbol(), "1",searchBeans.get(position).isCollect());
                        }
                        int type = 0; //0 默认0   1  历史记录已经有该条数据
                        for (int i = 0; i < historybean.size(); i++) {
                            if (historybean.get(i).getSymbol().equals(searchBeans.get(position).getSymbol())) {
                                type = 1;
                                break;
                            }
                        }
                        if (type == 0) {
                            historybean.add(0, searchBeans.get(position));
                            adapter_history.notifyDataSetChanged();
                            SharedPreferenceInstance.getInstance().saveSearchRecord(gson.toJson(historybean));
                        }
                        break;
                    case R.id.iv_collect:
                        if (MyApplication.getApp().isLogin()) {
                            if (searchBeans.get(position).isCollect()) {
                                presenter.delete(getToken(), searchBeans.get(position).getSymbol(), position);
                            } else {
                                presenter.add(getToken(), searchBeans.get(position).getSymbol(), position);
                            }
                        } else {
                            WonderfulToastUtils.showToast(R.string.text_xian_login);
                        }
                        break;
                }
            }
        });
        rvSelect.setAdapter(adapter);
    }

    @Override
    protected void loadData() {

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

    private TextWatcher localChangeWatcher = new TextWatcher() {
        @Override
        public void afterTextChanged(Editable s) {
            addCoins.clear();
            localCoinChange();
        }
    };

    private void localCoinChange() {
        String str = evSearch.getText().toString().toUpperCase();
        if (str.isEmpty()) {
            searchBeans.clear();
            searchBeans.addAll(keepCoins);
            llSelect.setVisibility(View.GONE);
            isshow();
        } else {
            llSelect.setVisibility(View.VISIBLE);
            llHistory.setVisibility(View.GONE);
            for (int i = 0; i < keepCoins.size(); i++) {
                if (keepCoins.get(i).getType().equals("2")){
                    String Symbol = keepCoins.get(i).getSymbol()+ "  " + getResources().getText(R.string.constract);
                    if (Symbol.contains(str)) {
                        addCoins.add(keepCoins.get(i));
                    }
                }else {
                    if (keepCoins.get(i).getSymbol().contains(str)) {
                        addCoins.add(keepCoins.get(i));
                    }
                }
            }
            searchBeans.clear();
            searchBeans.addAll(addCoins);
            adapter.notifyDataSetChanged();
        }
    }

    @Override
    public void deleteSuccess(String obj,String symbol, int position) {
        for (int i = 0; i < searchBeans.size(); i++) {
            if (symbol.equals(searchBeans.get(i).getSymbol())){
                this.searchBeans.get(i).setCollect(false);
                adapter.notifyDataSetChanged();
            }
        }
        for (int i = 0; i < historybean.size(); i++) {
            if (symbol.equals(historybean.get(i).getSymbol())){
                this.historybean.get(i).setCollect(false);
                adapter_history.notifyDataSetChanged();
            }
        }
        SharedPreferenceInstance.getInstance().saveSearchRecord(gson.toJson(historybean));
        WonderfulToastUtils.showToast(WonderfulToastUtils.getString(SearchActivity.this, R.string.text_cancel_success));

    }

    @Override
    public void deleteFail(Integer code, String toastMessage) {
        if (code == GlobalConstant.TOKEN_DISABLE1) LoginActivity.actionStart(this);
        else WonderfulCodeUtils.checkedErrorCode(this, code, toastMessage);
        WonderfulToastUtils.showToast(WonderfulToastUtils.getString(SearchActivity.this, R.string.text_cancel_fail));
    }

    @Override
    public void addSuccess(String obj, String symbol,int position) {
        for (int i = 0; i < searchBeans.size(); i++) {
            if (symbol.equals(searchBeans.get(i).getSymbol())){
                this.searchBeans.get(i).setCollect(true);
                adapter.notifyDataSetChanged();
            }
        }
        for (int i = 0; i < historybean.size(); i++) {
            if (symbol.equals(historybean.get(i).getSymbol())){
                this.historybean.get(i).setCollect(true);
                adapter_history.notifyDataSetChanged();
            }
        }
        SharedPreferenceInstance.getInstance().saveSearchRecord(gson.toJson(historybean));
        WonderfulToastUtils.showToast(WonderfulToastUtils.getString(SearchActivity.this, R.string.text_add_success));
    }

    @Override
    public void addFail(Integer code, String toastMessage) {
        if (code == GlobalConstant.TOKEN_DISABLE1) LoginActivity.actionStart(this);
        else WonderfulCodeUtils.checkedErrorCode(this, code, toastMessage);
        WonderfulToastUtils.showToast(WonderfulToastUtils.getString(SearchActivity.this, R.string.text_add_fail));
    }

    @Override
    public void setPresenter(ITwoContract.SearchPresenter presenter) {
        this.presenter = presenter;
    }

    public void isshow() {
        if (historybean.size() == 0) {
            llHistory.setVisibility(View.GONE);
        } else {
            llHistory.setVisibility(View.VISIBLE);
        }
    }
}
