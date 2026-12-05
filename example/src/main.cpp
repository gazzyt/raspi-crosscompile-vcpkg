#include <fmt/core.h>
#include <cstdio>
#include <iostream>

int main() {
    fmt::print("Hello from WSL2!\n");
    fmt::print("Enter a number: ");
    std::fflush(stdout);
    double number;
    if (!(std::cin >> number)) {
        fmt::print(stderr, "Invalid number.\n");
        return 1;
    }

    fmt::print("You entered: {:.6g} 2.5 times your number: {:.6g}\n", number, number * 2.5);
    return 0;
}
