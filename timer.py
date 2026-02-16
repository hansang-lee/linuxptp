#!/usr/bin/env python3

import time
import sys

def run_optimized_clock():
    write = sys.stdout.write
    flush = sys.stdout.flush
    get_ns = time.time_ns
    
    last_print_ns = 0
    interval_ns = 1_000 

    try:
        while True:
            curr_ns = get_ns()
            
            if curr_ns - last_print_ns >= interval_ns:
                secs = curr_ns // 1_000_000_000
                nsec = curr_ns % 1_000_000_000
                
                write(f"\r{time.strftime('%Y-%m-%d %H:%M:%S', time.localtime(secs))}.{nsec:09d}")
                flush()
                
                last_print_ns = curr_ns
            
            time.sleep(0.000001) 
            
    except KeyboardInterrupt:
        print("\nExit.")

run_optimized_clock()