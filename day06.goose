import os;
import dictionary;
import math;

fn main() {
    let args = args();
    guard args.len >= 2 else {
        abort(str("\nYou have to provide an input file: \"", args[0], " [filename]\"\n"));
    }
    let filename =args[1];
    let buf: u8[>..] = [];
    guard read_file(filename, buf) else {
        abort(str("unable to open file: ", filename));
    }

    let lines = buf.split('\n');

    let lights = dictionary<i64, i64[..4]> {};
    for l in lines {
        if l.len == 0 {continue;}
        let id0, rest, _ = l.split_once('-');
        let parent = id0.parse_int();
        let new_lights: i64[>..] = [];
        for r in rest.split(',') {
            new_lights.push(r.parse_int());
        }
        for a in new_lights {
            update(lights, parent, [a]) {
                if !it.contains(a) { it.push(a); }
            }
            update(lights, a, [parent]) {
                if !it.contains(parent) {it.push(parent);}
            }
        }
    }
    let corners: i64[..5][>..] = [];
    lights.each() { k, v => if v.len == 2 {
        corners.push([k]).append(v);
    }};
    
    // pick a corner to start. and a current light. 
    let used: i64[>..] = [];
    let start = corners[0];
    var current = start[1];
    used.push(start[0]);
    used.push(current);

    //first line of grid
    var next = -1;
    loop {
        var cont = false;
        next = -1;
        lights.each() {k, v => {
            if v.contains(current) && !used.contains(k){
                if v.len == 3{ next = k; cont = true; }
                if v.len == 2{ next = k; }
            }
        }}
        current = next;
        if current != -1 {
            used.push(current);
        }
        if !cont {break;}
    }
    let size = used.len;

    for _ in size{
        for i in size {
            current = used[used.len - size];
            lights.each() {k, v => {
                if v.contains(current) && !used.contains(k) {
                    used.push(k);
                }
            }}
        }
    }
    print(used[used.len / 2]);

    // =============== PART 2
    // rotation 90 deg + translation dx, dy
    // dx = correctx - x; dy = correcty - y;
    // rotation 90 cw: x = y; y = -x;
    
    let correct = [[47, 30], [29, 59], [56, 35]];
    let i1 = used.find_index() { it == 1 };
    let i2 = used.find_index() { it == 2 };
    let i3 = used.find_index() { it == 3 };

    let i2026 = used.find_index() { it == 2026 };

    let x1 = i1 / size; let y1 = i1 % size;
    let x2 = i2 / size; let y2 = i2 % size;
    let x3 = i3 / size; let y3 = i3 % size;
    let x2026 = i2026 / size; let y2026 = i2026 % size;
    let xy = [[x1, y1],[x2, y2],[x3, y3], [x2026, y2026]];
    for _ in 4 {
        for i in 4 {
            let temp = xy[i][0];
            xy[i][0] = xy[i][1];
            xy[i][1] = -temp;
        }
        let dx = correct[0][0] - xy[0][0]; let dy = correct[0][1] - xy[0][1];
        if
            xy[0][0] + dx == correct[0][0] &&
            xy[0][1] + dy == correct[0][1] &&
            xy[1][0] + dx == correct[1][0] &&
            xy[1][1] + dy == correct[1][1] &&
            xy[2][0] + dx == correct[2][0] &&
            xy[2][1] + dy == correct[2][1]
        {
            print( xy[3][0] + dx, ",", xy[3][1] + dy);
            break;
        }
    }
}
