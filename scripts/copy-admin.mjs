// Puts the built staff admin inside the storefront, where /admin/ serves it.
import {cpSync,rmSync} from 'node:fs';
rmSync('next-storefront/public/admin-static',{recursive:true,force:true});cpSync('dist-admin','next-storefront/public/admin-static',{recursive:true});
