package cn.bizzan.widget;


import android.os.Bundle;
import android.view.Gravity;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.TextView;

import butterknife.BindView;
import butterknife.ButterKnife;
import butterknife.Unbinder;
import cn.bizzan.R;
import cn.bizzan.base.BaseDialogFragment;

/**
 * Created by Administrator on 2018/1/31.
 */

public class CencelDialogFragment extends BaseDialogFragment {


    @BindView(R.id.etRemark)
    EditText etRemark;
    @BindView(R.id.rlContent)
    LinearLayout rlContent;
    Unbinder unbinder;
    @BindView(R.id.tv_confirm)
    TextView tvConfirm;
    @BindView(R.id.tv_cancle)
    TextView tvCancle;

    @Override
    public void onStart() {
        super.onStart();
    }

    @Override
    protected int getLayoutId() {
        return R.layout.fragment_center_show_cencel;
    }

    @Override
    protected void initLayout() {
        WindowManager.LayoutParams lp = window.getAttributes();
        lp.width = WindowManager.LayoutParams.WRAP_CONTENT;
        lp.height = WindowManager.LayoutParams.WRAP_CONTENT;
        lp.gravity = Gravity.CENTER;
        window.setAttributes(lp);
        window.setBackgroundDrawableResource(android.R.color.transparent);

        getDialog().setCanceledOnTouchOutside(false);
    }

    private CencelDialogFragment.OperateCallback callback;

    public void setCallback(CencelDialogFragment.OperateCallback callback) {
        this.callback = callback;
    }

    @Override
    protected void initView() {
        tvConfirm.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View view) {
                try {
                    ((OperateCallback) getTargetFragment()).confirmCancel(etRemark.getText().toString());
                } catch (Exception e) {
                    if (callback != null) {
                        callback.confirmCancel(etRemark.getText().toString());
                    }
                }
                dismiss();
            }
        });
        tvCancle.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View view) {
                dismiss();
            }
        });
    }

    @Override
    protected void fillWidget() {

    }

    @Override
    protected void loadData() {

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

    public interface OperateCallback {
        void confirmCancel(String detail);
    }
}
