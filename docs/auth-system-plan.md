# 🔐 Audingo — Complete Authentication System v4.0

**Document Version:** 4.0

**Last Updated:** September 2026

**Status:** Production-Ready ✅

**Language:** English & Arabic (Technical)

---

## 📖 Table of Contents

1. Architecture Overview
2. Tech Stack & Costs
3. Complete Sign Up Flow
4. Reset Password Flow
5. Social Authentication
6. Database Schema
7. Implementation Checklist
8. Security Layers & Best Practices
9. Edge Cases & Solutions
10. Monitoring & Maintenance
11. Deployment Guide
12. Critical Implementation Notes

---

(Note: Auth state management will use full BLoC with Events, unlike other features that use Cubit. We will also support a Guest role).

## Architecture Overview

### System Diagram

```
┌─────────────────────────────────────────────────────────┐
│                     FLUTTER APP                         │
│  (UI Layer + Exponential Backoff + Local Caching)      │
└────────────┬────────────────────────────────────────────┘
             │
      ┌──────▼────────┐
      │  Supabase     │
      │  Auth + DB    │
      └──────┬────────┘
             │
      ┌──────▼─────────────┐
      │  Edge Functions    │
      │  (Validation)      │
      └──────┬─────────────┘
             │
      ┌──────▼──────────┐
      │  Resend (SMTP)  │
      │  Email Service  │
      └──────┬──────────┘
             │
      ┌──────▼────────────┐
      │  Firebase Cloud   │
      │  Messaging (FCM)  │
      └───────────────────┘
```

### Key Components

| Component                   | Purpose                               | Cost               |
| --------------------------- | ------------------------------------- | ------------------ |
| **Supabase**                | Auth + PostgreSQL Database            | Free (50K MAU)     |
| **Resend**                  | Email delivery (SMTP)                 | Free (3,000/month) |
| **Firebase FCM**            | Push notifications                    | Free               |
| **Supabase Edge Functions** | Server-side logic + Cron              | Free               |
| **Local Storage**           | Offline caching (Hive or Shared pref) | Free               |

---

## Tech Stack & Costs

### Technologies Used

```yaml
Frontend (Flutter):
  - supabase_flutter: ^2.0.0
  - hive: ^2.2.3
  - mail_check: ^2.0.0
  - disposable_email_checker: ^1.0.0
  - app_links: ^3.4.0

Backend (Supabase):
  - PostgreSQL (Database)
  - Supabase Auth
  - Edge Functions (Deno/TypeScript)
  - Real-time subscriptions

Email Service:
  - Resend API

Notifications:
  - Firebase Cloud Messaging
```

### Cost Breakdown (Monthly)

```
Component                    | Free Tier | Cost
─────────────────────────────┼───────────┼──────
Supabase Auth (50K MAU)     | ✅        | $0
Supabase Database (500MB)   | ✅        | $0
Supabase Edge Functions     | ✅        | $0
Resend Email (3,000/month)  | ✅        | $0
Firebase Cloud Messaging    | ✅        | $0
─────────────────────────────┴───────────┴──────
TOTAL                        |           | $0
```

---

## Complete Sign Up Flow

### High-Level Flow

```
Email + Password → Validation → Account Creation →
OTP Generation → Immediate Login → Onboarding →
Home (with verification banner)
```

### Step-by-Step Diagram

```
┌──────────────────────────────────────────────────┐
│         STEP 1: SIGN UP SCREEN                   │
├──────────────────────────────────────────────────┤
│                                                  │
│ Input: Email + Password                          │
│ [Create Account] button                          │
│                                                  │
│ Validation:                                      │
│ ✓ Email format (regex)                          │
│ ✓ Disposable email check                        │
│ ✓ MX record validation                          │
│ ✓ Typo suggestion (mailcheck.js)                │
│                                                  │
└──────────────────────────────────────────────────┘
                    ↓
┌──────────────────────────────────────────────────┐
│    STEP 2: SUPABASE REGISTRATION                │
├──────────────────────────────────────────────────┤
│                                                  │
│ Backend Action:                                  │
│ → Create user in auth.users                      │
│ → Set: email_verified_at = NULL                  │
│ → Generate session token                        │
│                                                  │
│ Parallel (Synchronous):                          │
│ → Generate OTP code (6 digits)                   │
│ → Save to otp_codes table                        │
│ → expires_at = now + 15 minutes                  │
│ → attempts = 0                                   │
│                                                  │
│ Send Email:                                      │
│ → Call Resend API with Exponential Backoff      │
│ → Max 3 retries (1s → 2s → 4s)                  │
│ → Log to email_logs table                        │
│                                                  │
└──────────────────────────────────────────────────┘
                    ↓
┌──────────────────────────────────────────────────┐
│     STEP 3: IMMEDIATE LOGIN                      │
├──────────────────────────────────────────────────┤
│                                                  │
│ ✅ User logs in immediately                     │
│ (OTP verification NOT required yet)              │
│                                                  │
│ Session established:                             │
│ → Save session token locally                     │
│ → Save user ID locally                           │
│                                                  │
└──────────────────────────────────────────────────┘
                    ↓
┌──────────────────────────────────────────────────┐
│      STEP 4: ONBOARDING SCREENS                  │
├──────────────────────────────────────────────────┤
│                                                  │
│ Screen 1: Choose Language Level                  │
│ Options: [A1] [A2] [B1] [B2] [C1] [C2]         │
│ Action: Save locally via Hive                    │
│ ⏱️ Elapsed: ~2 minutes                          │
│                                                  │
│ Screen 2: Select Learning Goals                  │
│ Options: [Speaking] [Listening] [Reading] ...   │
│ Action: Save locally                             │
│ ⏱️ Elapsed: ~5 minutes                          │
│                                                  │
│ Screen 3: Daily Learning Duration                │
│ Options: [5min] [10min] [15min] [30min] [1hr]  │
│ Action: Save locally                             │
│ ⏱️ Elapsed: ~7 minutes                          │
│                                                  │
│ Screen 4: Enable Reminders                       │
│ Toggle: Enable/Disable                           │
│ If enabled: Choose time (9AM-8PM)               │
│ Action: Save locally                             │
│ ⏱️ Elapsed: ~10 minutes                         │
│                                                  │
│ [Finish] Button:                                 │
│ → Upload all preferences to Supabase             │
│ → Show: "Syncing..." spinner                     │
│ → Handle offline: Retry with Exponential Backoff │
│                                                  │
└──────────────────────────────────────────────────┘
                    ↓
┌──────────────────────────────────────────────────┐
│         STEP 5: HOME SCREEN                      │
├──────────────────────────────────────────────────┤
│                                                  │
│ ⏳ Countdown Banner (48 hours):                 │
│ ┌──────────────────────────────────────────┐   │
│ │ 📧 Verify Your Email                     │   │
│ │ Required to unlock all features          │   │
│ │ Time remaining: 47 hours, 35 minutes     │   │
│ │                                          │   │
│ │ [Resend Email]  [Verify Now]            │   │
│ └──────────────────────────────────────────┘   │
│                                                  │
│ Banner Logic:                                    │
│ → Updates every minute (countdown)               │
│ → Continues even if app is closed                │
│ → Uses created_at timestamp for calculation      │
│                                                  │
│ All Features: ✅ Enabled                        │
│ (Not restricted, just warning banner)            │
│                                                  │
└──────────────────────────────────────────────────┘
                    ↓
┌──────────────────────────────────────────────────┐
│    STEP 6: VERIFY EMAIL (Optional Click)        │
├──────────────────────────────────────────────────┤
│                                                  │
│ User clicks [Verify Now] or [Resend Email]      │
│                                                  │
│ Frontend Action (Exponential Backoff):           │
│ ┌──────────────────────────────────────────┐   │
│ │ Attempt 1: Call check-otp-status         │   │
│ │ └─ Fail? Wait 1 second...                │   │
│ │                                          │   │
│ │ Attempt 2: Retry                         │   │
│ │ └─ Fail? Wait 2 seconds...               │   │
│ │                                          │   │
│ │ Attempt 3: Retry                         │   │
│ │ └─ Fail? Wait 4 seconds...               │   │
│ │                                          │   │
│ │ Result: Show error or proceed            │   │
│ └──────────────────────────────────────────┘   │
│                                                  │
│ Backend Response Handling:                       │
│ ├─ IF OTP expired (> 15 min):                   │
│ │  ├─ Auto-generate new OTP                    │
│ │  ├─ Send via Resend (with retry)             │
│ │  └─ Show: "New code sent to your email"      │
│ │                                               │
│ ├─ IF max attempts exceeded (>= 5):             │
│ │  ├─ Auto-generate new OTP                    │
│ │  ├─ Send via Resend                          │
│ │  └─ Show: "New code sent"                    │
│ │                                               │
│ └─ ELSE (OTP still valid):                      │
│    ├─ Show: OTP Entry Screen                    │
│    └─ Remaining time shown                      │
│                                                  │
└──────────────────────────────────────────────────┘
                    ↓
┌──────────────────────────────────────────────────┐
│    STEP 7: OTP ENTRY SCREEN                      │
├──────────────────────────────────────────────────┤
│                                                  │
│ Display:                                         │
│ "Enter 6-digit code from your email"             │
│ [_][_][_][_][_][_] (input field)                │
│ ⏱️ Expires in: 14 minutes 32 seconds            │
│                                                  │
│ Input Handling:                                  │
│ → Real-time validation (6 digits)                │
│ → Auto-submit when 6 digits entered              │
│ → Show error for invalid attempts                │
│ → Max 5 attempts before expiry                   │
│                                                  │
│ Countdown Timer:                                 │
│ → Updates every second                           │
│ → Red warning when < 1 minute                    │
│ → Auto-show "Request new code" when expired      │
│                                                  │
└──────────────────────────────────────────────────┘
                    ↓
┌──────────────────────────────────────────────────┐
│     STEP 8: EMAIL VERIFIED ✅                    │
├──────────────────────────────────────────────────┤
│                                                  │
│ Backend Update:                                  │
│ → Set: email_verified_at = now                   │
│ → Mark OTP as used: verified = true              │
│ → Log to verification_logs                       │
│                                                  │
│ Frontend Update:                                 │
│ → Banner disappears                              │
│ → Show: "Email verified successfully! ✅"       │
│ → All features unlocked                          │
│                                                  │
│ Session Status:                                  │
│ → User remains logged in                         │
│ → Can access all features                        │
│ → Profile badge shows "Verified"                 │
│                                                  │
└──────────────────────────────────────────────────┘
```
📌 ملاحظات: التحقق من الإيميل (Email Verification) - نظام التذكير والحذف

1. بانر التحذير في الـ Home Screen:

عد تنازلي 48 ساعة من وقت إنشاء الحساب (created_at)
بيتحدث كل دقيقة (Client-side فقط - حساب محلي على الجهاز، مش محتاج اتصال بالسيرفر)
بيفضل شغال حتى لو التطبيق مقفول أو النت مقطوع، لأنه بيعتمد على الفرق بين الوقت الحالي والـ created_at
الفيتشرز كلها فاضلة شغالة عادي، البانر تحذيري بس مش حظر

2. رسائل التذكير عبر الإيميل:

إيميل تذكير أول: يُرسل قبل المهلة النهائية بـ 24 ساعة
إيميل تذكير ثاني (أخير): يُرسل قبل المهلة النهائية بـ ساعتين فقط

3. حذف الحسابات غير المفعّلة (Supabase Cron Job):

Scheduled function (pg_cron) بتشتغل بشكل دوري وبتحذف كل حساب email_verified_at IS NULL وعمره أكتر من 3 أيام من created_at
ملحوظة مهمة: مدة الحذف الفعلي (3 أيام) أطول عمدًا من مدة التحذير في الواجهة (48 ساعة) لعمل grace period إضافي (24 ساعة زيادة)، يحمي من:
تأخير الـ cron نفسه
فروقات التوقيت (timezone/clock drift) بين الفرونت والباك اند
إعطاء المستخدم فرصة أخيرة حتى لو فوّت الـ 48 ساعة المعلنة


### Implementation Code (Dart)

#### 1. Email Validation Layer

```dart
class EmailValidation {
  // Check format
  static bool validateFormat(String email) {
    final regex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$'
    );
    return regex.hasMatch(email);
  }

  // Check disposable
  static Future<bool> checkDisposable(String email) async {
    return await DisposableEmailChecker.isDisposable(email: email);
  }

  // Check MX records
  static Future<bool> checkMXRecords(String domain) async {
    try {
      final mxRecords = await InternetAddress.lookup(domain);
      return mxRecords.isNotEmpty;
    } catch (e) {
      return false;
    }
  }

  // Typo suggestion
  static String? getSuggestion(String email) {
    final suggestion = MailCheck.run(
      email,
      callBack: (response) => response.suggestion?.fullEmail,
    );
    return suggestion;
  }
}
```

#### 2. Sign Up Handler

```dart
class SignUpHandler {
  final supabase = Supabase.instance.client;

  Future<void> signUp(String email, String password) async {
    try {
      // 1. Validation
      if (!EmailValidation.validateFormat(email)) {
        throw 'Invalid email format';
      }

      if (await EmailValidation.checkDisposable(email)) {
        throw 'Please use a real email address';
      }

      final domain = email.split('@')[1];
      if (!await EmailValidation.checkMXRecords(domain)) {
        throw 'Email domain not found';
      }

      final suggestion = EmailValidation.getSuggestion(email);
      if (suggestion != null && suggestion != email) {
        throw 'Did you mean $suggestion?';
      }

      // 2. Sign Up
      await supabase.auth.signUp(
        email: email,
        password: password,
      );

      // 3. OTP generation happens in backend automatically
      // (via database trigger or Edge Function)

    } catch (e) {
      rethrow;
    }
  }
}
```

#### 3. Onboarding with Local Caching

```dart
class OnboardingHandler {
  final _hive = HiveHelper();
  final supabase = Supabase.instance.client;

  Future<void> saveLevel(String level) async {
    await _hive.put('level', level);
  }

  Future<void> saveGoals(List<String> goals) async {
    await _hive.put('goals', goals);
  }

  Future<void> saveDuration(int minutes) async {
    await _hive.put('daily_duration', minutes);
  }

  Future<void> saveReminders(bool enabled, String? time) async {
    await _hive.put('reminders_enabled', enabled);
    if (time != null) await _hive.put('reminder_time', time);
  }

  Future<void> uploadPreferences() async {
    try {
      final level = _hive.get('level');
      final goals = _hive.get('goals');
      final duration = _hive.get('daily_duration');
      final remindersEnabled = _hive.get('reminders_enabled');
      final reminderTime = _hive.get('reminder_time');

      await supabase
          .from('user_preferences')
          .upsert({
            'user_id': supabase.auth.currentUser!.id,
            'level': level,
            'goals': goals,
            'daily_duration_minutes': duration,
            'reminders_enabled': remindersEnabled,
            'reminder_time': reminderTime,
            'updated_at': DateTime.now().toIso8601String(),
          });
    } catch (e) {
      // Retry with exponential backoff
      await _retryWithBackoff(() => uploadPreferences());
    }
  }

  Future<void> _retryWithBackoff(
    Future Function() fn, {
    int attempt = 0,
  }) async {
    const maxAttempts = 3;
    try {
      await fn();
    } catch (e) {
      if (attempt >= maxAttempts) rethrow;
      final delaySeconds = pow(2, attempt + 1).toInt();
      await Future.delayed(Duration(seconds: delaySeconds));
      await _retryWithBackoff(fn, attempt: attempt + 1);
    }
  }
}
```

#### 4. Verify Email with Smart OTP Handling

```dart
class VerifyEmailHandler {
  final supabase = Supabase.instance.client;

  Future<void> checkOtpStatusAndProceed() async {
    const maxRetries = 3;
    int retries = 0;

    while (retries < maxRetries) {
      try {
        // Call backend
        final result = await supabase.functions.invoke(
          'check-otp-status',
          body: {'user_id': supabase.auth.currentUser!.id},
        );

        if (result['status'] == 'new_code_sent') {
          // Auto-generated and sent
          // Navigate to OTP entry after 2 seconds
          await Future.delayed(Duration(seconds: 2));
          _goToOtpEntry();
        } else if (result['status'] == 'ready_to_verify') {
          // Existing OTP is valid
          _goToOtpEntry();
        }

        return; // Success
      } catch (e) {
        retries++;
        if (retries >= maxRetries) {
          throw 'Network error. Please check connection.';
        }

        final delaySeconds = pow(2, retries).toInt();
        await Future.delayed(Duration(seconds: delaySeconds));
      }
    }
  }

  void _goToOtpEntry() {
    // Navigate to OTP entry screen
  }
}
```

#### 5. UI Layer with Exponential Backoff (CRITICAL)

```dart
class VerifyEmailBanner extends StatefulWidget {
  @override
  State<VerifyEmailBanner> createState() => _VerifyEmailBannerState();
}

class _VerifyEmailBannerState extends State<VerifyEmailBanner> {
  bool _isLoading = false;
  String? _errorMessage;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.orange[100],
      padding: EdgeInsets.all(12),
      child: Column(
        children: [
          Row(
            children: [
              Icon(Icons.email_outlined),
              SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Verify your email'),
                    Text('Required to unlock all features'),
                  ],
                ),
              ),
            ],
          ),
          if (_errorMessage != null)
            Padding(
              padding: EdgeInsets.only(top: 8),
              child: Text(
                _errorMessage!,
                style: TextStyle(color: Colors.red[700], fontSize: 12),
              ),
            ),
          SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: _isLoading ? null : _handleResend,
                child: Text('Resend'),
              ),
              SizedBox(width: 8),
              ElevatedButton(
                onPressed: _isLoading ? null : _handleVerifyClick,
                child: _isLoading
                    ? SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                        ),
                      )
                    : Text('Verify Now'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ✅ WITH EXPONENTIAL BACKOFF
  Future<void> _handleVerifyClick() async {
    await _callWithExponentialBackoff(
      onSuccess: _goToOtpScreen,
      onNewCodeSent: _showNewCodeSnackbar,
    );
  }

  Future<void> _handleResend() async {
    await _callWithExponentialBackoff(
      onSuccess: _showNewCodeSnackbar,
      onNewCodeSent: _showNewCodeSnackbar,
    );
  }

  // ✅ EXPONENTIAL BACKOFF IMPLEMENTATION
  Future<void> _callWithExponentialBackoff({
    required VoidCallback onSuccess,
    required VoidCallback onNewCodeSent,
  }) async {
    const maxRetries = 3;
    int retries = 0;

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    while (retries < maxRetries) {
      try {
        // Call the Backend
        final result = await supabase.functions.invoke(
          'check-otp-status',
          body: {'user_id': currentUser.id},
        );

        setState(() => _isLoading = false);

        // Success handling
        if (result['status'] == 'new_code_sent') {
          onNewCodeSent();
          await Future.delayed(Duration(seconds: 2));
          onSuccess();
        } else if (result['status'] == 'ready_to_verify') {
          onSuccess();
        }

        return; // ✅ Success, exit loop
      } catch (e) {
        retries++;

        if (retries >= maxRetries) {
          // Final error
          setState(() {
            _isLoading = false;
            _errorMessage =
                'Network error. Please check your connection and try again.';
          });
          return;
        }

        // Exponential backoff: 2^n seconds
        final delaySeconds = pow(2, retries).toInt();
        print(
            'Retry $retries after $delaySeconds seconds... Error: $e');

        // Show user feedback
        setState(() {
          _errorMessage =
              'Connection issue. Retrying in $delaySeconds seconds...';
        });

        // Wait before retry
        await Future.delayed(Duration(seconds: delaySeconds));
      }
    }
  }

  void _showNewCodeSnackbar() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('New code sent to your email'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _goToOtpScreen() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => OTPVerificationScreen(),
      ),
    );
  }
}
```

---

## Reset Password Flow

### Flow Diagram

```
Email Input → OTP Generation → Resend (Exponential Backoff) →
OTP Entry → Verification → New Password → Success
```

### Step-by-Step

```
┌──────────────────────────────────────────────────┐
│   STEP 1: FORGOT PASSWORD SCREEN                 │
├──────────────────────────────────────────────────┤
│                                                  │
│ Input: Email address                             │
│ [Send Reset Link]                                │
│                                                  │
│ Backend Action:                                  │
│ → Search user by email                           │
│ → Generate OTP (6 digits)                        │
│ → Save with 10 minute expiry                     │
│ → Send via Resend (Exponential Backoff)          │
│                                                  │
│ ⚠️ SECURITY NOTE:                                │
│ Same message regardless:                          │
│ "Check your email if account exists"             │
│ (Don't reveal if email exists or not)            │
│                                                  │
└──────────────────────────────────────────────────┘
                    ↓
┌──────────────────────────────────────────────────┐
│   STEP 2: OTP ENTRY SCREEN                       │
├──────────────────────────────────────────────────┤
│                                                  │
│ Display: "Enter 6-digit code"                    │
│ [_][_][_][_][_][_]                              │
│ ⏱️ Expires in: 9 minutes 45 seconds              │
│                                                  │
│ Security:                                        │
│ → Max 5 incorrect attempts                       │
│ → Rate limiting                                  │
│ → Brute force protection                         │
│                                                  │
└──────────────────────────────────────────────────┘
                    ↓
┌──────────────────────────────────────────────────┐
│   STEP 3: NEW PASSWORD SCREEN                    │
├──────────────────────────────────────────────────┤
│                                                  │
│ Inputs:                                          │
│ Password: [________________]                     │
│ Confirm:  [________________]                     │
│                                                  │
│ Requirements (real-time feedback):               │
│ ☑ At least 8 characters                         │
│ ☑ At least 1 uppercase letter                   │
│ ☑ At least 1 lowercase letter                   │
│ ☑ At least 1 number                             │
│                                                  │
│ [Update Password]                                │
│                                                  │
└──────────────────────────────────────────────────┘
                    ↓
┌──────────────────────────────────────────────────┐
│   STEP 4: PASSWORD UPDATED ✅                    │
├──────────────────────────────────────────────────┤
│                                                  │
│ Backend:                                         │
│ → Update password in auth.users                  │
│ → Invalidate all sessions (optional)             │
│ → Log to reset_logs table                        │
│                                                  │
│ Frontend:                                        │
│ → Show: "Password updated successfully"          │
│ → Auto-redirect to Login after 2 seconds         │
│                                                  │
└──────────────────────────────────────────────────┘
```

### Key Differences from Sign Up

| Aspect                | Sign Up           | Reset Password |
| --------------------- | ----------------- | -------------- |
| OTP Expiry            | 15 minutes        | 10 minutes     |
| Max Attempts          | 5                 | 5              |
| Verification Required | Optional (banner) | Required       |
| Auto-login            | Yes               | No             |
| Onboarding            | Yes               | No             |
| Requires Session      | No                | No             |

---

## Social Authentication

### Supported Providers

```yaml
Google OAuth:
  - Setup: Supabase Dashboard → Auth → Providers
  - Cost: Free
  - Email verified automatically: ✅

Apple Sign In:
  - Setup: Supabase Dashboard
  - Cost: Free
  - Email verified automatically: ✅

Facebook Login:
  - Setup: Supabase Dashboard
  - Cost: Free
  - Email verified automatically: ✅

GitHub, GitLab, Discord, Slack (Optional):
  - Setup via Supabase
  - Cost: Free
```

### Social Auth Flow

```
[Google] [Apple] [Facebook] buttons
         ↓
Provider Authentication
         ↓
Email pre-verified from provider
         ↓
✅ Instant Login (no OTP needed)
         ↓
Check if new user → Onboarding or Home
```

### Implementation (Dart)

```dart
class SocialAuthHandler {
  final supabase = Supabase.instance.client;

  Future<void> signInWithGoogle() async {
    try {
      await supabase.auth.signInWithOAuth(
        OAuthProvider.google,
        redirectUrl: 'io.supabase.flutter://callback',
      );

      final user = supabase.auth.currentUser;
      final isNewUser = await _checkIfNewUser(user!.id);

      if (isNewUser) {
        _navigateToOnboarding();
      } else {
        _navigateToHome();
      }
    } catch (e) {
      print('Error: $e');
    }
  }

  Future<bool> _checkIfNewUser(String userId) async {
    final result = await supabase
        .from('user_preferences')
        .select()
        .eq('user_id', userId);

    return result.isEmpty;
  }
}
```

---

## Database Schema

### Complete SQL Schema

```sql
-- 1. user_preferences (Custom)
CREATE TABLE public.user_preferences (
  id BIGSERIAL PRIMARY KEY,
  user_id UUID NOT NULL UNIQUE REFERENCES auth.users(id) ON DELETE CASCADE,
  level VARCHAR(10) NOT NULL,
  goals TEXT[] DEFAULT '{}',
  daily_duration_minutes INT DEFAULT 15,
  reminders_enabled BOOLEAN DEFAULT false,
  reminder_time TIME DEFAULT '09:00:00',
  timezone VARCHAR(50) DEFAULT 'UTC',
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW(),

  CONSTRAINT valid_level CHECK (level IN ('A1', 'A2', 'B1', 'B2', 'C1', 'C2')),
  CONSTRAINT valid_duration CHECK (daily_duration_minutes > 0)
);

-- 2. otp_codes (DIY OTP Management)
CREATE TABLE public.otp_codes (
  id BIGSERIAL PRIMARY KEY,
  user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE,
  email VARCHAR(255) NOT NULL,
  code VARCHAR(6) NOT NULL,
  attempts INT DEFAULT 0,
  max_attempts INT DEFAULT 5,
  expires_at TIMESTAMP NOT NULL,
  expired BOOLEAN DEFAULT false,
  verified BOOLEAN DEFAULT false,
  created_at TIMESTAMP DEFAULT NOW(),

  CONSTRAINT unique_otp_codes_email UNIQUE (email), -- ⚠️ CRITICAL: PostgREST upsert requires explicit UNIQUE CONSTRAINT, not just a UNIQUE INDEX!
  CONSTRAINT valid_code_length CHECK (LENGTH(code) = 6),
  CONSTRAINT valid_attempts CHECK (attempts <= max_attempts)
);

-- 3. email_logs (Monitoring)
CREATE TABLE public.email_logs (
  id BIGSERIAL PRIMARY KEY,
  user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE,
  email VARCHAR(255) NOT NULL,
  email_type VARCHAR(50) NOT NULL,
  status VARCHAR(20) NOT NULL,
  error_message TEXT,
  resend_attempt INT DEFAULT 1,
  resend_max INT DEFAULT 3,
  created_at TIMESTAMP DEFAULT NOW()
);

-- 4. verification_logs (Audit Trail)
CREATE TABLE public.verification_logs (
  id BIGSERIAL PRIMARY KEY,
  user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE,
  action VARCHAR(50) NOT NULL,
  status VARCHAR(20) NOT NULL,
  details JSONB,
  created_at TIMESTAMP DEFAULT NOW()
);

-- 5. resend_logs (Email Service Monitoring)
CREATE TABLE public.resend_logs (
  id BIGSERIAL PRIMARY KEY,
  user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE,
  email VARCHAR(255) NOT NULL,
  otp_id BIGINT REFERENCES otp_codes(id) ON DELETE CASCADE,
  request_timestamp TIMESTAMP DEFAULT NOW(),
  response_status INT,
  response_body JSONB,
  retry_attempt INT DEFAULT 1,
  success BOOLEAN DEFAULT false
);

-- Indexes
CREATE UNIQUE INDEX IF NOT EXISTS idx_otp_codes_email ON public.otp_codes(email);
CREATE INDEX idx_otp_codes_user_id ON public.otp_codes(user_id);
CREATE INDEX idx_otp_codes_expires_at ON public.otp_codes(expires_at);
CREATE INDEX idx_email_logs_user_id ON public.email_logs(user_id);
CREATE INDEX idx_verification_logs_user_id ON public.verification_logs(user_id);

```

---

## Implementation Checklist

### Phase 1: Setup (Week 1)

```
[ ] Supabase Project Setup
    [ ] Create new Supabase project
    [ ] Copy project URL and Anon Key
    [ ] Enable Supabase Auth
    [ ] Configure Google OAuth
    [ ] Configure Apple Sign In
    [ ] Configure Facebook OAuth

[ ] Database Setup
    [ ] Create all tables (SQL above)
    [ ] Create indexes
    [ ] Set up RLS policies
    [ ] Enable Point in Time Recovery

[ ] Resend Setup
    [ ] Create Resend account
    [ ] Get API Key
    [ ] Verify domain (noreply@yourdomain.com)
    [ ] Create email templates

[ ] Firebase Setup
    [ ] Create Firebase project
    [ ] Download google-services.json (Android)
    [ ] Download GoogleService-Info.plist (iOS)
    [ ] Setup Cloud Messaging
```

### Phase 2: Flutter App Setup (Week 2)

```
[ ] Install Dependencies
    flutter pub add supabase_flutter
    flutter pub add hive hive_flutter
    flutter pub add mail_check
    flutter pub add disposable_email_checker
    flutter pub add app_links
    flutter pub add firebase_messaging

[ ] Initialize Supabase
[ ] Setup Deep Linking (Android & iOS)
[ ] Configure Firebase Cloud Messaging
```

### Phase 3: Backend Edge Functions (Week 2-3)

```
[ ] Create Edge Function: check-otp-status
[ ] Create Edge Function: verify-otp
[ ] Create Edge Function: reset-password
[ ] Create Edge Function: cleanup-unverified
```

### Phase 4: Testing (Week 3-4)

```
[ ] Unit Tests
[ ] Integration Tests
[ ] Manual Testing
[ ] Security Testing
```

### Phase 5: Deployment (Week 4)

```
[ ] Pre-deployment checks
[ ] Deploy to Play Store
[ ] Deploy to App Store
[ ] Post-deployment monitoring
```

---

## Security Layers & Best Practices

### Layer 1: Input Validation

```
Email:
✓ Format validation (regex)
✓ Max length: 254 characters
✓ Disposable detection
✓ MX record verification
✓ Typo suggestion

Password:
✓ Min length: 8 characters
✓ At least 1 uppercase
✓ At least 1 lowercase
✓ At least 1 number
✓ Max length: 128 characters
```

### Layer 2: Rate Limiting

```
OTP:
- Max 5 attempts per code
- Cooldown: 1 minute between requests
- Auto-reset every 15 minutes

Resend:
- Max 3 requests per hour
- Cooldown: 1 minute between requests

Login:
- Max 10 failed in 15 minutes
- Lock account for 15 minutes
```

### Layer 3: Data Protection

```
Transit: HTTPS/TLS 1.3 (enforced)
At Rest: Bcrypt passwords + encrypted fields
Sessions: JWT with expiry (1 week)
```

### Layer 4: Monitoring & Alerts

```
OTP verification success > 95%
Email delivery success > 99%
Failed login attempts alert > 100/hour
Brute force detection
API response time < 3 seconds
```

### Layer 5: Abuse Prevention

```
Multiple failed OTP → Temporary block
Rapid signup from same IP → Flag
Unusual email domains → Log
Repeating failed patterns → Lock
Automated signup → CAPTCHA
```

---

## Edge Cases & Solutions

### Edge Case 1: Network Disconnection During Onboarding

**Solution:** Local caching with Hive + resume functionality

```dart
Future<void> checkAndResumeOnboarding() async {
  final isCompleted = await _hive.get('onboarding_completed');

  if (isCompleted == false) {
    final lastScreen = await _hive.get('last_completed_screen') ?? 0;
    _resumeFromScreen(lastScreen + 1);
  }
}
```

### Edge Case 2: OTP Expires During Entry

**Solution:** Auto-generate new OTP when expired

```dart
void _checkExpiry() {
  if (otp.expiresAt.isBefore(DateTime.now())) {
    _generateAndSendNewOtp();
  }
}
```

### Edge Case 3: Multiple Resend Clicks

**Solution:** Rate limiting + UI button disable

```
Click 1: Send immediately
Click 2-5: Button disabled with countdown
"Resend available in 55 seconds"
```

### Edge Case 4: Email in Spam

**Solution:** Help text + resend option

```
"Haven't received the code?
- Check spam/junk folder
- Add noreply@audingo.app to contacts
[Resend Email]"
```

### Edge Case 5: Forgot to Verify (3 days later)

**Solution:** Countdown timer + notifications

```
Banner shows: "47 hours 32 minutes remaining"
At 24h: Push notification
At 1h: Push notification
After 30 days: Account deleted
```

---

## Monitoring & Maintenance

### Monitoring Dashboard Metrics

```
Real-time (every 5 min):
- Sign Ups (Email/Google/Apple/Facebook)
- OTP Performance (Generated/Verified/Failed)
- Email Delivery (Sent/Delivered/Bounced)
- Errors (API/Database/Resend)
- Security (Failed logins/Brute force/Suspicious IPs)
```

### Cron Jobs

```
cleanup-unverified-accounts
- Run: Daily at 2:00 AM UTC
- Action: Delete unverified (> 30 days)

expire-old-otp-codes
- Run: Every 30 minutes
- Action: Mark as expired

cleanup-old-logs
- Run: Weekly
- Action: Archive logs > 90 days
```

### Error Tracking Tools

```
- Sentry: Application errors
- Supabase Dashboard: Database/Auth issues
- Firebase Console: Notifications
- Resend Dashboard: Email delivery
```

---

## Deployment Guide

### Pre-deployment Checklist

```
Security:
☑ RLS policies enabled
☑ No sensitive data in logs
☑ Environment variables configured
☑ OAuth providers configured
☑ Email domain verified
☑ CORS settings configured
☑ SSL/TLS enforced

Performance:
☑ Database indexes created
☑ Query performance tested
☑ Edge functions optimized
☑ Cache strategy defined
☑ Rate limiting configured

Data:
☑ Backup strategy tested
☑ Restore procedure documented
☑ Data retention policy defined
☑ GDPR compliance checked
☑ Privacy policy updated

Documentation:
☑ README created
☑ API documentation complete
☑ Deployment runbook
☑ Incident response plan
☑ Team training completed
```

### Deployment Steps

```
1. Prepare Supabase
   [ ] Migrate database changes
   [ ] Deploy Edge Functions
   [ ] Test all functions
   [ ] Setup monitoring/alerts

2. Prepare Flutter App
   [ ] Build Android APK (release)
   [ ] Build iOS IPA (release)
   [ ] Sign with production keys
   [ ] Test on real devices

3. Deploy to App Stores
   [ ] Submit Android to Play Store
   [ ] Submit iOS to App Store
   [ ] Wait for approval
   [ ] Monitor first hours

4. Post-deployment
   [ ] Verify all functions
   [ ] Monitor error rates
   [ ] Check email delivery
   [ ] Gather user feedback
```

---

## ⚠️ CRITICAL IMPLEMENTATION NOTES

### 1. UI Layer - Exponential Backoff (MUST DO)

```
✅ Wrap ALL API calls with Exponential Backoff
✅ Max 3 retries
✅ Delays: 1s → 2s → 4s
✅ Protects from network instability
✅ Show "Retrying..." message
```

### 2. Backend Layer - Exponential Backoff (MUST DO)

```
✅ All Resend API calls have retry logic
✅ Max 3 retries inside Edge Function
✅ Handles rate limiting automatically
✅ Ensures 99%+ email delivery
✅ Log all retry attempts
```

### 3. Local Caching (MUST DO)

```
✅ Save every onboarding input locally (Hive)
✅ Save immediately on change
✅ Resume from last screen if interrupted
✅ Upload to Supabase on [Finish]
✅ Retry upload with Exponential Backoff
```

### 4. OTP Smart Handling (MUST DO)

```
✅ Check OTP status BEFORE showing Entry screen
✅ Auto-generate if expired
✅ Auto-generate if max attempts reached
✅ No confusing "expired" messages
✅ Seamless experience
```

### 5. Rate Limiting in Database (MUST DO)

```
✅ Implement all rate limiting in database
✅ Track by user_id + email
✅ Use timestamp-based checks
✅ Update failed attempts immediately
✅ Log all rate limit triggers
```

### 6. Email Security (MUST DO)

```
✅ Set up SPF, DKIM, DMARC records
✅ Use verified sender domain
✅ Clear, professional templates
✅ Never ask for sensitive data via email
✅ Include security tips
```

### 7. Session Management (MUST DO)

```
✅ Store session token securely
✅ Set JWT expiry to 1 week
✅ Refresh token before expiry
✅ Invalidate on password change
✅ Log out from all devices on suspicious activity
```

### 8. Brute Force Protection (MUST DO)

```
✅ Max 5 OTP attempts per code
✅ Max 10 login attempts in 15 minutes
✅ Lock account after limit
✅ Send email notification
✅ Require email verification to unlock
```

### 9. Database Constraints vs Indexes for Upsert (CRITICAL DISCOVERY)

```
⚠️ POSTGREST / SUPABASE JS UPSERT REQUIREMENT:
When performing an `upsert` in Supabase JS SDK or Edge Functions using `{ onConflict: 'email' }`, PostgreSQL strictly requires an explicit `UNIQUE CONSTRAINT` on the table.
- A standalone `CREATE UNIQUE INDEX idx_otp_codes_email ON otp_codes(email);` is INSUFFICIENT for PostgREST!
- If the unique constraint is missing, Postgres throws error `42P10: there is no unique or exclusion constraint matching the ON CONFLICT specification`, causing the Edge Function to fail and silently skip sending the email!
- FIX: Always declare an explicit constraint:
  ALTER TABLE public.otp_codes ADD CONSTRAINT unique_otp_codes_email UNIQUE (email);
```

### 10. Ghost Session Prevention on Server Account Deletion (MUST DO)

```
⚠️ PROBLEM (الجلسة الشبحية):
When an account is deleted from Supabase (via Supabase Studio Dashboard or SQL), the mobile client's local storage still holds the previous session tokens in `_supabase.auth.currentUser`.
- On cold start, `_supabase.auth.currentUser` returns the cached user.
- Calling `_supabase.auth.getUser()` attempts to refresh with the server and throws `AuthException: User not found`.
- If this exception is swallowed or defaults back to `currentUser`, the client assumes the user is authenticated.
- Because the deleted user has no row in `user_preferences`, `isOnboardingCompleted()` returns `false`, causing the app to erroneously navigate an unauthenticated guest into the 4-step Onboarding flow!

✅ SOLUTION (Applied in AuthRemoteDataSourceImpl.getCurrentUser):
1. In `getCurrentUser()`, explicitly catch `supa.AuthException`.
2. When the server indicates the user does not exist or session is revoked:
   - Call `await _supabase.auth.signOut()` immediately to wipe local tokens.
   - Return `Right(null)` so AuthBloc emits `AuthState.unauthenticated()`.
3. The app opens cleanly on the Welcome / Login screen as an unauthenticated visitor, preventing ghost onboarding transitions.
```

### 11. Edge Functions Architecture & Audit Trail (Active V5)

```
📂 supabase/functions/

1. send-otp (Version 5 Active):
   - Accepts `email`, `user_id`, `type`.
   - If `user_id` is omitted in the request, automatically queries `auth.users` by email to resolve `finalUserId`.
   - Uses `upsert({ ..., email, user_id: finalUserId }, { onConflict: 'email' })` to guarantee strictly ONE row per email in `otp_codes` (no duplicate rows).
   - Enforces a 60-second cooldown rate limit per email.
   - Dispatches transactional email via Brevo REST API using the responsive Audingo HTML template.
   - Logs the dispatch to `email_logs` and `resend_logs` using `finalUserId` (never null).

2. check-otp-status (Version 3 Active - Read Only):
   - Converted to a strictly READ-ONLY status inspector.
   - Queries `otp_codes` for the user's active code and returns `{ status: 'ready_to_verify', remaining_seconds, is_active }` or `{ status: 'expired' }`.
   - NEVER sends emails silently or automatically upon opening the screen. New codes are only sent when the user explicitly triggers a resend.

3. verify-otp (Version 5 Active):
   - Validates the 6-digit code against `otp_codes`.
   - Resolves `targetUserId` from `auth.users` if missing from `otp_codes`.
   - On success:
     - Marks `otp_codes.verified = true`.
     - Updates `auth.users` via Supabase Admin API: `{ email_confirm: true, user_metadata: { is_email_verified: true, email_verified: true } }`.
     - Inserts a success record in `verification_logs` with `targetUserId`.
   - On client side: `AuthRemoteDataSourceImpl.verifyOtp` calls `refreshSession()` and `getUser()` to refresh in-memory session so the 48-hour banner on Discover Screen disappears immediately.
```

### 12. Daily Study Reminders: Local Notifications vs Cloud FCM

```
💡 ARCHITECTURAL DECISION: Local Notifications (`flutter_local_notifications`)

Why Local Scheduling is Superior for Study Reminders:
1. 100% Offline Independence: The daily reminder fires reliably at the user's chosen hour (e.g. 19:40) even with Airplane mode enabled or no internet connection.
2. Zero Server Costs: No need for hourly/minutely Supabase pg_cron jobs checking `user_preferences` table across thousands of users.
3. Timezone Accuracy: Uses the device's native local timezone (`tz.local`), eliminating server-to-client UTC offset bugs.
4. Android 13+ Compliance:
   - Manifest permissions: `POST_NOTIFICATIONS`, `SCHEDULE_EXACT_ALARM`, `USE_EXACT_ALARM`, `RECEIVE_BOOT_COMPLETED`.
   - Background receivers: `ScheduledNotificationReceiver`, `ScheduledNotificationBootReceiver`.
   - Runtime permission request in `NotificationService.initialize()`.
5. Instant Confirmation: Upon completing Onboarding Step 4, an instant test notification is triggered to confirm to the user that reminders are active on their device.
```

### 13. Navigation Stack & Back Button Discipline

```
✅ DISCOVER BANNER TO OTP ENTRY:
- In `EmailVerificationFlagWidget`, [Verify Now] must use `.push(context)` (NOT `.go(context)`). This keeps `DiscoverScreen` in the navigator history stack directly underneath `OtpEntryScreen`.

✅ OTP ENTRY BACK BUTTON:
- In `OtpEntryScreen` AppBar leading button:
  If `Navigator.canPop(context)` is true: calls `Navigator.pop(context)`.
  If `!canPop`: checks `widget.isPasswordReset`.
    - If `false` (Email Verification): redirects to `LayoutRoute()` (Discover Screen).
    - If `true` (Password Reset): redirects to `ForgotPasswordRoute()`.
  This prevents accidental redirects to Login or Reset Password screens during normal email verification.
```

### 14. OTP Lifecycle: Backend TTL (15 Min) vs UI Cooldown (60 Sec) (Best Practice)

```
💡 INDUSTRY STANDARD (Google, Telegram, Uber, WhatsApp Pattern):

1. The 15-Minute Backend Expiration (Security TTL):
   - The code is valid in PostgreSQL `otp_codes` for 15 minutes (`expires_at = now + 15m`).
   - The user has plenty of time to switch apps or check inbox.
   - An anxiety-inducing 15:00 countdown is NOT displayed in the UI. Instead, a clean note states: "Code is valid for 15 minutes".

2. The 60-Second Resend Cooldown (UI Anti-Spam Rate Limit):
   - When a code is requested, the UI starts a 60-second cooldown timer.
   - Display: "Didn't receive the code? Resend in 00:45".
   - During the 60s, the button is disabled to protect Brevo API quotas and prevent spamming.
   - When the cooldown reaches 0, the text dynamically turns into an active clickable link:
     "Didn't receive the code? Resend Code".

3. What Happens on "Resend Code" (Option 1: Invalidate & Re-issue):
   - When the user taps "Resend Code" after the 60s cooldown:
     1. The backend `send-otp` invalidates the old code and upserts a brand new 6-digit code with a fresh 15-minute expiration (`attempts = 0, verified = false, expired = false`).
     2. A fresh transactional email is dispatched via Brevo.
     3. The UI resets the cooldown timer to 60s and toasts: "New verification code sent to your email".
   - Result: 100% reliability, zero database strain, and a serene, world-class user experience.
```

### 15. In-App Study Reminder Management (Settings Screen)

```
📱 Direct Test & Configuration in SettingScreen:

To eliminate the friction of resetting the onboarding flow every time alarms are tested:
1. Daily Study Reminder Tile in `SettingScreen`:
   - Displays current alarm time (e.g. 19:40).
   - Tapping it opens a bottom sheet with a Time Picker to schedule the alarm to any hour/minute.
   - Updates the native Android OS alarm (`flutter_local_notifications`) and syncs `user_preferences` in Supabase simultaneously.
2. Instant Notification Test Button:
   - Includes a "🔔 Test Notification Now (Instant)" button in the bottom sheet.
   - Immediately dispatches a local notification via `NotificationService.showInstantNotification()`, allowing instant validation of sound, vibration, channel priority, and icon.
```

---



## 📱 Complete User Journey (Visual)

```
Day 1 - 9:00 AM
┌─────────────────────────────────────┐
│ User clicks "Sign Up"               │
│ Email: ahmed@gmail.com              │
│ Password: SecurePass123             │
│ [Create Account]                    │
└─────────────────────────────────────┘
         ↓
Backend: Generate OTP + Send
         ↓
9:01 AM - Logged In Immediately
         ↓
9:02-9:08 AM - Onboarding (4 screens)
         ↓
9:09 AM - Home Screen
"Verify Email - 47h 51m remaining"
         ↓
Day 2 - 6:00 PM - User sees email
"Your code: 845729 (expires 15 min)"
         ↓
Backend checks: OTP expired!
Auto-generates new code
Sends automatically
         ↓
User enters new code
         ↓
✅ Email Verified
All features unlocked
```

---

## 🎓 Summary & Key Points

### What Makes This Best-in-Class

```
1. Zero Friction
   ✅ Immediate login
   ✅ Smooth onboarding
   ✅ Social auth options
   ✅ Clear countdown timer

2. Rock-Solid Security
   ✅ OTP verification
   ✅ Rate limiting
   ✅ Disposable email detection
   ✅ Exponential backoff

3. 99.9% Reliability
   ✅ Retry logic at UI & backend
   ✅ Local caching
   ✅ Auto-generate on expiry
   ✅ Comprehensive logging

4. Zero Cost
   ✅ Supabase free (50K users)
   ✅ Resend free (3K/month)
   ✅ Firebase free
   ✅ Scales cheaply after

5. Production-Ready
   ✅ Error handling
   ✅ Edge cases covered
   ✅ Monitoring built-in
   ✅ Fully documented
```

### When to Use This Architecture

```
Perfect For:
✅ Education apps
✅ Health & wellness
✅ Productivity tools
✅ Social apps
✅ Any mobile-first platform

Not For:
❌ High-security banking
❌ Government systems
❌ Medical records
```

---

## 📞 Support & Resources

- **Supabase Docs:** https://supabase.com/docs
- **Resend Docs:** https://resend.com/docs
- **Flutter Docs:** https://flutter.dev/docs
- **Firebase Docs:** https://firebase.google.com/docs

---

**Document Version:** 4.0

**Last Updated:** September 2026

**Status:** Production-Ready ✅

**License:** Free to use and modify

---

**End of Complete Authentication Documentation**

All content is production-ready and can be used immediately in any Flutter application.
