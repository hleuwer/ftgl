.PHONY: do_all
INSTALL_LIB = /usr/local/lib
do_all:
	@$(MAKE) --no-print-directory -C ./src/ do_all

tecmake.mk: tecmake_init
	@echo "Creating tecmake.mk ..."
	./tecmake_init --make > tecmake.mk

install:
	@cp lib/$(TEC_UNAME)/libftgl.* $(INSTALL_LIB)

uninstall:
	@rm $(INSTALL_LIB)/libftgl.*

clean clean-target clean-obj clean-all:
	@$(MAKE) -C ./src/ $@

-include tecmake.mk
