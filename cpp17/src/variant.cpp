#include <filesystem>
#include <iomanip>
#include <iostream>
#include <string>
#include <string_view>
#include <variant>

namespace
{

using BuiltInType = std::variant<bool, char, int, double>;
using PointerType = std::variant<char*, int*, double*>;
using ClassType = std::variant<std::string, std::filesystem::path>;

void TestBuiltInType(std::string_view typeName, const BuiltInType& variant)
{
    std::cout << "BuiltInType " << std::left << std::setw(6) << typeName << ":"
              << " bool: " << std::boolalpha << std::setw(5) << std::holds_alternative<bool>(variant)
              << " char: " << std::setw(5) << std::holds_alternative<char>(variant) << " int: " << std::setw(5)
              << std::holds_alternative<int>(variant) << " double: " << std::setw(5)
              << std::holds_alternative<double>(variant) << std::endl;
}

void TestPointerType(std::string_view typeName, const PointerType& variant)
{
    std::cout << "PointerType " << std::left << std::setw(6) << typeName << ":"
              << " char*: " << std::setw(5) << std::holds_alternative<char*>(variant) << " int*: " << std::setw(5)
              << std::holds_alternative<int*>(variant) << " double*: " << std::setw(5)
              << std::holds_alternative<double*>(variant) << std::endl;
}

void TestClassType(std::string_view typeName, const ClassType& variant)
{
    std::cout << "ClassType " << std::left << std::setw(6) << typeName << ":"
              << " string: " << std::setw(5) << std::holds_alternative<std::string>(variant)
              << " path: " << std::setw(5) << std::holds_alternative<std::filesystem::path>(variant) << std::endl;
}

void TestGetValue(const BuiltInType& variant)
{
    // std::get: 타입이 맞으면 값을 반환, 틀리면 std::bad_variant_access 예외 발생
    try
    {
        std::cout << "std::get<int>: " << std::get<int>(variant) << std::endl;
    }
    catch (const std::bad_variant_access& e)
    {
        std::cout << "std::get<int> failed: " << e.what() << std::endl;
    }

    // std::get_if: 타입이 맞으면 포인터 반환, 틀리면 nullptr (예외 없음)
    if (const int* value = std::get_if<int>(&variant))
    {
        std::cout << "std::get_if<int>: " << *value << std::endl;
    }
    else
    {
        std::cout << "std::get_if<int>: nullptr" << std::endl;
    }

    // std::visit: 실제로 어떤 타입이 들어있는지 몰라도 방문자(visitor)로 값을 꺼낼 수 있음
    std::visit([](const auto& value) { std::cout << "std::visit: " << value << std::endl; }, variant);
}

} // namespace

int main()
{
    // 기본 타입
    {
        BuiltInType builtInBool{ false };
        BuiltInType builtInChar{ 'A' };
        BuiltInType builtInInt{ 100 };
        BuiltInType builtInDouble{ 3.14 };

        TestBuiltInType("bool", builtInBool);
        TestBuiltInType("char", builtInChar);
        TestBuiltInType("int", builtInInt);
        TestBuiltInType("double", builtInDouble);
    }
    std::cout << '\n';

    // 포인터
    {
        char charValue = 'A';
        int intValue = 100;
        double doubleValue = 3.14;

        PointerType pointerChar{ &charValue };
        PointerType pointerInt{ &intValue };
        PointerType pointerDouble{ &doubleValue };

        TestPointerType("char*", pointerChar);
        TestPointerType("int*", pointerInt);
        TestPointerType("double*", pointerDouble);
    }
    std::cout << '\n';

    // 클래스
    {
        ClassType classString{ std::string{ "hello" } };
        ClassType classPath{ std::filesystem::path{ "/tmp" } };

        TestClassType("string", classString);
        TestClassType("path", classPath);
    }
    std::cout << '\n';

    {
        BuiltInType builtInInt{ 100 };
        BuiltInType builtInDouble{ 3.14 };

        TestGetValue(builtInInt);
        TestGetValue(builtInDouble);
    }
}
