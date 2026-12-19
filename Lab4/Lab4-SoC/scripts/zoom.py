"""Set the time window and column widths of a Vivado-generated WCFG."""
import sys
import xml.etree.ElementTree as ET

path, start, end, cursor = sys.argv[1:]
tree = ET.parse(path)
root = tree.getroot()
zoom = root.find("zoom_setting")
if zoom is None:
    zoom = ET.SubElement(root, "zoom_setting")
for tag, time in (("ZoomStartTime", start), ("ZoomEndTime", end), ("Cursor1Time", cursor)):
    el = zoom.find(tag)
    if el is None:
        el = ET.SubElement(zoom, tag)
    el.set("time", f"{time} ns")
widths = root.find("column_width_setting")
if widths is not None:
    for tag, width in (("NameColumnWidth", "100"), ("ValueColumnWidth", "90")):
        el = widths.find(tag)
        if el is not None:
            el.set("column_width", width)
tree.write(path, encoding="UTF-8", xml_declaration=True)
