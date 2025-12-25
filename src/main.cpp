#include <iostream>
#include "calculator.h"

int main() {
    Calculator myCalc;
    std::cout << "Calculator App Started..." << std::endl;
    std::cout << "5 + 7 = " << myCalc.Add(5.0, 7.0) << std::endl;
    std::cout << "10 - 3 = " << myCalc.Sub(10.0, 3.0) << std::endl;
    return 0;
}
