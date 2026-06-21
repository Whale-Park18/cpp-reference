
#include <iostream>
#include <string>
#include <utility>

// lvalue: 이름이 있고 주소를 취할 수 있는 값 (예: obj1, obj2 같은 변수 자체)
// rvalue: lvalue가 아닌 값. xvalue(예: std::move(obj))와 prvalue로 나뉜다
// prvalue: 이름 없는 순수 임시값 (예: Object{"x"}, 함수가 반환하는 임시 객체) - rvalue 참조(&&)에 바인딩되고 복사 생략(copy elision) 대상이 되기도 한다

class Object
{
public:

    Object(std::string data) : label_(make_label()), data_(data)
    {
        std::cout << label_ << " Object(std::string)" << std::endl;
    }

    Object(const Object& other) : label_(make_label())
    {
        std::cout << label_ << " Object(const Object&)" << std::endl;

        data_ = other.data_;
    }

    Object(Object&& other) : label_(make_label())
    {
        std::cout << label_ << " Object(Object&&)" << std::endl;

        data_ = std::move(other.data_);
    }

    ~Object()
    {
        std::cout << label_ << " ~Object()" << std::endl;
    }

    Object& operator=(const Object& other)
    {
        std::cout << label_ << " operator=(const Object& other)" << std::endl;

        data_ = other.data_;

        return *this;
    }

    Object& operator=(Object&& other)
    {
        std::cout << label_ << " operator=(Object&& other)" << std::endl;

        data_ = std::move(other.data_);

        return *this;
    }

    std::string data() & // lvalue(obj.data())에 대응
    {
        // std::cout << "data() &";
        return data_;
    }

    std::string data() && // rvalue(temp.data(), std::move(obj).data())에 대응
    {
        // std::cout << "data() &&";
        return std::move(data_);
    }

private:

    static std::string make_label()
    {
        return "Object#" + std::to_string(++instance_count_);
    }

    static int instance_count_;

    std::string label_;
    std::string data_{ "defaultdata" };
};

int Object::instance_count_ = 0;

Object make_object()
{
    return Object{ "data-4" }; // 복사 생략(copy elision)으로 이동 생성자 호출 없이 바로 obj5 자리에 생성됨
}

int main()
{
    Object obj1{ "data-1" };        // 생성자
    Object obj2{ obj1 };            // 복사 생성자 (obj1 복사)
    Object obj3{ std::move(obj2) }; // 이동 생성자 (obj2 -> obj3, std::move(obj2)는 xvalue)

    std::cout << "obj2 after move: [" << obj2.data() << "]" << std::endl;
    std::cout << "obj3: [" << obj3.data() << "]" << std::endl;

    Object obj4{ "data-2" }; // 생성자
    obj4 = obj1;             // 복사 대입 연산자
    std::cout << "obj4 after copy assign: [" << obj4.data() << "]" << std::endl;

    obj4 = std::move(obj3); // 이동 대입 연산자 (obj3 -> obj4)
    std::cout << "obj4 after move assign: [" << obj4.data() << "]" << std::endl;
    std::cout << "obj3 after move assign: [" << obj3.data() << "]" << std::endl;

    std::string temp_data = Object{ "data-3" }.data(); // Object{"data-3"}는 prvalue -> data()&& 호출
    std::cout << "rvalue data(): [" << temp_data << "]" << std::endl;

    Object obj5{ make_object() }; // make_object()의 반환값은 prvalue -> 이동 생성자 호출 없이 obj5 자리에 직접 생성됨
    std::cout << "obj5 from make_object(): [" << obj5.data() << "]" << std::endl;
}
