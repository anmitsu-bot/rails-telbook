fnames = ["佐藤", "鈴木", "高橋", "田中"]
gnames = ["太郎", "二郎", "花子"]
0.upto(29) do |idx|
    Friend.create(
        name: "#{fnames[idx % 4 ]} #{gnames[ idx % 3 ]}",
    )
end