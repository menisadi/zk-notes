---
created: 2026-06-25
---
# Online General Purpose Learning Algorithms

tags: #mab #ml #online

From what I understand, any learning algorithm can be used in the setting of MAB.
The way to do so is by drawing bootstrap samples to create an ensemble.
Then when picking an action we sample a model from the ensemble.
This model is use it to pick the best predicted action according to it.
