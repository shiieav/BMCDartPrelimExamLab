/// Evangelista, Angelika Ishi R.
/// IT302
/// BMC

/// program's purpose: Calculate a student's final grade based on their scores in assignments, midterms, and final exams.
/// The program prompts the user to input their name and three numeric scores,
/// then calculates the final grade as a weighted average and determines if the student has passed or failed based on a predefined passing grade threshold.

// import the necessary library for user input.
import 'dart:io';

// main function to execute the program.
void main() {

    try{

        // declaring constants
        const passingGrade = 60; // passing grade threshold
        const maxScore = 100; // maximum score possible for an assignment
        const assignWeight = 0.2; // weight for different components
        const midtermWeight = 0.3;
        const finalExamWeight = 0.5;
        
        // prompt user to enter the student's name
        print("Enter your name: ");
        String? name = stdin.readLineSync();

        // prompt the user to enter three numeric scores

        // assignment score
        print("Enter your assignment score: ");
        double assignmentScore = double.parse(stdin.readLineSync()!);

        // midterm score
        print("Enter your midterm score: ");
        double midtermScore = double.parse(stdin.readLineSync()!);

        // final exam score
        print("Enter your assignment score: ");
        double finalExamScore = double.parse(stdin.readLineSync()!);
        print("");

        // validate the input scores
        // if (assignmentScore < 0 || assignmentScore > maxScore ||
        //     midtermScore < 0 || midtermScore > maxScore ||
        //     finalExamScore < 0 || finalExamScore > maxScore) {
        //     throw FormatException("Scores must be between 0 and $maxScore.");
        // }

        // gusto ko sana lagay dito ser what if lumagpas sa 100 or below 0 'yung nainput ng user
        // gusto ko sanang magthrow ng error if lumagpas or below 0 kaso naubusan na ako time hehe


        // calculating the finalGrade as a weighted average
        // based on the weights assigned to each component
        double weightedAssignment = assignmentScore * assignWeight;
        double weightedMidterm = midtermScore * midtermWeight;
        double weightedFinalExam = finalExamScore * finalExamWeight;

        // total score calculation
        double totalScore = weightedAssignment + weightedMidterm + weightedFinalExam;

        // final grade calculation
        double finalGrade = totalScore / 3;

        // display the results
        print("Displaying results...\n");
        print("Student Name: ${name} \n"
        "Assignment score: ${assignmentScore} \n"
        "Midterm Score: ${midtermScore} \n"
        "Final Exam Score: ${finalExamScore} \n"
        "Final Grade: ${finalGrade}");

        // determine pass/fail status
        if(totalScore >= passingGrade) {
            print("Status: Passed");
        } else {
            print("Status: Failed");
        }
    }

    catch (e) {
        // handle any errors that occur during input parsing or validation
        print("Invalid input. Please enter numeric values for scores.");
        exit(1); // exit the program with a non-zero status code to indicate an error
    }
}
