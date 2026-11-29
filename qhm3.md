---
created: 2026-07-30
---

# Thomson Sampling - Main Ideas

tags: #thompson-sampling #mab #ml #bandits

See also: [[h2bj]]

## What We Are Modeling

The model treat the parameters, the weights, as random.
So instead of fixed coefficients we have a covariance matrix and a bias vector *for each action*.
At each round we sample, for each action, random, plausible, coefficients and multiply them with the context to get the randomized reward for the action.

## How Is the Sampling Done

The practical idea is to draw from each action's posterior distribution.
We could, in theory, analytically compute the "win-ratio" of each of the priors and sample from this as a multinomial distribution. But this problem results integration of a high dimensional Gaussian, which needs to be solved numerically or using some sort of approximation (Gauss-Hermite). This turns out to be much slower (~x20) than the current approach.

## Notes

- The model include a 'scale' parameter which is a fixed hyperparameter used to control the exploration level of the model (defaults to 1).
