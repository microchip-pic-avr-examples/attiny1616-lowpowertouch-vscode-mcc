include("${CMAKE_CURRENT_LIST_DIR}/rule.cmake")
include("${CMAKE_CURRENT_LIST_DIR}/file.cmake")

set(ATTINY1616_LowPower_default_library_list )

# Handle files with suffix (s|as|asm|AS|ASM|As|aS|Asm), for group default-XC8
if(ATTINY1616_LowPower_default_default_XC8_FILE_TYPE_assemble)
add_library(ATTINY1616_LowPower_default_default_XC8_assemble OBJECT ${ATTINY1616_LowPower_default_default_XC8_FILE_TYPE_assemble})
    ATTINY1616_LowPower_default_default_XC8_assemble_rule(ATTINY1616_LowPower_default_default_XC8_assemble)
    list(APPEND ATTINY1616_LowPower_default_library_list "$<TARGET_OBJECTS:ATTINY1616_LowPower_default_default_XC8_assemble>")

endif()

# Handle files with suffix S, for group default-XC8
if(ATTINY1616_LowPower_default_default_XC8_FILE_TYPE_assemblePreprocess)
add_library(ATTINY1616_LowPower_default_default_XC8_assemblePreprocess OBJECT ${ATTINY1616_LowPower_default_default_XC8_FILE_TYPE_assemblePreprocess})
    ATTINY1616_LowPower_default_default_XC8_assemblePreprocess_rule(ATTINY1616_LowPower_default_default_XC8_assemblePreprocess)
    list(APPEND ATTINY1616_LowPower_default_library_list "$<TARGET_OBJECTS:ATTINY1616_LowPower_default_default_XC8_assemblePreprocess>")

endif()

# Handle files with suffix [cC], for group default-XC8
if(ATTINY1616_LowPower_default_default_XC8_FILE_TYPE_compile)
add_library(ATTINY1616_LowPower_default_default_XC8_compile OBJECT ${ATTINY1616_LowPower_default_default_XC8_FILE_TYPE_compile})
    ATTINY1616_LowPower_default_default_XC8_compile_rule(ATTINY1616_LowPower_default_default_XC8_compile)
    list(APPEND ATTINY1616_LowPower_default_library_list "$<TARGET_OBJECTS:ATTINY1616_LowPower_default_default_XC8_compile>")

endif()

# Handle files with suffix elf, for group default-XC8
if(ATTINY1616_LowPower_default_default_XC8_FILE_TYPE_objcopy_avr)
add_library(ATTINY1616_LowPower_default_default_XC8_objcopy_avr OBJECT ${ATTINY1616_LowPower_default_default_XC8_FILE_TYPE_objcopy_avr})
    ATTINY1616_LowPower_default_default_XC8_objcopy_avr_rule(ATTINY1616_LowPower_default_default_XC8_objcopy_avr)
    list(APPEND ATTINY1616_LowPower_default_library_list "$<TARGET_OBJECTS:ATTINY1616_LowPower_default_default_XC8_objcopy_avr>")

endif()


# Main target for this project
add_executable(ATTINY1616_LowPower_default_image_GNfTvthB ${ATTINY1616_LowPower_default_library_list})

set_target_properties(ATTINY1616_LowPower_default_image_GNfTvthB PROPERTIES
    OUTPUT_NAME "default"
    SUFFIX ".elf"
    ADDITIONAL_CLEAN_FILES "${output_extensions}"
    RUNTIME_OUTPUT_DIRECTORY "${ATTINY1616_LowPower_default_output_dir}")
target_link_libraries(ATTINY1616_LowPower_default_image_GNfTvthB PRIVATE ${ATTINY1616_LowPower_default_default_XC8_FILE_TYPE_link})

#Add objcopy steps
ATTINY1616_LowPower_default_objcopy_avr_rule(ATTINY1616_LowPower_default_image_GNfTvthB)
# Add the link options from the rule file.
ATTINY1616_LowPower_default_link_rule( ATTINY1616_LowPower_default_image_GNfTvthB)


