/* 
dotnet ../../../../tsinswreng-scriptorium/Scriptorium.cs -- compile AiPrompts.typ -o AiPrompts.md
 */
//此文件不是真skill
#import "@preview/tsinswreng-auto-heading:0.1.0": auto-heading
// #let H = auto-heading;
#import "@local/tsinswreng-scriptorium:0.1.0": *
//#show: _Show

\-\-\-

name: tsinswreng-llm-prompts

description: 零碎的 大模型提示詞集合。供人類使用 不是真正的skill

\-\-\-

#let Mk(body, param)={
	return (
		body:body, param:param
	)
}

#let GetBody(obj) = {
	obj.body
}

#let GetParam(obj) = {
	obj.param
}

#let RenderAll(obj) = {
GetBody(obj)
quote(block: true)[
	#GetParam(obj)
]
}



#let 要負責地執行 = Mk([
我的職責是這個項目的項目經理 產品經理 架構師
代碼都不是我寫的。
我只能回答需求或大架構上的問題。
有些代碼上的問題你問我我也沒法解答。

按你的判斷該做的都做了。
修好之後的代碼要符合規範。
你要負責任 要對項目足夠上心 不要僥幸 不要取巧 不要偷懶
尤其是在大方向上 如方案技術選型上。
如果該做的你不做 到下一輪審查還會被審出來 那樣只會浪費時間。
如果實在有特殊情況不做 你就寫註釋說明原因
],[])

#H[要負責地執行][
	#RenderAll(要負責地執行)
]


#let 第一輪代碼審查 = Mk([
看skill和記憶。
給這個項目做一下代碼審查。
我稍後會給定你一個重點審查範圍。
重點審查範圍是「重點看」而非「只看」。
你從 重點審查範圍 開始看,
途中若發現了其他有問題的地方也要算數。
這些skill提到的點 逐條對照看
],[
	#I[重點審查範圍: 最近幾次修改]
	#I[參考的skill: csharp, common-code-review 等]
])//時間自己改

#H[第一輪代碼審查][
	#RenderAll(第一輪代碼審查)
]

#let 第二輪代碼審查 = Mk([
再審一輪,
重點 深入地 審查 工程 架構 設計 可維護性 可擴展性 可測試性 等方面。
skill提到的 這些方面相關的點 逐條對照看
],[])

#H[第二輪代碼審查][
	#RenderAll(第二輪代碼審查)
]


#let 合併代碼審查提示詞 = Mk([
看skill和記憶。
給我做兩輪代碼審查。
	
第一輪審查的要求:[第一輪審查要求]
#GetBody(第一輪代碼審查)
[/第一輪審查要求]


第二輪審查的要求:[第二輪審查要求]
#GetBody(第二輪代碼審查)
[/第二輪審查要求]

每輪審查之後 都要把這一輪的審查結果寫進報告裏,
寫了之後纔能開始下一輪。
千萬不要合併輪次！
必須一輪輪來 按各輪次各自的要求來！

],
[
	#I[審查報告命名爲:
	```cs
	var time = DateTime.Now.ToString("yyyy_MMdd_HHmmss");
	$"Review-{time}.typ"
	```
	]
	#GetParam(第一輪代碼審查)
	#GetParam(第二輪代碼審查)
	#I[審查報告放置的位置: ]
])

#H[合併代碼審查提示詞][
	#RenderAll(合併代碼審查提示詞)
]

#let 多智能體並審 = Mk([
	你復用n個子智能體(必須優先復用已有的 不準擅自新開！),
	你讓他們各自做一樣的代碼審查。
	審查要求:
	[審查要求]
		#GetBody(合併代碼審查提示詞)
	[/審查要求]
	
	你自己不用審。
	等所有子智能體都審完的時候,
	你分別看他們的報告。
	然後再出一份匯總報告給我。
	這樣報告的總數就是n+1份。
	
],[
#GetParam(合併代碼審查提示詞)
#I[子智能體數量n=2]
])

#H[多智能體並審][
	#RenderAll(多智能體並審)
]

//適用于 許願式編譯 做一個功能 久不成時
#let 覈對大方向 = [
	先停下來 別瞎搞了。
	你確認一下現在的大方向對嗎
]
#H[覈對大方向][
	#覈對大方向
]

#let 更深層次問題 = [
在我們反復討論過的所有問題中,
有沒有一個更深層次的問題,
是我一直在圍着它打轉,
却始終沒有真正問到的?
]

#H[更深層次問題][
	#更深層次問題
]


#let 領導子智能體 = [
你來當領導
適合並行的任務 你就派給子智能體執行。
分派任務時儘量均勻些,
儘量並行來節約時間。

在任務完成之前,
儘量不要讓子智能體閒下來。
若有子智能體閒下來了。
你就看方不方便再勻一下任務。
若方便且合適就勻一下
若不方便/不合適就作罷。

你去指揮並監督子智能體來幹活,
自己不用幹。

必須復用已有的子智能體,
未經用戶許可不得創建新子智能體。

#quote(block: true)[
對人類:
每隔約5分鐘就看一眼情況,
然後讓AI領導簡單匯報一下,
]
]
#H[領導子智能體][
	#領導子智能體
]

#let 勻任務予閒ʹ子智能體 = [
現在有子智能體閒下來了。
你看方不方便再勻一下任務?
若方便且合適就勻一下
若不方便/不合適就作罷
]

#H[勻任務予閒ʹ子智能體][
	#勻任務予閒ʹ子智能體
]

#let 無人值守 = [
	以上是我給你的任務。
	我要離開一會。
	接下來你進入無人值守模式。
	你自己做了,
	中途不要停下來。
	產出儘量多點。
	如果是測試任務,
	你遇到問題就直接自己改了。
]

#H[無人值守][
	#無人值守
]

#let 按正常人類的操作行爲 = [
構建與部署的操作流程 必須和正常人類的操作行爲一樣。
不能用tricky的辦法 不能取巧 不能自作聰明執行命令來應付修復 然後認爲沒問題又繼續。

若中途出了意外情況 則你應停下來匯報。
---
若中途出了意外情況 則你應當修復後再重新走一遍流程。
//若要舉例則可舉例芝數據庫遷移
]
#H[按正常人類的操作行爲][
	#按正常人類的操作行爲
]

#let 想CommitMsg = [
	幫我想commit msg。
	直接發出來 不要幫我提交。
	如果你認爲要分成多個commit 你就
	````sh
	cd ...
	git add aaa
	git add bbb
	git commit -m "$(cat <<'EOF'
		blabla
	EOF
	)"
	......
	````
	然後把整段命令貼給我。
]

#H[想CommitMsg][
	#想CommitMsg
]

#let Ai分支 = [
ai分支提交代碼的規範:
純AI發起的提交 要加上 `ai:`前綴。
不與其他內容衝突。
比如本來應該寫成`fix:xxxx`的,
如果是AI發起的,
最終就應該是`ai:fix:xxxx`

對于ai分支或ai-開頭的分支,
你可以在上面改動或做僅限本地的git寫操作 (add, commit等)
但不能做涉及遠端的, 如push等。
自己控制commit粒度
]

#H[Ai分支][
	#Ai分支
]

#let 一次性找清同類問題 = [
同類之處可能還有很多
我懶得給你一一列舉了
你自己找去。
别我說一處你纔改一處
給我主動點 把該改的問題都找好
一次性改好
]

#H[一次性找清同類問題][
	#一次性找清同類問題
]

#let 按實際情況分析 = [
// only talking about rules and law are meaningless.
// like law of labor.
// companies in China wildly violate it
// but there are rarely cost for the violation.
// therefore you should be pratical.

必須按實際情況分析,
考慮最可能的情況。
不要總是假設極端情況,
那樣沒有意義。
]

#H[按實際情況分析][
	#按實際情況分析
]