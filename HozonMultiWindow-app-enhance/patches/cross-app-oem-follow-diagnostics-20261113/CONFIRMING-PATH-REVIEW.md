# CONFIRMING持续而无PUBLIC_BOUND：静态复核

范围是冻结的Car2 + 合法包更新候选五文件期望后像，以及本次仅诊断增量。不是对当前受审生产的再次修改；也不将候选依赖视为已经批准。真实V221路径事实引用旧封存CROSS-APP-OEM.md，以下源码结论描述冻结依赖，不能直接宣称V221每一方法都与此相同。

## 可直接证明的事实

真实F10 `f10-music-follow.txt` SHA `ad89bae18bc46f670e2e6474da08d64479cf052a32733e4e45433245b660de0e`，483行。2026-11-12 22:02后378行：NO_PLAYING205、STATE_MISSING147、CONFIRMING17、NOT_JOINED8、IDENTITY1；PUBLIC_BOUND/OEM_BOUND均0。17条CONFIRMING都是pid12047、source=-2001、selection=12、connection=39。逐条数字证据在validation/confirming-real-log.json；未证明该动态source ID对应包名，也没有token事实。

PlaybackSourceFollower.run在一次read(true)得到OK、无OEM冲突/手动抑制后，只要pendingToken为空、token变化或pendingStamp对象变化，就记录CONFIRMING并返回，安排下一次至少150ms确认。下一轮仍要完整read，再运行followPublic；异常、NO_PLAYING、缺state等reject会清空pendingToken/pendingStamp。因此：

- CONFIRMING只证明本轮进入待确认，不证明下一轮仍OK或已调用followPublic。
- selection/connection数字相同不能证明同token；当前日志没有token事实，不补造。
- 同token、同stamp且持续OK时，同选intent的return false本身不会清空pending，因此**不能仅靠该分支解释每条新的CONFIRMING**。期间reject、候选token变化等仍需真实证据。

SourceRuntime.followPublic的原顺序完整保留：followerActive → followJoined → caller.permits(actual) → 复用有效follow token → 复用有效显式route → observation.selectedIntent(entry) → 新bind。前两个复用分支要求Browser.matchesToken；该方法同时要求!closed、有controller、token相同、valid()，会检查当前stamp、身份/安装锚点、权限、必要的continuation/follower门槛。诊断未新增一次matchesToken/valid查询。

selectedIntent要求观察者alive、当前选择epoch/key吻合、成员集含entry且同key，**不要求browser存在或有效**。一旦为真，followPublic调用cardWaiting后返回false。cardWaiting仅在current且!delegated时记录stage45/reason25并调度；delegated为true则本方法不调度。该确定返回规则不等价于已证实“delegated卡死”缺陷：Browser.fail会通过当前browser/stamp检查归还观察权；followUnavailable先returnObservationBeforeRetirement；detach/returned/uiFailed等也可撤回delegation。未取得实际路径和状态组合，不能证明这些机制被绕过。

## 恢复与PUBLIC_BOUND不是同一终点

restoreSelection保持同选intent的origin及身份锚点；恢复不是自动重新select。旧恢复入口selectedRecoveryStamp要求follower有效、!followedBinding、显式恢复世代和UID/updated匹配、browser存在且recoverableSelection通过。后者要求closed、公用显式route、非observedRoute、当前stamp、同安装/更新和身份。RESTORED intent不能假装EXPLICIT取得此入口。

read(true)中的recoverSelected，以及SelectedObservationOwner→Proof→acceptObservation→connectContinuedObserved，是另外两条真实接续路径。它们仍受身份、all-state、token唯一、membership、lease和当前proof检查约束；不会自动写music_follow PUBLIC_BOUND。PUBLIC_BOUND只在follower.run收到followPublic返回true时写入。因此没有PUBLIC_BOUND，不能单独证明合法恢复或UI接续失败。应联合既有stage37、43/44/45、Browser 20/21/22/28等连续性诊断看实际终点。

## 本次可区分与仍需新日志的部分

新event7直接区分：1 inactive、2 not joined、3 permits拒绝、4有效自动绑定复用、5有效显式route复用、6同选intent交接等待、0开始新bind、7browser关闭、8返回true、9异常。event6携带同轮NOT_JOINED的UID/catalog/external/joined。OEM notice单独走flow1，不把公共NOT_JOINED当作OEM权限。

该增量没有新增follower待确认token的标识，不把CONFIRMING与后续不同seq按时间硬连；也没有为selected owner/recovery每个内层返回再扩张schema。reason3只能证明permits返回false，reason6只能证明selectedIntent分支命中，reason7只能证明最终browser.closed；其内层原因仍须既有连续性日志/新实车采集。所有新事件会限流，未观察不能等同未执行。

确定的诊断缺口是：旧music_follow没有followPublic各返回原因，PUBLIC_BOUND没有覆盖全部接续成功路径，实际V221缺少OEM入口→pending→拒绝/提交→metadata/Holder的精确关联。现有证据**没有证明需要放宽任何业务门槛，也没有唯一定位跨应用失跟的业务根因**。交付只补诊断，未实施猜测性的同选intent、恢复或Browser修复。
