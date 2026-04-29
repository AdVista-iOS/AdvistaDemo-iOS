#import "FeedsViewController.h"
#import "Constant.h"
#import "ToastUtil.h"
#import <advista/advista.h>
#import <advista/AdvistaBaseAdView.h>

@interface FeedsViewController ()
@property (nonatomic, strong) UITextField *sposIdTextField;
@property (nonatomic, strong) UILabel *scaleLabel;
@property (nonatomic, strong) UISlider *scaleSlider;
@property (nonatomic, strong) UISwitch *shakeSwitch;
@property (nonatomic, strong) UIStackView *actionStack;
@property (nonatomic, strong) UIView *adContainerView;
@property (nonatomic, strong) CAGradientLayer *gradientLayer;
@end

@implementation FeedsViewController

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

    self.sposIdTextField = [self makeTextField:ADVISTA_FEEDS_ID];
    [self.view addSubview:self.sposIdTextField];

    UIView *separator = [self makeSeparator];
    [self.view addSubview:separator];

    UILabel *shakeLabel = [self makeOptionLabel:@"摇一摇"];
    [self.view addSubview:shakeLabel];

    self.shakeSwitch = [[UISwitch alloc] init];
    self.shakeSwitch.onTintColor = [UIColor colorWithRed:0.25 green:0.60 blue:0.95 alpha:1.0];
    self.shakeSwitch.translatesAutoresizingMaskIntoConstraints = NO;
    [self.view addSubview:self.shakeSwitch];

    self.scaleLabel = [[UILabel alloc] init];
    self.scaleLabel.text = @"宽度比例: 100%";
    self.scaleLabel.font = [UIFont systemFontOfSize:13 weight:UIFontWeightMedium];
    self.scaleLabel.textColor = [UIColor colorWithWhite:1.0 alpha:0.56];
    self.scaleLabel.translatesAutoresizingMaskIntoConstraints = NO;
    [self.view addSubview:self.scaleLabel];

    self.scaleSlider = [[UISlider alloc] init];
    self.scaleSlider.minimumValue = 0.5;
    self.scaleSlider.maximumValue = 1.0;
    self.scaleSlider.value = 1.0;
    self.scaleSlider.minimumTrackTintColor = [UIColor colorWithRed:0.25 green:0.60 blue:0.95 alpha:1.0];
    self.scaleSlider.translatesAutoresizingMaskIntoConstraints = NO;
    [self.scaleSlider addTarget:self action:@selector(onSliderChanged:) forControlEvents:UIControlEventValueChanged];
    [self.view addSubview:self.scaleSlider];

    UIButton *loadShowBtn = [self makeButton:@"加载并展示" action:@selector(loadAndShow) primary:YES];
    UIButton *loadBtn = [self makeButton:@"仅加载" action:@selector(loadAd) primary:NO];
    UIButton *showBtn = [self makeButton:@"展示" action:@selector(showAd) primary:NO];
    UIButton *readyBtn = [self makeButton:@"检查就绪" action:@selector(checkReady) primary:NO];

    self.actionStack = [[UIStackView alloc] initWithArrangedSubviews:@[loadBtn, showBtn, readyBtn]];
    self.actionStack.axis = UILayoutConstraintAxisHorizontal;
    self.actionStack.distribution = UIStackViewDistributionFillEqually;
    self.actionStack.spacing = 10;
    self.actionStack.translatesAutoresizingMaskIntoConstraints = NO;
    [self.view addSubview:loadShowBtn];
    [self.view addSubview:self.actionStack];

    self.adContainerView = [[UIView alloc] init];
    self.adContainerView.backgroundColor = [UIColor colorWithWhite:1.0 alpha:0.06];
    self.adContainerView.layer.cornerRadius = 16;
    self.adContainerView.layer.borderWidth = 1;
    self.adContainerView.layer.borderColor = [UIColor colorWithWhite:1.0 alpha:0.12].CGColor;
    self.adContainerView.hidden = YES;
    self.adContainerView.translatesAutoresizingMaskIntoConstraints = NO;
    [self.view addSubview:self.adContainerView];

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
        [self.scaleLabel.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:24],
        [self.scaleLabel.topAnchor constraintEqualToAnchor:shakeLabel.bottomAnchor constant:22],
        [self.scaleSlider.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:24],
        [self.scaleSlider.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor constant:-24],
        [self.scaleSlider.topAnchor constraintEqualToAnchor:self.scaleLabel.bottomAnchor constant:8],
        [loadShowBtn.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:24],
        [loadShowBtn.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor constant:-24],
        [loadShowBtn.topAnchor constraintEqualToAnchor:self.scaleSlider.bottomAnchor constant:34],
        [loadShowBtn.heightAnchor constraintEqualToConstant:52],
        [self.actionStack.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:24],
        [self.actionStack.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor constant:-24],
        [self.actionStack.topAnchor constraintEqualToAnchor:loadShowBtn.bottomAnchor constant:12],
        [self.actionStack.heightAnchor constraintEqualToConstant:44],
        [self.adContainerView.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:16],
        [self.adContainerView.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor constant:-16],
        [self.adContainerView.topAnchor constraintEqualToAnchor:self.actionStack.bottomAnchor constant:18],
        [self.adContainerView.bottomAnchor constraintLessThanOrEqualToAnchor:self.view.safeAreaLayoutGuide.bottomAnchor constant:-16],
        [self.adContainerView.heightAnchor constraintGreaterThanOrEqualToConstant:120]
    ]];
}

- (void)onSliderChanged:(UISlider *)slider {
    self.scaleLabel.text = [NSString stringWithFormat:@"宽度比例: %.0f%%", slider.value * 100.0];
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
    if (self.isLoading) {
        [ToastUtil showToast:@"广告加载中，请勿重复操作"];
        return;
    }

    AdLoadParamsBuilder *builder = [[AdLoadParamsBuilder alloc] init];
    [builder setSposId:self.sposIdTextField.text];
    [builder setMute:YES];
    [builder setShake:self.shakeSwitch.isOn];
    [builder setSizeToFit:NO];
    CGFloat width = UIScreen.mainScreen.bounds.size.width * self.scaleSlider.value;
    [builder setAdSize:CGSizeMake(width, 0)];
    self.isLoading = YES;
    [[AdvistaSDK sharedInstance] loadNativeAdWithParams:builder.build listener:self];
    [ToastUtil showToast:@"开始加载原生广告"];
}

- (void)showAd {
    if (!(self.feedsAd && self.feedsAd.isReady)) {
        [ToastUtil showToast:@"广告未就绪，请先加载"];
        return;
    }

    UIView *oldContainer = [self.view viewWithTag:9001];
    if (oldContainer) {
        [oldContainer removeFromSuperview];
    }

    self.adContainerView.hidden = YES;
    [self.feedsAd renderAdView];
    AdvistaBaseAdView *adView = [self.feedsAd getAdView];
    if (!adView) {
        [ToastUtil showToast:@"广告视图为空"];
        return;
    }

    if (adView.superview) {
        [adView removeFromSuperview];
    }

    [self.view layoutIfNeeded];
    CGFloat topY = CGRectGetMaxY(self.actionStack.frame) + 18.0;
    CGFloat adWidth = self.view.bounds.size.width;

    UIView *container = [[UIView alloc] initWithFrame:CGRectMake(16.0, topY, adWidth, 0.0)];
    container.tag = 9001;
    container.clipsToBounds = NO;
    container.backgroundColor = [UIColor colorWithWhite:1.0 alpha:0.06];
    container.layer.borderWidth = 1.0;
    container.layer.borderColor = [UIColor colorWithWhite:1.0 alpha:0.12].CGColor;

    adView.translatesAutoresizingMaskIntoConstraints = YES;
    CGRect adFrame = adView.frame;
    adFrame.origin = CGPointZero;
    if (adFrame.size.width <= 0.0) {
        adFrame.size.width = adWidth;
    }
    adView.frame = adFrame;
    [container addSubview:adView];
    [self.view addSubview:container];
    container.frame = CGRectMake(0, topY, CGRectGetWidth(adView.frame), CGRectGetHeight(adView.frame));
}

- (void)checkReady {
    if (!self.feedsAd) {
        [ToastUtil showToast:@"请先加载广告"];
        return;
    }
    [ToastUtil showToast:self.feedsAd.isReady ? @"广告准备就绪" : @"广告未准备就绪"];
}

- (void)onAdLoaded:(AdvistaTemplateAd *)ad {
    self.feedsAd = ad;
    [ToastUtil showToast:@"广告加载成功"];
}

- (void)onResourceReady {
    self.isLoading = NO;
    [ToastUtil showToast:@"广告资源已就绪"];
    if (self.loadShow) {
        self.loadShow = NO;
        [self showAd];
    }
}

- (void)onAdFailedToLoad:(NSInteger)code errorMsg:(NSString *)errorMsg {
    self.isLoading = NO;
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
