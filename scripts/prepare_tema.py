"""Aggiunge il conteggio e codifica i due ascolti da WAV esterni senza click."""
import argparse
from array import array
import math
from pathlib import Path
import subprocess
import tempfile
import wave

from generate_standards import MUSIC, load_catalogue, meter

RATE = 44100


def count_in(beats, bpm, pickup):
    """Il sorgente inizia con pickup quarti prima della prima battuta completa."""
    if not 0 <= pickup <= beats or bpm <= 0:
        raise ValueError('Controllare BPM e durata della levare')
    step = RATE * 60 / bpm
    offset = round((2 * beats - pickup if pickup else beats) * step)
    clicks = array('h', [0]) * round((2 if pickup else 1) * beats * step)
    for i in range(beats * (2 if pickup else 1)):
        accent = i % beats == 0
        freq = 1450 if accent else 1050
        gain = (7800 if accent else 6200) * (1 if i < beats else .45)
        for j in range(min(round(.08 * RATE), int(step))):
            t = j / RATE
            clicks[round(i * step) + j] = round(gain * math.exp(-65*t) * math.sin(2*math.pi*freq*t))
    return clicks, offset


def render(song, source, bpm, output):
    beats = meter(song)
    pickup = song.get('tema_levare', 0)
    clicks, offset = count_in(beats, bpm, pickup)
    with tempfile.TemporaryDirectory() as tmp:
        click = Path(tmp) / 'count.wav'
        with wave.open(str(click), 'wb') as f:
            f.setparams((1, 2, RATE, 0, 'NONE', ''))
            f.writeframes(clicks.tobytes())
        mix = (f'[0:a]loudnorm=I=-17:TP=-2:LRA=10,aresample={RATE},adelay={offset}S:all=1[p];'
               '[1:a]pan=stereo|c0=c0|c1=c0[c];[p][c]amix=inputs=2:normalize=0,alimiter=limit=0.9:level=0:latency=1')
        subprocess.run(['ffmpeg', '-v', 'error', '-y', '-i', str(source), '-i', str(click),
                        '-filter_complex', mix, '-ar', str(RATE), '-b:a', '192k',
                        '-metadata', f"title={song['titolo']} – Melodia e accordi – {bpm} BPM",
                        '-metadata', f'comment=count-in={beats}@{bpm};pickup={pickup}', str(output)], check=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('slug')
    parser.add_argument('studio', type=Path)
    parser.add_argument('uso', type=Path)
    args = parser.parse_args()
    songs = {t['slug']: t for t in load_catalogue()}
    if args.slug not in songs:
        parser.error('Brano assente dal catalogo')
    song = songs[args.slug]
    with tempfile.TemporaryDirectory(dir=MUSIC) as tmp:
        for path, suffix, key in [(args.studio, '-studio', 'bpm_studio'), (args.uso, '', 'bpm_uso')]:
            if path.suffix.lower() != '.wav':
                parser.error('Usare WAV senza conteggio')
            render(song, path, song[key], Path(tmp) / f'{args.slug}-tema{suffix}.mp3')
        for path in Path(tmp).glob('*.mp3'):
            path.replace(MUSIC / path.name)


if __name__ == '__main__':
    main()
