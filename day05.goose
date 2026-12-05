import os;

enum Command {
    Push { number: u8[:] },
    Mul { number: u8[:] },
    Div { number: u8[:] },
    Replace { a: u8, b: u8 },
    Oct,
    Bcsp,
}

recursive fn repeat(mon: i64, commands: Command[:], i: i64, results: i64[>..]&)  {
    if i != 0 {
        for command in commands {
            let new = execute(mon, command);
            if !results.contains(new) { results.push(new); }
            repeat(new, commands, i - 1, results);
        }
    }
}


fn execute(mon: i64, command: Command) -> i64 {
    let monitor = str(mon);
    let new: u8[>..] = [];
    match command {
        Push c => {
            if monitor != "0"{
                new.append(monitor);
            }
            new.append(c.number);
        }, 
        Mul c => {
            if monitor != "0" {
                let value = (monitor.parse_int()) * (c.number.parse_int());
                new.append(str(value));
            } else {
                new.push('0');
            }
        },
        Div c => {
            if monitor != "0" {
                let value = (monitor.parse_int()) / (c.number.parse_int());
                new.append(str(value));
            } else {
                new.push('0');
            }
        },
        Replace c => {
            for ch in monitor {
                if ch == c.a { new.push(c.b); } else { new.push(ch); }
            }
        },
        Oct => {
            if monitor != "0" {
                format_int(new, mon, 8, 0, 0);
            }
        },
        Bcsp => {
            if monitor.len > 1 {
                new.append(monitor[..^1]);
            } else {
                new.push('0');
            }
        },
    }
    new.parse_int()
}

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

    var button_start = 0;
    var state = ']';
    let buttons: u8[][>..] = [];
    for c, index in buf {
        if c == '[' {
            button_start = index;
            state = '[';
        }
        if c == ']' && state == '[' {
            buttons.push(buf[button_start + 1..index]);
            state = ']';
        }
    }

    let commands: Command[>..] = [];
    for button in buttons {
        let i = button.find("->");
        if i >=0 {
            let a = button[0];
            let b = button[3];
            commands.push(Command.Replace{ a: a, b: b });
            continue;
        }
        if button == "bksp" {
            commands.push(Command.Bcsp);
            continue;
        }
        if button == "oct" {
            commands.push(Command.Oct);

        }
        if (!button.any() { it.parse_digit(10) < 0 }) {
            commands.push(Command.Push{ number: button });
            continue;
        }
        if button[0] == '*' {
            commands.push(Command.Mul{ number: button[1..] });
            continue;
        }
        if button[0] == '/' {
            commands.push(Command.Div{ number: button[1..] });
            continue;
        }
    }

    let part1: i64[>..] = [];
    repeat(0, commands, 3, part1);
    print(part1.sum());

    let part2: i64[>..] = [0];
    var starting = part2.len;
    var ending = -1;
    while starting != ending {
        starting = part2.len;
        for index in part2.len {
            let number = part2[index];
            for c in commands{
                let res = execute(number, c);
                if (str(res).len > 4) { continue; }
                if !part2.contains(res) { part2.push(res); }
            }
        }
        ending = part2.len;
    }
    print(part2.sum());
}
