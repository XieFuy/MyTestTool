QT       += core gui

greaterThan(QT_MAJOR_VERSION, 4): QT += widgets

CONFIG += c++11

# The following define makes your compiler emit warnings if you use
# any Qt feature that has been marked deprecated (the exact warnings
# depend on your compiler). Please consult the documentation of the
# deprecated API in order to know how to port your code away from it.
DEFINES += QT_DEPRECATED_WARNINGS

# You can also make your code fail to compile if it uses deprecated APIs.
# In order to do so, uncomment the following line.
# You can also select to disable deprecated APIs only up to a certain version of Qt.
#DEFINES += QT_DISABLE_DEPRECATED_BEFORE=0x060000    # disables all the APIs deprecated before Qt 6.0.0

SOURCES += \
    ImagesAndContainerOperatorWidget.cpp \
    MultiButtonDelegate.cpp \
    SshConnector.cpp \
    main.cpp \
    MainWidget.cpp

HEADERS += \
    ImagesAndContainerOperatorWidget.h \
    MainWidget.h \
    MultiButtonDelegate.h \
    SshConnector.h

INCLUDEPATH += $$PWD/ElaWidgetTools
INCLUDEPATH += $$PWD/libssh2/include

# Default rules for deployment.
qnx: target.path = /tmp/$${TARGET}/bin
else: unix:!android: target.path = /opt/$${TARGET}/bin
!isEmpty(target.path): INSTALLS += target

win32: LIBS += -L$$PWD/libs/ -llibElaWidgetTools.dll

INCLUDEPATH += $$PWD/libs
DEPENDPATH += $$PWD/libs

win32:!win32-g++: PRE_TARGETDEPS += $$PWD/libs/liblibElaWidgetTools.dll.a

RESOURCES += \
    resource.qrc

win32: LIBS += -L$$PWD/libs/ -llibssh2.dll

INCLUDEPATH += $$PWD/libs
DEPENDPATH += $$PWD/libs

win32:!win32-g++: PRE_TARGETDEPS += $$PWD/libs/liblibssh2.dll.a
LIBS += -lws2_32
