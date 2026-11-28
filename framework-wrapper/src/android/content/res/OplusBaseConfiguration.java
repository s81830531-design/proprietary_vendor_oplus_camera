package android.content.res;

import oplus.content.res.OplusExtraConfiguration;

/**
 * Camera-only class-resolution token, not an OOS Configuration implementation.
 * The stock TypeFaceUtil catches NoSuchFieldError while reading
 * mOplusExtraConfiguration, but does not catch NullPointerException there.
 * Deliberately leave that unsupported vendor field absent so the camera uses
 * its existing Typeface.DEFAULT fallback. Do not add a null-valued field.
 */
public class OplusBaseConfiguration {
    public OplusExtraConfiguration getOplusExtraConfiguration() {
        return null;
    }
}
