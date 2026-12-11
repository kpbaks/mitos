app [main!] { pf: platform "./platform/main.roc" }

import pf.Stdout

main! = || {
    Stdout.line!("Hello, world!")
    x = 1 + 2
    x
}

greet = |name| {
    greeting = Str.concat(name, "!")
    greeting
}

when_demo = |n| {
    match n {
        0 => "zero"
        _ => "many"
    }
}

if_demo = |n|
    if n == 1
        "one"
    else if n == 2
        "two"
    else
        "many"

list_demo = [
    1,
    2,
    3,
]

record_demo = {
    x: 1,
    y: 2,
}

for_demo = |nums| {
    var $sum = 0
    for n in nums {
        $sum = $sum + n
    }
    $sum
}

expect 1 + 1 == 2

Animal := [Dog(Str), Cat(Str)].{
    is_eq = |a, b| a == b
}
