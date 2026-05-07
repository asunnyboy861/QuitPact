# Pricing Configuration

## Monetization Model: Subscription (IAP)

## Subscription Group
- **Group Name**: QuitPact Premium
- **Group ID**: Auto-generated in App Store Connect

## Subscription Tiers

### 1. Monthly Subscription
- **Reference Name**: QuitPact Pro Monthly
- **Product ID**: `com.zzoutuo.QuitPact.pro.monthly`
- **Price**: $3.99 per month
- **Display Name**: QuitPact Pro Monthly
- **Description**: Full accountability features, monthly
- **Localization**: English (US)

### 2. Yearly Subscription
- **Reference Name**: QuitPact Pro Yearly
- **Product ID**: `com.zzoutuo.QuitPact.pro.yearly`
- **Price**: $24.99 per year (48% savings vs monthly)
- **Display Name**: QuitPact Pro Yearly
- **Description**: Full accountability features, yearly
- **Localization**: English (US)

## Free Trial
- **Duration**: 7 days
- **Type**: Free trial (auto-converts to paid monthly)

## Free vs Pro Feature Matrix

| Feature | Free | Pro |
|---------|------|-----|
| Quit smoking timer | YES | YES |
| Money saved tracker | YES | YES |
| Health recovery timeline | YES | YES |
| Craving log | YES | YES |
| Daily check-in | YES | YES |
| Milestone celebrations | YES | YES |
| Relapse recovery (zero-shame) | YES | YES |
| Accountability partners | 1 | Unlimited |
| SOS craving button | NO | YES |
| Group challenges | NO | YES |
| Leaderboard | NO | YES |
| Danger day prediction | NO | YES |
| Partner chat | NO | YES |
| Custom widgets | NO | YES |
| Apple Watch app | NO | YES |
| Ads | Yes | No ads |

## Pricing Rationale
- $3.99/month is 43-80% below competitors ($6.99-$19.99 range)
- $24.99/year equals $2.08/month — extremely competitive
- Daily cost of $0.13 is less than one cigarette ($0.40)
- Firebase backend cost (~$25/month for 1000 users) is easily covered

## Policy Pages Required
- Support Page: ✅ (Must include subscription management info)
- Privacy Policy: ✅
- Terms of Use: ✅ (REQUIRED for subscription apps)

## Apple IAP Compliance Checklist
- [ ] Auto-renewal terms included in Terms
- [ ] Cancellation instructions included
- [ ] Pricing clearly stated
- [ ] Free trial terms included (7-day)
- [ ] Restore purchases functionality implemented
