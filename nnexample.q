!--- Network shape -----------------------------------------------------------
const INPUTS = 2
const HIDDEN = 4
const OUTPUTS = 1

const W1_OFFSET = 0
const B1_OFFSET = HIDDEN * INPUTS
const W2_OFFSET = B1_OFFSET + HIDDEN
const B2_OFFSET = W2_OFFSET + HIDDEN * OUTPUTS

!--- Math helpers ------------------------------------------------------------

func sigmoid(x) =
    return 1.0/(1.0 + exp(-x))
end

!--- Forward pass ------------------------------------------------------------
! Returns [h0, h1, h2, h3, output]. The hidden activations are kept because
! backpropagation needs them.
func forward(params, x1, x2) =
    var activations ::= (0:)
    var j := 0
    var z := 0.0

    ! Hidden layer: z_j := x1*W1[j][0] + x2*W1[j][1] + b1[j]
    while (j < HIDDEN)  do
        z := params[W1_OFFSET + j * INPUTS] * x1 +
               params[W1_OFFSET + j * INPUTS + 1] * x2 +
               params[B1_OFFSET + j]
        activations &:= sigmoid(z)
        j := j + 1
    end

    ! Output layer: z := sum_j h_j * W2[j] + b2
    output_z := params[B2_OFFSET]
    j := 0
    while (j < HIDDEN) do
        output_z := output_z + params[W2_OFFSET + j] * activations[j]
        j := j + 1
    end

    activations &:= sigmoid(output_z)
    return activations
end

func predict(params, x1, x2) =
    var activations := forward(params, x1, x2)
    return activations[HIDDEN]
end

!--- Backpropagation for one sample -----------------------------------------
! Returns a new parameter array after one gradient-descent step.
func train_sample(params, x1, x2, target, learning_rate) =
    var activations := forward(params, x1, x2)
    output := activations[HIDDEN]

    ! dL/dz for the output neuron (sigmoid + squared error).
    output_delta := (target - output) * output * (1 - output)

    ! dL/dz for every hidden neuron.
    hidden_deltas ::= (0:)
    j := 0
    h := 0.0
    while (j < HIDDEN) do
        h := activations[j]
        hidden_deltas &:= h * (1 - h) * params[W2_OFFSET + j] * output_delta
        j := j + 1
    end

    ! Build the updated parameter array in the same layout.
    updated ::= (0:)

    ! W1 and b1
    j := 0
    while (j < HIDDEN) do
        updated &:= params[W1_OFFSET + j * INPUTS] +
                      learning_rate * hidden_deltas[j] * x1
        updated &:= params[W1_OFFSET + j * INPUTS + 1] +
                     learning_rate * hidden_deltas[j] * x2
        j := j + 1
    end
    j := 0
    while (j < HIDDEN) do
        updated &:= params[B1_OFFSET + j] + learning_rate * hidden_deltas[j]
        j := j + 1
    end

    ! W2 and b2
    var j := 0
    while (j < HIDDEN) do
        updated &:= params[W2_OFFSET + j] + learning_rate * output_delta * activations[j]
        j := j + 1
    end
    updated &:= params[B2_OFFSET] + learning_rate * output_delta

    return updated
end

!--- Loss --------------------------------------------------------------------
func sample_loss(params, x1, x2, target) =
    output := predict(params, x1, x2)
    error := target - output
    return error * error
end

func dataset_loss(params, data) =
    total := 0.0
    for row in data do
        total := total + sample_loss(params, row[0], row[1], row[2])
    end
    return total / data.len
end

!--- Training ----------------------------------------------------------------
func train_epoch(data, params, learning_rate) =
    var current := params

    for row in data do
        current := train_sample(current, row[0], row[1], row[2], learning_rate)
    end
    return current
end

func train(data, initial_params, epochs, learning_rate) =
    var params := initial_params
    var epoch_loss := 0.0

    for epoch in 0..epochs-1 do
        params := train_epoch(data, params, learning_rate)

        ! Report progress every 1000 epochs (San's `/` is floor division here).
        if epoch rem 1000 = 0 then
            epoch_loss := dataset_loss(params, data)
            fprintln "epoch #  loss #", epoch, epoch_loss
        end
    end

    return params
end

var xor_data := (0: (0: 0.0, 0.0, 0.0),
    (0: 0.0, 1.0, 1.0),
    (0: 1.0, 0.0, 1.0),
    (0: 1.0, 1.0, 0.0)
)

var initial_params := (0:   0.10, -0.20,      ! hidden neuron 0: W1
    0.30,  0.40,      ! hidden neuron 1: W1
   -0.50,  0.60,      ! hidden neuron 2: W1
    0.15, -0.25,      ! hidden neuron 3: W1
    0.35, -0.45,  0.20, -0.30,   ! b1
    0.40, -0.50,  0.25, -0.35,   ! W2
    0.10               ! b2
)

!--- Train -------------------------------------------------------------------
const EPOCHS = 2000
const LEARNING_RATE = 0.9

proc main=
    fprintln "Training a #-#-# network on XOR", inputs, hidden, outputs

    trained_params := train(xor_data, initial_params, EPOCHS, LEARNING_RATE)

    println
    println "Final loss:"
    println dataset_loss(trained_params, xor_data)

    println
    println "Predictions: expected -> predicted"
    prediction := 0.0
    for sample in xor_data do
        prediction := predict(trained_params, sample[0], sample[1])
        println sample[2], "->", prediction
    end

    println
    println "Rounded predictions:"
    for sample2 in xor_data do
        prediction := predict(trained_params, sample2[0], sample2[1])
        if (prediction > 0.5) then
            fprintln "# XOR # := 1", sample2[0], sample2[1]
        else
            fprintln "# XOR # := 0", sample2[0], sample2[1]
        end
    end
end
