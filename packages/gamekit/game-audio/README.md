# game-audio 0.1.0

Headless audio asset decoding and spatial gain helpers for 2D/3D games.
Pure Train; depends on game-math. No device, playback, mixer, streaming,
codec conversion or audio drivers are included.

## Installation

After registry availability use `train add game-audio@0.1.0`. To use the
source checkout locally, publish game-math, then game-audio, in an isolated
Depot via `train publish --local`.

```train
board game_math;
board game_audio;
depart {
    let spatial = game_audio.spatial3(game_math.vec3(5.0,0.0,0.0),
                                    game_math.vec3(1.0,0.0,0.0),
                                    0.0,10.0);
    match spatial {
        Option.Some(gains) => assert(gains.right==0.5 && gains.left==0.0),
        Option.None => assert(false)
    }
}
```

- `decode(bytes: Vec<u8>) -> Result<Wave,String>` accepts an entire RIFF/WAVE
  byte buffer (max 16 MiB), classic format tag 1, exact 16-byte fmt
  chunk preceding exactly one data chunk, LE integer PCM 8/16/24/32-bit,
  mono/stereo, sample rates 1–384000 Hz. Empty valid audio is accepted.
  RIFF size, each chunk size/padding and frame alignment/rate are checked;
  unknown chunks are skipped; maximum 4096 chunks. Big-endian RIFX,
  RF64, extended fmt, floating-point PCM, WAVE_FORMAT_EXTENSIBLE,
  compressed codecs, multiple data chunks and trailing bytes outside RIFF
  are rejected. Caller must limit file reads before loading.
- `Wave.frames(), channels(), sample_rate(), bits_per_sample(), duration_seconds()`
  report validated metadata. `Wave.sample(frame,channel)` returns normalized
  f64 sample [-1,1), or None on invalid indices. Samples are interleaved in
  original bytes, decoded on access rather than expanded into another vector.
- `spatial2(delta,right,near,far)` and `spatial3(...)` provide left/right
  linear gains. `delta` is source minus listener, `right` nonzero listener
  right direction (normalized internally). Attenuation is full up to near,
  linearly fades to zero at far. Centered source has half gain per channel;
  directly right or left has full gain in that channel. Both zero past far.
  Returns None for invalid distance settings, nonfinite input, invalid
  listener orientation or relative position/near/far beyond ±1e12.
  No HRTF, Doppler, occlusion, or psychoacoustic distance model.

Tests use only synthetic byte fixtures (not music). Run
`train test --backend native` (Linux x86_64) or `train test --backend clang`
(on supported compiler hosts).
