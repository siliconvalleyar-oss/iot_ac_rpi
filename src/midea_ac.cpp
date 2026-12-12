#include "midea_ac.hpp"
#include <iostream>
#include <cstdlib>
#include <string>

MideaAc::MideaAc() {
    initializeCodeMap();
}

MideaAc::~MideaAc() {}

void MideaAc::initializeCodeMap() {
    codeMap_ = {
        {"17_auto_low", "0x1FE008F7"},
        {"17_auto_med", "0x5FA000FF"},
        {"17_auto_high", "0x3FC000FF"},
        {"17_cool_low", "0x9F6000FF"},
        {"17_cool_med", "0x5FA000FF"},
        {"17_cool_high", "0x3FC000FF"},
        {"17_heat_low", "0x9F600CF3"},
        {"17_heat_med", "0x5FA00CF3"},
        {"17_heat_high", "0x3FC00CF3"},
        {"17_dry_low", "0x1FE004FB"},
        {"17_fan_only_low", "0x9F60E41B"},
        {"17_fan_only_med", "0x5FA0E41B"},
        {"17_fan_only_high", "0x3FC0E41B"},
        {"21_auto_low", "0x1FE06897"},
        {"21_auto_med", "0x5FA0609F"},
        {"21_auto_high", "0x3FC0609F"},
        {"21_cool_low", "0x9F60609F"},
        {"21_cool_med", "0x5FA0609F"},
        {"21_cool_high", "0x3FC0609F"},
        {"21_heat_low", "0x9F606C93"},
        {"21_heat_med", "0x5FA05CA3"},
        {"21_heat_high", "0x3FC05CA3"},
        {"21_dry_low", "0x1FE024DB"},
        {"25_auto_low", "0x1FE0C837"},
        {"25_auto_med", "0x5FA0C03F"},
        {"25_auto_high", "0x3FC0C03F"},
        {"25_cool_low", "0x5FA000FF"},
        {"25_cool_med", "0x5FA0609F"},
        {"25_cool_high", "0x3FC0609F"},
        {"25_heat_auto", "0x5FA0CC33"},
        {"25_heat_low", "0x5FA00CF3"},
        {"25_heat_med", "0x5FA0CC33"},
        {"25_heat_high", "0x3FC0CC33"},
        {"25_dry_low", "0x1FE0C43B"},
        {"25_dry_med", "0x5FA0C43B"},
        {"25_dry_high", "0x3FC0C43B"},
        {"30_auto_low", "0x1FE0B847"},
        {"30_auto_med", "0x5FA0BC43"},
        {"30_auto_high", "0x3FC0BC43"},
        {"30_cool_low", "0x9F60B04F"},
        {"30_cool_med", "0x5FA0BC4F"},
        {"30_cool_high", "0x3FC0BC4F"},
        {"30_heat_low", "0x9F60BC43"},
        {"30_heat_med", "0x5FA0BC43"},
        {"30_heat_high", "0x3FC0BC43"},
        {"30_dry_low", "0x1FE0B44B"},
        {"30_dry_med", "0x5FA0BC4B"},
        {"30_dry_high", "0x3FC0BC4B"},
    };
}

std::string MideaAc::generateCode(int temperature, const std::string& mode, const std::string& fan) {
    if (temperature < 17 || temperature > 30) {
        std::cerr << "Temperature must be between 17 and 30" << std::endl;
        return "";
    }

    std::string key = std::to_string(temperature) + "_" + mode + "_" + fan;
    auto it = codeMap_.find(key);
    if (it != codeMap_.end()) {
        return it->second;
    }

    std::cerr << "Code not found for: " << key << std::endl;
    return "";
}

std::string MideaAc::getCode(int temperature, const std::string& mode, const std::string& fan) {
    return generateCode(temperature, mode, fan);
}

int main(int argc, char* argv[]) {
    if (argc != 4) {
        std::cerr << "Usage: " << argv[0] << " <temperature> <mode> <fan>" << std::endl;
        std::cerr << "Temperature: 17-30" << std::endl;
        std::cerr << "Mode: auto|cool|heat|dry|fan_only|off" << std::endl;
        std::cerr << "Fan: auto|low|medium|high" << std::endl;
        return 1;
    }

    int temperature = std::stoi(argv[1]);
    std::string mode = argv[2];
    std::string fan = argv[3];

    MideaAc ac;
    std::string code = ac.generateCode(temperature, mode, fan);

    if (code.empty()) {
        return 1;
    }

    std::cout << "Generated code: " << code << std::endl;

    std::string command = "irsend SEND_ONCE mideaAC " + code;
    int result = system(command.c_str());

    if (result != 0) {
        std::cerr << "Failed to send IR command" << std::endl;
        return 1;
    }

    std::cout << "IR command sent successfully" << std::endl;
    return 0;
}