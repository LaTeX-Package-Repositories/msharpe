module="newtx"

checkruns=2

-- This will not identify a problem with a missing file present in the
-- installed package (usually an .enc, but could be a .map), but it will
-- use the repo .sty file and it will use the repo .map file if the 
-- installed version is removed and the new one added in the .lvt.
-- pdftex : \pdfmapfile{-<map>} \pdfmapfile{+<map>}
-- luatex : pdf.mapfile("-<map>") pdf.mapfile("+<map>")
-- xetex  : ?????
-- What about the .enc files?
checkopts = "-interaction=nonstopmode -cnf-line='TEXINPUTS=.:../..//:' \z
  -cnf-line='TFMFONTS=.:../..//:' -cnf-line='T1FONTS=.:../..//:' \z
  -cnf-line='VFFONTS=.:../..//:' -cnf-line='ENCFONTS=.:../..//:' \z
  -cnf-line='TEXFONTMAPS=.:../..//:'"

function docinit_hook ()
 error ("only use l3build check or l3build save for now")
end
