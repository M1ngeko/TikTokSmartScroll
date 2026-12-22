#!/bin/bash
set -e

mkdir -p app/src/main/java/com/smartscroll/app
mkdir -p app/src/main/res/values

cat > settings.gradle <<'EOF'
pluginManagement {
    repositories {
        google()
        mavenCentral()
        gradlePluginPortal()
    }
}
dependencyResolutionManagement {
    repositoriesMode.set(RepositoriesMode.FAIL_ON_PROJECT_REPOS)
    repositories { google(); mavenCentral() }
}
rootProject.name = "SmartScroll"
include(":app")
EOF

cat > build.gradle <<'EOF'
plugins {
    id 'com.android.application' version '8.6.1' apply false
}
EOF

cat > app/build.gradle <<'EOF'
plugins {
    id 'com.android.application'
}
android {
    namespace 'com.smartscroll.app'
    compileSdk 35
    defaultConfig {
        applicationId 'com.smartscroll.app'
        minSdk 23
        targetSdk 28
        versionCode 1
        versionName '1.0'
    }
}
EOF

cat > app/src/main/AndroidManifest.xml <<'EOF'
<manifest xmlns:android="http://schemas.android.com/apk/res/android">
<application android:label="Smart Scroll" android:theme="@android:style/Theme.Material.Light.NoActionBar">
<activity android:name=".MainActivity" android:exported="true">
<intent-filter>
<action android:name="android.intent.action.MAIN"/>
<category android:name="android.intent.category.LAUNCHER"/>
</intent-filter>
</activity>
</application>
</manifest>
EOF

cat > app/src/main/java/com/smartscroll/app/MainActivity.java <<'EOF'
package com.smartscroll.app;

import android.app.Activity;
import android.os.Bundle;
import android.graphics.Color;
import android.view.Gravity;
import android.widget.*;

public class MainActivity extends Activity {
    @Override
    public void onCreate(Bundle b) {
        super.onCreate(b);

        LinearLayout l = new LinearLayout(this);
        l.setOrientation(1);
        l.setGravity(Gravity.CENTER);
        l.setPadding(35,35,35,35);
        l.setBackgroundColor(Color.rgb(18,18,18));

        TextView title = new TextView(this);
        title.setText("TIKTOK SMART SCROLL");
        title.setTextColor(Color.WHITE);
        title.setTextSize(25);
        l.addView(title);

        TextView status = new TextView(this);
        status.setText("Ожидание запуска");
        status.setTextColor(Color.WHITE);
        status.setPadding(0,40,0,30);
        l.addView(status);

        Button start = new Button(this);
        start.setText("ЗАПУСТИТЬ");
        start.setOnClickListener(v -> status.setText("Включено"));
        l.addView(start);

        Button stop = new Button(this);
        stop.setText("ОСТАНОВИТЬ");
        stop.setOnClickListener(v -> status.setText("Остановлено"));
        l.addView(stop);

        setContentView(l);
    }
}
EOF

echo "Проект создан"
