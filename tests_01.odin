package test

import "core:fmt"
print :: fmt.println

main :: proc() {
    print(number_of_lines_01(widths = {10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10}, s = "abcdefghijklmnopqrstuvwxyz"))
    print(number_of_lines_01(widths = {4,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10}, s = "bbbcccdddaaa"))

    free_all(context.temp_allocator)

    // OUTPUT:
    // [3, 60]
    // [2,  4]
}

// Leetcode 806. Number of Lines To Write String

// simple, 'first way I thought of' solution
// Average Time in Debug Build:      30217 ns
// Average Time in Optimized Build:   1051 ns
number_of_lines_00 :: proc(widths: []int, s: string) -> []int {
    local_array := make([dynamic]int, context.temp_allocator)
    local_map   := make(map[rune]int, context.temp_allocator)

    local_map['a'] = 0;  local_map['b'] = 1;  local_map['c'] = 2;  local_map['d'] = 3;  local_map['e'] = 4;  local_map['f'] = 5;
    local_map['g'] = 6;  local_map['h'] = 7;  local_map['i'] = 8;  local_map['j'] = 9;  local_map['k'] = 10; local_map['l'] = 11;
    local_map['m'] = 12; local_map['n'] = 13; local_map['o'] = 14; local_map['p'] = 15; local_map['q'] = 16; local_map['r'] = 17;
    local_map['s'] = 18; local_map['t'] = 19; local_map['u'] = 20; local_map['v'] = 21; local_map['w'] = 22; local_map['x'] = 23;
    local_map['y'] = 24; local_map['z'] = 25;

    total := 0
    num_lines := 1
    
    for val in s {
        if total + widths[local_map[val]] <= 100 {
            total += widths[local_map[val]]
        } else {
            total = 0
            total += widths[local_map[val]]
            num_lines += 1
        }
        
    }
    
    append(&local_array, num_lines, total)

    return local_array[:]
}


// better, more efficient solution
// Average Time in Debug Build:      3837 ns
// Average Time in Optimized Build:   154 ns
number_of_lines_01 :: proc(widths: []int, s: string) -> []int {
    local_array := make([dynamic]int, context.temp_allocator)

    total := 0
    num_lines := 1

    for val in s {
        width := widths[val - 'a'] // this is a good way to do this
        if total + width <= 100 {
            total += width
        } else {
            total = width
            num_lines += 1
        }
    }

    append(&local_array, num_lines, total)
    return local_array[:]
}
