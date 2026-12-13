import {PrismaClient} from '@prisma/client';import {readFileSync} from 'node:fs';
const p=new PrismaClient();try{for(const sql of readFileSync(new URL('./report.sql',import.meta.url),'utf8').split(';').filter(x=>x.trim())) await p.$executeRawUnsafe(sql);console.log('ClientOverview ready')}finally{await p.$disconnect()}
