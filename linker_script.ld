MEMORY {
	FLASH(rx): ORIGIN = 0x08000000/*адрес начала флеш памяти*/, LENGTH = 1024K/*Объем данных в кб*/
	RAM(rwx): ORIGIN = 0x20000000/*адрес начала ОЗУ*/, LENGTH = 192K/*Объем данных в кб*/
}

SECTIONS {
	/*Раздел test (код и данные только для чтения)*/
	.isr_vector : {
		. = ALIGN(4);
		KEEP(*(.isr_vector))
		. = ALIGN(4);
	} > FLASH

	.text :
	{
		. = ALIGN(4);
		_start_text = .;
		*(.text*) /* код */
		. = ALIGN(4);
		_end_text = .;
	} > FLASH
	
	.rodata :
	{
		. = ALIGN(4);
		*(.rodata*)
		. = ALIGN(4);
		_end_rodata = .;
	} > FLASH

	_stored_data = .;

	.data : AT(_stored_data)
	{
		. = ALIGN(4);
		_start_data = .;
		*(.data*)
		. = ALIGN(4);
		_end_data = .;
	} > RAM
	
	.bss (NOLOAD):
	{
		. = ALIGN(4);
		_start_bss = .;
		*(.bss*)
		. = ALIGN(4);
		_end_bss = .;
	} > RAM

	.keys :
	{
		. = ALIGN(4);
		KEEP(*(.keys*));
		. = ALIGN(4);
	} > FLASH
}
