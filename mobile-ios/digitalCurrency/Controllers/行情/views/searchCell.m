//
//  searchCell.m
//  digitalCurrency
//
//  Created by 邵贤军 on 2021/6/30.
//  Copyright © 2021 BIZZAN. All rights reserved.
//

#import "searchCell.h"
@implementation searchCell


- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
}
-(void)configDataWithModel:(symbolModel*)model withtype:(int)type withIndex:(int)index{
    NSArray *array = [model.symbol componentsSeparatedByString:@"/"];
    self.namesLabel.text=[array firstObject];
    self.basesLabel.text=[NSString stringWithFormat:@"/%@",[array lastObject]];
    if (model.isCollect) {
        [self.collectBtn setImage:[UIImage imageNamed:@"collect"] forState:UIControlStateNormal];
    }else{
        [self.collectBtn setImage:[UIImage imageNamed:@"uncollect"] forState:UIControlStateNormal];
    }
    
    
}
- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

    // Configure the view for the selected state
}
- (IBAction)btnClick:(UIButton *)sender {
    
}


- (IBAction)checkAction:(UIButton *)sender {
    if (self.block) {
        self.block();
    }
}
@end
