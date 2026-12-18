# Building LineageOS 24.0 for the Xperia Z3

You need a Linux PC with about 400 GB free, 32 GB of RAM (or less RAM with plenty of swap), and either
Docker or an Ubuntu 24.04 host with the packages from the LineageOS build guide (see `docker/Dockerfile`).

## 1. Get the source
```
mkdir ~/lineage && cd ~/lineage
repo init -u https://github.com/LineageOS/android.git -b lineage-24.0 --git-lfs --depth=1
mkdir -p .repo/local_manifests
curl -fsSLo .repo/local_manifests/z3.xml https://raw.githubusercontent.com/outhud/lineage-z3/main/local_manifests/z3.xml
repo sync -c -j8
```

## 2. Apply the platform patches
The shinano trees need changes to bionic, frameworks, system/core and a few other LineageOS projects for the
3.4 kernel. They live in `device/sony/shinano-common/patches` and are applied (uncommitted) with:
```
bash device/sony/shinano-common/patches/apply-patches.sh
```
Run it after every `repo sync`. If a sync complains about local changes, reset the trees first:
`repo forall -c 'git reset -q --hard; git clean -fdq'`.

## 3. Build
```
source build/envsetup.sh
breakfast z3 userdebug
m bacon
```
The flashable zip and `recovery.img` end up in `out/target/product/z3/`.

With Docker: `docker build -t lineage-z3-build docker/`, then
`SRC=~/lineage docker/run.sh 'source build/envsetup.sh && breakfast z3 userdebug && m bacon'`.

### Notes
- Builds are signed with the public test keys unless you set up your own keys
  (LineageOS wiki, "Signing builds", inline signing with `vendor/lineage-priv/keys`).
- `Z3_DEBUG_BUILD=true` in the environment gives adb root without authorization, for development only.
  Never hand such a build to anyone else.
- On a machine with 32 GB of RAM or less, Soong can run out of memory during analysis: add swap.
