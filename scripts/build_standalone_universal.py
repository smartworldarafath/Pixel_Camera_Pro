import argparse
import os
import zipfile

DEFAULT_SPLITS = [
    "split_all_in_feature_module_p24.apk",
    "split_camera_vkp_asset_module.apk",
    "split_deeprestore_split_module_p24.apk",
    "split_focus_stack_feature_module_p24.apk",
    "split_hdrplus_asset_module_p24.apk",
    "split_hotshot_split_module.apk",
    "split_imax_split_module.apk",
    "split_l2l_assets_p24_module.apk",
    "split_lightcycle_asset_module.apk",
    "split_made_you_look_assets_module.apk",
    "split_motion_blur_asset_module_p24.apk",
    "split_portrait_asset_module.apk",
    "split_portrait_asset_module_p24.apk",
    "split_roi_tracking_asset_module_p24.apk",
    "split_smartcapture_asset_module_p24.apk",
    "split_smartcapture_split_module.apk",
    "split_smartzoom_split_module.apk",
    "split_startup_jni_split_module.apk",
]


def is_meta_sig(name: str) -> bool:
    if not name.startswith("META-INF/"):
        return False
    upper = name.upper()
    return (
        upper == "META-INF/MANIFEST.MF"
        or upper.endswith(".SF")
        or upper.endswith(".RSA")
        or upper.endswith(".DSA")
        or upper.endswith(".EC")
        or upper.endswith(".MF")
    )


def clone_info(src: zipfile.ZipInfo) -> zipfile.ZipInfo:
    dst = zipfile.ZipInfo(src.filename, date_time=src.date_time)
    dst.compress_type = src.compress_type
    dst.external_attr = src.external_attr
    dst.internal_attr = src.internal_attr
    return dst


def merge_apks(base_apk: str, splits_dir: str, out_apk: str) -> None:
    os.makedirs(os.path.dirname(os.path.abspath(out_apk)), exist_ok=True)
    if os.path.exists(out_apk):
        os.remove(out_apk)

    seen = set()
    base_count = 0
    split_count = 0
    lib_count = 0

    with zipfile.ZipFile(out_apk, "w", allowZip64=False) as zout:
        with zipfile.ZipFile(base_apk, "r") as zb:
            for info in zb.infolist():
                fn = info.filename
                if is_meta_sig(fn) or fn.endswith("/") or fn in seen:
                    continue
                seen.add(fn)
                zout.writestr(clone_info(info), zb.read(fn))
                base_count += 1
                if fn.startswith("lib/"):
                    lib_count += 1

        if os.path.isdir(splits_dir):
            for sname in DEFAULT_SPLITS:
                spath = os.path.join(splits_dir, sname)
                if not os.path.isfile(spath):
                    continue
                with zipfile.ZipFile(spath, "r") as zs:
                    for info in zs.infolist():
                        fn = info.filename
                        if fn.endswith("/") or not (fn.startswith("lib/") or fn.startswith("assets/")):
                            continue
                        if fn in seen:
                            continue
                        seen.add(fn)
                        zout.writestr(clone_info(info), zs.read(fn))
                        split_count += 1
                        if fn.startswith("lib/"):
                            lib_count += 1

    print(
        f"MERGED_OK base={base_count} split_entries={split_count} "
        f"total_libs={lib_count} size={os.path.getsize(out_apk)}"
    )


def main() -> None:
    parser = argparse.ArgumentParser(description="Merge base APK with feature splits into standalone APK.")
    parser.add_argument("--base", default="dist/base_unsigned.apk", help="Path to compiled base APK")
    parser.add_argument("--splits-dir", default="splits", help="Directory containing feature split APKs")
    parser.add_argument("--out", default="dist/merged.apk", help="Output merged APK path")
    args = parser.parse_args()
    merge_apks(args.base, args.splits_dir, args.out)


if __name__ == "__main__":
    main()
