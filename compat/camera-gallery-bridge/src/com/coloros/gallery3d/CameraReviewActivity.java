package com.coloros.gallery3d;

import android.app.Activity;
import android.app.KeyguardManager;
import android.content.ActivityNotFoundException;
import android.content.ClipData;
import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import android.util.Log;
import android.widget.Toast;

/** Routes the stock Camera's explicit REVIEW intent to the installed media viewer. */
public final class CameraReviewActivity extends Activity {
    private static final String TAG = "KtmCameraGalleryBridge";
    private boolean launched;

    @Override
    protected void onCreate(Bundle state) {
        super.onCreate(state);
        Intent incoming = getIntent();
        Uri uri = incoming.getData();
        // Do not turn this compatibility entry into a general-purpose file reader.
        if (!"com.android.camera.action.REVIEW".equals(incoming.getAction())
                || uri == null || !"content".equals(uri.getScheme())
                || !"media".equals(uri.getAuthority())) {
            fail("无效的相机照片入口", null);
            return;
        }
        KeyguardManager keyguard = getSystemService(KeyguardManager.class);
        if (keyguard != null && keyguard.isKeyguardLocked()) {
            keyguard.requestDismissKeyguard(this, new KeyguardManager.KeyguardDismissCallback() {
                @Override public void onDismissSucceeded() { openViewer(); }
                @Override public void onDismissCancelled() { finish(); }
                @Override public void onDismissError() { finish(); }
            });
        } else {
            openViewer();
        }
    }

    private void openViewer() {
        if (launched || isFinishing()) return;
        launched = true;
        Uri uri = getIntent().getData();
        try {
            String type = getIntent().getType();
            if (type == null) type = getContentResolver().getType(uri);
            if (type == null || !(type.startsWith("image/") || type.startsWith("video/"))) {
                fail("无法识别照片或视频格式", null);
                return;
            }
            // This APK handles REVIEW only, so ACTION_VIEW cannot resolve back to it.
            Intent view = new Intent(Intent.ACTION_VIEW).setDataAndType(uri, type);
            view.setClipData(ClipData.newRawUri("camera media", uri));
            view.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
            if (view.resolveActivity(getPackageManager()) == null) {
                fail("没有可打开照片或视频的应用", null);
                return;
            }
            startActivity(view);
            Log.i(TAG, "REVIEW forwarded to media viewer, type=" + type);
            finish();
        } catch (ActivityNotFoundException | SecurityException e) {
            fail("无法打开相册，请检查相册转接的照片访问权限", e);
        }
    }

    private void fail(String message, Exception error) {
        if (error == null) Log.e(TAG, message); else Log.e(TAG, message, error);
        Toast.makeText(this, message, Toast.LENGTH_LONG).show();
        finish();
    }
}
