cmake_minimum_required(VERSION 3.25)
project(xdg-close-reopen-test VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_AUTOMOC ON)

find_package(Qt6 REQUIRED COMPONENTS Core Gui Quick QuickControls2)

qt_add_executable(xdg-close-reopen-test
    main.cpp
)

qt_add_qml_module(xdg-close-reopen-test
    URI XdgCloseReopenTest
    VERSION 1.0
    QML_FILES
        Main.qml
)

target_link_libraries(xdg-close-reopen-test PRIVATE
    Qt6::Core
    Qt6::Gui
    Qt6::Quick
    Qt6::QuickControls2
)
