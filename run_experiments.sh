#!/bin/bash

# Define the learning rates to be tested
LEARNING_RATES="0.01 0.001 0.0001"

# Create a directory for the main output logs if it doesn't exist
LOG_DIR="experiment_logs"
mkdir -p $LOG_DIR

# Loop through each learning rate and run the training script
for lr in $LEARNING_RATES
do
  echo "-------------------------------------------------"
  echo "---- STARTING TRAINING - LEARNING RATE: $lr ----"
  echo "-------------------------------------------------"
  
  # Run the python script, passing the learning rate as an argument
  # Redirect stdout and stderr to a specific log file for this run
  python3 train_cnn.py --lr $lr > "$LOG_DIR/training_output_lr_$lr.log" 2>&1
  
  echo "-------------------------------------------------"
  echo "---- FINISHED TRAINING - LEARNING RATE: $lr ----"
  echo "---- Logs saved in $LOG_DIR/training_output_lr_$lr.log ----"
  echo "-------------------------------------------------"
  echo ""
done

echo "All training experiments have been completed."
echo "Individual training outputs are in the '$LOG_DIR' directory."
echo "Metrics for each run are in the 'logs' directory, created by the Python script."
