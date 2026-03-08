# musicleague2spotify

Musicleague only generates Spotify playlists.  Convert them to Youtube using Odesli/Songlink.

## Input data

Download the Spotify playlist as a CSV via https://exportify.net/.

## Run

```bash
docker build -t ml2yt:0.25 --progress=plain .
```

```bash
time docker run -t -v /path/to/spotify.csv:/ml2yt ml2yt:0.25 spotify.csv
```

## Accreditation

Powered by Odesli/Songlink

## License

MIT License, Amndeep Singh Mann (2026)
