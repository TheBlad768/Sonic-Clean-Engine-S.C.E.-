DESCRIPTION:
        Finds duplicate level chunks across acts, moves them to a primary `main` file, and patches 2-byte IDs in layouts

USAGE:
        ChunkOptimizer --chunks CH --fg-layouts L1 L2 L3 [MORE...] --bg-layouts L1 L2 L3 [MORE...]

OPTIONS:
        --chunks   - List of input chunk files
        --fg-layouts  - List of foreground layout files to patch
        --bg-layouts  - List of background layout files to patch
