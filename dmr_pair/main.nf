process MODKIT_DMR_PAIR {
    tag "${meta.id}"

    input:
    tuple val(meta),
        path(control, stageAs: 'control.bed.gz'),
        path(control_tbi, stageAs: 'control.bed.gz.tbi'),
        path(experiment, stageAs: 'experiment.bed.gz'),
        path(experiment_tbi, stageAs: 'experiment.bed.gz.tbi')
    path fasta
    val base

    output:
    tuple val(meta), path("${meta.id}.dmr.bed"), emit: dmr

    script:
    def args = task.ext.args ?: ''
    """
    modkit dmr pair \\
        -a "${control}" \\
        -b "${experiment}" \\
        --ref "${fasta}" \\
        --base "${base}" \\
        ${args} > "${meta.id}.dmr.bed"
    """

    stub:
    """
    touch "${meta.id}.dmr.bed"
    """
}
