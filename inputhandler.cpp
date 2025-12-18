#include "inputhandler.h"
#include <QDebug>

InputHandler::InputHandler(QObject *parent)
    : QObject{parent}
{
    qDebug() << "Hello from constructor";
}
