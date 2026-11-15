# Actual-list membership resolution

SourcePicker already renders OEM rows with 原厂音源 and external rows with the exact package name. Rows calculate joined from SourceDirectory.joined(helper, entry), i.e. actual iconList. Existing button text is 未加入/添加 or 已加入/移除. The + music source manager is therefore the executable resolution for an installed independent app that is discoverable but not joined: add that exact app row voluntarily. OEM 网易 and independent 网易 remain separate entries even when labels match.

SourceDiscovery includes known independent Netease package plus public media services, audio category, music launcher and authorized active sessions; merely discovering does not join. If a user removed an app, it remains unjoined until voluntarily added. No automatic mapping or restoration is introduced. Existing OEM members continue to follow actual list and persisted explicit membership choices.

If field diagnostics say app_member=1 yet follower catalog/external/joined rejects, collect that exact same-window route and helper lease rather than ask the user to add a duplicate. Current evidence does not prove that inconsistency.
