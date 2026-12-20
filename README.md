# HANDHOP VR

An original Godot 4 OpenXR prototype for Meta Quest. It includes a simple obstacle arena and an experimental hand-push locomotion foundation.

## Build
The GitHub Actions workflow in `.github/workflows/build-quest-apk.yml` exports an Android APK and uploads it as a workflow artifact.

1. Open the **Actions** tab.
2. Select **Build HANDHOP VR Quest APK**.
3. Press **Run workflow**.
4. When it finishes, open the run and download the artifact named `HANDHOP-VR-APK`.

## Important
This is an early prototype, not a finished game. OpenXR controller bindings and movement physics need to be tested and tuned on the actual headset. The first APK build is a technical build check; it does not guarantee the movement is already polished.

The private developer tablet and multiplayer authentication are planned follow-up features. A client-only menu cannot securely enforce owner-only access in multiplayer, so real access control must be checked by a server.
