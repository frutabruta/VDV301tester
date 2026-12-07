#ifndef APCRECORDINSERTER_H
#define APCRECORDINSERTER_H

#include "XmlRopidImportStream/xmlropidimportstream.h"
#include "VDV301publisher/VDV301DataStructures/stoppointdestination.h"

class ApcRecordInserter : public XmlRopidImportStream
{
public:
    ApcRecordInserter();
    void insertRowManual(StopPointDestination stopPointDestination,
                         const int lk,
                         const int por,
                         const int cv,
                         const int countIn,
                         const int countOut,
                         const int departed,
                         QPointF coordinates);
    QString tableName="apc_dpp";
};

#endif // APCRECORDINSERTER_H
