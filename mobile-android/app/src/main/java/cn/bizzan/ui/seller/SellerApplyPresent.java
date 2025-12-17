package cn.bizzan.ui.seller;

import org.json.JSONException;
import org.json.JSONObject;

import cn.bizzan.app.UrlFactory;
import cn.bizzan.data.DataSource;
import cn.bizzan.utils.SharedPreferenceInstance;
import cn.bizzan.utils.okhttp.StringCallback;
import cn.bizzan.utils.okhttp.WonderfulOkhttpUtils;
import okhttp3.Request;

import static cn.bizzan.app.GlobalConstant.JSON_ERROR;
import static cn.bizzan.app.GlobalConstant.OKHTTP_ERROR;

/**
 * Created by Administrator on 2018/4/24 0024.
 */

public class SellerApplyPresent implements SellerApplyContract.Presenter {

    private final DataSource dataRepository;
    private final SellerApplyContract.View view;

    public SellerApplyPresent(DataSource dataRepository, SellerApplyContract.View view) {
        this.dataRepository = dataRepository;
        this.view = view;
        view.setPresenter(this);
    }


    @Override
    public void MerchantCancel(String detail) {
        WonderfulOkhttpUtils.post().url(UrlFactory.MerchantCancel())
                .addHeader("x-auth-token", SharedPreferenceInstance.getInstance().getTOKEN())
                .addParams("detail", detail)
                .build().execute(new StringCallback() {
            @Override
            public void onError(Request request, Exception e) {
                super.onError(request, e);
//                WonderfulLogUtils.logi("申请成为商家出错", e.getMessage());
                view.getCancelFail(OKHTTP_ERROR, "提交失败");
//                view.getCancelFail(e.getMessage());
            }

            @Override
            public void onResponse(String response) {
//                WonderfulLogUtils.logi("申请成为商家：", response);
                try {
                    JSONObject object = new JSONObject(response);
                    if (object.optInt("code") == 0) {
                        view.getCancelSuccess(object.getString("message"));
                    } else {
                        view.getCancelFail(object.getInt("code"), object.optString("message"));
                        view.getCancelSuccess(object.getInt("code")+"");
                    }
                } catch (JSONException e) {
                    e.printStackTrace();
                    view.getCancelFail(JSON_ERROR, "提交失败");
                }
            }
        });
    }
}
