MEMORY {
	FLASH(rx): ORIGIN = /*адрес начала флеш памяти*/, LENGTH = /*Объем данных в кб*/
	RAM(rwx): ORIGIN = /*адрес начала ОЗУ*/, LENGTH = /*Объем данных в кб*/
}

SECTIONS {
	/*Раздел test (код и данные только для чтения)*/
	.text :
	{
		. = ALIGN(4);
		_start_text = .;
		*(.text*) /* код */
		. = ALIGN(4);
		_end_text = .;
		*(.rodata*) /* данные только для чтения */
		. = ALIGN(4);
		_end_rodata = .;
	} > FLASH

	_stored_data = .;
	.data: AT(__stored_data)
	{
		. = ALIGN(4);
		_start_data = .;
		*(.data*)
		. = ALIGN(4);
		_start_data = .;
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
		*(.keys*) = .;
		KEEP(*(.keys*));
	} > FLASH
}
