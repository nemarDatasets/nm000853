[![DOI](https://img.shields.io/badge/DOI-10.82901%2Fnemar.nm000853-blue)](https://doi.org/10.82901/nemar.nm000853)

# Cerebral Mechanisms Underlying the Effects of Auditory Stimuli During Submaximal Exercise: seven fNIRS pilot recordings during cycling

This is a derivative fNIRS dataset: seven pilot recordings of oxygenated (HbO) and deoxygenated (HbR) haemoglobin changes during cycle ergometry, converted to BIDS-NIRS (SNIRF) from the haemoglobin text exports in Zenodo record 8108750, Version 4. The recordings come from the pilot tests of a registered report on music, audiobook and no-audio conditions during exercise. They are not the main-study recordings.

## Source

- Dataset record: Zenodo, "Cerebral Mechanisms Underlying the Effects of Auditory Stimuli During Submaximal Exercise", Version 4, published 2023-07-03
- DOI: https://doi.org/10.5281/zenodo.8108750
- URL: https://zenodo.org/records/8108750
- Licence of the record: CC-BY-4.0 (https://creativecommons.org/licenses/by/4.0/legalcode)
- Creators: the record was blinded for peer review. `Authors` in `dataset_description.json` are the authors of the published article.
- Article: Guérin, S. M. R., Karageorghis, C. I., Coeugnet, M. R., Bigliassi, M., & Delevoye-Turrell, Y. N. (2026). Effects of auditory stimuli during exhaustive exercise on cerebral oxygenation and psychophysical responses. Imaging Neuroscience. https://doi.org/10.1162/imag.a.1166
- Registered-report recommendation (Stage 2): https://doi.org/10.24072/pci.rr.101114

Please cite the Zenodo record and the article.

## Ethics

The published article states: "The present protocol has been reviewed and accepted by the ethics committee of the University of Lille (ref. D2021-001)." The Stage 1 manuscript in the Zenodo record gives the same reference number. The article describes the pilot tests as a check that this protocol was feasible.

## What was converted

- Converted: the 7 raw haemoglobin text exports of the record, giving 7 SNIRF recordings from 3 participant labels (3.086 hours in total).
- Not converted: 7 filtered text exports of the same recordings, 1 manuscript PDF, 4 supplementary DOCX files and 1 R Markdown power analysis. The 2021 export also has absorbance columns at 780, 805 and 830 nm, which were not converted. All of these are available from the Zenodo record.
- The original files are not included in this copy.

## Participants, sessions and task

- `sub-S01` and `sub-S02` use the participant codes of the record. `sub-p001` is the 2021 pilot recording; the record does not say who took part in it, so it has its own label.
- `task-cycling`: cycle-ergometer exercise. In the protocol, a 5-minute warm-up and a 1-minute transition are followed by exercise at 5% above the first ventilatory threshold, then active and passive recovery.
- `ses-A`, `ses-C` and `ses-M` keep the condition letters of the source file names. The record does not define the letters. They match the initials of the three protocol conditions (audiobook, control without audio, music), which is the likely meaning.
- `participants.tsv` holds only `participant_id`, because the record has no participant table.

## Recordings

There are 7 recordings: 6 sessions from 2 participants (`sub-S01` and `sub-S02`, 3 sessions each) and 1 recording without a session label (`sub-p001`). Recordings have 78, 81 or 105 channels in total. Of these, 52, 54 or 70 are haemoglobin channels (HbO and HbR); automated reports such as `derivatives/neuralreport/` count only those.

| Recording | Sampling rate (Hz) | Channels in total | HbO + HbR channels | Total-Hb channels (MISC) | Source-detector pairs | Duration (s) |
|---|---|---|---|---|---|---|
| sub-S01 ses-A | 10 | 78 | 52 | 26 | 26 | 1763.70 |
| sub-S01 ses-C | 10 | 78 | 52 | 26 | 26 | 1805.00 |
| sub-S01 ses-M | 5.26 | 105 | 70 | 35 | 35 | 1804.43 |
| sub-S02 ses-A | 10 | 78 | 52 | 26 | 26 | 1076.40 |
| sub-S02 ses-C | 10 | 78 | 52 | 26 | 26 | 1133.00 |
| sub-S02 ses-M | 10 | 78 | 52 | 26 | 26 | 1263.90 |
| sub-p001 | 7.69 | 81 | 54 | 27 | 27 | 2262.13 |

- Device: Shimadzu FOIRE-3000/16. The model and the wavelengths (780, 805 and 830 nm) come from the study protocol.
- Events: 41 markers over the 7 recordings. Every marker has the code `1`, and the record does not state what each one marks.

## Conversion

- Each text export was written to SNIRF. HbO and HbR are stored as processed channels and total haemoglobin as `MISC`. No signal was filtered, resampled, cropped or rescaled.
- The record does not say how the haemoglobin values were computed from the measured light intensities. This is why `DatasetType` is `derivative`.
- Unit: `mM.cm` in `channels.tsv` follows the convention of the Shimadzu software; the record does not state a unit. An automated check in `code/qc/` flags the unit as uncertain, so confirm it before interpreting absolute amplitudes.
- Optode positions: the exports hold none, so the coordinates in `optodes.tsv` are `n/a`.

## Files

- `sub-*/`: SNIRF recordings with their channel, event, optode, coordinate-system and metadata sidecars.
- `task-cycling_events.json`: description of the event columns.
- `derivatives/neuralreport/`: automated signal quality report.
- `code/`: conversion, processing and quality-check scripts, kept for reference (see `code/README`).

## Channel QC

Every channel of the 7 recordings was checked over the full duration for a constant value. The channel tables have 78 rows in five recordings, 81 rows in `sub-p001` and 105 rows in `sub-S01` `ses-M`, one for each channel in the SNIRF file. The files keep HbO and HbR in `data1` and total haemoglobin in `data2`. The rows of the tables are in another order than the columns of the files, so match channels by name.

In `sub-S01` `ses-M`, the pairs `S14_D7`, `S14_D10` and `S14_D11` are zero throughout. Their HbO, HbR and total-Hb channels (9 rows) are marked `bad` with the reason in `status_description`. No other recording has a constant channel.
