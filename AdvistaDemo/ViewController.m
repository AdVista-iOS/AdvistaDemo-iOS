#import "ViewController.h"
#import "Constant.h"
#import "TableViewController.h"
#import "ToastUtil.h"
#import <advista/advista.h>

@interface ViewController () <UITextFieldDelegate, AdvistaInitListener>
@property (nonatomic, strong) CAGradientLayer *gradientLayer;
@property (nonatomic, strong) UIView *cardView;
@property (nonatomic, strong) UITextField *appIdTextField;
@property (nonatomic, strong) UIButton *sdkInitButton;
@property (nonatomic, strong) UIActivityIndicatorView *loadingIndicator;
@end

@implementation ViewController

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
    self.gradientLayer.frame = self.view.bounds;
    self.gradientLayer.colors = @[(id)[UIColor colorWithRed:0.10 green:0.14 blue:0.28 alpha:1.0].CGColor,(id)[UIColor colorWithRed:0.05 green:0.08 blue:0.18 alpha:1.0].CGColor];
    self.gradientLayer.startPoint = CGPointMake(0, 0);
    self.gradientLayer.endPoint = CGPointMake(1, 1);
    [self.view.layer insertSublayer:self.gradientLayer atIndex:0];

    UILabel *logoLabel = [[UILabel alloc] init];
    logoLabel.text = @"HBY";
    logoLabel.font = [UIFont boldSystemFontOfSize:42];
    logoLabel.textColor = UIColor.whiteColor;
    logoLabel.translatesAutoresizingMaskIntoConstraints = NO;
    [self.view addSubview:logoLabel];

    UILabel *taglineLabel = [[UILabel alloc] init];
    taglineLabel.text = @"iOS SDK Demo";
    taglineLabel.font = [UIFont systemFontOfSize:16 weight:UIFontWeightRegular];
    taglineLabel.textColor = [UIColor colorWithWhite:1.0 alpha:0.6];
    taglineLabel.translatesAutoresizingMaskIntoConstraints = NO;
    [self.view addSubview:taglineLabel];

    self.cardView = [[UIView alloc] init];
    self.cardView.backgroundColor = [UIColor colorWithWhite:1.0 alpha:0.08];
    self.cardView.layer.cornerRadius = 20;
    self.cardView.layer.borderWidth = 1;
    self.cardView.layer.borderColor = [UIColor colorWithWhite:1.0 alpha:0.15].CGColor;
    self.cardView.translatesAutoresizingMaskIntoConstraints = NO;
    [self.view addSubview:self.cardView];

    UILabel *appIdLabel = [[UILabel alloc] init];
    appIdLabel.text = @"App ID";
    appIdLabel.font = [UIFont systemFontOfSize:13 weight:UIFontWeightMedium];
    appIdLabel.textColor = [UIColor colorWithWhite:1.0 alpha:0.5];
    appIdLabel.translatesAutoresizingMaskIntoConstraints = NO;
    [self.cardView addSubview:appIdLabel];

    self.appIdTextField = [[UITextField alloc] init];
    self.appIdTextField.text = ADVISTA_APP_ID;
    self.appIdTextField.font = [UIFont systemFontOfSize:18 weight:UIFontWeightMedium];
    self.appIdTextField.textColor = UIColor.whiteColor;
    self.appIdTextField.keyboardType = UIKeyboardTypeNumberPad;
    self.appIdTextField.returnKeyType = UIReturnKeyDone;
    self.appIdTextField.delegate = self;
    self.appIdTextField.tintColor = [UIColor colorWithRed:0.40 green:0.80 blue:1.0 alpha:1.0];
    self.appIdTextField.translatesAutoresizingMaskIntoConstraints = NO;
    [self.cardView addSubview:self.appIdTextField];

    UIView *separator = [[UIView alloc] init];
    separator.backgroundColor = [UIColor colorWithWhite:1.0 alpha:0.2];
    separator.translatesAutoresizingMaskIntoConstraints = NO;
    [self.cardView addSubview:separator];

    self.sdkInitButton = [UIButton buttonWithType:UIButtonTypeCustom];
    [self.sdkInitButton setTitle:@"初始化 SDK" forState:UIControlStateNormal];
    self.sdkInitButton.titleLabel.font = [UIFont systemFontOfSize:18 weight:UIFontWeightSemibold];
    self.sdkInitButton.backgroundColor = [UIColor colorWithRed:0.25 green:0.60 blue:0.95 alpha:1.0];
    self.sdkInitButton.layer.cornerRadius = 14;
    self.sdkInitButton.translatesAutoresizingMaskIntoConstraints = NO;
    [self.sdkInitButton addTarget:self action:@selector(onInitButtonTapped) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:self.sdkInitButton];

    self.loadingIndicator = [[UIActivityIndicatorView alloc] initWithActivityIndicatorStyle:UIActivityIndicatorViewStyleMedium];
    self.loadingIndicator.color = UIColor.whiteColor;
    self.loadingIndicator.hidesWhenStopped = YES;
    self.loadingIndicator.translatesAutoresizingMaskIntoConstraints = NO;
    [self.view addSubview:self.loadingIndicator];

    UILabel *versionLabel = [[UILabel alloc] init];
    versionLabel.text = [NSString stringWithFormat:@"SDK v%@", [AdvistaSDK getVersion]];
    versionLabel.font = [UIFont systemFontOfSize:12 weight:UIFontWeightRegular];
    versionLabel.textColor = [UIColor colorWithWhite:1.0 alpha:0.35];
    versionLabel.translatesAutoresizingMaskIntoConstraints = NO;
    [self.view addSubview:versionLabel];

    [NSLayoutConstraint activateConstraints:@[
        [logoLabel.centerXAnchor constraintEqualToAnchor:self.view.centerXAnchor],
        [logoLabel.topAnchor constraintEqualToAnchor:self.view.safeAreaLayoutGuide.topAnchor constant:80],
        [taglineLabel.centerXAnchor constraintEqualToAnchor:self.view.centerXAnchor],
        [taglineLabel.topAnchor constraintEqualToAnchor:logoLabel.bottomAnchor constant:8],
        [self.cardView.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:28],
        [self.cardView.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor constant:-28],
        [self.cardView.topAnchor constraintEqualToAnchor:taglineLabel.bottomAnchor constant:56],
        [appIdLabel.leadingAnchor constraintEqualToAnchor:self.cardView.leadingAnchor constant:20],
        [appIdLabel.topAnchor constraintEqualToAnchor:self.cardView.topAnchor constant:20],
        [self.appIdTextField.leadingAnchor constraintEqualToAnchor:self.cardView.leadingAnchor constant:20],
        [self.appIdTextField.trailingAnchor constraintEqualToAnchor:self.cardView.trailingAnchor constant:-20],
        [self.appIdTextField.topAnchor constraintEqualToAnchor:appIdLabel.bottomAnchor constant:8],
        [self.appIdTextField.heightAnchor constraintEqualToConstant:36],
        [separator.leadingAnchor constraintEqualToAnchor:self.cardView.leadingAnchor constant:20],
        [separator.trailingAnchor constraintEqualToAnchor:self.cardView.trailingAnchor constant:-20],
        [separator.topAnchor constraintEqualToAnchor:self.appIdTextField.bottomAnchor constant:8],
        [separator.heightAnchor constraintEqualToConstant:1],
        [separator.bottomAnchor constraintEqualToAnchor:self.cardView.bottomAnchor constant:-20],
        [self.sdkInitButton.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:28],
        [self.sdkInitButton.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor constant:-28],
        [self.sdkInitButton.topAnchor constraintEqualToAnchor:self.cardView.bottomAnchor constant:28],
        [self.sdkInitButton.heightAnchor constraintEqualToConstant:56],
        [self.loadingIndicator.centerXAnchor constraintEqualToAnchor:self.view.centerXAnchor],
        [self.loadingIndicator.topAnchor constraintEqualToAnchor:self.sdkInitButton.bottomAnchor constant:20],
        [versionLabel.centerXAnchor constraintEqualToAnchor:self.view.centerXAnchor],
        [versionLabel.bottomAnchor constraintEqualToAnchor:self.view.safeAreaLayoutGuide.bottomAnchor constant:-20],
    ]];
}

- (void)onInitButtonTapped {
    NSString *appId = self.appIdTextField.text;
    if (appId.length == 0) {
        [ToastUtil showToast:@"请输入 App ID"];
        return;
    }
    [self.view endEditing:YES];
    self.sdkInitButton.enabled = NO;
    [self.loadingIndicator startAnimating];
    [self.sdkInitButton setTitle:@"初始化中..." forState:UIControlStateNormal];

    AdvistaSDKConfig *config = [[AdvistaSDKConfig alloc] init];
    config.appId = appId;
    config.bundleId = [[NSBundle mainBundle] bundleIdentifier] ?: @"com.example";
    config.debugMode = YES;
    [[AdvistaSDK sharedInstance] setupWithConf:config listener:self];
}

- (void)onInitSuccess {
    dispatch_async(dispatch_get_main_queue(), ^{
        [self.loadingIndicator stopAnimating];
        self.sdkInitButton.enabled = YES;
        [self.sdkInitButton setTitle:@"初始化 SDK" forState:UIControlStateNormal];
        [ToastUtil showToast:@"SDK 初始化成功"];
        TableViewController *tableVC = [[TableViewController alloc] init];
        UINavigationController *navVC = [[UINavigationController alloc] initWithRootViewController:tableVC];
        navVC.modalPresentationStyle = UIModalPresentationFullScreen;
        navVC.navigationBar.barStyle = UIBarStyleBlack;
        navVC.navigationBar.tintColor = UIColor.whiteColor;
        [self presentViewController:navVC animated:YES completion:nil];
    });
}

- (void)onInitFailed:(NSInteger)code errorMsg:(NSString *)errorMsg {
    dispatch_async(dispatch_get_main_queue(), ^{
        [self.loadingIndicator stopAnimating];
        self.sdkInitButton.enabled = YES;
        [self.sdkInitButton setTitle:@"初始化 SDK" forState:UIControlStateNormal];
        [ToastUtil showToast:[NSString stringWithFormat:@"初始化失败(%ld): %@", (long)code, errorMsg ?: @""] duration:2.2];
    });
}

- (void)dismissKeyboard { [self.view endEditing:YES]; }
- (BOOL)textFieldShouldReturn:(UITextField *)textField { [textField resignFirstResponder]; return YES; }

@end
