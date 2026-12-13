import {ensureSchedule} from './schedule.js';
import {PrismaClient} from '@prisma/client'; import bcrypt from 'bcryptjs';
const p=new PrismaClient(); const password=await bcrypt.hash('Fit12345',10);
for(const [name,email,role] of [['Admin','admin@fit.kz','ADMIN'],['Coach','coach@fit.kz','TRAINER'],['Client','client@fit.kz','CLIENT']]) await p.users.upsert({where:{email},update:{password,role},create:{name,email,role,password}});
await ensureSchedule(p); for(const [name,price,weeklyLimit,personalLimit] of [["Basic",12000,3,0],["Standard",20000,0,0],["Premium",35000,0,4],["VIP",50000,0,12]]) await p.membershipTypes.upsert({where:{name},update:{},create:{name,price,durationDays:30,weeklyLimit,personalLimit}}); await p.$disconnect();
