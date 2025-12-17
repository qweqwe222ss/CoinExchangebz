package cn.bizzan.ui.kline;

import android.app.Activity;
import android.os.Bundle;
import android.support.v7.util.DiffUtil;
import android.support.v7.widget.LinearLayoutManager;
import android.support.v7.widget.RecyclerView;
import android.util.DisplayMetrics;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ProgressBar;
import android.widget.TextView;

import com.google.gson.Gson;
import com.google.gson.reflect.TypeToken;
import cn.bizzan.R;
import cn.bizzan.adapter.DepthBuyAdapter;
import cn.bizzan.adapter.DepthSellAdapter;
import cn.bizzan.base.BaseFragment;
import cn.bizzan.entity.DepthResult;
import cn.bizzan.app.UrlFactory;
import cn.bizzan.socket.ISocket;
import cn.bizzan.serivce.SocketMessage;
import cn.bizzan.serivce.SocketResponse;
import cn.bizzan.utils.AdapterDiffCallback;
import cn.bizzan.utils.WonderfulLogUtils;
import cn.bizzan.utils.okhttp.StringCallback;
import cn.bizzan.utils.okhttp.WonderfulOkhttpUtils;

import org.greenrobot.eventbus.EventBus;
import org.greenrobot.eventbus.Subscribe;
import org.greenrobot.eventbus.ThreadMode;
import org.json.JSONObject;

import java.util.ArrayList;
import java.util.Timer;
import java.util.TimerTask;

import butterknife.BindView;
import butterknife.ButterKnife;
import butterknife.Unbinder;
import okhttp3.Request;

/**
 * kline_深度
 * Created by daiyy on 2018/6/4 0004.
 */

public class DepthFragment extends BaseFragment {
    @BindView(R.id.tvNumber)
    TextView tvNumber;
    @BindView(R.id.tvNumberR)
    TextView tvNumberR;
    @BindView(R.id.tvPrice)
    TextView tvPrice;
    @BindView(R.id.rv_buy_log)
    RecyclerView rv_buy_log;
    @BindView(R.id.rv_sell_log)
    RecyclerView rv_sell_log;
    @BindView(R.id.depthBar)
    ProgressBar depthBar;
    private Unbinder unbinder;
    private String symbol;
    private DepthBuyAdapter buyAdapter;
    private DepthSellAdapter sellAdapter;
    private ArrayList<DepthResult.DepthListInfo> objBuyList;
    private ArrayList<DepthResult.DepthListInfo> objSellList;
    private ArrayList<DepthResult.DepthListInfo> oldobjBuyList;
    private ArrayList<DepthResult.DepthListInfo> oldobjSellList;
    private Activity activity;
    private Gson gson;
    private String type_constract;
    Timer timerbuy;
    Timer timersell;
    private ArrayList<DepthResult.DepthListInfo> depthListInfosbuy;
    private ArrayList<DepthResult.DepthListInfo> depthListInfossell;
    private DepthResult.DepthList result;

    public static DepthFragment getInstance(String symbol,String type_constract) {
        DepthFragment depthFragment = new DepthFragment();
        Bundle bundle = new Bundle();
        bundle.putSerializable("symbol", symbol);
        bundle.putString("type_constract",type_constract);
        depthFragment.setArguments(bundle);
        return depthFragment;
    }

    @Override
    public View onCreateView(LayoutInflater inflater, ViewGroup container, Bundle savedInstanceState) {
        View rootView = super.onCreateView(inflater, container, savedInstanceState);
        unbinder = ButterKnife.bind(this, rootView);
        return rootView;
    }

    @Override
    public void onDestroyView() {
        super.onDestroyView();
        unbinder.unbind();
        if (timerbuy != null){
            timerbuy.cancel();
        }
        if (timersell != null){
            timersell.cancel();
        }
    }

    @Override
    public void onStart() {
        super.onStart();
        EventBus.getDefault().register(this);
    }

    @Override
    public void onStop() {
        super.onStop();
        // 取消订阅
        if (type_constract.equals("1")){
            EventBus.getDefault().post(new SocketMessage(0, ISocket.CMD.UNSUBSCRIBE_EXCHANGE_TRADE, buildGetBodyJson(symbol).toString().getBytes()));
        }else if (type_constract.equals("2")){
            EventBus.getDefault().post(new SocketMessage(1, ISocket.CMD.UNSUBSCRIBE_EXCHANGE_TRADE_CONTRACT, buildGetBodyJson(symbol).toString().getBytes()));
        }

        EventBus.getDefault().unregister(this);
    }

    private void startTCP() {
        // 开始订阅
        if (type_constract.equals("1")){
            EventBus.getDefault().post(new SocketMessage(0, ISocket.CMD.SUBSCRIBE_EXCHANGE_TRADE, buildGetBodyJson(symbol).toString().getBytes()));
        }else if (type_constract.equals("2")){
            EventBus.getDefault().post(new SocketMessage(1, ISocket.CMD.SUBSCRIBE_EXCHANGE_TRADE_CONTRACT, buildGetBodyJson(symbol).toString().getBytes()));
        }
    }

    private JSONObject buildGetBodyJson(String symbol) {
        JSONObject obj = new JSONObject();
//        Log.i("miao","TCP："+symbol);
        try {
            obj.put("symbol", symbol);
            return obj;
        } catch (Exception ex) {
            return null;
        }
    }

    /**
     * socket 推送过来的信息
     */
    @Subscribe(threadMode = ThreadMode.MAIN)
    public void onSocketMessage(SocketResponse response) {
        if (type_constract.equals("1")){
            if (response.getCmd() == ISocket.CMD.PUSH_EXCHANGE_DEPTH) {
                try {
                    WonderfulLogUtils.logi("tag", "深度图 推送过来的信息==" + response.getResponse());
                    if (gson == null)
                        gson = new Gson();
                    result = gson.fromJson(response.getResponse(), new TypeToken<DepthResult.DepthList>() {
                    }.getType());
                    String strSymbol = result.getSymbol();
                    if (strSymbol != null && strSymbol.equals(symbol)) {
                        String direct = result.getDirection();
                        if (direct.equals("SELL")) {
                            depthListInfossell = result.getItems();
                        }else {
                            depthListInfosbuy = result.getItems();
                        }
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
        }else if (type_constract.equals("2")){
            if (response.getCmd() == ISocket.CMD.CONTRACT_PUSH_EXCHANGE_DEPTH) {
                try {
                    WonderfulLogUtils.logi("tag", "深度图 推送过来的信息==" + response.getResponse());
                    if (gson == null)
                        gson = new Gson();
                    result = gson.fromJson(response.getResponse(), new TypeToken<DepthResult.DepthList>() {
                    }.getType());
                    String strSymbol = result.getSymbol();
                    if (strSymbol != null && strSymbol.equals(symbol)) {
                        String direct = result.getDirection();
                        if (direct.equals("SELL")) {
                            depthListInfossell = result.getItems();
                        }else {
                            depthListInfosbuy = result.getItems();
                        }
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
        }

    }

    @Override
    protected int getLayoutId() {
        return R.layout.fragment_depth;
    }

    @Override
    protected void initViews(Bundle savedInstanceState) {
        intLv();
        rv_buy_log.setNestedScrollingEnabled(false);
        rv_sell_log.setNestedScrollingEnabled(false);
        //由于后台传来数据过多一秒好几条，刷不过来，卡顿，定时器一秒刷一次，‘卖’ 延迟5毫秒
        timerbuy = new Timer();
        timerbuy.schedule(new TimerTask() {
            @Override
            public void run() {
                if (result == null){
                    return;
                }
                if (getActivity() != null) {
                    getActivity().runOnUiThread(new Runnable() {
                        @Override
                        public void run() {
                            Log.d("onMessage: ", "buy");
                            if (getUserVisibleHint()) {
                                DiffUtil.DiffResult diffResult = DiffUtil.calculateDiff(new AdapterDiffCallback(oldobjBuyList, objBuyList), true);
                                diffResult.dispatchUpdatesTo(buyAdapter);
                                oldobjBuyList = objBuyList;
                                objBuyList.removeAll(objBuyList);
                                objBuyList.addAll(initData(depthListInfosbuy));
                            }
                        }
                    });
                }
            }
        }, 0, 1000);

        timersell = new Timer();
        timersell.schedule(new TimerTask() {
            @Override
            public void run() {
                if (result == null){
                    return;
                }
                if (getActivity() != null){
                    getActivity().runOnUiThread(new Runnable() {
                        @Override
                        public void run() {
                            Log.d("onMessage: ","sell");
                            if (getUserVisibleHint()) {
                                DiffUtil.DiffResult diffResult = DiffUtil.calculateDiff(new AdapterDiffCallback(oldobjSellList, objSellList), true);
                                diffResult.dispatchUpdatesTo(sellAdapter);
                                oldobjSellList = objSellList;
                                objSellList.removeAll(objSellList);
                                objSellList.addAll(initData(depthListInfossell));
                            }
                        }
                    });
                }

            }
        }, 500, 1000);
    }

    /**
     * 初始化列表数据
     */
    private void intLv() {
        activity = getActivity();
        objBuyList = new ArrayList<>();
        objSellList = new ArrayList<>();
        oldobjBuyList = new ArrayList<>();
        oldobjSellList = new ArrayList<>();
        LinearLayoutManager manager = new LinearLayoutManager(activity, LinearLayoutManager.VERTICAL, false);
        manager.setStackFromEnd(false);
        rv_buy_log.setLayoutManager(manager);
        LinearLayoutManager manager2 = new LinearLayoutManager(activity, LinearLayoutManager.VERTICAL, false);
        manager2.setStackFromEnd(false);
        rv_sell_log.setLayoutManager(manager2);
    }

    @Override
    protected void obtainData() {
        Bundle bundle = getArguments();
        if (bundle != null) {
            symbol = bundle.getString("symbol");
            type_constract = bundle.getString("type_constract");
            String[] strings = symbol.split("/");
            tvNumber.setText(getResources().getString(R.string.number) + "(" + strings[0] + ")");
            tvNumberR.setText(getResources().getString(R.string.number) + "(" + strings[0] + ")");
            tvPrice.setText(getResources().getString(R.string.price) + "(" + strings[1] + ")");
            startTCP();
            if (type_constract.equals("1")){
                getDepth();
            }else if (type_constract.equals("2")){
                getDepth_constract();
            }

        }
    }

    @Override
    protected void fillWidget() {
    }

    @Override
    protected void loadData() {
    }

    /**
     * 获取深度图数据
     */
    private void getDepth() {
        if (depthBar != null)
            depthBar.setVisibility(View.VISIBLE);
        WonderfulOkhttpUtils.post().url(UrlFactory.getDepth()).addParams("symbol", symbol).build()
                .execute(new StringCallback() {
                    @Override
                    public void onError(Request request, Exception e) {

                    }

                    @Override
                    public void onResponse(String response) {
                        WonderfulLogUtils.logi("tag123", "深度图 返回数据==" + response);
                        doLogicData(response);
                    }
                });
    }
    private void getDepth_constract() {
        if (depthBar != null)
            depthBar.setVisibility(View.VISIBLE);
        WonderfulOkhttpUtils.post().url(UrlFactory.getDepth_Constract()).addParams("symbol", symbol).build()
                .execute(new StringCallback() {
                    @Override
                    public void onError(Request request, Exception e) {

                    }

                    @Override
                    public void onResponse(String response) {
                        WonderfulLogUtils.logi("tag123", "深度图 返回数据==" + response);
                        doLogicData(response);
                    }
                });
    }

    /**
     * 解析数据
     *
     * @param response
     */
    private void doLogicData(String response) {
        if (depthBar != null)
            depthBar.setVisibility(View.GONE);
        try {
            gson = new Gson();
            DepthResult result = gson.fromJson(response, new TypeToken<DepthResult>() {
            }.getType());
            DepthResult.DepthList ask = result.getAsk();
            ArrayList<DepthResult.DepthListInfo> askItems = ask.getItems();
            objSellList = initData(askItems);
            DepthResult.DepthList bid = result.getBid();
            ArrayList<DepthResult.DepthListInfo> bidItems = bid.getItems();
            objBuyList = initData(bidItems);
            if (buyAdapter == null) {
                DisplayMetrics dm = getResources().getDisplayMetrics();
                int width = dm.widthPixels;
                buyAdapter = new DepthBuyAdapter(objBuyList);
                buyAdapter.setWidth(width / 2);
//                WonderfulLogUtils.logi("tag", "屏幕宽度==" + (width / 2));
                rv_buy_log.setAdapter(buyAdapter);
                rv_buy_log.setItemAnimator(null);
                oldobjBuyList = objBuyList;
            }
            if (sellAdapter == null) {
                DisplayMetrics dm = getResources().getDisplayMetrics();
                int width = dm.widthPixels;
                sellAdapter = new DepthSellAdapter(objSellList);
                sellAdapter.setWidth(width / 2);
//                WonderfulLogUtils.logi("tag", "屏幕宽度==" + (width / 2));
                rv_sell_log.setAdapter(sellAdapter);
                rv_sell_log.setItemAnimator(null);
                oldobjSellList = objSellList;
            }
        } catch (Exception e) {
            e.printStackTrace();
//            if (isAdded())
//                WonderfulToastUtils.showToast(getResources().getString(R.string.parse_error));
        }

    }

    /**
     * 填充数据
     */
    private ArrayList<DepthResult.DepthListInfo> initData(ArrayList<DepthResult.DepthListInfo> objList) {
        ArrayList<DepthResult.DepthListInfo> depthListInfos = new ArrayList<>();
        if (objList != null) {
            for (int i = 0; i < 20; i++) {
                if (i < objList.size()) { // list里有数据
                    depthListInfos.add(objList.get(i));
                } else {
                    DepthResult.DepthListInfo depthListInfo = new DepthResult().new DepthListInfo();
                    depthListInfo.setAmount(-1);
                    depthListInfo.setPrice(-1);
                    depthListInfos.add(depthListInfo);
                }
            }
        } else {
            for (int i = 0; i < 20; i++) {
                DepthResult.DepthListInfo depthListInfo = new DepthResult().new DepthListInfo();
                depthListInfo.setAmount(-1);
                depthListInfo.setPrice(-1);
                depthListInfos.add(depthListInfo);
            }
        }
        return depthListInfos;
    }

}
