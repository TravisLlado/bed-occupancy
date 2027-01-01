// Kept apart from main.cpp so a new commit doesn't change BUILD_TIME (see
// build_info.py, which defines GIT_COMMIT for this file only).
extern const char* const GIT_COMMIT_ID;
const char* const GIT_COMMIT_ID {GIT_COMMIT};
