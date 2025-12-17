package cn.bizzan.ui.home;

import android.content.Intent;
import android.os.Bundle;
import android.support.design.widget.TabLayout;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageButton;
import android.widget.ImageView;
import android.widget.LinearLayout;

import com.google.gson.Gson;
import com.gyf.immersionbar.ImmersionBar;

import org.greenrobot.eventbus.EventBus;
import org.greenrobot.eventbus.Subscribe;
import org.greenrobot.eventbus.ThreadMode;

import butterknife.ButterKnife;
import butterknife.Unbinder;
import cn.bizzan.R;
import cn.bizzan.adapter.PagerAdapter;
import cn.bizzan.app.MyApplication;
import cn.bizzan.base.BaseNestingTransFragment;
import cn.bizzan.entity.Currency;
import cn.bizzan.customview.intercept.WonderfulViewPager;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

import butterknife.BindArray;
import butterknife.BindView;
import cn.bizzan.entity.SearchBean;
import cn.bizzan.serivce.SocketMessage;
import cn.bizzan.serivce.SocketResponse;
import cn.bizzan.socket.ISocket;

/**
 * Created by Administrator on 2018/1/29.
 */

public class TwoFragment extends BaseNestingTransFragment implements MainContract.TwoView {
    public static final String TAG = TwoFragment.class.getSimpleName();
    @BindView(R.id.ibBack)
    ImageButton ibBack;
    @BindView(R.id.llTitle)
    LinearLayout llTitle;
    @BindView(R.id.tab)
    TabLayout tab;
    @BindView(R.id.vpPager)
    WonderfulViewPager vpPager;
    @BindArray(R.array.home_two_top_tab)
    String[] tabs;
    @BindView(R.id.iv_search)
    ImageView ivSearch;
    Unbinder unbinder;

    private Gson gson = new Gson();

    private List<Currency> baseUsdt = new ArrayList<>();
    private List<Currency> baseBtc = new ArrayList<>();
    private List<Currency> baseEth = new ArrayList<>();
    private List<Currency> favoriteCoin = new ArrayList<>();

    private USDTMarketFragment usdtMarketFragment;
    private BTCMarketFragment btcMarketFragment;
    private ETHMarketFragment ethMarketFragment;
    private FavoriteFragment favoriteFragment;

    private MainContract.TwoPresenter presenter;

    @Override
    protected int getLayoutId() {
        return R.layout.fragment_two;
    }

    @Override
    protected void initViews(Bundle savedInstanceState) {
        if (savedInstanceState != null) recoveryFragments();
        vpPager.setOffscreenPageLimit(3);
        List<String> tabs = Arrays.asList(this.tabs);
        vpPager.setAdapter(new PagerAdapter(getChildFragmentManager(), fragments, tabs));
        tab.setupWithViewPager(vpPager, true);
        tab.getTabAt(1).select();
        ivSearch.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View view) {
                List<SearchBean> data = new ArrayList<>();
                for (int i = 0; i < baseUsdt.size(); i++) {
                    data.add(new SearchBean(baseUsdt.get(i).isCollect(), baseUsdt.get(i).getSymbol(), "1"));
                }
                for (int i = 0; i < baseBtc.size(); i++) {
                    data.add(new SearchBean(baseBtc.get(i).isCollect(), baseBtc.get(i).getSymbol(), "1"));
                }
                for (int i = 0; i < baseEth.size(); i++) {
                    data.add(new SearchBean(baseEth.get(i).isCollect(), baseEth.get(i).getSymbol(), "1"));
                }
                Intent intent = new Intent(getActivity(), SearchActivity.class);
                intent.putExtra("data", (Serializable) data);
                startActivityForResult(intent, 0);
            }
        });
    }
    private boolean isLoad = false;
    private void changeLoad(boolean isLoads){
        isLoad = !isLoads;
        if(usdtMarketFragment !=null) usdtMarketFragment.isChange(isLoad);
        if(btcMarketFragment != null) btcMarketFragment.isChange(isLoad);
        if(favoriteFragment != null) favoriteFragment.isChange(isLoad);
    }
    @Override
    protected void addFragments() {
        int type = MarketBaseFragment.MarketOperateCallback.TYPE_TO_KLINE;
        if (favoriteFragment == null) fragments.add(favoriteFragment = FavoriteFragment.getInstance(type));
        if (usdtMarketFragment == null) fragments.add(usdtMarketFragment = USDTMarketFragment.getInstance(type));
        if (btcMarketFragment == null) fragments.add(btcMarketFragment = BTCMarketFragment.getInstance(type));
        if (ethMarketFragment == null) fragments.add(ethMarketFragment = ETHMarketFragment.getInstance(type));
    }

    @Override
    protected void recoveryFragments() {
        favoriteFragment = (FavoriteFragment) getChildFragmentManager().findFragmentByTag(makeFragmentName(vpPager.getId(), 0));
        usdtMarketFragment = (USDTMarketFragment) getChildFragmentManager().findFragmentByTag(makeFragmentName(vpPager.getId(), 1));
        btcMarketFragment = (BTCMarketFragment) getChildFragmentManager().findFragmentByTag(makeFragmentName(vpPager.getId(), 2));
        ethMarketFragment = (ETHMarketFragment) getChildFragmentManager().findFragmentByTag(makeFragmentName(vpPager.getId(), 3));

        fragments.add(favoriteFragment);
        fragments.add(usdtMarketFragment);
        fragments.add(btcMarketFragment);
        fragments.add(ethMarketFragment);

    }

    @Override
    protected void obtainData() {
    }

    @Override
    protected void fillWidget() {
    }

    @Override
    protected void loadData() {
        usdtMarketFragment.dataLoaded(baseUsdt);
        btcMarketFragment.dataLoaded(baseBtc);
        ethMarketFragment.dataLoaded(baseEth);
        favoriteFragment.dataLoaded(favoriteCoin);
    }

    @Override
    protected void initImmersionBar() {
        super.initImmersionBar();
        if (!isSetTitle) {
            ImmersionBar.setTitleBar(getActivity(), llTitle);
            isSetTitle = true;
        }
    }

    @Override
    public void setPresenter(MainContract.TwoPresenter presenter) {
        this.presenter = presenter;
    }

    public void dataLoaded(final List<Currency> baseUsdt, final List<Currency> baseBtc, final List<Currency> baseEth, final List<Currency> favoriteCoin) {
        this.baseUsdt.clear();
        this.baseUsdt.addAll(baseUsdt);

        this.baseBtc.clear();
        this.baseBtc.addAll(baseBtc);

        this.baseEth.clear();
        this.baseEth.addAll(baseEth);

        this.favoriteCoin.clear();
        this.favoriteCoin.addAll(favoriteCoin);

        try {
//            Log.d("jiejie","-------" + this.favoriteCoin.size());
            favoriteFragment.dataLoaded(this.favoriteCoin);
        }catch (Exception e){}
        try {
            usdtMarketFragment.dataLoaded(baseUsdt);
            btcMarketFragment.dataLoaded(baseBtc);
            ethMarketFragment.dataLoaded(baseEth);

        } catch (NullPointerException ex) {
            //do nothing
        }
    }

    @Override
    protected String getmTag() {
        return TAG;
    }


    @Override
    public View onCreateView(LayoutInflater inflater, ViewGroup container, Bundle savedInstanceState) {
        // TODO: inflate a fragment view
        View rootView = super.onCreateView(inflater, container, savedInstanceState);
        unbinder = ButterKnife.bind(this, rootView);
        return rootView;
    }

    @Override
    public void onDestroyView() {
        super.onDestroyView();
        unbinder.unbind();
    }

    @Override
    public void onActivityResult(int requestCode, int resultCode, Intent data) {
        super.onActivityResult(requestCode, resultCode, data);
        if (MyApplication.getApp().isLogin()) {
            ((MainActivity) getmActivity()).Find();
        }
    }
    @Override
    public void onStop() {
        super.onStop();
        // 取消订阅
        EventBus.getDefault().post(new SocketMessage(0, ISocket.CMD.UNSUBSCRIBE_SYMBOL_THUMB, null));
        if (EventBus.getDefault().isRegistered(this)) {
            EventBus.getDefault().unregister(this);
        }
    }

    @Override
    public void onStart() {
        super.onStart();
        if (!EventBus.getDefault().isRegistered(this)) {
            EventBus.getDefault().register(this);
        }
    }

    private void startTCP() {
        EventBus.getDefault().post(new SocketMessage(0, ISocket.CMD.SUBSCRIBE_SYMBOL_THUMB, null)); // 开始订阅
    }

    /**
     * socket 推送过来的信息
     */
    @Subscribe(threadMode = ThreadMode.MAIN)
    public void onSocketMessage(SocketResponse response) {
        if (response.getCmd() == ISocket.CMD.PUSH_SYMBOL_THUMB) {
            // 如果是盘口返回的信息
            try {
                Currency temp = gson.fromJson(response.getResponse(), Currency.class);
                if (temp == null) return;
                for (int i = 0; i < baseUsdt.size(); i++) {
                    if (temp.getSymbol().equals(baseUsdt.get(i).getSymbol())) {
                        Currency.shallowClone(baseUsdt.get(i), temp);
                        usdtMarketFragment.refreshPart(baseUsdt,i);
                        break;
                    }
                }
                for (int i = 0; i < baseBtc.size(); i++) {
                    if (temp.getSymbol().equals(baseBtc.get(i).getSymbol())) {
                        Currency.shallowClone(baseBtc.get(i), temp);
                        btcMarketFragment.refreshPart(baseBtc,i);
                        break;
                    }
                }
                for (int i = 0; i < baseEth.size(); i++) {
                    if (temp.getSymbol().equals(baseEth.get(i).getSymbol())) {
                        Currency.shallowClone(baseEth.get(i), temp);
                        ethMarketFragment.refreshPart(baseEth,i);
                        break;
                    }
                }
                for (int i = 0; i < favoriteCoin.size(); i++) {
                    if (temp.getSymbol().equals(favoriteCoin.get(i).getSymbol())) {
                        Currency.shallowClone(favoriteCoin.get(i), temp);
                        favoriteFragment.refreshPart(favoriteCoin,i);
                        break;
                    }
                }

            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }
}
