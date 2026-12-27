import { LightningElement, track } from 'lwc';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import calculate from '@salesforce/apex/MathCalculatorController.calculate';

const OPERATOR_OPTIONS = [
    { label: 'Add  ( A + B )',           value: 'add'      },
    { label: 'Subtract  ( A − B )',      value: 'subtract' },
    { label: 'Multiply  ( A × B )',      value: 'multiply' },
    { label: 'Divide  ( A ÷ B )',        value: 'divide'   },
    { label: 'Modulo  ( A mod B )',      value: 'modulo'   },
    { label: 'Power  ( A ^ B )',         value: 'power'    },
];

const OPERATOR_SYMBOLS = {
    add:      '+',
    subtract: '−',
    multiply: '×',
    divide:   '÷',
    modulo:   'mod',
    power:    '^',
};

export default class MathCalculator extends LightningElement {
    operandA = null;
    operandB = null;
    selectedOperator = 'add';

    @track result = null;
    @track errorMessage = null;
    @track isLoading = false;

    get operatorOptions() {
        return OPERATOR_OPTIONS;
    }

    get hasResult() {
        return this.result !== null && !this.errorMessage;
    }

    /*
    Whole numbers (Number.isInteger(num) → num.toString()): shows 8 instead of 8.000000 — no pointless decimal places.
Fractions (num.toFixed(6)): rounds/pads to exactly 6 decimal places. This caps repeating decimals (10 ÷ 3 would otherwise show 3.3333333333333335) and hides floating-point artifacts like 0.30000000000000004.
.replace(/.?0+$/, ''): toFixed(6) pads with zeros (2.5 → "2.500000"), so this regex strips trailing zeros for a tidy result. The \.? part also removes the decimal point itself if all fractional digits were zeros after rounding (e.g. "2.000000" → "2").
    */
    get formattedResult() {
        if (this.result === null) return '';
        const num = Number(this.result);
        return Number.isInteger(num) ? num.toString() : num.toFixed(6).replace(/\.?0+$/, '');
    }

    get equation() {
        const sym = OPERATOR_SYMBOLS[this.selectedOperator] ?? this.selectedOperator;
/*
A template literal combining: first operand, symbol, second operand, and a trailing = (the answer from formattedResult is displayed next to it in the HTML).
?? '?' shows ? when an operand is null/not yet entered, instead of the ugly text null. Note ?? only triggers on null/undefined — importantly, an entered 0 still displays as 0, which wouldn't happen with ||.
*/
        return `${this.operandA ?? '?'} ${sym} ${this.operandB ?? '?'} =`;
    }

    handleOperandAChange(event) {
        this.operandA = event.detail.value !== '' ? Number(event.detail.value) : null;
        this.clearResult();
    }

    handleOperandBChange(event) {
        this.operandB = event.detail.value !== '' ? Number(event.detail.value) : null;
        this.clearResult();
    }

    handleOperatorChange(event) {
        this.selectedOperator = event.detail.value;
        console.log('Selected operator changed to:', this.selectedOperator);
        this.clearResult();
    }

    async handleCalculate() {
        if (!this.validateInputs()) {
            return;
        }

        this.isLoading = true;
        this.errorMessage = null;
        this.result = null;

        try {
            const response = await calculate({
                operandA: this.operandA,
                operandB: this.operandB,
                operator: this.selectedOperator,
            });

            if (response?.isSuccess) {
                this.result = response.result;
                this.dispatchEvent(
                    new ShowToastEvent({ title: 'Success', message: 'Calculation complete.', variant: 'success' })
                );
            } else {
                this.errorMessage = response?.errorMessage ?? 'An unexpected error occurred.';
            }
        } catch (error) {
            this.errorMessage = this.extractErrorMessage(error);
            this.dispatchEvent(
                new ShowToastEvent({ title: 'Calculation Error', message: this.errorMessage, variant: 'error' })
            );
        } finally {
            this.isLoading = false;
        }
    }

    handleClear() {
        this.operandA = null;
        this.operandB = null;
        this.selectedOperator = 'add';
        this.clearResult();

        this.template.querySelectorAll('lightning-input').forEach(input => {
            input.value = null;
        });
    }

    clearResult() {
        this.result = null;
        this.errorMessage = null;
    }

    validateInputs() {
        //Grabs all lightning-input elements in the template's DOM.
        const inputs = this.template.querySelectorAll('lightning-input');
        let isValid = true;
       /*
       Layer 1 — native validation: calls reportValidity() on each input (enforces required, type="number" from HTML, and shows the built-in "complete this field" UI). It checks all inputs even after one fails, so every invalid field shows its message at once; sets isValid = false if any fail.
       */
        inputs.forEach(input => {
            if (!input.reportValidity()) {
                isValid = false;
            }
        });
        //If any input was invalid → sets error banner text "Please fill in both number fields…" and returns false.
        if (!isValid) {
            this.errorMessage = 'Please fill in both number fields before calculating.';
            return false;
        }

        if (this.operandA === null || this.operandB === null || isNaN(this.operandA) || isNaN(this.operandB)) {
            this.errorMessage = 'Both fields must contain valid numbers.';
            return false;
        }

        return true;
    }

    extractErrorMessage(error) {
        if (typeof error === 'string') return error;
        if (error?.body?.message) return error.body.message;
        if (error?.message) return error.message;
        return 'An unknown error occurred.';
    }
}