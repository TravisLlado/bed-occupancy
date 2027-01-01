# PlatformIO extra script: build details compiled into the firmware.
#
# - Compiles with TZ=UTC, so __DATE__/__TIME__ (the software version, see
#   BUILD_TIME in src/main.cpp) are UTC and never step backward at a DST change.
# - Passes the git commit to src/version.cpp only. Passing it to every file
#   would recompile main.cpp, and so change the software version, on each commit.
import subprocess

Import("env")  # noqa: F821 -- provided by PlatformIO

env["ENV"]["TZ"] = "UTC0"  # noqa: F821

try:
    commit = subprocess.check_output(
        ["git", "describe", "--always", "--dirty", "--exclude=*"],
        cwd=env.subst("$PROJECT_DIR"), text=True).strip()  # noqa: F821
except (OSError, subprocess.CalledProcessError):
    commit = "unknown"


def add_commit(env, node):
    return env.Object(
        node, CPPDEFINES=list(env["CPPDEFINES"]) + [("GIT_COMMIT", env.StringifyMacro(commit))])


env.AddBuildMiddleware(add_commit, "*version.cpp")  # noqa: F821
