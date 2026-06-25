# TIL: Online General Purpose Learning Algorithms

From what I understand, any learning algorithm can be used in the setting of [[MAB]].
The way to do so is by drawing bootstrap samples to create an ensemble.
Then at when picking an action we sample of the ensemble and use it to pick the best predicted action according to it.
