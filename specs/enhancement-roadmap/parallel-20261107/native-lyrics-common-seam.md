# 原生严格适配：共用宿主接缝

2026-11-07。主线负责生产和共用引擎，QQ候选独占 `lyrics/qq-native-adapter/`，网易由主线补齐。用户已明确严格防串词，不再保留待选项。以下接口与共用生命周期已在本地主线候选实现并编译，尚未接入生产；不要求QQ修改共用源码。

## QQ候选编译接口

包：`com.hozonauto.netahome.dockcard.media`。

```java
public interface NativeLyricAdapter {
    void start(android.content.Context application, LyricProtocol.Track hostTrack);
    void stop();
}
```

QQ交付使用 `QqNativeLyricAdapter(Selection, Sampler)`，不是无参构造，也不实现这个接口。主线已实现 `QqNativeAdapterBinding implements NativeLyricAdapter`，保留原QQ两源，以真实 `EndpointProvider` 连接生命周期。start/stop均由主线程调用；stop幂等、取消监听/请求、关闭持有Session、使晚回调失效。source5/8分别注册实际完成的适配器；当前两源都还没有可注册的完整授权/状态来源，不默认安装占位实现。

五Java现有接口沿用：`LyricProtocol.connect(VERSION,"native.qq")` 返回Session，`Session.track()` 必须与start传入的 hostTrack 是同一对象；否则立即close并返回。保存该对象及真实 user/session/songId/playback-instance/request-generation。异步回调仅使用请求创建时上下文；不得回调时新connect以便让旧结果套上新身份。

提交沿用 `Session.submit(version, track, sequence, sentElapsedMs, "ms", kind, state, positionMs, lrc)`。状态为PLAYING=1/PAUSED=2/STOPPED=3；DOCUMENT=1/POSITION=2/CLEAR=3/DISCONNECT=4。整首LRC不超过LyricDocument.MAX_CHARS；其他消息lrc=null。位置/状态必须有同曲身份；无身份OEM进度不能续15秒租约，也不能用当前曲目给晚进度贴身份。请求发起序号和事件序号各自区分，原请求失效后不得因新到达序号较大而复活。

## 主线共用生命周期增量（已编译，未接生产）

仅在holder已attach、当前源与有效Track已建立后start。切源、曲目或metadata入口代际变化、明确seek、detach/销毁时stop；新生命周期重新start。即使歌名/ID相同，原生入口代际变化也使旧Session失效；不单凭sameSong复用。Session已保存建立时的入口代际，在解析前后及呈现前再次核对，阻止Binder已换曲但UI队列尚未处理的旧提交。

这些 hook 已在 `HozonMultiWindow-app-enhance/patches/native-lyrics-first/integration/` 实现并重新编译；最后报告为35类、192方法、1236调用，四宿主十四方法汇编通过。原两Java修订的报告不覆盖此次新组合。入口元数据来自HzMediaInfo不可变复制，额外两方法替换已落盘；Session保存ingress，提交和呈现复核。明确seek后目前等待新metadata，尚需源头可靠seek完成/采样才能恢复；不把主机新Track当作播放实例证明。

原先“主线将实现”和“QQ无参构造”是交付前约定，本节更新为真实状态；只有本地候选，productionIntegrated=false。QQ两个原有失效调用已语义合并，没有整文件覆盖共用引擎。

## 身份与权限边界

hostTrack的source/id只用于确认宿主当前显示，不能替代上游身份。上游songId与host ID映射须给出处；有多个用户/会话时不得挑第一个active会话。桌面真实调用身份没有获得QQ许可时，候选须回退并报告未授权；不复制原厂OpenID/凭据、不冒充包名、不申请额外权限。状态/进度的可信度缺口与歌词请求权限分别记录。

QQ线把候选构造/生命周期方式、可用接口及未决项写入自己的RESULT；主线通过共享文件读取集成，不重复开发QQ协议。
