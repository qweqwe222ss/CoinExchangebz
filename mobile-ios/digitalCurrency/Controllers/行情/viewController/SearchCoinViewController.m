//
//  SearchViewController.m
//  digitalCurrency
//
//  Created by 邵贤军 on 2021/6/29.
//  Copyright © 2021 BIZZAN. All rights reserved.
//

#import "SearchCoinViewController.h"
#import "HomeNetManager.h"
#import "symbolModel.h"
#import "marketManager.h"
#import "searchCell.h"
#import "KchatViewController.h"
#import "MarketViewController.h"
#import "MarketNetManager.h"

@interface SearchCoinViewController ()<UITableViewDelegate,UITableViewDataSource>

@property (nonatomic, strong) UIView *titleView;

@property (nonatomic, strong) UISearchBar *textbar;

@property (nonatomic, strong) UIButton *cancel;

@property (nonatomic,strong)NSMutableArray *contentArr;//未搜索总数据

@property(nonatomic,strong)NSMutableArray *searchArr;//搜索的数据

@property (nonatomic, strong)UITableView *tableView; //展示搜索后的数据

@property(nonatomic,assign)NSInteger searchIndex;//0未搜索 1 搜索

@property(nonatomic,assign)NSInteger flagIndex;//1搜索  0没有

@property (nonatomic, strong) UIView *view1;

@property (nonatomic, strong) UILabel *titleLable;//历史记录

@property (nonatomic, strong) UIButton *remove;//取消

@property (nonatomic, strong)UITableView *historyTableView; //展示历史数据

@property(nonatomic,strong)NSMutableArray *historyArr;//历史数据

@property(nonatomic,strong)NSString *filename;

@end

@implementation SearchCoinViewController


- (void)viewDidLoad {
    [super viewDidLoad];
    
    _view1 = [[UIView alloc] initWithFrame:CGRectMake(0, 0, kWindowW, kWindowH-SafeAreaTopHeight-SafeAreaBottomHeight)];
    _view1.backgroundColor = mainColor;
    
    _titleLable = [[UILabel alloc] init];
    _titleLable.frame = CGRectMake(15, 20, 150, 40);
    _titleLable.text = LocalizationKey(@"historical_record");
    _titleLable.font = [UIFont systemFontOfSize:18];
    _titleLable.textColor = [UIColor whiteColor];
//    _titleLable.backgroundColor = [UIColor greenColor];
    [_view1 addSubview:_titleLable];
    
    
    _remove = [[UIButton alloc] initWithFrame:CGRectMake(SCREEN_WIDTH_S-65, 20, 55, 40)];
    [_remove setTitle:LocalizationKey(@"cancel") forState:UIControlStateNormal];
    [_remove setTitleColor:baseColor forState:UIControlStateNormal];
    [_remove addTarget:self action:@selector(SearchEvent) forControlEvents:UIControlEventTouchUpInside];
    [_view1 addSubview:_remove];
    
    
    
    [self setUpViews];
    self.view.backgroundColor = mainColor;
    [self.tableView registerNib:[UINib nibWithNibName:@"searchCell" bundle:nil] forCellReuseIdentifier:@"searchCell"];
    self.tableView.delegate = self;
    self.tableView.dataSource = self;
    self.tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    self.tableView.frame=CGRectMake(0, 0, kWindowW, kWindowH-SafeAreaTopHeight-SafeAreaBottomHeight);
    self.tableView.rowHeight=50;
    
    [self.historyTableView registerNib:[UINib nibWithNibName:@"searchCell" bundle:nil] forCellReuseIdentifier:@"searchCell"];
    self.historyTableView.delegate = self;
    self.historyTableView.dataSource = self;
    self.historyTableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    self.historyTableView.frame=CGRectMake(0, 60, kWindowW, kWindowH-SafeAreaTopHeight-SafeAreaBottomHeight);
    self.historyTableView.rowHeight=50;
    self.historyTableView.backgroundColor = mainColor;
    
    
    
    [self getData];
    [self topTitlelabel];
    
    self.searchArr = [[NSMutableArray alloc] init];
    self.historyArr = [[NSMutableArray alloc] init];
    self.searchIndex = 0;
    
    _historyArr = [self getHistoryData];
    [self.historyTableView reloadData];
    if (_historyArr.count > 0) {
        self.remove.hidden = NO;
        self.titleLable.hidden = NO;
    }else{
        self.remove.hidden = YES;
        self.titleLable.hidden = YES;
    }
}



- (void)viewWillAppear:(BOOL)animated{
    [super viewWillAppear:YES];
    
    _historyArr = [self getHistoryData];
    [self.historyTableView reloadData];
    if (_historyArr.count > 0) {
        self.remove.hidden = NO;
        self.titleLable.hidden = NO;
    }else{
        self.remove.hidden = YES;
        self.titleLable.hidden = YES;
    }
    //每次返回请求数据刷新是否收藏
    [self getPersonAllCollection];
}

- (void)setUpViews
{
    
    
    [self.view addSubview:_view1];
    self.tableView.hidden = YES;
    [self.view addSubview:self.tableView];
    [self.view1 addSubview:self.historyTableView];
}

#pragma mark - 数据源方法
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    if ([tableView isEqual:_tableView]) {
        if (_searchIndex == 0) {
            return _contentArr.count;
        }else{
            return _searchArr.count;
        }
    }else{
        return _historyArr.count;
    }
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    if ([tableView isEqual:_tableView]) {
        searchCell * cell = [tableView dequeueReusableCellWithIdentifier:@"searchCell" forIndexPath:indexPath];
        cell.selectionStyle=UITableViewCellSelectionStyleNone;
        symbolModel*model;
        if (_searchIndex == 0) {
            model=self.contentArr[indexPath.row];
        }else{
            model=self.searchArr[indexPath.row];
        }
        [cell configDataWithModel:model withtype:0 withIndex:(int)indexPath.row];
        cell.block = ^{
            
            symbolModel *history = _searchArr[indexPath.row];
            if (history.isCollect) {
                [self deleteCollectionWithsymbol:history.symbol];
                history.isCollect = NO;
            }else{
                [self addCollectionWithsymbol:history.symbol];
                history.isCollect = YES;
            }
//            [_tableView reloadData];
        };
        return cell;
    }else{
        //历史记录
        searchCell * cell = [tableView dequeueReusableCellWithIdentifier:@"searchCell" forIndexPath:indexPath];
        cell.selectionStyle=UITableViewCellSelectionStyleNone;
        symbolModel*model;
        model=self.historyArr[indexPath.row];
        [cell configDataWithModel:model withtype:0 withIndex:(int)indexPath.row];
        cell.block = ^{
            symbolModel *history = _historyArr[indexPath.row];
            if (history.isCollect) {
                [self deleteCollectionWithsymbol:history.symbol];
                history.isCollect = NO;
            }else{
                [self addCollectionWithsymbol:history.symbol];
                history.isCollect = YES;
            }
//            [_historyTableView reloadData];
        };
        return cell;
    }
}


- (CGFloat)tableView:(UITableView *)tableView heightForFooterInSection:(NSInteger)section
{
    return 0.01f;
}

- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section
{
    return 0.01f;
}


- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    symbolModel*model;
    if ([tableView isEqual:_tableView]) {
        if (_searchIndex == 0) {
            model = _contentArr[indexPath.row];
        }else{
            model = _searchArr[indexPath.row];
        }
    }else{
        model = _historyArr[indexPath.row];
    }
    MarketViewController*controller=(MarketViewController*)self.parentViewController;
    KchatViewController*klineVC=[[KchatViewController alloc]init];
    klineVC.symbol=model.symbol;
    //    klineVC.hidesBottomBarWhenPushed  = YES;
    //    [controller.navigationController pushViewController:klineVC animated:YES];
    [[AppDelegate sharedAppDelegate] pushViewController:klineVC withBackTitle:model.symbol];
    if ([tableView isEqual:_tableView]) {
        [_historyArr addObject:model];
        
        [self saveHistoryData];
    }else{
    }
    
}





//头部分 增加输入框和取消按钮
-(void)topTitlelabel{
    _titleView = [[UIView alloc] initWithFrame:CGRectMake(65,0,SCREEN_WIDTH_S-65,30)];
    
    
    _textbar = [[UISearchBar alloc]initWithFrame:CGRectMake(0,0,SCREEN_WIDTH_S-70,30)];
    _textbar.backgroundColor = mainColor;
    _textbar.placeholder = [[ChangeLanguage bundle] localizedStringForKey:@"input_The_key" value:nil table:@"English"];
    _textbar.delegate = self;
    //    self.headerView.searchBar.keyboardType = UIKeyboardTypeASCIICapable;
    _textbar.backgroundImage = [[UIImage alloc] init];
    UIColor *borderColor = RGBOF(0x242f3c);
    _textbar.layer.borderColor = borderColor.CGColor;
    _textbar.layer.cornerRadius = 5.0f;
    _textbar.layer.borderWidth = 1.0;
    _textbar.layer.masksToBounds = YES;
    
    UITextField *searchField = [_textbar valueForKey:@"searchField"];
    if (searchField) {
        [searchField setBackgroundColor:mainColor];
        searchField.textColor=VCBackgroundColor;
        searchField.font = [UIFont systemFontOfSize:15];
        searchField.textAlignment=NSTextAlignmentLeft;
        searchField.leftView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 4, 0)];
        searchField.leftViewMode = UITextFieldViewModeAlways;
    }
    
    
    [_titleView addSubview:_textbar];
    
    self.navigationItem.titleView=_titleView;
}

-(void)SearchEvent{
    self.remove.hidden = YES;
    self.titleLable.hidden = YES;
    [_historyArr removeAllObjects];
    [_historyTableView reloadData];
    [self saveHistoryData];
//    [self dismissViewControllerAnimated:YES completion:nil];
}


-(void)searchBar:(UISearchBar *)searchBar textDidChange:(NSString *)searchText{
    if (searchText.length <= 0) {
        //不处理
        self.flagIndex = 0;
        _searchIndex = 0;
        
        self.view1.hidden = NO;
        self.tableView.hidden = YES;
    }else{
        self.flagIndex = 1;
        [self.searchArr removeAllObjects];
        //小写转大写
        NSString *transformString = [searchBar.text uppercaseString];
        for (symbolModel *model in _contentArr) {
            if ([model.symbol containsString:transformString]) {
                [self.searchArr addObject:model];
            }
        }
        self.view1.hidden = YES;
        self.tableView.hidden = NO;
        _searchIndex = 1;
    }
    
    [_tableView reloadData];
    
}


#pragma mark-获取所有交易币种缩略行情
-(void)getData{
    // [EasyShowLodingView showLodingText:LocalizationKey(@"loading")];
    [HomeNetManager getsymbolthumbCompleteHandle:^(id resPonseObj, int code) {
        NSLog(@"获取所有交易币种缩略行情 --- %@",resPonseObj);
        // [EasyShowLodingView hidenLoding];
        if (code) {
            if ([resPonseObj isKindOfClass:[NSArray class]]) {
                [self.contentArr removeAllObjects];
                NSArray*symbolArray=(NSArray*)resPonseObj;
                for (int i=0; i<symbolArray.count; i++) {
                    symbolModel*model = [symbolModel mj_objectWithKeyValues:symbolArray[i]];
                    [self.contentArr addObject:model];
                }
                [self getPersonAllCollection];
                [self.tableView reloadData];
            }else if ([resPonseObj[@"code"] integerValue] ==4000){
                
                [YLUserInfo logout];
            }
            else{
                [self.view makeToast:resPonseObj[MESSAGE] duration:1.5 position:CSToastPositionCenter];
            }
        }else{
            [self.view makeToast:LocalizationKey(@"networkAbnormal") duration:1.5 position:CSToastPositionCenter];
        }
    }];
}
//获取那些币种是否收藏
-(void)getPersonAllCollection{
    if(![YLUserInfo isLogIn]){
//        [self showLoginViewController];
        return;
    }
    [MarketNetManager queryAboutMyCollectionCompleteHandle:^(id resPonseObj, int code) {
        if (code) {
            if ([resPonseObj isKindOfClass:[NSArray class]]) {
                [self emptyCollect];
                NSArray*symbolArray=(NSArray*)resPonseObj;
                for (int i=0; i<symbolArray.count; i++) {
                    for (int j = 0; j < _contentArr.count; j++) {
                        NSDictionary*dict=symbolArray[i];
                        symbolModel*dict2=_contentArr[j];
                        if ([dict[@"symbol"] isEqualToString:dict2.symbol]) {
                             dict2.isCollect =  YES;
                        }
                    }
                    for (int j = 0; j < _searchArr.count; j++) {
                        NSDictionary*dict=symbolArray[i];
                        symbolModel*dict2=_searchArr[j];
                        if ([dict[@"symbol"] isEqualToString:dict2.symbol]) {
                             dict2.isCollect =  YES;
                        }
                    }
                    for (int j = 0; j < _historyArr.count; j++) {
                        NSDictionary*dict=symbolArray[i];
                        symbolModel*dict2=_historyArr[j];
                        if ([dict[@"symbol"] isEqualToString:dict2.symbol]) {
                             dict2.isCollect =  YES;
                        }
                    }
                }
                [self.tableView reloadData];
                [self.historyTableView reloadData];
            }else{
                [self.view makeToast:resPonseObj[MESSAGE] duration:1.5 position:CSToastPositionCenter];
            }
        }else{
            [self.view makeToast:LocalizationKey(@"networkAbnormal") duration:1.5 position:CSToastPositionCenter];
        }
    } ];
}


/*添加
 */
-(void)addCollectionWithsymbol:(NSString*)symbol{
    if(![YLUserInfo isLogIn]){
            [self showLoginViewController];
            return;
        }
    [MarketNetManager addMyCollectionWithsymbol:symbol CompleteHandle:^(id resPonseObj, int code) {
        if (code) {
            if ([resPonseObj[@"code"] integerValue] == 0) {
//                self.collectIamgeV.image=UIIMAGE(@"collect");
//                self.collectLabel.text=LocalizationKey(@"deleteFavo");
//                _isCollect=YES;
                [_tableView reloadData];
                [_historyTableView reloadData];
                [self getPersonAllCollection];
            }else{
                [self.view makeToast:resPonseObj[MESSAGE] duration:1.5 position:CSToastPositionCenter];
            }
        }else{
            [self.view makeToast:LocalizationKey(@"noNetworkStatus") duration:1.5 position:CSToastPositionCenter];
        }
    }];
}
/*删除
 */
-(void)deleteCollectionWithsymbol:(NSString*)symbol{
    if(![YLUserInfo isLogIn]){
            [self showLoginViewController];
            return;
        }
    [MarketNetManager deleteMyCollectionWithsymbol:symbol CompleteHandle:^(id resPonseObj, int code) {
        
        if (code) {
            if ([resPonseObj[@"code"] integerValue] == 0) {
//                self.collectIamgeV.image=UIIMAGE(@"uncollect");
//                self.collectLabel.text=LocalizationKey(@"addFavo");
//                _isCollect=NO;
                [_tableView reloadData];
                [_historyTableView reloadData];
                [self getPersonAllCollection];
            }else{
                [self.view makeToast:resPonseObj[MESSAGE] duration:1.5 position:CSToastPositionCenter];
            }
        }else{
            [self.view makeToast:LocalizationKey(@"noNetworkStatus") duration:1.5 position:CSToastPositionCenter];
        }
    }];
}


#pragma mark - 懒加载
- (UITableView *)tableView
{
    if (!_tableView) {
        _tableView = [[UITableView alloc] init];
        _tableView.backgroundColor = mainColor;
        _tableView.delegate = self;
        _tableView.dataSource = self;
        _tableView.separatorStyle = UITableViewCellSelectionStyleNone;
    }
    return _tableView;
}

- (UITableView *)historyTableView{
    if (!_historyTableView) {
        _historyTableView = [[UITableView alloc] init];
        _tableView.backgroundColor = mainColor;
        _tableView.delegate = self;
        _tableView.dataSource = self;
        _tableView.separatorStyle = UITableViewCellSelectionStyleNone;
    }
    return _historyTableView;
}

- (NSMutableArray *)contentArr {
    if (!_contentArr) {
        _contentArr = [NSMutableArray array];
    }
    return _contentArr;
}

-(NSString*)filename{
    if (!_filename) {
        NSArray *paths=NSSearchPathForDirectoriesInDomains(NSDocumentDirectory,NSUserDomainMask,YES);
        NSString *path=[paths objectAtIndex:0];
        NSLog(@"path = %@",path);
        _filename=[path stringByAppendingPathComponent:@"History.plist"];
        NSFileManager *fm = [NSFileManager defaultManager];
        if (![fm fileExistsAtPath:_filename]) {
            [fm createFileAtPath:_filename contents:nil attributes:nil];
        };
        
    }
    return _filename;
}
//保存历史数据plist
- (void) saveHistoryData{
    //    //创建一个dic，写到plist文件里
    NSMutableArray *ary=[[NSMutableArray alloc]init];
    NSMutableArray *dataArr = [self getHistoryData];
    NSString *count  = @"0";//0表示该数据没有存入历史记录中 ，1表示该数据已经存在历史记录中
    if (_historyArr.count == 0) {//表示清除数据并清除plist数据
        count = @"0";
    }else{
        for (symbolModel *dic in dataArr) {
            symbolModel *history = _historyArr[_historyArr.count-1];
            if ([dic.symbol isEqualToString:history.symbol]) {
                count = @"1";
            }
        }
    }
    
    if ([count isEqualToString:@"1"]) {
        return;
    }
    for (symbolModel *dic in _historyArr) {
        
        NSMutableDictionary *usersDic = [[NSMutableDictionary alloc ] init];
        [usersDic setObject:dic.symbol forKey:@"symbol"];
        if(dic.isCollect){
            [usersDic setObject:@"1" forKey:@"isCollect"];
        }else{
            [usersDic setObject:@"0" forKey:@"isCollect"];
        }
        [ary addObject:usersDic];
    }
    BOOL sucess = [ary writeToFile:self.filename atomically:YES];
    if(sucess){
        NSLog(@"写入成功");
    } else{
        NSLog(@"写入失败");
    }
    
}
//获取历史数据plist
-(NSMutableArray*)getHistoryData{
    NSMutableArray *arr = [[NSMutableArray alloc] init];
    NSMutableArray *tempData = [[NSMutableArray alloc] initWithContentsOfFile:self.filename];
    if (tempData.count > 0) {
        for (NSDictionary *dic in tempData) {
            
            symbolModel*model = [[symbolModel alloc] init];
            model.symbol = [dic objectForKey:@"symbol"];
            if([YLUserInfo isLogIn]){
                NSString *isCollect = [dic objectForKey:@"isCollect"];
                if([isCollect isEqualToString:@"1"]){
                    model.isCollect = YES;
                }else{
                    model.isCollect = NO;
                }
            }else{//未登录让历史记录收藏全变成未收藏
                model.isCollect = NO;
            }
            
            [arr addObject:model];
        }
    }
    return arr;
}

//清空所有收藏
-(void)emptyCollect{
    for (int j = 0; j < _contentArr.count; j++) {
        symbolModel*dict2=_contentArr[j];
        dict2.isCollect =  NO;
    }
    for (int j = 0; j < _searchArr.count; j++) {
        symbolModel*dict2=_searchArr[j];
        dict2.isCollect =  NO;
    }
    for (int j = 0; j < _historyArr.count; j++) {
        symbolModel*dict2=_historyArr[j];
        dict2.isCollect =  NO;
    }
}

@end
