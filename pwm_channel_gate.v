module pwm_channel_gate (
    input  wire S1,
    input  wire S0,
    input  wire PWM_IN,
    output wire PWM_LED,
    output wire PWM_BUZZER,
    output wire PWM_SERVO
);
    wire nS1 = ~S1;
    wire nS0 = ~S0;

    assign PWM_LED    = nS1 & nS0 & PWM_IN;
    assign PWM_BUZZER = nS1 & S0  & PWM_IN;
    assign PWM_SERVO  = S1  & nS0 & PWM_IN;
endmodule