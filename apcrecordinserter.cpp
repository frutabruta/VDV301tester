#include "apcrecordinserter.h"

ApcRecordInserter::ApcRecordInserter() {}



void ApcRecordInserter::insertRowManual(StopPointDestination stopPointDestination,
                                        const int lk,
                                        const int por,
                                        const int cv,
                                        const int countIn,
                                        const int countOut,
                                        const int departed,
                                        QPointF coordinates)
{

    QMap<QString,QString> values;
    values["TGen"]=QDateTime::currentDateTime().toString(Qt::ISODate);
    values["Dat"]=QDateTime::currentDateTime().toString(Qt::ISODate);
    values["lk"]=QString::number(lk); //vehicle run roo line
    values["por"]=QString::number(por); //vehicle run order
    values["cv"]=QString::number(cv); //vehicle id
    values["l"]=QString::number(stopPointDestination.line.c); //real line id
    values["u"]=QString::number(stopPointDestination.stopPoint.idU); // stopId U
    values["z"]=QString::number(stopPointDestination.stopPoint.idZ); // stopId z
    values["x"]=QString::number(coordinates.x()); //longitude
    values["y"]=QString::number(coordinates.y()); //latitude
    values["gr"]=stopPointDestination.stopPoint.departureToQDateTime().toString(Qt::ISODate); //scheduled departure time (arrival to last stop)

    values["nas"]=QString::number(countIn); // count in
    values["vys"]=QString::number(countOut); // count out
    values["odj"]=QString::number(departed); //departed count
    values["o"]=QDateTime::currentDateTime().toString(Qt::ISODate); //real departure time
    values["p"]=QDateTime::currentDateTime().toString(Qt::ISODate); //scheduled departure time
    values["vlj"]="0";
    values["soubor"]="";
    values["ccis"]=QString::number(stopPointDestination.stopPoint.idCis);
    values["n"]=stopPointDestination.stopPoint.StopName;
    values["s"]="";
    values["td"]="";


    this->vlozPoleAtributu("`"+tableName+"`", values);


}