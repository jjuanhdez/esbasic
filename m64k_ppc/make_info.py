import io
import struct
import sys
import time
from pathlib import Path

try:
    from PIL import Image, ImageDraw
except ImportError:
    print("[ERROR] La libreria 'Pillow' no esta instalada.")
    print("        Instalala ejecutando: pip install pillow")
    sys.exit(1)
    
# Tipos de icono en AmigaOS / MorphOS (do_Type)
ICON_TYPES = {
    "drawer": 2,   # WBDRAWER  (Carpeta)
    "tool": 3,     # WBTOOL    (Ejecutable: esBASIC)
    "project": 4,  # WBPROJECT (Documento / Script con DefaultTool)
}

def compose_variant_png(favicon_path: str, variant: str, size: int = 64) -> bytes:
    """
    Crea una imagen PNG de 64x64 a partir de favicon.png adaptada al tipo de icono:
    - 'tool': el favicon limpio redimensionado.
    - 'drawer': una carpeta azul/naranja estilo Amiga/MorphOS con el favicon encima.
    - 'project': una hoja de documento blanca con esquina doblada y el favicon en miniatura.
    """
    logo = Image.open(favicon_path).convert("RGBA")
    canvas = Image.new("RGBA", (size, size), (0, 0, 0, 0))
    draw = ImageDraw.Draw(canvas)

    if variant == "tool":
        # Logo principal centrado con ligero margen
        pad = 4
        logo_resized = logo.resize((size - pad * 2, size - pad * 2), Image.Resampling.LANCZOS)
        canvas.paste(logo_resized, (pad, pad), logo_resized)

    elif variant == "drawer":
        # Dibujar carpeta clasica estilo Amiga/MorphOS
        # Pestaña superior
        draw.rounded_rectangle([4, 10, 28, 22], radius=3, fill=(45, 110, 185, 255), outline=(20, 50, 95, 255), width=2)
        # Cuerpo trasero y delantero de la carpeta
        draw.rounded_rectangle([4, 16, size - 4, size - 6], radius=4, fill=(65, 145, 230, 255), outline=(20, 50, 95, 255), width=2)
        draw.line([6, 20, size - 6, 20], fill=(130, 195, 255, 255), width=2)
        # Pegar el favicon en el centro-derecha de la carpeta
        badge_size = int(size * 0.52)
        logo_badge = logo.resize((badge_size, badge_size), Image.Resampling.LANCZOS)
        canvas.paste(logo_badge, (size - badge_size - 8, size - badge_size - 8), logo_badge)

    elif variant in ("project", "guide", "script"):
        # Dibujar hoja de documento con esquina doblada
        left, top, right, bottom = 10, 4, size - 10, size - 4
        fold = 12
        poly = [
            (left, top),
            (right - fold, top),
            (right, top + fold),
            (right, bottom),
            (left, bottom),
        ]
        
        if variant == "script":
            # Estilo script ejecutable (fondo ligeramente ambar/gris tecnico)
            fill_bg = (245, 240, 225, 255)
            fold_bg = (220, 205, 175, 255)
        elif variant == "guide":
            # Estilo manual AmigaGuide (fondo azul muy suave)
            fill_bg = (235, 244, 255, 255)
            fold_bg = (190, 215, 245, 255)
        else:
            # Documento estandar (.readme)
            fill_bg = (245, 247, 250, 255)
            fold_bg = (200, 210, 225, 255)
            
        draw.polygon(poly, fill=(245, 247, 250, 255), outline=(80, 90, 110, 255))
        # Esquina doblada
        draw.polygon([(right - fold, top), (right, top + fold), (right - fold, top + fold)], fill=(200, 210, 225, 255), outline=(80, 90, 110, 255))
        # Lineas simulando texto
        for y in range(top + 16, bottom - 18, 6):
            draw.line([left + 6, y, right - 8, y], fill=(160, 170, 185, 255), width=2)
        # Miniatura del favicon en la esquina inferior derecha de la hoja
        badge_size = int(size * 0.42)
        logo_badge = logo.resize((badge_size, badge_size), Image.Resampling.LANCZOS)
        canvas.paste(logo_badge, (right - badge_size - 3, bottom - badge_size - 3), logo_badge)

    buf = io.BytesIO()
    canvas.save(buf, format="PNG")
    return buf.getvalue()
    
def pack_amiga_string(text: str) -> bytes:
    """Empaqueta una cadena terminada en NULL con longitud de 32 bits (formato DiskObject)."""
    if not text:
        return b""
    encoded = text.encode("latin1") + b"\x00"
    return struct.pack(">I", len(encoded)) + encoded
    
def build_amiga_png_icon(
    favicon_path: str,
    output_info_path: str,
    icon_type: str = "tool",
    stack_size: int = 32768,
    default_tool: str = "",
    visual_variant: str = "",
) -> bytes:
    icon_type = icon_type.lower()
    if icon_type not in ICON_TYPES:
        raise ValueError(f"Tipo invalido: {icon_type}. Usa drawer, tool o project.")

    variant = visual_variant if visual_variant else icon_type
    # Extraer ancho y alto del chunk IHDR del PNG (bytes 16..24)
    png_data = compose_variant_png(favicon_path, icon_type, size=64)
    width, height = struct.unpack(">II", png_data[16:24])
    do_type = ICON_TYPES[icon_type]

    # Construir cabecera clasica DiskObject (78 bytes, Big-Endian) para retrocompatibilidad
    # Magic (0xE310), Version (1), Gadget (44 bytes), Type, Pad, DefaultTool, ToolTypes, CurrentX, CurrentY, DrawerData, ToolWindow, StackSize
    magic = 0xE310
    version = 1
    no_position = -2147483648  # 0x80000000 (NO_ICON_POSITION)

    # Gadget structure (44 bytes)
    gadget = struct.pack(
        ">IhhhhHHIIIHHIIH",
        0,              # NextGadget
        0, 0,           # LeftEdge, TopEdge
        width, height,  # Width, Height
        0x0005,         # Flags (GFLG_GADGIMAGE | GFLG_GADGHCOMP)
        0x0003,         # Activation (GACT_RELVERIFY | GACT_IMMEDIATE)
        1,              # GadgetType (BOOLGADGET)
        1,              # GadgetRender (non-zero pointer flag)
        0,              # SelectRender
        0,              # GadgetText
        0,              # MutualExclude
        0,              # SpecialInfo
        0,              # GadgetID
        1               # UserData (1 = revision moderna)
    )

    # Resto de DiskObject (30 bytes)
    has_drawer_data = 1 if icon_type.lower() == "drawer" else 0
    has_default_tool = 1 if (icon_type == "project" and default_tool) else 0
    
    rest = struct.pack(
        ">BBIIiiIII",
        do_type,          # do_Type (2=Drawer, 3=Tool, 4=Project)
        0,                # do_Pad
        has_default_tool, # do_DefaultTool (1 si hay cadena a continuacion)
        0,                # do_ToolTypes (null)
        no_position,      # do_CurrentX
        no_position,      # do_CurrentY
        has_drawer_data,  # do_DrawerData
        0,                # do_ToolWindow
        stack_size        # do_StackSize (32 KB recomendado para interpretes)
    )

    disk_object_header = struct.pack(">HH", magic, version) + gadget + rest

    # Si es carpeta (Drawer), añadir estructura DrawerData clasica (56 bytes)
    drawer_data = b""
    # Estructura NewWindow (48 bytes) + campos DrawerData (14 bytes) = 62 bytes exactos
    if has_drawer_data:
        drawer_data = struct.pack(
            ">hhHHbbIIIIIIIhhHH",
            50, 50, 520, 300,  # LeftEdge, TopEdge, Width, Height de la ventana al abrirse
            -1, -1,            # DetailPen, BlockPen
            0x0002003F,        # IDCMPFlags
            0x0000100F,        # Flags
            0, 0, 0,           # FirstGadget, CheckMark, Title
            0, 0,              # Screen, BitMap
            100, 80,           # MinWidth, MinHeight
            65535, 65535       # MaxWidth, MaxHeight (65535)
        ) + struct.pack(">HiiHI", 1, 0, 0, 0, 0)  # dd_CurrentX, dd_CurrentY, dd_Flags, dd_ViewModes

    # Imagen clasica manima de respaldo (1-bit planar dummy de 1x1 para que no falle OS3 antiguo)
    fallback_image = struct.pack(">hhhhhIIBB", 0, 0, 1, 1, 1, 1, 0, 1, 0) + b"\x00\x00"
    
    # Cadena DefaultTool (si aplica, va despues de las imagenes clasicas)
    default_tool_blob = pack_amiga_string(default_tool) if has_default_tool else b""
    
    # En MorphOS y OS4/PowerIcons, el bloque PNG se anexa directamente tras el DiskObject clasico
    final_bytes = disk_object_header + drawer_data + fallback_image + png_data

    out_file = Path(output_info_path)
    out_file.parent.mkdir(parents=True, exist_ok=True)
    out_file.write_bytes(final_bytes)
    print(f"[OK] Generado local: {output_info_path} ({width}x{height}px, tipo={icon_type})")
    return final_bytes

def crc16_arc(data: bytes) -> int:
    crc = 0
    for b in data:
        crc ^= b
        for _ in range(8):
            crc = ((crc >> 1) ^ 0xA001) if (crc & 1) else (crc >> 1)
    return crc

def make_lha_level0_entry(internal_path: str, data: bytes) -> bytes:
    fname = internal_path.replace("/", "\\").encode("ascii")
    t = time.localtime()
    dos_time = (
        ((max(t.tm_year, 1980) - 1980) << 25)
        | (t.tm_mon << 21)
        | (t.tm_mday << 16)
        | (t.tm_hour << 11)
        | (t.tm_min << 5)
        | (t.tm_sec // 2)
    )
    crc = crc16_arc(data)
    body = (
        b"-lh0-"
        + struct.pack("<IIIBBB", len(data), len(data), dos_time, 0x20, 0x00, len(fname))
        + fname
        + struct.pack("<H", crc)
    )
    return struct.pack("<BB", len(body), sum(body) & 0xFF) + body + data

def parse_lha_entries(data: bytes):
    pos = 0
    n = len(data)
    entries = []
    while pos < n:
        if data[pos] == 0:
            break
        level = data[pos + 20]
        if level in (0, 1):
            hdr_size = data[pos]
            comp_size = struct.unpack_from("<I", data, pos + 7)[0]
            fname_len = data[pos + 21]
            fname = data[pos + 22 : pos + 22 + fname_len].decode("latin1").replace("\\", "/")
            total_hdr = hdr_size + 2
            if level == 1:
                ext_pos = pos + total_hdr
                while ext_pos + 2 <= n:
                    ext_size = struct.unpack_from("<H", data, ext_pos - 2)[0]
                    if ext_size == 0:
                        break
                    comp_size -= ext_size
                    ext_pos += ext_size
                total_hdr = ext_pos - pos
            end_entry = pos + total_hdr + comp_size
            entries.append((fname, data[pos:end_entry]))
            pos = end_entry
        elif level == 2:
            total_hdr = struct.unpack_from("<H", data, pos)[0]
            comp_size = struct.unpack_from("<I", data, pos + 7)[0]
            end_entry = pos + total_hdr + comp_size
            entries.append(("", data[pos:end_entry]))
            pos = end_entry
        else:
            raise ValueError(f"Nivel LHA no soportado: {level}")
    return entries

def inject_icons_into_lha(lha_path: str, package_folder: str, favicon_path: str):
    lha_file = Path(lha_path)
    if not lha_file.exists():
        print(f"[ERROR] No existe el archivo LHA: {lha_file}")
        sys.exit(1)

    # 1. Generar los 3 iconos directamente en la carpeta actual (m64k_ppc)
    drawer_bytes = build_amiga_png_icon(favicon_path, f"{package_folder}.info", "drawer")
    tool_bytes = build_amiga_png_icon(favicon_path, "esBASIC.info", "tool")
    proj_bytes = build_amiga_png_icon(favicon_path, "esBASIC.readme.info", "project")

    # 2. Definir sus rutas internas exactas dentro del .lha
    new_items = {
        f"{package_folder}.info": drawer_bytes,
        f"{package_folder}/esBASIC.info": tool_bytes,
        f"{package_folder}/esBASIC.readme.info": proj_bytes,
    }

    # 3. Leer el .lha existente, reemplazar si ya existian los .info y añadir los nuevos
    existing_entries = parse_lha_entries(lha_file.read_bytes())
    kept_blobs = [blob for name, blob in existing_entries if name not in new_items]
    new_blobs = [make_lha_level0_entry(internal_path, raw) for internal_path, raw in new_items.items()]

    lha_file.write_bytes(b"".join(kept_blobs + new_blobs) + b"\x00")
    print(f"\n[OK] Iconos inyectados correctamente en: {lha_file}")
    for path in new_items:
        print(f"     + {path}")

'''
if __name__ == "__main__":
    if len(sys.argv) == 4 and sys.argv[1] == "--inject-lha":
        inject_icons_into_lha(sys.argv[2], sys.argv[3], "favicon.png")
    elif len(sys.argv) == 4:
        build_amiga_png_icon(sys.argv[1], sys.argv[2], sys.argv[3])
    else:
        print("Uso:")
        print("  python make_info.py --inject-lha <ruta.lha> <nombre_carpeta_interna>")
        print("  python make_info.py <favicon.png> <salida.info> <drawer|tool|project>")
        sys.exit(1)
'''


if __name__ == "__main__":
    if len(sys.argv) == 5 and sys.argv[1] == "--emit":
        fav = sys.argv[2]
        out_dir = Path(sys.argv[3])
        pkg_name = sys.argv[4]

        # 1. Carpeta principal (fuera de out_dir)
        build_amiga_png_icon(fav, str(out_dir.parent / f"{pkg_name}.info"), "drawer")

        # 2. Ejecutable principal
        build_amiga_png_icon(fav, str(out_dir / "esBASIC.info"), "tool", stack_size=65536)

        # 3. Documentacion (.readme y .guide con MultiView)
        if (out_dir / "esBASIC.readme").exists():
            build_amiga_png_icon(
                fav, str(out_dir / "esBASIC.readme.info"), "project",
                default_tool="SYS:Utilities/MultiView", visual_variant="project"
            )
        if (out_dir / "esBASIC.guide").exists():
            build_amiga_png_icon(
                fav, str(out_dir / "esBASIC.guide.info"), "project",
                default_tool="SYS:Utilities/MultiView", visual_variant="guide"
            )

        # 4. Scripts de instalacion/desinstalacion de MorphOS (con IconX)
        for script_name in ("Install_MorphOS", "Uninstall_MorphOS"):
            if (out_dir / script_name).exists():
                build_amiga_png_icon(
                    fav, str(out_dir / f"{script_name}.info"), "project",
                    default_tool="C:IconX", visual_variant="script"
                )

    elif len(sys.argv) == 4:
        build_amiga_png_icon(sys.argv[1], sys.argv[2], sys.argv[3])
    else:
        print("Uso:")
        print("  python make_info.py --emit <favicon.png> <carpeta_destino> <nombre_paquete>")
        print("  python make_info.py <favicon.png> <salida.info> <drawer|tool|project>")
        sys.exit(1)
