process MODKIT_BEDMETHYL_BIGWIG {
    tag "${meta.id}:${mod_code}"

    input:
    tuple val(meta), path(bedmethyl), path(fai), val(mod_code)

    output:
    tuple val(meta), path("${meta.id}.${mod_code}.bw"), emit: bigwig

    script:
    def args = task.ext.args ?: ''
    """
    modkit bedmethyl tobigwig \\
        "${bedmethyl}" \\
        "${meta.id}.${mod_code}.bw" \\
        --sizes "${fai}" \\
        --mod-codes "${mod_code}" \\
        --nthreads ${task.cpus} \\
        ${args}
    """

    stub:
    """
    touch "${meta.id}.${mod_code}.bw"
    """
}
