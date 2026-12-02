using Pkg
Pkg.add("Luxor")
using Luxor

function draw_cart_icon(filename, size)
    Drawing(size, size, filename)
    origin()

    sethue("#4CAF50")
    box(Point(0,0), size, size, size*0.2, :fill)

    sethue("white")
    top_w, bot_w, h = size*0.5, size*0.35, size*0.25
    poly([
        Point(-top_w/2, -h/2), Point(top_w/2, -h/2),
        Point(bot_w/2, h/2), Point(-bot_w/2, h/2)
    ], :fill, close=true)

    circle(Point(-bot_w/4, h/2 + size*0.08), size*0.05, :fill)
    circle(Point(bot_w/4, h/2 + size*0.08), size*0.05, :fill)

    setline(size*0.04)
    line(Point(-top_w/2 - size*0.08, -h/2 - size*0.05), Point(-top_w/2, -h/2), :stroke)

    finish()
end

draw_cart_icon("icon-192.png", 192)
draw_cart_icon("icon-512.png", 512)
println("✅ Icons created: icon-192.png and icon-512.png")