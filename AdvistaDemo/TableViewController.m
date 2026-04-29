#import "TableViewController.h"
#import "FeedsViewController.h"
#import "PopupViewController.h"
#import "RewardVideoViewController.h"
#import "SplashViewController.h"
#import <advista/advista.h>

@interface TableViewController ()<UITableViewDelegate,UITableViewDataSource>
@property(nonatomic,strong)UITableView *tableView;
@property(nonatomic,strong)NSArray<NSString *> *titles;
@property(nonatomic,strong)NSArray<NSString *> *details;
@property(nonatomic,strong)CAGradientLayer *gradientLayer;
@end

@implementation TableViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.title = @"HBY Demo";
    self.titles = @[@"开屏广告", @"原生广告", @"插屏广告", @"激励视频", @"设备信息"];
    self.details = @[@"Splash Ad", @"Native Feeds Ad", @"Interstitial Ad", @"Reward Video", @"SDK Device Info"];
    [self setupUI];
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    self.gradientLayer.frame = self.view.bounds;
}

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    if (@available(iOS 13.0, *)) {
        UINavigationBarAppearance *appearance = [[UINavigationBarAppearance alloc] init];
        [appearance configureWithTransparentBackground];
        appearance.titleTextAttributes = @{NSForegroundColorAttributeName: UIColor.whiteColor};
        self.navigationController.navigationBar.standardAppearance = appearance;
        self.navigationController.navigationBar.scrollEdgeAppearance = appearance;
    }
    self.navigationController.navigationBar.tintColor = UIColor.whiteColor;
}

- (void)setupUI {
    self.view.backgroundColor = UIColor.blackColor;
    self.gradientLayer = [CAGradientLayer layer];
    self.gradientLayer.colors = @[(id)[UIColor colorWithRed:0.10 green:0.14 blue:0.28 alpha:1.0].CGColor,(id)[UIColor colorWithRed:0.05 green:0.08 blue:0.18 alpha:1.0].CGColor];
    self.gradientLayer.startPoint = CGPointMake(0, 0);
    self.gradientLayer.endPoint = CGPointMake(1, 1);
    [self.view.layer insertSublayer:self.gradientLayer atIndex:0];

    UIView *header = [[UIView alloc] initWithFrame:CGRectMake(0, 0, self.view.bounds.size.width, 96)];
    UILabel *title = [[UILabel alloc] initWithFrame:CGRectMake(24, 20, 200, 34)];
    title.text = @"广告类型";
    title.font = [UIFont boldSystemFontOfSize:28];
    title.textColor = UIColor.whiteColor;
    [header addSubview:title];
    UILabel *sub = [[UILabel alloc] initWithFrame:CGRectMake(24, 58, 260, 20)];
    sub.text = @"基础加载示例，不包含 GroMore";
    sub.font = [UIFont systemFontOfSize:14];
    sub.textColor = [UIColor colorWithWhite:1 alpha:0.5];
    [header addSubview:sub];
    UILabel *sdk = [[UILabel alloc] initWithFrame:CGRectMake(header.bounds.size.width - 120, 28, 100, 20)];
    sdk.autoresizingMask = UIViewAutoresizingFlexibleLeftMargin;
    sdk.textAlignment = NSTextAlignmentRight;
    sdk.font = [UIFont systemFontOfSize:12];
    sdk.textColor = [UIColor colorWithWhite:1 alpha:0.35];
    sdk.text = [NSString stringWithFormat:@"SDK %@", [AdvistaSDK getVersion]];
    [header addSubview:sdk];

    self.tableView = [[UITableView alloc] initWithFrame:self.view.bounds style:UITableViewStyleInsetGrouped];
    self.tableView.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    self.tableView.delegate = self;
    self.tableView.dataSource = self;
    self.tableView.backgroundColor = UIColor.clearColor;
    self.tableView.tableHeaderView = header;
    [self.view addSubview:self.tableView];
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section { return self.titles.count; }

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    static NSString *cellId = @"cell";
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:cellId];
    if (!cell) {
        cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleSubtitle reuseIdentifier:cellId];
        cell.accessoryType = UITableViewCellAccessoryDisclosureIndicator;
    }
    cell.textLabel.text = self.titles[indexPath.row];
    cell.detailTextLabel.text = self.details[indexPath.row];
    cell.textLabel.textColor = UIColor.whiteColor;
    cell.detailTextLabel.textColor = [UIColor colorWithWhite:1 alpha:0.55];
    cell.backgroundColor = [UIColor colorWithWhite:1 alpha:0.08];
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    UIViewController *vc = nil;
    switch (indexPath.row) {
        case 0: vc = [[SplashViewController alloc] init]; vc.title = @"开屏广告"; break;
        case 1: vc = [[FeedsViewController alloc] init]; vc.title = @"原生广告"; break;
        case 2: vc = [[PopupViewController alloc] init]; vc.title = @"插屏广告"; break;
        case 3: vc = [[RewardVideoViewController alloc] init]; vc.title = @"激励视频"; break;
        case 4: [self showDeviceInfo]; return;
        default: break;
    }
    if (vc) { [self.navigationController pushViewController:vc animated:YES]; }
}

- (void)showDeviceInfo {
    NSString *info = [[AdvistaSDK getDeviceInfo] stringByReplacingOccurrencesOfString:@"," withString:@",\n"] ?: @"";
    UIViewController *vc = [[UIViewController alloc] init];
    vc.view.backgroundColor = [UIColor colorWithWhite:0 alpha:0.7];
    vc.modalPresentationStyle = UIModalPresentationOverFullScreen;
    UITextView *tv = [[UITextView alloc] initWithFrame:CGRectMake(20, 100, self.view.bounds.size.width - 40, self.view.bounds.size.height - 200)];
    tv.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    tv.backgroundColor = [UIColor colorWithRed:0.10 green:0.14 blue:0.28 alpha:1.0];
    tv.textColor = UIColor.whiteColor;
    tv.font = [UIFont systemFontOfSize:12];
    tv.layer.cornerRadius = 16;
    tv.editable = NO;
    tv.text = info;
    [vc.view addSubview:tv];
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(dismissPresentedController)];
    [vc.view addGestureRecognizer:tap];
    [self presentViewController:vc animated:YES completion:nil];
}

- (void)dismissPresentedController {
    [self.presentedViewController dismissViewControllerAnimated:YES completion:nil];
}

@end
