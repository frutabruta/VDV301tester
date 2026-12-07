#ifndef APCHANDLER_H
#define APCHANDLER_H

#include "apcrecordinserter.h"
#include "VDV301subscriber/pcssubscriber.h"
#include "VDV301subscriber/xmlparserpcs.h"

class ApcHandler : public QObject
{
    Q_OBJECT
public:
    ApcHandler();
    ApcRecordInserter apcRecordInserter;
    PcsSubscriber pcsSubscriber;
    void eventDeparture(StopPointDestination stopPointDestination, const int lk, const int por, const int cv, QPointF coordinates);

    int countIn=0;
    int countOut=0;
    int departedPrevious=0;
    int departed=0;
    void start();
    void resetCounters();
    void resetDeparted();

private slots:
    void slotDataReceived(QString data);
    void slotResponseReceived(QString data);
private:
    void allConnects();
    XmlParserPcs xmlParserPcs;
    void updateDeparted();
signals:
    void signalNumbersUpdated();
};

#endif // APCHANDLER_H
