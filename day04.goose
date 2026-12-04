import os;

fn solve(line: u8[:]) -> i64 {
    var length = 1;
    var solution: u8[>..] = [];
    loop {
        solution.clear();
        solution.resize(length, '?');
        var result = true;
        for c, index in line {
            if c == '?' {continue;}
            if solution[index % solution.len] == c { continue; }
            if solution[index % solution.len] == '?' {
                solution[index % solution.len] = c;
                continue;
            }
            else { result = false; }
        }
        if result { break; }
        length++;
    }
    return solution.len;
}

fn main() {
    let args = args();
    guard args.len >= 2 else {
        abort(str("\nYou have to provide an input file: \"", args[0], " [filename]\"\n"));
    }
    let filename = args[1];
    let buf: u8[>..] = [];
    guard read_file(filename, buf) else {
        abort(str("unable to open file: ", filename));
    }

    let lines = buf.split('\n');
    
    var part1 = 0;
    for l in lines {
        if l.len > 0 {
            part1 += solve(l);
        }
    }
    print(part1);

    let part2: u8[>..] = [];
    for l in lines {
        part2.append(l);
    }
    print(solve(part2));
}
