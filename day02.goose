import os;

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
    
    let waypoints = "roygbv";
    
    var part1_steps: i64 = 0;
    for c in buf {
        if c == '\n' { break; }
        part1_steps += 1;
        while waypoints[part1_steps % waypoints.len] != c {
            part1_steps += 1;
        }
    }
    print(part1_steps);

    var part2_steps: i64 = 0;
    var current_index = 0;
    var current_point = waypoints[current_index];
    for i in waypoints.len {
        let waypoint_index = (waypoints.len - i) % waypoints.len;
        let waypoint = waypoints[waypoint_index];
        var count_w = count(buf) { it == waypoint };
        if count_w == 0 { continue; }
        if current_point != waypoint { count_w -= 1; }
        while current_point != waypoint {
            part2_steps += 1;
            current_index = (current_index + 1) % waypoints.len;
            current_point = waypoints[current_index];
        }
        if count_w > 0 { part2_steps += 6 * count_w; }
    }
    print(part2_steps);
}
