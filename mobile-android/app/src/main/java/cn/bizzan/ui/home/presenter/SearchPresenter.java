package cn.bizzan.ui.home.presenter;

import cn.bizzan.data.DataSource;

public class SearchPresenter implements ITwoContract.SearchPresenter{

    private ITwoContract.SearchView view;
    private DataSource dataRepository;

    public SearchPresenter(DataSource dataRepository, ITwoContract.SearchView view) {
        this.view = view;
        this.dataRepository = dataRepository;
        this.view.setPresenter(this);
    }

    public void delete(String token, final String symbol, final int position) {
        dataRepository.delete(token, symbol, new DataSource.DataCallback() {
            @Override
            public void onDataLoaded(Object obj) {
                view.deleteSuccess((String) obj,symbol, position);
            }

            @Override
            public void onDataNotAvailable(Integer code, String toastMessage) {
                view.deleteFail(code, toastMessage);
            }
        });
    }

    public void add(String token, final String symbol, final int position) {
        dataRepository.add(token, symbol, new DataSource.DataCallback() {
            @Override
            public void onDataLoaded(Object obj) {
                view.addSuccess((String) obj,symbol, position);
            }

            @Override
            public void onDataNotAvailable(Integer code, String toastMessage) {
                view.addFail(code, toastMessage);
            }
        });
    }
}
