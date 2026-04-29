#import "RewardVideoViewController.h"
#import "Constant.h"
#import "ToastUtil.h"
#import <advista/advista.h>

@interface RewardVideoViewController ()
@property (nonatomic, strong) UITextField *sposIdTextField;
@property (nonatomic, strong) UISwitch *shakeSwitch;
@property (nonatomic, strong) CAGradientLayer *gradientLayer;
@end

@implementation RewardVideoViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    [self setupUI];
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(dismissKeyboard)];
    tap.cancelsTouchesInView = NO;
    [self.view addGestureRecognizer:tap];
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    self.gradientLayer.frame = self.view.bounds;
}

- (void)setupUI {
    self.view.backgroundColor = UIColor.blackColor;
    self.gradientLayer = [CAGradientLayer layer];
    self.gradientLayer.colors = @[
        (id)[UIColor colorWithRed:0.10 green:0.14 blue:0.28 alpha:1.0].CGColor,
        (id)[UIColor colorWithRed:0.05 green:0.08 blue:0.18 alpha:1.0].CGColor
    ];
    self.gradientLayer.startPoint = CGPointMake(0, 0);
    self.gradientLayer.endPoint = CGPointMake(1, 1);
    [self.view.layer insertSublayer:self.gradientLayer atIndex:0];

    UILabel *header = [self makeSectionHeader:@"广告位 ID"];
    [self.view addSubview:header];

    self.sposIdTextField = [self makeTextField:ADVISTA_REWARD_ID];
    [self.view addSubview:self.sposIdTextField];

    UIView *separator = [self makeSeparator];
    [self.view addSubview:separator];

    UILabel *shakeLabel = [self makeOptionLabel:@"摇一摇"];
    [self.view addSubview:shakeLabel];

    self.shakeSwitch = [[UISwitch alloc] init];
    self.shakeSwitch.onTintColor = [UIColor colorWithRed:0.25 green:0.60 blue:0.95 alpha:1.0];
    self.shakeSwitch.translatesAutoresizingMaskIntoConstraints = NO;
    [self.view addSubview:self.shakeSwitch];

    UIButton *loadShowBtn = [self makeButton:@"加载并展示" action:@selector(loadAndShow) primary:YES];
    UIButton *loadBtn = [self makeButton:@"仅加载" action:@selector(loadAd) primary:NO];
    UIButton *showBtn = [self makeButton:@"展示" action:@selector(showAd) primary:NO];
    UIButton *readyBtn = [self makeButton:@"检查就绪" action:@selector(checkReady) primary:NO];

    UIStackView *stack = [[UIStackView alloc] initWithArrangedSubviews:@[loadBtn, showBtn, readyBtn]];
    stack.axis = UILayoutConstraintAxisHorizontal;
    stack.distribution = UIStackViewDistributionFillEqually;
    stack.spacing = 10;
    stack.translatesAutoresizingMaskIntoConstraints = NO;
    [self.view addSubview:loadShowBtn];
    [self.view addSubview:stack];

    [NSLayoutConstraint activateConstraints:@[
        [header.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:24],
        [header.topAnchor constraintEqualToAnchor:self.view.safeAreaLayoutGuide.topAnchor constant:24],
        [self.sposIdTextField.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:24],
        [self.sposIdTextField.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor constant:-24],
        [self.sposIdTextField.topAnchor constraintEqualToAnchor:header.bottomAnchor constant:10],
        [self.sposIdTextField.heightAnchor constraintEqualToConstant:44],
        [separator.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:24],
        [separator.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor constant:-24],
        [separator.topAnchor constraintEqualToAnchor:self.sposIdTextField.bottomAnchor constant:4],
        [separator.heightAnchor constraintEqualToConstant:1],
        [shakeLabel.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:24],
        [shakeLabel.topAnchor constraintEqualToAnchor:separator.bottomAnchor constant:22],
        [self.shakeSwitch.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor constant:-24],
        [self.shakeSwitch.centerYAnchor constraintEqualToAnchor:shakeLabel.centerYAnchor],
        [loadShowBtn.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:24],
        [loadShowBtn.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor constant:-24],
        [loadShowBtn.topAnchor constraintEqualToAnchor:shakeLabel.bottomAnchor constant:34],
        [loadShowBtn.heightAnchor constraintEqualToConstant:52],
        [stack.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:24],
        [stack.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor constant:-24],
        [stack.topAnchor constraintEqualToAnchor:loadShowBtn.bottomAnchor constant:12],
        [stack.heightAnchor constraintEqualToConstant:44]
    ]];
}

- (void)loadAndShow {
    self.loadShow = YES;
    [self buildAndLoad];
}

- (void)loadAd {
    self.loadShow = NO;
    [self buildAndLoad];
}

- (void)buildAndLoad {
    if (self.sposIdTextField.text.length == 0) {
        [ToastUtil showToast:@"请输入广告位 ID"];
        return;
    }

    AdLoadParamsBuilder *builder = [[AdLoadParamsBuilder alloc] init];
    [builder setSposId:self.sposIdTextField.text];
    [builder setMute:YES];
    [builder setShake:self.shakeSwitch.isOn];
    [[AdvistaSDK sharedInstance] loadRewardVideoWithParams:builder.build listener:self];
    [ToastUtil showToast:@"开始加载激励视频"];
}

- (void)showAd {
    if (self.rewardVideoAd && self.rewardVideoAd.isReady) {
        UIWindow *targetWindow = self.view.window ?: UIApplication.sharedApplication.windows.firstObject;
        [self.rewardVideoAd showAdInWindow:targetWindow];
    } else {
        [ToastUtil showToast:@"广告未就绪，请先加载"];
    }
}

- (void)checkReady {
    if (!self.rewardVideoAd) {
        [ToastUtil showToast:@"请先加载广告"];
        return;
    }
    [ToastUtil showToast:self.rewardVideoAd.isReady ? @"广告准备就绪" : @"广告未准备就绪"];
}

- (void)onAdLoaded:(AdvistaTemplateAd *)ad {
    self.rewardVideoAd = ad;
    [ToastUtil showToast:@"广告加载成功"];
}

- (void)onResourceReady {
    [ToastUtil showToast:@"广告资源已就绪"];
    if (self.loadShow) {
        [self showAd];
    }
}

- (void)onAdFailedToLoad:(NSInteger)code errorMsg:(NSString *)errorMsg {
    [ToastUtil showToast:[NSString stringWithFormat:@"加载失败(%ld): %@", (long)code, errorMsg ?: @""] duration:2.2];
}

- (void)onShowError:(NSInteger)code errorMsg:(NSString *)errorMsg {
    [ToastUtil showToast:[NSString stringWithFormat:@"展示失败(%ld): %@", (long)code, errorMsg ?: @""] duration:2.2];
}

- (void)onAdClicked {
    [ToastUtil showToast:@"广告点击"];
}

- (void)onAdClosed {
    [ToastUtil showToast:@"广告关闭"];
}

- (void)onAdExposure {
    [ToastUtil showToast:@"广告曝光"];
}

- (void)onRewardVerify:(AdvistaRewardInfo *)rewardInfo {
    NSString *status = rewardInfo.rewardValid ? @"成功" : @"失败";
    NSString *message = [NSString stringWithFormat:@"奖励回调%@ - %@:%ld", status, rewardInfo.rewardName ?: @"", (long)rewardInfo.rewardAmount];
    [ToastUtil showToast:message duration:2.2];
}

- (void)onVideoPlayFinished {
    [ToastUtil showToast:@"视频播放结束"];
}

- (UILabel *)makeSectionHeader:(NSString *)text {
    UILabel *label = [[UILabel alloc] init];
    label.text = text;
    label.font = [UIFont systemFontOfSize:13 weight:UIFontWeightMedium];
    label.textColor = [UIColor colorWithWhite:1.0 alpha:0.56];
    label.translatesAutoresizingMaskIntoConstraints = NO;
    return label;
}

- (UITextField *)makeTextField:(NSString *)value {
    UITextField *textField = [[UITextField alloc] init];
    textField.text = value;
    textField.font = [UIFont systemFontOfSize:17 weight:UIFontWeightMedium];
    textField.textColor = UIColor.whiteColor;
    textField.tintColor = [UIColor colorWithRed:0.40 green:0.80 blue:1.0 alpha:1.0];
    textField.returnKeyType = UIReturnKeyDone;
    textField.delegate = self;
    textField.translatesAutoresizingMaskIntoConstraints = NO;
    return textField;
}

- (UIView *)makeSeparator {
    UIView *view = [[UIView alloc] init];
    view.backgroundColor = [UIColor colorWithWhite:1.0 alpha:0.15];
    view.translatesAutoresizingMaskIntoConstraints = NO;
    return view;
}

- (UILabel *)makeOptionLabel:(NSString *)text {
    UILabel *label = [[UILabel alloc] init];
    label.text = text;
    label.font = [UIFont systemFontOfSize:15 weight:UIFontWeightMedium];
    label.textColor = UIColor.whiteColor;
    label.translatesAutoresizingMaskIntoConstraints = NO;
    return label;
}

- (UIButton *)makeButton:(NSString *)title action:(SEL)action primary:(BOOL)primary {
    UIButton *button = [UIButton buttonWithType:UIButtonTypeCustom];
    [button setTitle:title forState:UIControlStateNormal];
    button.titleLabel.font = [UIFont systemFontOfSize:15 weight:UIFontWeightSemibold];
    button.backgroundColor = primary ? [UIColor colorWithRed:0.25 green:0.60 blue:0.95 alpha:1.0] : [UIColor colorWithWhite:1.0 alpha:0.12];
    button.layer.cornerRadius = 12;
    button.translatesAutoresizingMaskIntoConstraints = NO;
    [button addTarget:self action:action forControlEvents:UIControlEventTouchUpInside];
    return button;
}

- (void)dismissKeyboard {
    [self.view endEditing:YES];
}

- (BOOL)textFieldShouldReturn:(UITextField *)textField {
    [textField resignFirstResponder];
    return YES;
}

@end
