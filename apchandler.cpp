#include "apchandler.h"

ApcHandler::ApcHandler()
:  pcsSubscriber("PassengerCountingService","AllData","2.1","_ibisip_http._tcp",45479)//puvodni port 48479, novy 59631
{
    allConnects();
}


void ApcHandler::allConnects()
{
    qDebug() <<  Q_FUNC_INFO;

    connect(&pcsSubscriber, &IbisIpSubscriber::signalDataReceived  ,this, &ApcHandler::slotDataReceived);
    //    connect(&pcsSubscriber, &IbisIpSubscriber::signalSubscriptionSuccessful,this, &MainWindow::slotSubscribed);
    connect(&pcsSubscriber, &IbisIpSubscriber::signalError,this, &ApcHandler::slotResponseReceived);
    //   connect(&pcsSubscriber, &PcsSubscriber::signal ,this, &MainWindow::slotResponseReceived);
}

void ApcHandler::eventDeparture(StopPointDestination stopPointDestination,
                           const int lk,
                           const int por,
                           const int cv,
                           QPointF coordinates)
{
    apcRecordInserter.insertRowManual(stopPointDestination,lk,por,cv,countIn,countOut,departed,coordinates);
    departedPrevious=departed;
    resetCounters();
}


void ApcHandler::slotDataReceived(QString data)
{
    qDebug()<<Q_FUNC_INFO;
    //ui->plainTextEdit_receivedData->setPlainText(data);

    /*
    int inCount=0;
    int outCount=0;
*/
    int doorId=0;

    xmlParserPcs.parseBasicNumbers(data,countIn,countOut);

    /*
    ui->label_in->setText(QString::number(inCount));
    ui->label_out->setText(QString::number(outCount));
    */

    //vdv301MessageLogHandler.addRecord(QDateTime::currentDateTime(),data,inCount,outCount,doorId);
    updateDeparted();

    emit signalNumbersUpdated();
}


void ApcHandler::slotResponseReceived(QString data)
{
    //ui->plainTextEdit_response->setPlainText(data);
}


void ApcHandler::start()
{
    pcsSubscriber.ignoreSubscribeError=true;
    pcsSubscriber.setSubnetMask(23);
    pcsSubscriber.start();
}

void ApcHandler::resetCounters()
{
    if(!pcsSubscriber.pcsPublisherList.isEmpty())
    {
        pcsSubscriber.setCountersZero(pcsSubscriber.pcsPublisherList.first());
    }
    else
    {
        qDebug()<<"list of APC sensors is empty";
    }

    countOut=0;
    countIn=0;
    updateDeparted();

    emit signalNumbersUpdated();
}

void ApcHandler::resetDeparted()
{
    departedPrevious=0;
}

void ApcHandler::updateDeparted()
{
    departed=departedPrevious+countIn-countOut;
    //resetCounters();
}

