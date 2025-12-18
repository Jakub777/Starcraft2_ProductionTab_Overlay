cmake_minimum_required(VERSION 3.16)

project(Sc2ProdOverlay VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick)
find_package(Qt6 REQUIRED COMPONENTS Core)

qt_standard_project_setup(REQUIRES 6.8)

qt_add_executable(appSc2ProdOverlay
    main.cpp
)

qt_add_qml_module(appSc2ProdOverlay
    URI Sc2ProdOverlay
    QML_FILES
        Main.qml
        SOURCES inputhandler.h inputhandler.cpp
        QML_FILES BuildingCombo.qml
)

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(appSc2ProdOverlay PROPERTIES
#    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.appSc2ProdOverlay
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appSc2ProdOverlay
    PRIVATE Qt6::Quick
)
target_link_libraries(appSc2ProdOverlay PRIVATE Qt6::Core)

include(GNUInstallDirs)
install(TARGETS appSc2ProdOverlay
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
