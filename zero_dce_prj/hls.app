<AutoPilot:project xmlns:AutoPilot="com.autoesl.autopilot.project" projectType="C/C++" name="zero_dce_prj" ideType="classic" top="zero_dce_accel">
    <files>
        <file name="code/weights_fixed_pruned.h" sc="0" tb="false" cflags="" csimflags="" blackbox="false"/>
        <file name="code/zero_dce.cpp" sc="0" tb="false" cflags="-DALLOW_EMPTY_HLS_STREAM_READS" csimflags="" blackbox="false"/>
        <file name="../../code/main.cpp" sc="0" tb="1" cflags="-std=c++14 -DALLOW_EMPTY_HLS_STREAM_READS -Wno-unknown-pragmas" csimflags="" blackbox="false"/>
    </files>
    <Simulation argv="">
        <SimFlow name="csim" setup="false" optimizeCompile="false" clean="false" ldflags="" mflags=""/>
    </Simulation>
    <solutions>
        <solution name="solution1" status=""/>
    </solutions>
</AutoPilot:project>

