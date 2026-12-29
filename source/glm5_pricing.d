module glm5_pricing;

struct RateCard {
    string model;
    double inputPer1M;
    double cachedInputPer1M;
    double outputPer1M;
}

struct Usage {
    long inputTokens;
    long cachedInputTokens;
    long outputTokens;
}

double estimateCost(RateCard r, Usage u) pure nothrow @nogc @safe {
    long uncached = u.inputTokens - u.cachedInputTokens;
    if (uncached < 0) uncached = 0;
    return (cast(double) uncached / 1_000_000.0) * r.inputPer1M +
           (cast(double) u.cachedInputTokens / 1_000_000.0) * r.cachedInputPer1M +
           (cast(double) u.outputTokens / 1_000_000.0) * r.outputPer1M;
}
