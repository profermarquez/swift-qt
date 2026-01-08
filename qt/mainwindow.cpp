#include "mainwindow.h"
#include "perceptron_bridge.h"
#include "ui_mainwindow.h"

MainWindow::MainWindow(QWidget *parent)
    : QMainWindow(parent), ui(new Ui::MainWindow) {

    ui->setupUi(this);
    connect(ui->btnEvaluate, &QPushButton::clicked, this,
            &MainWindow::on_btnEvaluate_clicked);
}

MainWindow::~MainWindow() { delete ui; }

void MainWindow::on_btnEvaluate_clicked() {
    double x1 = ui->spinX1->value();
    double x2 = ui->spinX2->value();
    int gate = ui->comboGate->currentIndex();

    double result = predict_gate(x1, x2, gate);

    ui->labelResult->setText(QString::number(result));
}
