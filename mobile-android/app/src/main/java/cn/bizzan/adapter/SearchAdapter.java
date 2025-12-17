package cn.bizzan.adapter;

import android.support.annotation.Nullable;

import com.chad.library.adapter.base.BaseQuickAdapter;
import com.chad.library.adapter.base.BaseViewHolder;

import java.util.List;

import cn.bizzan.R;
import cn.bizzan.entity.SearchBean;

public class SearchAdapter extends BaseQuickAdapter<SearchBean, BaseViewHolder> {


    public SearchAdapter(@Nullable List<SearchBean> data) {
        super(R.layout.adapter_search, data);
    }

    @Override
    protected void convert(BaseViewHolder helper, SearchBean item) {

        if (item.getType().equals("2")) {
            helper.setText(R.id.tv_symbol, item.getSymbol() + "  " + mContext.getResources().getText(R.string.constract));
            helper.setVisible(R.id.iv_collect,false);
        } else {
            helper.setText(R.id.tv_symbol, item.getSymbol());
            helper.setVisible(R.id.iv_collect,true);
        }
        if (item.isCollect()){
            helper.setImageResource(R.id.iv_collect, R.drawable.icon_collect_yes);
        }else {
            helper.setImageResource(R.id.iv_collect, R.drawable.icon_collect_no);
        }

        helper.addOnClickListener(R.id.ll_root)
                .addOnClickListener(R.id.iv_collect);


    }
}
