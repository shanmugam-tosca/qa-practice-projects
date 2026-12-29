# QA Practice Projects

Fictional examples of manual test design and Robot Framework execution. These are learning demonstrations, independent of employer or client systems. Review and adapt the examples before using them in a real project.

## Projects

| Project | Contents |
| --- | --- |
| [Manual order management testing](manual-testing/order-management.md) | Seven functional and boundary cases, an exploratory charter, an illustrative defect and retest guidance. |
| [Robot Framework order validation](robot-framework/order_validation.robot) | Five checks for order calculations and invalid inputs, using built-in Robot Framework keywords. |

## Run the Robot Framework suite

Install Python 3 and Robot Framework, then run the following commands from the repository root.

    python -m pip install robotframework
    robot --outputdir results robot-framework/order_validation.robot

Open `results/log.html` and `results/report.html` to inspect the run. Generated results can be kept locally.

## Approach

Start with acceptance criteria, design positive and negative cases, execute checks, review failures and document defects. AI assistance may help draft test cases, with human review of the requirements and results.
