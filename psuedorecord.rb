increment = 0
kill = false
puts "Press enter to start"
gets
puts "Starting. Press enter to stop"
recording = Thread.new do
    until kill
        system("fish", "-c", "spectacle -n -m -b -o #{increment}.png")
        puts "Frame #{increment} captured"
        increment += 1
        sleep(0.1)
    end
end
gets
kill = true
recording.join
puts "Recording ended"
puts "Generating video..."
#system("fish", "-c", "magick *.png -append recording.png")
system("fish", "-c", "magick *.png -delay 10 -loop 0 animated.gif")
puts "Recording compiled, exiting"
