# zone keys: S shelf, D drawer, B basket, H hooks, T table, X box
R=[]
def room(title,mystery,theme,zones,items,story):
    R.append((title,mystery,theme,zones,items,story))
# items: (icon,label,zone,clue)
room("Hallway","The Sudden Move","amber","SHB",[
("menu_book","Old novel","S","A bookmark stops on the last page."),
("umbrella","Umbrella","H","Still wet. Someone just came in."),
("vpn_key","Spare keys","B","Two sets. One is missing."),
("local_florist","Dry plant","S","Not watered for weeks."),
("backpack","Backpack","H","Packed, never unpacked."),
("mail","Unopened mail","B","All addressed to the same name.")],
"Mia came home in the rain, dropped everything and left again in a hurry. The mail piled up long before she did.")
room("Living Room","The Sudden Move","teal","STB",[
("coffee","Cold coffee","T","Left an hour ago, untouched."),
("menu_book","Travel guide","S","Pages folded at a coastal town."),
("sports_esports","Game pad","B","Two pads. Someone played here often."),
("photo_camera","Camera","S","Memory card removed."),
("local_pizza","Pizza box","T","Two slices gone. Two people."),
("music_note","Vinyl record","B","One record out of its sleeve.")],
"Mia was not alone on her last night. A trip to the coast was planned, and a second person left with her.")
room("Kitchen","The Sudden Move","mint","TDB",[
("restaurant","Fork","D","Set for two, never used."),
("kitchen","Milk","B","Expired last week."),
("cake","Cake box","T","A birthday cake, uncut."),
("local_cafe","Two mugs","T","Both still warm."),
("receipt_long","Receipt","D","Booked a train for 6:40."),
("local_pizza","Leftovers","B","Saved for tomorrow, never eaten.")],
"The cake was meant for a birthday celebration. The train booked for 6:40 explains the hurry.")
room("Bedroom","The Sudden Move","plum","HSD",[
("checkroom","Winter coat","H","Taken out, ready for cold."),
("luggage","Open suitcase","S","Half packed, tickets inside."),
("watch","Wristwatch","D","Stopped at 6:15."),
("menu_book","Diary","D","Last entry: I have to go."),
("bed","Pillow","S","Still dented."),
("checkroom","Scarf","H","A man's scarf, not hers.")],
"Mia packed in a rush and left her diary behind. The man's scarf shows who she travelled with.")
room("Bathroom","The Sudden Move","teal","SBD",[
("soap","Soap","S","Barely used."),
("brush","Toothbrush","D","Two brushes in the cup."),
("spa","Face cream","S","Travel size, new."),
("water_drop","Perfume","D","A strong scent of cedar."),
("dry","Towels","B","Two, both used today."),
("medication","Medicine","B","A prescription for a long trip.")],
"Everything points to two people packing for a long trip. The prescription was for a journey far away.")
room("Study","The Sudden Move","amber","SDT",[
("laptop","Laptop","T","Open on a flight booking."),
("book","Atlas","S","Marked with a red pin."),
("edit_note","Notebook","D","Lists of names and dates."),
("print","Passport copy","D","Two passports."),
("lightbulb","Desk lamp","T","Still on."),
("folder","Folder","S","Marked: Not yet.")],
"The flight was booked on this desk. Two passports and a red pin on the map show where they went.")
room("Garage","The Sudden Move","mint","SBX",[
("pedal_bike","Bike","X","Tyres fresh, ready to ride."),
("build","Toolbox","S","One wrench missing."),
("sports_soccer","Ball","B","Flat."),
("handyman","Hammer","S","Left on the workbench."),
("luggage","Old trunk","X","Opened, nearly empty."),
("directions_car","Car keys","B","Left behind. They did not drive.")],
"The car stayed in the garage. They left by train, as the receipt said.")
room("Nursery","The Sudden Move","plum","STB",[
("toys","Teddy bear","B","Hugged and worn."),
("child_friendly","Little shoes","B","Small size, new."),
("menu_book","Picture book","S","A bedtime story."),
("bedroom_baby","Cot sheet","S","Folded in a hurry."),
("bubble_chart","Mobile","T","Stars. Spinning."),
("redeem","Gift","T","Wrapped, never opened.")],
"There was a child in the story. The gift and the little shoes show whom the whole trip was for.")
room("Attic","The Sudden Move","teal","XSB",[
("inventory_2","Old photos","X","Two children, laughing."),
("music_note","Violin","S","A string newly replaced."),
("map","Map","S","A route traced in pencil."),
("luggage","Steamer trunk","X","Initials: M.A."),
("mail","Letters","B","Tied with a ribbon."),
("watch","Pocket watch","B","Engraved: Come home.")],
"The attic held the family secrets. The letters invited Mia home, and the old photos explain why she went.")
room("Garden Shed","The Sudden Move","mint","SBH",[
("local_florist","Seeds","B","Planted for the spring."),
("water_drop","Watering can","H","Left full and ready."),
("content_cut","Garden shears","S","Sharp, new."),
("yard","Gloves","H","Muddy, one pair."),
("pets","Pet bowl","B","A cat lived here."),
("lock","Padlock","S","Opened with the spare key.")],
"The shed answers the last question. The spare key opened the padlock, and a cat waits for Mia to return. Mystery solved: she left to bring her family home.")
# Mystery 2
room("Party Hall","The Surprise","amber","TBS",[
("cake","Cake","T","Three candles, a name on top."),
("celebration","Streamers","B","Colours of one favourite team."),
("redeem","Gift box","T","Heavy, shaped like a book."),
("music_note","Playlist","S","Songs from 1999."),
("local_florist","Flowers","S","From an old friend."),
("local_drink","Juice","B","No glasses yet.")],
"Someone was planning a surprise. The playlist from 1999 hints at a long friendship.")
room("Reception","The Surprise","teal","SDB",[
("badge","Name tags","D","Names handwritten."),
("event","Guest list","D","Twelve names, one crossed out."),
("mail","Invitations","B","Sent to old classmates."),
("camera_alt","Camera","S","Set to a timer."),
("coffee","Coffee urn","S","Fresh."),
("menu_book","Guest book","B","Blank, waiting.")],
"The guest list is full of old classmates. One name is crossed out, and a mystery begins.")
room("Bakery","The Surprise","mint","TDX",[
("bakery_dining","Bread","X","Fresh, still warm."),
("cake","Order slip","D","Pick up at 5."),
("kitchen","Flour","X","Spilled on the counter."),
("receipt_long","Receipt","D","Paid in cash."),
("local_cafe","Tea cups","T","A set of six."),
("cookie","Cookies","T","Shaped like stars.")],
"The baker took the cake order. Star shaped cookies are the hint: the birthday person loves astronomy.")
room("Classroom","The Surprise","plum","SDT",[
("menu_book","Yearbook","S","Page 12 is circled."),
("edit","Chalk","T","Fresh message on the board."),
("backpack","Old bag","D","A name sewn inside."),
("school","Trophy","S","Science fair, first place."),
("photo","Class photo","D","One face circled."),
("calculate","Calculator","T","Birthday date typed in.")],
"The circled face in the class photo is the guest of honour. A science fair winner who loves stars.")
room("Observatory","The Surprise","teal","SXT",[
("public","Globe","S","Pin in a small village."),
("search","Telescope","X","Aimed at a bright star."),
("star","Star chart","T","A path drawn between two stars."),
("menu_book","Logbook","T","Entries every night."),
("lightbulb","Red lamp","S","Soft red light."),
("redeem","Gift tag","X","To: Leo, from all of us.")],
"The honoree is Leo, an amateur astronomer. His friends hid the gift in his observatory.")
room("Library","The Surprise","amber","SDB",[
("menu_book","Poetry book","S","A note slips out."),
("history_edu","Fountain pen","D","Ink still wet."),
("receipt_long","Library card","D","Overdue by twenty years."),
("map","Old map","B","Marked with an X."),
("local_florist","Pressed flower","B","Between the last pages."),
("bookmarks","Bookmark","S","Handwritten: for Leo.")],
"Somebody kept a book for Leo for twenty years. The pressed flower shows who: a childhood friend.")
room("Cafe","The Surprise","mint","TBD",[
("local_cafe","Espresso cup","T","Half finished."),
("cake","Cake slice","T","Strawberry, Leo's favourite."),
("edit_note","Menu board","D","Special: Surprise Table."),
("mail","Note","B","Meet at 7, don't be late."),
("music_note","Radio","B","Plays the same song."),
("receipt_long","Bill","D","Paid for twelve.")],
"The cafe was the secret meeting point. Twelve guests, and the bill was settled beforehand.")
room("Music Room","The Surprise","plum","SXT",[
("piano","Piano","X","Sheet: Happy Birthday, slower."),
("music_note","Violin","S","Tuned today."),
("headphones","Headphones","T","Left on a loop."),
("library_music","Song sheets","S","One written by Leo."),
("mic","Microphone","T","Cable cut short."),
("queue_music","Metronome","X","Set to a gentle waltz.")],
"The friends rehearsed a song written by Leo in school. The metronome kept the waltz that the group would play.")
room("Rooftop","The Surprise","teal","STB",[
("light","String lights","S","Strung around a chair."),
("chair","Chair","T","Reserved, with a note."),
("local_drink","Lemonade","B","Chilled."),
("cake","Cake knife","T","Polished."),
("star","Paper star","S","Hung by a thread."),
("celebration","Banner","B","Folded, name hidden.")],
"The rooftop was set for the big moment. The reserved chair was waiting for Leo.")
room("Front Door","The Surprise","mint","HSB",[
("vpn_key","Spare key","B","Left under the mat."),
("checkroom","Coat","H","A new coat, tag on."),
("redeem","Last gift","S","Tag: open at midnight."),
("camera_alt","Instant camera","S","Ready for the photo."),
("mail","Card","B","Signed by everyone."),
("umbrella","Umbrella","H","Forgotten by a guest.")],
"Leo walked in and found everyone waiting. The mystery of the surprise is solved: a whole class came together for their friend.")
assert len(R)==20
zn={'S':('shelf','Shelf','shelves'),'D':('drawer','Drawer','inventory_2'),'B':('basket','Basket','shopping_basket'),'H':('hooks','Hooks','checkroom'),'T':('table','Table','table_restaurant'),'X':('box','Box','inventory')}
def q(s): return "'"+s.replace("\\","\\\\").replace("'","\\'").replace("$","\\$")+"'"
out=["// GENERATED room data. Original content.\nimport 'models.dart';\n\nconst List<Room> kRooms = [\n"]
for i,(t,m,th,zs,its,st) in enumerate(R):
    out.append(f"  Room(id: {i+1}, title: {q(t)}, mystery: {q(m)}, theme: {q(th)},\n    zones: [")
    out.append(", ".join(f"Zone({q(zn[z][1])}, Icons.{zn[z][2]}, {q(z)})" for z in zs))
    out.append("],\n    items: [\n")
    for ic,lb,z,cl in its:
        out.append(f"      Item(Icons.{ic}, {q(lb)}, {q(z)}, {q(cl)}),\n")
    out.append(f"    ],\n    story: {q(st)}),\n")
out.append("];\n")
open('rooms.dart','w').write("".join(out))
