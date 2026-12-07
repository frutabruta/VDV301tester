#-------------------------------------------------
#
# Project created by QtCreator 2017-10-03T20:55:15
# blabla
#-------------------------------------------------
#requires(qtHaveModule(httpserver))
QT       += core gui
QT += network sql
QTPLUGIN += QSQLMYSQL
QT += xml
QT += serialport
QT += multimedia
QT += httpserver
QT += positioning
#CONFIG   += console

DEFINES+= QZEROCONF_STATIC
include(VDV301publisher/QtZeroConf/qtzeroconf.pri)


#include <QtXml>

greaterThan(QT_MAJOR_VERSION, 4): QT += widgets

#greaterThan(QT_MAJOR_VERSION, 5): QT += core5compat


TARGET = VDV301tester
TEMPLATE = app

# The following define makes your compiler emit warnings if you use
# any feature of Qt which has been marked as deprecated (the exact warnings
# depend on your compiler). Please consult the documentation of the
# deprecated API in order to know how to port your code away from it.
DEFINES += QT_DEPRECATED_WARNINGS

# You can also make your code fail to compile if you use deprecated APIs.
# In order to do so, uncomment the following line.
# You can also select to disable deprecated APIs only up to a certain version of Qt.
#DEFINES += QT_DISABLE_DEPRECATED_BEFORE=0x060000    # disables all the APIs deprecated before Qt 6.0.0
QT += network


QT_MULTIMEDIA_PREFERRED_PLUGINS=
# QT       += core

#LIBS += -lqhttpserver
ANDROID_PACKAGE_SOURCE_DIR = $$PWD/android

SOURCES += \
    Avl/avl.cpp \
    Avl/avlwebsocketsender.cpp \
    GolemioClient/connectiongolemio.cpp \
    GolemioClient/golemiodepartureboardsv2.cpp \
    GolemioClient/golemiorequesthandler.cpp \
    GolemioClient/stopgolemio.cpp \
    IbisSender/ibissender.cpp \
    IbisSender/ipispid.cpp \
    IbisSender/ipissender.cpp \
    IbisSender/ipistelegramcompose.cpp \
    LogHandler/loggerrelay.cpp \
    LogHandler/loghandler.cpp \
    MapaVykresleni/coordinatestools.cpp \
    MapaVykresleni/gnsswebsocketserver.cpp \
    MapaVykresleni/mapserver.cpp \
    MapaVykresleni/mapyapistops.cpp \
    MapaVykresleni/trajectoryjumper.cpp \
    VDV301publisher/VDV301DataStructures/additionalannoucement.cpp \
    VDV301publisher/VDV301DataStructures/additionalannoucement2_3cz1_0.cpp \
    VDV301publisher/VDV301DataStructures/connection.cpp \
    VDV301publisher/VDV301DataStructures/connectionmpv.cpp \
    VDV301publisher/VDV301DataStructures/farezone.cpp \
    VDV301publisher/VDV301DataStructures/line.cpp \
    VDV301publisher/VDV301DataStructures/stopnote.cpp \
    VDV301publisher/VDV301DataStructures/stoppoint.cpp \
    VDV301publisher/VDV301DataStructures/stoppointdestination.cpp \
    VDV301publisher/VDV301DataStructures/trip.cpp \
    VDV301publisher/VDV301DataStructures/vdv301additionalannouncement.cpp \
    VDV301publisher/VDV301DataStructures/vdv301additionalannouncement2_3cz1_0.cpp \
    VDV301publisher/VDV301DataStructures/vdv301alldata.cpp \
    VDV301publisher/VDV301DataStructures/vdv301alldata2_3cz1_0.cpp \
    VDV301publisher/VDV301DataStructures/vdv301connection.cpp \
    VDV301publisher/VDV301DataStructures/vdv301destination.cpp \
    VDV301publisher/VDV301DataStructures/vdv301displaycontent.cpp \
    VDV301publisher/VDV301DataStructures/vdv301displaycontent2_3cz1_0.cpp \
    VDV301publisher/VDV301DataStructures/vdv301enumerations.cpp \
    VDV301publisher/VDV301DataStructures/vdv301farezonechange2_3cz1_0.cpp \
    VDV301publisher/VDV301DataStructures/vdv301internationaltext.cpp \
    VDV301publisher/VDV301DataStructures/vdv301line.cpp \
    VDV301publisher/VDV301DataStructures/vdv301stoppoint.cpp \
    VDV301publisher/VDV301DataStructures/vdv301stoppoint2_3cz1_0.cpp \
    VDV301publisher/VDV301DataStructures/vdv301trip.cpp \
    VDV301publisher/VDV301DataStructures/vdv301trip2_3cz1_0.cpp \
    VDV301publisher/VDV301DataStructures/vdv301vehicledata.cpp \
    VDV301publisher/VDV301DataStructures/vdv301vehicleinformationgroup.cpp \
    VDV301publisher/VDV301DataStructures/vdv301viapoint.cpp \
    VDV301publisher/VDV301DataStructures/vdv301viapoint2_3cz1_0.cpp \
    VDV301publisher/VDV301DataStructures/vehiclerun.cpp \
    VDV301publisher/VDV301DataStructures/vehiclestate.cpp \
    VDV301publisher/colordisplayrules.cpp \
    VDV301publisher/customerinformationservice.cpp \
    VDV301publisher/devicemanagementservice.cpp\
    VDV301publisher/httpservice.cpp \
    VDV301publisher/httpserverpublisher.cpp \
    VDV301publisher/subscriber.cpp \
    VDV301publisher/ticketvalidationservice.cpp \
    VDV301publisher/timeservice.cpp \
    VDV301publisher/xmlcommon.cpp \
    VDV301publisher/xmlcommon1_0_new.cpp \
    VDV301publisher/xmlcommon2_3_new.cpp \
    VDV301publisher/xmlcommon2_3cz1_0.cpp \
    VDV301publisher/xmlcustomerinformationservice1_0_new.cpp \
    VDV301publisher/xmlcustomerinformationservice2_3_new.cpp \
    VDV301publisher/xmlcustomerinformationservice2_3cz1_0.cpp \
    VDV301publisher/xmldevicemanagementservice.cpp \
    VDV301publisher/xmlticketvalidationservice.cpp \
    VDV301publisher/xmlticketvalidationservice1_0_new.cpp \
    VDV301publisher/xmlticketvalidationservice2_3cz1_0.cpp \
    VDV301subscriber/devmgmtpublisherstruct.cpp \
    VDV301subscriber/devmgmtsubscriber.cpp \
    VDV301subscriber/devmgmtsubscriber1.cpp \
    VDV301subscriber/devmgmtsubscriber2.cpp \
    VDV301subscriber/ibisipsubscriber.cpp \
    VDV301subscriber/httpserversubscriber.cpp \
    VDV301subscriber/ibisipsubscribermultiplepublishers.cpp \
    VDV301subscriber/ibisipsubscriberonepublisher.cpp \
    VDV301subscriber/pcspublisherstruct.cpp \
    VDV301subscriber/pcssubscriber.cpp \
    VDV301subscriber/publisherstruct.cpp \
    VDV301subscriber/remotecontrolsubscriber.cpp \
    VDV301subscriber/xmlgeneratorsubscriber.cpp \
    VDV301subscriber/xmlgeneratorsubscriberpcs.cpp \
    VDV301subscriber/xmlparserpcs.cpp \
    VDV301subscriber/xmlparserremotecontrol.cpp \
    VDV301subscriber/xmlparsersubscriber.cpp \
    VDV301testy/polozkatestu.cpp \
    VDV301testy/testdemo.cpp \
    VDV301testy/testdetekcebonjour.cpp \
    VDV301testy/testodberuserver.cpp \
    VDV301testy/vdv301testy.cpp \
    VoiceAnnouncer/queuesoundplayer.cpp \
    VoiceAnnouncer/voiceannouncer.cpp \
    XmlRopidImportStream/sqlitebase.cpp \
    XmlRopidImportStream/xmlimportapcdpp.cpp \
    XmlRopidImportStream/xmlimportjr.cpp \
    XmlRopidImportStream/xmlropidimportstream.cpp \
    apchandler.cpp \
    apcrecordinserter.cpp \
    gnsslocationservicesubscriberdummy.cpp \
    locationevents.cpp \
    logfile.cpp \
    logwindow.cpp \
    main.cpp \
    mainwindow.cpp \
    mainwindowpomocne.cpp \
    MapaVykresleni/mapabod.cpp \
    MapaVykresleni/mapavykresleni.cpp \
    MapaVykresleni/mnozinabodu.cpp \
    positiongetter.cpp \
    specialannouncementparser.cpp \
    sqldotazymodel.cpp \
    sqlropidxmlqueries.cpp \
    typeconvertor.cpp \
    udpreceiver.cpp \
    xmlmpvparser.cpp

HEADERS += \
    Avl/avl.h \
    Avl/avlwebsocketsender.h \
    GolemioClient/connectiongolemio.h \
    GolemioClient/golemiodepartureboardsv2.h \
    GolemioClient/golemiorequesthandler.h \
    GolemioClient/stopgolemio.h \
    IbisSender/ibissender.h \
    IbisSender/ipispid.h \
    IbisSender/ipissender.h \
    IbisSender/ipistelegramcompose.h \
    LogHandler/loggerrelay.h \
    LogHandler/loghandler.h \
    MapaVykresleni/coordinatestools.h \
    MapaVykresleni/gnsswebsocketserver.h \
    MapaVykresleni/mapserver.h \
    MapaVykresleni/mapyapistops.h \
    MapaVykresleni/trajectoryjumper.h \
    VDV301publisher/VDV301DataStructures/additionalannoucement.h \
    VDV301publisher/VDV301DataStructures/additionalannoucement2_3cz1_0.h \
    VDV301publisher/VDV301DataStructures/connection.h \
    VDV301publisher/VDV301DataStructures/connectionmpv.h \
    VDV301publisher/VDV301DataStructures/farezone.h \
    VDV301publisher/VDV301DataStructures/line.h \
    VDV301publisher/VDV301DataStructures/stopnote.h \
    VDV301publisher/VDV301DataStructures/stoppoint.h \
    VDV301publisher/VDV301DataStructures/stoppointdestination.h \
    VDV301publisher/VDV301DataStructures/trip.h \
    VDV301publisher/VDV301DataStructures/vdv301additionalannouncement.h \
    VDV301publisher/VDV301DataStructures/vdv301additionalannouncement2_3cz1_0.h \
    VDV301publisher/VDV301DataStructures/vdv301alldata.h \
    VDV301publisher/VDV301DataStructures/vdv301alldata2_3cz1_0.h \
    VDV301publisher/VDV301DataStructures/vdv301connection.h \
    VDV301publisher/VDV301DataStructures/vdv301destination.h \
    VDV301publisher/VDV301DataStructures/vdv301displaycontent.h \
    VDV301publisher/VDV301DataStructures/vdv301displaycontent2_3cz1_0.h \
    VDV301publisher/VDV301DataStructures/vdv301enumerations.h \
    VDV301publisher/VDV301DataStructures/vdv301farezonechange2_3cz1_0.h \
    VDV301publisher/VDV301DataStructures/vdv301internationaltext.h \
    VDV301publisher/VDV301DataStructures/vdv301line.h \
    VDV301publisher/VDV301DataStructures/vdv301stoppoint.h \
    VDV301publisher/VDV301DataStructures/vdv301stoppoint2_3cz1_0.h \
    VDV301publisher/VDV301DataStructures/vdv301trip.h \
    VDV301publisher/VDV301DataStructures/vdv301trip2_3cz1_0.h \
    VDV301publisher/VDV301DataStructures/vdv301vehicledata.h \
    VDV301publisher/VDV301DataStructures/vdv301vehicleinformationgroup.h \
    VDV301publisher/VDV301DataStructures/vdv301viapoint.h \
    VDV301publisher/VDV301DataStructures/vdv301viapoint2_3cz1_0.h \
    VDV301publisher/VDV301DataStructures/vehiclerun.h \
    VDV301publisher/VDV301DataStructures/vehiclestate.h \
    VDV301publisher/colordisplayrules.h \
    VDV301publisher/customerinformationservice.h \
    VDV301publisher/devicemanagementservice.h \
    VDV301publisher/httpservice.h \
    VDV301publisher/httpserverpublisher.h \
    VDV301publisher/subscriber.h \
    VDV301publisher/ticketvalidationservice.h \
    VDV301publisher/timeservice.h \
    VDV301publisher/xmlcommon.h \
    VDV301publisher/xmlcommon1_0_new.h \
    VDV301publisher/xmlcommon2_3_new.h \
    VDV301publisher/xmlcommon2_3cz1_0.h \
    VDV301publisher/xmlcustomerinformationservice1_0_new.h \
    VDV301publisher/xmlcustomerinformationservice2_3_new.h \
    VDV301publisher/xmlcustomerinformationservice2_3cz1_0.h \
    VDV301publisher/xmldevicemanagementservice.h \
    VDV301publisher/xmlticketvalidationservice.h \
    VDV301publisher/xmlticketvalidationservice1_0_new.h \
    VDV301publisher/xmlticketvalidationservice2_3cz1_0.h \
    VDV301subscriber/devmgmtpublisherstruct.h \
    VDV301subscriber/devmgmtsubscriber.h \
    VDV301subscriber/devmgmtsubscriber1.h \
    VDV301subscriber/devmgmtsubscriber2.h \
    VDV301subscriber/ibisipsubscriber.h \
    VDV301subscriber/httpserversubscriber.h \
    VDV301subscriber/ibisipsubscribermultiplepublishers.h \
    VDV301subscriber/ibisipsubscriberonepublisher.h \
    VDV301subscriber/pcspublisherstruct.h \
    VDV301subscriber/pcssubscriber.h \
    VDV301subscriber/publisherstruct.h \
    VDV301subscriber/remotecontrolsubscriber.h \
    VDV301subscriber/xmlgeneratorsubscriber.h \
    VDV301subscriber/xmlgeneratorsubscriberpcs.h \
    VDV301subscriber/xmlparserpcs.h \
    VDV301subscriber/xmlparsersubscriber.h \
    VDV301testy/polozkatestu.h \
    VDV301testy/testdemo.h \
    VDV301testy/testdetekcebonjour.h \
    VDV301testy/testodberuserver.h \
    VDV301testy/vdv301testy.h \
    VoiceAnnouncer/queuesoundplayer.h \
    VoiceAnnouncer/voiceannouncer.h \
    XmlRopidImportStream/sqlitebase.h \
    XmlRopidImportStream/xmlimportapcdpp.h \
    XmlRopidImportStream/xmlimportjr.h \
    XmlRopidImportStream/xmlropidimportstream.h \
    apchandler.h \
    apcrecordinserter.h \
    gnsslocationservicesubscriberdummy.h \
    locationevents.h \
    logfile.h \
    logwindow.h \
    mainwindow.h \
    mainwindowpomocne.h \
    MapaVykresleni/mapabod.h \
    MapaVykresleni/mapavykresleni.h \
    MapaVykresleni/mnozinabodu.h \
    positiongetter.h \
    specialannouncementparser.h \
    sqldotazymodel.h \
    sqlropidxmlqueries.h \
    typeconvertor.h \
    udpreceiver.h \
    xmlmpvparser.h

FORMS += \
        logwindow.ui \
        mainwindow.ui

TRANSLATIONS += \
        lang_cs.ts\
        lang_en.ts

RESOURCES += \
    lang.qrc \
    resources.qrc

RC_ICONS = vdv301tester_Aes_icon.ico
