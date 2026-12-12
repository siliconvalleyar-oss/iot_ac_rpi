#ifndef MI_IDEA_AC_HPP
#define MI_IDEA_AC_HPP

#include <string>
#include <map>

class MideaAc {
public:
    MideaAc();
    ~MideaAc();

    std::string generateCode(int temperature, const std::string& mode, const std::string& fan);
    std::string getCode(int temperature, const std::string& mode, const std::string& fan);

    // Supported modes: auto, cool, heat, dry, fan_only, off
    // Supported fans: auto, low, medium, high

private:
    std::map<std::string, std::string> codeMap_;
    void initializeCodeMap();
};

#endif // MI_IDEA_AC_HPP