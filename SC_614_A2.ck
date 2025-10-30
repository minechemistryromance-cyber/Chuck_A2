// Author: Sandra Chang
// Daft Punk inspired riff
// 09/24/25
<<< "Sandra Chang Assignment2" >>>;

// lead riff
// sound, reverb into stereo panning
SawOsc lead => NRev r => Pan2 pLead => dac;
0.3 => lead.gain;
0.15 => r.mix; // space

// bass
SqrOsc bass => NRev r2 => Pan2 pBass => dac;
0.3 => bass.gain;
0.15 => r2.mix;

// noise
Noise n => NRev r3 => Pan2 pNoise => dac;
0.05 => n.gain;
0.1 => r3.mix;

// high rings 
SinOsc high => NRev r4 => Pan2 pHigh => dac;
0.2 => high.gain;
0.3 => r4.mix;

// lead
// notes
[45, 45, 48, 45, 45, 48, 50, 52, 43, 45, 43, 45, 48, 50, 52] @=> int note[];
// duration
[0.5, 0.5, 0.5, 0.5, 0.5, 0.5, 0.5, 1.0,
0.5, 0.5, 0.5, 0.5, 0.5, 0.5, 1.0] @=> float duration[];
// volume
[0.3, 0.3, 0.35, 0.3, 0.3, 0.35, 0.4, 0.45,
0.25, 0.3, 0.25, 0.3, 0.35, 0.4, 0.5] @=> float gain[];

// Bass
// notes
[33, 33, 36, 36, 31, 31, 33, 33, 33, 33, 36, 36, 31, 31, 33] @=> int bassNote[];
// duration
[1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0] @=> float bassDuration[];
// volume/gain
[0.25, 0.22, 0.25, 0.25, 0.20, 0.22, 0.25, 0.25, 0.25, 0.25, 0.25, 0.25, 0.20, 0.22, 0.25] @=> float bassGain[];

// tempo
0.25::second => dur step;

// Indices in the melody where shimmer should appear
[1, 6, 8, 13] @=> int shimmerInd[]; // chosen notes in melody

// Main loop
while(true) {
    for(int i; i < note.size(); i++) {
        // Lead melody
        Std.mtof(note[i]) => lead.freq; // lead midi to freq 
        gain[i] => lead.gain; // lead gain array
        0 => pLead.pan; // melody centered
        
        // bass
        Std.mtof(bassNote[i]) => bass.freq; // bass midi to freq
        bassGain[i] => bass.gain; // bass gain array
        -0.5 => pBass.pan; // bass slightly left
        
        // shimmer loop
        0 => int doShimmer; // 0: no shimmer, 1 yes shimmer
        // loop through shimmerInd
        for(int j; j < shimmerInd.size(); j++) {
            // index 
            if(shimmerInd[j] == i) {
                1 => doShimmer;
            }
        }
        // play shimmer
        if(doShimmer == 1) {
            Std.mtof(note[i] + 12) => high.freq;
            0.2 => high.gain;
            Math.random2f(-1.0, 1.0) => pHigh.pan; 
        } else {
            0 => high.gain;
}        
        // noise random panning
        Math.random2f(-1.0, 1.0) => pNoise.pan;
        
        // duration array * 250ms = the actual lenghth for each note
        duration[i] * step => now;
        
    }
}
