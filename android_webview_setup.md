# 📱 Configuración de WebView para DataLab ITAM Wallet

## 🚀 Crear Aplicación WebView en Android Studio

### Paso 1: Nuevo Proyecto Android
1. Abre Android Studio
2. **File → New → New Project**
3. Selecciona **"Empty Activity"**
4. **Application name**: `DataLab ITAM Wallet`
5. **Package name**: `mx.itam.datalab.wallet`
6. **Language**: Java o Kotlin
7. **Minimum SDK**: API 24 (Android 7.0)

### Paso 2: Permisos en AndroidManifest.xml
```xml
<manifest xmlns:android="http://schemas.android.com/apk/res/android">
    <!-- Permisos de Internet -->
    <uses-permission android:name="android.permission.INTERNET" />
    <uses-permission android:name="android.permission.ACCESS_NETWORK_STATE" />
    
    <!-- Permitir tráfico HTTP (para localhost) -->
    <application
        android:usesCleartextTraffic="true"
        android:networkSecurityConfig="@xml/network_security_config"
        ... >
        
        <activity
            android:name=".MainActivity"
            android:exported="true"
            android:theme="@style/Theme.DataLabWallet">
            <intent-filter>
                <action android:name="android.intent.action.MAIN" />
                <category android:name="android.intent.category.LAUNCHER" />
            </intent-filter>
        </activity>
    </application>
</manifest>
```

### Paso 3: Configuración de Seguridad de Red
Crear archivo: `res/xml/network_security_config.xml`
```xml
<?xml version="1.0" encoding="utf-8"?>
<network-security-config>
    <domain-config cleartextTrafficPermitted="true">
        <domain includeSubdomains="true">10.0.2.2</domain>
        <domain includeSubdomains="true">localhost</domain>
        <domain includeSubdomains="true">127.0.0.1</domain>
    </domain-config>
</network-security-config>
```

### Paso 4: Layout (activity_main.xml)
```xml
<?xml version="1.0" encoding="utf-8"?>
<LinearLayout xmlns:android="http://schemas.android.com/apk/res/android"
    android:layout_width="match_parent"
    android:layout_height="match_parent"
    android:orientation="vertical">

    <!-- WebView que carga tu aplicación web -->
    <WebView
        android:id="@+id/webview"
        android:layout_width="match_parent"
        android:layout_height="match_parent" />
        
</LinearLayout>
```

### Paso 5: MainActivity.java
```java
package mx.itam.datalab.wallet;

import android.os.Bundle;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.webkit.WebChromeClient;
import androidx.appcompat.app.AppCompatActivity;

public class MainActivity extends AppCompatActivity {
    private WebView webView;
    private static final String URL = "http://10.0.2.2:3000";

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_main);

        webView = findViewById(R.id.webview);
        setupWebView();
        loadWebApp();
    }

    private void setupWebView() {
        WebSettings webSettings = webView.getSettings();
        
        // Habilitar JavaScript
        webSettings.setJavaScriptEnabled(true);
        
        // Habilitar almacenamiento local
        webSettings.setDomStorageEnabled(true);
        webSettings.setDatabaseEnabled(true);
        
        // Configuraciones adicionales
        webSettings.setAllowFileAccess(true);
        webSettings.setAllowContentAccess(true);
        webSettings.setAllowUniversalAccessFromFileURLs(true);
        
        // Para mejor experiencia móvil
        webSettings.setUseWideViewPort(true);
        webSettings.setLoadWithOverviewMode(true);
        webSettings.setBuiltInZoomControls(false);
        webSettings.setDisplayZoomControls(false);
        
        // Mantener navegación dentro de la app
        webView.setWebViewClient(new WebViewClient() {
            @Override
            public boolean shouldOverrideUrlLoading(WebView view, String url) {
                view.loadUrl(url);
                return true;
            }
        });
        
        // Para alertas y dialogs
        webView.setWebChromeClient(new WebChromeClient());
    }

    private void loadWebApp() {
        webView.loadUrl(URL);
    }

    @Override
    public void onBackPressed() {
        if (webView.canGoBack()) {
            webView.goBack();
        } else {
            super.onBackPressed();
        }
    }
}
```

### Paso 6: Estilos (themes.xml)
```xml
<resources>
    <style name="Theme.DataLabWallet" parent="Theme.Material3.DayNight.NoActionBar">
        <item name="colorPrimary">@color/datalab_blue</item>
        <item name="colorPrimaryVariant">@color/datalab_blue_dark</item>
        <item name="colorOnPrimary">@color/white</item>
        <item name="android:statusBarColor">@color/datalab_blue</item>
    </style>
</resources>
```

### Paso 7: Colores (colors.xml)
```xml
<resources>
    <color name="datalab_blue">#2563eb</color>
    <color name="datalab_blue_dark">#1d4ed8</color>
    <color name="white">#FFFFFF</color>
    <color name="black">#000000</color>
</resources>
```

## 🔧 Configuración Avanzada (Opcional)

### JavaScript Interface para Comunicación
```java
// Añadir en setupWebView()
webView.addJavascriptInterface(new WebAppInterface(this), "AndroidInterface");

// Clase separada
public class WebAppInterface {
    Context context;

    WebAppInterface(Context c) {
        context = c;
    }

    @JavascriptInterface
    public void showToast(String toast) {
        Toast.makeText(context, toast, Toast.LENGTH_SHORT).show();
    }
}
```

## 🚀 Comandos para Ejecutar

1. **Asegúrate de que tu servidor esté ejecutándose**:
   ```bash
   npm run dev
   ```

2. **En Android Studio**:
   - Build → Make Project
   - Run → Run 'app'
   - Selecciona tu emulador

## 📱 Testing Tips

- **Usa emuladores con Google Play** para mejor compatibilidad
- **Habilita developer options** en el emulador
- **Usa Chrome DevTools remotos** para debugging:
  - chrome://inspect en tu PC
  - Conecta el emulador por USB debugging

## 🐛 Solución de Problemas

### Si no carga la página:
1. Verifica que el servidor esté en puerto 3000
2. Usa `adb shell` y ping a `10.0.2.2`
3. Verifica permisos de Internet

### Si JavaScript no funciona:
1. Verifica `setJavaScriptEnabled(true)`
2. Checa errores en logcat
3. Usa WebChromeClient para logs de consola
