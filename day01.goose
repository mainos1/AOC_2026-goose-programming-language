import os;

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

    let ids: i64[1000] = [0; 1000];
    for l in buf.split("\n") {
        if l.len == 0 { continue; }
        let id, ok = parse_int(l, 10);
        guard ok else { abort(str("invalid number in file: ", filename, "\n")); }
        ids[id]++;
    }

    let max: i64[3] = [-1; 3];
    for i in 3 {
        var maximum = 0;
        var id_max = 0;
        for j in ids.len {
            if contains(max, j) { continue; }
            let count = ids[j];
            if count > maximum {
                maximum = count;
                id_max = j;
            }
        }
        max[i] = id_max;
    }
    let part1 = fold(max, 1) {a , b => a * b};
    print(part1);
    
    let min: i64[3] = [-1; 3];
    for i in 3 {
        var minimum = 10000;
        var id_min = 0;
        for j in ids.len {
            if contains(min, j) || ids[j] == 0 { continue; }
            let count = ids[j];
            if count < minimum {
                minimum = count;
                id_min = j;
            }
        }
        min[i] = id_min;
    }
    let part2 = fold(min, 1) {a , b => a * b};
    print(part2);
}
