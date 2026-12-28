# బండి సంత యాప్ — DEVELOPMENT LOG

ప్లాన్: https://claude.ai/artifact/Wy7SuXShKST48DWY6ey7WY

| తేదీ | Phase | ఏం జరిగింది |
| --- | --- | --- |
| 2026-12-28 | 1 | ఆర్కిటెక్చర్ ప్లాన్ (Flutter + కొత్త Firebase + Cloudinary). ప్యాకేజ్ ID `in.onlineland.vehicles`, పని పేరు "బండి సంత". |
| 2026-12-28 | 2 | యాప్ ఫ్రేమ్: థీమ్, కింది మెనూ (హోమ్/అమ్మండి/సేవ్/నా వాహనాలు), హోమ్ లిస్ట్ + ఫిల్టర్ + వెతుకు (నమూనా డేటా), వాహనం పేజీ. GitHub Actions ఆటోమేటిక్ APK బిల్డ్ → Releases. |

## నోట్స్
- Android ఫైల్స్ (`android/`) ప్రతి బిల్డ్‌లో `flutter create` తయారు చేస్తుంది; మన కోడ్ `lib/` లో మాత్రమే.
- పాత Firebase ప్రాజెక్ట్‌లు (vahan-3e329 మొదలైనవి) ముట్టుకోవద్దు — కొత్త ప్రాజెక్ట్ `bandisantha-app` మాత్రమే.
