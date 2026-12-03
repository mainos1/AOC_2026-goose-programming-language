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
    
    let lines = buf.split('\n');
    let size = lines[0].len;

    var part1 = 0;
    for x1 in size {
        for y1 in size {
            if lines[x1][y1] == '#' {
                for i in 1..size {
                    let x2 = x1 + i;
                    let y2 = y1 + i;
                    if x2 >= size || y2 >= size { break; }
                    if
                        lines[x2][y2] == '#' &&
                        lines[x1][y2] == '#' &&
                        lines[x2][y1] == '#'
                    {
                        part1++;
                    }
                }
            }
        }
    }
    print(part1);

    
    var part2 = 0;
    for x1 in size {
        for y1 in size {
            if lines[x1][y1] != '#' { continue; }
            for x2 in x1 + 1..size {
                for y2 in y1..size {
                    if lines[x2][y2] != '#' { continue; }
                    let dx = x2 - x1;
                    let dy = y2 - y1;
                    let y3 = y2 + dx;
                    let x3 = x2 - dy;
                    let y4 = y1 + dx;
                    let x4 = x1 - dy;
                    if
                        x3 >= 0 && x3 < size &&
                        x4 >= 0 && x4 < size &&
                        y3 >= 0 && y3 < size && 
                        y4 >= 0 && y4 < size && 
                        lines[x3][y3] == '#' &&
                        lines[x4][y4] == '#'
                    {
                        part2++;
                    }
                }
            }
        }
    }
    print(part2);
}
