#include "midea_ac.hpp"
#include <iostream>
#include <cstdlib>
#include <string>
#include <map>

MideaAc::MideaAc() {
    initializeCodeMap();
}

MideaAc::~MideaAc() {}

void MideaAc::initializeCodeMap() {
    codeMap_ = {
        // TEMPERATURE 17°C
        {"17_auto_low", "0x1FE008F7"}, {"17_auto_med", "0x5FA000FF"}, {"17_auto_high", "0x3FC000FF"},
        {"17_cool_auto", "0xBF4000FF"}, {"17_cool_low", "0x9F6000FF"}, {"17_cool_med", "0x5FA000FF"}, {"17_cool_high", "0x3FC000FF"},
        {"17_heat_auto", "0xBF400CF3"}, {"17_heat_low", "0x9F600CF3"}, {"17_heat_med", "0x5FA00CF3"}, {"17_heat_high", "0x3FC00CF3"},
        {"17_dry_auto", "0x1FE004FB"}, {"17_dry_low", "0x1FE004FB"}, {"17_dry_high", "0x1FE0C43B"},
        {"17_fan_only_low", "0x9F60E41B"}, {"17_fan_only_med", "0x5FA0E41B"}, {"17_fan_only_high", "0x3FC0E41B"},
        {"17_off", "off"},

        // TEMPERATURE 18°C
        {"18_auto_low", "0x1FE010EF"}, {"18_auto_med", "0x5FA010EF"}, {"18_auto_high", "0x3FC010EF"},
        {"18_cool_auto", "0xBF4010EF"}, {"18_cool_low", "0x9F6010EF"}, {"18_cool_med", "0x5FA010EF"}, {"18_cool_high", "0x3FC010EF"},
        {"18_heat_auto", "0xBF401CE3"}, {"18_heat_low", "0x9F601CE3"}, {"18_heat_med", "0x5FA01CE3"}, {"18_heat_high", "0x3FC01CE3"},
        {"18_dry_auto", "0x1FE014EB"}, {"18_dry_low", "0x1FE014EB"}, {"18_dry_high", "0x1FE014EB"},
        {"18_fan_only_low", "0x9F60E41B"}, {"18_fan_only_med", "0x5FA0E41B"}, {"18_fan_only_high", "0x3FC0E41B"},
        {"18_off", "off"},

        // TEMPERATURE 19°C
        {"19_auto_low", "0x1FE034CB"}, {"19_auto_med", "0x5FA030CF"}, {"19_auto_high", "0x3FC030CF"},
        {"19_cool_auto", "0xBF4030CF"}, {"19_cool_low", "0x9F6030CF"}, {"19_cool_med", "0x5FA030CF"}, {"19_cool_high", "0x3FC030CF"},
        {"19_heat_auto", "0xBF403CC3"}, {"19_heat_low", "0x9F603CC3"}, {"19_heat_med", "0x5FA03CC3"}, {"19_heat_high", "0x3FC03CC3"},
        {"19_dry_auto", "0x1FE034CB"}, {"19_dry_low", "0x1FE034CB"}, {"19_dry_high", "0x1FE034CB"},
        {"19_fan_only_low", "0x9F60E41B"}, {"19_fan_only_med", "0x5FA0E41B"}, {"19_fan_only_high", "0x3FC0E41B"},
        {"19_off", "off"},

        // TEMPERATURE 20°C
        {"20_auto_low", "0x1FE024DB"}, {"20_auto_med", "0x5FA020DF"}, {"20_auto_high", "0x3FC020DF"},
        {"20_cool_auto", "0xBF4020DF"}, {"20_cool_low", "0x9F6020DF"}, {"20_cool_med", "0x5FA020DF"}, {"20_cool_high", "0x3FC020DF"},
        {"20_heat_auto", "0xBF402CD3"}, {"20_heat_low", "0x9F602CD3"}, {"20_heat_med", "0x5FA02CD3"}, {"20_heat_high", "0x3FC02CD3"},
        {"20_dry_auto", "0x1FE024DB"}, {"20_dry_low", "0x1FE024DB"}, {"20_dry_high", "0x1FE024DB"},
        {"20_fan_only_low", "0x9F60E41B"}, {"20_fan_only_med", "0x5FA0E41B"}, {"20_fan_only_high", "0x3FC0E41B"},
        {"20_off", "off"},

        // TEMPERATURE 21°C
        {"21_auto_low", "0x1FE06897"}, {"21_auto_med", "0x5FA0609F"}, {"21_auto_high", "0x3FC0609F"},
        {"21_cool_auto", "0xBF40609F"}, {"21_cool_low", "0x9F60609F"}, {"21_cool_med", "0x5FA0609F"}, {"21_cool_high", "0x3FC0609F"},
        {"21_heat_auto", "0xBF405CA3"}, {"21_heat_low", "0x9F606C93"}, {"21_heat_med", "0x5FA05CA3"}, {"21_heat_high", "0x3FC05CA3"},
        {"21_dry_auto", "0x1FE024DB"}, {"21_dry_low", "0x1FE0649B"}, {"21_dry_high", "0x1FE0649B"},
        {"21_fan_only_low", "0x9F60E41B"}, {"21_fan_only_med", "0x5FA0E41B"}, {"21_fan_only_high", "0x3FC0E41B"},
        {"21_off", "off"},

        // TEMPERATURE 22°C
        {"22_auto_low", "0x1FE0748B"}, {"22_auto_med", "0x5FA0708F"}, {"22_auto_high", "0x3FC0708F"},
        {"22_cool_auto", "0xBF40708F"}, {"22_cool_low", "0x9F60708F"}, {"22_cool_med", "0x5FA0708F"}, {"22_cool_high", "0x3FC0708F"},
        {"22_heat_auto", "0xBF407C83"}, {"22_heat_low", "0x9F607C83"}, {"22_heat_med", "0x5FA07C83"}, {"22_heat_high", "0x3FC07C83"},
        {"22_dry_auto", "0x1FE0748B"}, {"22_dry_low", "0x1FE0748B"}, {"22_dry_high", "0x1FE0748B"},
        {"22_fan_only_low", "0x9F60E41B"}, {"22_fan_only_med", "0x5FA0E41B"}, {"22_fan_only_high", "0x3FC0E41B"},
        {"22_off", "off"},

        // TEMPERATURE 23°C
        {"23_auto_low", "0x1FE054AB"}, {"23_auto_med", "0x5FA050AF"}, {"23_auto_high", "0x3FC050AF"},
        {"23_cool_auto", "0xBF4050AF"}, {"23_cool_low", "0x9F6050AF"}, {"23_cool_med", "0x5FA050AF"}, {"23_cool_high", "0x3FC050AF"},
        {"23_heat_auto", "0xBF405CA3"}, {"23_heat_low", "0x9F605CA3"}, {"23_heat_med", "0x5FA05CA3"}, {"23_heat_high", "0x3FC05CA3"},
        {"23_dry_auto", "0x1FE054AB"}, {"23_dry_low", "0x1FE054AB"}, {"23_dry_high", "0x1FE054AB"},
        {"23_fan_only_low", "0x9F60E41B"}, {"23_fan_only_med", "0x5FA0E41B"}, {"23_fan_only_high", "0x3FC0E41B"},
        {"23_off", "off"},

        // TEMPERATURE 24°C
        {"24_auto_low", "0x1FE044BB"}, {"24_auto_med", "0x5FA040BF"}, {"24_auto_high", "0x3FC040BF"},
        {"24_cool_auto", "0xBF4040BF"}, {"24_cool_low", "0x9F6040BF"}, {"24_cool_med", "0x5FA040BF"}, {"24_cool_high", "0x3FC040BF"},
        {"24_heat_auto", "0xBF404CB3"}, {"24_heat_low", "0x9F604CB3"}, {"24_heat_med", "0x5FA04CB3"}, {"24_heat_high", "0x3FC04CB3"},
        {"24_dry_auto", "0x1FE044BB"}, {"24_dry_low", "0x1FE044BB"}, {"24_dry_high", "0x1FE044BB"},
        {"24_fan_only_low", "0x9F60E41B"}, {"24_fan_only_med", "0x5FA0E41B"}, {"24_fan_only_high", "0x3FC0E41B"},
        {"24_off", "off"},

        // TEMPERATURE 25°C
        {"25_auto_low", "0x1FE0C837"}, {"25_auto_med", "0x5FA0C03F"}, {"25_auto_high", "0x3FC0C03F"},
        {"25_cool_auto", "0xBF40C03F"}, {"25_cool_low", "0x5FA000FF"}, {"25_cool_med", "0x5FA0609F"}, {"25_cool_high", "0x3FC0609F"},
        {"25_heat_auto", "0x5FA0CC33"}, {"25_heat_low", "0x5FA00CF3"}, {"25_heat_med", "0x5FA0CC33"}, {"25_heat_high", "0x3FC0CC33"},
        {"25_dry_auto", "0x1FE0C43B"}, {"25_dry_low", "0x1FE0C43B"}, {"25_dry_high", "0x3FC0C43B"},
        {"25_fan_only_low", "0x9F60E41B"}, {"25_fan_only_med", "0x5FA0E41B"}, {"25_fan_only_high", "0x3FC0E41B"},
        {"25_off", "off"},

        // TEMPERATURE 26°C
        {"26_auto_low", "0x1FE0D42B"}, {"26_auto_med", "0x5FA0D02F"}, {"26_auto_high", "0x3FC0D02F"},
        {"26_cool_auto", "0xBF40D02F"}, {"26_cool_low", "0x9F60D02F"}, {"26_cool_med", "0x5FA0D02F"}, {"26_cool_high", "0x3FC0D02F"},
        {"26_heat_auto", "0xBF40DC23"}, {"26_heat_low", "0x9F60DC23"}, {"26_heat_med", "0x5FA0DC23"}, {"26_heat_high", "0x3FC0DC23"},
        {"26_dry_auto", "0x1FE0D42B"}, {"26_dry_low", "0x1FE0D42B"}, {"26_dry_high", "0x1FE0D42B"},
        {"26_fan_only_low", "0x9F60E41B"}, {"26_fan_only_med", "0x5FA0E41B"}, {"26_fan_only_high", "0x3FC0E41B"},
        {"26_off", "off"},

        // TEMPERATURE 27°C
        {"27_auto_low", "0x1FE0946B"}, {"27_auto_med", "0x5FA0906F"}, {"27_auto_high", "0x3FC0906F"},
        {"27_cool_auto", "0xBF40906F"}, {"27_cool_low", "0x9F60906F"}, {"27_cool_med", "0x5FA0906F"}, {"27_cool_high", "0x3FC0906F"},
        {"27_heat_auto", "0xBF409C63"}, {"27_heat_low", "0x9F609C63"}, {"27_heat_med", "0x5FA09C63"}, {"27_heat_high", "0x3FC09C63"},
        {"27_dry_auto", "0x1FE0946B"}, {"27_dry_low", "0x1FE0946B"}, {"27_dry_high", "0x1FE0946B"},
        {"27_fan_only_low", "0x9F60E41B"}, {"27_fan_only_med", "0x5FA0E41B"}, {"27_fan_only_high", "0x3FC0E41B"},
        {"27_off", "off"},

        // TEMPERATURE 28°C
        {"28_auto_low", "0x1FE0847B"}, {"28_auto_med", "0x5FA0807F"}, {"28_auto_high", "0x3FC0807F"},
        {"28_cool_auto", "0xBF40807F"}, {"28_cool_low", "0x9F60807F"}, {"28_cool_med", "0x5FA0807F"}, {"28_cool_high", "0x3FC0807F"},
        {"28_heat_auto", "0xBF408C73"}, {"28_heat_low", "0x9F608C73"}, {"28_heat_med", "0x5FA08C73"}, {"28_heat_high", "0x3FC08C73"},
        {"28_dry_auto", "0x1FE0847B"}, {"28_dry_low", "0x1FE0847B"}, {"28_dry_high", "0x1FE0847B"},
        {"28_fan_only_low", "0x9F60E41B"}, {"28_fan_only_med", "0x5FA0E41B"}, {"28_fan_only_high", "0x3FC0E41B"},
        {"28_off", "off"},

        // TEMPERATURE 29°C
        {"29_auto_low", "0x1FE0A45B"}, {"29_auto_med", "0x5FA0A05F"}, {"29_auto_high", "0x3FC0A05F"},
        {"29_cool_auto", "0xBF40A05F"}, {"29_cool_low", "0x9F60A05F"}, {"29_cool_med", "0x5FA0A05F"}, {"29_cool_high", "0x3FC0A05F"},
        {"29_heat_auto", "0xBF40AC53"}, {"29_heat_low", "0x9F60AC53"}, {"29_heat_med", "0x5FA0AC53"}, {"29_heat_high", "0x3FC0AC53"},
        {"29_dry_auto", "0x1FE0A45B"}, {"29_dry_low", "0x1FE0A45B"}, {"29_dry_high", "0x1FE0A45B"},
        {"29_fan_only_low", "0x9F60E41B"}, {"29_fan_only_med", "0x5FA0E41B"}, {"29_fan_only_high", "0x3FC0E41B"},
        {"29_off", "off"},

        // TEMPERATURE 30°C
        {"30_auto_low", "0x1FE0B847"}, {"30_auto_med", "0x5FA0BC43"}, {"30_auto_high", "0x3FC0BC43"},
        {"30_cool_auto", "0xBF40BC43"}, {"30_cool_low", "0x9F60B04F"}, {"30_cool_med", "0x5FA0BC4F"}, {"30_cool_high", "0x3FC0BC4F"},
        {"30_heat_auto", "0xBF40BC43"}, {"30_heat_low", "0x9F60BC43"}, {"30_heat_med", "0x5FA0BC43"}, {"30_heat_high", "0x3FC0BC43"},
        {"30_dry_auto", "0x1FE0B44B"}, {"30_dry_low", "0x1FE0B44B"}, {"30_dry_high", "0x3FC0BC4B"},
        {"30_fan_only_low", "0x9F60E41B"}, {"30_fan_only_med", "0x5FA0E41B"}, {"30_fan_only_high", "0x3FC0E41B"},
        {"30_off", "off"},
    };
}

std::string MideaAc::generateCode(int temperature, const std::string& mode, const std::string& fan) {
    if (mode == "off") {
        return "off";
    }
    std::string key = std::to_string(temperature) + "_" + mode + "_" + fan;
    auto it = codeMap_.find(key);
    if (it != codeMap_.end()) {
        return it->second;
    }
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
        std::cerr << "Code not found for: " << temperature << "_" << mode << "_" << fan << std::endl;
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