# tileAtlasGenerator.py
# AI-generated, use with caution

from PIL import Image

TILE_W = 64
TILE_H = 20
OUTPUT_FILE = "cell_atlas.png"

tiles = {
    1: {
        "fill_color": (0, 0, 0, 255),
        "border_color": None,
        "border_width": 0,
    },
    2: {
        "fill_color": (255, 255, 255, 255),
        "border_color": (200, 200, 200, 255),
        "border_width": 1,
    },
    3: {
        "fill_color": (255, 255, 255, 255),
        "border_color": (0, 180, 0, 255),
        "border_width": 2,
    },
    4: {
        "fill_color": (255, 255, 255, 255),
        "border_color": (90, 90, 90, 255),
        "border_width": 2,
    },
    5: {
        "fill_color": (255, 255, 255, 255),
        "border_color": (220, 0, 0, 255),
        "border_width": 2,
    },
    6: {
        "fill_color": (255, 255, 255, 255),
        "border_color": (0, 80, 220, 255),
        "border_width": 2,
    },
}


def make_tile(width: int, height: int, fill_color, border_color, border_width: int) -> Image.Image:
    tile = Image.new("RGBA", (width, height), fill_color)
    pixels = tile.load()

    if border_color is not None and border_width > 0:
        bw = min(border_width, width // 2, height // 2)

        for y in range(height):
            for x in range(width):
                if (
                    x < bw or
                    x >= width - bw or
                    y < bw or
                    y >= height - bw
                ):
                    pixels[x, y] = border_color

    return tile


def build_atlas(tile_defs: dict, tile_w: int, tile_h: int) -> Image.Image:
    tile_ids = sorted(tile_defs.keys())
    atlas_w = len(tile_ids) * tile_w
    atlas_h = tile_h

    atlas = Image.new("RGBA", (atlas_w, atlas_h), (0, 0, 0, 0))

    for i, tile_id in enumerate(tile_ids):
        params = tile_defs[tile_id]
        tile = make_tile(
            width=tile_w,
            height=tile_h,
            fill_color=params["fill_color"],
            border_color=params["border_color"],
            border_width=params["border_width"],
        )
        atlas.paste(tile, (i * tile_w, 0))

    return atlas


if __name__ == "__main__":
    atlas = build_atlas(tiles, TILE_W, TILE_H)
    atlas.save(OUTPUT_FILE)
    print(f"Saved atlas to {OUTPUT_FILE}")