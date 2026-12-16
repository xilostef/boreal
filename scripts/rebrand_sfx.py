"""Rebrands Mozilla's prebuilt 7-Zip self-extractor stub (the outer wrapper of the
installer) with Boreal's name, version and icon.

It compiles a small resource script with llvm-rc and writes the resulting
VERSIONINFO and icon resources into the stub with the Win32 UpdateResource API.

Usage: python rebrand_sfx.py <stub.sfx> <icon.ico> <version> <llvm-rc.exe>
The stub is modified in place.
"""
import ctypes
import struct
import subprocess
import sys
import tempfile
from ctypes import wintypes
from pathlib import Path

RC_TEMPLATE = r"""
LANGUAGE 9, 1
1 VERSIONINFO
  FILEVERSION {v4}
  PRODUCTVERSION {v4}
  FILEFLAGSMASK 0x3fL
  FILEFLAGS 0x0L
  FILEOS 0x40004L
  FILETYPE 0x1L
  FILESUBTYPE 0x0L
BEGIN
  BLOCK "StringFileInfo"
  BEGIN
    BLOCK "040904b0"
    BEGIN
      VALUE "CompanyName", "Boreal"
      VALUE "FileDescription", "Boreal Setup"
      VALUE "FileVersion", "{ver}"
      VALUE "InternalName", "boreal-setup"
      VALUE "LegalCopyright", "Boreal. Built on Mozilla Firefox source (MPL 2.0)."
      VALUE "OriginalFilename", "boreal-setup.exe"
      VALUE "ProductName", "Boreal"
      VALUE "ProductVersion", "{ver}"
    END
  END
  BLOCK "VarFileInfo"
  BEGIN
    VALUE "Translation", 0x409, 1200
  END
END

1 ICON "{ico}"
"""


def read_res(path):
    """Yields (type, name, language, data) for each entry of a .res file."""
    buf = Path(path).read_bytes()
    pos = 0

    def read_id(p):
        if struct.unpack_from("<H", buf, p)[0] == 0xFFFF:
            return struct.unpack_from("<H", buf, p + 2)[0], p + 4
        end = p
        while struct.unpack_from("<H", buf, end)[0] != 0:
            end += 2
        return buf[p:end].decode("utf-16-le"), end + 2

    while pos + 8 <= len(buf):
        data_size, header_size = struct.unpack_from("<II", buf, pos)
        rtype, p = read_id(pos + 8)
        rname, p = read_id(p)
        p = (p + 3) & ~3
        _data_version, _mem, language = struct.unpack_from("<IHH", buf, p)
        data = buf[pos + header_size: pos + header_size + data_size]
        if data_size:
            yield rtype, rname, language, data
        pos = (pos + header_size + data_size + 3) & ~3


def main(stub, ico, version, llvm_rc):
    parts = [int(x) for x in (version.split(".") + ["0", "0", "0"])[:4]]
    with tempfile.TemporaryDirectory() as tmp:
        rc = Path(tmp) / "boreal.rc"
        res = Path(tmp) / "boreal.res"
        rc.write_text(RC_TEMPLATE.format(
            v4=",".join(map(str, parts)), ver=version,
            ico=str(Path(ico).resolve()).replace("\\", "\\\\")), encoding="utf-8")
        subprocess.run([llvm_rc, "/fo", str(res), str(rc)], check=True)
        entries = list(read_res(res))

    k32 = ctypes.WinDLL("kernel32", use_last_error=True)
    k32.BeginUpdateResourceW.restype = wintypes.HANDLE
    k32.BeginUpdateResourceW.argtypes = [wintypes.LPCWSTR, wintypes.BOOL]
    k32.UpdateResourceW.argtypes = [wintypes.HANDLE, wintypes.LPVOID, wintypes.LPVOID,
                                    wintypes.WORD, wintypes.LPVOID, wintypes.DWORD]
    k32.EndUpdateResourceW.argtypes = [wintypes.HANDLE, wintypes.BOOL]

    h = k32.BeginUpdateResourceW(str(Path(stub).resolve()), False)
    if not h:
        raise OSError(ctypes.get_last_error(), "BeginUpdateResource failed")
    for rtype, rname, lang, data in entries:
        t = ctypes.c_void_p(rtype) if isinstance(rtype, int) else ctypes.c_wchar_p(rtype)
        n = ctypes.c_void_p(rname) if isinstance(rname, int) else ctypes.c_wchar_p(rname)
        blob = ctypes.create_string_buffer(data, len(data))
        if not k32.UpdateResourceW(h, t, n, lang, blob, len(data)):
            raise OSError(ctypes.get_last_error(), f"UpdateResource {rtype}/{rname} failed")
    if not k32.EndUpdateResourceW(h, False):
        raise OSError(ctypes.get_last_error(), "EndUpdateResource failed")
    print(f"[boreal] rebranded {stub}: {len(entries)} resources")


if __name__ == "__main__":
    main(*sys.argv[1:5])
