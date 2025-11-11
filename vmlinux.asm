
kernel/vmlinux:     file format elf64-littleriscv


Disassembly of section .text:

ffffffd600200000 <_skernel>:
ffffffd600200000:	00000213          	li	tp,0
ffffffd600200004:	00008117          	auipc	sp,0x8
ffffffd600200008:	ffc10113          	addi	sp,sp,-4 # ffffffd600208000 <_sbss>
ffffffd60020000c:	631010ef          	jal	ffffffd600201e3c <setup_vm>
ffffffd600200010:	024000ef          	jal	ffffffd600200034 <relocate>
ffffffd600200014:	3c9000ef          	jal	ffffffd600200bdc <mm_init>
ffffffd600200018:	00000297          	auipc	t0,0x0
ffffffd60020001c:	02028293          	addi	t0,t0,32 # ffffffd600200038 <_traps>
ffffffd600200020:	10529073          	csrw	stvec,t0
ffffffd600200024:	645010ef          	jal	ffffffd600201e68 <setup_vm_final>
ffffffd600200028:	7f4010ef          	jal	ffffffd60020181c <test_list>
ffffffd60020002c:	625000ef          	jal	ffffffd600200e50 <task_init>
ffffffd600200030:	7d40006f          	j	ffffffd600200804 <start_kernel>

ffffffd600200034 <relocate>:
ffffffd600200034:	00008067          	ret

ffffffd600200038 <_traps>:
ffffffd600200038:	f0010113          	addi	sp,sp,-256
ffffffd60020003c:	00113023          	sd	ra,0(sp)
ffffffd600200040:	00513423          	sd	t0,8(sp)
ffffffd600200044:	00613823          	sd	t1,16(sp)
ffffffd600200048:	00713c23          	sd	t2,24(sp)
ffffffd60020004c:	03c13023          	sd	t3,32(sp)
ffffffd600200050:	03d13423          	sd	t4,40(sp)
ffffffd600200054:	03e13823          	sd	t5,48(sp)
ffffffd600200058:	03f13c23          	sd	t6,56(sp)
ffffffd60020005c:	04a13023          	sd	a0,64(sp)
ffffffd600200060:	04b13423          	sd	a1,72(sp)
ffffffd600200064:	04c13823          	sd	a2,80(sp)
ffffffd600200068:	04d13c23          	sd	a3,88(sp)
ffffffd60020006c:	06e13023          	sd	a4,96(sp)
ffffffd600200070:	06f13423          	sd	a5,104(sp)
ffffffd600200074:	07013823          	sd	a6,112(sp)
ffffffd600200078:	07113c23          	sd	a7,120(sp)
ffffffd60020007c:	08813023          	sd	s0,128(sp)
ffffffd600200080:	08913423          	sd	s1,136(sp)
ffffffd600200084:	09213823          	sd	s2,144(sp)
ffffffd600200088:	09313c23          	sd	s3,152(sp)
ffffffd60020008c:	0b413023          	sd	s4,160(sp)
ffffffd600200090:	0b513423          	sd	s5,168(sp)
ffffffd600200094:	0b613823          	sd	s6,176(sp)
ffffffd600200098:	0b713c23          	sd	s7,184(sp)
ffffffd60020009c:	0d813023          	sd	s8,192(sp)
ffffffd6002000a0:	0d913423          	sd	s9,200(sp)
ffffffd6002000a4:	0da13823          	sd	s10,208(sp)
ffffffd6002000a8:	0db13c23          	sd	s11,216(sp)
ffffffd6002000ac:	0e313023          	sd	gp,224(sp)
ffffffd6002000b0:	0e413423          	sd	tp,232(sp)
ffffffd6002000b4:	100022f3          	csrr	t0,sstatus
ffffffd6002000b8:	0e513823          	sd	t0,240(sp)
ffffffd6002000bc:	141022f3          	csrr	t0,sepc
ffffffd6002000c0:	0e513c23          	sd	t0,248(sp)
ffffffd6002000c4:	14102573          	csrr	a0,sepc
ffffffd6002000c8:	142025f3          	csrr	a1,scause
ffffffd6002000cc:	14302673          	csrr	a2,stval
ffffffd6002000d0:	4b9010ef          	jal	ffffffd600201d88 <trap_handler>
ffffffd6002000d4:	00013083          	ld	ra,0(sp)
ffffffd6002000d8:	00813283          	ld	t0,8(sp)
ffffffd6002000dc:	01013303          	ld	t1,16(sp)
ffffffd6002000e0:	01813383          	ld	t2,24(sp)
ffffffd6002000e4:	02013e03          	ld	t3,32(sp)
ffffffd6002000e8:	02813e83          	ld	t4,40(sp)
ffffffd6002000ec:	03013f03          	ld	t5,48(sp)
ffffffd6002000f0:	03813f83          	ld	t6,56(sp)
ffffffd6002000f4:	04013503          	ld	a0,64(sp)
ffffffd6002000f8:	04813583          	ld	a1,72(sp)
ffffffd6002000fc:	05013603          	ld	a2,80(sp)
ffffffd600200100:	05813683          	ld	a3,88(sp)
ffffffd600200104:	06013703          	ld	a4,96(sp)
ffffffd600200108:	06813783          	ld	a5,104(sp)
ffffffd60020010c:	07013803          	ld	a6,112(sp)
ffffffd600200110:	07813883          	ld	a7,120(sp)
ffffffd600200114:	08013403          	ld	s0,128(sp)
ffffffd600200118:	08813483          	ld	s1,136(sp)
ffffffd60020011c:	09013903          	ld	s2,144(sp)
ffffffd600200120:	09813983          	ld	s3,152(sp)
ffffffd600200124:	0a013a03          	ld	s4,160(sp)
ffffffd600200128:	0a813a83          	ld	s5,168(sp)
ffffffd60020012c:	0b013b03          	ld	s6,176(sp)
ffffffd600200130:	0b813b83          	ld	s7,184(sp)
ffffffd600200134:	0c013c03          	ld	s8,192(sp)
ffffffd600200138:	0c813c83          	ld	s9,200(sp)
ffffffd60020013c:	0d013d03          	ld	s10,208(sp)
ffffffd600200140:	0d813d83          	ld	s11,216(sp)
ffffffd600200144:	0e013183          	ld	gp,224(sp)
ffffffd600200148:	0e813203          	ld	tp,232(sp)
ffffffd60020014c:	0f013283          	ld	t0,240(sp)
ffffffd600200150:	10029073          	csrw	sstatus,t0
ffffffd600200154:	0f813283          	ld	t0,248(sp)
ffffffd600200158:	14129073          	csrw	sepc,t0
ffffffd60020015c:	10010113          	addi	sp,sp,256
ffffffd600200160:	10200073          	sret

ffffffd600200164 <__switch_to>:
ffffffd600200164:	00153c23          	sd	ra,24(a0)
ffffffd600200168:	02253023          	sd	sp,32(a0)
ffffffd60020016c:	02853423          	sd	s0,40(a0)
ffffffd600200170:	02953823          	sd	s1,48(a0)
ffffffd600200174:	03253c23          	sd	s2,56(a0)
ffffffd600200178:	05353023          	sd	s3,64(a0)
ffffffd60020017c:	05453423          	sd	s4,72(a0)
ffffffd600200180:	05553823          	sd	s5,80(a0)
ffffffd600200184:	05653c23          	sd	s6,88(a0)
ffffffd600200188:	07753023          	sd	s7,96(a0)
ffffffd60020018c:	07853423          	sd	s8,104(a0)
ffffffd600200190:	07953823          	sd	s9,112(a0)
ffffffd600200194:	07a53c23          	sd	s10,120(a0)
ffffffd600200198:	09b53023          	sd	s11,128(a0)
ffffffd60020019c:	0805bd83          	ld	s11,128(a1)
ffffffd6002001a0:	0785bd03          	ld	s10,120(a1)
ffffffd6002001a4:	0705bc83          	ld	s9,112(a1)
ffffffd6002001a8:	0685bc03          	ld	s8,104(a1)
ffffffd6002001ac:	0605bb83          	ld	s7,96(a1)
ffffffd6002001b0:	0585bb03          	ld	s6,88(a1)
ffffffd6002001b4:	0505ba83          	ld	s5,80(a1)
ffffffd6002001b8:	0485ba03          	ld	s4,72(a1)
ffffffd6002001bc:	0405b983          	ld	s3,64(a1)
ffffffd6002001c0:	0385b903          	ld	s2,56(a1)
ffffffd6002001c4:	0305b483          	ld	s1,48(a1)
ffffffd6002001c8:	0285b403          	ld	s0,40(a1)
ffffffd6002001cc:	0205b103          	ld	sp,32(a1)
ffffffd6002001d0:	0185b083          	ld	ra,24(a1)
ffffffd6002001d4:	00058213          	mv	tp,a1
ffffffd6002001d8:	00008067          	ret

ffffffd6002001dc <__kthread>:
ffffffd6002001dc:	10016073          	csrsi	sstatus,2
ffffffd6002001e0:	00040093          	mv	ra,s0
ffffffd6002001e4:	00048513          	mv	a0,s1
ffffffd6002001e8:	00008067          	ret

ffffffd6002001ec <kmem_cache_create>:
ffffffd6002001ec:	fd010113          	addi	sp,sp,-48
ffffffd6002001f0:	02113423          	sd	ra,40(sp)
ffffffd6002001f4:	02813023          	sd	s0,32(sp)
ffffffd6002001f8:	00913c23          	sd	s1,24(sp)
ffffffd6002001fc:	01213823          	sd	s2,16(sp)
ffffffd600200200:	01313423          	sd	s3,8(sp)
ffffffd600200204:	00050493          	mv	s1,a0
ffffffd600200208:	00058993          	mv	s3,a1
ffffffd60020020c:	10017973          	csrrci	s2,sstatus,2
ffffffd600200210:	00006417          	auipc	s0,0x6
ffffffd600200214:	df043403          	ld	s0,-528(s0) # ffffffd600206000 <used_caches>
ffffffd600200218:	0080006f          	j	ffffffd600200220 <kmem_cache_create+0x34>
ffffffd60020021c:	00043403          	ld	s0,0(s0)
ffffffd600200220:	00006797          	auipc	a5,0x6
ffffffd600200224:	de078793          	addi	a5,a5,-544 # ffffffd600206000 <used_caches>
ffffffd600200228:	02f40263          	beq	s0,a5,ffffffd60020024c <kmem_cache_create+0x60>
ffffffd60020022c:	01043503          	ld	a0,16(s0)
ffffffd600200230:	fe0506e3          	beqz	a0,ffffffd60020021c <kmem_cache_create+0x30>
ffffffd600200234:	00048593          	mv	a1,s1
ffffffd600200238:	4b8020ef          	jal	ffffffd6002026f0 <strcmp>
ffffffd60020023c:	fe0510e3          	bnez	a0,ffffffd60020021c <kmem_cache_create+0x30>
ffffffd600200240:	00297913          	andi	s2,s2,2
ffffffd600200244:	10092073          	csrs	sstatus,s2
ffffffd600200248:	06c0006f          	j	ffffffd6002002b4 <kmem_cache_create+0xc8>
ffffffd60020024c:	00006797          	auipc	a5,0x6
ffffffd600200250:	dc478793          	addi	a5,a5,-572 # ffffffd600206010 <free_caches>
ffffffd600200254:	0007b703          	ld	a4,0(a5)
ffffffd600200258:	06f70e63          	beq	a4,a5,ffffffd6002002d4 <kmem_cache_create+0xe8>
ffffffd60020025c:	00006417          	auipc	s0,0x6
ffffffd600200260:	db443403          	ld	s0,-588(s0) # ffffffd600206010 <free_caches>
ffffffd600200264:	00843703          	ld	a4,8(s0)
ffffffd600200268:	00043783          	ld	a5,0(s0)
ffffffd60020026c:	00f73023          	sd	a5,0(a4)
ffffffd600200270:	00843703          	ld	a4,8(s0)
ffffffd600200274:	00e7b423          	sd	a4,8(a5)
ffffffd600200278:	00943823          	sd	s1,16(s0)
ffffffd60020027c:	01343c23          	sd	s3,24(s0)
ffffffd600200280:	02040793          	addi	a5,s0,32
ffffffd600200284:	02f43023          	sd	a5,32(s0)
ffffffd600200288:	02f43423          	sd	a5,40(s0)
ffffffd60020028c:	00006797          	auipc	a5,0x6
ffffffd600200290:	d7478793          	addi	a5,a5,-652 # ffffffd600206000 <used_caches>
ffffffd600200294:	0087b703          	ld	a4,8(a5)
ffffffd600200298:	00873023          	sd	s0,0(a4)
ffffffd60020029c:	0087b703          	ld	a4,8(a5)
ffffffd6002002a0:	00e43423          	sd	a4,8(s0)
ffffffd6002002a4:	00f43023          	sd	a5,0(s0)
ffffffd6002002a8:	0087b423          	sd	s0,8(a5)
ffffffd6002002ac:	00297913          	andi	s2,s2,2
ffffffd6002002b0:	10092073          	csrs	sstatus,s2
ffffffd6002002b4:	00040513          	mv	a0,s0
ffffffd6002002b8:	02813083          	ld	ra,40(sp)
ffffffd6002002bc:	02013403          	ld	s0,32(sp)
ffffffd6002002c0:	01813483          	ld	s1,24(sp)
ffffffd6002002c4:	01013903          	ld	s2,16(sp)
ffffffd6002002c8:	00813983          	ld	s3,8(sp)
ffffffd6002002cc:	03010113          	addi	sp,sp,48
ffffffd6002002d0:	00008067          	ret
ffffffd6002002d4:	285000ef          	jal	ffffffd600200d58 <alloc_page>
ffffffd6002002d8:	00000713          	li	a4,0
ffffffd6002002dc:	03c0006f          	j	ffffffd600200318 <kmem_cache_create+0x12c>
ffffffd6002002e0:	00171793          	slli	a5,a4,0x1
ffffffd6002002e4:	00e787b3          	add	a5,a5,a4
ffffffd6002002e8:	00479793          	slli	a5,a5,0x4
ffffffd6002002ec:	00f507b3          	add	a5,a0,a5
ffffffd6002002f0:	0007b823          	sd	zero,16(a5)
ffffffd6002002f4:	00006697          	auipc	a3,0x6
ffffffd6002002f8:	d1c68693          	addi	a3,a3,-740 # ffffffd600206010 <free_caches>
ffffffd6002002fc:	0086b603          	ld	a2,8(a3)
ffffffd600200300:	00f63023          	sd	a5,0(a2)
ffffffd600200304:	0086b603          	ld	a2,8(a3)
ffffffd600200308:	00c7b423          	sd	a2,8(a5)
ffffffd60020030c:	00d7b023          	sd	a3,0(a5)
ffffffd600200310:	00f6b423          	sd	a5,8(a3)
ffffffd600200314:	00170713          	addi	a4,a4,1
ffffffd600200318:	05400793          	li	a5,84
ffffffd60020031c:	fce7f2e3          	bgeu	a5,a4,ffffffd6002002e0 <kmem_cache_create+0xf4>
ffffffd600200320:	f3dff06f          	j	ffffffd60020025c <kmem_cache_create+0x70>

ffffffd600200324 <kmem_cache_alloc>:
ffffffd600200324:	fe010113          	addi	sp,sp,-32
ffffffd600200328:	00113c23          	sd	ra,24(sp)
ffffffd60020032c:	00813823          	sd	s0,16(sp)
ffffffd600200330:	00913423          	sd	s1,8(sp)
ffffffd600200334:	01213023          	sd	s2,0(sp)
ffffffd600200338:	00050413          	mv	s0,a0
ffffffd60020033c:	10017973          	csrrci	s2,sstatus,2
ffffffd600200340:	02050493          	addi	s1,a0,32
ffffffd600200344:	02053783          	ld	a5,32(a0)
ffffffd600200348:	04f48063          	beq	s1,a5,ffffffd600200388 <kmem_cache_alloc+0x64>
ffffffd60020034c:	02043503          	ld	a0,32(s0)
ffffffd600200350:	00853703          	ld	a4,8(a0)
ffffffd600200354:	00053783          	ld	a5,0(a0)
ffffffd600200358:	00f73023          	sd	a5,0(a4)
ffffffd60020035c:	00853703          	ld	a4,8(a0)
ffffffd600200360:	00e7b423          	sd	a4,8(a5)
ffffffd600200364:	01050513          	addi	a0,a0,16
ffffffd600200368:	00297913          	andi	s2,s2,2
ffffffd60020036c:	10092073          	csrs	sstatus,s2
ffffffd600200370:	01813083          	ld	ra,24(sp)
ffffffd600200374:	01013403          	ld	s0,16(sp)
ffffffd600200378:	00813483          	ld	s1,8(sp)
ffffffd60020037c:	00013903          	ld	s2,0(sp)
ffffffd600200380:	02010113          	addi	sp,sp,32
ffffffd600200384:	00008067          	ret
ffffffd600200388:	1d1000ef          	jal	ffffffd600200d58 <alloc_page>
ffffffd60020038c:	01843583          	ld	a1,24(s0)
ffffffd600200390:	01058593          	addi	a1,a1,16
ffffffd600200394:	00001637          	lui	a2,0x1
ffffffd600200398:	02b65633          	divu	a2,a2,a1
ffffffd60020039c:	00000713          	li	a4,0
ffffffd6002003a0:	0280006f          	j	ffffffd6002003c8 <kmem_cache_alloc+0xa4>
ffffffd6002003a4:	02b707b3          	mul	a5,a4,a1
ffffffd6002003a8:	00f507b3          	add	a5,a0,a5
ffffffd6002003ac:	02843683          	ld	a3,40(s0)
ffffffd6002003b0:	00f6b023          	sd	a5,0(a3)
ffffffd6002003b4:	02843683          	ld	a3,40(s0)
ffffffd6002003b8:	00d7b423          	sd	a3,8(a5)
ffffffd6002003bc:	0097b023          	sd	s1,0(a5)
ffffffd6002003c0:	02f43423          	sd	a5,40(s0)
ffffffd6002003c4:	00170713          	addi	a4,a4,1
ffffffd6002003c8:	fcc76ee3          	bltu	a4,a2,ffffffd6002003a4 <kmem_cache_alloc+0x80>
ffffffd6002003cc:	f81ff06f          	j	ffffffd60020034c <kmem_cache_alloc+0x28>

ffffffd6002003d0 <kmem_cache_free>:
ffffffd6002003d0:	fe010113          	addi	sp,sp,-32
ffffffd6002003d4:	00113c23          	sd	ra,24(sp)
ffffffd6002003d8:	00813823          	sd	s0,16(sp)
ffffffd6002003dc:	00913423          	sd	s1,8(sp)
ffffffd6002003e0:	01213023          	sd	s2,0(sp)
ffffffd6002003e4:	00050493          	mv	s1,a0
ffffffd6002003e8:	00058413          	mv	s0,a1
ffffffd6002003ec:	10017973          	csrrci	s2,sstatus,2
ffffffd6002003f0:	01853603          	ld	a2,24(a0)
ffffffd6002003f4:	00000593          	li	a1,0
ffffffd6002003f8:	00040513          	mv	a0,s0
ffffffd6002003fc:	070020ef          	jal	ffffffd60020246c <memset>
ffffffd600200400:	ff040793          	addi	a5,s0,-16
ffffffd600200404:	02048693          	addi	a3,s1,32
ffffffd600200408:	0204b703          	ld	a4,32(s1)
ffffffd60020040c:	fee43823          	sd	a4,-16(s0)
ffffffd600200410:	00f73423          	sd	a5,8(a4)
ffffffd600200414:	02f4b023          	sd	a5,32(s1)
ffffffd600200418:	fed43c23          	sd	a3,-8(s0)
ffffffd60020041c:	00297913          	andi	s2,s2,2
ffffffd600200420:	10092073          	csrs	sstatus,s2
ffffffd600200424:	01813083          	ld	ra,24(sp)
ffffffd600200428:	01013403          	ld	s0,16(sp)
ffffffd60020042c:	00813483          	ld	s1,8(sp)
ffffffd600200430:	00013903          	ld	s2,0(sp)
ffffffd600200434:	02010113          	addi	sp,sp,32
ffffffd600200438:	00008067          	ret

ffffffd60020043c <kthread>:
ffffffd60020043c:	fe010113          	addi	sp,sp,-32
ffffffd600200440:	00113c23          	sd	ra,24(sp)
ffffffd600200444:	00813823          	sd	s0,16(sp)
ffffffd600200448:	00913423          	sd	s1,8(sp)
ffffffd60020044c:	00050593          	mv	a1,a0
ffffffd600200450:	01053403          	ld	s0,16(a0)
ffffffd600200454:	01853483          	ld	s1,24(a0)
ffffffd600200458:	00009517          	auipc	a0,0x9
ffffffd60020045c:	ba853503          	ld	a0,-1112(a0) # ffffffd600209000 <kthread_create_info_cache>
ffffffd600200460:	f71ff0ef          	jal	ffffffd6002003d0 <kmem_cache_free>
ffffffd600200464:	00048893          	mv	a7,s1
ffffffd600200468:	00040813          	mv	a6,s0
ffffffd60020046c:	01023783          	ld	a5,16(tp) # 10 <PGSIZE-0xff0>
ffffffd600200470:	00004717          	auipc	a4,0x4
ffffffd600200474:	b9070713          	addi	a4,a4,-1136 # ffffffd600204000 <_srodata>
ffffffd600200478:	00005697          	auipc	a3,0x5
ffffffd60020047c:	f1868693          	addi	a3,a3,-232 # ffffffd600205390 <__func__.2>
ffffffd600200480:	01300613          	li	a2,19
ffffffd600200484:	00004597          	auipc	a1,0x4
ffffffd600200488:	ba458593          	addi	a1,a1,-1116 # ffffffd600204028 <_srodata+0x28>
ffffffd60020048c:	00200513          	li	a0,2
ffffffd600200490:	25c000ef          	jal	ffffffd6002006ec <log_print>
ffffffd600200494:	00048513          	mv	a0,s1
ffffffd600200498:	000400e7          	jalr	s0
ffffffd60020049c:	00050413          	mv	s0,a0
ffffffd6002004a0:	00050813          	mv	a6,a0
ffffffd6002004a4:	01023783          	ld	a5,16(tp) # 10 <PGSIZE-0xff0>
ffffffd6002004a8:	00004717          	auipc	a4,0x4
ffffffd6002004ac:	b9070713          	addi	a4,a4,-1136 # ffffffd600204038 <_srodata+0x38>
ffffffd6002004b0:	00005697          	auipc	a3,0x5
ffffffd6002004b4:	ee068693          	addi	a3,a3,-288 # ffffffd600205390 <__func__.2>
ffffffd6002004b8:	01800613          	li	a2,24
ffffffd6002004bc:	00004597          	auipc	a1,0x4
ffffffd6002004c0:	b6c58593          	addi	a1,a1,-1172 # ffffffd600204028 <_srodata+0x28>
ffffffd6002004c4:	00200513          	li	a0,2
ffffffd6002004c8:	224000ef          	jal	ffffffd6002006ec <log_print>
ffffffd6002004cc:	00040513          	mv	a0,s0
ffffffd6002004d0:	369000ef          	jal	ffffffd600201038 <do_exit>

ffffffd6002004d4 <kthreadd>:
ffffffd6002004d4:	fd010113          	addi	sp,sp,-48
ffffffd6002004d8:	02113423          	sd	ra,40(sp)
ffffffd6002004dc:	02813023          	sd	s0,32(sp)
ffffffd6002004e0:	00913c23          	sd	s1,24(sp)
ffffffd6002004e4:	0140006f          	j	ffffffd6002004f8 <kthreadd+0x24>
ffffffd6002004e8:	0024f493          	andi	s1,s1,2
ffffffd6002004ec:	1004a073          	csrs	sstatus,s1
ffffffd6002004f0:	08023c23          	sd	zero,152(tp) # 98 <PGSIZE-0xf68>
ffffffd6002004f4:	0b8010ef          	jal	ffffffd6002015ac <schedule>
ffffffd6002004f8:	100174f3          	csrrci	s1,sstatus,2
ffffffd6002004fc:	00006797          	auipc	a5,0x6
ffffffd600200500:	b2478793          	addi	a5,a5,-1244 # ffffffd600206020 <kthread_create_list>
ffffffd600200504:	0007b403          	ld	s0,0(a5)
ffffffd600200508:	fef400e3          	beq	s0,a5,ffffffd6002004e8 <kthreadd+0x14>
ffffffd60020050c:	00843703          	ld	a4,8(s0)
ffffffd600200510:	00043783          	ld	a5,0(s0)
ffffffd600200514:	00f73023          	sd	a5,0(a4)
ffffffd600200518:	00843703          	ld	a4,8(s0)
ffffffd60020051c:	00e7b423          	sd	a4,8(a5)
ffffffd600200520:	00040593          	mv	a1,s0
ffffffd600200524:	00000517          	auipc	a0,0x0
ffffffd600200528:	f1850513          	addi	a0,a0,-232 # ffffffd60020043c <kthread>
ffffffd60020052c:	3c9000ef          	jal	ffffffd6002010f4 <kernel_thread>
ffffffd600200530:	01843883          	ld	a7,24(s0)
ffffffd600200534:	01043803          	ld	a6,16(s0)
ffffffd600200538:	01053783          	ld	a5,16(a0)
ffffffd60020053c:	00a13023          	sd	a0,0(sp)
ffffffd600200540:	00004717          	auipc	a4,0x4
ffffffd600200544:	b1870713          	addi	a4,a4,-1256 # ffffffd600204058 <_srodata+0x58>
ffffffd600200548:	00004697          	auipc	a3,0x4
ffffffd60020054c:	1b868693          	addi	a3,a3,440 # ffffffd600204700 <__func__.1>
ffffffd600200550:	02a00613          	li	a2,42
ffffffd600200554:	00004597          	auipc	a1,0x4
ffffffd600200558:	ad458593          	addi	a1,a1,-1324 # ffffffd600204028 <_srodata+0x28>
ffffffd60020055c:	00300513          	li	a0,3
ffffffd600200560:	18c000ef          	jal	ffffffd6002006ec <log_print>
ffffffd600200564:	f99ff06f          	j	ffffffd6002004fc <kthreadd+0x28>

ffffffd600200568 <kthread_create>:
ffffffd600200568:	fe010113          	addi	sp,sp,-32
ffffffd60020056c:	00113c23          	sd	ra,24(sp)
ffffffd600200570:	00813823          	sd	s0,16(sp)
ffffffd600200574:	00913423          	sd	s1,8(sp)
ffffffd600200578:	00050493          	mv	s1,a0
ffffffd60020057c:	00058413          	mv	s0,a1
ffffffd600200580:	00058813          	mv	a6,a1
ffffffd600200584:	00050793          	mv	a5,a0
ffffffd600200588:	00004717          	auipc	a4,0x4
ffffffd60020058c:	b0870713          	addi	a4,a4,-1272 # ffffffd600204090 <_srodata+0x90>
ffffffd600200590:	00004697          	auipc	a3,0x4
ffffffd600200594:	16068693          	addi	a3,a3,352 # ffffffd6002046f0 <__func__.0>
ffffffd600200598:	03800613          	li	a2,56
ffffffd60020059c:	00004597          	auipc	a1,0x4
ffffffd6002005a0:	a8c58593          	addi	a1,a1,-1396 # ffffffd600204028 <_srodata+0x28>
ffffffd6002005a4:	00300513          	li	a0,3
ffffffd6002005a8:	144000ef          	jal	ffffffd6002006ec <log_print>
ffffffd6002005ac:	00009797          	auipc	a5,0x9
ffffffd6002005b0:	a547b783          	ld	a5,-1452(a5) # ffffffd600209000 <kthread_create_info_cache>
ffffffd6002005b4:	04078663          	beqz	a5,ffffffd600200600 <kthread_create+0x98>
ffffffd6002005b8:	00009517          	auipc	a0,0x9
ffffffd6002005bc:	a4853503          	ld	a0,-1464(a0) # ffffffd600209000 <kthread_create_info_cache>
ffffffd6002005c0:	d65ff0ef          	jal	ffffffd600200324 <kmem_cache_alloc>
ffffffd6002005c4:	00953823          	sd	s1,16(a0)
ffffffd6002005c8:	00853c23          	sd	s0,24(a0)
ffffffd6002005cc:	00006797          	auipc	a5,0x6
ffffffd6002005d0:	a5478793          	addi	a5,a5,-1452 # ffffffd600206020 <kthread_create_list>
ffffffd6002005d4:	0087b703          	ld	a4,8(a5)
ffffffd6002005d8:	00a73023          	sd	a0,0(a4)
ffffffd6002005dc:	0087b703          	ld	a4,8(a5)
ffffffd6002005e0:	00e53423          	sd	a4,8(a0)
ffffffd6002005e4:	00f53023          	sd	a5,0(a0)
ffffffd6002005e8:	00a7b423          	sd	a0,8(a5)
ffffffd6002005ec:	01813083          	ld	ra,24(sp)
ffffffd6002005f0:	01013403          	ld	s0,16(sp)
ffffffd6002005f4:	00813483          	ld	s1,8(sp)
ffffffd6002005f8:	02010113          	addi	sp,sp,32
ffffffd6002005fc:	00008067          	ret
ffffffd600200600:	02000593          	li	a1,32
ffffffd600200604:	00004517          	auipc	a0,0x4
ffffffd600200608:	abc50513          	addi	a0,a0,-1348 # ffffffd6002040c0 <_srodata+0xc0>
ffffffd60020060c:	be1ff0ef          	jal	ffffffd6002001ec <kmem_cache_create>
ffffffd600200610:	00009797          	auipc	a5,0x9
ffffffd600200614:	9ea7b823          	sd	a0,-1552(a5) # ffffffd600209000 <kthread_create_info_cache>
ffffffd600200618:	fa1ff06f          	j	ffffffd6002005b8 <kthread_create+0x50>

ffffffd60020061c <get_level_str>:
ffffffd60020061c:	00200793          	li	a5,2
ffffffd600200620:	02f50a63          	beq	a0,a5,ffffffd600200654 <get_level_str+0x38>
ffffffd600200624:	00a7ce63          	blt	a5,a0,ffffffd600200640 <get_level_str+0x24>
ffffffd600200628:	02050c63          	beqz	a0,ffffffd600200660 <get_level_str+0x44>
ffffffd60020062c:	00100793          	li	a5,1
ffffffd600200630:	02f51e63          	bne	a0,a5,ffffffd60020066c <get_level_str+0x50>
ffffffd600200634:	00004517          	auipc	a0,0x4
ffffffd600200638:	aac50513          	addi	a0,a0,-1364 # ffffffd6002040e0 <_srodata+0xe0>
ffffffd60020063c:	00008067          	ret
ffffffd600200640:	00300793          	li	a5,3
ffffffd600200644:	02f51a63          	bne	a0,a5,ffffffd600200678 <get_level_str+0x5c>
ffffffd600200648:	00004517          	auipc	a0,0x4
ffffffd60020064c:	aa850513          	addi	a0,a0,-1368 # ffffffd6002040f0 <_srodata+0xf0>
ffffffd600200650:	00008067          	ret
ffffffd600200654:	00004517          	auipc	a0,0x4
ffffffd600200658:	a9450513          	addi	a0,a0,-1388 # ffffffd6002040e8 <_srodata+0xe8>
ffffffd60020065c:	00008067          	ret
ffffffd600200660:	00004517          	auipc	a0,0x4
ffffffd600200664:	a7850513          	addi	a0,a0,-1416 # ffffffd6002040d8 <_srodata+0xd8>
ffffffd600200668:	00008067          	ret
ffffffd60020066c:	00004517          	auipc	a0,0x4
ffffffd600200670:	a8c50513          	addi	a0,a0,-1396 # ffffffd6002040f8 <_srodata+0xf8>
ffffffd600200674:	00008067          	ret
ffffffd600200678:	00004517          	auipc	a0,0x4
ffffffd60020067c:	a8050513          	addi	a0,a0,-1408 # ffffffd6002040f8 <_srodata+0xf8>
ffffffd600200680:	00008067          	ret

ffffffd600200684 <get_color>:
ffffffd600200684:	00200793          	li	a5,2
ffffffd600200688:	02f50a63          	beq	a0,a5,ffffffd6002006bc <get_color+0x38>
ffffffd60020068c:	00a7ce63          	blt	a5,a0,ffffffd6002006a8 <get_color+0x24>
ffffffd600200690:	02050c63          	beqz	a0,ffffffd6002006c8 <get_color+0x44>
ffffffd600200694:	00100793          	li	a5,1
ffffffd600200698:	02f51e63          	bne	a0,a5,ffffffd6002006d4 <get_color+0x50>
ffffffd60020069c:	00004517          	auipc	a0,0x4
ffffffd6002006a0:	a6c50513          	addi	a0,a0,-1428 # ffffffd600204108 <_srodata+0x108>
ffffffd6002006a4:	00008067          	ret
ffffffd6002006a8:	00300793          	li	a5,3
ffffffd6002006ac:	02f51a63          	bne	a0,a5,ffffffd6002006e0 <get_color+0x5c>
ffffffd6002006b0:	00004517          	auipc	a0,0x4
ffffffd6002006b4:	a6850513          	addi	a0,a0,-1432 # ffffffd600204118 <_srodata+0x118>
ffffffd6002006b8:	00008067          	ret
ffffffd6002006bc:	00004517          	auipc	a0,0x4
ffffffd6002006c0:	a5450513          	addi	a0,a0,-1452 # ffffffd600204110 <_srodata+0x110>
ffffffd6002006c4:	00008067          	ret
ffffffd6002006c8:	00004517          	auipc	a0,0x4
ffffffd6002006cc:	a3850513          	addi	a0,a0,-1480 # ffffffd600204100 <_srodata+0x100>
ffffffd6002006d0:	00008067          	ret
ffffffd6002006d4:	00004517          	auipc	a0,0x4
ffffffd6002006d8:	c2450513          	addi	a0,a0,-988 # ffffffd6002042f8 <_srodata+0x2f8>
ffffffd6002006dc:	00008067          	ret
ffffffd6002006e0:	00004517          	auipc	a0,0x4
ffffffd6002006e4:	c1850513          	addi	a0,a0,-1000 # ffffffd6002042f8 <_srodata+0x2f8>
ffffffd6002006e8:	00008067          	ret

ffffffd6002006ec <log_print>:
ffffffd6002006ec:	b8010113          	addi	sp,sp,-1152
ffffffd6002006f0:	44113c23          	sd	ra,1112(sp)
ffffffd6002006f4:	46f13423          	sd	a5,1128(sp)
ffffffd6002006f8:	47013823          	sd	a6,1136(sp)
ffffffd6002006fc:	47113c23          	sd	a7,1144(sp)
ffffffd600200700:	00200793          	li	a5,2
ffffffd600200704:	0ca7c263          	blt	a5,a0,ffffffd6002007c8 <log_print+0xdc>
ffffffd600200708:	44813823          	sd	s0,1104(sp)
ffffffd60020070c:	44913423          	sd	s1,1096(sp)
ffffffd600200710:	45213023          	sd	s2,1088(sp)
ffffffd600200714:	43313c23          	sd	s3,1080(sp)
ffffffd600200718:	43413823          	sd	s4,1072(sp)
ffffffd60020071c:	43513423          	sd	s5,1064(sp)
ffffffd600200720:	00050413          	mv	s0,a0
ffffffd600200724:	00058493          	mv	s1,a1
ffffffd600200728:	00060913          	mv	s2,a2
ffffffd60020072c:	00068993          	mv	s3,a3
ffffffd600200730:	00070a13          	mv	s4,a4
ffffffd600200734:	ee9ff0ef          	jal	ffffffd60020061c <get_level_str>
ffffffd600200738:	00050a93          	mv	s5,a0
ffffffd60020073c:	00040513          	mv	a0,s0
ffffffd600200740:	f45ff0ef          	jal	ffffffd600200684 <get_color>
ffffffd600200744:	00050693          	mv	a3,a0
ffffffd600200748:	08020663          	beqz	tp,ffffffd6002007d4 <log_print+0xe8>
ffffffd60020074c:	01023783          	ld	a5,16(tp) # 10 <PGSIZE-0xff0>
ffffffd600200750:	00d13423          	sd	a3,8(sp)
ffffffd600200754:	01313023          	sd	s3,0(sp)
ffffffd600200758:	00090893          	mv	a7,s2
ffffffd60020075c:	00048813          	mv	a6,s1
ffffffd600200760:	000a8713          	mv	a4,s5
ffffffd600200764:	00004617          	auipc	a2,0x4
ffffffd600200768:	9bc60613          	addi	a2,a2,-1604 # ffffffd600204120 <_srodata+0x120>
ffffffd60020076c:	40000593          	li	a1,1024
ffffffd600200770:	02010513          	addi	a0,sp,32
ffffffd600200774:	77d020ef          	jal	ffffffd6002036f0 <snprintf>
ffffffd600200778:	3ff00793          	li	a5,1023
ffffffd60020077c:	06a7e063          	bltu	a5,a0,ffffffd6002007dc <log_print+0xf0>
ffffffd600200780:	46810693          	addi	a3,sp,1128
ffffffd600200784:	00d13c23          	sd	a3,24(sp)
ffffffd600200788:	02010413          	addi	s0,sp,32
ffffffd60020078c:	000a0613          	mv	a2,s4
ffffffd600200790:	40000593          	li	a1,1024
ffffffd600200794:	40a585b3          	sub	a1,a1,a0
ffffffd600200798:	00a40533          	add	a0,s0,a0
ffffffd60020079c:	6cd020ef          	jal	ffffffd600203668 <vsnprintf>
ffffffd6002007a0:	00040593          	mv	a1,s0
ffffffd6002007a4:	00004517          	auipc	a0,0x4
ffffffd6002007a8:	9c450513          	addi	a0,a0,-1596 # ffffffd600204168 <_srodata+0x168>
ffffffd6002007ac:	62c000ef          	jal	ffffffd600200dd8 <printk>
ffffffd6002007b0:	45013403          	ld	s0,1104(sp)
ffffffd6002007b4:	44813483          	ld	s1,1096(sp)
ffffffd6002007b8:	44013903          	ld	s2,1088(sp)
ffffffd6002007bc:	43813983          	ld	s3,1080(sp)
ffffffd6002007c0:	43013a03          	ld	s4,1072(sp)
ffffffd6002007c4:	42813a83          	ld	s5,1064(sp)
ffffffd6002007c8:	45813083          	ld	ra,1112(sp)
ffffffd6002007cc:	48010113          	addi	sp,sp,1152
ffffffd6002007d0:	00008067          	ret
ffffffd6002007d4:	00000793          	li	a5,0
ffffffd6002007d8:	f79ff06f          	j	ffffffd600200750 <log_print+0x64>
ffffffd6002007dc:	00004517          	auipc	a0,0x4
ffffffd6002007e0:	97450513          	addi	a0,a0,-1676 # ffffffd600204150 <_srodata+0x150>
ffffffd6002007e4:	5f4000ef          	jal	ffffffd600200dd8 <printk>
ffffffd6002007e8:	45013403          	ld	s0,1104(sp)
ffffffd6002007ec:	44813483          	ld	s1,1096(sp)
ffffffd6002007f0:	44013903          	ld	s2,1088(sp)
ffffffd6002007f4:	43813983          	ld	s3,1080(sp)
ffffffd6002007f8:	43013a03          	ld	s4,1072(sp)
ffffffd6002007fc:	42813a83          	ld	s5,1064(sp)
ffffffd600200800:	fc9ff06f          	j	ffffffd6002007c8 <log_print+0xdc>

ffffffd600200804 <start_kernel>:
ffffffd600200804:	f8010113          	addi	sp,sp,-128
ffffffd600200808:	06113c23          	sd	ra,120(sp)
ffffffd60020080c:	06813823          	sd	s0,112(sp)
ffffffd600200810:	00004517          	auipc	a0,0x4
ffffffd600200814:	96050513          	addi	a0,a0,-1696 # ffffffd600204170 <_srodata+0x170>
ffffffd600200818:	5c0000ef          	jal	ffffffd600200dd8 <printk>
ffffffd60020081c:	175000ef          	jal	ffffffd600201190 <sbi_get_spec_version>
ffffffd600200820:	00a13823          	sd	a0,16(sp)
ffffffd600200824:	00b13c23          	sd	a1,24(sp)
ffffffd600200828:	00004517          	auipc	a0,0x4
ffffffd60020082c:	96050513          	addi	a0,a0,-1696 # ffffffd600204188 <_srodata+0x188>
ffffffd600200830:	5a8000ef          	jal	ffffffd600200dd8 <printk>
ffffffd600200834:	19d000ef          	jal	ffffffd6002011d0 <sbi_get_impl_id>
ffffffd600200838:	02a13023          	sd	a0,32(sp)
ffffffd60020083c:	02b13423          	sd	a1,40(sp)
ffffffd600200840:	00004517          	auipc	a0,0x4
ffffffd600200844:	96850513          	addi	a0,a0,-1688 # ffffffd6002041a8 <_srodata+0x1a8>
ffffffd600200848:	590000ef          	jal	ffffffd600200dd8 <printk>
ffffffd60020084c:	1c5000ef          	jal	ffffffd600201210 <sbi_get_impl_version>
ffffffd600200850:	02a13823          	sd	a0,48(sp)
ffffffd600200854:	02b13c23          	sd	a1,56(sp)
ffffffd600200858:	00004517          	auipc	a0,0x4
ffffffd60020085c:	96850513          	addi	a0,a0,-1688 # ffffffd6002041c0 <_srodata+0x1c0>
ffffffd600200860:	578000ef          	jal	ffffffd600200dd8 <printk>
ffffffd600200864:	22d000ef          	jal	ffffffd600201290 <sbi_get_mvendorid>
ffffffd600200868:	04a13023          	sd	a0,64(sp)
ffffffd60020086c:	04b13423          	sd	a1,72(sp)
ffffffd600200870:	00004517          	auipc	a0,0x4
ffffffd600200874:	97050513          	addi	a0,a0,-1680 # ffffffd6002041e0 <_srodata+0x1e0>
ffffffd600200878:	560000ef          	jal	ffffffd600200dd8 <printk>
ffffffd60020087c:	255000ef          	jal	ffffffd6002012d0 <sbi_get_marchid>
ffffffd600200880:	04a13823          	sd	a0,80(sp)
ffffffd600200884:	04b13c23          	sd	a1,88(sp)
ffffffd600200888:	00004517          	auipc	a0,0x4
ffffffd60020088c:	97850513          	addi	a0,a0,-1672 # ffffffd600204200 <_srodata+0x200>
ffffffd600200890:	548000ef          	jal	ffffffd600200dd8 <printk>
ffffffd600200894:	27d000ef          	jal	ffffffd600201310 <sbi_get_mimpid>
ffffffd600200898:	06a13023          	sd	a0,96(sp)
ffffffd60020089c:	06b13423          	sd	a1,104(sp)
ffffffd6002008a0:	00004517          	auipc	a0,0x4
ffffffd6002008a4:	98050513          	addi	a0,a0,-1664 # ffffffd600204220 <_srodata+0x220>
ffffffd6002008a8:	530000ef          	jal	ffffffd600200dd8 <printk>
ffffffd6002008ac:	100025f3          	csrr	a1,sstatus
ffffffd6002008b0:	00004517          	auipc	a0,0x4
ffffffd6002008b4:	99050513          	addi	a0,a0,-1648 # ffffffd600204240 <_srodata+0x240>
ffffffd6002008b8:	520000ef          	jal	ffffffd600200dd8 <printk>
ffffffd6002008bc:	104025f3          	csrr	a1,sie
ffffffd6002008c0:	00004517          	auipc	a0,0x4
ffffffd6002008c4:	99050513          	addi	a0,a0,-1648 # ffffffd600204250 <_srodata+0x250>
ffffffd6002008c8:	510000ef          	jal	ffffffd600200dd8 <printk>
ffffffd6002008cc:	144025f3          	csrr	a1,sip
ffffffd6002008d0:	00004517          	auipc	a0,0x4
ffffffd6002008d4:	99050513          	addi	a0,a0,-1648 # ffffffd600204260 <_srodata+0x260>
ffffffd6002008d8:	500000ef          	jal	ffffffd600200dd8 <printk>
ffffffd6002008dc:	10415073          	csrwi	sie,2
ffffffd6002008e0:	10016073          	csrsi	sstatus,2
ffffffd6002008e4:	14416073          	csrsi	sip,2
ffffffd6002008e8:	5b0010ef          	jal	ffffffd600201e98 <clock>
ffffffd6002008ec:	00050413          	mv	s0,a0
ffffffd6002008f0:	00013423          	sd	zero,8(sp)
ffffffd6002008f4:	0100006f          	j	ffffffd600200904 <start_kernel+0x100>
ffffffd6002008f8:	00813783          	ld	a5,8(sp)
ffffffd6002008fc:	00178793          	addi	a5,a5,1
ffffffd600200900:	00f13423          	sd	a5,8(sp)
ffffffd600200904:	00813703          	ld	a4,8(sp)
ffffffd600200908:	000027b7          	lui	a5,0x2
ffffffd60020090c:	70f78793          	addi	a5,a5,1807 # 270f <PGSIZE+0x170f>
ffffffd600200910:	fee7f4e3          	bgeu	a5,a4,ffffffd6002008f8 <start_kernel+0xf4>
ffffffd600200914:	584010ef          	jal	ffffffd600201e98 <clock>
ffffffd600200918:	408506b3          	sub	a3,a0,s0
ffffffd60020091c:	000d87b7          	lui	a5,0xd8
ffffffd600200920:	b6378793          	addi	a5,a5,-1181 # d7b63 <PGSIZE+0xd6b63>
ffffffd600200924:	00c79793          	slli	a5,a5,0xc
ffffffd600200928:	4db78793          	addi	a5,a5,1243
ffffffd60020092c:	431be637          	lui	a2,0x431be
ffffffd600200930:	e8260613          	addi	a2,a2,-382 # 431bde82 <PHY_SIZE+0x3b1bde82>
ffffffd600200934:	02061613          	slli	a2,a2,0x20
ffffffd600200938:	00f60633          	add	a2,a2,a5
ffffffd60020093c:	02c6b633          	mulhu	a2,a3,a2
ffffffd600200940:	01265613          	srli	a2,a2,0x12
ffffffd600200944:	000025b7          	lui	a1,0x2
ffffffd600200948:	71058593          	addi	a1,a1,1808 # 2710 <PGSIZE+0x1710>
ffffffd60020094c:	00004517          	auipc	a0,0x4
ffffffd600200950:	92450513          	addi	a0,a0,-1756 # ffffffd600204270 <_srodata+0x270>
ffffffd600200954:	484000ef          	jal	ffffffd600200dd8 <printk>
ffffffd600200958:	00000593          	li	a1,0
ffffffd60020095c:	00000517          	auipc	a0,0x0
ffffffd600200960:	b7850513          	addi	a0,a0,-1160 # ffffffd6002004d4 <kthreadd>
ffffffd600200964:	790000ef          	jal	ffffffd6002010f4 <kernel_thread>
ffffffd600200968:	00000593          	li	a1,0
ffffffd60020096c:	00001517          	auipc	a0,0x1
ffffffd600200970:	20450513          	addi	a0,a0,516 # ffffffd600201b70 <test_sched>
ffffffd600200974:	bf5ff0ef          	jal	ffffffd600200568 <kthread_create>
ffffffd600200978:	02000793          	li	a5,32
ffffffd60020097c:	1047a073          	csrs	sie,a5
ffffffd600200980:	00000513          	li	a0,0
ffffffd600200984:	1cd000ef          	jal	ffffffd600201350 <sbi_set_timer>
ffffffd600200988:	00000513          	li	a0,0
ffffffd60020098c:	6ac000ef          	jal	ffffffd600201038 <do_exit>

ffffffd600200990 <fixsize>:
ffffffd600200990:	fff50513          	addi	a0,a0,-1
ffffffd600200994:	00155793          	srli	a5,a0,0x1
ffffffd600200998:	00a7e7b3          	or	a5,a5,a0
ffffffd60020099c:	0027d713          	srli	a4,a5,0x2
ffffffd6002009a0:	00f76733          	or	a4,a4,a5
ffffffd6002009a4:	00475793          	srli	a5,a4,0x4
ffffffd6002009a8:	00e7e7b3          	or	a5,a5,a4
ffffffd6002009ac:	0087d713          	srli	a4,a5,0x8
ffffffd6002009b0:	00f76733          	or	a4,a4,a5
ffffffd6002009b4:	01075793          	srli	a5,a4,0x10
ffffffd6002009b8:	00e7e7b3          	or	a5,a5,a4
ffffffd6002009bc:	0207d513          	srli	a0,a5,0x20
ffffffd6002009c0:	00f56533          	or	a0,a0,a5
ffffffd6002009c4:	00150513          	addi	a0,a0,1
ffffffd6002009c8:	00008067          	ret

ffffffd6002009cc <buddy_free>:
ffffffd6002009cc:	10017873          	csrrci	a6,sstatus,2
ffffffd6002009d0:	00351713          	slli	a4,a0,0x3
ffffffd6002009d4:	00008797          	auipc	a5,0x8
ffffffd6002009d8:	65c7b783          	ld	a5,1628(a5) # ffffffd600209030 <buddy+0x8>
ffffffd6002009dc:	00e787b3          	add	a5,a5,a4
ffffffd6002009e0:	0007b783          	ld	a5,0(a5)
ffffffd6002009e4:	04079463          	bnez	a5,ffffffd600200a2c <buddy_free+0x60>
ffffffd6002009e8:	00008797          	auipc	a5,0x8
ffffffd6002009ec:	6507b783          	ld	a5,1616(a5) # ffffffd600209038 <buddy+0x10>
ffffffd6002009f0:	00a787b3          	add	a5,a5,a0
ffffffd6002009f4:	fff78793          	addi	a5,a5,-1
ffffffd6002009f8:	00100693          	li	a3,1
ffffffd6002009fc:	00008617          	auipc	a2,0x8
ffffffd600200a00:	62c63603          	ld	a2,1580(a2) # ffffffd600209028 <buddy>
ffffffd600200a04:	00379713          	slli	a4,a5,0x3
ffffffd600200a08:	00e60733          	add	a4,a2,a4
ffffffd600200a0c:	00073583          	ld	a1,0(a4)
ffffffd600200a10:	02058463          	beqz	a1,ffffffd600200a38 <buddy_free+0x6c>
ffffffd600200a14:	00169693          	slli	a3,a3,0x1
ffffffd600200a18:	02078063          	beqz	a5,ffffffd600200a38 <buddy_free+0x6c>
ffffffd600200a1c:	00178793          	addi	a5,a5,1
ffffffd600200a20:	0017d793          	srli	a5,a5,0x1
ffffffd600200a24:	fff78793          	addi	a5,a5,-1
ffffffd600200a28:	fd5ff06f          	j	ffffffd6002009fc <buddy_free+0x30>
ffffffd600200a2c:	00287813          	andi	a6,a6,2
ffffffd600200a30:	10082073          	csrs	sstatus,a6
ffffffd600200a34:	00008067          	ret
ffffffd600200a38:	00d73023          	sd	a3,0(a4)
ffffffd600200a3c:	0200006f          	j	ffffffd600200a5c <buddy_free+0x90>
ffffffd600200a40:	00379713          	slli	a4,a5,0x3
ffffffd600200a44:	00e60733          	add	a4,a2,a4
ffffffd600200a48:	00d73023          	sd	a3,0(a4)
ffffffd600200a4c:	0100006f          	j	ffffffd600200a5c <buddy_free+0x90>
ffffffd600200a50:	00379713          	slli	a4,a5,0x3
ffffffd600200a54:	00e60733          	add	a4,a2,a4
ffffffd600200a58:	00b73023          	sd	a1,0(a4)
ffffffd600200a5c:	04078263          	beqz	a5,ffffffd600200aa0 <buddy_free+0xd4>
ffffffd600200a60:	00178793          	addi	a5,a5,1
ffffffd600200a64:	0017d713          	srli	a4,a5,0x1
ffffffd600200a68:	fff70793          	addi	a5,a4,-1
ffffffd600200a6c:	00169693          	slli	a3,a3,0x1
ffffffd600200a70:	00471593          	slli	a1,a4,0x4
ffffffd600200a74:	ff858593          	addi	a1,a1,-8
ffffffd600200a78:	00b605b3          	add	a1,a2,a1
ffffffd600200a7c:	0005b583          	ld	a1,0(a1)
ffffffd600200a80:	00471713          	slli	a4,a4,0x4
ffffffd600200a84:	00e60733          	add	a4,a2,a4
ffffffd600200a88:	00073703          	ld	a4,0(a4)
ffffffd600200a8c:	00e58533          	add	a0,a1,a4
ffffffd600200a90:	fad508e3          	beq	a0,a3,ffffffd600200a40 <buddy_free+0x74>
ffffffd600200a94:	fae5fee3          	bgeu	a1,a4,ffffffd600200a50 <buddy_free+0x84>
ffffffd600200a98:	00070593          	mv	a1,a4
ffffffd600200a9c:	fb5ff06f          	j	ffffffd600200a50 <buddy_free+0x84>
ffffffd600200aa0:	00287813          	andi	a6,a6,2
ffffffd600200aa4:	10082073          	csrs	sstatus,a6
ffffffd600200aa8:	00008067          	ret

ffffffd600200aac <buddy_alloc>:
ffffffd600200aac:	ff010113          	addi	sp,sp,-16
ffffffd600200ab0:	00113423          	sd	ra,8(sp)
ffffffd600200ab4:	00050c63          	beqz	a0,ffffffd600200acc <buddy_alloc+0x20>
ffffffd600200ab8:	fff50793          	addi	a5,a0,-1
ffffffd600200abc:	00a7f7b3          	and	a5,a5,a0
ffffffd600200ac0:	00078863          	beqz	a5,ffffffd600200ad0 <buddy_alloc+0x24>
ffffffd600200ac4:	ecdff0ef          	jal	ffffffd600200990 <fixsize>
ffffffd600200ac8:	0080006f          	j	ffffffd600200ad0 <buddy_alloc+0x24>
ffffffd600200acc:	00100513          	li	a0,1
ffffffd600200ad0:	00008697          	auipc	a3,0x8
ffffffd600200ad4:	5586b683          	ld	a3,1368(a3) # ffffffd600209028 <buddy>
ffffffd600200ad8:	0006b783          	ld	a5,0(a3)
ffffffd600200adc:	00a7ec63          	bltu	a5,a0,ffffffd600200af4 <buddy_alloc+0x48>
ffffffd600200ae0:	00008817          	auipc	a6,0x8
ffffffd600200ae4:	55883803          	ld	a6,1368(a6) # ffffffd600209038 <buddy+0x10>
ffffffd600200ae8:	00080613          	mv	a2,a6
ffffffd600200aec:	00000713          	li	a4,0
ffffffd600200af0:	0440006f          	j	ffffffd600200b34 <buddy_alloc+0x88>
ffffffd600200af4:	080007b7          	lui	a5,0x8000
ffffffd600200af8:	00003717          	auipc	a4,0x3
ffffffd600200afc:	7b070713          	addi	a4,a4,1968 # ffffffd6002042a8 <_srodata+0x2a8>
ffffffd600200b00:	00004697          	auipc	a3,0x4
ffffffd600200b04:	c2068693          	addi	a3,a3,-992 # ffffffd600204720 <__func__.0>
ffffffd600200b08:	06200613          	li	a2,98
ffffffd600200b0c:	00003597          	auipc	a1,0x3
ffffffd600200b10:	7f458593          	addi	a1,a1,2036 # ffffffd600204300 <_srodata+0x300>
ffffffd600200b14:	00000513          	li	a0,0
ffffffd600200b18:	bd5ff0ef          	jal	ffffffd6002006ec <log_print>
ffffffd600200b1c:	00100593          	li	a1,1
ffffffd600200b20:	00000513          	li	a0,0
ffffffd600200b24:	13d000ef          	jal	ffffffd600201460 <sbi_system_reset>
ffffffd600200b28:	00171713          	slli	a4,a4,0x1
ffffffd600200b2c:	00270713          	addi	a4,a4,2
ffffffd600200b30:	00165613          	srli	a2,a2,0x1
ffffffd600200b34:	02c50263          	beq	a0,a2,ffffffd600200b58 <buddy_alloc+0xac>
ffffffd600200b38:	00471793          	slli	a5,a4,0x4
ffffffd600200b3c:	00878793          	addi	a5,a5,8 # 8000008 <PHY_SIZE+0x8>
ffffffd600200b40:	00f687b3          	add	a5,a3,a5
ffffffd600200b44:	0007b783          	ld	a5,0(a5)
ffffffd600200b48:	fea7e0e3          	bltu	a5,a0,ffffffd600200b28 <buddy_alloc+0x7c>
ffffffd600200b4c:	00171713          	slli	a4,a4,0x1
ffffffd600200b50:	00170713          	addi	a4,a4,1
ffffffd600200b54:	fddff06f          	j	ffffffd600200b30 <buddy_alloc+0x84>
ffffffd600200b58:	00371793          	slli	a5,a4,0x3
ffffffd600200b5c:	00f687b3          	add	a5,a3,a5
ffffffd600200b60:	0007b023          	sd	zero,0(a5)
ffffffd600200b64:	00170513          	addi	a0,a4,1
ffffffd600200b68:	02c50533          	mul	a0,a0,a2
ffffffd600200b6c:	41050533          	sub	a0,a0,a6
ffffffd600200b70:	00351613          	slli	a2,a0,0x3
ffffffd600200b74:	00008797          	auipc	a5,0x8
ffffffd600200b78:	4bc7b783          	ld	a5,1212(a5) # ffffffd600209030 <buddy+0x8>
ffffffd600200b7c:	00c787b3          	add	a5,a5,a2
ffffffd600200b80:	00100613          	li	a2,1
ffffffd600200b84:	00c7b023          	sd	a2,0(a5)
ffffffd600200b88:	0100006f          	j	ffffffd600200b98 <buddy_alloc+0xec>
ffffffd600200b8c:	00371793          	slli	a5,a4,0x3
ffffffd600200b90:	00f687b3          	add	a5,a3,a5
ffffffd600200b94:	00c7b023          	sd	a2,0(a5)
ffffffd600200b98:	02070c63          	beqz	a4,ffffffd600200bd0 <buddy_alloc+0x124>
ffffffd600200b9c:	00170793          	addi	a5,a4,1
ffffffd600200ba0:	0017d793          	srli	a5,a5,0x1
ffffffd600200ba4:	fff78713          	addi	a4,a5,-1
ffffffd600200ba8:	00479613          	slli	a2,a5,0x4
ffffffd600200bac:	ff860613          	addi	a2,a2,-8
ffffffd600200bb0:	00c68633          	add	a2,a3,a2
ffffffd600200bb4:	00479793          	slli	a5,a5,0x4
ffffffd600200bb8:	00f687b3          	add	a5,a3,a5
ffffffd600200bbc:	0007b783          	ld	a5,0(a5)
ffffffd600200bc0:	00063603          	ld	a2,0(a2)
ffffffd600200bc4:	fcf674e3          	bgeu	a2,a5,ffffffd600200b8c <buddy_alloc+0xe0>
ffffffd600200bc8:	00078613          	mv	a2,a5
ffffffd600200bcc:	fc1ff06f          	j	ffffffd600200b8c <buddy_alloc+0xe0>
ffffffd600200bd0:	00813083          	ld	ra,8(sp)
ffffffd600200bd4:	01010113          	addi	sp,sp,16
ffffffd600200bd8:	00008067          	ret

ffffffd600200bdc <mm_init>:
ffffffd600200bdc:	fe010113          	addi	sp,sp,-32
ffffffd600200be0:	00113c23          	sd	ra,24(sp)
ffffffd600200be4:	00813823          	sd	s0,16(sp)
ffffffd600200be8:	00913423          	sd	s1,8(sp)
ffffffd600200bec:	00003717          	auipc	a4,0x3
ffffffd600200bf0:	71c70713          	addi	a4,a4,1820 # ffffffd600204308 <_srodata+0x308>
ffffffd600200bf4:	00004697          	auipc	a3,0x4
ffffffd600200bf8:	b1c68693          	addi	a3,a3,-1252 # ffffffd600204710 <__func__.1>
ffffffd600200bfc:	08200613          	li	a2,130
ffffffd600200c00:	00003597          	auipc	a1,0x3
ffffffd600200c04:	70058593          	addi	a1,a1,1792 # ffffffd600204300 <_srodata+0x300>
ffffffd600200c08:	00200513          	li	a0,2
ffffffd600200c0c:	ae1ff0ef          	jal	ffffffd6002006ec <log_print>
ffffffd600200c10:	00008417          	auipc	s0,0x8
ffffffd600200c14:	41840413          	addi	s0,s0,1048 # ffffffd600209028 <buddy>
ffffffd600200c18:	000087b7          	lui	a5,0x8
ffffffd600200c1c:	00f43823          	sd	a5,16(s0)
ffffffd600200c20:	00006497          	auipc	s1,0x6
ffffffd600200c24:	3e048493          	addi	s1,s1,992 # ffffffd600207000 <free_page_start>
ffffffd600200c28:	0004b503          	ld	a0,0(s1)
ffffffd600200c2c:	00a43023          	sd	a0,0(s0)
ffffffd600200c30:	000807b7          	lui	a5,0x80
ffffffd600200c34:	00f507b3          	add	a5,a0,a5
ffffffd600200c38:	00f4b023          	sd	a5,0(s1)
ffffffd600200c3c:	00080637          	lui	a2,0x80
ffffffd600200c40:	00000593          	li	a1,0
ffffffd600200c44:	029010ef          	jal	ffffffd60020246c <memset>
ffffffd600200c48:	0004b503          	ld	a0,0(s1)
ffffffd600200c4c:	00a43423          	sd	a0,8(s0)
ffffffd600200c50:	01043603          	ld	a2,16(s0)
ffffffd600200c54:	00361613          	slli	a2,a2,0x3
ffffffd600200c58:	00c507b3          	add	a5,a0,a2
ffffffd600200c5c:	00f4b023          	sd	a5,0(s1)
ffffffd600200c60:	00000593          	li	a1,0
ffffffd600200c64:	009010ef          	jal	ffffffd60020246c <memset>
ffffffd600200c68:	01043583          	ld	a1,16(s0)
ffffffd600200c6c:	00159593          	slli	a1,a1,0x1
ffffffd600200c70:	00058613          	mv	a2,a1
ffffffd600200c74:	00000793          	li	a5,0
ffffffd600200c78:	01c0006f          	j	ffffffd600200c94 <mm_init+0xb8>
ffffffd600200c7c:	00379793          	slli	a5,a5,0x3
ffffffd600200c80:	00008717          	auipc	a4,0x8
ffffffd600200c84:	3a873703          	ld	a4,936(a4) # ffffffd600209028 <buddy>
ffffffd600200c88:	00f707b3          	add	a5,a4,a5
ffffffd600200c8c:	00c7b023          	sd	a2,0(a5) # 80000 <PGSIZE+0x7f000>
ffffffd600200c90:	00068793          	mv	a5,a3
ffffffd600200c94:	fff58713          	addi	a4,a1,-1
ffffffd600200c98:	00e7fc63          	bgeu	a5,a4,ffffffd600200cb0 <mm_init+0xd4>
ffffffd600200c9c:	00178693          	addi	a3,a5,1
ffffffd600200ca0:	00f6f733          	and	a4,a3,a5
ffffffd600200ca4:	fc071ce3          	bnez	a4,ffffffd600200c7c <mm_init+0xa0>
ffffffd600200ca8:	00165613          	srli	a2,a2,0x1
ffffffd600200cac:	fd1ff06f          	j	ffffffd600200c7c <mm_init+0xa0>
ffffffd600200cb0:	00006417          	auipc	s0,0x6
ffffffd600200cb4:	35043403          	ld	s0,848(s0) # ffffffd600207000 <free_page_start>
ffffffd600200cb8:	01500793          	li	a5,21
ffffffd600200cbc:	02179793          	slli	a5,a5,0x21
ffffffd600200cc0:	00f40433          	add	s0,s0,a5
ffffffd600200cc4:	00c45413          	srli	s0,s0,0xc
ffffffd600200cc8:	0100006f          	j	ffffffd600200cd8 <mm_init+0xfc>
ffffffd600200ccc:	00100513          	li	a0,1
ffffffd600200cd0:	dddff0ef          	jal	ffffffd600200aac <buddy_alloc>
ffffffd600200cd4:	fff40413          	addi	s0,s0,-1
ffffffd600200cd8:	fe041ae3          	bnez	s0,ffffffd600200ccc <mm_init+0xf0>
ffffffd600200cdc:	00008797          	auipc	a5,0x8
ffffffd600200ce0:	35c7b783          	ld	a5,860(a5) # ffffffd600209038 <buddy+0x10>
ffffffd600200ce4:	00003717          	auipc	a4,0x3
ffffffd600200ce8:	63c70713          	addi	a4,a4,1596 # ffffffd600204320 <_srodata+0x320>
ffffffd600200cec:	00004697          	auipc	a3,0x4
ffffffd600200cf0:	a2468693          	addi	a3,a3,-1500 # ffffffd600204710 <__func__.1>
ffffffd600200cf4:	09f00613          	li	a2,159
ffffffd600200cf8:	00003597          	auipc	a1,0x3
ffffffd600200cfc:	60858593          	addi	a1,a1,1544 # ffffffd600204300 <_srodata+0x300>
ffffffd600200d00:	00200513          	li	a0,2
ffffffd600200d04:	9e9ff0ef          	jal	ffffffd6002006ec <log_print>
ffffffd600200d08:	01813083          	ld	ra,24(sp)
ffffffd600200d0c:	01013403          	ld	s0,16(sp)
ffffffd600200d10:	00813483          	ld	s1,8(sp)
ffffffd600200d14:	02010113          	addi	sp,sp,32
ffffffd600200d18:	00008067          	ret

ffffffd600200d1c <alloc_pages>:
ffffffd600200d1c:	ff010113          	addi	sp,sp,-16
ffffffd600200d20:	00113423          	sd	ra,8(sp)
ffffffd600200d24:	00813023          	sd	s0,0(sp)
ffffffd600200d28:	10017473          	csrrci	s0,sstatus,2
ffffffd600200d2c:	d81ff0ef          	jal	ffffffd600200aac <buddy_alloc>
ffffffd600200d30:	00247413          	andi	s0,s0,2
ffffffd600200d34:	10042073          	csrs	sstatus,s0
ffffffd600200d38:	00c51513          	slli	a0,a0,0xc
ffffffd600200d3c:	feb00793          	li	a5,-21
ffffffd600200d40:	02179793          	slli	a5,a5,0x21
ffffffd600200d44:	00f50533          	add	a0,a0,a5
ffffffd600200d48:	00813083          	ld	ra,8(sp)
ffffffd600200d4c:	00013403          	ld	s0,0(sp)
ffffffd600200d50:	01010113          	addi	sp,sp,16
ffffffd600200d54:	00008067          	ret

ffffffd600200d58 <alloc_page>:
ffffffd600200d58:	ff010113          	addi	sp,sp,-16
ffffffd600200d5c:	00113423          	sd	ra,8(sp)
ffffffd600200d60:	00100513          	li	a0,1
ffffffd600200d64:	fb9ff0ef          	jal	ffffffd600200d1c <alloc_pages>
ffffffd600200d68:	00813083          	ld	ra,8(sp)
ffffffd600200d6c:	01010113          	addi	sp,sp,16
ffffffd600200d70:	00008067          	ret

ffffffd600200d74 <free_pages>:
ffffffd600200d74:	ff010113          	addi	sp,sp,-16
ffffffd600200d78:	00113423          	sd	ra,8(sp)
ffffffd600200d7c:	01500793          	li	a5,21
ffffffd600200d80:	02179793          	slli	a5,a5,0x21
ffffffd600200d84:	00f50533          	add	a0,a0,a5
ffffffd600200d88:	00c55513          	srli	a0,a0,0xc
ffffffd600200d8c:	c41ff0ef          	jal	ffffffd6002009cc <buddy_free>
ffffffd600200d90:	00813083          	ld	ra,8(sp)
ffffffd600200d94:	01010113          	addi	sp,sp,16
ffffffd600200d98:	00008067          	ret

ffffffd600200d9c <printk_sbi_write>:
ffffffd600200d9c:	ff010113          	addi	sp,sp,-16
ffffffd600200da0:	00113423          	sd	ra,8(sp)
ffffffd600200da4:	00813023          	sd	s0,0(sp)
ffffffd600200da8:	00060413          	mv	s0,a2
ffffffd600200dac:	00000613          	li	a2,0
ffffffd600200db0:	05500793          	li	a5,85
ffffffd600200db4:	01f79793          	slli	a5,a5,0x1f
ffffffd600200db8:	00f585b3          	add	a1,a1,a5
ffffffd600200dbc:	00040513          	mv	a0,s0
ffffffd600200dc0:	5d4000ef          	jal	ffffffd600201394 <sbi_debug_console_write>
ffffffd600200dc4:	0004051b          	sext.w	a0,s0
ffffffd600200dc8:	00813083          	ld	ra,8(sp)
ffffffd600200dcc:	00013403          	ld	s0,0(sp)
ffffffd600200dd0:	01010113          	addi	sp,sp,16
ffffffd600200dd4:	00008067          	ret

ffffffd600200dd8 <printk>:
ffffffd600200dd8:	f8010113          	addi	sp,sp,-128
ffffffd600200ddc:	02113c23          	sd	ra,56(sp)
ffffffd600200de0:	04b13423          	sd	a1,72(sp)
ffffffd600200de4:	04c13823          	sd	a2,80(sp)
ffffffd600200de8:	04d13c23          	sd	a3,88(sp)
ffffffd600200dec:	06e13023          	sd	a4,96(sp)
ffffffd600200df0:	06f13423          	sd	a5,104(sp)
ffffffd600200df4:	07013823          	sd	a6,112(sp)
ffffffd600200df8:	07113c23          	sd	a7,120(sp)
ffffffd600200dfc:	00013823          	sd	zero,16(sp)
ffffffd600200e00:	00013c23          	sd	zero,24(sp)
ffffffd600200e04:	02013023          	sd	zero,32(sp)
ffffffd600200e08:	02013423          	sd	zero,40(sp)
ffffffd600200e0c:	00000797          	auipc	a5,0x0
ffffffd600200e10:	f9078793          	addi	a5,a5,-112 # ffffffd600200d9c <printk_sbi_write>
ffffffd600200e14:	02f13023          	sd	a5,32(sp)
ffffffd600200e18:	04810613          	addi	a2,sp,72
ffffffd600200e1c:	00c13423          	sd	a2,8(sp)
ffffffd600200e20:	00050593          	mv	a1,a0
ffffffd600200e24:	01010513          	addi	a0,sp,16
ffffffd600200e28:	758020ef          	jal	ffffffd600203580 <vfprintf>
ffffffd600200e2c:	03813083          	ld	ra,56(sp)
ffffffd600200e30:	08010113          	addi	sp,sp,128
ffffffd600200e34:	00008067          	ret

ffffffd600200e38 <create_pid>:
ffffffd600200e38:	00006797          	auipc	a5,0x6
ffffffd600200e3c:	1d078793          	addi	a5,a5,464 # ffffffd600207008 <pm_nr_tasks>
ffffffd600200e40:	0007a503          	lw	a0,0(a5)
ffffffd600200e44:	0015071b          	addiw	a4,a0,1
ffffffd600200e48:	00e7a023          	sw	a4,0(a5)
ffffffd600200e4c:	00008067          	ret

ffffffd600200e50 <task_init>:
ffffffd600200e50:	ff010113          	addi	sp,sp,-16
ffffffd600200e54:	00113423          	sd	ra,8(sp)
ffffffd600200e58:	00813023          	sd	s0,0(sp)
ffffffd600200e5c:	0a800593          	li	a1,168
ffffffd600200e60:	00003517          	auipc	a0,0x3
ffffffd600200e64:	4e850513          	addi	a0,a0,1256 # ffffffd600204348 <_srodata+0x348>
ffffffd600200e68:	b84ff0ef          	jal	ffffffd6002001ec <kmem_cache_create>
ffffffd600200e6c:	00008717          	auipc	a4,0x8
ffffffd600200e70:	18a73e23          	sd	a0,412(a4) # ffffffd600209008 <task_cache>
ffffffd600200e74:	cb0ff0ef          	jal	ffffffd600200324 <kmem_cache_alloc>
ffffffd600200e78:	00050413          	mv	s0,a0
ffffffd600200e7c:	0a800613          	li	a2,168
ffffffd600200e80:	00000593          	li	a1,0
ffffffd600200e84:	5e8010ef          	jal	ffffffd60020246c <memset>
ffffffd600200e88:	ed1ff0ef          	jal	ffffffd600200d58 <alloc_page>
ffffffd600200e8c:	08a43423          	sd	a0,136(s0)
ffffffd600200e90:	08043823          	sd	zero,144(s0)
ffffffd600200e94:	00040213          	mv	tp,s0
ffffffd600200e98:	00005797          	auipc	a5,0x5
ffffffd600200e9c:	19878793          	addi	a5,a5,408 # ffffffd600206030 <task_list>
ffffffd600200ea0:	0007b703          	ld	a4,0(a5)
ffffffd600200ea4:	00e43023          	sd	a4,0(s0)
ffffffd600200ea8:	00873423          	sd	s0,8(a4)
ffffffd600200eac:	0087b023          	sd	s0,0(a5)
ffffffd600200eb0:	00f43423          	sd	a5,8(s0)
ffffffd600200eb4:	00813083          	ld	ra,8(sp)
ffffffd600200eb8:	00013403          	ld	s0,0(sp)
ffffffd600200ebc:	01010113          	addi	sp,sp,16
ffffffd600200ec0:	00008067          	ret

ffffffd600200ec4 <switch_to>:
ffffffd600200ec4:	fe010113          	addi	sp,sp,-32
ffffffd600200ec8:	00113c23          	sd	ra,24(sp)
ffffffd600200ecc:	00813823          	sd	s0,16(sp)
ffffffd600200ed0:	00913423          	sd	s1,8(sp)
ffffffd600200ed4:	00050413          	mv	s0,a0
ffffffd600200ed8:	00020493          	mv	s1,tp
ffffffd600200edc:	01053783          	ld	a5,16(a0)
ffffffd600200ee0:	00003717          	auipc	a4,0x3
ffffffd600200ee4:	47870713          	addi	a4,a4,1144 # ffffffd600204358 <_srodata+0x358>
ffffffd600200ee8:	00004697          	auipc	a3,0x4
ffffffd600200eec:	86868693          	addi	a3,a3,-1944 # ffffffd600204750 <__func__.2>
ffffffd600200ef0:	04400613          	li	a2,68
ffffffd600200ef4:	00003597          	auipc	a1,0x3
ffffffd600200ef8:	47c58593          	addi	a1,a1,1148 # ffffffd600204370 <_srodata+0x370>
ffffffd600200efc:	00300513          	li	a0,3
ffffffd600200f00:	fecff0ef          	jal	ffffffd6002006ec <log_print>
ffffffd600200f04:	00040593          	mv	a1,s0
ffffffd600200f08:	00048513          	mv	a0,s1
ffffffd600200f0c:	a58ff0ef          	jal	ffffffd600200164 <__switch_to>
ffffffd600200f10:	00003717          	auipc	a4,0x3
ffffffd600200f14:	46870713          	addi	a4,a4,1128 # ffffffd600204378 <_srodata+0x378>
ffffffd600200f18:	00004697          	auipc	a3,0x4
ffffffd600200f1c:	83868693          	addi	a3,a3,-1992 # ffffffd600204750 <__func__.2>
ffffffd600200f20:	04600613          	li	a2,70
ffffffd600200f24:	00003597          	auipc	a1,0x3
ffffffd600200f28:	44c58593          	addi	a1,a1,1100 # ffffffd600204370 <_srodata+0x370>
ffffffd600200f2c:	00300513          	li	a0,3
ffffffd600200f30:	fbcff0ef          	jal	ffffffd6002006ec <log_print>
ffffffd600200f34:	01813083          	ld	ra,24(sp)
ffffffd600200f38:	01013403          	ld	s0,16(sp)
ffffffd600200f3c:	00813483          	ld	s1,8(sp)
ffffffd600200f40:	02010113          	addi	sp,sp,32
ffffffd600200f44:	00008067          	ret

ffffffd600200f48 <copy_process>:
ffffffd600200f48:	fe010113          	addi	sp,sp,-32
ffffffd600200f4c:	00113c23          	sd	ra,24(sp)
ffffffd600200f50:	00813823          	sd	s0,16(sp)
ffffffd600200f54:	00913423          	sd	s1,8(sp)
ffffffd600200f58:	00050493          	mv	s1,a0
ffffffd600200f5c:	00008517          	auipc	a0,0x8
ffffffd600200f60:	0ac53503          	ld	a0,172(a0) # ffffffd600209008 <task_cache>
ffffffd600200f64:	bc0ff0ef          	jal	ffffffd600200324 <kmem_cache_alloc>
ffffffd600200f68:	00050413          	mv	s0,a0
ffffffd600200f6c:	08050663          	beqz	a0,ffffffd600200ff8 <copy_process+0xb0>
ffffffd600200f70:	0a048063          	beqz	s1,ffffffd600201010 <copy_process+0xc8>
ffffffd600200f74:	0a800613          	li	a2,168
ffffffd600200f78:	00048593          	mv	a1,s1
ffffffd600200f7c:	7fd000ef          	jal	ffffffd600201f78 <memcpy>
ffffffd600200f80:	dd9ff0ef          	jal	ffffffd600200d58 <alloc_page>
ffffffd600200f84:	00050493          	mv	s1,a0
ffffffd600200f88:	08a43423          	sd	a0,136(s0)
ffffffd600200f8c:	08050a63          	beqz	a0,ffffffd600201020 <copy_process+0xd8>
ffffffd600200f90:	ea9ff0ef          	jal	ffffffd600200e38 <create_pid>
ffffffd600200f94:	00a43823          	sd	a0,16(s0)
ffffffd600200f98:	08043823          	sd	zero,144(s0)
ffffffd600200f9c:	0007a7b7          	lui	a5,0x7a
ffffffd600200fa0:	12078793          	addi	a5,a5,288 # 7a120 <PGSIZE+0x79120>
ffffffd600200fa4:	08f43c23          	sd	a5,152(s0)
ffffffd600200fa8:	02043023          	sd	zero,32(s0)
ffffffd600200fac:	00043c23          	sd	zero,24(s0)
ffffffd600200fb0:	00005797          	auipc	a5,0x5
ffffffd600200fb4:	08078793          	addi	a5,a5,128 # ffffffd600206030 <task_list>
ffffffd600200fb8:	0087b703          	ld	a4,8(a5)
ffffffd600200fbc:	00873023          	sd	s0,0(a4)
ffffffd600200fc0:	0087b703          	ld	a4,8(a5)
ffffffd600200fc4:	00e43423          	sd	a4,8(s0)
ffffffd600200fc8:	00f43023          	sd	a5,0(s0)
ffffffd600200fcc:	0087b423          	sd	s0,8(a5)
ffffffd600200fd0:	01043783          	ld	a5,16(s0)
ffffffd600200fd4:	00003717          	auipc	a4,0x3
ffffffd600200fd8:	3b470713          	addi	a4,a4,948 # ffffffd600204388 <_srodata+0x388>
ffffffd600200fdc:	00003697          	auipc	a3,0x3
ffffffd600200fe0:	76468693          	addi	a3,a3,1892 # ffffffd600204740 <__func__.1>
ffffffd600200fe4:	06a00613          	li	a2,106
ffffffd600200fe8:	00003597          	auipc	a1,0x3
ffffffd600200fec:	38858593          	addi	a1,a1,904 # ffffffd600204370 <_srodata+0x370>
ffffffd600200ff0:	00300513          	li	a0,3
ffffffd600200ff4:	ef8ff0ef          	jal	ffffffd6002006ec <log_print>
ffffffd600200ff8:	00040513          	mv	a0,s0
ffffffd600200ffc:	01813083          	ld	ra,24(sp)
ffffffd600201000:	01013403          	ld	s0,16(sp)
ffffffd600201004:	00813483          	ld	s1,8(sp)
ffffffd600201008:	02010113          	addi	sp,sp,32
ffffffd60020100c:	00008067          	ret
ffffffd600201010:	0a800613          	li	a2,168
ffffffd600201014:	00000593          	li	a1,0
ffffffd600201018:	454010ef          	jal	ffffffd60020246c <memset>
ffffffd60020101c:	f65ff06f          	j	ffffffd600200f80 <copy_process+0x38>
ffffffd600201020:	00040593          	mv	a1,s0
ffffffd600201024:	00008517          	auipc	a0,0x8
ffffffd600201028:	fe453503          	ld	a0,-28(a0) # ffffffd600209008 <task_cache>
ffffffd60020102c:	ba4ff0ef          	jal	ffffffd6002003d0 <kmem_cache_free>
ffffffd600201030:	00048413          	mv	s0,s1
ffffffd600201034:	fc5ff06f          	j	ffffffd600200ff8 <copy_process+0xb0>

ffffffd600201038 <do_exit>:
ffffffd600201038:	ff010113          	addi	sp,sp,-16
ffffffd60020103c:	00113423          	sd	ra,8(sp)
ffffffd600201040:	00400793          	li	a5,4
ffffffd600201044:	08f23823          	sd	a5,144(tp) # 90 <PGSIZE-0xf70>
ffffffd600201048:	564000ef          	jal	ffffffd6002015ac <schedule>

ffffffd60020104c <release_task>:
ffffffd60020104c:	fe010113          	addi	sp,sp,-32
ffffffd600201050:	00113c23          	sd	ra,24(sp)
ffffffd600201054:	00813823          	sd	s0,16(sp)
ffffffd600201058:	00913423          	sd	s1,8(sp)
ffffffd60020105c:	00050413          	mv	s0,a0
ffffffd600201060:	01052483          	lw	s1,16(a0)
ffffffd600201064:	00048793          	mv	a5,s1
ffffffd600201068:	00003717          	auipc	a4,0x3
ffffffd60020106c:	34070713          	addi	a4,a4,832 # ffffffd6002043a8 <_srodata+0x3a8>
ffffffd600201070:	00003697          	auipc	a3,0x3
ffffffd600201074:	6c068693          	addi	a3,a3,1728 # ffffffd600204730 <__func__.0>
ffffffd600201078:	07d00613          	li	a2,125
ffffffd60020107c:	00003597          	auipc	a1,0x3
ffffffd600201080:	2f458593          	addi	a1,a1,756 # ffffffd600204370 <_srodata+0x370>
ffffffd600201084:	00300513          	li	a0,3
ffffffd600201088:	e64ff0ef          	jal	ffffffd6002006ec <log_print>
ffffffd60020108c:	00843703          	ld	a4,8(s0)
ffffffd600201090:	00043783          	ld	a5,0(s0)
ffffffd600201094:	00f73023          	sd	a5,0(a4)
ffffffd600201098:	00843703          	ld	a4,8(s0)
ffffffd60020109c:	00e7b423          	sd	a4,8(a5)
ffffffd6002010a0:	08843503          	ld	a0,136(s0)
ffffffd6002010a4:	cd1ff0ef          	jal	ffffffd600200d74 <free_pages>
ffffffd6002010a8:	00040593          	mv	a1,s0
ffffffd6002010ac:	00008517          	auipc	a0,0x8
ffffffd6002010b0:	f5c53503          	ld	a0,-164(a0) # ffffffd600209008 <task_cache>
ffffffd6002010b4:	b1cff0ef          	jal	ffffffd6002003d0 <kmem_cache_free>
ffffffd6002010b8:	00048793          	mv	a5,s1
ffffffd6002010bc:	00003717          	auipc	a4,0x3
ffffffd6002010c0:	30470713          	addi	a4,a4,772 # ffffffd6002043c0 <_srodata+0x3c0>
ffffffd6002010c4:	00003697          	auipc	a3,0x3
ffffffd6002010c8:	66c68693          	addi	a3,a3,1644 # ffffffd600204730 <__func__.0>
ffffffd6002010cc:	08900613          	li	a2,137
ffffffd6002010d0:	00003597          	auipc	a1,0x3
ffffffd6002010d4:	2a058593          	addi	a1,a1,672 # ffffffd600204370 <_srodata+0x370>
ffffffd6002010d8:	00300513          	li	a0,3
ffffffd6002010dc:	e10ff0ef          	jal	ffffffd6002006ec <log_print>
ffffffd6002010e0:	01813083          	ld	ra,24(sp)
ffffffd6002010e4:	01013403          	ld	s0,16(sp)
ffffffd6002010e8:	00813483          	ld	s1,8(sp)
ffffffd6002010ec:	02010113          	addi	sp,sp,32
ffffffd6002010f0:	00008067          	ret

ffffffd6002010f4 <kernel_thread>:
ffffffd6002010f4:	fe010113          	addi	sp,sp,-32
ffffffd6002010f8:	00113c23          	sd	ra,24(sp)
ffffffd6002010fc:	00813823          	sd	s0,16(sp)
ffffffd600201100:	00913423          	sd	s1,8(sp)
ffffffd600201104:	00050413          	mv	s0,a0
ffffffd600201108:	00058493          	mv	s1,a1
ffffffd60020110c:	00000513          	li	a0,0
ffffffd600201110:	e39ff0ef          	jal	ffffffd600200f48 <copy_process>
ffffffd600201114:	02050463          	beqz	a0,ffffffd60020113c <kernel_thread+0x48>
ffffffd600201118:	fffff797          	auipc	a5,0xfffff
ffffffd60020111c:	0c478793          	addi	a5,a5,196 # ffffffd6002001dc <__kthread>
ffffffd600201120:	00f53c23          	sd	a5,24(a0)
ffffffd600201124:	02853423          	sd	s0,40(a0)
ffffffd600201128:	02953823          	sd	s1,48(a0)
ffffffd60020112c:	08853783          	ld	a5,136(a0)
ffffffd600201130:	00001737          	lui	a4,0x1
ffffffd600201134:	00e787b3          	add	a5,a5,a4
ffffffd600201138:	02f53023          	sd	a5,32(a0)
ffffffd60020113c:	01813083          	ld	ra,24(sp)
ffffffd600201140:	01013403          	ld	s0,16(sp)
ffffffd600201144:	00813483          	ld	s1,8(sp)
ffffffd600201148:	02010113          	addi	sp,sp,32
ffffffd60020114c:	00008067          	ret

ffffffd600201150 <sbi_ecall>:
ffffffd600201150:	ff010113          	addi	sp,sp,-16
ffffffd600201154:	00050313          	mv	t1,a0
ffffffd600201158:	00058e13          	mv	t3,a1
ffffffd60020115c:	00060513          	mv	a0,a2
ffffffd600201160:	00068593          	mv	a1,a3
ffffffd600201164:	00070613          	mv	a2,a4
ffffffd600201168:	00078693          	mv	a3,a5
ffffffd60020116c:	00080713          	mv	a4,a6
ffffffd600201170:	00088793          	mv	a5,a7
ffffffd600201174:	000e0813          	mv	a6,t3
ffffffd600201178:	00030893          	mv	a7,t1
ffffffd60020117c:	00000073          	ecall
ffffffd600201180:	00a13023          	sd	a0,0(sp)
ffffffd600201184:	00b13423          	sd	a1,8(sp)
ffffffd600201188:	01010113          	addi	sp,sp,16
ffffffd60020118c:	00008067          	ret

ffffffd600201190 <sbi_get_spec_version>:
ffffffd600201190:	fe010113          	addi	sp,sp,-32
ffffffd600201194:	00113c23          	sd	ra,24(sp)
ffffffd600201198:	00000893          	li	a7,0
ffffffd60020119c:	00000813          	li	a6,0
ffffffd6002011a0:	00000793          	li	a5,0
ffffffd6002011a4:	00000713          	li	a4,0
ffffffd6002011a8:	00000693          	li	a3,0
ffffffd6002011ac:	00000613          	li	a2,0
ffffffd6002011b0:	00000593          	li	a1,0
ffffffd6002011b4:	01000513          	li	a0,16
ffffffd6002011b8:	f99ff0ef          	jal	ffffffd600201150 <sbi_ecall>
ffffffd6002011bc:	00a13023          	sd	a0,0(sp)
ffffffd6002011c0:	00b13423          	sd	a1,8(sp)
ffffffd6002011c4:	01813083          	ld	ra,24(sp)
ffffffd6002011c8:	02010113          	addi	sp,sp,32
ffffffd6002011cc:	00008067          	ret

ffffffd6002011d0 <sbi_get_impl_id>:
ffffffd6002011d0:	fe010113          	addi	sp,sp,-32
ffffffd6002011d4:	00113c23          	sd	ra,24(sp)
ffffffd6002011d8:	00000893          	li	a7,0
ffffffd6002011dc:	00000813          	li	a6,0
ffffffd6002011e0:	00000793          	li	a5,0
ffffffd6002011e4:	00000713          	li	a4,0
ffffffd6002011e8:	00000693          	li	a3,0
ffffffd6002011ec:	00000613          	li	a2,0
ffffffd6002011f0:	00100593          	li	a1,1
ffffffd6002011f4:	01000513          	li	a0,16
ffffffd6002011f8:	f59ff0ef          	jal	ffffffd600201150 <sbi_ecall>
ffffffd6002011fc:	00a13023          	sd	a0,0(sp)
ffffffd600201200:	00b13423          	sd	a1,8(sp)
ffffffd600201204:	01813083          	ld	ra,24(sp)
ffffffd600201208:	02010113          	addi	sp,sp,32
ffffffd60020120c:	00008067          	ret

ffffffd600201210 <sbi_get_impl_version>:
ffffffd600201210:	fe010113          	addi	sp,sp,-32
ffffffd600201214:	00113c23          	sd	ra,24(sp)
ffffffd600201218:	00000893          	li	a7,0
ffffffd60020121c:	00000813          	li	a6,0
ffffffd600201220:	00000793          	li	a5,0
ffffffd600201224:	00000713          	li	a4,0
ffffffd600201228:	00000693          	li	a3,0
ffffffd60020122c:	00000613          	li	a2,0
ffffffd600201230:	00200593          	li	a1,2
ffffffd600201234:	01000513          	li	a0,16
ffffffd600201238:	f19ff0ef          	jal	ffffffd600201150 <sbi_ecall>
ffffffd60020123c:	00a13023          	sd	a0,0(sp)
ffffffd600201240:	00b13423          	sd	a1,8(sp)
ffffffd600201244:	01813083          	ld	ra,24(sp)
ffffffd600201248:	02010113          	addi	sp,sp,32
ffffffd60020124c:	00008067          	ret

ffffffd600201250 <sbi_probe_extension>:
ffffffd600201250:	fe010113          	addi	sp,sp,-32
ffffffd600201254:	00113c23          	sd	ra,24(sp)
ffffffd600201258:	00050613          	mv	a2,a0
ffffffd60020125c:	00000893          	li	a7,0
ffffffd600201260:	00000813          	li	a6,0
ffffffd600201264:	00000793          	li	a5,0
ffffffd600201268:	00000713          	li	a4,0
ffffffd60020126c:	00000693          	li	a3,0
ffffffd600201270:	00300593          	li	a1,3
ffffffd600201274:	01000513          	li	a0,16
ffffffd600201278:	ed9ff0ef          	jal	ffffffd600201150 <sbi_ecall>
ffffffd60020127c:	00a13023          	sd	a0,0(sp)
ffffffd600201280:	00b13423          	sd	a1,8(sp)
ffffffd600201284:	01813083          	ld	ra,24(sp)
ffffffd600201288:	02010113          	addi	sp,sp,32
ffffffd60020128c:	00008067          	ret

ffffffd600201290 <sbi_get_mvendorid>:
ffffffd600201290:	fe010113          	addi	sp,sp,-32
ffffffd600201294:	00113c23          	sd	ra,24(sp)
ffffffd600201298:	00000893          	li	a7,0
ffffffd60020129c:	00000813          	li	a6,0
ffffffd6002012a0:	00000793          	li	a5,0
ffffffd6002012a4:	00000713          	li	a4,0
ffffffd6002012a8:	00000693          	li	a3,0
ffffffd6002012ac:	00000613          	li	a2,0
ffffffd6002012b0:	00400593          	li	a1,4
ffffffd6002012b4:	01000513          	li	a0,16
ffffffd6002012b8:	e99ff0ef          	jal	ffffffd600201150 <sbi_ecall>
ffffffd6002012bc:	00a13023          	sd	a0,0(sp)
ffffffd6002012c0:	00b13423          	sd	a1,8(sp)
ffffffd6002012c4:	01813083          	ld	ra,24(sp)
ffffffd6002012c8:	02010113          	addi	sp,sp,32
ffffffd6002012cc:	00008067          	ret

ffffffd6002012d0 <sbi_get_marchid>:
ffffffd6002012d0:	fe010113          	addi	sp,sp,-32
ffffffd6002012d4:	00113c23          	sd	ra,24(sp)
ffffffd6002012d8:	00000893          	li	a7,0
ffffffd6002012dc:	00000813          	li	a6,0
ffffffd6002012e0:	00000793          	li	a5,0
ffffffd6002012e4:	00000713          	li	a4,0
ffffffd6002012e8:	00000693          	li	a3,0
ffffffd6002012ec:	00000613          	li	a2,0
ffffffd6002012f0:	00500593          	li	a1,5
ffffffd6002012f4:	01000513          	li	a0,16
ffffffd6002012f8:	e59ff0ef          	jal	ffffffd600201150 <sbi_ecall>
ffffffd6002012fc:	00a13023          	sd	a0,0(sp)
ffffffd600201300:	00b13423          	sd	a1,8(sp)
ffffffd600201304:	01813083          	ld	ra,24(sp)
ffffffd600201308:	02010113          	addi	sp,sp,32
ffffffd60020130c:	00008067          	ret

ffffffd600201310 <sbi_get_mimpid>:
ffffffd600201310:	fe010113          	addi	sp,sp,-32
ffffffd600201314:	00113c23          	sd	ra,24(sp)
ffffffd600201318:	00000893          	li	a7,0
ffffffd60020131c:	00000813          	li	a6,0
ffffffd600201320:	00000793          	li	a5,0
ffffffd600201324:	00000713          	li	a4,0
ffffffd600201328:	00000693          	li	a3,0
ffffffd60020132c:	00000613          	li	a2,0
ffffffd600201330:	00600593          	li	a1,6
ffffffd600201334:	01000513          	li	a0,16
ffffffd600201338:	e19ff0ef          	jal	ffffffd600201150 <sbi_ecall>
ffffffd60020133c:	00a13023          	sd	a0,0(sp)
ffffffd600201340:	00b13423          	sd	a1,8(sp)
ffffffd600201344:	01813083          	ld	ra,24(sp)
ffffffd600201348:	02010113          	addi	sp,sp,32
ffffffd60020134c:	00008067          	ret

ffffffd600201350 <sbi_set_timer>:
ffffffd600201350:	fe010113          	addi	sp,sp,-32
ffffffd600201354:	00113c23          	sd	ra,24(sp)
ffffffd600201358:	00050613          	mv	a2,a0
ffffffd60020135c:	00000893          	li	a7,0
ffffffd600201360:	00000813          	li	a6,0
ffffffd600201364:	00000793          	li	a5,0
ffffffd600201368:	00000713          	li	a4,0
ffffffd60020136c:	00000693          	li	a3,0
ffffffd600201370:	00000593          	li	a1,0
ffffffd600201374:	54495537          	lui	a0,0x54495
ffffffd600201378:	d4550513          	addi	a0,a0,-699 # 54494d45 <PHY_SIZE+0x4c494d45>
ffffffd60020137c:	dd5ff0ef          	jal	ffffffd600201150 <sbi_ecall>
ffffffd600201380:	00a13023          	sd	a0,0(sp)
ffffffd600201384:	00b13423          	sd	a1,8(sp)
ffffffd600201388:	01813083          	ld	ra,24(sp)
ffffffd60020138c:	02010113          	addi	sp,sp,32
ffffffd600201390:	00008067          	ret

ffffffd600201394 <sbi_debug_console_write>:
ffffffd600201394:	fe010113          	addi	sp,sp,-32
ffffffd600201398:	00113c23          	sd	ra,24(sp)
ffffffd60020139c:	00058693          	mv	a3,a1
ffffffd6002013a0:	00060713          	mv	a4,a2
ffffffd6002013a4:	00000893          	li	a7,0
ffffffd6002013a8:	00000813          	li	a6,0
ffffffd6002013ac:	00000793          	li	a5,0
ffffffd6002013b0:	00050613          	mv	a2,a0
ffffffd6002013b4:	00000593          	li	a1,0
ffffffd6002013b8:	44424537          	lui	a0,0x44424
ffffffd6002013bc:	34e50513          	addi	a0,a0,846 # 4442434e <PHY_SIZE+0x3c42434e>
ffffffd6002013c0:	d91ff0ef          	jal	ffffffd600201150 <sbi_ecall>
ffffffd6002013c4:	00a13023          	sd	a0,0(sp)
ffffffd6002013c8:	00b13423          	sd	a1,8(sp)
ffffffd6002013cc:	01813083          	ld	ra,24(sp)
ffffffd6002013d0:	02010113          	addi	sp,sp,32
ffffffd6002013d4:	00008067          	ret

ffffffd6002013d8 <sbi_debug_console_read>:
ffffffd6002013d8:	fe010113          	addi	sp,sp,-32
ffffffd6002013dc:	00113c23          	sd	ra,24(sp)
ffffffd6002013e0:	00058693          	mv	a3,a1
ffffffd6002013e4:	00060713          	mv	a4,a2
ffffffd6002013e8:	00000893          	li	a7,0
ffffffd6002013ec:	00000813          	li	a6,0
ffffffd6002013f0:	00000793          	li	a5,0
ffffffd6002013f4:	00050613          	mv	a2,a0
ffffffd6002013f8:	00100593          	li	a1,1
ffffffd6002013fc:	44424537          	lui	a0,0x44424
ffffffd600201400:	34e50513          	addi	a0,a0,846 # 4442434e <PHY_SIZE+0x3c42434e>
ffffffd600201404:	d4dff0ef          	jal	ffffffd600201150 <sbi_ecall>
ffffffd600201408:	00a13023          	sd	a0,0(sp)
ffffffd60020140c:	00b13423          	sd	a1,8(sp)
ffffffd600201410:	01813083          	ld	ra,24(sp)
ffffffd600201414:	02010113          	addi	sp,sp,32
ffffffd600201418:	00008067          	ret

ffffffd60020141c <sbi_debug_console_write_byte>:
ffffffd60020141c:	fe010113          	addi	sp,sp,-32
ffffffd600201420:	00113c23          	sd	ra,24(sp)
ffffffd600201424:	00050613          	mv	a2,a0
ffffffd600201428:	00000893          	li	a7,0
ffffffd60020142c:	00000813          	li	a6,0
ffffffd600201430:	00000793          	li	a5,0
ffffffd600201434:	00000713          	li	a4,0
ffffffd600201438:	00000693          	li	a3,0
ffffffd60020143c:	00200593          	li	a1,2
ffffffd600201440:	44424537          	lui	a0,0x44424
ffffffd600201444:	34e50513          	addi	a0,a0,846 # 4442434e <PHY_SIZE+0x3c42434e>
ffffffd600201448:	d09ff0ef          	jal	ffffffd600201150 <sbi_ecall>
ffffffd60020144c:	00a13023          	sd	a0,0(sp)
ffffffd600201450:	00b13423          	sd	a1,8(sp)
ffffffd600201454:	01813083          	ld	ra,24(sp)
ffffffd600201458:	02010113          	addi	sp,sp,32
ffffffd60020145c:	00008067          	ret

ffffffd600201460 <sbi_system_reset>:
ffffffd600201460:	ff010113          	addi	sp,sp,-16
ffffffd600201464:	00113423          	sd	ra,8(sp)
ffffffd600201468:	00000893          	li	a7,0
ffffffd60020146c:	00000813          	li	a6,0
ffffffd600201470:	00000793          	li	a5,0
ffffffd600201474:	00000713          	li	a4,0
ffffffd600201478:	02059693          	slli	a3,a1,0x20
ffffffd60020147c:	0206d693          	srli	a3,a3,0x20
ffffffd600201480:	02051613          	slli	a2,a0,0x20
ffffffd600201484:	02065613          	srli	a2,a2,0x20
ffffffd600201488:	00000593          	li	a1,0
ffffffd60020148c:	53525537          	lui	a0,0x53525
ffffffd600201490:	35450513          	addi	a0,a0,852 # 53525354 <PHY_SIZE+0x4b525354>
ffffffd600201494:	cbdff0ef          	jal	ffffffd600201150 <sbi_ecall>

ffffffd600201498 <sbi_hart_start>:
ffffffd600201498:	fe010113          	addi	sp,sp,-32
ffffffd60020149c:	00113c23          	sd	ra,24(sp)
ffffffd6002014a0:	00058693          	mv	a3,a1
ffffffd6002014a4:	00060713          	mv	a4,a2
ffffffd6002014a8:	00000893          	li	a7,0
ffffffd6002014ac:	00000813          	li	a6,0
ffffffd6002014b0:	00000793          	li	a5,0
ffffffd6002014b4:	00050613          	mv	a2,a0
ffffffd6002014b8:	00000593          	li	a1,0
ffffffd6002014bc:	00485537          	lui	a0,0x485
ffffffd6002014c0:	34d50513          	addi	a0,a0,845 # 48534d <OPENSBI_SIZE+0x28534d>
ffffffd6002014c4:	c8dff0ef          	jal	ffffffd600201150 <sbi_ecall>
ffffffd6002014c8:	00a13023          	sd	a0,0(sp)
ffffffd6002014cc:	00b13423          	sd	a1,8(sp)
ffffffd6002014d0:	01813083          	ld	ra,24(sp)
ffffffd6002014d4:	02010113          	addi	sp,sp,32
ffffffd6002014d8:	00008067          	ret

ffffffd6002014dc <sbi_hart_stop>:
ffffffd6002014dc:	fe010113          	addi	sp,sp,-32
ffffffd6002014e0:	00113c23          	sd	ra,24(sp)
ffffffd6002014e4:	00000893          	li	a7,0
ffffffd6002014e8:	00000813          	li	a6,0
ffffffd6002014ec:	00000793          	li	a5,0
ffffffd6002014f0:	00000713          	li	a4,0
ffffffd6002014f4:	00000693          	li	a3,0
ffffffd6002014f8:	00000613          	li	a2,0
ffffffd6002014fc:	00100593          	li	a1,1
ffffffd600201500:	00485537          	lui	a0,0x485
ffffffd600201504:	34d50513          	addi	a0,a0,845 # 48534d <OPENSBI_SIZE+0x28534d>
ffffffd600201508:	c49ff0ef          	jal	ffffffd600201150 <sbi_ecall>
ffffffd60020150c:	00a13023          	sd	a0,0(sp)
ffffffd600201510:	00b13423          	sd	a1,8(sp)
ffffffd600201514:	01813083          	ld	ra,24(sp)
ffffffd600201518:	02010113          	addi	sp,sp,32
ffffffd60020151c:	00008067          	ret

ffffffd600201520 <sbi_hart_get_status>:
ffffffd600201520:	fe010113          	addi	sp,sp,-32
ffffffd600201524:	00113c23          	sd	ra,24(sp)
ffffffd600201528:	00050613          	mv	a2,a0
ffffffd60020152c:	00000893          	li	a7,0
ffffffd600201530:	00000813          	li	a6,0
ffffffd600201534:	00000793          	li	a5,0
ffffffd600201538:	00000713          	li	a4,0
ffffffd60020153c:	00000693          	li	a3,0
ffffffd600201540:	00200593          	li	a1,2
ffffffd600201544:	00485537          	lui	a0,0x485
ffffffd600201548:	34d50513          	addi	a0,a0,845 # 48534d <OPENSBI_SIZE+0x28534d>
ffffffd60020154c:	c05ff0ef          	jal	ffffffd600201150 <sbi_ecall>
ffffffd600201550:	00a13023          	sd	a0,0(sp)
ffffffd600201554:	00b13423          	sd	a1,8(sp)
ffffffd600201558:	01813083          	ld	ra,24(sp)
ffffffd60020155c:	02010113          	addi	sp,sp,32
ffffffd600201560:	00008067          	ret

ffffffd600201564 <sbi_hart_suspend>:
ffffffd600201564:	fe010113          	addi	sp,sp,-32
ffffffd600201568:	00113c23          	sd	ra,24(sp)
ffffffd60020156c:	00058693          	mv	a3,a1
ffffffd600201570:	00060713          	mv	a4,a2
ffffffd600201574:	00000893          	li	a7,0
ffffffd600201578:	00000813          	li	a6,0
ffffffd60020157c:	00000793          	li	a5,0
ffffffd600201580:	02051613          	slli	a2,a0,0x20
ffffffd600201584:	02065613          	srli	a2,a2,0x20
ffffffd600201588:	00300593          	li	a1,3
ffffffd60020158c:	00485537          	lui	a0,0x485
ffffffd600201590:	34d50513          	addi	a0,a0,845 # 48534d <OPENSBI_SIZE+0x28534d>
ffffffd600201594:	bbdff0ef          	jal	ffffffd600201150 <sbi_ecall>
ffffffd600201598:	00a13023          	sd	a0,0(sp)
ffffffd60020159c:	00b13423          	sd	a1,8(sp)
ffffffd6002015a0:	01813083          	ld	ra,24(sp)
ffffffd6002015a4:	02010113          	addi	sp,sp,32
ffffffd6002015a8:	00008067          	ret

ffffffd6002015ac <schedule>:
ffffffd6002015ac:	fd010113          	addi	sp,sp,-48
ffffffd6002015b0:	02113423          	sd	ra,40(sp)
ffffffd6002015b4:	02813023          	sd	s0,32(sp)
ffffffd6002015b8:	00913c23          	sd	s1,24(sp)
ffffffd6002015bc:	01213823          	sd	s2,16(sp)
ffffffd6002015c0:	01313423          	sd	s3,8(sp)
ffffffd6002015c4:	0d5000ef          	jal	ffffffd600201e98 <clock>
ffffffd6002015c8:	00008997          	auipc	s3,0x8
ffffffd6002015cc:	a489b983          	ld	s3,-1464(s3) # ffffffd600209010 <sched_timestamp.1>
ffffffd6002015d0:	00098463          	beqz	s3,ffffffd6002015d8 <schedule+0x2c>
ffffffd6002015d4:	413509b3          	sub	s3,a0,s3
ffffffd6002015d8:	00008797          	auipc	a5,0x8
ffffffd6002015dc:	a2a7bc23          	sd	a0,-1480(a5) # ffffffd600209010 <sched_timestamp.1>
ffffffd6002015e0:	10017973          	csrrci	s2,sstatus,2
ffffffd6002015e4:	00005517          	auipc	a0,0x5
ffffffd6002015e8:	a4c53503          	ld	a0,-1460(a0) # ffffffd600206030 <task_list>
ffffffd6002015ec:	00053403          	ld	s0,0(a0)
ffffffd6002015f0:	00000493          	li	s1,0
ffffffd6002015f4:	0280006f          	j	ffffffd60020161c <schedule+0x70>
ffffffd6002015f8:	02450e63          	beq	a0,tp,ffffffd600201634 <schedule+0x88>
ffffffd6002015fc:	00853703          	ld	a4,8(a0)
ffffffd600201600:	00053783          	ld	a5,0(a0)
ffffffd600201604:	00f73023          	sd	a5,0(a4) # 1000 <PGSIZE>
ffffffd600201608:	00853703          	ld	a4,8(a0)
ffffffd60020160c:	00e7b423          	sd	a4,8(a5)
ffffffd600201610:	a3dff0ef          	jal	ffffffd60020104c <release_task>
ffffffd600201614:	00040513          	mv	a0,s0
ffffffd600201618:	00043403          	ld	s0,0(s0)
ffffffd60020161c:	00005797          	auipc	a5,0x5
ffffffd600201620:	a1478793          	addi	a5,a5,-1516 # ffffffd600206030 <task_list>
ffffffd600201624:	02f50063          	beq	a0,a5,ffffffd600201644 <schedule+0x98>
ffffffd600201628:	09053783          	ld	a5,144(a0)
ffffffd60020162c:	00400713          	li	a4,4
ffffffd600201630:	fce784e3          	beq	a5,a4,ffffffd6002015f8 <schedule+0x4c>
ffffffd600201634:	fe0490e3          	bnez	s1,ffffffd600201614 <schedule+0x68>
ffffffd600201638:	fc079ee3          	bnez	a5,ffffffd600201614 <schedule+0x68>
ffffffd60020163c:	00050493          	mv	s1,a0
ffffffd600201640:	fd5ff06f          	j	ffffffd600201614 <schedule+0x68>
ffffffd600201644:	09023783          	ld	a5,144(tp) # 90 <PGSIZE-0xf70>
ffffffd600201648:	00400713          	li	a4,4
ffffffd60020164c:	04e78263          	beq	a5,a4,ffffffd600201690 <schedule+0xe4>
ffffffd600201650:	00079e63          	bnez	a5,ffffffd60020166c <schedule+0xc0>
ffffffd600201654:	09823783          	ld	a5,152(tp) # 98 <PGSIZE-0xf68>
ffffffd600201658:	08f9e063          	bltu	s3,a5,ffffffd6002016d8 <schedule+0x12c>
ffffffd60020165c:	0a023703          	ld	a4,160(tp) # a0 <PGSIZE-0xf60>
ffffffd600201660:	00e787b3          	add	a5,a5,a4
ffffffd600201664:	0af23023          	sd	a5,160(tp) # a0 <PGSIZE-0xf60>
ffffffd600201668:	08023c23          	sd	zero,152(tp) # 98 <PGSIZE-0xf68>
ffffffd60020166c:	00023683          	ld	a3,0(tp) # 0 <PGSIZE-0x1000>
ffffffd600201670:	00068793          	mv	a5,a3
ffffffd600201674:	00005717          	auipc	a4,0x5
ffffffd600201678:	9bc70713          	addi	a4,a4,-1604 # ffffffd600206030 <task_list>
ffffffd60020167c:	08e78063          	beq	a5,a4,ffffffd6002016fc <schedule+0x150>
ffffffd600201680:	0907b703          	ld	a4,144(a5)
ffffffd600201684:	06070a63          	beqz	a4,ffffffd6002016f8 <schedule+0x14c>
ffffffd600201688:	0007b783          	ld	a5,0(a5)
ffffffd60020168c:	fe9ff06f          	j	ffffffd600201674 <schedule+0xc8>
ffffffd600201690:	00020513          	mv	a0,tp
ffffffd600201694:	9b9ff0ef          	jal	ffffffd60020104c <release_task>
ffffffd600201698:	02048a63          	beqz	s1,ffffffd6002016cc <schedule+0x120>
ffffffd60020169c:	0104b783          	ld	a5,16(s1)
ffffffd6002016a0:	00003717          	auipc	a4,0x3
ffffffd6002016a4:	d4070713          	addi	a4,a4,-704 # ffffffd6002043e0 <_srodata+0x3e0>
ffffffd6002016a8:	00003697          	auipc	a3,0x3
ffffffd6002016ac:	0b868693          	addi	a3,a3,184 # ffffffd600204760 <__func__.0>
ffffffd6002016b0:	02700613          	li	a2,39
ffffffd6002016b4:	00003597          	auipc	a1,0x3
ffffffd6002016b8:	d4c58593          	addi	a1,a1,-692 # ffffffd600204400 <_srodata+0x400>
ffffffd6002016bc:	00300513          	li	a0,3
ffffffd6002016c0:	82cff0ef          	jal	ffffffd6002006ec <log_print>
ffffffd6002016c4:	00048513          	mv	a0,s1
ffffffd6002016c8:	ffcff0ef          	jal	ffffffd600200ec4 <switch_to>
ffffffd6002016cc:	00297913          	andi	s2,s2,2
ffffffd6002016d0:	10092073          	csrs	sstatus,s2
ffffffd6002016d4:	0ac0006f          	j	ffffffd600201780 <schedule+0x1d4>
ffffffd6002016d8:	413787b3          	sub	a5,a5,s3
ffffffd6002016dc:	08f23c23          	sd	a5,152(tp) # 98 <PGSIZE-0xf68>
ffffffd6002016e0:	0a023783          	ld	a5,160(tp) # a0 <PGSIZE-0xf60>
ffffffd6002016e4:	013787b3          	add	a5,a5,s3
ffffffd6002016e8:	0af23023          	sd	a5,160(tp) # a0 <PGSIZE-0xf60>
ffffffd6002016ec:	00297913          	andi	s2,s2,2
ffffffd6002016f0:	10092073          	csrs	sstatus,s2
ffffffd6002016f4:	08c0006f          	j	ffffffd600201780 <schedule+0x1d4>
ffffffd6002016f8:	00078493          	mv	s1,a5
ffffffd6002016fc:	0a048063          	beqz	s1,ffffffd60020179c <schedule+0x1f0>
ffffffd600201700:	06448c63          	beq	s1,tp,ffffffd600201778 <schedule+0x1cc>
ffffffd600201704:	09023783          	ld	a5,144(tp) # 90 <PGSIZE-0xf70>
ffffffd600201708:	02079a63          	bnez	a5,ffffffd60020173c <schedule+0x190>
ffffffd60020170c:	00823703          	ld	a4,8(tp) # 8 <PGSIZE-0xff8>
ffffffd600201710:	00d73023          	sd	a3,0(a4)
ffffffd600201714:	00823783          	ld	a5,8(tp) # 8 <PGSIZE-0xff8>
ffffffd600201718:	00f6b423          	sd	a5,8(a3)
ffffffd60020171c:	00005797          	auipc	a5,0x5
ffffffd600201720:	91478793          	addi	a5,a5,-1772 # ffffffd600206030 <task_list>
ffffffd600201724:	0087b683          	ld	a3,8(a5)
ffffffd600201728:	0046b023          	sd	tp,0(a3)
ffffffd60020172c:	0087b683          	ld	a3,8(a5)
ffffffd600201730:	00d23423          	sd	a3,8(tp) # 8 <PGSIZE-0xff8>
ffffffd600201734:	00f23023          	sd	a5,0(tp) # 0 <PGSIZE-0x1000>
ffffffd600201738:	0047b423          	sd	tp,8(a5)
ffffffd60020173c:	0007a7b7          	lui	a5,0x7a
ffffffd600201740:	12078793          	addi	a5,a5,288 # 7a120 <PGSIZE+0x79120>
ffffffd600201744:	08f4bc23          	sd	a5,152(s1)
ffffffd600201748:	0104b783          	ld	a5,16(s1)
ffffffd60020174c:	00003717          	auipc	a4,0x3
ffffffd600201750:	c9470713          	addi	a4,a4,-876 # ffffffd6002043e0 <_srodata+0x3e0>
ffffffd600201754:	00003697          	auipc	a3,0x3
ffffffd600201758:	00c68693          	addi	a3,a3,12 # ffffffd600204760 <__func__.0>
ffffffd60020175c:	05800613          	li	a2,88
ffffffd600201760:	00003597          	auipc	a1,0x3
ffffffd600201764:	ca058593          	addi	a1,a1,-864 # ffffffd600204400 <_srodata+0x400>
ffffffd600201768:	00300513          	li	a0,3
ffffffd60020176c:	f81fe0ef          	jal	ffffffd6002006ec <log_print>
ffffffd600201770:	00048513          	mv	a0,s1
ffffffd600201774:	f50ff0ef          	jal	ffffffd600200ec4 <switch_to>
ffffffd600201778:	00297913          	andi	s2,s2,2
ffffffd60020177c:	10092073          	csrs	sstatus,s2
ffffffd600201780:	02813083          	ld	ra,40(sp)
ffffffd600201784:	02013403          	ld	s0,32(sp)
ffffffd600201788:	01813483          	ld	s1,24(sp)
ffffffd60020178c:	01013903          	ld	s2,16(sp)
ffffffd600201790:	00813983          	ld	s3,8(sp)
ffffffd600201794:	03010113          	addi	sp,sp,48
ffffffd600201798:	00008067          	ret
ffffffd60020179c:	00005797          	auipc	a5,0x5
ffffffd6002017a0:	8947b783          	ld	a5,-1900(a5) # ffffffd600206030 <task_list>
ffffffd6002017a4:	00005717          	auipc	a4,0x5
ffffffd6002017a8:	88c70713          	addi	a4,a4,-1908 # ffffffd600206030 <task_list>
ffffffd6002017ac:	00e78c63          	beq	a5,a4,ffffffd6002017c4 <schedule+0x218>
ffffffd6002017b0:	0907b703          	ld	a4,144(a5)
ffffffd6002017b4:	00070663          	beqz	a4,ffffffd6002017c0 <schedule+0x214>
ffffffd6002017b8:	0007b783          	ld	a5,0(a5)
ffffffd6002017bc:	fe9ff06f          	j	ffffffd6002017a4 <schedule+0x1f8>
ffffffd6002017c0:	00078493          	mv	s1,a5
ffffffd6002017c4:	f2049ee3          	bnez	s1,ffffffd600201700 <schedule+0x154>
ffffffd6002017c8:	fb1ff06f          	j	ffffffd600201778 <schedule+0x1cc>

ffffffd6002017cc <record_list>:
ffffffd6002017cc:	00008797          	auipc	a5,0x8
ffffffd6002017d0:	8807ae23          	sw	zero,-1892(a5) # ffffffd600209068 <snapshot+0x28>
ffffffd6002017d4:	00053783          	ld	a5,0(a0)
ffffffd6002017d8:	00000713          	li	a4,0
ffffffd6002017dc:	0080006f          	j	ffffffd6002017e4 <record_list+0x18>
ffffffd6002017e0:	0007b783          	ld	a5,0(a5)
ffffffd6002017e4:	02a78663          	beq	a5,a0,ffffffd600201810 <record_list+0x44>
ffffffd6002017e8:	00900693          	li	a3,9
ffffffd6002017ec:	fee6cae3          	blt	a3,a4,ffffffd6002017e0 <record_list+0x14>
ffffffd6002017f0:	ff87a603          	lw	a2,-8(a5)
ffffffd6002017f4:	00271593          	slli	a1,a4,0x2
ffffffd6002017f8:	00008697          	auipc	a3,0x8
ffffffd6002017fc:	84868693          	addi	a3,a3,-1976 # ffffffd600209040 <snapshot>
ffffffd600201800:	00b686b3          	add	a3,a3,a1
ffffffd600201804:	00c6a023          	sw	a2,0(a3)
ffffffd600201808:	0017071b          	addiw	a4,a4,1
ffffffd60020180c:	fd5ff06f          	j	ffffffd6002017e0 <record_list+0x14>
ffffffd600201810:	00008797          	auipc	a5,0x8
ffffffd600201814:	84e7ac23          	sw	a4,-1960(a5) # ffffffd600209068 <snapshot+0x28>
ffffffd600201818:	00008067          	ret

ffffffd60020181c <test_list>:
ffffffd60020181c:	ef010113          	addi	sp,sp,-272
ffffffd600201820:	10113423          	sd	ra,264(sp)
ffffffd600201824:	00003517          	auipc	a0,0x3
ffffffd600201828:	be450513          	addi	a0,a0,-1052 # ffffffd600204408 <_srodata+0x408>
ffffffd60020182c:	dacff0ef          	jal	ffffffd600200dd8 <printk>
ffffffd600201830:	00213023          	sd	sp,0(sp)
ffffffd600201834:	00213423          	sd	sp,8(sp)
ffffffd600201838:	00a00593          	li	a1,10
ffffffd60020183c:	00000793          	li	a5,0
ffffffd600201840:	04c0006f          	j	ffffffd60020188c <test_list+0x70>
ffffffd600201844:	00179713          	slli	a4,a5,0x1
ffffffd600201848:	00f70633          	add	a2,a4,a5
ffffffd60020184c:	00361613          	slli	a2,a2,0x3
ffffffd600201850:	10060693          	addi	a3,a2,256 # 80100 <PGSIZE+0x7f100>
ffffffd600201854:	00268633          	add	a2,a3,sp
ffffffd600201858:	f0b62823          	sw	a1,-240(a2)
ffffffd60020185c:	00f70533          	add	a0,a4,a5
ffffffd600201860:	00351513          	slli	a0,a0,0x3
ffffffd600201864:	01010693          	addi	a3,sp,16
ffffffd600201868:	00a686b3          	add	a3,a3,a0
ffffffd60020186c:	00868693          	addi	a3,a3,8
ffffffd600201870:	00013503          	ld	a0,0(sp)
ffffffd600201874:	f0a63c23          	sd	a0,-232(a2)
ffffffd600201878:	00d53423          	sd	a3,8(a0)
ffffffd60020187c:	00d13023          	sd	a3,0(sp)
ffffffd600201880:	f2263023          	sd	sp,-224(a2)
ffffffd600201884:	00a5859b          	addiw	a1,a1,10
ffffffd600201888:	0017879b          	addiw	a5,a5,1
ffffffd60020188c:	01e00713          	li	a4,30
ffffffd600201890:	fab75ae3          	bge	a4,a1,ffffffd600201844 <test_list+0x28>
ffffffd600201894:	02800593          	li	a1,40
ffffffd600201898:	0500006f          	j	ffffffd6002018e8 <test_list+0xcc>
ffffffd60020189c:	00179713          	slli	a4,a5,0x1
ffffffd6002018a0:	00f70633          	add	a2,a4,a5
ffffffd6002018a4:	00361613          	slli	a2,a2,0x3
ffffffd6002018a8:	10060693          	addi	a3,a2,256
ffffffd6002018ac:	00268633          	add	a2,a3,sp
ffffffd6002018b0:	f0b62823          	sw	a1,-240(a2)
ffffffd6002018b4:	00f70533          	add	a0,a4,a5
ffffffd6002018b8:	00351513          	slli	a0,a0,0x3
ffffffd6002018bc:	01010693          	addi	a3,sp,16
ffffffd6002018c0:	00a686b3          	add	a3,a3,a0
ffffffd6002018c4:	00868693          	addi	a3,a3,8
ffffffd6002018c8:	00813503          	ld	a0,8(sp)
ffffffd6002018cc:	00d53023          	sd	a3,0(a0)
ffffffd6002018d0:	00813503          	ld	a0,8(sp)
ffffffd6002018d4:	f2a63023          	sd	a0,-224(a2)
ffffffd6002018d8:	f0263c23          	sd	sp,-232(a2)
ffffffd6002018dc:	00d13423          	sd	a3,8(sp)
ffffffd6002018e0:	00a5859b          	addiw	a1,a1,10
ffffffd6002018e4:	0017879b          	addiw	a5,a5,1
ffffffd6002018e8:	03c00713          	li	a4,60
ffffffd6002018ec:	fab758e3          	bge	a4,a1,ffffffd60020189c <test_list+0x80>
ffffffd6002018f0:	00010513          	mv	a0,sp
ffffffd6002018f4:	ed9ff0ef          	jal	ffffffd6002017cc <record_list>
ffffffd6002018f8:	00013783          	ld	a5,0(sp)
ffffffd6002018fc:	0007b703          	ld	a4,0(a5)
ffffffd600201900:	00c0006f          	j	ffffffd60020190c <test_list+0xf0>
ffffffd600201904:	00070793          	mv	a5,a4
ffffffd600201908:	00073703          	ld	a4,0(a4)
ffffffd60020190c:	02278263          	beq	a5,sp,ffffffd600201930 <test_list+0x114>
ffffffd600201910:	ff87a603          	lw	a2,-8(a5)
ffffffd600201914:	01400693          	li	a3,20
ffffffd600201918:	fed616e3          	bne	a2,a3,ffffffd600201904 <test_list+0xe8>
ffffffd60020191c:	0087b683          	ld	a3,8(a5)
ffffffd600201920:	0007b703          	ld	a4,0(a5)
ffffffd600201924:	00e6b023          	sd	a4,0(a3)
ffffffd600201928:	0087b783          	ld	a5,8(a5)
ffffffd60020192c:	00f73423          	sd	a5,8(a4)
ffffffd600201930:	00010513          	mv	a0,sp
ffffffd600201934:	e99ff0ef          	jal	ffffffd6002017cc <record_list>
ffffffd600201938:	00013783          	ld	a5,0(sp)
ffffffd60020193c:	0007b703          	ld	a4,0(a5)
ffffffd600201940:	02278263          	beq	a5,sp,ffffffd600201964 <test_list+0x148>
ffffffd600201944:	0087b603          	ld	a2,8(a5)
ffffffd600201948:	0007b683          	ld	a3,0(a5)
ffffffd60020194c:	00d63023          	sd	a3,0(a2)
ffffffd600201950:	0087b783          	ld	a5,8(a5)
ffffffd600201954:	00f6b423          	sd	a5,8(a3)
ffffffd600201958:	00070793          	mv	a5,a4
ffffffd60020195c:	00073703          	ld	a4,0(a4)
ffffffd600201960:	fe1ff06f          	j	ffffffd600201940 <test_list+0x124>
ffffffd600201964:	00010513          	mv	a0,sp
ffffffd600201968:	e65ff0ef          	jal	ffffffd6002017cc <record_list>
ffffffd60020196c:	00000513          	li	a0,0
ffffffd600201970:	10813083          	ld	ra,264(sp)
ffffffd600201974:	11010113          	addi	sp,sp,272
ffffffd600201978:	00008067          	ret

ffffffd60020197c <process>:
ffffffd60020197c:	fd010113          	addi	sp,sp,-48
ffffffd600201980:	02113423          	sd	ra,40(sp)
ffffffd600201984:	02813023          	sd	s0,32(sp)
ffffffd600201988:	00913c23          	sd	s1,24(sp)
ffffffd60020198c:	01213823          	sd	s2,16(sp)
ffffffd600201990:	01313423          	sd	s3,8(sp)
ffffffd600201994:	01413023          	sd	s4,0(sp)
ffffffd600201998:	00050913          	mv	s2,a0
ffffffd60020199c:	4fc000ef          	jal	ffffffd600201e98 <clock>
ffffffd6002019a0:	00007797          	auipc	a5,0x7
ffffffd6002019a4:	6787b783          	ld	a5,1656(a5) # ffffffd600209018 <initial_clock>
ffffffd6002019a8:	40f50633          	sub	a2,a0,a5
ffffffd6002019ac:	000d8737          	lui	a4,0xd8
ffffffd6002019b0:	b6370713          	addi	a4,a4,-1181 # d7b63 <PGSIZE+0xd6b63>
ffffffd6002019b4:	00c71713          	slli	a4,a4,0xc
ffffffd6002019b8:	4db70713          	addi	a4,a4,1243
ffffffd6002019bc:	431be7b7          	lui	a5,0x431be
ffffffd6002019c0:	e8278793          	addi	a5,a5,-382 # 431bde82 <PHY_SIZE+0x3b1bde82>
ffffffd6002019c4:	02079793          	slli	a5,a5,0x20
ffffffd6002019c8:	00e787b3          	add	a5,a5,a4
ffffffd6002019cc:	02f63633          	mulhu	a2,a2,a5
ffffffd6002019d0:	00893683          	ld	a3,8(s2)
ffffffd6002019d4:	01265613          	srli	a2,a2,0x12
ffffffd6002019d8:	01092583          	lw	a1,16(s2)
ffffffd6002019dc:	00003517          	auipc	a0,0x3
ffffffd6002019e0:	a5450513          	addi	a0,a0,-1452 # ffffffd600204430 <_srodata+0x430>
ffffffd6002019e4:	bf4ff0ef          	jal	ffffffd600200dd8 <printk>
ffffffd6002019e8:	00100793          	li	a5,1
ffffffd6002019ec:	00f90a23          	sb	a5,20(s2)
ffffffd6002019f0:	00000993          	li	s3,0
ffffffd6002019f4:	0b40006f          	j	ffffffd600201aa8 <process+0x12c>
ffffffd6002019f8:	01092583          	lw	a1,16(s2)
ffffffd6002019fc:	00003517          	auipc	a0,0x3
ffffffd600201a00:	a5c50513          	addi	a0,a0,-1444 # ffffffd600204458 <_srodata+0x458>
ffffffd600201a04:	bd4ff0ef          	jal	ffffffd600200dd8 <printk>
ffffffd600201a08:	00040993          	mv	s3,s0
ffffffd600201a0c:	0c40006f          	j	ffffffd600201ad0 <process+0x154>
ffffffd600201a10:	00140413          	addi	s0,s0,1
ffffffd600201a14:	00400793          	li	a5,4
ffffffd600201a18:	0887e463          	bltu	a5,s0,ffffffd600201aa0 <process+0x124>
ffffffd600201a1c:	00141793          	slli	a5,s0,0x1
ffffffd600201a20:	008787b3          	add	a5,a5,s0
ffffffd600201a24:	00379793          	slli	a5,a5,0x3
ffffffd600201a28:	00004717          	auipc	a4,0x4
ffffffd600201a2c:	61870713          	addi	a4,a4,1560 # ffffffd600206040 <processes>
ffffffd600201a30:	00f707b3          	add	a5,a4,a5
ffffffd600201a34:	0147c783          	lbu	a5,20(a5)
ffffffd600201a38:	fc079ce3          	bnez	a5,ffffffd600201a10 <process+0x94>
ffffffd600201a3c:	00141793          	slli	a5,s0,0x1
ffffffd600201a40:	008787b3          	add	a5,a5,s0
ffffffd600201a44:	00379793          	slli	a5,a5,0x3
ffffffd600201a48:	00f707b3          	add	a5,a4,a5
ffffffd600201a4c:	0007ba03          	ld	s4,0(a5)
ffffffd600201a50:	000f47b7          	lui	a5,0xf4
ffffffd600201a54:	24078793          	addi	a5,a5,576 # f4240 <PGSIZE+0xf3240>
ffffffd600201a58:	02fa0a33          	mul	s4,s4,a5
ffffffd600201a5c:	43c000ef          	jal	ffffffd600201e98 <clock>
ffffffd600201a60:	00007797          	auipc	a5,0x7
ffffffd600201a64:	5b87b783          	ld	a5,1464(a5) # ffffffd600209018 <initial_clock>
ffffffd600201a68:	40f50533          	sub	a0,a0,a5
ffffffd600201a6c:	fb4562e3          	bltu	a0,s4,ffffffd600201a10 <process+0x94>
ffffffd600201a70:	00141793          	slli	a5,s0,0x1
ffffffd600201a74:	008787b3          	add	a5,a5,s0
ffffffd600201a78:	00379793          	slli	a5,a5,0x3
ffffffd600201a7c:	00004597          	auipc	a1,0x4
ffffffd600201a80:	5c458593          	addi	a1,a1,1476 # ffffffd600206040 <processes>
ffffffd600201a84:	00f585b3          	add	a1,a1,a5
ffffffd600201a88:	00100793          	li	a5,1
ffffffd600201a8c:	00f58a23          	sb	a5,20(a1)
ffffffd600201a90:	00000517          	auipc	a0,0x0
ffffffd600201a94:	eec50513          	addi	a0,a0,-276 # ffffffd60020197c <process>
ffffffd600201a98:	ad1fe0ef          	jal	ffffffd600200568 <kthread_create>
ffffffd600201a9c:	f75ff06f          	j	ffffffd600201a10 <process+0x94>
ffffffd600201aa0:	0024f493          	andi	s1,s1,2
ffffffd600201aa4:	1004a073          	csrs	sstatus,s1
ffffffd600201aa8:	0a023403          	ld	s0,160(tp) # a0 <PGSIZE-0xf60>
ffffffd600201aac:	00893783          	ld	a5,8(s2)
ffffffd600201ab0:	000f4737          	lui	a4,0xf4
ffffffd600201ab4:	24070713          	addi	a4,a4,576 # f4240 <PGSIZE+0xf3240>
ffffffd600201ab8:	02e787b3          	mul	a5,a5,a4
ffffffd600201abc:	02f47063          	bgeu	s0,a5,ffffffd600201adc <process+0x160>
ffffffd600201ac0:	000187b7          	lui	a5,0x18
ffffffd600201ac4:	6a078793          	addi	a5,a5,1696 # 186a0 <PGSIZE+0x176a0>
ffffffd600201ac8:	00f987b3          	add	a5,s3,a5
ffffffd600201acc:	f2f476e3          	bgeu	s0,a5,ffffffd6002019f8 <process+0x7c>
ffffffd600201ad0:	100174f3          	csrrci	s1,sstatus,2
ffffffd600201ad4:	00000413          	li	s0,0
ffffffd600201ad8:	f3dff06f          	j	ffffffd600201a14 <process+0x98>
ffffffd600201adc:	3bc000ef          	jal	ffffffd600201e98 <clock>
ffffffd600201ae0:	00007797          	auipc	a5,0x7
ffffffd600201ae4:	5387b783          	ld	a5,1336(a5) # ffffffd600209018 <initial_clock>
ffffffd600201ae8:	40f50633          	sub	a2,a0,a5
ffffffd600201aec:	000d8737          	lui	a4,0xd8
ffffffd600201af0:	b6370713          	addi	a4,a4,-1181 # d7b63 <PGSIZE+0xd6b63>
ffffffd600201af4:	00c71713          	slli	a4,a4,0xc
ffffffd600201af8:	4db70713          	addi	a4,a4,1243
ffffffd600201afc:	431be7b7          	lui	a5,0x431be
ffffffd600201b00:	e8278793          	addi	a5,a5,-382 # 431bde82 <PHY_SIZE+0x3b1bde82>
ffffffd600201b04:	02079793          	slli	a5,a5,0x20
ffffffd600201b08:	00e787b3          	add	a5,a5,a4
ffffffd600201b0c:	02f63633          	mulhu	a2,a2,a5
ffffffd600201b10:	01265613          	srli	a2,a2,0x12
ffffffd600201b14:	01092583          	lw	a1,16(s2)
ffffffd600201b18:	00003517          	auipc	a0,0x3
ffffffd600201b1c:	94850513          	addi	a0,a0,-1720 # ffffffd600204460 <_srodata+0x460>
ffffffd600201b20:	ab8ff0ef          	jal	ffffffd600200dd8 <printk>
ffffffd600201b24:	01092783          	lw	a5,16(s2)
ffffffd600201b28:	fff7879b          	addiw	a5,a5,-1
ffffffd600201b2c:	0a800713          	li	a4,168
ffffffd600201b30:	02e787b3          	mul	a5,a5,a4
ffffffd600201b34:	00070613          	mv	a2,a4
ffffffd600201b38:	00020593          	mv	a1,tp
ffffffd600201b3c:	00007517          	auipc	a0,0x7
ffffffd600201b40:	53450513          	addi	a0,a0,1332 # ffffffd600209070 <snapshot>
ffffffd600201b44:	00f50533          	add	a0,a0,a5
ffffffd600201b48:	430000ef          	jal	ffffffd600201f78 <memcpy>
ffffffd600201b4c:	00000513          	li	a0,0
ffffffd600201b50:	02813083          	ld	ra,40(sp)
ffffffd600201b54:	02013403          	ld	s0,32(sp)
ffffffd600201b58:	01813483          	ld	s1,24(sp)
ffffffd600201b5c:	01013903          	ld	s2,16(sp)
ffffffd600201b60:	00813983          	ld	s3,8(sp)
ffffffd600201b64:	00013a03          	ld	s4,0(sp)
ffffffd600201b68:	03010113          	addi	sp,sp,48
ffffffd600201b6c:	00008067          	ret

ffffffd600201b70 <test_sched>:
ffffffd600201b70:	ff010113          	addi	sp,sp,-16
ffffffd600201b74:	00113423          	sd	ra,8(sp)
ffffffd600201b78:	00003517          	auipc	a0,0x3
ffffffd600201b7c:	90850513          	addi	a0,a0,-1784 # ffffffd600204480 <_srodata+0x480>
ffffffd600201b80:	a58ff0ef          	jal	ffffffd600200dd8 <printk>
ffffffd600201b84:	314000ef          	jal	ffffffd600201e98 <clock>
ffffffd600201b88:	00007797          	auipc	a5,0x7
ffffffd600201b8c:	48a7b823          	sd	a0,1168(a5) # ffffffd600209018 <initial_clock>
ffffffd600201b90:	00004597          	auipc	a1,0x4
ffffffd600201b94:	4b058593          	addi	a1,a1,1200 # ffffffd600206040 <processes>
ffffffd600201b98:	00000517          	auipc	a0,0x0
ffffffd600201b9c:	de450513          	addi	a0,a0,-540 # ffffffd60020197c <process>
ffffffd600201ba0:	9c9fe0ef          	jal	ffffffd600200568 <kthread_create>
ffffffd600201ba4:	00000513          	li	a0,0
ffffffd600201ba8:	00813083          	ld	ra,8(sp)
ffffffd600201bac:	01010113          	addi	sp,sp,16
ffffffd600201bb0:	00008067          	ret

ffffffd600201bb4 <scause_str>:
ffffffd600201bb4:	00800793          	li	a5,8
ffffffd600201bb8:	0cf50e63          	beq	a0,a5,ffffffd600201c94 <scause_str+0xe0>
ffffffd600201bbc:	06a7e663          	bltu	a5,a0,ffffffd600201c28 <scause_str+0x74>
ffffffd600201bc0:	00400793          	li	a5,4
ffffffd600201bc4:	0cf50e63          	beq	a0,a5,ffffffd600201ca0 <scause_str+0xec>
ffffffd600201bc8:	02a7ee63          	bltu	a5,a0,ffffffd600201c04 <scause_str+0x50>
ffffffd600201bcc:	00200793          	li	a5,2
ffffffd600201bd0:	0cf50e63          	beq	a0,a5,ffffffd600201cac <scause_str+0xf8>
ffffffd600201bd4:	00a7ee63          	bltu	a5,a0,ffffffd600201bf0 <scause_str+0x3c>
ffffffd600201bd8:	0e050063          	beqz	a0,ffffffd600201cb8 <scause_str+0x104>
ffffffd600201bdc:	00100793          	li	a5,1
ffffffd600201be0:	0ef51263          	bne	a0,a5,ffffffd600201cc4 <scause_str+0x110>
ffffffd600201be4:	00003517          	auipc	a0,0x3
ffffffd600201be8:	94c50513          	addi	a0,a0,-1716 # ffffffd600204530 <_srodata+0x530>
ffffffd600201bec:	00008067          	ret
ffffffd600201bf0:	00300793          	li	a5,3
ffffffd600201bf4:	0cf51e63          	bne	a0,a5,ffffffd600201cd0 <scause_str+0x11c>
ffffffd600201bf8:	00003517          	auipc	a0,0x3
ffffffd600201bfc:	97050513          	addi	a0,a0,-1680 # ffffffd600204568 <_srodata+0x568>
ffffffd600201c00:	00008067          	ret
ffffffd600201c04:	00600793          	li	a5,6
ffffffd600201c08:	0cf50a63          	beq	a0,a5,ffffffd600201cdc <scause_str+0x128>
ffffffd600201c0c:	00700793          	li	a5,7
ffffffd600201c10:	0cf50c63          	beq	a0,a5,ffffffd600201ce8 <scause_str+0x134>
ffffffd600201c14:	00500793          	li	a5,5
ffffffd600201c18:	0cf51e63          	bne	a0,a5,ffffffd600201cf4 <scause_str+0x140>
ffffffd600201c1c:	00003517          	auipc	a0,0x3
ffffffd600201c20:	97450513          	addi	a0,a0,-1676 # ffffffd600204590 <_srodata+0x590>
ffffffd600201c24:	00008067          	ret
ffffffd600201c28:	00f00793          	li	a5,15
ffffffd600201c2c:	0cf50a63          	beq	a0,a5,ffffffd600201d00 <scause_str+0x14c>
ffffffd600201c30:	02a7e463          	bltu	a5,a0,ffffffd600201c58 <scause_str+0xa4>
ffffffd600201c34:	00c00793          	li	a5,12
ffffffd600201c38:	0cf50a63          	beq	a0,a5,ffffffd600201d0c <scause_str+0x158>
ffffffd600201c3c:	00d00793          	li	a5,13
ffffffd600201c40:	0cf50c63          	beq	a0,a5,ffffffd600201d18 <scause_str+0x164>
ffffffd600201c44:	00900793          	li	a5,9
ffffffd600201c48:	0cf51e63          	bne	a0,a5,ffffffd600201d24 <scause_str+0x170>
ffffffd600201c4c:	00003517          	auipc	a0,0x3
ffffffd600201c50:	9b450513          	addi	a0,a0,-1612 # ffffffd600204600 <_srodata+0x600>
ffffffd600201c54:	00008067          	ret
ffffffd600201c58:	fff00793          	li	a5,-1
ffffffd600201c5c:	03f79793          	slli	a5,a5,0x3f
ffffffd600201c60:	00578793          	addi	a5,a5,5
ffffffd600201c64:	0cf50663          	beq	a0,a5,ffffffd600201d30 <scause_str+0x17c>
ffffffd600201c68:	fff00793          	li	a5,-1
ffffffd600201c6c:	03f79793          	slli	a5,a5,0x3f
ffffffd600201c70:	00978793          	addi	a5,a5,9
ffffffd600201c74:	0cf50463          	beq	a0,a5,ffffffd600201d3c <scause_str+0x188>
ffffffd600201c78:	fff00793          	li	a5,-1
ffffffd600201c7c:	03f79793          	slli	a5,a5,0x3f
ffffffd600201c80:	00178793          	addi	a5,a5,1
ffffffd600201c84:	0cf51263          	bne	a0,a5,ffffffd600201d48 <scause_str+0x194>
ffffffd600201c88:	00003517          	auipc	a0,0x3
ffffffd600201c8c:	82850513          	addi	a0,a0,-2008 # ffffffd6002044b0 <_srodata+0x4b0>
ffffffd600201c90:	00008067          	ret
ffffffd600201c94:	00003517          	auipc	a0,0x3
ffffffd600201c98:	94c50513          	addi	a0,a0,-1716 # ffffffd6002045e0 <_srodata+0x5e0>
ffffffd600201c9c:	00008067          	ret
ffffffd600201ca0:	00003517          	auipc	a0,0x3
ffffffd600201ca4:	8d850513          	addi	a0,a0,-1832 # ffffffd600204578 <_srodata+0x578>
ffffffd600201ca8:	00008067          	ret
ffffffd600201cac:	00003517          	auipc	a0,0x3
ffffffd600201cb0:	8a450513          	addi	a0,a0,-1884 # ffffffd600204550 <_srodata+0x550>
ffffffd600201cb4:	00008067          	ret
ffffffd600201cb8:	00003517          	auipc	a0,0x3
ffffffd600201cbc:	85850513          	addi	a0,a0,-1960 # ffffffd600204510 <_srodata+0x510>
ffffffd600201cc0:	00008067          	ret
ffffffd600201cc4:	00003517          	auipc	a0,0x3
ffffffd600201cc8:	99c50513          	addi	a0,a0,-1636 # ffffffd600204660 <_srodata+0x660>
ffffffd600201ccc:	00008067          	ret
ffffffd600201cd0:	00003517          	auipc	a0,0x3
ffffffd600201cd4:	99050513          	addi	a0,a0,-1648 # ffffffd600204660 <_srodata+0x660>
ffffffd600201cd8:	00008067          	ret
ffffffd600201cdc:	00003517          	auipc	a0,0x3
ffffffd600201ce0:	8cc50513          	addi	a0,a0,-1844 # ffffffd6002045a8 <_srodata+0x5a8>
ffffffd600201ce4:	00008067          	ret
ffffffd600201ce8:	00003517          	auipc	a0,0x3
ffffffd600201cec:	8e050513          	addi	a0,a0,-1824 # ffffffd6002045c8 <_srodata+0x5c8>
ffffffd600201cf0:	00008067          	ret
ffffffd600201cf4:	00003517          	auipc	a0,0x3
ffffffd600201cf8:	96c50513          	addi	a0,a0,-1684 # ffffffd600204660 <_srodata+0x660>
ffffffd600201cfc:	00008067          	ret
ffffffd600201d00:	00003517          	auipc	a0,0x3
ffffffd600201d04:	94850513          	addi	a0,a0,-1720 # ffffffd600204648 <_srodata+0x648>
ffffffd600201d08:	00008067          	ret
ffffffd600201d0c:	00003517          	auipc	a0,0x3
ffffffd600201d10:	91450513          	addi	a0,a0,-1772 # ffffffd600204620 <_srodata+0x620>
ffffffd600201d14:	00008067          	ret
ffffffd600201d18:	00003517          	auipc	a0,0x3
ffffffd600201d1c:	92050513          	addi	a0,a0,-1760 # ffffffd600204638 <_srodata+0x638>
ffffffd600201d20:	00008067          	ret
ffffffd600201d24:	00003517          	auipc	a0,0x3
ffffffd600201d28:	93c50513          	addi	a0,a0,-1732 # ffffffd600204660 <_srodata+0x660>
ffffffd600201d2c:	00008067          	ret
ffffffd600201d30:	00002517          	auipc	a0,0x2
ffffffd600201d34:	7a050513          	addi	a0,a0,1952 # ffffffd6002044d0 <_srodata+0x4d0>
ffffffd600201d38:	00008067          	ret
ffffffd600201d3c:	00002517          	auipc	a0,0x2
ffffffd600201d40:	7b450513          	addi	a0,a0,1972 # ffffffd6002044f0 <_srodata+0x4f0>
ffffffd600201d44:	00008067          	ret
ffffffd600201d48:	00003517          	auipc	a0,0x3
ffffffd600201d4c:	91850513          	addi	a0,a0,-1768 # ffffffd600204660 <_srodata+0x660>
ffffffd600201d50:	00008067          	ret

ffffffd600201d54 <do_stip>:
ffffffd600201d54:	ff010113          	addi	sp,sp,-16
ffffffd600201d58:	00113423          	sd	ra,8(sp)
ffffffd600201d5c:	c0102573          	rdtime	a0
ffffffd600201d60:	000187b7          	lui	a5,0x18
ffffffd600201d64:	6a078793          	addi	a5,a5,1696 # 186a0 <PGSIZE+0x176a0>
ffffffd600201d68:	00f50533          	add	a0,a0,a5
ffffffd600201d6c:	de4ff0ef          	jal	ffffffd600201350 <sbi_set_timer>
ffffffd600201d70:	00813083          	ld	ra,8(sp)
ffffffd600201d74:	01010113          	addi	sp,sp,16
ffffffd600201d78:	00008067          	ret

ffffffd600201d7c <do_ssip>:
ffffffd600201d7c:	00200793          	li	a5,2
ffffffd600201d80:	1447b073          	csrc	sip,a5
ffffffd600201d84:	00008067          	ret

ffffffd600201d88 <trap_handler>:
ffffffd600201d88:	fd010113          	addi	sp,sp,-48
ffffffd600201d8c:	02113423          	sd	ra,40(sp)
ffffffd600201d90:	fff00793          	li	a5,-1
ffffffd600201d94:	03f79793          	slli	a5,a5,0x3f
ffffffd600201d98:	00178793          	addi	a5,a5,1
ffffffd600201d9c:	06f58663          	beq	a1,a5,ffffffd600201e08 <trap_handler+0x80>
ffffffd600201da0:	02813023          	sd	s0,32(sp)
ffffffd600201da4:	00913c23          	sd	s1,24(sp)
ffffffd600201da8:	01213823          	sd	s2,16(sp)
ffffffd600201dac:	00050493          	mv	s1,a0
ffffffd600201db0:	00058413          	mv	s0,a1
ffffffd600201db4:	00060913          	mv	s2,a2
ffffffd600201db8:	fff00793          	li	a5,-1
ffffffd600201dbc:	03f79793          	slli	a5,a5,0x3f
ffffffd600201dc0:	00578793          	addi	a5,a5,5
ffffffd600201dc4:	06f58263          	beq	a1,a5,ffffffd600201e28 <trap_handler+0xa0>
ffffffd600201dc8:	00058513          	mv	a0,a1
ffffffd600201dcc:	de9ff0ef          	jal	ffffffd600201bb4 <scause_str>
ffffffd600201dd0:	00050793          	mv	a5,a0
ffffffd600201dd4:	01213023          	sd	s2,0(sp)
ffffffd600201dd8:	00048893          	mv	a7,s1
ffffffd600201ddc:	00040813          	mv	a6,s0
ffffffd600201de0:	00003717          	auipc	a4,0x3
ffffffd600201de4:	8a870713          	addi	a4,a4,-1880 # ffffffd600204688 <_srodata+0x688>
ffffffd600201de8:	00003697          	auipc	a3,0x3
ffffffd600201dec:	98868693          	addi	a3,a3,-1656 # ffffffd600204770 <__func__.0>
ffffffd600201df0:	07600613          	li	a2,118
ffffffd600201df4:	00003597          	auipc	a1,0x3
ffffffd600201df8:	8dc58593          	addi	a1,a1,-1828 # ffffffd6002046d0 <_srodata+0x6d0>
ffffffd600201dfc:	00000513          	li	a0,0
ffffffd600201e00:	8edfe0ef          	jal	ffffffd6002006ec <log_print>
ffffffd600201e04:	0000006f          	j	ffffffd600201e04 <trap_handler+0x7c>
ffffffd600201e08:	00003517          	auipc	a0,0x3
ffffffd600201e0c:	86050513          	addi	a0,a0,-1952 # ffffffd600204668 <_srodata+0x668>
ffffffd600201e10:	fc9fe0ef          	jal	ffffffd600200dd8 <printk>
ffffffd600201e14:	f69ff0ef          	jal	ffffffd600201d7c <do_ssip>
ffffffd600201e18:	f94ff0ef          	jal	ffffffd6002015ac <schedule>
ffffffd600201e1c:	02813083          	ld	ra,40(sp)
ffffffd600201e20:	03010113          	addi	sp,sp,48
ffffffd600201e24:	00008067          	ret
ffffffd600201e28:	f2dff0ef          	jal	ffffffd600201d54 <do_stip>
ffffffd600201e2c:	02013403          	ld	s0,32(sp)
ffffffd600201e30:	01813483          	ld	s1,24(sp)
ffffffd600201e34:	01013903          	ld	s2,16(sp)
ffffffd600201e38:	fe1ff06f          	j	ffffffd600201e18 <trap_handler+0x90>

ffffffd600201e3c <setup_vm>:
ffffffd600201e3c:	ff010113          	addi	sp,sp,-16
ffffffd600201e40:	00113423          	sd	ra,8(sp)
ffffffd600201e44:	00001637          	lui	a2,0x1
ffffffd600201e48:	00000593          	li	a1,0
ffffffd600201e4c:	00009517          	auipc	a0,0x9
ffffffd600201e50:	1b450513          	addi	a0,a0,436 # ffffffd60020b000 <early_pg_dir>
ffffffd600201e54:	618000ef          	jal	ffffffd60020246c <memset>
ffffffd600201e58:	00000513          	li	a0,0
ffffffd600201e5c:	00813083          	ld	ra,8(sp)
ffffffd600201e60:	01010113          	addi	sp,sp,16
ffffffd600201e64:	00008067          	ret

ffffffd600201e68 <setup_vm_final>:
ffffffd600201e68:	ff010113          	addi	sp,sp,-16
ffffffd600201e6c:	00113423          	sd	ra,8(sp)
ffffffd600201e70:	00001637          	lui	a2,0x1
ffffffd600201e74:	00000593          	li	a1,0
ffffffd600201e78:	00008517          	auipc	a0,0x8
ffffffd600201e7c:	18850513          	addi	a0,a0,392 # ffffffd60020a000 <swapper_pg_dir>
ffffffd600201e80:	5ec000ef          	jal	ffffffd60020246c <memset>
ffffffd600201e84:	00000513          	li	a0,0
ffffffd600201e88:	00813083          	ld	ra,8(sp)
ffffffd600201e8c:	01010113          	addi	sp,sp,16
ffffffd600201e90:	00008067          	ret

ffffffd600201e94 <create_mapping>:
ffffffd600201e94:	00008067          	ret

ffffffd600201e98 <clock>:
ffffffd600201e98:	c0102573          	rdtime	a0
ffffffd600201e9c:	ccccd7b7          	lui	a5,0xccccd
ffffffd600201ea0:	ccd78793          	addi	a5,a5,-819 # ffffffffcccccccd <VM_DIRECT_END+0x29c4cccccd>
ffffffd600201ea4:	02079713          	slli	a4,a5,0x20
ffffffd600201ea8:	00f707b3          	add	a5,a4,a5
ffffffd600201eac:	02f53533          	mulhu	a0,a0,a5
ffffffd600201eb0:	00355513          	srli	a0,a0,0x3
ffffffd600201eb4:	00008067          	ret

ffffffd600201eb8 <memchr>:
ffffffd600201eb8:	0ff5f593          	zext.b	a1,a1
ffffffd600201ebc:	00c0006f          	j	ffffffd600201ec8 <memchr+0x10>
ffffffd600201ec0:	00150513          	addi	a0,a0,1
ffffffd600201ec4:	fff60613          	addi	a2,a2,-1 # fff <PGSIZE-0x1>
ffffffd600201ec8:	00757793          	andi	a5,a0,7
ffffffd600201ecc:	00078863          	beqz	a5,ffffffd600201edc <memchr+0x24>
ffffffd600201ed0:	00060663          	beqz	a2,ffffffd600201edc <memchr+0x24>
ffffffd600201ed4:	00054783          	lbu	a5,0(a0)
ffffffd600201ed8:	feb794e3          	bne	a5,a1,ffffffd600201ec0 <memchr+0x8>
ffffffd600201edc:	08060063          	beqz	a2,ffffffd600201f5c <memchr+0xa4>
ffffffd600201ee0:	00054783          	lbu	a5,0(a0)
ffffffd600201ee4:	06b78c63          	beq	a5,a1,ffffffd600201f5c <memchr+0xa4>
ffffffd600201ee8:	010107b7          	lui	a5,0x1010
ffffffd600201eec:	10178793          	addi	a5,a5,257 # 1010101 <OPENSBI_SIZE+0xe10101>
ffffffd600201ef0:	02079813          	slli	a6,a5,0x20
ffffffd600201ef4:	00f80833          	add	a6,a6,a5
ffffffd600201ef8:	03058833          	mul	a6,a1,a6
ffffffd600201efc:	00c0006f          	j	ffffffd600201f08 <memchr+0x50>
ffffffd600201f00:	00850513          	addi	a0,a0,8
ffffffd600201f04:	ff860613          	addi	a2,a2,-8
ffffffd600201f08:	00700793          	li	a5,7
ffffffd600201f0c:	04c7f863          	bgeu	a5,a2,ffffffd600201f5c <memchr+0xa4>
ffffffd600201f10:	00053703          	ld	a4,0(a0)
ffffffd600201f14:	01074733          	xor	a4,a4,a6
ffffffd600201f18:	feff06b7          	lui	a3,0xfeff0
ffffffd600201f1c:	eff68693          	addi	a3,a3,-257 # fffffffffefefeff <VM_DIRECT_END+0x29f6fefeff>
ffffffd600201f20:	02069793          	slli	a5,a3,0x20
ffffffd600201f24:	00d787b3          	add	a5,a5,a3
ffffffd600201f28:	00f707b3          	add	a5,a4,a5
ffffffd600201f2c:	fff74713          	not	a4,a4
ffffffd600201f30:	00e7f7b3          	and	a5,a5,a4
ffffffd600201f34:	7f7f86b7          	lui	a3,0x7f7f8
ffffffd600201f38:	f7f68693          	addi	a3,a3,-129 # 7f7f7f7f <PHY_SIZE+0x777f7f7f>
ffffffd600201f3c:	02069713          	slli	a4,a3,0x20
ffffffd600201f40:	00d70733          	add	a4,a4,a3
ffffffd600201f44:	fff74713          	not	a4,a4
ffffffd600201f48:	00e7f7b3          	and	a5,a5,a4
ffffffd600201f4c:	fa078ae3          	beqz	a5,ffffffd600201f00 <memchr+0x48>
ffffffd600201f50:	00c0006f          	j	ffffffd600201f5c <memchr+0xa4>
ffffffd600201f54:	00150513          	addi	a0,a0,1
ffffffd600201f58:	fff60613          	addi	a2,a2,-1
ffffffd600201f5c:	00060663          	beqz	a2,ffffffd600201f68 <memchr+0xb0>
ffffffd600201f60:	00054783          	lbu	a5,0(a0)
ffffffd600201f64:	feb798e3          	bne	a5,a1,ffffffd600201f54 <memchr+0x9c>
ffffffd600201f68:	00060463          	beqz	a2,ffffffd600201f70 <memchr+0xb8>
ffffffd600201f6c:	00008067          	ret
ffffffd600201f70:	00000513          	li	a0,0
ffffffd600201f74:	00008067          	ret

ffffffd600201f78 <memcpy>:
ffffffd600201f78:	00050793          	mv	a5,a0
ffffffd600201f7c:	0180006f          	j	ffffffd600201f94 <memcpy+0x1c>
ffffffd600201f80:	0005c703          	lbu	a4,0(a1)
ffffffd600201f84:	00e78023          	sb	a4,0(a5)
ffffffd600201f88:	fff60613          	addi	a2,a2,-1
ffffffd600201f8c:	00158593          	addi	a1,a1,1
ffffffd600201f90:	00178793          	addi	a5,a5,1
ffffffd600201f94:	0035f713          	andi	a4,a1,3
ffffffd600201f98:	00070463          	beqz	a4,ffffffd600201fa0 <memcpy+0x28>
ffffffd600201f9c:	fe0612e3          	bnez	a2,ffffffd600201f80 <memcpy+0x8>
ffffffd600201fa0:	0037f713          	andi	a4,a5,3
ffffffd600201fa4:	0e070063          	beqz	a4,ffffffd600202084 <memcpy+0x10c>
ffffffd600201fa8:	01f00693          	li	a3,31
ffffffd600201fac:	24c6fa63          	bgeu	a3,a2,ffffffd600202200 <memcpy+0x288>
ffffffd600201fb0:	00200693          	li	a3,2
ffffffd600201fb4:	14d70263          	beq	a4,a3,ffffffd6002020f8 <memcpy+0x180>
ffffffd600201fb8:	00300693          	li	a3,3
ffffffd600201fbc:	1cd70263          	beq	a4,a3,ffffffd600202180 <memcpy+0x208>
ffffffd600201fc0:	00100693          	li	a3,1
ffffffd600201fc4:	22d71e63          	bne	a4,a3,ffffffd600202200 <memcpy+0x288>
ffffffd600201fc8:	0005a703          	lw	a4,0(a1)
ffffffd600201fcc:	0005c683          	lbu	a3,0(a1)
ffffffd600201fd0:	00d78023          	sb	a3,0(a5)
ffffffd600201fd4:	0015c683          	lbu	a3,1(a1)
ffffffd600201fd8:	00d780a3          	sb	a3,1(a5)
ffffffd600201fdc:	0025c683          	lbu	a3,2(a1)
ffffffd600201fe0:	00d78123          	sb	a3,2(a5)
ffffffd600201fe4:	ffd60613          	addi	a2,a2,-3
ffffffd600201fe8:	00358593          	addi	a1,a1,3
ffffffd600201fec:	00378793          	addi	a5,a5,3
ffffffd600201ff0:	01000693          	li	a3,16
ffffffd600201ff4:	20c6f663          	bgeu	a3,a2,ffffffd600202200 <memcpy+0x288>
ffffffd600201ff8:	0015a683          	lw	a3,1(a1)
ffffffd600201ffc:	0187571b          	srliw	a4,a4,0x18
ffffffd600202000:	0086981b          	slliw	a6,a3,0x8
ffffffd600202004:	01076733          	or	a4,a4,a6
ffffffd600202008:	00e7a023          	sw	a4,0(a5)
ffffffd60020200c:	0055a703          	lw	a4,5(a1)
ffffffd600202010:	0186d69b          	srliw	a3,a3,0x18
ffffffd600202014:	0087181b          	slliw	a6,a4,0x8
ffffffd600202018:	0106e6b3          	or	a3,a3,a6
ffffffd60020201c:	00d7a223          	sw	a3,4(a5)
ffffffd600202020:	0095a683          	lw	a3,9(a1)
ffffffd600202024:	0187571b          	srliw	a4,a4,0x18
ffffffd600202028:	0086981b          	slliw	a6,a3,0x8
ffffffd60020202c:	01076733          	or	a4,a4,a6
ffffffd600202030:	00e7a423          	sw	a4,8(a5)
ffffffd600202034:	00d5a703          	lw	a4,13(a1)
ffffffd600202038:	0186d69b          	srliw	a3,a3,0x18
ffffffd60020203c:	0087181b          	slliw	a6,a4,0x8
ffffffd600202040:	0106e6b3          	or	a3,a3,a6
ffffffd600202044:	00d7a623          	sw	a3,12(a5)
ffffffd600202048:	01058593          	addi	a1,a1,16
ffffffd60020204c:	01078793          	addi	a5,a5,16
ffffffd600202050:	ff060613          	addi	a2,a2,-16
ffffffd600202054:	f9dff06f          	j	ffffffd600201ff0 <memcpy+0x78>
ffffffd600202058:	0005a703          	lw	a4,0(a1)
ffffffd60020205c:	00e7a023          	sw	a4,0(a5)
ffffffd600202060:	0045a703          	lw	a4,4(a1)
ffffffd600202064:	00e7a223          	sw	a4,4(a5)
ffffffd600202068:	0085a703          	lw	a4,8(a1)
ffffffd60020206c:	00e7a423          	sw	a4,8(a5)
ffffffd600202070:	00c5a703          	lw	a4,12(a1)
ffffffd600202074:	00e7a623          	sw	a4,12(a5)
ffffffd600202078:	01058593          	addi	a1,a1,16
ffffffd60020207c:	01078793          	addi	a5,a5,16
ffffffd600202080:	ff060613          	addi	a2,a2,-16
ffffffd600202084:	00f00713          	li	a4,15
ffffffd600202088:	fcc768e3          	bltu	a4,a2,ffffffd600202058 <memcpy+0xe0>
ffffffd60020208c:	00867713          	andi	a4,a2,8
ffffffd600202090:	00070e63          	beqz	a4,ffffffd6002020ac <memcpy+0x134>
ffffffd600202094:	0005a703          	lw	a4,0(a1)
ffffffd600202098:	00e7a023          	sw	a4,0(a5)
ffffffd60020209c:	0045a703          	lw	a4,4(a1)
ffffffd6002020a0:	00e7a223          	sw	a4,4(a5)
ffffffd6002020a4:	00878793          	addi	a5,a5,8
ffffffd6002020a8:	00858593          	addi	a1,a1,8
ffffffd6002020ac:	00467713          	andi	a4,a2,4
ffffffd6002020b0:	00070a63          	beqz	a4,ffffffd6002020c4 <memcpy+0x14c>
ffffffd6002020b4:	0005a703          	lw	a4,0(a1)
ffffffd6002020b8:	00e7a023          	sw	a4,0(a5)
ffffffd6002020bc:	00478793          	addi	a5,a5,4
ffffffd6002020c0:	00458593          	addi	a1,a1,4
ffffffd6002020c4:	00267713          	andi	a4,a2,2
ffffffd6002020c8:	00070e63          	beqz	a4,ffffffd6002020e4 <memcpy+0x16c>
ffffffd6002020cc:	0005c703          	lbu	a4,0(a1)
ffffffd6002020d0:	00e78023          	sb	a4,0(a5)
ffffffd6002020d4:	0015c703          	lbu	a4,1(a1)
ffffffd6002020d8:	00e780a3          	sb	a4,1(a5)
ffffffd6002020dc:	00258593          	addi	a1,a1,2
ffffffd6002020e0:	00278793          	addi	a5,a5,2
ffffffd6002020e4:	00167613          	andi	a2,a2,1
ffffffd6002020e8:	24060c63          	beqz	a2,ffffffd600202340 <memcpy+0x3c8>
ffffffd6002020ec:	0005c703          	lbu	a4,0(a1)
ffffffd6002020f0:	00e78023          	sb	a4,0(a5)
ffffffd6002020f4:	00008067          	ret
ffffffd6002020f8:	0005a703          	lw	a4,0(a1)
ffffffd6002020fc:	0005c683          	lbu	a3,0(a1)
ffffffd600202100:	00d78023          	sb	a3,0(a5)
ffffffd600202104:	0015c683          	lbu	a3,1(a1)
ffffffd600202108:	00d780a3          	sb	a3,1(a5)
ffffffd60020210c:	ffe60613          	addi	a2,a2,-2
ffffffd600202110:	00258593          	addi	a1,a1,2
ffffffd600202114:	00278793          	addi	a5,a5,2
ffffffd600202118:	01100693          	li	a3,17
ffffffd60020211c:	0ec6f263          	bgeu	a3,a2,ffffffd600202200 <memcpy+0x288>
ffffffd600202120:	0025a683          	lw	a3,2(a1)
ffffffd600202124:	0107571b          	srliw	a4,a4,0x10
ffffffd600202128:	0106981b          	slliw	a6,a3,0x10
ffffffd60020212c:	01076733          	or	a4,a4,a6
ffffffd600202130:	00e7a023          	sw	a4,0(a5)
ffffffd600202134:	0065a703          	lw	a4,6(a1)
ffffffd600202138:	0106d69b          	srliw	a3,a3,0x10
ffffffd60020213c:	0107181b          	slliw	a6,a4,0x10
ffffffd600202140:	0106e6b3          	or	a3,a3,a6
ffffffd600202144:	00d7a223          	sw	a3,4(a5)
ffffffd600202148:	00a5a683          	lw	a3,10(a1)
ffffffd60020214c:	0107571b          	srliw	a4,a4,0x10
ffffffd600202150:	0106981b          	slliw	a6,a3,0x10
ffffffd600202154:	01076733          	or	a4,a4,a6
ffffffd600202158:	00e7a423          	sw	a4,8(a5)
ffffffd60020215c:	00e5a703          	lw	a4,14(a1)
ffffffd600202160:	0106d69b          	srliw	a3,a3,0x10
ffffffd600202164:	0107181b          	slliw	a6,a4,0x10
ffffffd600202168:	0106e6b3          	or	a3,a3,a6
ffffffd60020216c:	00d7a623          	sw	a3,12(a5)
ffffffd600202170:	01058593          	addi	a1,a1,16
ffffffd600202174:	01078793          	addi	a5,a5,16
ffffffd600202178:	ff060613          	addi	a2,a2,-16
ffffffd60020217c:	f9dff06f          	j	ffffffd600202118 <memcpy+0x1a0>
ffffffd600202180:	0005a703          	lw	a4,0(a1)
ffffffd600202184:	0005c683          	lbu	a3,0(a1)
ffffffd600202188:	00d78023          	sb	a3,0(a5)
ffffffd60020218c:	fff60613          	addi	a2,a2,-1
ffffffd600202190:	00158593          	addi	a1,a1,1
ffffffd600202194:	00178793          	addi	a5,a5,1
ffffffd600202198:	01200693          	li	a3,18
ffffffd60020219c:	06c6f263          	bgeu	a3,a2,ffffffd600202200 <memcpy+0x288>
ffffffd6002021a0:	0035a683          	lw	a3,3(a1)
ffffffd6002021a4:	0087571b          	srliw	a4,a4,0x8
ffffffd6002021a8:	0186981b          	slliw	a6,a3,0x18
ffffffd6002021ac:	01076733          	or	a4,a4,a6
ffffffd6002021b0:	00e7a023          	sw	a4,0(a5)
ffffffd6002021b4:	0075a703          	lw	a4,7(a1)
ffffffd6002021b8:	0086d69b          	srliw	a3,a3,0x8
ffffffd6002021bc:	0187181b          	slliw	a6,a4,0x18
ffffffd6002021c0:	0106e6b3          	or	a3,a3,a6
ffffffd6002021c4:	00d7a223          	sw	a3,4(a5)
ffffffd6002021c8:	00b5a683          	lw	a3,11(a1)
ffffffd6002021cc:	0087571b          	srliw	a4,a4,0x8
ffffffd6002021d0:	0186981b          	slliw	a6,a3,0x18
ffffffd6002021d4:	01076733          	or	a4,a4,a6
ffffffd6002021d8:	00e7a423          	sw	a4,8(a5)
ffffffd6002021dc:	00f5a703          	lw	a4,15(a1)
ffffffd6002021e0:	0086d69b          	srliw	a3,a3,0x8
ffffffd6002021e4:	0187181b          	slliw	a6,a4,0x18
ffffffd6002021e8:	0106e6b3          	or	a3,a3,a6
ffffffd6002021ec:	00d7a623          	sw	a3,12(a5)
ffffffd6002021f0:	01058593          	addi	a1,a1,16
ffffffd6002021f4:	01078793          	addi	a5,a5,16
ffffffd6002021f8:	ff060613          	addi	a2,a2,-16
ffffffd6002021fc:	f9dff06f          	j	ffffffd600202198 <memcpy+0x220>
ffffffd600202200:	01067713          	andi	a4,a2,16
ffffffd600202204:	08070663          	beqz	a4,ffffffd600202290 <memcpy+0x318>
ffffffd600202208:	0005c703          	lbu	a4,0(a1)
ffffffd60020220c:	00e78023          	sb	a4,0(a5)
ffffffd600202210:	0015c703          	lbu	a4,1(a1)
ffffffd600202214:	00e780a3          	sb	a4,1(a5)
ffffffd600202218:	0025c703          	lbu	a4,2(a1)
ffffffd60020221c:	00e78123          	sb	a4,2(a5)
ffffffd600202220:	0035c703          	lbu	a4,3(a1)
ffffffd600202224:	00e781a3          	sb	a4,3(a5)
ffffffd600202228:	0045c703          	lbu	a4,4(a1)
ffffffd60020222c:	00e78223          	sb	a4,4(a5)
ffffffd600202230:	0055c703          	lbu	a4,5(a1)
ffffffd600202234:	00e782a3          	sb	a4,5(a5)
ffffffd600202238:	0065c703          	lbu	a4,6(a1)
ffffffd60020223c:	00e78323          	sb	a4,6(a5)
ffffffd600202240:	0075c703          	lbu	a4,7(a1)
ffffffd600202244:	00e783a3          	sb	a4,7(a5)
ffffffd600202248:	0085c703          	lbu	a4,8(a1)
ffffffd60020224c:	00e78423          	sb	a4,8(a5)
ffffffd600202250:	0095c703          	lbu	a4,9(a1)
ffffffd600202254:	00e784a3          	sb	a4,9(a5)
ffffffd600202258:	00a5c703          	lbu	a4,10(a1)
ffffffd60020225c:	00e78523          	sb	a4,10(a5)
ffffffd600202260:	00b5c703          	lbu	a4,11(a1)
ffffffd600202264:	00e785a3          	sb	a4,11(a5)
ffffffd600202268:	00c5c703          	lbu	a4,12(a1)
ffffffd60020226c:	00e78623          	sb	a4,12(a5)
ffffffd600202270:	00d5c703          	lbu	a4,13(a1)
ffffffd600202274:	00e786a3          	sb	a4,13(a5)
ffffffd600202278:	00e5c703          	lbu	a4,14(a1)
ffffffd60020227c:	00e78723          	sb	a4,14(a5)
ffffffd600202280:	00f5c703          	lbu	a4,15(a1)
ffffffd600202284:	00e787a3          	sb	a4,15(a5)
ffffffd600202288:	01058593          	addi	a1,a1,16
ffffffd60020228c:	01078793          	addi	a5,a5,16
ffffffd600202290:	00867713          	andi	a4,a2,8
ffffffd600202294:	04070663          	beqz	a4,ffffffd6002022e0 <memcpy+0x368>
ffffffd600202298:	0005c703          	lbu	a4,0(a1)
ffffffd60020229c:	00e78023          	sb	a4,0(a5)
ffffffd6002022a0:	0015c703          	lbu	a4,1(a1)
ffffffd6002022a4:	00e780a3          	sb	a4,1(a5)
ffffffd6002022a8:	0025c703          	lbu	a4,2(a1)
ffffffd6002022ac:	00e78123          	sb	a4,2(a5)
ffffffd6002022b0:	0035c703          	lbu	a4,3(a1)
ffffffd6002022b4:	00e781a3          	sb	a4,3(a5)
ffffffd6002022b8:	0045c703          	lbu	a4,4(a1)
ffffffd6002022bc:	00e78223          	sb	a4,4(a5)
ffffffd6002022c0:	0055c703          	lbu	a4,5(a1)
ffffffd6002022c4:	00e782a3          	sb	a4,5(a5)
ffffffd6002022c8:	0065c703          	lbu	a4,6(a1)
ffffffd6002022cc:	00e78323          	sb	a4,6(a5)
ffffffd6002022d0:	0075c703          	lbu	a4,7(a1)
ffffffd6002022d4:	00e783a3          	sb	a4,7(a5)
ffffffd6002022d8:	00858593          	addi	a1,a1,8
ffffffd6002022dc:	00878793          	addi	a5,a5,8
ffffffd6002022e0:	00467713          	andi	a4,a2,4
ffffffd6002022e4:	02070663          	beqz	a4,ffffffd600202310 <memcpy+0x398>
ffffffd6002022e8:	0005c703          	lbu	a4,0(a1)
ffffffd6002022ec:	00e78023          	sb	a4,0(a5)
ffffffd6002022f0:	0015c703          	lbu	a4,1(a1)
ffffffd6002022f4:	00e780a3          	sb	a4,1(a5)
ffffffd6002022f8:	0025c703          	lbu	a4,2(a1)
ffffffd6002022fc:	00e78123          	sb	a4,2(a5)
ffffffd600202300:	0035c703          	lbu	a4,3(a1)
ffffffd600202304:	00e781a3          	sb	a4,3(a5)
ffffffd600202308:	00458593          	addi	a1,a1,4
ffffffd60020230c:	00478793          	addi	a5,a5,4
ffffffd600202310:	00267713          	andi	a4,a2,2
ffffffd600202314:	00070e63          	beqz	a4,ffffffd600202330 <memcpy+0x3b8>
ffffffd600202318:	0005c703          	lbu	a4,0(a1)
ffffffd60020231c:	00e78023          	sb	a4,0(a5)
ffffffd600202320:	0015c703          	lbu	a4,1(a1)
ffffffd600202324:	00e780a3          	sb	a4,1(a5)
ffffffd600202328:	00258593          	addi	a1,a1,2
ffffffd60020232c:	00278793          	addi	a5,a5,2
ffffffd600202330:	00167613          	andi	a2,a2,1
ffffffd600202334:	00060663          	beqz	a2,ffffffd600202340 <memcpy+0x3c8>
ffffffd600202338:	0005c703          	lbu	a4,0(a1)
ffffffd60020233c:	00e78023          	sb	a4,0(a5)
ffffffd600202340:	00008067          	ret

ffffffd600202344 <memmove>:
ffffffd600202344:	12b50263          	beq	a0,a1,ffffffd600202468 <memmove+0x124>
ffffffd600202348:	40a58733          	sub	a4,a1,a0
ffffffd60020234c:	40c70733          	sub	a4,a4,a2
ffffffd600202350:	40c007b3          	neg	a5,a2
ffffffd600202354:	00179793          	slli	a5,a5,0x1
ffffffd600202358:	00e7fe63          	bgeu	a5,a4,ffffffd600202374 <memmove+0x30>
ffffffd60020235c:	08b57c63          	bgeu	a0,a1,ffffffd6002023f4 <memmove+0xb0>
ffffffd600202360:	00a5c7b3          	xor	a5,a1,a0
ffffffd600202364:	0077f793          	andi	a5,a5,7
ffffffd600202368:	02078263          	beqz	a5,ffffffd60020238c <memmove+0x48>
ffffffd60020236c:	00050793          	mv	a5,a0
ffffffd600202370:	07c0006f          	j	ffffffd6002023ec <memmove+0xa8>
ffffffd600202374:	ff010113          	addi	sp,sp,-16
ffffffd600202378:	00113423          	sd	ra,8(sp)
ffffffd60020237c:	bfdff0ef          	jal	ffffffd600201f78 <memcpy>
ffffffd600202380:	00813083          	ld	ra,8(sp)
ffffffd600202384:	01010113          	addi	sp,sp,16
ffffffd600202388:	00008067          	ret
ffffffd60020238c:	00050793          	mv	a5,a0
ffffffd600202390:	0077f713          	andi	a4,a5,7
ffffffd600202394:	02070c63          	beqz	a4,ffffffd6002023cc <memmove+0x88>
ffffffd600202398:	fff60713          	addi	a4,a2,-1
ffffffd60020239c:	0c060663          	beqz	a2,ffffffd600202468 <memmove+0x124>
ffffffd6002023a0:	0005c683          	lbu	a3,0(a1)
ffffffd6002023a4:	00d78023          	sb	a3,0(a5)
ffffffd6002023a8:	00158593          	addi	a1,a1,1
ffffffd6002023ac:	00178793          	addi	a5,a5,1
ffffffd6002023b0:	00070613          	mv	a2,a4
ffffffd6002023b4:	fddff06f          	j	ffffffd600202390 <memmove+0x4c>
ffffffd6002023b8:	0005b703          	ld	a4,0(a1)
ffffffd6002023bc:	00e7b023          	sd	a4,0(a5)
ffffffd6002023c0:	ff860613          	addi	a2,a2,-8
ffffffd6002023c4:	00878793          	addi	a5,a5,8
ffffffd6002023c8:	00858593          	addi	a1,a1,8
ffffffd6002023cc:	00700713          	li	a4,7
ffffffd6002023d0:	fec764e3          	bltu	a4,a2,ffffffd6002023b8 <memmove+0x74>
ffffffd6002023d4:	0180006f          	j	ffffffd6002023ec <memmove+0xa8>
ffffffd6002023d8:	0005c703          	lbu	a4,0(a1)
ffffffd6002023dc:	00e78023          	sb	a4,0(a5)
ffffffd6002023e0:	fff60613          	addi	a2,a2,-1
ffffffd6002023e4:	00158593          	addi	a1,a1,1
ffffffd6002023e8:	00178793          	addi	a5,a5,1
ffffffd6002023ec:	fe0616e3          	bnez	a2,ffffffd6002023d8 <memmove+0x94>
ffffffd6002023f0:	00008067          	ret
ffffffd6002023f4:	00a5c6b3          	xor	a3,a1,a0
ffffffd6002023f8:	0076f693          	andi	a3,a3,7
ffffffd6002023fc:	06069263          	bnez	a3,ffffffd600202460 <memmove+0x11c>
ffffffd600202400:	00c507b3          	add	a5,a0,a2
ffffffd600202404:	0077f793          	andi	a5,a5,7
ffffffd600202408:	02078c63          	beqz	a5,ffffffd600202440 <memmove+0xfc>
ffffffd60020240c:	fff60793          	addi	a5,a2,-1
ffffffd600202410:	04060c63          	beqz	a2,ffffffd600202468 <memmove+0x124>
ffffffd600202414:	00f50733          	add	a4,a0,a5
ffffffd600202418:	00f586b3          	add	a3,a1,a5
ffffffd60020241c:	0006c683          	lbu	a3,0(a3)
ffffffd600202420:	00d70023          	sb	a3,0(a4)
ffffffd600202424:	00078613          	mv	a2,a5
ffffffd600202428:	fd9ff06f          	j	ffffffd600202400 <memmove+0xbc>
ffffffd60020242c:	ff860613          	addi	a2,a2,-8
ffffffd600202430:	00c58733          	add	a4,a1,a2
ffffffd600202434:	00c507b3          	add	a5,a0,a2
ffffffd600202438:	00073703          	ld	a4,0(a4)
ffffffd60020243c:	00e7b023          	sd	a4,0(a5)
ffffffd600202440:	00700793          	li	a5,7
ffffffd600202444:	fec7e4e3          	bltu	a5,a2,ffffffd60020242c <memmove+0xe8>
ffffffd600202448:	0180006f          	j	ffffffd600202460 <memmove+0x11c>
ffffffd60020244c:	fff60613          	addi	a2,a2,-1
ffffffd600202450:	00c507b3          	add	a5,a0,a2
ffffffd600202454:	00c58733          	add	a4,a1,a2
ffffffd600202458:	00074703          	lbu	a4,0(a4)
ffffffd60020245c:	00e78023          	sb	a4,0(a5)
ffffffd600202460:	fe0616e3          	bnez	a2,ffffffd60020244c <memmove+0x108>
ffffffd600202464:	00008067          	ret
ffffffd600202468:	00008067          	ret

ffffffd60020246c <memset>:
ffffffd60020246c:	14060663          	beqz	a2,ffffffd6002025b8 <memset+0x14c>
ffffffd600202470:	0ff5f793          	zext.b	a5,a1
ffffffd600202474:	00f50023          	sb	a5,0(a0)
ffffffd600202478:	fff60713          	addi	a4,a2,-1
ffffffd60020247c:	00e50733          	add	a4,a0,a4
ffffffd600202480:	00f70023          	sb	a5,0(a4)
ffffffd600202484:	00200713          	li	a4,2
ffffffd600202488:	12c77863          	bgeu	a4,a2,ffffffd6002025b8 <memset+0x14c>
ffffffd60020248c:	00f500a3          	sb	a5,1(a0)
ffffffd600202490:	00f50123          	sb	a5,2(a0)
ffffffd600202494:	ffe60713          	addi	a4,a2,-2
ffffffd600202498:	00e50733          	add	a4,a0,a4
ffffffd60020249c:	00f70023          	sb	a5,0(a4)
ffffffd6002024a0:	ffd60713          	addi	a4,a2,-3
ffffffd6002024a4:	00e50733          	add	a4,a0,a4
ffffffd6002024a8:	00f70023          	sb	a5,0(a4)
ffffffd6002024ac:	00600713          	li	a4,6
ffffffd6002024b0:	10c77463          	bgeu	a4,a2,ffffffd6002025b8 <memset+0x14c>
ffffffd6002024b4:	00f501a3          	sb	a5,3(a0)
ffffffd6002024b8:	ffc60713          	addi	a4,a2,-4
ffffffd6002024bc:	00e50733          	add	a4,a0,a4
ffffffd6002024c0:	00f70023          	sb	a5,0(a4)
ffffffd6002024c4:	00800793          	li	a5,8
ffffffd6002024c8:	0ec7f863          	bgeu	a5,a2,ffffffd6002025b8 <memset+0x14c>
ffffffd6002024cc:	40a00733          	neg	a4,a0
ffffffd6002024d0:	00377713          	andi	a4,a4,3
ffffffd6002024d4:	00e507b3          	add	a5,a0,a4
ffffffd6002024d8:	40e60633          	sub	a2,a2,a4
ffffffd6002024dc:	ffc67613          	andi	a2,a2,-4
ffffffd6002024e0:	0ff5f593          	zext.b	a1,a1
ffffffd6002024e4:	0085969b          	slliw	a3,a1,0x8
ffffffd6002024e8:	00b686bb          	addw	a3,a3,a1
ffffffd6002024ec:	0106971b          	slliw	a4,a3,0x10
ffffffd6002024f0:	00d7073b          	addw	a4,a4,a3
ffffffd6002024f4:	00e7a023          	sw	a4,0(a5)
ffffffd6002024f8:	ffc60693          	addi	a3,a2,-4
ffffffd6002024fc:	00d786b3          	add	a3,a5,a3
ffffffd600202500:	00e6a023          	sw	a4,0(a3)
ffffffd600202504:	00800693          	li	a3,8
ffffffd600202508:	0ac6f863          	bgeu	a3,a2,ffffffd6002025b8 <memset+0x14c>
ffffffd60020250c:	00e7a223          	sw	a4,4(a5)
ffffffd600202510:	00e7a423          	sw	a4,8(a5)
ffffffd600202514:	ff460693          	addi	a3,a2,-12
ffffffd600202518:	00d786b3          	add	a3,a5,a3
ffffffd60020251c:	00e6a023          	sw	a4,0(a3)
ffffffd600202520:	ff860693          	addi	a3,a2,-8
ffffffd600202524:	00d786b3          	add	a3,a5,a3
ffffffd600202528:	00e6a023          	sw	a4,0(a3)
ffffffd60020252c:	01800693          	li	a3,24
ffffffd600202530:	08c6f463          	bgeu	a3,a2,ffffffd6002025b8 <memset+0x14c>
ffffffd600202534:	00e7a623          	sw	a4,12(a5)
ffffffd600202538:	00e7a823          	sw	a4,16(a5)
ffffffd60020253c:	00e7aa23          	sw	a4,20(a5)
ffffffd600202540:	00e7ac23          	sw	a4,24(a5)
ffffffd600202544:	fe460693          	addi	a3,a2,-28
ffffffd600202548:	00d786b3          	add	a3,a5,a3
ffffffd60020254c:	00e6a023          	sw	a4,0(a3)
ffffffd600202550:	fe860693          	addi	a3,a2,-24
ffffffd600202554:	00d786b3          	add	a3,a5,a3
ffffffd600202558:	00e6a023          	sw	a4,0(a3)
ffffffd60020255c:	fec60693          	addi	a3,a2,-20
ffffffd600202560:	00d786b3          	add	a3,a5,a3
ffffffd600202564:	00e6a023          	sw	a4,0(a3)
ffffffd600202568:	ff060693          	addi	a3,a2,-16
ffffffd60020256c:	00d786b3          	add	a3,a5,a3
ffffffd600202570:	00e6a023          	sw	a4,0(a3)
ffffffd600202574:	0047f693          	andi	a3,a5,4
ffffffd600202578:	01868693          	addi	a3,a3,24
ffffffd60020257c:	00d787b3          	add	a5,a5,a3
ffffffd600202580:	40d60633          	sub	a2,a2,a3
ffffffd600202584:	02071693          	slli	a3,a4,0x20
ffffffd600202588:	0206d693          	srli	a3,a3,0x20
ffffffd60020258c:	02071713          	slli	a4,a4,0x20
ffffffd600202590:	00d70733          	add	a4,a4,a3
ffffffd600202594:	01c0006f          	j	ffffffd6002025b0 <memset+0x144>
ffffffd600202598:	00e7b023          	sd	a4,0(a5)
ffffffd60020259c:	00e7b423          	sd	a4,8(a5)
ffffffd6002025a0:	00e7b823          	sd	a4,16(a5)
ffffffd6002025a4:	00e7bc23          	sd	a4,24(a5)
ffffffd6002025a8:	fe060613          	addi	a2,a2,-32
ffffffd6002025ac:	02078793          	addi	a5,a5,32
ffffffd6002025b0:	01f00693          	li	a3,31
ffffffd6002025b4:	fec6e2e3          	bltu	a3,a2,ffffffd600202598 <memset+0x12c>
ffffffd6002025b8:	00008067          	ret

ffffffd6002025bc <srand>:
ffffffd6002025bc:	fff5051b          	addiw	a0,a0,-1
ffffffd6002025c0:	02051513          	slli	a0,a0,0x20
ffffffd6002025c4:	02055513          	srli	a0,a0,0x20
ffffffd6002025c8:	00007797          	auipc	a5,0x7
ffffffd6002025cc:	a4a7bc23          	sd	a0,-1448(a5) # ffffffd600209020 <seed>
ffffffd6002025d0:	00008067          	ret

ffffffd6002025d4 <rand>:
ffffffd6002025d4:	00007697          	auipc	a3,0x7
ffffffd6002025d8:	a4c68693          	addi	a3,a3,-1460 # ffffffd600209020 <seed>
ffffffd6002025dc:	0006b503          	ld	a0,0(a3)
ffffffd6002025e0:	4c958737          	lui	a4,0x4c958
ffffffd6002025e4:	f2d70713          	addi	a4,a4,-211 # 4c957f2d <PHY_SIZE+0x44957f2d>
ffffffd6002025e8:	5851f7b7          	lui	a5,0x5851f
ffffffd6002025ec:	42d78793          	addi	a5,a5,1069 # 5851f42d <PHY_SIZE+0x5051f42d>
ffffffd6002025f0:	02079793          	slli	a5,a5,0x20
ffffffd6002025f4:	00e787b3          	add	a5,a5,a4
ffffffd6002025f8:	02f50533          	mul	a0,a0,a5
ffffffd6002025fc:	00150513          	addi	a0,a0,1
ffffffd600202600:	00a6b023          	sd	a0,0(a3)
ffffffd600202604:	02155513          	srli	a0,a0,0x21
ffffffd600202608:	00008067          	ret

ffffffd60020260c <fileno>:
ffffffd60020260c:	00052503          	lw	a0,0(a0)
ffffffd600202610:	00008067          	ret

ffffffd600202614 <fprintf>:
ffffffd600202614:	fb010113          	addi	sp,sp,-80
ffffffd600202618:	00113c23          	sd	ra,24(sp)
ffffffd60020261c:	02c13023          	sd	a2,32(sp)
ffffffd600202620:	02d13423          	sd	a3,40(sp)
ffffffd600202624:	02e13823          	sd	a4,48(sp)
ffffffd600202628:	02f13c23          	sd	a5,56(sp)
ffffffd60020262c:	05013023          	sd	a6,64(sp)
ffffffd600202630:	05113423          	sd	a7,72(sp)
ffffffd600202634:	02010613          	addi	a2,sp,32
ffffffd600202638:	00c13423          	sd	a2,8(sp)
ffffffd60020263c:	745000ef          	jal	ffffffd600203580 <vfprintf>
ffffffd600202640:	01813083          	ld	ra,24(sp)
ffffffd600202644:	05010113          	addi	sp,sp,80
ffffffd600202648:	00008067          	ret

ffffffd60020264c <fwrite>:
ffffffd60020264c:	ff010113          	addi	sp,sp,-16
ffffffd600202650:	00113423          	sd	ra,8(sp)
ffffffd600202654:	0106b783          	ld	a5,16(a3)
ffffffd600202658:	02c58633          	mul	a2,a1,a2
ffffffd60020265c:	00050593          	mv	a1,a0
ffffffd600202660:	00068513          	mv	a0,a3
ffffffd600202664:	000780e7          	jalr	a5
ffffffd600202668:	00813083          	ld	ra,8(sp)
ffffffd60020266c:	01010113          	addi	sp,sp,16
ffffffd600202670:	00008067          	ret

ffffffd600202674 <fputc>:
ffffffd600202674:	fe010113          	addi	sp,sp,-32
ffffffd600202678:	00113c23          	sd	ra,24(sp)
ffffffd60020267c:	00050793          	mv	a5,a0
ffffffd600202680:	00058513          	mv	a0,a1
ffffffd600202684:	00f12623          	sw	a5,12(sp)
ffffffd600202688:	0105b783          	ld	a5,16(a1)
ffffffd60020268c:	00100613          	li	a2,1
ffffffd600202690:	00c10593          	addi	a1,sp,12
ffffffd600202694:	000780e7          	jalr	a5
ffffffd600202698:	01813083          	ld	ra,24(sp)
ffffffd60020269c:	02010113          	addi	sp,sp,32
ffffffd6002026a0:	00008067          	ret

ffffffd6002026a4 <fputs>:
ffffffd6002026a4:	fe010113          	addi	sp,sp,-32
ffffffd6002026a8:	00113c23          	sd	ra,24(sp)
ffffffd6002026ac:	00813823          	sd	s0,16(sp)
ffffffd6002026b0:	00913423          	sd	s1,8(sp)
ffffffd6002026b4:	01213023          	sd	s2,0(sp)
ffffffd6002026b8:	00050913          	mv	s2,a0
ffffffd6002026bc:	00058413          	mv	s0,a1
ffffffd6002026c0:	0105b483          	ld	s1,16(a1)
ffffffd6002026c4:	054000ef          	jal	ffffffd600202718 <strlen>
ffffffd6002026c8:	00050613          	mv	a2,a0
ffffffd6002026cc:	00090593          	mv	a1,s2
ffffffd6002026d0:	00040513          	mv	a0,s0
ffffffd6002026d4:	000480e7          	jalr	s1
ffffffd6002026d8:	01813083          	ld	ra,24(sp)
ffffffd6002026dc:	01013403          	ld	s0,16(sp)
ffffffd6002026e0:	00813483          	ld	s1,8(sp)
ffffffd6002026e4:	00013903          	ld	s2,0(sp)
ffffffd6002026e8:	02010113          	addi	sp,sp,32
ffffffd6002026ec:	00008067          	ret

ffffffd6002026f0 <strcmp>:
ffffffd6002026f0:	00c0006f          	j	ffffffd6002026fc <strcmp+0xc>
ffffffd6002026f4:	00150513          	addi	a0,a0,1
ffffffd6002026f8:	00158593          	addi	a1,a1,1
ffffffd6002026fc:	00054783          	lbu	a5,0(a0)
ffffffd600202700:	00078663          	beqz	a5,ffffffd60020270c <strcmp+0x1c>
ffffffd600202704:	0005c703          	lbu	a4,0(a1)
ffffffd600202708:	fee786e3          	beq	a5,a4,ffffffd6002026f4 <strcmp+0x4>
ffffffd60020270c:	0005c503          	lbu	a0,0(a1)
ffffffd600202710:	40a7853b          	subw	a0,a5,a0
ffffffd600202714:	00008067          	ret

ffffffd600202718 <strlen>:
ffffffd600202718:	00050793          	mv	a5,a0
ffffffd60020271c:	0080006f          	j	ffffffd600202724 <strlen+0xc>
ffffffd600202720:	00178793          	addi	a5,a5,1
ffffffd600202724:	0077f713          	andi	a4,a5,7
ffffffd600202728:	00070c63          	beqz	a4,ffffffd600202740 <strlen+0x28>
ffffffd60020272c:	0007c703          	lbu	a4,0(a5)
ffffffd600202730:	fe0718e3          	bnez	a4,ffffffd600202720 <strlen+0x8>
ffffffd600202734:	40a78533          	sub	a0,a5,a0
ffffffd600202738:	00008067          	ret
ffffffd60020273c:	00878793          	addi	a5,a5,8
ffffffd600202740:	0007b683          	ld	a3,0(a5)
ffffffd600202744:	feff0637          	lui	a2,0xfeff0
ffffffd600202748:	eff60613          	addi	a2,a2,-257 # fffffffffefefeff <VM_DIRECT_END+0x29f6fefeff>
ffffffd60020274c:	02061713          	slli	a4,a2,0x20
ffffffd600202750:	00c70733          	add	a4,a4,a2
ffffffd600202754:	00e68733          	add	a4,a3,a4
ffffffd600202758:	fff6c693          	not	a3,a3
ffffffd60020275c:	00d77733          	and	a4,a4,a3
ffffffd600202760:	7f7f8637          	lui	a2,0x7f7f8
ffffffd600202764:	f7f60613          	addi	a2,a2,-129 # 7f7f7f7f <PHY_SIZE+0x777f7f7f>
ffffffd600202768:	02061693          	slli	a3,a2,0x20
ffffffd60020276c:	00c686b3          	add	a3,a3,a2
ffffffd600202770:	fff6c693          	not	a3,a3
ffffffd600202774:	00d77733          	and	a4,a4,a3
ffffffd600202778:	fc0702e3          	beqz	a4,ffffffd60020273c <strlen+0x24>
ffffffd60020277c:	0080006f          	j	ffffffd600202784 <strlen+0x6c>
ffffffd600202780:	00178793          	addi	a5,a5,1
ffffffd600202784:	0007c703          	lbu	a4,0(a5)
ffffffd600202788:	fe071ce3          	bnez	a4,ffffffd600202780 <strlen+0x68>
ffffffd60020278c:	40a78533          	sub	a0,a5,a0
ffffffd600202790:	00008067          	ret

ffffffd600202794 <strnlen>:
ffffffd600202794:	fe010113          	addi	sp,sp,-32
ffffffd600202798:	00113c23          	sd	ra,24(sp)
ffffffd60020279c:	00813823          	sd	s0,16(sp)
ffffffd6002027a0:	00913423          	sd	s1,8(sp)
ffffffd6002027a4:	00050413          	mv	s0,a0
ffffffd6002027a8:	00058613          	mv	a2,a1
ffffffd6002027ac:	00058493          	mv	s1,a1
ffffffd6002027b0:	00000593          	li	a1,0
ffffffd6002027b4:	f04ff0ef          	jal	ffffffd600201eb8 <memchr>
ffffffd6002027b8:	00050e63          	beqz	a0,ffffffd6002027d4 <strnlen+0x40>
ffffffd6002027bc:	40850533          	sub	a0,a0,s0
ffffffd6002027c0:	01813083          	ld	ra,24(sp)
ffffffd6002027c4:	01013403          	ld	s0,16(sp)
ffffffd6002027c8:	00813483          	ld	s1,8(sp)
ffffffd6002027cc:	02010113          	addi	sp,sp,32
ffffffd6002027d0:	00008067          	ret
ffffffd6002027d4:	00048513          	mv	a0,s1
ffffffd6002027d8:	fe9ff06f          	j	ffffffd6002027c0 <strnlen+0x2c>

ffffffd6002027dc <pop_arg>:
ffffffd6002027dc:	01000793          	li	a5,16
ffffffd6002027e0:	18f58863          	beq	a1,a5,ffffffd600202970 <pop_arg+0x194>
ffffffd6002027e4:	0ab7c063          	blt	a5,a1,ffffffd600202884 <pop_arg+0xa8>
ffffffd6002027e8:	00c00793          	li	a5,12
ffffffd6002027ec:	12f58e63          	beq	a1,a5,ffffffd600202928 <pop_arg+0x14c>
ffffffd6002027f0:	06b7c063          	blt	a5,a1,ffffffd600202850 <pop_arg+0x74>
ffffffd6002027f4:	00a00793          	li	a5,10
ffffffd6002027f8:	10f58c63          	beq	a1,a5,ffffffd600202910 <pop_arg+0x134>
ffffffd6002027fc:	02b7c863          	blt	a5,a1,ffffffd60020282c <pop_arg+0x50>
ffffffd600202800:	00800793          	li	a5,8
ffffffd600202804:	0ef58a63          	beq	a1,a5,ffffffd6002028f8 <pop_arg+0x11c>
ffffffd600202808:	00900793          	li	a5,9
ffffffd60020280c:	00f59e63          	bne	a1,a5,ffffffd600202828 <pop_arg+0x4c>
ffffffd600202810:	00063783          	ld	a5,0(a2)
ffffffd600202814:	00878713          	addi	a4,a5,8
ffffffd600202818:	00e63023          	sd	a4,0(a2)
ffffffd60020281c:	0007a783          	lw	a5,0(a5)
ffffffd600202820:	00f53023          	sd	a5,0(a0)
ffffffd600202824:	00008067          	ret
ffffffd600202828:	00008067          	ret
ffffffd60020282c:	00b00793          	li	a5,11
ffffffd600202830:	00f59e63          	bne	a1,a5,ffffffd60020284c <pop_arg+0x70>
ffffffd600202834:	00063783          	ld	a5,0(a2)
ffffffd600202838:	00878713          	addi	a4,a5,8
ffffffd60020283c:	00e63023          	sd	a4,0(a2)
ffffffd600202840:	0007b783          	ld	a5,0(a5)
ffffffd600202844:	00f53023          	sd	a5,0(a0)
ffffffd600202848:	00008067          	ret
ffffffd60020284c:	00008067          	ret
ffffffd600202850:	00e00793          	li	a5,14
ffffffd600202854:	0ef58663          	beq	a1,a5,ffffffd600202940 <pop_arg+0x164>
ffffffd600202858:	00f00793          	li	a5,15
ffffffd60020285c:	0ef58e63          	beq	a1,a5,ffffffd600202958 <pop_arg+0x17c>
ffffffd600202860:	00d00793          	li	a5,13
ffffffd600202864:	00f59e63          	bne	a1,a5,ffffffd600202880 <pop_arg+0xa4>
ffffffd600202868:	00063783          	ld	a5,0(a2)
ffffffd60020286c:	00878713          	addi	a4,a5,8
ffffffd600202870:	00e63023          	sd	a4,0(a2)
ffffffd600202874:	0007b783          	ld	a5,0(a5)
ffffffd600202878:	00f53023          	sd	a5,0(a0)
ffffffd60020287c:	00008067          	ret
ffffffd600202880:	00008067          	ret
ffffffd600202884:	01400793          	li	a5,20
ffffffd600202888:	12f58863          	beq	a1,a5,ffffffd6002029b8 <pop_arg+0x1dc>
ffffffd60020288c:	02b7cc63          	blt	a5,a1,ffffffd6002028c4 <pop_arg+0xe8>
ffffffd600202890:	01200793          	li	a5,18
ffffffd600202894:	0ef58a63          	beq	a1,a5,ffffffd600202988 <pop_arg+0x1ac>
ffffffd600202898:	01300793          	li	a5,19
ffffffd60020289c:	10f58263          	beq	a1,a5,ffffffd6002029a0 <pop_arg+0x1c4>
ffffffd6002028a0:	01100793          	li	a5,17
ffffffd6002028a4:	00f59e63          	bne	a1,a5,ffffffd6002028c0 <pop_arg+0xe4>
ffffffd6002028a8:	00063783          	ld	a5,0(a2)
ffffffd6002028ac:	00878713          	addi	a4,a5,8
ffffffd6002028b0:	00e63023          	sd	a4,0(a2)
ffffffd6002028b4:	0007c783          	lbu	a5,0(a5)
ffffffd6002028b8:	00f53023          	sd	a5,0(a0)
ffffffd6002028bc:	00008067          	ret
ffffffd6002028c0:	00008067          	ret
ffffffd6002028c4:	01600793          	li	a5,22
ffffffd6002028c8:	10f58463          	beq	a1,a5,ffffffd6002029d0 <pop_arg+0x1f4>
ffffffd6002028cc:	01700793          	li	a5,23
ffffffd6002028d0:	10f58c63          	beq	a1,a5,ffffffd6002029e8 <pop_arg+0x20c>
ffffffd6002028d4:	01500793          	li	a5,21
ffffffd6002028d8:	00f59e63          	bne	a1,a5,ffffffd6002028f4 <pop_arg+0x118>
ffffffd6002028dc:	00063783          	ld	a5,0(a2)
ffffffd6002028e0:	00878713          	addi	a4,a5,8
ffffffd6002028e4:	00e63023          	sd	a4,0(a2)
ffffffd6002028e8:	0007b783          	ld	a5,0(a5)
ffffffd6002028ec:	00f53023          	sd	a5,0(a0)
ffffffd6002028f0:	00008067          	ret
ffffffd6002028f4:	00008067          	ret
ffffffd6002028f8:	00063783          	ld	a5,0(a2)
ffffffd6002028fc:	00878713          	addi	a4,a5,8
ffffffd600202900:	00e63023          	sd	a4,0(a2)
ffffffd600202904:	0007b783          	ld	a5,0(a5)
ffffffd600202908:	00f53023          	sd	a5,0(a0)
ffffffd60020290c:	00008067          	ret
ffffffd600202910:	00063783          	ld	a5,0(a2)
ffffffd600202914:	00878713          	addi	a4,a5,8
ffffffd600202918:	00e63023          	sd	a4,0(a2)
ffffffd60020291c:	0007e783          	lwu	a5,0(a5)
ffffffd600202920:	00f53023          	sd	a5,0(a0)
ffffffd600202924:	00008067          	ret
ffffffd600202928:	00063783          	ld	a5,0(a2)
ffffffd60020292c:	00878713          	addi	a4,a5,8
ffffffd600202930:	00e63023          	sd	a4,0(a2)
ffffffd600202934:	0007b783          	ld	a5,0(a5)
ffffffd600202938:	00f53023          	sd	a5,0(a0)
ffffffd60020293c:	00008067          	ret
ffffffd600202940:	00063783          	ld	a5,0(a2)
ffffffd600202944:	00878713          	addi	a4,a5,8
ffffffd600202948:	00e63023          	sd	a4,0(a2)
ffffffd60020294c:	00079783          	lh	a5,0(a5)
ffffffd600202950:	00f53023          	sd	a5,0(a0)
ffffffd600202954:	00008067          	ret
ffffffd600202958:	00063783          	ld	a5,0(a2)
ffffffd60020295c:	00878713          	addi	a4,a5,8
ffffffd600202960:	00e63023          	sd	a4,0(a2)
ffffffd600202964:	0007d783          	lhu	a5,0(a5)
ffffffd600202968:	00f53023          	sd	a5,0(a0)
ffffffd60020296c:	00008067          	ret
ffffffd600202970:	00063783          	ld	a5,0(a2)
ffffffd600202974:	00878713          	addi	a4,a5,8
ffffffd600202978:	00e63023          	sd	a4,0(a2)
ffffffd60020297c:	00078783          	lb	a5,0(a5)
ffffffd600202980:	00f53023          	sd	a5,0(a0)
ffffffd600202984:	00008067          	ret
ffffffd600202988:	00063783          	ld	a5,0(a2)
ffffffd60020298c:	00878713          	addi	a4,a5,8
ffffffd600202990:	00e63023          	sd	a4,0(a2)
ffffffd600202994:	0007b783          	ld	a5,0(a5)
ffffffd600202998:	00f53023          	sd	a5,0(a0)
ffffffd60020299c:	00008067          	ret
ffffffd6002029a0:	00063783          	ld	a5,0(a2)
ffffffd6002029a4:	00878713          	addi	a4,a5,8
ffffffd6002029a8:	00e63023          	sd	a4,0(a2)
ffffffd6002029ac:	0007b783          	ld	a5,0(a5)
ffffffd6002029b0:	00f53023          	sd	a5,0(a0)
ffffffd6002029b4:	00008067          	ret
ffffffd6002029b8:	00063783          	ld	a5,0(a2)
ffffffd6002029bc:	00878713          	addi	a4,a5,8
ffffffd6002029c0:	00e63023          	sd	a4,0(a2)
ffffffd6002029c4:	0007b783          	ld	a5,0(a5)
ffffffd6002029c8:	00f53023          	sd	a5,0(a0)
ffffffd6002029cc:	00008067          	ret
ffffffd6002029d0:	00063783          	ld	a5,0(a2)
ffffffd6002029d4:	00878713          	addi	a4,a5,8
ffffffd6002029d8:	00e63023          	sd	a4,0(a2)
ffffffd6002029dc:	0007b783          	ld	a5,0(a5)
ffffffd6002029e0:	00f53023          	sd	a5,0(a0)
ffffffd6002029e4:	00008067          	ret
ffffffd6002029e8:	00063783          	ld	a5,0(a2)
ffffffd6002029ec:	00878713          	addi	a4,a5,8
ffffffd6002029f0:	00e63023          	sd	a4,0(a2)
ffffffd6002029f4:	0007b783          	ld	a5,0(a5)
ffffffd6002029f8:	00f53023          	sd	a5,0(a0)
ffffffd6002029fc:	00008067          	ret

ffffffd600202a00 <out>:
ffffffd600202a00:	ff010113          	addi	sp,sp,-16
ffffffd600202a04:	00113423          	sd	ra,8(sp)
ffffffd600202a08:	01053783          	ld	a5,16(a0)
ffffffd600202a0c:	000780e7          	jalr	a5
ffffffd600202a10:	00813083          	ld	ra,8(sp)
ffffffd600202a14:	01010113          	addi	sp,sp,16
ffffffd600202a18:	00008067          	ret

ffffffd600202a1c <fmt_x>:
ffffffd600202a1c:	00050793          	mv	a5,a0
ffffffd600202a20:	00058513          	mv	a0,a1
ffffffd600202a24:	0280006f          	j	ffffffd600202a4c <fmt_x+0x30>
ffffffd600202a28:	00f7f693          	andi	a3,a5,15
ffffffd600202a2c:	00002717          	auipc	a4,0x2
ffffffd600202a30:	d5470713          	addi	a4,a4,-684 # ffffffd600204780 <xdigits>
ffffffd600202a34:	00d70733          	add	a4,a4,a3
ffffffd600202a38:	00074703          	lbu	a4,0(a4)
ffffffd600202a3c:	fff50513          	addi	a0,a0,-1
ffffffd600202a40:	00c76733          	or	a4,a4,a2
ffffffd600202a44:	00e50023          	sb	a4,0(a0)
ffffffd600202a48:	0047d793          	srli	a5,a5,0x4
ffffffd600202a4c:	fc079ee3          	bnez	a5,ffffffd600202a28 <fmt_x+0xc>
ffffffd600202a50:	00008067          	ret

ffffffd600202a54 <fmt_o>:
ffffffd600202a54:	00050793          	mv	a5,a0
ffffffd600202a58:	00058513          	mv	a0,a1
ffffffd600202a5c:	0180006f          	j	ffffffd600202a74 <fmt_o+0x20>
ffffffd600202a60:	0077f713          	andi	a4,a5,7
ffffffd600202a64:	fff50513          	addi	a0,a0,-1
ffffffd600202a68:	03070713          	addi	a4,a4,48
ffffffd600202a6c:	00e50023          	sb	a4,0(a0)
ffffffd600202a70:	0037d793          	srli	a5,a5,0x3
ffffffd600202a74:	fe0796e3          	bnez	a5,ffffffd600202a60 <fmt_o+0xc>
ffffffd600202a78:	00008067          	ret

ffffffd600202a7c <fmt_u>:
ffffffd600202a7c:	00050613          	mv	a2,a0
ffffffd600202a80:	00058513          	mv	a0,a1
ffffffd600202a84:	03c0006f          	j	ffffffd600202ac0 <fmt_u+0x44>
ffffffd600202a88:	ccccd737          	lui	a4,0xccccd
ffffffd600202a8c:	ccd70713          	addi	a4,a4,-819 # ffffffffcccccccd <VM_DIRECT_END+0x29c4cccccd>
ffffffd600202a90:	02071793          	slli	a5,a4,0x20
ffffffd600202a94:	00e787b3          	add	a5,a5,a4
ffffffd600202a98:	02f637b3          	mulhu	a5,a2,a5
ffffffd600202a9c:	0037d713          	srli	a4,a5,0x3
ffffffd600202aa0:	00271693          	slli	a3,a4,0x2
ffffffd600202aa4:	00e68733          	add	a4,a3,a4
ffffffd600202aa8:	00171713          	slli	a4,a4,0x1
ffffffd600202aac:	40e60733          	sub	a4,a2,a4
ffffffd600202ab0:	fff50513          	addi	a0,a0,-1
ffffffd600202ab4:	0307071b          	addiw	a4,a4,48
ffffffd600202ab8:	00e50023          	sb	a4,0(a0)
ffffffd600202abc:	0037d613          	srli	a2,a5,0x3
ffffffd600202ac0:	fc0614e3          	bnez	a2,ffffffd600202a88 <fmt_u+0xc>
ffffffd600202ac4:	00008067          	ret

ffffffd600202ac8 <getint>:
ffffffd600202ac8:	00050813          	mv	a6,a0
ffffffd600202acc:	00000513          	li	a0,0
ffffffd600202ad0:	0100006f          	j	ffffffd600202ae0 <getint+0x18>
ffffffd600202ad4:	fff00513          	li	a0,-1
ffffffd600202ad8:	00178793          	addi	a5,a5,1
ffffffd600202adc:	00f83023          	sd	a5,0(a6)
ffffffd600202ae0:	00083783          	ld	a5,0(a6)
ffffffd600202ae4:	0007c683          	lbu	a3,0(a5)
ffffffd600202ae8:	fd06861b          	addiw	a2,a3,-48
ffffffd600202aec:	00900713          	li	a4,9
ffffffd600202af0:	04c76263          	bltu	a4,a2,ffffffd600202b34 <getint+0x6c>
ffffffd600202af4:	0cccd737          	lui	a4,0xcccd
ffffffd600202af8:	ccc70713          	addi	a4,a4,-820 # ccccccc <PHY_SIZE+0x4cccccc>
ffffffd600202afc:	fca74ce3          	blt	a4,a0,ffffffd600202ad4 <getint+0xc>
ffffffd600202b00:	fd06869b          	addiw	a3,a3,-48
ffffffd600202b04:	0025161b          	slliw	a2,a0,0x2
ffffffd600202b08:	00a6063b          	addw	a2,a2,a0
ffffffd600202b0c:	0016161b          	slliw	a2,a2,0x1
ffffffd600202b10:	40c0073b          	negw	a4,a2
ffffffd600202b14:	800005b7          	lui	a1,0x80000
ffffffd600202b18:	fff5859b          	addiw	a1,a1,-1 # 7fffffff <PHY_SIZE+0x77ffffff>
ffffffd600202b1c:	40c5863b          	subw	a2,a1,a2
ffffffd600202b20:	00d64663          	blt	a2,a3,ffffffd600202b2c <getint+0x64>
ffffffd600202b24:	40e6853b          	subw	a0,a3,a4
ffffffd600202b28:	fb1ff06f          	j	ffffffd600202ad8 <getint+0x10>
ffffffd600202b2c:	fff00513          	li	a0,-1
ffffffd600202b30:	fa9ff06f          	j	ffffffd600202ad8 <getint+0x10>
ffffffd600202b34:	00008067          	ret

ffffffd600202b38 <pad>:
ffffffd600202b38:	000127b7          	lui	a5,0x12
ffffffd600202b3c:	00f77733          	and	a4,a4,a5
ffffffd600202b40:	08071063          	bnez	a4,ffffffd600202bc0 <pad+0x88>
ffffffd600202b44:	ee010113          	addi	sp,sp,-288
ffffffd600202b48:	10113c23          	sd	ra,280(sp)
ffffffd600202b4c:	10913423          	sd	s1,264(sp)
ffffffd600202b50:	00050493          	mv	s1,a0
ffffffd600202b54:	00c6ea63          	bltu	a3,a2,ffffffd600202b68 <pad+0x30>
ffffffd600202b58:	11813083          	ld	ra,280(sp)
ffffffd600202b5c:	10813483          	ld	s1,264(sp)
ffffffd600202b60:	12010113          	addi	sp,sp,288
ffffffd600202b64:	00008067          	ret
ffffffd600202b68:	10813823          	sd	s0,272(sp)
ffffffd600202b6c:	40d60433          	sub	s0,a2,a3
ffffffd600202b70:	00040613          	mv	a2,s0
ffffffd600202b74:	10000793          	li	a5,256
ffffffd600202b78:	0087f463          	bgeu	a5,s0,ffffffd600202b80 <pad+0x48>
ffffffd600202b7c:	00078613          	mv	a2,a5
ffffffd600202b80:	00010513          	mv	a0,sp
ffffffd600202b84:	8e9ff0ef          	jal	ffffffd60020246c <memset>
ffffffd600202b88:	0180006f          	j	ffffffd600202ba0 <pad+0x68>
ffffffd600202b8c:	10000613          	li	a2,256
ffffffd600202b90:	00010593          	mv	a1,sp
ffffffd600202b94:	00048513          	mv	a0,s1
ffffffd600202b98:	e69ff0ef          	jal	ffffffd600202a00 <out>
ffffffd600202b9c:	f0040413          	addi	s0,s0,-256
ffffffd600202ba0:	0ff00793          	li	a5,255
ffffffd600202ba4:	fe87e4e3          	bltu	a5,s0,ffffffd600202b8c <pad+0x54>
ffffffd600202ba8:	00040613          	mv	a2,s0
ffffffd600202bac:	00010593          	mv	a1,sp
ffffffd600202bb0:	00048513          	mv	a0,s1
ffffffd600202bb4:	e4dff0ef          	jal	ffffffd600202a00 <out>
ffffffd600202bb8:	11013403          	ld	s0,272(sp)
ffffffd600202bbc:	f9dff06f          	j	ffffffd600202b58 <pad+0x20>
ffffffd600202bc0:	00008067          	ret

ffffffd600202bc4 <printf_core>:
ffffffd600202bc4:	f3010113          	addi	sp,sp,-208
ffffffd600202bc8:	0c113423          	sd	ra,200(sp)
ffffffd600202bcc:	0c813023          	sd	s0,192(sp)
ffffffd600202bd0:	0a913c23          	sd	s1,184(sp)
ffffffd600202bd4:	0b213823          	sd	s2,176(sp)
ffffffd600202bd8:	0b313423          	sd	s3,168(sp)
ffffffd600202bdc:	0b413023          	sd	s4,160(sp)
ffffffd600202be0:	09513c23          	sd	s5,152(sp)
ffffffd600202be4:	09613823          	sd	s6,144(sp)
ffffffd600202be8:	09713423          	sd	s7,136(sp)
ffffffd600202bec:	09813023          	sd	s8,128(sp)
ffffffd600202bf0:	07913c23          	sd	s9,120(sp)
ffffffd600202bf4:	07a13823          	sd	s10,112(sp)
ffffffd600202bf8:	07b13423          	sd	s11,104(sp)
ffffffd600202bfc:	00050b13          	mv	s6,a0
ffffffd600202c00:	00c13423          	sd	a2,8(sp)
ffffffd600202c04:	00d13c23          	sd	a3,24(sp)
ffffffd600202c08:	02e13023          	sd	a4,32(sp)
ffffffd600202c0c:	04b13c23          	sd	a1,88(sp)
ffffffd600202c10:	00000413          	li	s0,0
ffffffd600202c14:	00000a93          	li	s5,0
ffffffd600202c18:	00000d93          	li	s11,0
ffffffd600202c1c:	0780006f          	j	ffffffd600202c94 <printf_core+0xd0>
ffffffd600202c20:	00140413          	addi	s0,s0,1
ffffffd600202c24:	04813c23          	sd	s0,88(sp)
ffffffd600202c28:	05813403          	ld	s0,88(sp)
ffffffd600202c2c:	00044783          	lbu	a5,0(s0)
ffffffd600202c30:	00078e63          	beqz	a5,ffffffd600202c4c <printf_core+0x88>
ffffffd600202c34:	fdb78793          	addi	a5,a5,-37 # 11fdb <PGSIZE+0x10fdb>
ffffffd600202c38:	fe0794e3          	bnez	a5,ffffffd600202c20 <printf_core+0x5c>
ffffffd600202c3c:	0100006f          	j	ffffffd600202c4c <printf_core+0x88>
ffffffd600202c40:	00140413          	addi	s0,s0,1
ffffffd600202c44:	00278793          	addi	a5,a5,2
ffffffd600202c48:	04f13c23          	sd	a5,88(sp)
ffffffd600202c4c:	05813783          	ld	a5,88(sp)
ffffffd600202c50:	0007c683          	lbu	a3,0(a5)
ffffffd600202c54:	02500713          	li	a4,37
ffffffd600202c58:	00e69663          	bne	a3,a4,ffffffd600202c64 <printf_core+0xa0>
ffffffd600202c5c:	0017c683          	lbu	a3,1(a5)
ffffffd600202c60:	fee680e3          	beq	a3,a4,ffffffd600202c40 <printf_core+0x7c>
ffffffd600202c64:	41440433          	sub	s0,s0,s4
ffffffd600202c68:	800009b7          	lui	s3,0x80000
ffffffd600202c6c:	fff9899b          	addiw	s3,s3,-1 # 7fffffff <PHY_SIZE+0x77ffffff>
ffffffd600202c70:	417989bb          	subw	s3,s3,s7
ffffffd600202c74:	0689c4e3          	blt	s3,s0,ffffffd6002034dc <printf_core+0x918>
ffffffd600202c78:	0004041b          	sext.w	s0,s0
ffffffd600202c7c:	000b0a63          	beqz	s6,ffffffd600202c90 <printf_core+0xcc>
ffffffd600202c80:	00040613          	mv	a2,s0
ffffffd600202c84:	000a0593          	mv	a1,s4
ffffffd600202c88:	000b0513          	mv	a0,s6
ffffffd600202c8c:	d75ff0ef          	jal	ffffffd600202a00 <out>
ffffffd600202c90:	02040c63          	beqz	s0,ffffffd600202cc8 <printf_core+0x104>
ffffffd600202c94:	800007b7          	lui	a5,0x80000
ffffffd600202c98:	fff7879b          	addiw	a5,a5,-1 # 7fffffff <PHY_SIZE+0x77ffffff>
ffffffd600202c9c:	415787bb          	subw	a5,a5,s5
ffffffd600202ca0:	0287cae3          	blt	a5,s0,ffffffd6002034d4 <printf_core+0x910>
ffffffd600202ca4:	008a8bbb          	addw	s7,s5,s0
ffffffd600202ca8:	000b8a93          	mv	s5,s7
ffffffd600202cac:	05813a03          	ld	s4,88(sp)
ffffffd600202cb0:	000a4783          	lbu	a5,0(s4)
ffffffd600202cb4:	f6079ae3          	bnez	a5,ffffffd600202c28 <printf_core+0x64>
ffffffd600202cb8:	040b14e3          	bnez	s6,ffffffd600203500 <printf_core+0x93c>
ffffffd600202cbc:	0a0d8ae3          	beqz	s11,ffffffd600203570 <printf_core+0x9ac>
ffffffd600202cc0:	00100413          	li	s0,1
ffffffd600202cc4:	7c00006f          	j	ffffffd600203484 <printf_core+0x8c0>
ffffffd600202cc8:	05813783          	ld	a5,88(sp)
ffffffd600202ccc:	0017cc03          	lbu	s8,1(a5)
ffffffd600202cd0:	fd0c069b          	addiw	a3,s8,-48
ffffffd600202cd4:	00900713          	li	a4,9
ffffffd600202cd8:	00d76863          	bltu	a4,a3,ffffffd600202ce8 <printf_core+0x124>
ffffffd600202cdc:	0027c683          	lbu	a3,2(a5)
ffffffd600202ce0:	02400713          	li	a4,36
ffffffd600202ce4:	00e68c63          	beq	a3,a4,ffffffd600202cfc <printf_core+0x138>
ffffffd600202ce8:	00178793          	addi	a5,a5,1
ffffffd600202cec:	04f13c23          	sd	a5,88(sp)
ffffffd600202cf0:	fff00c13          	li	s8,-1
ffffffd600202cf4:	00000493          	li	s1,0
ffffffd600202cf8:	0300006f          	j	ffffffd600202d28 <printf_core+0x164>
ffffffd600202cfc:	fd0c0c1b          	addiw	s8,s8,-48
ffffffd600202d00:	00378793          	addi	a5,a5,3
ffffffd600202d04:	04f13c23          	sd	a5,88(sp)
ffffffd600202d08:	00100793          	li	a5,1
ffffffd600202d0c:	00078d93          	mv	s11,a5
ffffffd600202d10:	fe5ff06f          	j	ffffffd600202cf4 <printf_core+0x130>
ffffffd600202d14:	00100793          	li	a5,1
ffffffd600202d18:	00d797bb          	sllw	a5,a5,a3
ffffffd600202d1c:	0097e4b3          	or	s1,a5,s1
ffffffd600202d20:	00170713          	addi	a4,a4,1
ffffffd600202d24:	04e13c23          	sd	a4,88(sp)
ffffffd600202d28:	05813703          	ld	a4,88(sp)
ffffffd600202d2c:	00074603          	lbu	a2,0(a4)
ffffffd600202d30:	fe06069b          	addiw	a3,a2,-32
ffffffd600202d34:	01f00793          	li	a5,31
ffffffd600202d38:	00d7ec63          	bltu	a5,a3,ffffffd600202d50 <printf_core+0x18c>
ffffffd600202d3c:	000137b7          	lui	a5,0x13
ffffffd600202d40:	8097879b          	addiw	a5,a5,-2039 # 12809 <PGSIZE+0x11809>
ffffffd600202d44:	00d7d7bb          	srlw	a5,a5,a3
ffffffd600202d48:	0017f793          	andi	a5,a5,1
ffffffd600202d4c:	fc0794e3          	bnez	a5,ffffffd600202d14 <printf_core+0x150>
ffffffd600202d50:	02a00793          	li	a5,42
ffffffd600202d54:	0af61a63          	bne	a2,a5,ffffffd600202e08 <printf_core+0x244>
ffffffd600202d58:	00174783          	lbu	a5,1(a4)
ffffffd600202d5c:	fd07861b          	addiw	a2,a5,-48
ffffffd600202d60:	00900693          	li	a3,9
ffffffd600202d64:	00c6e863          	bltu	a3,a2,ffffffd600202d74 <printf_core+0x1b0>
ffffffd600202d68:	00274683          	lbu	a3,2(a4)
ffffffd600202d6c:	02400713          	li	a4,36
ffffffd600202d70:	04e68063          	beq	a3,a4,ffffffd600202db0 <printf_core+0x1ec>
ffffffd600202d74:	760d9863          	bnez	s11,ffffffd6002034e4 <printf_core+0x920>
ffffffd600202d78:	080b0463          	beqz	s6,ffffffd600202e00 <printf_core+0x23c>
ffffffd600202d7c:	00813683          	ld	a3,8(sp)
ffffffd600202d80:	0006b783          	ld	a5,0(a3)
ffffffd600202d84:	00878713          	addi	a4,a5,8
ffffffd600202d88:	00e6b023          	sd	a4,0(a3)
ffffffd600202d8c:	0007ad03          	lw	s10,0(a5)
ffffffd600202d90:	05813783          	ld	a5,88(sp)
ffffffd600202d94:	00178793          	addi	a5,a5,1
ffffffd600202d98:	04f13c23          	sd	a5,88(sp)
ffffffd600202d9c:	060d5e63          	bgez	s10,ffffffd600202e18 <printf_core+0x254>
ffffffd600202da0:	000027b7          	lui	a5,0x2
ffffffd600202da4:	00f4e4b3          	or	s1,s1,a5
ffffffd600202da8:	41a00d3b          	negw	s10,s10
ffffffd600202dac:	06c0006f          	j	ffffffd600202e18 <printf_core+0x254>
ffffffd600202db0:	020b0863          	beqz	s6,ffffffd600202de0 <printf_core+0x21c>
ffffffd600202db4:	00379793          	slli	a5,a5,0x3
ffffffd600202db8:	e8078793          	addi	a5,a5,-384 # 1e80 <PGSIZE+0xe80>
ffffffd600202dbc:	01813703          	ld	a4,24(sp)
ffffffd600202dc0:	00f707b3          	add	a5,a4,a5
ffffffd600202dc4:	0007ad03          	lw	s10,0(a5)
ffffffd600202dc8:	05813783          	ld	a5,88(sp)
ffffffd600202dcc:	00378793          	addi	a5,a5,3
ffffffd600202dd0:	04f13c23          	sd	a5,88(sp)
ffffffd600202dd4:	00100793          	li	a5,1
ffffffd600202dd8:	00078d93          	mv	s11,a5
ffffffd600202ddc:	fc1ff06f          	j	ffffffd600202d9c <printf_core+0x1d8>
ffffffd600202de0:	00279793          	slli	a5,a5,0x2
ffffffd600202de4:	f4078793          	addi	a5,a5,-192
ffffffd600202de8:	02013703          	ld	a4,32(sp)
ffffffd600202dec:	00f707b3          	add	a5,a4,a5
ffffffd600202df0:	00900713          	li	a4,9
ffffffd600202df4:	00e7a023          	sw	a4,0(a5)
ffffffd600202df8:	00040d13          	mv	s10,s0
ffffffd600202dfc:	fcdff06f          	j	ffffffd600202dc8 <printf_core+0x204>
ffffffd600202e00:	00040d13          	mv	s10,s0
ffffffd600202e04:	f8dff06f          	j	ffffffd600202d90 <printf_core+0x1cc>
ffffffd600202e08:	05810513          	addi	a0,sp,88
ffffffd600202e0c:	cbdff0ef          	jal	ffffffd600202ac8 <getint>
ffffffd600202e10:	00050d13          	mv	s10,a0
ffffffd600202e14:	6c054c63          	bltz	a0,ffffffd6002034ec <printf_core+0x928>
ffffffd600202e18:	05813783          	ld	a5,88(sp)
ffffffd600202e1c:	0007c703          	lbu	a4,0(a5)
ffffffd600202e20:	02e00693          	li	a3,46
ffffffd600202e24:	0ad71a63          	bne	a4,a3,ffffffd600202ed8 <printf_core+0x314>
ffffffd600202e28:	0017c603          	lbu	a2,1(a5)
ffffffd600202e2c:	02a00693          	li	a3,42
ffffffd600202e30:	0ad61463          	bne	a2,a3,ffffffd600202ed8 <printf_core+0x314>
ffffffd600202e34:	0027c703          	lbu	a4,2(a5)
ffffffd600202e38:	fd07061b          	addiw	a2,a4,-48
ffffffd600202e3c:	00900693          	li	a3,9
ffffffd600202e40:	00c6e863          	bltu	a3,a2,ffffffd600202e50 <printf_core+0x28c>
ffffffd600202e44:	0037c683          	lbu	a3,3(a5)
ffffffd600202e48:	02400793          	li	a5,36
ffffffd600202e4c:	02f68e63          	beq	a3,a5,ffffffd600202e88 <printf_core+0x2c4>
ffffffd600202e50:	6a0d9263          	bnez	s11,ffffffd6002034f4 <printf_core+0x930>
ffffffd600202e54:	060b0e63          	beqz	s6,ffffffd600202ed0 <printf_core+0x30c>
ffffffd600202e58:	00813683          	ld	a3,8(sp)
ffffffd600202e5c:	0006b783          	ld	a5,0(a3)
ffffffd600202e60:	00878713          	addi	a4,a5,8
ffffffd600202e64:	00e6b023          	sd	a4,0(a3)
ffffffd600202e68:	0007ac83          	lw	s9,0(a5)
ffffffd600202e6c:	05813783          	ld	a5,88(sp)
ffffffd600202e70:	00278793          	addi	a5,a5,2
ffffffd600202e74:	04f13c23          	sd	a5,88(sp)
ffffffd600202e78:	fffcc793          	not	a5,s9
ffffffd600202e7c:	01f7d79b          	srliw	a5,a5,0x1f
ffffffd600202e80:	00f13823          	sd	a5,16(sp)
ffffffd600202e84:	0640006f          	j	ffffffd600202ee8 <printf_core+0x324>
ffffffd600202e88:	020b0463          	beqz	s6,ffffffd600202eb0 <printf_core+0x2ec>
ffffffd600202e8c:	00371793          	slli	a5,a4,0x3
ffffffd600202e90:	e8078793          	addi	a5,a5,-384
ffffffd600202e94:	01813703          	ld	a4,24(sp)
ffffffd600202e98:	00f707b3          	add	a5,a4,a5
ffffffd600202e9c:	0007ac83          	lw	s9,0(a5)
ffffffd600202ea0:	05813783          	ld	a5,88(sp)
ffffffd600202ea4:	00478793          	addi	a5,a5,4
ffffffd600202ea8:	04f13c23          	sd	a5,88(sp)
ffffffd600202eac:	fcdff06f          	j	ffffffd600202e78 <printf_core+0x2b4>
ffffffd600202eb0:	00271793          	slli	a5,a4,0x2
ffffffd600202eb4:	f4078793          	addi	a5,a5,-192
ffffffd600202eb8:	02013703          	ld	a4,32(sp)
ffffffd600202ebc:	00f707b3          	add	a5,a4,a5
ffffffd600202ec0:	00900713          	li	a4,9
ffffffd600202ec4:	00e7a023          	sw	a4,0(a5)
ffffffd600202ec8:	00040c93          	mv	s9,s0
ffffffd600202ecc:	fd5ff06f          	j	ffffffd600202ea0 <printf_core+0x2dc>
ffffffd600202ed0:	00040c93          	mv	s9,s0
ffffffd600202ed4:	f99ff06f          	j	ffffffd600202e6c <printf_core+0x2a8>
ffffffd600202ed8:	02e00693          	li	a3,46
ffffffd600202edc:	00d70a63          	beq	a4,a3,ffffffd600202ef0 <printf_core+0x32c>
ffffffd600202ee0:	00813823          	sd	s0,16(sp)
ffffffd600202ee4:	fff00c93          	li	s9,-1
ffffffd600202ee8:	00000913          	li	s2,0
ffffffd600202eec:	0280006f          	j	ffffffd600202f14 <printf_core+0x350>
ffffffd600202ef0:	00178793          	addi	a5,a5,1
ffffffd600202ef4:	04f13c23          	sd	a5,88(sp)
ffffffd600202ef8:	05810513          	addi	a0,sp,88
ffffffd600202efc:	bcdff0ef          	jal	ffffffd600202ac8 <getint>
ffffffd600202f00:	00050c93          	mv	s9,a0
ffffffd600202f04:	00100793          	li	a5,1
ffffffd600202f08:	00f13823          	sd	a5,16(sp)
ffffffd600202f0c:	fddff06f          	j	ffffffd600202ee8 <printf_core+0x324>
ffffffd600202f10:	00078913          	mv	s2,a5
ffffffd600202f14:	05813703          	ld	a4,88(sp)
ffffffd600202f18:	00074783          	lbu	a5,0(a4)
ffffffd600202f1c:	fbf7879b          	addiw	a5,a5,-65
ffffffd600202f20:	03900693          	li	a3,57
ffffffd600202f24:	5cf6ec63          	bltu	a3,a5,ffffffd6002034fc <printf_core+0x938>
ffffffd600202f28:	00170793          	addi	a5,a4,1
ffffffd600202f2c:	04f13c23          	sd	a5,88(sp)
ffffffd600202f30:	00074703          	lbu	a4,0(a4)
ffffffd600202f34:	fbf7071b          	addiw	a4,a4,-65
ffffffd600202f38:	02091693          	slli	a3,s2,0x20
ffffffd600202f3c:	0206d693          	srli	a3,a3,0x20
ffffffd600202f40:	03a00793          	li	a5,58
ffffffd600202f44:	02f686b3          	mul	a3,a3,a5
ffffffd600202f48:	00002797          	auipc	a5,0x2
ffffffd600202f4c:	84878793          	addi	a5,a5,-1976 # ffffffd600204790 <states>
ffffffd600202f50:	00d787b3          	add	a5,a5,a3
ffffffd600202f54:	00e787b3          	add	a5,a5,a4
ffffffd600202f58:	0007c583          	lbu	a1,0(a5)
ffffffd600202f5c:	0005879b          	sext.w	a5,a1
ffffffd600202f60:	fff5869b          	addiw	a3,a1,-1
ffffffd600202f64:	00600713          	li	a4,6
ffffffd600202f68:	fad774e3          	bgeu	a4,a3,ffffffd600202f10 <printf_core+0x34c>
ffffffd600202f6c:	5c078a63          	beqz	a5,ffffffd600203540 <printf_core+0x97c>
ffffffd600202f70:	01800713          	li	a4,24
ffffffd600202f74:	02e78263          	beq	a5,a4,ffffffd600202f98 <printf_core+0x3d4>
ffffffd600202f78:	0a0c4e63          	bltz	s8,ffffffd600203034 <printf_core+0x470>
ffffffd600202f7c:	0a0b0263          	beqz	s6,ffffffd600203020 <printf_core+0x45c>
ffffffd600202f80:	003c1793          	slli	a5,s8,0x3
ffffffd600202f84:	01813703          	ld	a4,24(sp)
ffffffd600202f88:	00f707b3          	add	a5,a4,a5
ffffffd600202f8c:	0007b783          	ld	a5,0(a5)
ffffffd600202f90:	04f13823          	sd	a5,80(sp)
ffffffd600202f94:	0080006f          	j	ffffffd600202f9c <printf_core+0x3d8>
ffffffd600202f98:	5a0c5863          	bgez	s8,ffffffd600203548 <printf_core+0x984>
ffffffd600202f9c:	ce0b0ce3          	beqz	s6,ffffffd600202c94 <printf_core+0xd0>
ffffffd600202fa0:	05813783          	ld	a5,88(sp)
ffffffd600202fa4:	fff7c783          	lbu	a5,-1(a5)
ffffffd600202fa8:	00078c1b          	sext.w	s8,a5
ffffffd600202fac:	00002737          	lui	a4,0x2
ffffffd600202fb0:	00e4f733          	and	a4,s1,a4
ffffffd600202fb4:	00070863          	beqz	a4,ffffffd600202fc4 <printf_core+0x400>
ffffffd600202fb8:	ffff0737          	lui	a4,0xffff0
ffffffd600202fbc:	fff70713          	addi	a4,a4,-1 # fffffffffffeffff <VM_DIRECT_END+0x29f7feffff>
ffffffd600202fc0:	00e4f4b3          	and	s1,s1,a4
ffffffd600202fc4:	06f00713          	li	a4,111
ffffffd600202fc8:	32e78063          	beq	a5,a4,ffffffd6002032e8 <printf_core+0x724>
ffffffd600202fcc:	0ef76463          	bltu	a4,a5,ffffffd6002030b4 <printf_core+0x4f0>
ffffffd600202fd0:	06400713          	li	a4,100
ffffffd600202fd4:	34e78863          	beq	a5,a4,ffffffd600203324 <printf_core+0x760>
ffffffd600202fd8:	08f76463          	bltu	a4,a5,ffffffd600203060 <printf_core+0x49c>
ffffffd600202fdc:	05800713          	li	a4,88
ffffffd600202fe0:	22e78863          	beq	a5,a4,ffffffd600203210 <printf_core+0x64c>
ffffffd600202fe4:	06300713          	li	a4,99
ffffffd600202fe8:	06e79063          	bne	a5,a4,ffffffd600203048 <printf_core+0x484>
ffffffd600202fec:	05013783          	ld	a5,80(sp)
ffffffd600202ff0:	04f107a3          	sb	a5,79(sp)
ffffffd600202ff4:	ffff07b7          	lui	a5,0xffff0
ffffffd600202ff8:	fff78793          	addi	a5,a5,-1 # fffffffffffeffff <VM_DIRECT_END+0x29f7feffff>
ffffffd600202ffc:	00f4f4b3          	and	s1,s1,a5
ffffffd600203000:	00040c13          	mv	s8,s0
ffffffd600203004:	00001797          	auipc	a5,0x1
ffffffd600203008:	6d478793          	addi	a5,a5,1748 # ffffffd6002046d8 <_srodata+0x6d8>
ffffffd60020300c:	02f13423          	sd	a5,40(sp)
ffffffd600203010:	00100c93          	li	s9,1
ffffffd600203014:	05010913          	addi	s2,sp,80
ffffffd600203018:	04f10a13          	addi	s4,sp,79
ffffffd60020301c:	11c0006f          	j	ffffffd600203138 <printf_core+0x574>
ffffffd600203020:	002c1793          	slli	a5,s8,0x2
ffffffd600203024:	02013703          	ld	a4,32(sp)
ffffffd600203028:	00f707b3          	add	a5,a4,a5
ffffffd60020302c:	00b7a023          	sw	a1,0(a5)
ffffffd600203030:	f6dff06f          	j	ffffffd600202f9c <printf_core+0x3d8>
ffffffd600203034:	500b0e63          	beqz	s6,ffffffd600203550 <printf_core+0x98c>
ffffffd600203038:	00813603          	ld	a2,8(sp)
ffffffd60020303c:	05010513          	addi	a0,sp,80
ffffffd600203040:	f9cff0ef          	jal	ffffffd6002027dc <pop_arg>
ffffffd600203044:	f59ff06f          	j	ffffffd600202f9c <printf_core+0x3d8>
ffffffd600203048:	00040c13          	mv	s8,s0
ffffffd60020304c:	00001797          	auipc	a5,0x1
ffffffd600203050:	68c78793          	addi	a5,a5,1676 # ffffffd6002046d8 <_srodata+0x6d8>
ffffffd600203054:	02f13423          	sd	a5,40(sp)
ffffffd600203058:	05010913          	addi	s2,sp,80
ffffffd60020305c:	0dc0006f          	j	ffffffd600203138 <printf_core+0x574>
ffffffd600203060:	06900713          	li	a4,105
ffffffd600203064:	2ce78063          	beq	a5,a4,ffffffd600203324 <printf_core+0x760>
ffffffd600203068:	06e00713          	li	a4,110
ffffffd60020306c:	02e79863          	bne	a5,a4,ffffffd60020309c <printf_core+0x4d8>
ffffffd600203070:	00300793          	li	a5,3
ffffffd600203074:	24f90863          	beq	s2,a5,ffffffd6002032c4 <printf_core+0x700>
ffffffd600203078:	2127e863          	bltu	a5,s2,ffffffd600203288 <printf_core+0x6c4>
ffffffd60020307c:	00100793          	li	a5,1
ffffffd600203080:	22f90663          	beq	s2,a5,ffffffd6002032ac <printf_core+0x6e8>
ffffffd600203084:	00200793          	li	a5,2
ffffffd600203088:	22f90863          	beq	s2,a5,ffffffd6002032b8 <printf_core+0x6f4>
ffffffd60020308c:	c00914e3          	bnez	s2,ffffffd600202c94 <printf_core+0xd0>
ffffffd600203090:	05013783          	ld	a5,80(sp)
ffffffd600203094:	0177a023          	sw	s7,0(a5)
ffffffd600203098:	bfdff06f          	j	ffffffd600202c94 <printf_core+0xd0>
ffffffd60020309c:	00040c13          	mv	s8,s0
ffffffd6002030a0:	00001797          	auipc	a5,0x1
ffffffd6002030a4:	63878793          	addi	a5,a5,1592 # ffffffd6002046d8 <_srodata+0x6d8>
ffffffd6002030a8:	02f13423          	sd	a5,40(sp)
ffffffd6002030ac:	05010913          	addi	s2,sp,80
ffffffd6002030b0:	0880006f          	j	ffffffd600203138 <printf_core+0x574>
ffffffd6002030b4:	07300713          	li	a4,115
ffffffd6002030b8:	32e78863          	beq	a5,a4,ffffffd6002033e8 <printf_core+0x824>
ffffffd6002030bc:	12f77a63          	bgeu	a4,a5,ffffffd6002031f0 <printf_core+0x62c>
ffffffd6002030c0:	07500713          	li	a4,117
ffffffd6002030c4:	1ae79263          	bne	a5,a4,ffffffd600203268 <printf_core+0x6a4>
ffffffd6002030c8:	00001797          	auipc	a5,0x1
ffffffd6002030cc:	61078793          	addi	a5,a5,1552 # ffffffd6002046d8 <_srodata+0x6d8>
ffffffd6002030d0:	02f13423          	sd	a5,40(sp)
ffffffd6002030d4:	05010593          	addi	a1,sp,80
ffffffd6002030d8:	05013503          	ld	a0,80(sp)
ffffffd6002030dc:	9a1ff0ef          	jal	ffffffd600202a7c <fmt_u>
ffffffd6002030e0:	00050a13          	mv	s4,a0
ffffffd6002030e4:	00040c13          	mv	s8,s0
ffffffd6002030e8:	01013683          	ld	a3,16(sp)
ffffffd6002030ec:	00d037b3          	snez	a5,a3
ffffffd6002030f0:	01fcd71b          	srliw	a4,s9,0x1f
ffffffd6002030f4:	00e7f7b3          	and	a5,a5,a4
ffffffd6002030f8:	46079063          	bnez	a5,ffffffd600203558 <printf_core+0x994>
ffffffd6002030fc:	00068863          	beqz	a3,ffffffd60020310c <printf_core+0x548>
ffffffd600203100:	ffff07b7          	lui	a5,0xffff0
ffffffd600203104:	fff78793          	addi	a5,a5,-1 # fffffffffffeffff <VM_DIRECT_END+0x29f7feffff>
ffffffd600203108:	00f4f4b3          	and	s1,s1,a5
ffffffd60020310c:	05013703          	ld	a4,80(sp)
ffffffd600203110:	00071463          	bnez	a4,ffffffd600203118 <printf_core+0x554>
ffffffd600203114:	340c8263          	beqz	s9,ffffffd600203458 <printf_core+0x894>
ffffffd600203118:	05010793          	addi	a5,sp,80
ffffffd60020311c:	414787b3          	sub	a5,a5,s4
ffffffd600203120:	00173713          	seqz	a4,a4
ffffffd600203124:	00e787b3          	add	a5,a5,a4
ffffffd600203128:	00fcd463          	bge	s9,a5,ffffffd600203130 <printf_core+0x56c>
ffffffd60020312c:	00078c93          	mv	s9,a5
ffffffd600203130:	000c8c9b          	sext.w	s9,s9
ffffffd600203134:	05010913          	addi	s2,sp,80
ffffffd600203138:	41490933          	sub	s2,s2,s4
ffffffd60020313c:	012cd463          	bge	s9,s2,ffffffd600203144 <printf_core+0x580>
ffffffd600203140:	00090c9b          	sext.w	s9,s2
ffffffd600203144:	800007b7          	lui	a5,0x80000
ffffffd600203148:	fff7879b          	addiw	a5,a5,-1 # 7fffffff <PHY_SIZE+0x77ffffff>
ffffffd60020314c:	418787bb          	subw	a5,a5,s8
ffffffd600203150:	4197c863          	blt	a5,s9,ffffffd600203560 <printf_core+0x99c>
ffffffd600203154:	018c8bbb          	addw	s7,s9,s8
ffffffd600203158:	317d4663          	blt	s10,s7,ffffffd600203464 <printf_core+0x8a0>
ffffffd60020315c:	000d0413          	mv	s0,s10
ffffffd600203160:	4089c463          	blt	s3,s0,ffffffd600203568 <printf_core+0x9a4>
ffffffd600203164:	00048713          	mv	a4,s1
ffffffd600203168:	000b8693          	mv	a3,s7
ffffffd60020316c:	00040613          	mv	a2,s0
ffffffd600203170:	02000593          	li	a1,32
ffffffd600203174:	000b0513          	mv	a0,s6
ffffffd600203178:	9c1ff0ef          	jal	ffffffd600202b38 <pad>
ffffffd60020317c:	000c0613          	mv	a2,s8
ffffffd600203180:	02813583          	ld	a1,40(sp)
ffffffd600203184:	000b0513          	mv	a0,s6
ffffffd600203188:	879ff0ef          	jal	ffffffd600202a00 <out>
ffffffd60020318c:	00010737          	lui	a4,0x10
ffffffd600203190:	00e4c733          	xor	a4,s1,a4
ffffffd600203194:	000b8693          	mv	a3,s7
ffffffd600203198:	00040613          	mv	a2,s0
ffffffd60020319c:	03000593          	li	a1,48
ffffffd6002031a0:	000b0513          	mv	a0,s6
ffffffd6002031a4:	995ff0ef          	jal	ffffffd600202b38 <pad>
ffffffd6002031a8:	00000713          	li	a4,0
ffffffd6002031ac:	00090693          	mv	a3,s2
ffffffd6002031b0:	000c8613          	mv	a2,s9
ffffffd6002031b4:	03000593          	li	a1,48
ffffffd6002031b8:	000b0513          	mv	a0,s6
ffffffd6002031bc:	97dff0ef          	jal	ffffffd600202b38 <pad>
ffffffd6002031c0:	00090613          	mv	a2,s2
ffffffd6002031c4:	000a0593          	mv	a1,s4
ffffffd6002031c8:	000b0513          	mv	a0,s6
ffffffd6002031cc:	835ff0ef          	jal	ffffffd600202a00 <out>
ffffffd6002031d0:	00002737          	lui	a4,0x2
ffffffd6002031d4:	00e4c733          	xor	a4,s1,a4
ffffffd6002031d8:	000b8693          	mv	a3,s7
ffffffd6002031dc:	00040613          	mv	a2,s0
ffffffd6002031e0:	02000593          	li	a1,32
ffffffd6002031e4:	000b0513          	mv	a0,s6
ffffffd6002031e8:	951ff0ef          	jal	ffffffd600202b38 <pad>
ffffffd6002031ec:	aa9ff06f          	j	ffffffd600202c94 <printf_core+0xd0>
ffffffd6002031f0:	07000713          	li	a4,112
ffffffd6002031f4:	04e79e63          	bne	a5,a4,ffffffd600203250 <printf_core+0x68c>
ffffffd6002031f8:	01000793          	li	a5,16
ffffffd6002031fc:	00fcf463          	bgeu	s9,a5,ffffffd600203204 <printf_core+0x640>
ffffffd600203200:	00078c93          	mv	s9,a5
ffffffd600203204:	000c8c9b          	sext.w	s9,s9
ffffffd600203208:	0084e493          	ori	s1,s1,8
ffffffd60020320c:	07800c13          	li	s8,120
ffffffd600203210:	020c7613          	andi	a2,s8,32
ffffffd600203214:	05010593          	addi	a1,sp,80
ffffffd600203218:	05013503          	ld	a0,80(sp)
ffffffd60020321c:	801ff0ef          	jal	ffffffd600202a1c <fmt_x>
ffffffd600203220:	00050a13          	mv	s4,a0
ffffffd600203224:	05013783          	ld	a5,80(sp)
ffffffd600203228:	16078863          	beqz	a5,ffffffd600203398 <printf_core+0x7d4>
ffffffd60020322c:	0084f793          	andi	a5,s1,8
ffffffd600203230:	16078e63          	beqz	a5,ffffffd6002033ac <printf_core+0x7e8>
ffffffd600203234:	404c5c1b          	sraiw	s8,s8,0x4
ffffffd600203238:	00001797          	auipc	a5,0x1
ffffffd60020323c:	4a078793          	addi	a5,a5,1184 # ffffffd6002046d8 <_srodata+0x6d8>
ffffffd600203240:	018787b3          	add	a5,a5,s8
ffffffd600203244:	02f13423          	sd	a5,40(sp)
ffffffd600203248:	00200c13          	li	s8,2
ffffffd60020324c:	e9dff06f          	j	ffffffd6002030e8 <printf_core+0x524>
ffffffd600203250:	00040c13          	mv	s8,s0
ffffffd600203254:	00001797          	auipc	a5,0x1
ffffffd600203258:	48478793          	addi	a5,a5,1156 # ffffffd6002046d8 <_srodata+0x6d8>
ffffffd60020325c:	02f13423          	sd	a5,40(sp)
ffffffd600203260:	05010913          	addi	s2,sp,80
ffffffd600203264:	ed5ff06f          	j	ffffffd600203138 <printf_core+0x574>
ffffffd600203268:	07800713          	li	a4,120
ffffffd60020326c:	fae782e3          	beq	a5,a4,ffffffd600203210 <printf_core+0x64c>
ffffffd600203270:	00040c13          	mv	s8,s0
ffffffd600203274:	00001797          	auipc	a5,0x1
ffffffd600203278:	46478793          	addi	a5,a5,1124 # ffffffd6002046d8 <_srodata+0x6d8>
ffffffd60020327c:	02f13423          	sd	a5,40(sp)
ffffffd600203280:	05010913          	addi	s2,sp,80
ffffffd600203284:	eb5ff06f          	j	ffffffd600203138 <printf_core+0x574>
ffffffd600203288:	00500793          	li	a5,5
ffffffd60020328c:	04f90263          	beq	s2,a5,ffffffd6002032d0 <printf_core+0x70c>
ffffffd600203290:	00600793          	li	a5,6
ffffffd600203294:	04f90463          	beq	s2,a5,ffffffd6002032dc <printf_core+0x718>
ffffffd600203298:	00400793          	li	a5,4
ffffffd60020329c:	9ef91ce3          	bne	s2,a5,ffffffd600202c94 <printf_core+0xd0>
ffffffd6002032a0:	05013783          	ld	a5,80(sp)
ffffffd6002032a4:	01778023          	sb	s7,0(a5)
ffffffd6002032a8:	9edff06f          	j	ffffffd600202c94 <printf_core+0xd0>
ffffffd6002032ac:	05013783          	ld	a5,80(sp)
ffffffd6002032b0:	0177b023          	sd	s7,0(a5)
ffffffd6002032b4:	9e1ff06f          	j	ffffffd600202c94 <printf_core+0xd0>
ffffffd6002032b8:	05013783          	ld	a5,80(sp)
ffffffd6002032bc:	0177b023          	sd	s7,0(a5)
ffffffd6002032c0:	9d5ff06f          	j	ffffffd600202c94 <printf_core+0xd0>
ffffffd6002032c4:	05013783          	ld	a5,80(sp)
ffffffd6002032c8:	01779023          	sh	s7,0(a5)
ffffffd6002032cc:	9c9ff06f          	j	ffffffd600202c94 <printf_core+0xd0>
ffffffd6002032d0:	05013783          	ld	a5,80(sp)
ffffffd6002032d4:	0177b023          	sd	s7,0(a5)
ffffffd6002032d8:	9bdff06f          	j	ffffffd600202c94 <printf_core+0xd0>
ffffffd6002032dc:	05013783          	ld	a5,80(sp)
ffffffd6002032e0:	0177b023          	sd	s7,0(a5)
ffffffd6002032e4:	9b1ff06f          	j	ffffffd600202c94 <printf_core+0xd0>
ffffffd6002032e8:	05010593          	addi	a1,sp,80
ffffffd6002032ec:	05013503          	ld	a0,80(sp)
ffffffd6002032f0:	f64ff0ef          	jal	ffffffd600202a54 <fmt_o>
ffffffd6002032f4:	00050a13          	mv	s4,a0
ffffffd6002032f8:	0084f793          	andi	a5,s1,8
ffffffd6002032fc:	0c078263          	beqz	a5,ffffffd6002033c0 <printf_core+0x7fc>
ffffffd600203300:	05010793          	addi	a5,sp,80
ffffffd600203304:	40a787b3          	sub	a5,a5,a0
ffffffd600203308:	0d97c663          	blt	a5,s9,ffffffd6002033d4 <printf_core+0x810>
ffffffd60020330c:	00178c9b          	addiw	s9,a5,1
ffffffd600203310:	00040c13          	mv	s8,s0
ffffffd600203314:	00001797          	auipc	a5,0x1
ffffffd600203318:	3c478793          	addi	a5,a5,964 # ffffffd6002046d8 <_srodata+0x6d8>
ffffffd60020331c:	02f13423          	sd	a5,40(sp)
ffffffd600203320:	dc9ff06f          	j	ffffffd6002030e8 <printf_core+0x524>
ffffffd600203324:	05013783          	ld	a5,80(sp)
ffffffd600203328:	0207c863          	bltz	a5,ffffffd600203358 <printf_core+0x794>
ffffffd60020332c:	000017b7          	lui	a5,0x1
ffffffd600203330:	80078793          	addi	a5,a5,-2048 # 800 <PGSIZE-0x800>
ffffffd600203334:	00f4f7b3          	and	a5,s1,a5
ffffffd600203338:	02079e63          	bnez	a5,ffffffd600203374 <printf_core+0x7b0>
ffffffd60020333c:	0014f793          	andi	a5,s1,1
ffffffd600203340:	04078463          	beqz	a5,ffffffd600203388 <printf_core+0x7c4>
ffffffd600203344:	00100413          	li	s0,1
ffffffd600203348:	00001797          	auipc	a5,0x1
ffffffd60020334c:	39278793          	addi	a5,a5,914 # ffffffd6002046da <_srodata+0x6da>
ffffffd600203350:	02f13423          	sd	a5,40(sp)
ffffffd600203354:	d81ff06f          	j	ffffffd6002030d4 <printf_core+0x510>
ffffffd600203358:	40f007b3          	neg	a5,a5
ffffffd60020335c:	04f13823          	sd	a5,80(sp)
ffffffd600203360:	00100413          	li	s0,1
ffffffd600203364:	00001797          	auipc	a5,0x1
ffffffd600203368:	37478793          	addi	a5,a5,884 # ffffffd6002046d8 <_srodata+0x6d8>
ffffffd60020336c:	02f13423          	sd	a5,40(sp)
ffffffd600203370:	d65ff06f          	j	ffffffd6002030d4 <printf_core+0x510>
ffffffd600203374:	00100413          	li	s0,1
ffffffd600203378:	00001797          	auipc	a5,0x1
ffffffd60020337c:	36178793          	addi	a5,a5,865 # ffffffd6002046d9 <_srodata+0x6d9>
ffffffd600203380:	02f13423          	sd	a5,40(sp)
ffffffd600203384:	d51ff06f          	j	ffffffd6002030d4 <printf_core+0x510>
ffffffd600203388:	00001797          	auipc	a5,0x1
ffffffd60020338c:	35078793          	addi	a5,a5,848 # ffffffd6002046d8 <_srodata+0x6d8>
ffffffd600203390:	02f13423          	sd	a5,40(sp)
ffffffd600203394:	d41ff06f          	j	ffffffd6002030d4 <printf_core+0x510>
ffffffd600203398:	00040c13          	mv	s8,s0
ffffffd60020339c:	00001797          	auipc	a5,0x1
ffffffd6002033a0:	33c78793          	addi	a5,a5,828 # ffffffd6002046d8 <_srodata+0x6d8>
ffffffd6002033a4:	02f13423          	sd	a5,40(sp)
ffffffd6002033a8:	d41ff06f          	j	ffffffd6002030e8 <printf_core+0x524>
ffffffd6002033ac:	00040c13          	mv	s8,s0
ffffffd6002033b0:	00001797          	auipc	a5,0x1
ffffffd6002033b4:	32878793          	addi	a5,a5,808 # ffffffd6002046d8 <_srodata+0x6d8>
ffffffd6002033b8:	02f13423          	sd	a5,40(sp)
ffffffd6002033bc:	d2dff06f          	j	ffffffd6002030e8 <printf_core+0x524>
ffffffd6002033c0:	00040c13          	mv	s8,s0
ffffffd6002033c4:	00001797          	auipc	a5,0x1
ffffffd6002033c8:	31478793          	addi	a5,a5,788 # ffffffd6002046d8 <_srodata+0x6d8>
ffffffd6002033cc:	02f13423          	sd	a5,40(sp)
ffffffd6002033d0:	d19ff06f          	j	ffffffd6002030e8 <printf_core+0x524>
ffffffd6002033d4:	00040c13          	mv	s8,s0
ffffffd6002033d8:	00001797          	auipc	a5,0x1
ffffffd6002033dc:	30078793          	addi	a5,a5,768 # ffffffd6002046d8 <_srodata+0x6d8>
ffffffd6002033e0:	02f13423          	sd	a5,40(sp)
ffffffd6002033e4:	d05ff06f          	j	ffffffd6002030e8 <printf_core+0x524>
ffffffd6002033e8:	05013a03          	ld	s4,80(sp)
ffffffd6002033ec:	040a0263          	beqz	s4,ffffffd600203430 <printf_core+0x86c>
ffffffd6002033f0:	040cc663          	bltz	s9,ffffffd60020343c <printf_core+0x878>
ffffffd6002033f4:	000c8593          	mv	a1,s9
ffffffd6002033f8:	000a0513          	mv	a0,s4
ffffffd6002033fc:	b98ff0ef          	jal	ffffffd600202794 <strnlen>
ffffffd600203400:	00050793          	mv	a5,a0
ffffffd600203404:	00aa0933          	add	s2,s4,a0
ffffffd600203408:	040cc063          	bltz	s9,ffffffd600203448 <printf_core+0x884>
ffffffd60020340c:	00078c9b          	sext.w	s9,a5
ffffffd600203410:	ffff07b7          	lui	a5,0xffff0
ffffffd600203414:	fff78793          	addi	a5,a5,-1 # fffffffffffeffff <VM_DIRECT_END+0x29f7feffff>
ffffffd600203418:	00f4f4b3          	and	s1,s1,a5
ffffffd60020341c:	00040c13          	mv	s8,s0
ffffffd600203420:	00001797          	auipc	a5,0x1
ffffffd600203424:	2b878793          	addi	a5,a5,696 # ffffffd6002046d8 <_srodata+0x6d8>
ffffffd600203428:	02f13423          	sd	a5,40(sp)
ffffffd60020342c:	d0dff06f          	j	ffffffd600203138 <printf_core+0x574>
ffffffd600203430:	00001a17          	auipc	s4,0x1
ffffffd600203434:	2b8a0a13          	addi	s4,s4,696 # ffffffd6002046e8 <_srodata+0x6e8>
ffffffd600203438:	fb9ff06f          	j	ffffffd6002033f0 <printf_core+0x82c>
ffffffd60020343c:	800005b7          	lui	a1,0x80000
ffffffd600203440:	fff5c593          	not	a1,a1
ffffffd600203444:	fb5ff06f          	j	ffffffd6002033f8 <printf_core+0x834>
ffffffd600203448:	00094703          	lbu	a4,0(s2)
ffffffd60020344c:	fc0700e3          	beqz	a4,ffffffd60020340c <printf_core+0x848>
ffffffd600203450:	fff00a93          	li	s5,-1
ffffffd600203454:	0ac0006f          	j	ffffffd600203500 <printf_core+0x93c>
ffffffd600203458:	05010913          	addi	s2,sp,80
ffffffd60020345c:	00090a13          	mv	s4,s2
ffffffd600203460:	cd9ff06f          	j	ffffffd600203138 <printf_core+0x574>
ffffffd600203464:	000b8413          	mv	s0,s7
ffffffd600203468:	cf9ff06f          	j	ffffffd600203160 <printf_core+0x59c>
ffffffd60020346c:	00341513          	slli	a0,s0,0x3
ffffffd600203470:	00813603          	ld	a2,8(sp)
ffffffd600203474:	01813783          	ld	a5,24(sp)
ffffffd600203478:	00a78533          	add	a0,a5,a0
ffffffd60020347c:	b60ff0ef          	jal	ffffffd6002027dc <pop_arg>
ffffffd600203480:	00140413          	addi	s0,s0,1
ffffffd600203484:	00900793          	li	a5,9
ffffffd600203488:	0287e063          	bltu	a5,s0,ffffffd6002034a8 <printf_core+0x8e4>
ffffffd60020348c:	00241793          	slli	a5,s0,0x2
ffffffd600203490:	02013703          	ld	a4,32(sp)
ffffffd600203494:	00f707b3          	add	a5,a4,a5
ffffffd600203498:	0007a583          	lw	a1,0(a5)
ffffffd60020349c:	fc0598e3          	bnez	a1,ffffffd60020346c <printf_core+0x8a8>
ffffffd6002034a0:	0080006f          	j	ffffffd6002034a8 <printf_core+0x8e4>
ffffffd6002034a4:	00140413          	addi	s0,s0,1
ffffffd6002034a8:	00900793          	li	a5,9
ffffffd6002034ac:	0087ec63          	bltu	a5,s0,ffffffd6002034c4 <printf_core+0x900>
ffffffd6002034b0:	00241793          	slli	a5,s0,0x2
ffffffd6002034b4:	02013703          	ld	a4,32(sp)
ffffffd6002034b8:	00f707b3          	add	a5,a4,a5
ffffffd6002034bc:	0007a783          	lw	a5,0(a5)
ffffffd6002034c0:	fe0782e3          	beqz	a5,ffffffd6002034a4 <printf_core+0x8e0>
ffffffd6002034c4:	00900793          	li	a5,9
ffffffd6002034c8:	0a87f863          	bgeu	a5,s0,ffffffd600203578 <printf_core+0x9b4>
ffffffd6002034cc:	00100a93          	li	s5,1
ffffffd6002034d0:	0300006f          	j	ffffffd600203500 <printf_core+0x93c>
ffffffd6002034d4:	fff00a93          	li	s5,-1
ffffffd6002034d8:	0280006f          	j	ffffffd600203500 <printf_core+0x93c>
ffffffd6002034dc:	fff00a93          	li	s5,-1
ffffffd6002034e0:	0200006f          	j	ffffffd600203500 <printf_core+0x93c>
ffffffd6002034e4:	fff00a93          	li	s5,-1
ffffffd6002034e8:	0180006f          	j	ffffffd600203500 <printf_core+0x93c>
ffffffd6002034ec:	fff00a93          	li	s5,-1
ffffffd6002034f0:	0100006f          	j	ffffffd600203500 <printf_core+0x93c>
ffffffd6002034f4:	fff00a93          	li	s5,-1
ffffffd6002034f8:	0080006f          	j	ffffffd600203500 <printf_core+0x93c>
ffffffd6002034fc:	fff00a93          	li	s5,-1
ffffffd600203500:	000a8513          	mv	a0,s5
ffffffd600203504:	0c813083          	ld	ra,200(sp)
ffffffd600203508:	0c013403          	ld	s0,192(sp)
ffffffd60020350c:	0b813483          	ld	s1,184(sp)
ffffffd600203510:	0b013903          	ld	s2,176(sp)
ffffffd600203514:	0a813983          	ld	s3,168(sp)
ffffffd600203518:	0a013a03          	ld	s4,160(sp)
ffffffd60020351c:	09813a83          	ld	s5,152(sp)
ffffffd600203520:	09013b03          	ld	s6,144(sp)
ffffffd600203524:	08813b83          	ld	s7,136(sp)
ffffffd600203528:	08013c03          	ld	s8,128(sp)
ffffffd60020352c:	07813c83          	ld	s9,120(sp)
ffffffd600203530:	07013d03          	ld	s10,112(sp)
ffffffd600203534:	06813d83          	ld	s11,104(sp)
ffffffd600203538:	0d010113          	addi	sp,sp,208
ffffffd60020353c:	00008067          	ret
ffffffd600203540:	fff00a93          	li	s5,-1
ffffffd600203544:	fbdff06f          	j	ffffffd600203500 <printf_core+0x93c>
ffffffd600203548:	fff00a93          	li	s5,-1
ffffffd60020354c:	fb5ff06f          	j	ffffffd600203500 <printf_core+0x93c>
ffffffd600203550:	00040a93          	mv	s5,s0
ffffffd600203554:	fadff06f          	j	ffffffd600203500 <printf_core+0x93c>
ffffffd600203558:	fff00a93          	li	s5,-1
ffffffd60020355c:	fa5ff06f          	j	ffffffd600203500 <printf_core+0x93c>
ffffffd600203560:	fff00a93          	li	s5,-1
ffffffd600203564:	f9dff06f          	j	ffffffd600203500 <printf_core+0x93c>
ffffffd600203568:	fff00a93          	li	s5,-1
ffffffd60020356c:	f95ff06f          	j	ffffffd600203500 <printf_core+0x93c>
ffffffd600203570:	00000a93          	li	s5,0
ffffffd600203574:	f8dff06f          	j	ffffffd600203500 <printf_core+0x93c>
ffffffd600203578:	fff00a93          	li	s5,-1
ffffffd60020357c:	f85ff06f          	j	ffffffd600203500 <printf_core+0x93c>

ffffffd600203580 <vfprintf>:
ffffffd600203580:	f5010113          	addi	sp,sp,-176
ffffffd600203584:	0a113423          	sd	ra,168(sp)
ffffffd600203588:	0a813023          	sd	s0,160(sp)
ffffffd60020358c:	08913c23          	sd	s1,152(sp)
ffffffd600203590:	00050493          	mv	s1,a0
ffffffd600203594:	00058413          	mv	s0,a1
ffffffd600203598:	00c13423          	sd	a2,8(sp)
ffffffd60020359c:	06013423          	sd	zero,104(sp)
ffffffd6002035a0:	06013823          	sd	zero,112(sp)
ffffffd6002035a4:	06013c23          	sd	zero,120(sp)
ffffffd6002035a8:	08013023          	sd	zero,128(sp)
ffffffd6002035ac:	08013423          	sd	zero,136(sp)
ffffffd6002035b0:	00c13823          	sd	a2,16(sp)
ffffffd6002035b4:	06810713          	addi	a4,sp,104
ffffffd6002035b8:	01810693          	addi	a3,sp,24
ffffffd6002035bc:	01010613          	addi	a2,sp,16
ffffffd6002035c0:	00000513          	li	a0,0
ffffffd6002035c4:	e00ff0ef          	jal	ffffffd600202bc4 <printf_core>
ffffffd6002035c8:	00054e63          	bltz	a0,ffffffd6002035e4 <vfprintf+0x64>
ffffffd6002035cc:	06810713          	addi	a4,sp,104
ffffffd6002035d0:	01810693          	addi	a3,sp,24
ffffffd6002035d4:	00810613          	addi	a2,sp,8
ffffffd6002035d8:	00040593          	mv	a1,s0
ffffffd6002035dc:	00048513          	mv	a0,s1
ffffffd6002035e0:	de4ff0ef          	jal	ffffffd600202bc4 <printf_core>
ffffffd6002035e4:	0a813083          	ld	ra,168(sp)
ffffffd6002035e8:	0a013403          	ld	s0,160(sp)
ffffffd6002035ec:	09813483          	ld	s1,152(sp)
ffffffd6002035f0:	0b010113          	addi	sp,sp,176
ffffffd6002035f4:	00008067          	ret

ffffffd6002035f8 <snprintf_write>:
ffffffd6002035f8:	fe010113          	addi	sp,sp,-32
ffffffd6002035fc:	00113c23          	sd	ra,24(sp)
ffffffd600203600:	00813823          	sd	s0,16(sp)
ffffffd600203604:	00913423          	sd	s1,8(sp)
ffffffd600203608:	01213023          	sd	s2,0(sp)
ffffffd60020360c:	00060913          	mv	s2,a2
ffffffd600203610:	01853403          	ld	s0,24(a0)
ffffffd600203614:	00843783          	ld	a5,8(s0)
ffffffd600203618:	00060493          	mv	s1,a2
ffffffd60020361c:	00c7f463          	bgeu	a5,a2,ffffffd600203624 <snprintf_write+0x2c>
ffffffd600203620:	00078493          	mv	s1,a5
ffffffd600203624:	00048613          	mv	a2,s1
ffffffd600203628:	00043503          	ld	a0,0(s0)
ffffffd60020362c:	94dfe0ef          	jal	ffffffd600201f78 <memcpy>
ffffffd600203630:	00043783          	ld	a5,0(s0)
ffffffd600203634:	009787b3          	add	a5,a5,s1
ffffffd600203638:	00f43023          	sd	a5,0(s0)
ffffffd60020363c:	00843703          	ld	a4,8(s0)
ffffffd600203640:	40970733          	sub	a4,a4,s1
ffffffd600203644:	00e43423          	sd	a4,8(s0)
ffffffd600203648:	00078023          	sb	zero,0(a5)
ffffffd60020364c:	0009051b          	sext.w	a0,s2
ffffffd600203650:	01813083          	ld	ra,24(sp)
ffffffd600203654:	01013403          	ld	s0,16(sp)
ffffffd600203658:	00813483          	ld	s1,8(sp)
ffffffd60020365c:	00013903          	ld	s2,0(sp)
ffffffd600203660:	02010113          	addi	sp,sp,32
ffffffd600203664:	00008067          	ret

ffffffd600203668 <vsnprintf>:
ffffffd600203668:	fb010113          	addi	sp,sp,-80
ffffffd60020366c:	04113423          	sd	ra,72(sp)
ffffffd600203670:	00058793          	mv	a5,a1
ffffffd600203674:	00060593          	mv	a1,a2
ffffffd600203678:	00068613          	mv	a2,a3
ffffffd60020367c:	00079463          	bnez	a5,ffffffd600203684 <vsnprintf+0x1c>
ffffffd600203680:	03810513          	addi	a0,sp,56
ffffffd600203684:	02a13423          	sd	a0,40(sp)
ffffffd600203688:	00f03733          	snez	a4,a5
ffffffd60020368c:	40e787b3          	sub	a5,a5,a4
ffffffd600203690:	02f13823          	sd	a5,48(sp)
ffffffd600203694:	00013423          	sd	zero,8(sp)
ffffffd600203698:	00013823          	sd	zero,16(sp)
ffffffd60020369c:	00013c23          	sd	zero,24(sp)
ffffffd6002036a0:	02013023          	sd	zero,32(sp)
ffffffd6002036a4:	00000797          	auipc	a5,0x0
ffffffd6002036a8:	f5478793          	addi	a5,a5,-172 # ffffffd6002035f8 <snprintf_write>
ffffffd6002036ac:	00f13c23          	sd	a5,24(sp)
ffffffd6002036b0:	02810793          	addi	a5,sp,40
ffffffd6002036b4:	02f13023          	sd	a5,32(sp)
ffffffd6002036b8:	00810513          	addi	a0,sp,8
ffffffd6002036bc:	ec5ff0ef          	jal	ffffffd600203580 <vfprintf>
ffffffd6002036c0:	04813083          	ld	ra,72(sp)
ffffffd6002036c4:	05010113          	addi	sp,sp,80
ffffffd6002036c8:	00008067          	ret

ffffffd6002036cc <vsprintf>:
ffffffd6002036cc:	ff010113          	addi	sp,sp,-16
ffffffd6002036d0:	00113423          	sd	ra,8(sp)
ffffffd6002036d4:	00060693          	mv	a3,a2
ffffffd6002036d8:	00058613          	mv	a2,a1
ffffffd6002036dc:	fff00593          	li	a1,-1
ffffffd6002036e0:	f89ff0ef          	jal	ffffffd600203668 <vsnprintf>
ffffffd6002036e4:	00813083          	ld	ra,8(sp)
ffffffd6002036e8:	01010113          	addi	sp,sp,16
ffffffd6002036ec:	00008067          	ret

ffffffd6002036f0 <snprintf>:
ffffffd6002036f0:	fb010113          	addi	sp,sp,-80
ffffffd6002036f4:	00113c23          	sd	ra,24(sp)
ffffffd6002036f8:	02d13423          	sd	a3,40(sp)
ffffffd6002036fc:	02e13823          	sd	a4,48(sp)
ffffffd600203700:	02f13c23          	sd	a5,56(sp)
ffffffd600203704:	05013023          	sd	a6,64(sp)
ffffffd600203708:	05113423          	sd	a7,72(sp)
ffffffd60020370c:	02810693          	addi	a3,sp,40
ffffffd600203710:	00d13423          	sd	a3,8(sp)
ffffffd600203714:	f55ff0ef          	jal	ffffffd600203668 <vsnprintf>
ffffffd600203718:	01813083          	ld	ra,24(sp)
ffffffd60020371c:	05010113          	addi	sp,sp,80
ffffffd600203720:	00008067          	ret

ffffffd600203724 <sprintf>:
ffffffd600203724:	fb010113          	addi	sp,sp,-80
ffffffd600203728:	00113c23          	sd	ra,24(sp)
ffffffd60020372c:	02c13023          	sd	a2,32(sp)
ffffffd600203730:	02d13423          	sd	a3,40(sp)
ffffffd600203734:	02e13823          	sd	a4,48(sp)
ffffffd600203738:	02f13c23          	sd	a5,56(sp)
ffffffd60020373c:	05013023          	sd	a6,64(sp)
ffffffd600203740:	05113423          	sd	a7,72(sp)
ffffffd600203744:	02010693          	addi	a3,sp,32
ffffffd600203748:	00d13423          	sd	a3,8(sp)
ffffffd60020374c:	00058613          	mv	a2,a1
ffffffd600203750:	fff00593          	li	a1,-1
ffffffd600203754:	f15ff0ef          	jal	ffffffd600203668 <vsnprintf>
ffffffd600203758:	01813083          	ld	ra,24(sp)
ffffffd60020375c:	05010113          	addi	sp,sp,80
ffffffd600203760:	00008067          	ret
