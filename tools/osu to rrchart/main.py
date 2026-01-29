import os
import json
import random

# =============================================================================
# CONFIGURATION & CONSTANTS
# =============================================================================
OSU_COORD_MAX = 512    # Osu! native coordinate space is 512x384
RR_POS_MIN = 85        # Minimum coordinate in your GameMaker project
RR_POS_MAX = 695       # Maximum coordinate in your GameMaker project
ROWS_PER_BEAT = 48     # Your internal timing: 48 rows = 1 beat

# =============================================================================
# COORDINATE MATH
# =============================================================================
def normalize_coord(coord):
    """
    Maps Osu! coordinates (0-512) to your Bit.Trip style game range.
    """
    return RR_POS_MIN + (coord / OSU_COORD_MAX) * (RR_POS_MAX - RR_POS_MIN)

# =============================================================================
# TIMING & ROW CONVERSION
# =============================================================================
def get_row_from_ms(ms, timing_points):
    """
    Calculates the exact row number for a given millisecond timestamp.
    Formula: row = (elapsed_ms / ms_per_beat) * 48
    """
    # Find the active timing point (the one that started most recently before 'ms')
    active_point = timing_points[0]
    for pt in timing_points:
        if pt['time_ms'] <= ms:
            active_point = pt
        else:
            break
            
    # Calculate how far we are from the start of this timing section
    elapsed_ms = ms - active_point['time_ms']
    rows_in_section = (elapsed_ms / active_point['beatLength']) * ROWS_PER_BEAT
    
    # Total row = Starting row of section + rows passed since then
    return int(round(active_point['startRow'] + rows_in_section))

# =============================================================================
# FILE PARSING
# =============================================================================
def parse_osu_file(file_path):
    """
    Parses .osu file structure into Metadata, Timing, and HitObjects.
    """
    metadata = {}
    timing_points = [] # Stores raw timing data for math
    dots = []          # Stores raw note data

    with open(file_path, 'r', encoding='utf-8') as f:
        lines = f.readlines()

    section = None
    current_start_row = 0
    
    for line in lines:
        line = line.strip()
        if not line or line.startswith('//'): continue
        if line.startswith('[') and line.endswith(']'):
            section = line
            continue

        # 1. READ METADATA
        if section == '[Metadata]':
            if ':' in line:
                key, value = line.split(':', 1)
                metadata[key.strip()] = value.strip()

        # 2. READ TIMING POINTS (To handle BPM)
        elif section == '[TimingPoints]':
            parts = line.split(',')
            if len(parts) < 8: continue

            time_ms = float(parts[0])
            beat_length = float(parts[1])
            uninherited = int(parts[6]) # 1 = New BPM, 0 = Inherited (Slider velocity)

            if uninherited == 1:
                # If it's not the first point, calculate startRow based on previous point
                if timing_points:
                    prev = timing_points[-1]
                    duration = time_ms - prev['time_ms']
                    current_start_row += (duration / prev['beatLength']) * ROWS_PER_BEAT

                bpm = 60000 / beat_length
                timing_points.append({
                    "time_ms": time_ms,
                    "beatLength": beat_length,
                    "bpm": bpm,
                    "startRow": current_start_row
                })

        # 3. READ HIT OBJECTS (The Notes)
        elif section == '[HitObjects]':
            parts = line.split(',')
            if len(parts) < 3: continue
            
            x = int(parts[0])
            y = int(parts[1])
            ms_time = int(parts[2])
            
            # Convert milliseconds to your GameMaker Rows
            row_val = get_row_from_ms(ms_time, timing_points)
            
            dots.append({
                "row": row_val,
                "pos_x": x,
                "pos_y": y,
                "type": "normal"
            })

    # Prepare BPM list for the JSON header (for GM reference)
    bpm_header = [{"row": p['startRow'], "bpm": p['bpm']} for p in timing_points]
    
    return metadata, bpm_header, dots

# =============================================================================
# JSON GENERATION
# =============================================================================
def build_rrchart(metadata, bpms, dots, use_x=True, seed=None):
    """
    Formats the parsed data into your custom .rrchart (JSON) structure.
    """
    random.seed(seed or 0)
    chart = {
        "song": metadata.get("Title", "songName"),
        "songUnicode": metadata.get("TitleUnicode", metadata.get("Title", "songName")),
        "artist": metadata.get("Artist", "artistName"),
        "artistUnicode": metadata.get("ArtistUnicode", metadata.get("Artist", "artistName")),
        "internal": metadata.get("Source", "gamemakerAssetName"),
        "chartCreator": metadata.get("Creator", "Unknown"),
        "difficulty": metadata.get("Version", "Easy"),
        "difficultyValue": 0,
        "offset": 0,
        "seed": seed or 0,
        "bpms": bpms,
        "dots": []
    }

    for dot in dots:
        # Use X or Y coordinate based on which variant we are making
        pos = normalize_coord(dot['pos_x'] if use_x else dot['pos_y'])
        
        chart["dots"].append({
            "row": dot['row'], # Now in 1/48th beat units!
            "pos": pos,
            "type": dot['type']
        })

    return chart

# =============================================================================
# MAIN EXECUTION LOOP
# =============================================================================
def convert_osu_file(file_path):
    base_name = os.path.splitext(os.path.basename(file_path))[0]
    metadata, bpms, dots = parse_osu_file(file_path)

    # Export both X-axis and Y-axis versions
    for axis in ['x', 'y']:
        is_x = (axis == 'x')
        rr_data = build_rrchart(metadata, bpms, dots, use_x=is_x, seed=random.randint(0, 99999))
        output_name = f"{base_name}_{axis}.rrchart"
        
        with open(output_name, 'w', encoding='utf-8') as f:
            json.dump(rr_data, f, indent=4)
        print(f"  -> Created: {output_name}")

def main():
    osu_files = [f for f in os.listdir('.') if f.endswith('.osu')]
    if not osu_files:
        print("Error: No .osu files found in this directory!")
        return

    for osu_file in osu_files:
        print(f"Processing: {osu_file}...")
        convert_osu_file(osu_file)
    print("\nAll done! Your charts are ready for GameMaker.")

if __name__ == "__main__":
    main()