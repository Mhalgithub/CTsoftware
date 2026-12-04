cmake_minimum_required(VERSION 3.16)
option(LINK_INSIGHT "Link Qt Insight Tracker library" ON)
option(BUILD_QDS_COMPONENTS "Build design studio components" ON)

project(CTsoftware VERSION 0.1 LANGUAGES CXX C)

set(CMAKE_AUTOMOC ON)
set(CMAKE_INCLUDE_CURRENT_DIR ON)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick Widgets SerialPort #[[Charts]] Graphs)
set(app_icon_resource_windows "${CMAKE_CURRENT_SOURCE_DIR}/icon.rc")
qt_standard_project_setup(REQUIRES 6.8)
qt_add_executable(${CMAKE_PROJECT_NAME}
    CTsoftware.qrc
    main.cpp
    simplehdlc.c
    simplehdlc_crc32.c
    Datalink.cpp
    ${app_icon_resource_windows}
    #[[
    Datalink.h]]
)

qt_add_qml_module(Datalink
URI Datalink
SOURCES
Datalink.cpp
Datalink.h)
target_link_libraries(Datalink
    PRIVATE
    Qt6::Quick
    Qt6::Widgets
    Qt6::SerialPort
    # Qt6::Charts
    Qt6::Graphs
)
qt_add_qml_module(${CMAKE_PROJECT_NAME}
    URI "CTsoftware"
    QML_FILES
        Main.qml
        MScreen.ui.qml
        MDial.qml
    SOURCES
        # Datalink.cpp
        # Datalink.h
        simplehdlc.h
        simplehdlc.c
        simplehdlc_crc32.c
        simplehdlc_crc32.h
    RESOURCES
        images/Figure_1.png
        images/knob.svg
        images/knob_shade.svg
        RESOURCES icon.rc
        RESOURCES images/metacpan.ico

)
qt_add_resources(${CMAKE_PROJECT_NAME} "configuration"
    PREFIX "/"
    FILES
        qtquickcontrols2.conf
        images/metacpan.ico
        images/Figure_1.png
        images/CTsoftware.ico
)

# ============================================
# CRITICAL FOR STATIC BUILD: Import plugins
# ============================================
# qt_import_plugins(${CMAKE_PROJECT_NAME}
#     INCLUDE_BY_TYPE imageformats
#     INCLUDE qtdeclarative_qtquick2_plugin
#     INCLUDE qtdeclarative_qtquick_templates_plugin
#     INCLUDE qtcharts_qmlqtcharts_plugin
# )

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(${CMAKE_PROJECT_NAME} PROPERTIES
#    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.appCTsoftware
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(${CMAKE_PROJECT_NAME}
    PRIVATE
    Qt6::Quick
    Qt6::Widgets
    Qt6::SerialPort
    # Qt6::Charts
    Qt6::Graphs
)
include(GNUInstallDirs)
install(TARGETS ${CMAKE_PROJECT_NAME}
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)

# qt_generate_deploy_qml_app_script(
#     TARGET ${CMAKE_PROJECT_NAME}
#     OUTPUT_SCRIPT deploy_script
# )
# install(SCRIPT ${deploy_script})
