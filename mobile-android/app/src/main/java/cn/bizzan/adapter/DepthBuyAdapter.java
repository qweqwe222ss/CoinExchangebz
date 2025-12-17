package cn.bizzan.adapter;

import android.support.annotation.Nullable;
import android.util.Log;
import android.view.ViewGroup;

import com.chad.library.adapter.base.BaseQuickAdapter;
import com.chad.library.adapter.base.BaseViewHolder;

import java.math.BigDecimal;
import java.util.ArrayList;

import cn.bizzan.R;
import cn.bizzan.entity.DepthResult;
import cn.bizzan.utils.DecimalFormatUtils;

/**
 * Created by Administrator on 2018/1/29.
 */

public class DepthBuyAdapter extends BaseQuickAdapter<DepthResult.DepthListInfo, BaseViewHolder>{
    ArrayList<DepthResult.DepthListInfo> data;
    public DepthBuyAdapter(@Nullable ArrayList<DepthResult.DepthListInfo> data) {
        super(R.layout.item_depth_buy, data);
        this.data = data;
    }

    private double alBuyAccount;
    private double buyAccount;
    private int countWidth;


    public void setWidth(int countWidth) {
        this.countWidth = countWidth;
    }

    @Override
    protected void convert(BaseViewHolder helper, DepthResult.DepthListInfo item) {
        try {
            int position = helper.getAdapterPosition();
            helper.setText(R.id.tvBuy,position+1+"");

            String format3 = DecimalFormatUtils.getDecimalFormat("#0.00000000").format( item.getAmount());
            BigDecimal bg2 = new BigDecimal(format3);
            String v2 =  bg2.setScale(8,BigDecimal.ROUND_DOWN).stripTrailingZeros().toPlainString();
            helper.setText(R.id.tvBuyNumber,item.getAmount() == -1 ? "-- --" : v2 + "");
            String format = DecimalFormatUtils.getDecimalFormat("#0.00000000").format( item.getPrice());
            BigDecimal bg = new BigDecimal(format);
            String v =  bg.setScale(8,BigDecimal.ROUND_DOWN).stripTrailingZeros().toPlainString();
            helper.setText(R.id.tvBuyPrice,item.getPrice() == -1 ? "-- --" : v + "");


            if (item.getAmount() != -1) {
                buyAccount = 0;
                alBuyAccount = 0;


                for (int i = 0; i < data.size(); i++) {
                    if (i <= position){
                        buyAccount += data.get(i).getAmount();
                    }
                    if (data.get(i).getAmount() != -1) {
                        alBuyAccount += data.get(i).getAmount();
                    }
                }

                int buyScale = (int) (countWidth * (buyAccount / alBuyAccount));
                ViewGroup.LayoutParams lp = helper.getView(R.id.buyView).getLayoutParams();
                lp.width = buyScale>=1?buyScale-1:buyScale;
                Log.d(TAG, "convert: "+buyAccount +"--"+alBuyAccount);
                helper.getView(R.id.buyView).setLayoutParams(lp);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

}
