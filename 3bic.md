---
created: 2026-06-28
---
# Word2Vec and BERT for Sites Embedding

tags: #word2vec #bert #embedding #ml

For the task of embedding sites so we can measure their similarities.
Turns out Word2Vec (which on this context is named item2vec) is considered better than attention based models like BERT and its variants.
The reason is that word2vec, based on a skip-gram and the distributional hypothesis.
By that it catches context "membership"
Attention based tools, in contrast, are aimed to capture sequential context.
When dealing with browsing history and sites the first is more meaningful than the latter.
Also Word2Vec "doesn't care" for language or encoding and so on.
