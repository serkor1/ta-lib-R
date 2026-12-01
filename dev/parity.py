"""Generate reference values from upstream TA-Lib (Python wrapper).

Runs every TA-Lib function with its default parameters and default
input columns, and writes one CSV per function.

Usage:
    python dev/parity.py <ohlcv.csv> <output_dir>

The input CSV needs the columns open, high, low, close, volume.
Each output CSV has one column per indicator output; rows that
TA-Lib does not compute (the lookback) are written as NA.

Requires: pip install TA-Lib numpy
"""

import csv
import sys
from pathlib import Path

import numpy as np
import talib
from talib import abstract

COLUMNS = ["open", "high", "low", "close", "volume"]


def fmt(value):
    """Format one cell: NA for missing, full precision otherwise."""
    if isinstance(value, (float, np.floating)):
        return "NA" if np.isnan(value) else repr(float(value))
    return str(int(value))


def main(input_csv, output_dir):
    output_dir = Path(output_dir)
    output_dir.mkdir(parents=True, exist_ok=True)

    data = np.genfromtxt(input_csv, delimiter=",", names=True)
    inputs = {name: data[name].astype(float) for name in COLUMNS}

    skipped = []
    for name in talib.get_functions():
        function = abstract.Function(name)

        try:
            outputs = function(inputs)
        except Exception as error:
            skipped.append(f"{name}: {error}")
            continue

        # single-output functions return a bare array
        if len(function.output_names) == 1:
            outputs = [outputs]

        with open(output_dir / f"{name}.csv", "w", newline="") as file:
            writer = csv.writer(file)
            writer.writerow(function.output_names)
            for index, row in enumerate(zip(*outputs)):
                # integer outputs cannot hold NaN, so upstream leaves
                # the lookback rows as 0 - write them as NA instead
                if index < function.lookback:
                    writer.writerow(["NA"] * len(row))
                else:
                    writer.writerow([fmt(value) for value in row])

    print(f"wrote {len(talib.get_functions()) - len(skipped)} files to {output_dir}")
    for line in skipped:
        print(f"skipped {line}")


if __name__ == "__main__":
    if len(sys.argv) != 3:
        sys.exit(__doc__)
    main(sys.argv[1], sys.argv[2])
