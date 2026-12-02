#-------------------------------------------------
#
# Project created by QtCreator 2018-05-28T16:12:10
#
#-------------------------------------------------

QT       += core gui

greaterThan(QT_MAJOR_VERSION, 4): QT += widgets

TARGET = MouseScrollWheelReverser
TEMPLATE = app
RC_FILE = app.rc

CONFIG(release, debug|release) {
    #This is a release build
    SUBFOLDER = "release"
    DEPLOY_MODE = --release
} else {
    #This is a debug build
    SUBFOLDER = "debug"
    DEPLOY_MODE = --debug
}

# Executable goes here; intermediate build files stay in debug/ or release/
DESTDIR     = $$OUT_PWD/bin/$$SUBFOLDER
OBJECTS_DIR = $$OUT_PWD/$$SUBFOLDER/obj
MOC_DIR     = $$OUT_PWD/$$SUBFOLDER/moc
RCC_DIR     = $$OUT_PWD/$$SUBFOLDER/rcc
UI_DIR      = $$OUT_PWD/$$SUBFOLDER/ui

EXE_PATH    = $$shell_quote($$shell_path($$DESTDIR/$${TARGET}.exe))
WINDEPLOYQT = $$shell_quote($$shell_path($$[QT_INSTALL_BINS]/windeployqt.exe))

QMAKE_POST_LINK += mt -nologo -manifest $$shell_quote($$shell_path($$PWD/manifest.xml)) -outputresource:$$EXE_PATH $$escape_expand(\n\t)
QMAKE_POST_LINK += $$WINDEPLOYQT $$DEPLOY_MODE --no-translations $$EXE_PATH $$escape_expand(\n\t)

# The following define makes your compiler emit warnings if you use
# any feature of Qt which has been marked as deprecated (the exact warnings
# depend on your compiler). Please consult the documentation of the
# deprecated API in order to know how to port your code away from it.
DEFINES += QT_DEPRECATED_WARNINGS

# You can also make your code fail to compile if you use deprecated APIs.
# In order to do so, uncomment the following line.
# You can also select to disable deprecated APIs only up to a certain version of Qt.
#DEFINES += QT_DISABLE_DEPRECATED_BEFORE=0x060000    # disables all the APIs deprecated before Qt 6.0.0


SOURCES += \
        main.cpp \
        MainWindow.cpp \
    Settings.cpp

HEADERS += \
        MainWindow.h \
    Settings.h

FORMS += \
        MainWindow.ui

DISTFILES += \
    app.rc \
    manifest.xml

RESOURCES += \
    app.qrc

# windows libraries are hard to find
# they are in C:\Windows\SysWOW64
# and you can get their contents by
# dumpbin.exe /exports C:\Windows\SysWOW64\*.dll
LIBS += -lsetupapi -ladvapi32
