#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <inputhandler.h>

int main(int argc, char *argv[])
{
    auto inputHandler = InputHandler();

    QGuiApplication app(argc, argv);

    QQmlApplicationEngine engine;
    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);
    engine.loadFromModule("Sc2ProdOverlay", "Main");

    return app.exec();
}
