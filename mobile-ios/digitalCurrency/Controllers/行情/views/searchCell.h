//
//  searchCell.h
//  digitalCurrency
//
//  Created by 邵贤军 on 2021/6/30.
//  Copyright © 2021 BIZZAN. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "symbolModel.h"



typedef void(^collectBtnBlock)(void);

@interface searchCell : UITableViewCell

@property (weak, nonatomic) IBOutlet UILabel *namesLabel;
@property (weak, nonatomic) IBOutlet UILabel *basesLabel;
@property (weak, nonatomic) IBOutlet UIButton *collectBtn;
@property (nonatomic, copy) collectBtnBlock block;

-(void)configDataWithModel:(symbolModel*)model withtype:(int)type withIndex:(int)index;


- (IBAction)checkAction:(UIButton *)sender;
@end

