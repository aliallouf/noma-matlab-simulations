# NOMA vs OFDMA: MATLAB simulations

MATLAB reproduction of two figures from the book chapter  
**"Non-Orthogonal Multiple Access (NOMA) for 5G Networks"**, R. C. Kizilirmak, in *Towards 5G Wireless Networks – A Physical Layer Perspective*, InTech, 2016. DOI: [10.5772/66048](http://dx.doi.org/10.5772/66048)

The scripts compare **NOMA** (users share the same band and time, separated by power level, decoded with successive interference cancellation) with **OFDMA** (users get orthogonal subcarriers) on a downlink with a base station and two users.

## Background in short

- **NOMA**: the base station superimposes all users' signals. More power goes to the farther user. Each receiver decodes the strongest signal first, subtracts it, and repeats until it reaches its own signal (SIC).
- **OFDMA**: bandwidth is split, so users do not interfere with each other.
- **Rate of user k (NOMA, perfect SIC)**: `R_k = W log2(1 + P_k |g_k|^2 / (N + sum_{i<k} P_i |g_k|^2))`
- **Energy efficiency**: `EE = R_T / (P_T + P_static)` in bits/joule.

## Files

| File | What it does |
|---|---|
| `noma_vs_ofdma_rate_pairs.m` | Achievable rate pairs (R1, R2) for 2 users, both at 10 dB (paper Fig. 5) |
| `noma_vs_ofdma_ee_se.m` | Energy efficiency vs spectral efficiency as transmit power grows (paper Fig. 8) |
| `images/` | Output figures from running the scripts |

## How to run

1. Open MATLAB (or GNU Octave) in this folder.
2. Run a script, for example:
   ```matlab
   noma_vs_ofdma_rate_pairs
   noma_vs_ofdma_ee_se
   ```
No toolboxes are needed.

## 1. Rate pairs

Both users have a 10 dB channel. The NOMA curve sweeps the power split `alpha` between the users. The OFDMA curve sweeps the bandwidth split with equal power.

![Rate pairs](images/noma_vs_ofdma_rate_pairs.png)

What to see:
- NOMA (red) lies on or above OFDMA (black) everywhere. They touch around the equal-rate point (about 1.7 bps/Hz each).
- With equal channel gains the NOMA sum rate stays constant at `log2(11)` ≈ 3.46 bps/Hz, so the NOMA boundary is a straight line.
- OFDMA loses the most when the rates are unbalanced.
- The OFDMA curve stops just short of the axes because `alpha = 0` and `alpha = 1` give 0·∞ = NaN, which MATLAB does not plot.

## 2. Energy efficiency vs spectral efficiency

Setup: B = 5 MHz, noise density -150 dBW/Hz, channel gains -120 dB (user 1) and -140 dB (user 2), circuit power 100 W, transmit power swept from 1 to 100 W. NOMA gives 10 % of the power to the near user and 90 % to the far user. OFDMA splits power and bandwidth equally.

![EE vs SE](images/noma_vs_ofdma_ee_se.png)

What to see:
- Both curves rise, peak (the "green point" of maximum EE), then fall, because extra transmit power adds less and less rate.
- NOMA reaches higher SE and a higher peak EE than OFDMA.

## Notes

- Perfect SIC is assumed in both scripts. The paper also studies imperfect cancellation (its Fig. 7), which is not included here.
- Fixed power-split choices (10 %/90 % for NOMA) are not optimised. The paper formulates a fairness-constrained power allocation (its Eq. 10) solved by exhaustive search; this is not implemented here.

## Reference

R. C. Kizilirmak, "Non-Orthogonal Multiple Access (NOMA) for 5G Networks," in *Towards 5G Wireless Networks – A Physical Layer Perspective*, InTech, 2016, pp. 83–98. Licensed CC BY 3.0. The code in this repository is taken from the chapter's appendix.
