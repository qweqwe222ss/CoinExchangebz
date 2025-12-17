package cn.bizzan.adapter;

import android.support.annotation.Nullable;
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

public class DepthSellAdapter extends BaseQuickAdapter<DepthResult.DepthListInfo, BaseViewHolder> {

    private double alSellccount;
    private double sellAccount;
    private int countWidth;
    ArrayList<DepthResult.DepthListInfo> data;

    public DepthSellAdapter(@Nullable ArrayList<DepthResult.DepthListInfo> data) {
        super(R.layout.item_depth_sell, data);
        this.data = data;
    }


    public void setWidth(int countWidth) {
        this.countWidth = countWidth;
    }

    @Override
    protected void convert(BaseViewHolder helper, DepthResult.DepthListInfo item) {
        try {
            int position = helper.getAdapterPosition();
            helper.setText(R.id.tvSell,position+1+"");

            String format4 = DecimalFormatUtils.getDecimalFormat("#0.00000000").format( item.getAmount());
            BigDecimal bg3 = new BigDecimal(format4);
            String v3 =  bg3.setScale(8,BigDecimal.ROUND_DOWN).stripTrailingZeros().toPlainString();
            helper.setText(R.id.tvSellNumber,item.getAmount() == -1 ? "-- --" : v3 + "");
            String format1 = DecimalFormatUtils.getDecimalFormat("#0.00000000").format(item.getPrice());
            BigDecimal bg1 = new BigDecimal(format1);
            String v1=  bg1.setScale(8,BigDecimal.ROUND_DOWN).stripTrailingZeros().toPlainString();
            helper.setText(R.id.tvSellPrice,item.getPrice() == -1 ? "-- --" : v1 + "");

            if (item.getAmount() != -1) {
                sellAccount = 0;
                alSellccount = 0;
                for (int i = 0; i < data.size(); i++) {
                    if (i <= position){
                        sellAccount += data.get(i).getAmount();
                    }
                    if (data.get(i).getAmount() != -1) {
                        alSellccount += data.get(i).getAmount();
                    }
                }


                int sellScale = (int) (countWidth * (sellAccount / alSellccount));
                ViewGroup.LayoutParams lp = helper.getView(R.id.sellView).getLayoutParams();
                lp.width = sellScale>=1?sellScale-1:sellScale;
                helper.getView(R.id.sellView).setLayoutParams(lp);

            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
