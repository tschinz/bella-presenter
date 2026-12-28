// Test deck: every option of the package, checked with assertions. Run it with `just test`.
#import "@preview/bella-presenter:0.1.0": media, media-url

#set page(width: 16cm, height: 9cm, margin: 1cm)
#set text(size: 12pt)

#let gif = path("../../examples/clips/llamigos-ice.gif")
#let video = path("../../examples/clips/llamigos-train.mp4")
#let still = path("../../examples/clips/llamigos-train.jpg")

= Files
#grid(
  columns: 3,
  gutter: 5mm,
  media(gif, width: 4cm, height: 5cm),
  media(video, width: 4cm, height: 5cm, poster: still, muted: true),
  media(video, width: 4cm, height: 5cm, poster: still, fit: "cover", autoplay: false),
)
#pagebreak()

= Bytes, no poster, custom poster
#grid(
  columns: 3,
  gutter: 5mm,
  media(read(gif, encoding: none), name: "bytes.gif", width: 4cm, height: 5cm),
  media(video, width: 4cm, height: 5cm, loop: false),
  media(video, width: 4cm, height: 5cm, poster: align(center + horizon)[Press Space]),
)
#pagebreak()

= Web
#media-url("https://raw.githubusercontent.com/tschinz/bella-presenter/main/examples/clips/llamigos-berry.gif", width: 4cm, height: 5cm)

#context {
  let items = query(<bella-media>).map(it => it.value)
  if sys.inputs.at("media", default: "embed") == "still" {
    assert.eq(items.len(), 0)
  } else {
    assert.eq(items.map(m => m.page), (1, 1, 1, 2, 2, 2, 3))
    assert.eq(items.map(m => m.name), (
      "llamigos-ice.gif",
      "llamigos-train.mp4",
      "llamigos-train.mp4",
      "bytes.gif",
      "llamigos-train.mp4",
      "llamigos-train.mp4",
      none,
    ))
    assert.eq(items.map(m => m.mime).dedup(), ("image/gif", "video/mp4"))
    assert(items.all(m => calc.abs(m.w - 4cm.pt()) < 0.01 and calc.abs(m.h - 5cm.pt()) < 0.01))
    assert.eq(items.at(1).muted, true)
    assert.eq((items.at(2).fit, items.at(2).autoplay), ("cover", false))
    assert.eq(items.at(4).loop, false)
  }
}
