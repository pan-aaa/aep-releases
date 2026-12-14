"""Offline geom_decision_pts export for nav_collection_report.py --ribbon."""
import json
import math
import re


PALETTE = ('#FF0000', '#FF8000', '#FFFF00', '#00FF00', '#00FFFF', '#0000FF', '#8000FF')
RGB = tuple(bytes.fromhex(color[1:]) for color in PALETTE)
AXES = re.compile(r'(?:^| )n_([xyz])=(\[[^\[\]]*\])(?= |$)')


def color_at(fraction):
    position = fraction * (len(RGB) - 1)
    index = min(int(position), len(RGB) - 2)
    weight = position - index
    channels = (round(start + (end - start) * weight) for start, end in zip(RGB[index], RGB[index + 1]))
    return '#' + bytes(channels).hex().upper()


def replay(text):
    results = re.findall(r'(?:^| )result=([^ ]+)', text)
    if results not in (['generated'], ['gate_off']) or not text.startswith('source=makeDecisionPts '):
        return 'unsupported_result', None
    axes = AXES.findall(text)
    if (len(axes) != 3 or {axis for axis, _ in axes} != set('xyz')
            or len(re.findall(r'(?:^| )n_[xyz]=', text)) != 3):
        return 'missing_or_duplicate_axis', None
    try:
        coordinates = {axis:json.loads(values) for axis, values in axes}
        if any(len(axis) != 64 for axis in coordinates.values()):
            return 'wrong_point_count', None
        if any(type(value) not in (int,float) or not math.isfinite(value)
               for axis in coordinates.values() for value in axis):
            return 'invalid_coordinate', None
    except (ValueError, OverflowError, RecursionError):
        return 'invalid_coordinate', None
    points = list(zip(coordinates['x'],coordinates['y'],coordinates['z']))
    zero = all(value == 0 for point in points for value in point)
    if results == ['gate_off']:
        return ('gate_off_zero' if zero else 'gate_off_nonzero'), None
    if zero:
        return 'generated_all_zero', None
    counts = re.findall(r'(?:^| )output_count=([^ ]+)', text)
    if counts and counts != ['64']:
        return 'count_mismatch', None
    if math.hypot(*points[0]) >= math.hypot(*points[-1]):
        return 'near_to_far_unverified', None
    distances = [0.0]
    for start, end in zip(points, points[1:]):
        distances.append(distances[-1] + math.dist(start, end))
    total = distances[-1]
    if not math.isfinite(total) or not total:
        return 'invalid_arc', None
    vertices = [[*point, distance, distance / total, color_at(distance / total)]
                for point, distance in zip(points, distances)]
    return 'offline_colored', {
        'schema':'nav-ribbon-offline-v1', 'source':'makeDecisionPts', 'result':'generated',
        'direction_assumption':'logged order, first endpoint closer to coordinate origin',
        'length':total, 'unit':'unknown', 'coordinate_frame':'unknown',
        'palette_srgb':PALETTE, 'columns':['x','y','z','arc','fraction','srgb'], 'vertices':vertices,
        'consumer':'unverified', 'polygon':'unavailable', 'unity_ack':None, 'rendered':'unknown',
    }
