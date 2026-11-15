# Existing bounded diagnostics under public-priority display policy

No new logger/thread/queue or payload is added. The existing FollowDiagnostics rate limits, shared queue/drop accounting and F10 bounds remain. Existing export_music_route.py and export_music_identity.py are copied byte-identically from the sealed combination.

OEM conflict logs remain music_follow reason14 and music_route event4 reason32+scanReason. In this candidate they mean this OEM reception attempt was rejected, not global public-route revocation. They do not identify the playing package, prove audio-focus ownership, or prove that public state was present.

Public confirmation remains music_follow reason11; public binding reason12 and music_route event7 distinguish the existing followPublic return. OEM rejection no longer clears pending/public binding. Public failures retain their own unknown/identity/multi-playing/multi-token/NOT_JOINED reasons and may retire the route through their original path. Logs can be suppressed/dropped; absent rows are not absence proof. No new-policy real vehicle sample exists.

Use old-real-log exporter comparison only for parser compatibility, not policy runtime proof.
