# The following variables contains the files used by the different stages of the build process.
set(ATTINY1616_LowPower_default_default_XC8_FILE_TYPE_assemble)
set_source_files_properties(${ATTINY1616_LowPower_default_default_XC8_FILE_TYPE_assemble} PROPERTIES LANGUAGE ASM)

# For assembly files, add "." to the include path for each file so that .include with a relative path works
foreach(source_file ${ATTINY1616_LowPower_default_default_XC8_FILE_TYPE_assemble})
        set_source_files_properties(${source_file} PROPERTIES INCLUDE_DIRECTORIES "$<PATH:NORMAL_PATH,$<PATH:REMOVE_FILENAME,${source_file}>>")
endforeach()

set(ATTINY1616_LowPower_default_default_XC8_FILE_TYPE_assemblePreprocess "${CMAKE_CURRENT_SOURCE_DIR}/../../../My_MCC_Config/mcc/mcc_generated_files/system/src/protected_io.S")
set_source_files_properties(${ATTINY1616_LowPower_default_default_XC8_FILE_TYPE_assemblePreprocess} PROPERTIES LANGUAGE ASM)

# For assembly files, add "." to the include path for each file so that .include with a relative path works
foreach(source_file ${ATTINY1616_LowPower_default_default_XC8_FILE_TYPE_assemblePreprocess})
        set_source_files_properties(${source_file} PROPERTIES INCLUDE_DIRECTORIES "$<PATH:NORMAL_PATH,$<PATH:REMOVE_FILENAME,${source_file}>>")
endforeach()

set(ATTINY1616_LowPower_default_default_XC8_FILE_TYPE_compile
    "${CMAKE_CURRENT_SOURCE_DIR}/../../../My_MCC_Config/mcc/main.c"
    "${CMAKE_CURRENT_SOURCE_DIR}/../../../My_MCC_Config/mcc/mcc_generated_files/system/src/clock.c"
    "${CMAKE_CURRENT_SOURCE_DIR}/../../../My_MCC_Config/mcc/mcc_generated_files/system/src/config_bits.c"
    "${CMAKE_CURRENT_SOURCE_DIR}/../../../My_MCC_Config/mcc/mcc_generated_files/system/src/interrupt.c"
    "${CMAKE_CURRENT_SOURCE_DIR}/../../../My_MCC_Config/mcc/mcc_generated_files/system/src/pins.c"
    "${CMAKE_CURRENT_SOURCE_DIR}/../../../My_MCC_Config/mcc/mcc_generated_files/system/src/system.c"
    "${CMAKE_CURRENT_SOURCE_DIR}/../../../My_MCC_Config/mcc/mcc_generated_files/timer/src/rtc.c"
    "${CMAKE_CURRENT_SOURCE_DIR}/../../../My_MCC_Config/mcc/mcc_generated_files/touch/example/touch_example.c"
    "${CMAKE_CURRENT_SOURCE_DIR}/../../../My_MCC_Config/mcc/mcc_generated_files/touch/touch.c")
set_source_files_properties(${ATTINY1616_LowPower_default_default_XC8_FILE_TYPE_compile} PROPERTIES LANGUAGE C)
set(ATTINY1616_LowPower_default_default_XC8_FILE_TYPE_link
    "${CMAKE_CURRENT_SOURCE_DIR}/../../../My_MCC_Config/mcc/mcc_generated_files/touch/libraries/libqtm_acq_runtime_t1616_0x0018.X.a"
    "${CMAKE_CURRENT_SOURCE_DIR}/../../../My_MCC_Config/mcc/mcc_generated_files/touch/libraries/libqtm_acq_t1616_0x0017.X.a"
    "${CMAKE_CURRENT_SOURCE_DIR}/../../../My_MCC_Config/mcc/mcc_generated_files/touch/libraries/libqtm_freq_hop_auto_t1616_0x0004.X.a"
    "${CMAKE_CURRENT_SOURCE_DIR}/../../../My_MCC_Config/mcc/mcc_generated_files/touch/libraries/libqtm_touch_key_t1616_0x0002.X.a")
set(ATTINY1616_LowPower_default_default_XC8_FILE_TYPE_objcopy_avr)
set(ATTINY1616_LowPower_default_image_name "default.elf")
set(ATTINY1616_LowPower_default_image_base_name "default")

# The output directory of the final image.
set(ATTINY1616_LowPower_default_output_dir "${CMAKE_CURRENT_SOURCE_DIR}/../../../out/ATTINY1616_LowPower")

# The full path to the final image.
set(ATTINY1616_LowPower_default_full_path_to_image ${ATTINY1616_LowPower_default_output_dir}/${ATTINY1616_LowPower_default_image_name})

# Potential output file extensions
set(output_extensions
    .hex
    .hxl
    .mum
    .o
    .sdb
    .sym
    .cmf)
list(TRANSFORM output_extensions PREPEND "${ATTINY1616_LowPower_default_output_dir}/${ATTINY1616_LowPower_default_image_base_name}")
