cmake_minimum_required(VERSION 3.16)
project(PerceptronQtSwift)

set(CMAKE_CXX_STANDARD 17)

find_package(Qt6 REQUIRED COMPONENTS Widgets)

qt_standard_project_setup()

qt_add_executable(PerceptronQtSwift WIN32
    main.cpp
    mainwindow.h
    mainwindow.cpp
    mainwindow.ui
    perceptron_bridge.h
)

# Ruta absoluta a la lib Swift
set(PERCEPTRON_LIB
    ${CMAKE_SOURCE_DIR}/../swift/Perceptron.lib
)

target_link_libraries(PerceptronQtSwift
    PRIVATE
        Qt6::Widgets
        ${PERCEPTRON_LIB}
)
