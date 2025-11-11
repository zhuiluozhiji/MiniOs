
kernel/vmlinux:     file format elf64-littleriscv


Disassembly of section .text:

ffffffd600200000 <_skernel>:
ffffffd600200000:	00000213          	li	tp,0
ffffffd600200004:	00008117          	auipc	sp,0x8
ffffffd600200008:	ffc10113          	addi	sp,sp,-4 # ffffffd600208000 <_sbss>
ffffffd60020000c:	661010ef          	jal	ffffffd600201e6c <setup_vm>
ffffffd600200010:	02c000ef          	jal	ffffffd60020003c <relocate>
ffffffd600200014:	3f9000ef          	jal	ffffffd600200c0c <mm_init>
ffffffd600200018:	00000297          	auipc	t0,0x0
ffffffd60020001c:	05028293          	addi	t0,t0,80 # ffffffd600200068 <_traps>
ffffffd600200020:	10529073          	csrw	stvec,t0
ffffffd600200024:	028020ef          	jal	ffffffd60020204c <setup_vm_final>
ffffffd600200028:	18051073          	csrw	satp,a0
ffffffd60020002c:	12000073          	sfence.vma
ffffffd600200030:	01d010ef          	jal	ffffffd60020184c <test_list>
ffffffd600200034:	64d000ef          	jal	ffffffd600200e80 <task_init>
ffffffd600200038:	7fc0006f          	j	ffffffd600200834 <start_kernel>

ffffffd60020003c <relocate>:
ffffffd60020003c:	fab0059b          	addiw	a1,zero,-85
ffffffd600200040:	01f59593          	slli	a1,a1,0x1f
ffffffd600200044:	00000617          	auipc	a2,0x0
ffffffd600200048:	02460613          	addi	a2,a2,36 # ffffffd600200068 <_traps>
ffffffd60020004c:	00b080b3          	add	ra,ra,a1
ffffffd600200050:	00b10133          	add	sp,sp,a1
ffffffd600200054:	00b60633          	add	a2,a2,a1
ffffffd600200058:	10561073          	csrw	stvec,a2
ffffffd60020005c:	18051073          	csrw	satp,a0
ffffffd600200060:	12000073          	sfence.vma
ffffffd600200064:	00008067          	ret

ffffffd600200068 <_traps>:
ffffffd600200068:	f0010113          	addi	sp,sp,-256
ffffffd60020006c:	00113023          	sd	ra,0(sp)
ffffffd600200070:	00513423          	sd	t0,8(sp)
ffffffd600200074:	00613823          	sd	t1,16(sp)
ffffffd600200078:	00713c23          	sd	t2,24(sp)
ffffffd60020007c:	03c13023          	sd	t3,32(sp)
ffffffd600200080:	03d13423          	sd	t4,40(sp)
ffffffd600200084:	03e13823          	sd	t5,48(sp)
ffffffd600200088:	03f13c23          	sd	t6,56(sp)
ffffffd60020008c:	04a13023          	sd	a0,64(sp)
ffffffd600200090:	04b13423          	sd	a1,72(sp)
ffffffd600200094:	04c13823          	sd	a2,80(sp)
ffffffd600200098:	04d13c23          	sd	a3,88(sp)
ffffffd60020009c:	06e13023          	sd	a4,96(sp)
ffffffd6002000a0:	06f13423          	sd	a5,104(sp)
ffffffd6002000a4:	07013823          	sd	a6,112(sp)
ffffffd6002000a8:	07113c23          	sd	a7,120(sp)
ffffffd6002000ac:	08813023          	sd	s0,128(sp)
ffffffd6002000b0:	08913423          	sd	s1,136(sp)
ffffffd6002000b4:	09213823          	sd	s2,144(sp)
ffffffd6002000b8:	09313c23          	sd	s3,152(sp)
ffffffd6002000bc:	0b413023          	sd	s4,160(sp)
ffffffd6002000c0:	0b513423          	sd	s5,168(sp)
ffffffd6002000c4:	0b613823          	sd	s6,176(sp)
ffffffd6002000c8:	0b713c23          	sd	s7,184(sp)
ffffffd6002000cc:	0d813023          	sd	s8,192(sp)
ffffffd6002000d0:	0d913423          	sd	s9,200(sp)
ffffffd6002000d4:	0da13823          	sd	s10,208(sp)
ffffffd6002000d8:	0db13c23          	sd	s11,216(sp)
ffffffd6002000dc:	0e313023          	sd	gp,224(sp)
ffffffd6002000e0:	0e413423          	sd	tp,232(sp)
ffffffd6002000e4:	100022f3          	csrr	t0,sstatus
ffffffd6002000e8:	0e513823          	sd	t0,240(sp)
ffffffd6002000ec:	141022f3          	csrr	t0,sepc
ffffffd6002000f0:	0e513c23          	sd	t0,248(sp)
ffffffd6002000f4:	14102573          	csrr	a0,sepc
ffffffd6002000f8:	142025f3          	csrr	a1,scause
ffffffd6002000fc:	14302673          	csrr	a2,stval
ffffffd600200100:	4b9010ef          	jal	ffffffd600201db8 <trap_handler>
ffffffd600200104:	00013083          	ld	ra,0(sp)
ffffffd600200108:	00813283          	ld	t0,8(sp)
ffffffd60020010c:	01013303          	ld	t1,16(sp)
ffffffd600200110:	01813383          	ld	t2,24(sp)
ffffffd600200114:	02013e03          	ld	t3,32(sp)
ffffffd600200118:	02813e83          	ld	t4,40(sp)
ffffffd60020011c:	03013f03          	ld	t5,48(sp)
ffffffd600200120:	03813f83          	ld	t6,56(sp)
ffffffd600200124:	04013503          	ld	a0,64(sp)
ffffffd600200128:	04813583          	ld	a1,72(sp)
ffffffd60020012c:	05013603          	ld	a2,80(sp)
ffffffd600200130:	05813683          	ld	a3,88(sp)
ffffffd600200134:	06013703          	ld	a4,96(sp)
ffffffd600200138:	06813783          	ld	a5,104(sp)
ffffffd60020013c:	07013803          	ld	a6,112(sp)
ffffffd600200140:	07813883          	ld	a7,120(sp)
ffffffd600200144:	08013403          	ld	s0,128(sp)
ffffffd600200148:	08813483          	ld	s1,136(sp)
ffffffd60020014c:	09013903          	ld	s2,144(sp)
ffffffd600200150:	09813983          	ld	s3,152(sp)
ffffffd600200154:	0a013a03          	ld	s4,160(sp)
ffffffd600200158:	0a813a83          	ld	s5,168(sp)
ffffffd60020015c:	0b013b03          	ld	s6,176(sp)
ffffffd600200160:	0b813b83          	ld	s7,184(sp)
ffffffd600200164:	0c013c03          	ld	s8,192(sp)
ffffffd600200168:	0c813c83          	ld	s9,200(sp)
ffffffd60020016c:	0d013d03          	ld	s10,208(sp)
ffffffd600200170:	0d813d83          	ld	s11,216(sp)
ffffffd600200174:	0e013183          	ld	gp,224(sp)
ffffffd600200178:	0e813203          	ld	tp,232(sp)
ffffffd60020017c:	0f013283          	ld	t0,240(sp)
ffffffd600200180:	10029073          	csrw	sstatus,t0
ffffffd600200184:	0f813283          	ld	t0,248(sp)
ffffffd600200188:	14129073          	csrw	sepc,t0
ffffffd60020018c:	10010113          	addi	sp,sp,256
ffffffd600200190:	10200073          	sret

ffffffd600200194 <__switch_to>:
ffffffd600200194:	00153c23          	sd	ra,24(a0)
ffffffd600200198:	02253023          	sd	sp,32(a0)
ffffffd60020019c:	02853423          	sd	s0,40(a0)
ffffffd6002001a0:	02953823          	sd	s1,48(a0)
ffffffd6002001a4:	03253c23          	sd	s2,56(a0)
ffffffd6002001a8:	05353023          	sd	s3,64(a0)
ffffffd6002001ac:	05453423          	sd	s4,72(a0)
ffffffd6002001b0:	05553823          	sd	s5,80(a0)
ffffffd6002001b4:	05653c23          	sd	s6,88(a0)
ffffffd6002001b8:	07753023          	sd	s7,96(a0)
ffffffd6002001bc:	07853423          	sd	s8,104(a0)
ffffffd6002001c0:	07953823          	sd	s9,112(a0)
ffffffd6002001c4:	07a53c23          	sd	s10,120(a0)
ffffffd6002001c8:	09b53023          	sd	s11,128(a0)
ffffffd6002001cc:	0805bd83          	ld	s11,128(a1)
ffffffd6002001d0:	0785bd03          	ld	s10,120(a1)
ffffffd6002001d4:	0705bc83          	ld	s9,112(a1)
ffffffd6002001d8:	0685bc03          	ld	s8,104(a1)
ffffffd6002001dc:	0605bb83          	ld	s7,96(a1)
ffffffd6002001e0:	0585bb03          	ld	s6,88(a1)
ffffffd6002001e4:	0505ba83          	ld	s5,80(a1)
ffffffd6002001e8:	0485ba03          	ld	s4,72(a1)
ffffffd6002001ec:	0405b983          	ld	s3,64(a1)
ffffffd6002001f0:	0385b903          	ld	s2,56(a1)
ffffffd6002001f4:	0305b483          	ld	s1,48(a1)
ffffffd6002001f8:	0285b403          	ld	s0,40(a1)
ffffffd6002001fc:	0205b103          	ld	sp,32(a1)
ffffffd600200200:	0185b083          	ld	ra,24(a1)
ffffffd600200204:	00058213          	mv	tp,a1
ffffffd600200208:	00008067          	ret

ffffffd60020020c <__kthread>:
ffffffd60020020c:	10016073          	csrsi	sstatus,2
ffffffd600200210:	00040093          	mv	ra,s0
ffffffd600200214:	00048513          	mv	a0,s1
ffffffd600200218:	00008067          	ret

ffffffd60020021c <kmem_cache_create>:
ffffffd60020021c:	fd010113          	addi	sp,sp,-48
ffffffd600200220:	02113423          	sd	ra,40(sp)
ffffffd600200224:	02813023          	sd	s0,32(sp)
ffffffd600200228:	00913c23          	sd	s1,24(sp)
ffffffd60020022c:	01213823          	sd	s2,16(sp)
ffffffd600200230:	01313423          	sd	s3,8(sp)
ffffffd600200234:	00050493          	mv	s1,a0
ffffffd600200238:	00058993          	mv	s3,a1
ffffffd60020023c:	10017973          	csrrci	s2,sstatus,2
ffffffd600200240:	00006417          	auipc	s0,0x6
ffffffd600200244:	dc043403          	ld	s0,-576(s0) # ffffffd600206000 <used_caches>
ffffffd600200248:	0080006f          	j	ffffffd600200250 <kmem_cache_create+0x34>
ffffffd60020024c:	00043403          	ld	s0,0(s0)
ffffffd600200250:	00006797          	auipc	a5,0x6
ffffffd600200254:	db078793          	addi	a5,a5,-592 # ffffffd600206000 <used_caches>
ffffffd600200258:	02f40263          	beq	s0,a5,ffffffd60020027c <kmem_cache_create+0x60>
ffffffd60020025c:	01043503          	ld	a0,16(s0)
ffffffd600200260:	fe0506e3          	beqz	a0,ffffffd60020024c <kmem_cache_create+0x30>
ffffffd600200264:	00048593          	mv	a1,s1
ffffffd600200268:	798020ef          	jal	ffffffd600202a00 <strcmp>
ffffffd60020026c:	fe0510e3          	bnez	a0,ffffffd60020024c <kmem_cache_create+0x30>
ffffffd600200270:	00297913          	andi	s2,s2,2
ffffffd600200274:	10092073          	csrs	sstatus,s2
ffffffd600200278:	06c0006f          	j	ffffffd6002002e4 <kmem_cache_create+0xc8>
ffffffd60020027c:	00006797          	auipc	a5,0x6
ffffffd600200280:	d9478793          	addi	a5,a5,-620 # ffffffd600206010 <free_caches>
ffffffd600200284:	0007b703          	ld	a4,0(a5)
ffffffd600200288:	06f70e63          	beq	a4,a5,ffffffd600200304 <kmem_cache_create+0xe8>
ffffffd60020028c:	00006417          	auipc	s0,0x6
ffffffd600200290:	d8443403          	ld	s0,-636(s0) # ffffffd600206010 <free_caches>
ffffffd600200294:	00843703          	ld	a4,8(s0)
ffffffd600200298:	00043783          	ld	a5,0(s0)
ffffffd60020029c:	00f73023          	sd	a5,0(a4)
ffffffd6002002a0:	00843703          	ld	a4,8(s0)
ffffffd6002002a4:	00e7b423          	sd	a4,8(a5)
ffffffd6002002a8:	00943823          	sd	s1,16(s0)
ffffffd6002002ac:	01343c23          	sd	s3,24(s0)
ffffffd6002002b0:	02040793          	addi	a5,s0,32
ffffffd6002002b4:	02f43023          	sd	a5,32(s0)
ffffffd6002002b8:	02f43423          	sd	a5,40(s0)
ffffffd6002002bc:	00006797          	auipc	a5,0x6
ffffffd6002002c0:	d4478793          	addi	a5,a5,-700 # ffffffd600206000 <used_caches>
ffffffd6002002c4:	0087b703          	ld	a4,8(a5)
ffffffd6002002c8:	00873023          	sd	s0,0(a4)
ffffffd6002002cc:	0087b703          	ld	a4,8(a5)
ffffffd6002002d0:	00e43423          	sd	a4,8(s0)
ffffffd6002002d4:	00f43023          	sd	a5,0(s0)
ffffffd6002002d8:	0087b423          	sd	s0,8(a5)
ffffffd6002002dc:	00297913          	andi	s2,s2,2
ffffffd6002002e0:	10092073          	csrs	sstatus,s2
ffffffd6002002e4:	00040513          	mv	a0,s0
ffffffd6002002e8:	02813083          	ld	ra,40(sp)
ffffffd6002002ec:	02013403          	ld	s0,32(sp)
ffffffd6002002f0:	01813483          	ld	s1,24(sp)
ffffffd6002002f4:	01013903          	ld	s2,16(sp)
ffffffd6002002f8:	00813983          	ld	s3,8(sp)
ffffffd6002002fc:	03010113          	addi	sp,sp,48
ffffffd600200300:	00008067          	ret
ffffffd600200304:	285000ef          	jal	ffffffd600200d88 <alloc_page>
ffffffd600200308:	00000713          	li	a4,0
ffffffd60020030c:	03c0006f          	j	ffffffd600200348 <kmem_cache_create+0x12c>
ffffffd600200310:	00171793          	slli	a5,a4,0x1
ffffffd600200314:	00e787b3          	add	a5,a5,a4
ffffffd600200318:	00479793          	slli	a5,a5,0x4
ffffffd60020031c:	00f507b3          	add	a5,a0,a5
ffffffd600200320:	0007b823          	sd	zero,16(a5)
ffffffd600200324:	00006697          	auipc	a3,0x6
ffffffd600200328:	cec68693          	addi	a3,a3,-788 # ffffffd600206010 <free_caches>
ffffffd60020032c:	0086b603          	ld	a2,8(a3)
ffffffd600200330:	00f63023          	sd	a5,0(a2)
ffffffd600200334:	0086b603          	ld	a2,8(a3)
ffffffd600200338:	00c7b423          	sd	a2,8(a5)
ffffffd60020033c:	00d7b023          	sd	a3,0(a5)
ffffffd600200340:	00f6b423          	sd	a5,8(a3)
ffffffd600200344:	00170713          	addi	a4,a4,1
ffffffd600200348:	05400793          	li	a5,84
ffffffd60020034c:	fce7f2e3          	bgeu	a5,a4,ffffffd600200310 <kmem_cache_create+0xf4>
ffffffd600200350:	f3dff06f          	j	ffffffd60020028c <kmem_cache_create+0x70>

ffffffd600200354 <kmem_cache_alloc>:
ffffffd600200354:	fe010113          	addi	sp,sp,-32
ffffffd600200358:	00113c23          	sd	ra,24(sp)
ffffffd60020035c:	00813823          	sd	s0,16(sp)
ffffffd600200360:	00913423          	sd	s1,8(sp)
ffffffd600200364:	01213023          	sd	s2,0(sp)
ffffffd600200368:	00050413          	mv	s0,a0
ffffffd60020036c:	10017973          	csrrci	s2,sstatus,2
ffffffd600200370:	02050493          	addi	s1,a0,32
ffffffd600200374:	02053783          	ld	a5,32(a0)
ffffffd600200378:	04f48063          	beq	s1,a5,ffffffd6002003b8 <kmem_cache_alloc+0x64>
ffffffd60020037c:	02043503          	ld	a0,32(s0)
ffffffd600200380:	00853703          	ld	a4,8(a0)
ffffffd600200384:	00053783          	ld	a5,0(a0)
ffffffd600200388:	00f73023          	sd	a5,0(a4)
ffffffd60020038c:	00853703          	ld	a4,8(a0)
ffffffd600200390:	00e7b423          	sd	a4,8(a5)
ffffffd600200394:	01050513          	addi	a0,a0,16
ffffffd600200398:	00297913          	andi	s2,s2,2
ffffffd60020039c:	10092073          	csrs	sstatus,s2
ffffffd6002003a0:	01813083          	ld	ra,24(sp)
ffffffd6002003a4:	01013403          	ld	s0,16(sp)
ffffffd6002003a8:	00813483          	ld	s1,8(sp)
ffffffd6002003ac:	00013903          	ld	s2,0(sp)
ffffffd6002003b0:	02010113          	addi	sp,sp,32
ffffffd6002003b4:	00008067          	ret
ffffffd6002003b8:	1d1000ef          	jal	ffffffd600200d88 <alloc_page>
ffffffd6002003bc:	01843583          	ld	a1,24(s0)
ffffffd6002003c0:	01058593          	addi	a1,a1,16
ffffffd6002003c4:	00001637          	lui	a2,0x1
ffffffd6002003c8:	02b65633          	divu	a2,a2,a1
ffffffd6002003cc:	00000713          	li	a4,0
ffffffd6002003d0:	0280006f          	j	ffffffd6002003f8 <kmem_cache_alloc+0xa4>
ffffffd6002003d4:	02b707b3          	mul	a5,a4,a1
ffffffd6002003d8:	00f507b3          	add	a5,a0,a5
ffffffd6002003dc:	02843683          	ld	a3,40(s0)
ffffffd6002003e0:	00f6b023          	sd	a5,0(a3)
ffffffd6002003e4:	02843683          	ld	a3,40(s0)
ffffffd6002003e8:	00d7b423          	sd	a3,8(a5)
ffffffd6002003ec:	0097b023          	sd	s1,0(a5)
ffffffd6002003f0:	02f43423          	sd	a5,40(s0)
ffffffd6002003f4:	00170713          	addi	a4,a4,1
ffffffd6002003f8:	fcc76ee3          	bltu	a4,a2,ffffffd6002003d4 <kmem_cache_alloc+0x80>
ffffffd6002003fc:	f81ff06f          	j	ffffffd60020037c <kmem_cache_alloc+0x28>

ffffffd600200400 <kmem_cache_free>:
ffffffd600200400:	fe010113          	addi	sp,sp,-32
ffffffd600200404:	00113c23          	sd	ra,24(sp)
ffffffd600200408:	00813823          	sd	s0,16(sp)
ffffffd60020040c:	00913423          	sd	s1,8(sp)
ffffffd600200410:	01213023          	sd	s2,0(sp)
ffffffd600200414:	00050493          	mv	s1,a0
ffffffd600200418:	00058413          	mv	s0,a1
ffffffd60020041c:	10017973          	csrrci	s2,sstatus,2
ffffffd600200420:	01853603          	ld	a2,24(a0)
ffffffd600200424:	00000593          	li	a1,0
ffffffd600200428:	00040513          	mv	a0,s0
ffffffd60020042c:	350020ef          	jal	ffffffd60020277c <memset>
ffffffd600200430:	ff040793          	addi	a5,s0,-16
ffffffd600200434:	02048693          	addi	a3,s1,32
ffffffd600200438:	0204b703          	ld	a4,32(s1)
ffffffd60020043c:	fee43823          	sd	a4,-16(s0)
ffffffd600200440:	00f73423          	sd	a5,8(a4)
ffffffd600200444:	02f4b023          	sd	a5,32(s1)
ffffffd600200448:	fed43c23          	sd	a3,-8(s0)
ffffffd60020044c:	00297913          	andi	s2,s2,2
ffffffd600200450:	10092073          	csrs	sstatus,s2
ffffffd600200454:	01813083          	ld	ra,24(sp)
ffffffd600200458:	01013403          	ld	s0,16(sp)
ffffffd60020045c:	00813483          	ld	s1,8(sp)
ffffffd600200460:	00013903          	ld	s2,0(sp)
ffffffd600200464:	02010113          	addi	sp,sp,32
ffffffd600200468:	00008067          	ret

ffffffd60020046c <kthread>:
ffffffd60020046c:	fe010113          	addi	sp,sp,-32
ffffffd600200470:	00113c23          	sd	ra,24(sp)
ffffffd600200474:	00813823          	sd	s0,16(sp)
ffffffd600200478:	00913423          	sd	s1,8(sp)
ffffffd60020047c:	00050593          	mv	a1,a0
ffffffd600200480:	01053403          	ld	s0,16(a0)
ffffffd600200484:	01853483          	ld	s1,24(a0)
ffffffd600200488:	00009517          	auipc	a0,0x9
ffffffd60020048c:	b7853503          	ld	a0,-1160(a0) # ffffffd600209000 <kthread_create_info_cache>
ffffffd600200490:	f71ff0ef          	jal	ffffffd600200400 <kmem_cache_free>
ffffffd600200494:	00048893          	mv	a7,s1
ffffffd600200498:	00040813          	mv	a6,s0
ffffffd60020049c:	01023783          	ld	a5,16(tp) # 10 <PGSIZE-0xff0>
ffffffd6002004a0:	00004717          	auipc	a4,0x4
ffffffd6002004a4:	b6070713          	addi	a4,a4,-1184 # ffffffd600204000 <_srodata>
ffffffd6002004a8:	00005697          	auipc	a3,0x5
ffffffd6002004ac:	f6868693          	addi	a3,a3,-152 # ffffffd600205410 <__func__.2>
ffffffd6002004b0:	01300613          	li	a2,19
ffffffd6002004b4:	00004597          	auipc	a1,0x4
ffffffd6002004b8:	b7458593          	addi	a1,a1,-1164 # ffffffd600204028 <_srodata+0x28>
ffffffd6002004bc:	00200513          	li	a0,2
ffffffd6002004c0:	25c000ef          	jal	ffffffd60020071c <log_print>
ffffffd6002004c4:	00048513          	mv	a0,s1
ffffffd6002004c8:	000400e7          	jalr	s0
ffffffd6002004cc:	00050413          	mv	s0,a0
ffffffd6002004d0:	00050813          	mv	a6,a0
ffffffd6002004d4:	01023783          	ld	a5,16(tp) # 10 <PGSIZE-0xff0>
ffffffd6002004d8:	00004717          	auipc	a4,0x4
ffffffd6002004dc:	b6070713          	addi	a4,a4,-1184 # ffffffd600204038 <_srodata+0x38>
ffffffd6002004e0:	00005697          	auipc	a3,0x5
ffffffd6002004e4:	f3068693          	addi	a3,a3,-208 # ffffffd600205410 <__func__.2>
ffffffd6002004e8:	01800613          	li	a2,24
ffffffd6002004ec:	00004597          	auipc	a1,0x4
ffffffd6002004f0:	b3c58593          	addi	a1,a1,-1220 # ffffffd600204028 <_srodata+0x28>
ffffffd6002004f4:	00200513          	li	a0,2
ffffffd6002004f8:	224000ef          	jal	ffffffd60020071c <log_print>
ffffffd6002004fc:	00040513          	mv	a0,s0
ffffffd600200500:	369000ef          	jal	ffffffd600201068 <do_exit>

ffffffd600200504 <kthreadd>:
ffffffd600200504:	fd010113          	addi	sp,sp,-48
ffffffd600200508:	02113423          	sd	ra,40(sp)
ffffffd60020050c:	02813023          	sd	s0,32(sp)
ffffffd600200510:	00913c23          	sd	s1,24(sp)
ffffffd600200514:	0140006f          	j	ffffffd600200528 <kthreadd+0x24>
ffffffd600200518:	0024f493          	andi	s1,s1,2
ffffffd60020051c:	1004a073          	csrs	sstatus,s1
ffffffd600200520:	08023c23          	sd	zero,152(tp) # 98 <PGSIZE-0xf68>
ffffffd600200524:	0b8010ef          	jal	ffffffd6002015dc <schedule>
ffffffd600200528:	100174f3          	csrrci	s1,sstatus,2
ffffffd60020052c:	00006797          	auipc	a5,0x6
ffffffd600200530:	af478793          	addi	a5,a5,-1292 # ffffffd600206020 <kthread_create_list>
ffffffd600200534:	0007b403          	ld	s0,0(a5)
ffffffd600200538:	fef400e3          	beq	s0,a5,ffffffd600200518 <kthreadd+0x14>
ffffffd60020053c:	00843703          	ld	a4,8(s0)
ffffffd600200540:	00043783          	ld	a5,0(s0)
ffffffd600200544:	00f73023          	sd	a5,0(a4)
ffffffd600200548:	00843703          	ld	a4,8(s0)
ffffffd60020054c:	00e7b423          	sd	a4,8(a5)
ffffffd600200550:	00040593          	mv	a1,s0
ffffffd600200554:	00000517          	auipc	a0,0x0
ffffffd600200558:	f1850513          	addi	a0,a0,-232 # ffffffd60020046c <kthread>
ffffffd60020055c:	3c9000ef          	jal	ffffffd600201124 <kernel_thread>
ffffffd600200560:	01843883          	ld	a7,24(s0)
ffffffd600200564:	01043803          	ld	a6,16(s0)
ffffffd600200568:	01053783          	ld	a5,16(a0)
ffffffd60020056c:	00a13023          	sd	a0,0(sp)
ffffffd600200570:	00004717          	auipc	a4,0x4
ffffffd600200574:	ae870713          	addi	a4,a4,-1304 # ffffffd600204058 <_srodata+0x58>
ffffffd600200578:	00004697          	auipc	a3,0x4
ffffffd60020057c:	1a868693          	addi	a3,a3,424 # ffffffd600204720 <__func__.1>
ffffffd600200580:	02a00613          	li	a2,42
ffffffd600200584:	00004597          	auipc	a1,0x4
ffffffd600200588:	aa458593          	addi	a1,a1,-1372 # ffffffd600204028 <_srodata+0x28>
ffffffd60020058c:	00300513          	li	a0,3
ffffffd600200590:	18c000ef          	jal	ffffffd60020071c <log_print>
ffffffd600200594:	f99ff06f          	j	ffffffd60020052c <kthreadd+0x28>

ffffffd600200598 <kthread_create>:
ffffffd600200598:	fe010113          	addi	sp,sp,-32
ffffffd60020059c:	00113c23          	sd	ra,24(sp)
ffffffd6002005a0:	00813823          	sd	s0,16(sp)
ffffffd6002005a4:	00913423          	sd	s1,8(sp)
ffffffd6002005a8:	00050493          	mv	s1,a0
ffffffd6002005ac:	00058413          	mv	s0,a1
ffffffd6002005b0:	00058813          	mv	a6,a1
ffffffd6002005b4:	00050793          	mv	a5,a0
ffffffd6002005b8:	00004717          	auipc	a4,0x4
ffffffd6002005bc:	ad870713          	addi	a4,a4,-1320 # ffffffd600204090 <_srodata+0x90>
ffffffd6002005c0:	00004697          	auipc	a3,0x4
ffffffd6002005c4:	15068693          	addi	a3,a3,336 # ffffffd600204710 <__func__.0>
ffffffd6002005c8:	03800613          	li	a2,56
ffffffd6002005cc:	00004597          	auipc	a1,0x4
ffffffd6002005d0:	a5c58593          	addi	a1,a1,-1444 # ffffffd600204028 <_srodata+0x28>
ffffffd6002005d4:	00300513          	li	a0,3
ffffffd6002005d8:	144000ef          	jal	ffffffd60020071c <log_print>
ffffffd6002005dc:	00009797          	auipc	a5,0x9
ffffffd6002005e0:	a247b783          	ld	a5,-1500(a5) # ffffffd600209000 <kthread_create_info_cache>
ffffffd6002005e4:	04078663          	beqz	a5,ffffffd600200630 <kthread_create+0x98>
ffffffd6002005e8:	00009517          	auipc	a0,0x9
ffffffd6002005ec:	a1853503          	ld	a0,-1512(a0) # ffffffd600209000 <kthread_create_info_cache>
ffffffd6002005f0:	d65ff0ef          	jal	ffffffd600200354 <kmem_cache_alloc>
ffffffd6002005f4:	00953823          	sd	s1,16(a0)
ffffffd6002005f8:	00853c23          	sd	s0,24(a0)
ffffffd6002005fc:	00006797          	auipc	a5,0x6
ffffffd600200600:	a2478793          	addi	a5,a5,-1500 # ffffffd600206020 <kthread_create_list>
ffffffd600200604:	0087b703          	ld	a4,8(a5)
ffffffd600200608:	00a73023          	sd	a0,0(a4)
ffffffd60020060c:	0087b703          	ld	a4,8(a5)
ffffffd600200610:	00e53423          	sd	a4,8(a0)
ffffffd600200614:	00f53023          	sd	a5,0(a0)
ffffffd600200618:	00a7b423          	sd	a0,8(a5)
ffffffd60020061c:	01813083          	ld	ra,24(sp)
ffffffd600200620:	01013403          	ld	s0,16(sp)
ffffffd600200624:	00813483          	ld	s1,8(sp)
ffffffd600200628:	02010113          	addi	sp,sp,32
ffffffd60020062c:	00008067          	ret
ffffffd600200630:	02000593          	li	a1,32
ffffffd600200634:	00004517          	auipc	a0,0x4
ffffffd600200638:	a8c50513          	addi	a0,a0,-1396 # ffffffd6002040c0 <_srodata+0xc0>
ffffffd60020063c:	be1ff0ef          	jal	ffffffd60020021c <kmem_cache_create>
ffffffd600200640:	00009797          	auipc	a5,0x9
ffffffd600200644:	9ca7b023          	sd	a0,-1600(a5) # ffffffd600209000 <kthread_create_info_cache>
ffffffd600200648:	fa1ff06f          	j	ffffffd6002005e8 <kthread_create+0x50>

ffffffd60020064c <get_level_str>:
ffffffd60020064c:	00200793          	li	a5,2
ffffffd600200650:	02f50a63          	beq	a0,a5,ffffffd600200684 <get_level_str+0x38>
ffffffd600200654:	00a7ce63          	blt	a5,a0,ffffffd600200670 <get_level_str+0x24>
ffffffd600200658:	02050c63          	beqz	a0,ffffffd600200690 <get_level_str+0x44>
ffffffd60020065c:	00100793          	li	a5,1
ffffffd600200660:	02f51e63          	bne	a0,a5,ffffffd60020069c <get_level_str+0x50>
ffffffd600200664:	00004517          	auipc	a0,0x4
ffffffd600200668:	a7c50513          	addi	a0,a0,-1412 # ffffffd6002040e0 <_srodata+0xe0>
ffffffd60020066c:	00008067          	ret
ffffffd600200670:	00300793          	li	a5,3
ffffffd600200674:	02f51a63          	bne	a0,a5,ffffffd6002006a8 <get_level_str+0x5c>
ffffffd600200678:	00004517          	auipc	a0,0x4
ffffffd60020067c:	a7850513          	addi	a0,a0,-1416 # ffffffd6002040f0 <_srodata+0xf0>
ffffffd600200680:	00008067          	ret
ffffffd600200684:	00004517          	auipc	a0,0x4
ffffffd600200688:	a6450513          	addi	a0,a0,-1436 # ffffffd6002040e8 <_srodata+0xe8>
ffffffd60020068c:	00008067          	ret
ffffffd600200690:	00004517          	auipc	a0,0x4
ffffffd600200694:	a4850513          	addi	a0,a0,-1464 # ffffffd6002040d8 <_srodata+0xd8>
ffffffd600200698:	00008067          	ret
ffffffd60020069c:	00004517          	auipc	a0,0x4
ffffffd6002006a0:	a5c50513          	addi	a0,a0,-1444 # ffffffd6002040f8 <_srodata+0xf8>
ffffffd6002006a4:	00008067          	ret
ffffffd6002006a8:	00004517          	auipc	a0,0x4
ffffffd6002006ac:	a5050513          	addi	a0,a0,-1456 # ffffffd6002040f8 <_srodata+0xf8>
ffffffd6002006b0:	00008067          	ret

ffffffd6002006b4 <get_color>:
ffffffd6002006b4:	00200793          	li	a5,2
ffffffd6002006b8:	02f50a63          	beq	a0,a5,ffffffd6002006ec <get_color+0x38>
ffffffd6002006bc:	00a7ce63          	blt	a5,a0,ffffffd6002006d8 <get_color+0x24>
ffffffd6002006c0:	02050c63          	beqz	a0,ffffffd6002006f8 <get_color+0x44>
ffffffd6002006c4:	00100793          	li	a5,1
ffffffd6002006c8:	02f51e63          	bne	a0,a5,ffffffd600200704 <get_color+0x50>
ffffffd6002006cc:	00004517          	auipc	a0,0x4
ffffffd6002006d0:	a3c50513          	addi	a0,a0,-1476 # ffffffd600204108 <_srodata+0x108>
ffffffd6002006d4:	00008067          	ret
ffffffd6002006d8:	00300793          	li	a5,3
ffffffd6002006dc:	02f51a63          	bne	a0,a5,ffffffd600200710 <get_color+0x5c>
ffffffd6002006e0:	00004517          	auipc	a0,0x4
ffffffd6002006e4:	a3850513          	addi	a0,a0,-1480 # ffffffd600204118 <_srodata+0x118>
ffffffd6002006e8:	00008067          	ret
ffffffd6002006ec:	00004517          	auipc	a0,0x4
ffffffd6002006f0:	a2450513          	addi	a0,a0,-1500 # ffffffd600204110 <_srodata+0x110>
ffffffd6002006f4:	00008067          	ret
ffffffd6002006f8:	00004517          	auipc	a0,0x4
ffffffd6002006fc:	a0850513          	addi	a0,a0,-1528 # ffffffd600204100 <_srodata+0x100>
ffffffd600200700:	00008067          	ret
ffffffd600200704:	00004517          	auipc	a0,0x4
ffffffd600200708:	bf450513          	addi	a0,a0,-1036 # ffffffd6002042f8 <_srodata+0x2f8>
ffffffd60020070c:	00008067          	ret
ffffffd600200710:	00004517          	auipc	a0,0x4
ffffffd600200714:	be850513          	addi	a0,a0,-1048 # ffffffd6002042f8 <_srodata+0x2f8>
ffffffd600200718:	00008067          	ret

ffffffd60020071c <log_print>:
ffffffd60020071c:	b8010113          	addi	sp,sp,-1152
ffffffd600200720:	44113c23          	sd	ra,1112(sp)
ffffffd600200724:	46f13423          	sd	a5,1128(sp)
ffffffd600200728:	47013823          	sd	a6,1136(sp)
ffffffd60020072c:	47113c23          	sd	a7,1144(sp)
ffffffd600200730:	00200793          	li	a5,2
ffffffd600200734:	0ca7c263          	blt	a5,a0,ffffffd6002007f8 <log_print+0xdc>
ffffffd600200738:	44813823          	sd	s0,1104(sp)
ffffffd60020073c:	44913423          	sd	s1,1096(sp)
ffffffd600200740:	45213023          	sd	s2,1088(sp)
ffffffd600200744:	43313c23          	sd	s3,1080(sp)
ffffffd600200748:	43413823          	sd	s4,1072(sp)
ffffffd60020074c:	43513423          	sd	s5,1064(sp)
ffffffd600200750:	00050413          	mv	s0,a0
ffffffd600200754:	00058493          	mv	s1,a1
ffffffd600200758:	00060913          	mv	s2,a2
ffffffd60020075c:	00068993          	mv	s3,a3
ffffffd600200760:	00070a13          	mv	s4,a4
ffffffd600200764:	ee9ff0ef          	jal	ffffffd60020064c <get_level_str>
ffffffd600200768:	00050a93          	mv	s5,a0
ffffffd60020076c:	00040513          	mv	a0,s0
ffffffd600200770:	f45ff0ef          	jal	ffffffd6002006b4 <get_color>
ffffffd600200774:	00050693          	mv	a3,a0
ffffffd600200778:	08020663          	beqz	tp,ffffffd600200804 <log_print+0xe8>
ffffffd60020077c:	01023783          	ld	a5,16(tp) # 10 <PGSIZE-0xff0>
ffffffd600200780:	00d13423          	sd	a3,8(sp)
ffffffd600200784:	01313023          	sd	s3,0(sp)
ffffffd600200788:	00090893          	mv	a7,s2
ffffffd60020078c:	00048813          	mv	a6,s1
ffffffd600200790:	000a8713          	mv	a4,s5
ffffffd600200794:	00004617          	auipc	a2,0x4
ffffffd600200798:	98c60613          	addi	a2,a2,-1652 # ffffffd600204120 <_srodata+0x120>
ffffffd60020079c:	40000593          	li	a1,1024
ffffffd6002007a0:	02010513          	addi	a0,sp,32
ffffffd6002007a4:	25c030ef          	jal	ffffffd600203a00 <snprintf>
ffffffd6002007a8:	3ff00793          	li	a5,1023
ffffffd6002007ac:	06a7e063          	bltu	a5,a0,ffffffd60020080c <log_print+0xf0>
ffffffd6002007b0:	46810693          	addi	a3,sp,1128
ffffffd6002007b4:	00d13c23          	sd	a3,24(sp)
ffffffd6002007b8:	02010413          	addi	s0,sp,32
ffffffd6002007bc:	000a0613          	mv	a2,s4
ffffffd6002007c0:	40000593          	li	a1,1024
ffffffd6002007c4:	40a585b3          	sub	a1,a1,a0
ffffffd6002007c8:	00a40533          	add	a0,s0,a0
ffffffd6002007cc:	1ac030ef          	jal	ffffffd600203978 <vsnprintf>
ffffffd6002007d0:	00040593          	mv	a1,s0
ffffffd6002007d4:	00004517          	auipc	a0,0x4
ffffffd6002007d8:	99450513          	addi	a0,a0,-1644 # ffffffd600204168 <_srodata+0x168>
ffffffd6002007dc:	62c000ef          	jal	ffffffd600200e08 <printk>
ffffffd6002007e0:	45013403          	ld	s0,1104(sp)
ffffffd6002007e4:	44813483          	ld	s1,1096(sp)
ffffffd6002007e8:	44013903          	ld	s2,1088(sp)
ffffffd6002007ec:	43813983          	ld	s3,1080(sp)
ffffffd6002007f0:	43013a03          	ld	s4,1072(sp)
ffffffd6002007f4:	42813a83          	ld	s5,1064(sp)
ffffffd6002007f8:	45813083          	ld	ra,1112(sp)
ffffffd6002007fc:	48010113          	addi	sp,sp,1152
ffffffd600200800:	00008067          	ret
ffffffd600200804:	00000793          	li	a5,0
ffffffd600200808:	f79ff06f          	j	ffffffd600200780 <log_print+0x64>
ffffffd60020080c:	00004517          	auipc	a0,0x4
ffffffd600200810:	94450513          	addi	a0,a0,-1724 # ffffffd600204150 <_srodata+0x150>
ffffffd600200814:	5f4000ef          	jal	ffffffd600200e08 <printk>
ffffffd600200818:	45013403          	ld	s0,1104(sp)
ffffffd60020081c:	44813483          	ld	s1,1096(sp)
ffffffd600200820:	44013903          	ld	s2,1088(sp)
ffffffd600200824:	43813983          	ld	s3,1080(sp)
ffffffd600200828:	43013a03          	ld	s4,1072(sp)
ffffffd60020082c:	42813a83          	ld	s5,1064(sp)
ffffffd600200830:	fc9ff06f          	j	ffffffd6002007f8 <log_print+0xdc>

ffffffd600200834 <start_kernel>:
ffffffd600200834:	f8010113          	addi	sp,sp,-128
ffffffd600200838:	06113c23          	sd	ra,120(sp)
ffffffd60020083c:	06813823          	sd	s0,112(sp)
ffffffd600200840:	00004517          	auipc	a0,0x4
ffffffd600200844:	93050513          	addi	a0,a0,-1744 # ffffffd600204170 <_srodata+0x170>
ffffffd600200848:	5c0000ef          	jal	ffffffd600200e08 <printk>
ffffffd60020084c:	175000ef          	jal	ffffffd6002011c0 <sbi_get_spec_version>
ffffffd600200850:	00a13823          	sd	a0,16(sp)
ffffffd600200854:	00b13c23          	sd	a1,24(sp)
ffffffd600200858:	00004517          	auipc	a0,0x4
ffffffd60020085c:	93050513          	addi	a0,a0,-1744 # ffffffd600204188 <_srodata+0x188>
ffffffd600200860:	5a8000ef          	jal	ffffffd600200e08 <printk>
ffffffd600200864:	19d000ef          	jal	ffffffd600201200 <sbi_get_impl_id>
ffffffd600200868:	02a13023          	sd	a0,32(sp)
ffffffd60020086c:	02b13423          	sd	a1,40(sp)
ffffffd600200870:	00004517          	auipc	a0,0x4
ffffffd600200874:	93850513          	addi	a0,a0,-1736 # ffffffd6002041a8 <_srodata+0x1a8>
ffffffd600200878:	590000ef          	jal	ffffffd600200e08 <printk>
ffffffd60020087c:	1c5000ef          	jal	ffffffd600201240 <sbi_get_impl_version>
ffffffd600200880:	02a13823          	sd	a0,48(sp)
ffffffd600200884:	02b13c23          	sd	a1,56(sp)
ffffffd600200888:	00004517          	auipc	a0,0x4
ffffffd60020088c:	93850513          	addi	a0,a0,-1736 # ffffffd6002041c0 <_srodata+0x1c0>
ffffffd600200890:	578000ef          	jal	ffffffd600200e08 <printk>
ffffffd600200894:	22d000ef          	jal	ffffffd6002012c0 <sbi_get_mvendorid>
ffffffd600200898:	04a13023          	sd	a0,64(sp)
ffffffd60020089c:	04b13423          	sd	a1,72(sp)
ffffffd6002008a0:	00004517          	auipc	a0,0x4
ffffffd6002008a4:	94050513          	addi	a0,a0,-1728 # ffffffd6002041e0 <_srodata+0x1e0>
ffffffd6002008a8:	560000ef          	jal	ffffffd600200e08 <printk>
ffffffd6002008ac:	255000ef          	jal	ffffffd600201300 <sbi_get_marchid>
ffffffd6002008b0:	04a13823          	sd	a0,80(sp)
ffffffd6002008b4:	04b13c23          	sd	a1,88(sp)
ffffffd6002008b8:	00004517          	auipc	a0,0x4
ffffffd6002008bc:	94850513          	addi	a0,a0,-1720 # ffffffd600204200 <_srodata+0x200>
ffffffd6002008c0:	548000ef          	jal	ffffffd600200e08 <printk>
ffffffd6002008c4:	27d000ef          	jal	ffffffd600201340 <sbi_get_mimpid>
ffffffd6002008c8:	06a13023          	sd	a0,96(sp)
ffffffd6002008cc:	06b13423          	sd	a1,104(sp)
ffffffd6002008d0:	00004517          	auipc	a0,0x4
ffffffd6002008d4:	95050513          	addi	a0,a0,-1712 # ffffffd600204220 <_srodata+0x220>
ffffffd6002008d8:	530000ef          	jal	ffffffd600200e08 <printk>
ffffffd6002008dc:	100025f3          	csrr	a1,sstatus
ffffffd6002008e0:	00004517          	auipc	a0,0x4
ffffffd6002008e4:	96050513          	addi	a0,a0,-1696 # ffffffd600204240 <_srodata+0x240>
ffffffd6002008e8:	520000ef          	jal	ffffffd600200e08 <printk>
ffffffd6002008ec:	104025f3          	csrr	a1,sie
ffffffd6002008f0:	00004517          	auipc	a0,0x4
ffffffd6002008f4:	96050513          	addi	a0,a0,-1696 # ffffffd600204250 <_srodata+0x250>
ffffffd6002008f8:	510000ef          	jal	ffffffd600200e08 <printk>
ffffffd6002008fc:	144025f3          	csrr	a1,sip
ffffffd600200900:	00004517          	auipc	a0,0x4
ffffffd600200904:	96050513          	addi	a0,a0,-1696 # ffffffd600204260 <_srodata+0x260>
ffffffd600200908:	500000ef          	jal	ffffffd600200e08 <printk>
ffffffd60020090c:	10415073          	csrwi	sie,2
ffffffd600200910:	10016073          	csrsi	sstatus,2
ffffffd600200914:	14416073          	csrsi	sip,2
ffffffd600200918:	091010ef          	jal	ffffffd6002021a8 <clock>
ffffffd60020091c:	00050413          	mv	s0,a0
ffffffd600200920:	00013423          	sd	zero,8(sp)
ffffffd600200924:	0100006f          	j	ffffffd600200934 <start_kernel+0x100>
ffffffd600200928:	00813783          	ld	a5,8(sp)
ffffffd60020092c:	00178793          	addi	a5,a5,1
ffffffd600200930:	00f13423          	sd	a5,8(sp)
ffffffd600200934:	00813703          	ld	a4,8(sp)
ffffffd600200938:	000027b7          	lui	a5,0x2
ffffffd60020093c:	70f78793          	addi	a5,a5,1807 # 270f <PGSIZE+0x170f>
ffffffd600200940:	fee7f4e3          	bgeu	a5,a4,ffffffd600200928 <start_kernel+0xf4>
ffffffd600200944:	065010ef          	jal	ffffffd6002021a8 <clock>
ffffffd600200948:	408506b3          	sub	a3,a0,s0
ffffffd60020094c:	000d87b7          	lui	a5,0xd8
ffffffd600200950:	b6378793          	addi	a5,a5,-1181 # d7b63 <PGSIZE+0xd6b63>
ffffffd600200954:	00c79793          	slli	a5,a5,0xc
ffffffd600200958:	4db78793          	addi	a5,a5,1243
ffffffd60020095c:	431be637          	lui	a2,0x431be
ffffffd600200960:	e8260613          	addi	a2,a2,-382 # 431bde82 <PHY_SIZE+0x3b1bde82>
ffffffd600200964:	02061613          	slli	a2,a2,0x20
ffffffd600200968:	00f60633          	add	a2,a2,a5
ffffffd60020096c:	02c6b633          	mulhu	a2,a3,a2
ffffffd600200970:	01265613          	srli	a2,a2,0x12
ffffffd600200974:	000025b7          	lui	a1,0x2
ffffffd600200978:	71058593          	addi	a1,a1,1808 # 2710 <PGSIZE+0x1710>
ffffffd60020097c:	00004517          	auipc	a0,0x4
ffffffd600200980:	8f450513          	addi	a0,a0,-1804 # ffffffd600204270 <_srodata+0x270>
ffffffd600200984:	484000ef          	jal	ffffffd600200e08 <printk>
ffffffd600200988:	00000593          	li	a1,0
ffffffd60020098c:	00000517          	auipc	a0,0x0
ffffffd600200990:	b7850513          	addi	a0,a0,-1160 # ffffffd600200504 <kthreadd>
ffffffd600200994:	790000ef          	jal	ffffffd600201124 <kernel_thread>
ffffffd600200998:	00000593          	li	a1,0
ffffffd60020099c:	00001517          	auipc	a0,0x1
ffffffd6002009a0:	20450513          	addi	a0,a0,516 # ffffffd600201ba0 <test_sched>
ffffffd6002009a4:	bf5ff0ef          	jal	ffffffd600200598 <kthread_create>
ffffffd6002009a8:	02000793          	li	a5,32
ffffffd6002009ac:	1047a073          	csrs	sie,a5
ffffffd6002009b0:	00000513          	li	a0,0
ffffffd6002009b4:	1cd000ef          	jal	ffffffd600201380 <sbi_set_timer>
ffffffd6002009b8:	00000513          	li	a0,0
ffffffd6002009bc:	6ac000ef          	jal	ffffffd600201068 <do_exit>

ffffffd6002009c0 <fixsize>:
ffffffd6002009c0:	fff50513          	addi	a0,a0,-1
ffffffd6002009c4:	00155793          	srli	a5,a0,0x1
ffffffd6002009c8:	00a7e7b3          	or	a5,a5,a0
ffffffd6002009cc:	0027d713          	srli	a4,a5,0x2
ffffffd6002009d0:	00f76733          	or	a4,a4,a5
ffffffd6002009d4:	00475793          	srli	a5,a4,0x4
ffffffd6002009d8:	00e7e7b3          	or	a5,a5,a4
ffffffd6002009dc:	0087d713          	srli	a4,a5,0x8
ffffffd6002009e0:	00f76733          	or	a4,a4,a5
ffffffd6002009e4:	01075793          	srli	a5,a4,0x10
ffffffd6002009e8:	00e7e7b3          	or	a5,a5,a4
ffffffd6002009ec:	0207d513          	srli	a0,a5,0x20
ffffffd6002009f0:	00f56533          	or	a0,a0,a5
ffffffd6002009f4:	00150513          	addi	a0,a0,1
ffffffd6002009f8:	00008067          	ret

ffffffd6002009fc <buddy_free>:
ffffffd6002009fc:	10017873          	csrrci	a6,sstatus,2
ffffffd600200a00:	00351713          	slli	a4,a0,0x3
ffffffd600200a04:	00008797          	auipc	a5,0x8
ffffffd600200a08:	62c7b783          	ld	a5,1580(a5) # ffffffd600209030 <buddy+0x8>
ffffffd600200a0c:	00e787b3          	add	a5,a5,a4
ffffffd600200a10:	0007b783          	ld	a5,0(a5)
ffffffd600200a14:	04079463          	bnez	a5,ffffffd600200a5c <buddy_free+0x60>
ffffffd600200a18:	00008797          	auipc	a5,0x8
ffffffd600200a1c:	6207b783          	ld	a5,1568(a5) # ffffffd600209038 <buddy+0x10>
ffffffd600200a20:	00a787b3          	add	a5,a5,a0
ffffffd600200a24:	fff78793          	addi	a5,a5,-1
ffffffd600200a28:	00100693          	li	a3,1
ffffffd600200a2c:	00008617          	auipc	a2,0x8
ffffffd600200a30:	5fc63603          	ld	a2,1532(a2) # ffffffd600209028 <buddy>
ffffffd600200a34:	00379713          	slli	a4,a5,0x3
ffffffd600200a38:	00e60733          	add	a4,a2,a4
ffffffd600200a3c:	00073583          	ld	a1,0(a4)
ffffffd600200a40:	02058463          	beqz	a1,ffffffd600200a68 <buddy_free+0x6c>
ffffffd600200a44:	00169693          	slli	a3,a3,0x1
ffffffd600200a48:	02078063          	beqz	a5,ffffffd600200a68 <buddy_free+0x6c>
ffffffd600200a4c:	00178793          	addi	a5,a5,1
ffffffd600200a50:	0017d793          	srli	a5,a5,0x1
ffffffd600200a54:	fff78793          	addi	a5,a5,-1
ffffffd600200a58:	fd5ff06f          	j	ffffffd600200a2c <buddy_free+0x30>
ffffffd600200a5c:	00287813          	andi	a6,a6,2
ffffffd600200a60:	10082073          	csrs	sstatus,a6
ffffffd600200a64:	00008067          	ret
ffffffd600200a68:	00d73023          	sd	a3,0(a4)
ffffffd600200a6c:	0200006f          	j	ffffffd600200a8c <buddy_free+0x90>
ffffffd600200a70:	00379713          	slli	a4,a5,0x3
ffffffd600200a74:	00e60733          	add	a4,a2,a4
ffffffd600200a78:	00d73023          	sd	a3,0(a4)
ffffffd600200a7c:	0100006f          	j	ffffffd600200a8c <buddy_free+0x90>
ffffffd600200a80:	00379713          	slli	a4,a5,0x3
ffffffd600200a84:	00e60733          	add	a4,a2,a4
ffffffd600200a88:	00b73023          	sd	a1,0(a4)
ffffffd600200a8c:	04078263          	beqz	a5,ffffffd600200ad0 <buddy_free+0xd4>
ffffffd600200a90:	00178793          	addi	a5,a5,1
ffffffd600200a94:	0017d713          	srli	a4,a5,0x1
ffffffd600200a98:	fff70793          	addi	a5,a4,-1
ffffffd600200a9c:	00169693          	slli	a3,a3,0x1
ffffffd600200aa0:	00471593          	slli	a1,a4,0x4
ffffffd600200aa4:	ff858593          	addi	a1,a1,-8
ffffffd600200aa8:	00b605b3          	add	a1,a2,a1
ffffffd600200aac:	0005b583          	ld	a1,0(a1)
ffffffd600200ab0:	00471713          	slli	a4,a4,0x4
ffffffd600200ab4:	00e60733          	add	a4,a2,a4
ffffffd600200ab8:	00073703          	ld	a4,0(a4)
ffffffd600200abc:	00e58533          	add	a0,a1,a4
ffffffd600200ac0:	fad508e3          	beq	a0,a3,ffffffd600200a70 <buddy_free+0x74>
ffffffd600200ac4:	fae5fee3          	bgeu	a1,a4,ffffffd600200a80 <buddy_free+0x84>
ffffffd600200ac8:	00070593          	mv	a1,a4
ffffffd600200acc:	fb5ff06f          	j	ffffffd600200a80 <buddy_free+0x84>
ffffffd600200ad0:	00287813          	andi	a6,a6,2
ffffffd600200ad4:	10082073          	csrs	sstatus,a6
ffffffd600200ad8:	00008067          	ret

ffffffd600200adc <buddy_alloc>:
ffffffd600200adc:	ff010113          	addi	sp,sp,-16
ffffffd600200ae0:	00113423          	sd	ra,8(sp)
ffffffd600200ae4:	00050c63          	beqz	a0,ffffffd600200afc <buddy_alloc+0x20>
ffffffd600200ae8:	fff50793          	addi	a5,a0,-1
ffffffd600200aec:	00a7f7b3          	and	a5,a5,a0
ffffffd600200af0:	00078863          	beqz	a5,ffffffd600200b00 <buddy_alloc+0x24>
ffffffd600200af4:	ecdff0ef          	jal	ffffffd6002009c0 <fixsize>
ffffffd600200af8:	0080006f          	j	ffffffd600200b00 <buddy_alloc+0x24>
ffffffd600200afc:	00100513          	li	a0,1
ffffffd600200b00:	00008697          	auipc	a3,0x8
ffffffd600200b04:	5286b683          	ld	a3,1320(a3) # ffffffd600209028 <buddy>
ffffffd600200b08:	0006b783          	ld	a5,0(a3)
ffffffd600200b0c:	00a7ec63          	bltu	a5,a0,ffffffd600200b24 <buddy_alloc+0x48>
ffffffd600200b10:	00008817          	auipc	a6,0x8
ffffffd600200b14:	52883803          	ld	a6,1320(a6) # ffffffd600209038 <buddy+0x10>
ffffffd600200b18:	00080613          	mv	a2,a6
ffffffd600200b1c:	00000713          	li	a4,0
ffffffd600200b20:	0440006f          	j	ffffffd600200b64 <buddy_alloc+0x88>
ffffffd600200b24:	080007b7          	lui	a5,0x8000
ffffffd600200b28:	00003717          	auipc	a4,0x3
ffffffd600200b2c:	78070713          	addi	a4,a4,1920 # ffffffd6002042a8 <_srodata+0x2a8>
ffffffd600200b30:	00004697          	auipc	a3,0x4
ffffffd600200b34:	c1068693          	addi	a3,a3,-1008 # ffffffd600204740 <__func__.0>
ffffffd600200b38:	06200613          	li	a2,98
ffffffd600200b3c:	00003597          	auipc	a1,0x3
ffffffd600200b40:	7c458593          	addi	a1,a1,1988 # ffffffd600204300 <_srodata+0x300>
ffffffd600200b44:	00000513          	li	a0,0
ffffffd600200b48:	bd5ff0ef          	jal	ffffffd60020071c <log_print>
ffffffd600200b4c:	00100593          	li	a1,1
ffffffd600200b50:	00000513          	li	a0,0
ffffffd600200b54:	13d000ef          	jal	ffffffd600201490 <sbi_system_reset>
ffffffd600200b58:	00171713          	slli	a4,a4,0x1
ffffffd600200b5c:	00270713          	addi	a4,a4,2
ffffffd600200b60:	00165613          	srli	a2,a2,0x1
ffffffd600200b64:	02c50263          	beq	a0,a2,ffffffd600200b88 <buddy_alloc+0xac>
ffffffd600200b68:	00471793          	slli	a5,a4,0x4
ffffffd600200b6c:	00878793          	addi	a5,a5,8 # 8000008 <PHY_SIZE+0x8>
ffffffd600200b70:	00f687b3          	add	a5,a3,a5
ffffffd600200b74:	0007b783          	ld	a5,0(a5)
ffffffd600200b78:	fea7e0e3          	bltu	a5,a0,ffffffd600200b58 <buddy_alloc+0x7c>
ffffffd600200b7c:	00171713          	slli	a4,a4,0x1
ffffffd600200b80:	00170713          	addi	a4,a4,1
ffffffd600200b84:	fddff06f          	j	ffffffd600200b60 <buddy_alloc+0x84>
ffffffd600200b88:	00371793          	slli	a5,a4,0x3
ffffffd600200b8c:	00f687b3          	add	a5,a3,a5
ffffffd600200b90:	0007b023          	sd	zero,0(a5)
ffffffd600200b94:	00170513          	addi	a0,a4,1
ffffffd600200b98:	02c50533          	mul	a0,a0,a2
ffffffd600200b9c:	41050533          	sub	a0,a0,a6
ffffffd600200ba0:	00351613          	slli	a2,a0,0x3
ffffffd600200ba4:	00008797          	auipc	a5,0x8
ffffffd600200ba8:	48c7b783          	ld	a5,1164(a5) # ffffffd600209030 <buddy+0x8>
ffffffd600200bac:	00c787b3          	add	a5,a5,a2
ffffffd600200bb0:	00100613          	li	a2,1
ffffffd600200bb4:	00c7b023          	sd	a2,0(a5)
ffffffd600200bb8:	0100006f          	j	ffffffd600200bc8 <buddy_alloc+0xec>
ffffffd600200bbc:	00371793          	slli	a5,a4,0x3
ffffffd600200bc0:	00f687b3          	add	a5,a3,a5
ffffffd600200bc4:	00c7b023          	sd	a2,0(a5)
ffffffd600200bc8:	02070c63          	beqz	a4,ffffffd600200c00 <buddy_alloc+0x124>
ffffffd600200bcc:	00170793          	addi	a5,a4,1
ffffffd600200bd0:	0017d793          	srli	a5,a5,0x1
ffffffd600200bd4:	fff78713          	addi	a4,a5,-1
ffffffd600200bd8:	00479613          	slli	a2,a5,0x4
ffffffd600200bdc:	ff860613          	addi	a2,a2,-8
ffffffd600200be0:	00c68633          	add	a2,a3,a2
ffffffd600200be4:	00479793          	slli	a5,a5,0x4
ffffffd600200be8:	00f687b3          	add	a5,a3,a5
ffffffd600200bec:	0007b783          	ld	a5,0(a5)
ffffffd600200bf0:	00063603          	ld	a2,0(a2)
ffffffd600200bf4:	fcf674e3          	bgeu	a2,a5,ffffffd600200bbc <buddy_alloc+0xe0>
ffffffd600200bf8:	00078613          	mv	a2,a5
ffffffd600200bfc:	fc1ff06f          	j	ffffffd600200bbc <buddy_alloc+0xe0>
ffffffd600200c00:	00813083          	ld	ra,8(sp)
ffffffd600200c04:	01010113          	addi	sp,sp,16
ffffffd600200c08:	00008067          	ret

ffffffd600200c0c <mm_init>:
ffffffd600200c0c:	fe010113          	addi	sp,sp,-32
ffffffd600200c10:	00113c23          	sd	ra,24(sp)
ffffffd600200c14:	00813823          	sd	s0,16(sp)
ffffffd600200c18:	00913423          	sd	s1,8(sp)
ffffffd600200c1c:	00003717          	auipc	a4,0x3
ffffffd600200c20:	6ec70713          	addi	a4,a4,1772 # ffffffd600204308 <_srodata+0x308>
ffffffd600200c24:	00004697          	auipc	a3,0x4
ffffffd600200c28:	b0c68693          	addi	a3,a3,-1268 # ffffffd600204730 <__func__.1>
ffffffd600200c2c:	08200613          	li	a2,130
ffffffd600200c30:	00003597          	auipc	a1,0x3
ffffffd600200c34:	6d058593          	addi	a1,a1,1744 # ffffffd600204300 <_srodata+0x300>
ffffffd600200c38:	00200513          	li	a0,2
ffffffd600200c3c:	ae1ff0ef          	jal	ffffffd60020071c <log_print>
ffffffd600200c40:	00008417          	auipc	s0,0x8
ffffffd600200c44:	3e840413          	addi	s0,s0,1000 # ffffffd600209028 <buddy>
ffffffd600200c48:	000087b7          	lui	a5,0x8
ffffffd600200c4c:	00f43823          	sd	a5,16(s0)
ffffffd600200c50:	00006497          	auipc	s1,0x6
ffffffd600200c54:	3b048493          	addi	s1,s1,944 # ffffffd600207000 <free_page_start>
ffffffd600200c58:	0004b503          	ld	a0,0(s1)
ffffffd600200c5c:	00a43023          	sd	a0,0(s0)
ffffffd600200c60:	000807b7          	lui	a5,0x80
ffffffd600200c64:	00f507b3          	add	a5,a0,a5
ffffffd600200c68:	00f4b023          	sd	a5,0(s1)
ffffffd600200c6c:	00080637          	lui	a2,0x80
ffffffd600200c70:	00000593          	li	a1,0
ffffffd600200c74:	309010ef          	jal	ffffffd60020277c <memset>
ffffffd600200c78:	0004b503          	ld	a0,0(s1)
ffffffd600200c7c:	00a43423          	sd	a0,8(s0)
ffffffd600200c80:	01043603          	ld	a2,16(s0)
ffffffd600200c84:	00361613          	slli	a2,a2,0x3
ffffffd600200c88:	00c507b3          	add	a5,a0,a2
ffffffd600200c8c:	00f4b023          	sd	a5,0(s1)
ffffffd600200c90:	00000593          	li	a1,0
ffffffd600200c94:	2e9010ef          	jal	ffffffd60020277c <memset>
ffffffd600200c98:	01043583          	ld	a1,16(s0)
ffffffd600200c9c:	00159593          	slli	a1,a1,0x1
ffffffd600200ca0:	00058613          	mv	a2,a1
ffffffd600200ca4:	00000793          	li	a5,0
ffffffd600200ca8:	01c0006f          	j	ffffffd600200cc4 <mm_init+0xb8>
ffffffd600200cac:	00379793          	slli	a5,a5,0x3
ffffffd600200cb0:	00008717          	auipc	a4,0x8
ffffffd600200cb4:	37873703          	ld	a4,888(a4) # ffffffd600209028 <buddy>
ffffffd600200cb8:	00f707b3          	add	a5,a4,a5
ffffffd600200cbc:	00c7b023          	sd	a2,0(a5) # 80000 <PGSIZE+0x7f000>
ffffffd600200cc0:	00068793          	mv	a5,a3
ffffffd600200cc4:	fff58713          	addi	a4,a1,-1
ffffffd600200cc8:	00e7fc63          	bgeu	a5,a4,ffffffd600200ce0 <mm_init+0xd4>
ffffffd600200ccc:	00178693          	addi	a3,a5,1
ffffffd600200cd0:	00f6f733          	and	a4,a3,a5
ffffffd600200cd4:	fc071ce3          	bnez	a4,ffffffd600200cac <mm_init+0xa0>
ffffffd600200cd8:	00165613          	srli	a2,a2,0x1
ffffffd600200cdc:	fd1ff06f          	j	ffffffd600200cac <mm_init+0xa0>
ffffffd600200ce0:	00006417          	auipc	s0,0x6
ffffffd600200ce4:	32043403          	ld	s0,800(s0) # ffffffd600207000 <free_page_start>
ffffffd600200ce8:	01500793          	li	a5,21
ffffffd600200cec:	02179793          	slli	a5,a5,0x21
ffffffd600200cf0:	00f40433          	add	s0,s0,a5
ffffffd600200cf4:	00c45413          	srli	s0,s0,0xc
ffffffd600200cf8:	0100006f          	j	ffffffd600200d08 <mm_init+0xfc>
ffffffd600200cfc:	00100513          	li	a0,1
ffffffd600200d00:	dddff0ef          	jal	ffffffd600200adc <buddy_alloc>
ffffffd600200d04:	fff40413          	addi	s0,s0,-1
ffffffd600200d08:	fe041ae3          	bnez	s0,ffffffd600200cfc <mm_init+0xf0>
ffffffd600200d0c:	00008797          	auipc	a5,0x8
ffffffd600200d10:	32c7b783          	ld	a5,812(a5) # ffffffd600209038 <buddy+0x10>
ffffffd600200d14:	00003717          	auipc	a4,0x3
ffffffd600200d18:	60c70713          	addi	a4,a4,1548 # ffffffd600204320 <_srodata+0x320>
ffffffd600200d1c:	00004697          	auipc	a3,0x4
ffffffd600200d20:	a1468693          	addi	a3,a3,-1516 # ffffffd600204730 <__func__.1>
ffffffd600200d24:	09f00613          	li	a2,159
ffffffd600200d28:	00003597          	auipc	a1,0x3
ffffffd600200d2c:	5d858593          	addi	a1,a1,1496 # ffffffd600204300 <_srodata+0x300>
ffffffd600200d30:	00200513          	li	a0,2
ffffffd600200d34:	9e9ff0ef          	jal	ffffffd60020071c <log_print>
ffffffd600200d38:	01813083          	ld	ra,24(sp)
ffffffd600200d3c:	01013403          	ld	s0,16(sp)
ffffffd600200d40:	00813483          	ld	s1,8(sp)
ffffffd600200d44:	02010113          	addi	sp,sp,32
ffffffd600200d48:	00008067          	ret

ffffffd600200d4c <alloc_pages>:
ffffffd600200d4c:	ff010113          	addi	sp,sp,-16
ffffffd600200d50:	00113423          	sd	ra,8(sp)
ffffffd600200d54:	00813023          	sd	s0,0(sp)
ffffffd600200d58:	10017473          	csrrci	s0,sstatus,2
ffffffd600200d5c:	d81ff0ef          	jal	ffffffd600200adc <buddy_alloc>
ffffffd600200d60:	00247413          	andi	s0,s0,2
ffffffd600200d64:	10042073          	csrs	sstatus,s0
ffffffd600200d68:	00c51513          	slli	a0,a0,0xc
ffffffd600200d6c:	feb00793          	li	a5,-21
ffffffd600200d70:	02179793          	slli	a5,a5,0x21
ffffffd600200d74:	00f50533          	add	a0,a0,a5
ffffffd600200d78:	00813083          	ld	ra,8(sp)
ffffffd600200d7c:	00013403          	ld	s0,0(sp)
ffffffd600200d80:	01010113          	addi	sp,sp,16
ffffffd600200d84:	00008067          	ret

ffffffd600200d88 <alloc_page>:
ffffffd600200d88:	ff010113          	addi	sp,sp,-16
ffffffd600200d8c:	00113423          	sd	ra,8(sp)
ffffffd600200d90:	00100513          	li	a0,1
ffffffd600200d94:	fb9ff0ef          	jal	ffffffd600200d4c <alloc_pages>
ffffffd600200d98:	00813083          	ld	ra,8(sp)
ffffffd600200d9c:	01010113          	addi	sp,sp,16
ffffffd600200da0:	00008067          	ret

ffffffd600200da4 <free_pages>:
ffffffd600200da4:	ff010113          	addi	sp,sp,-16
ffffffd600200da8:	00113423          	sd	ra,8(sp)
ffffffd600200dac:	01500793          	li	a5,21
ffffffd600200db0:	02179793          	slli	a5,a5,0x21
ffffffd600200db4:	00f50533          	add	a0,a0,a5
ffffffd600200db8:	00c55513          	srli	a0,a0,0xc
ffffffd600200dbc:	c41ff0ef          	jal	ffffffd6002009fc <buddy_free>
ffffffd600200dc0:	00813083          	ld	ra,8(sp)
ffffffd600200dc4:	01010113          	addi	sp,sp,16
ffffffd600200dc8:	00008067          	ret

ffffffd600200dcc <printk_sbi_write>:
ffffffd600200dcc:	ff010113          	addi	sp,sp,-16
ffffffd600200dd0:	00113423          	sd	ra,8(sp)
ffffffd600200dd4:	00813023          	sd	s0,0(sp)
ffffffd600200dd8:	00060413          	mv	s0,a2
ffffffd600200ddc:	00000613          	li	a2,0
ffffffd600200de0:	05500793          	li	a5,85
ffffffd600200de4:	01f79793          	slli	a5,a5,0x1f
ffffffd600200de8:	00f585b3          	add	a1,a1,a5
ffffffd600200dec:	00040513          	mv	a0,s0
ffffffd600200df0:	5d4000ef          	jal	ffffffd6002013c4 <sbi_debug_console_write>
ffffffd600200df4:	0004051b          	sext.w	a0,s0
ffffffd600200df8:	00813083          	ld	ra,8(sp)
ffffffd600200dfc:	00013403          	ld	s0,0(sp)
ffffffd600200e00:	01010113          	addi	sp,sp,16
ffffffd600200e04:	00008067          	ret

ffffffd600200e08 <printk>:
ffffffd600200e08:	f8010113          	addi	sp,sp,-128
ffffffd600200e0c:	02113c23          	sd	ra,56(sp)
ffffffd600200e10:	04b13423          	sd	a1,72(sp)
ffffffd600200e14:	04c13823          	sd	a2,80(sp)
ffffffd600200e18:	04d13c23          	sd	a3,88(sp)
ffffffd600200e1c:	06e13023          	sd	a4,96(sp)
ffffffd600200e20:	06f13423          	sd	a5,104(sp)
ffffffd600200e24:	07013823          	sd	a6,112(sp)
ffffffd600200e28:	07113c23          	sd	a7,120(sp)
ffffffd600200e2c:	00013823          	sd	zero,16(sp)
ffffffd600200e30:	00013c23          	sd	zero,24(sp)
ffffffd600200e34:	02013023          	sd	zero,32(sp)
ffffffd600200e38:	02013423          	sd	zero,40(sp)
ffffffd600200e3c:	00000797          	auipc	a5,0x0
ffffffd600200e40:	f9078793          	addi	a5,a5,-112 # ffffffd600200dcc <printk_sbi_write>
ffffffd600200e44:	02f13023          	sd	a5,32(sp)
ffffffd600200e48:	04810613          	addi	a2,sp,72
ffffffd600200e4c:	00c13423          	sd	a2,8(sp)
ffffffd600200e50:	00050593          	mv	a1,a0
ffffffd600200e54:	01010513          	addi	a0,sp,16
ffffffd600200e58:	239020ef          	jal	ffffffd600203890 <vfprintf>
ffffffd600200e5c:	03813083          	ld	ra,56(sp)
ffffffd600200e60:	08010113          	addi	sp,sp,128
ffffffd600200e64:	00008067          	ret

ffffffd600200e68 <create_pid>:
ffffffd600200e68:	00006797          	auipc	a5,0x6
ffffffd600200e6c:	1a078793          	addi	a5,a5,416 # ffffffd600207008 <pm_nr_tasks>
ffffffd600200e70:	0007a503          	lw	a0,0(a5)
ffffffd600200e74:	0015071b          	addiw	a4,a0,1
ffffffd600200e78:	00e7a023          	sw	a4,0(a5)
ffffffd600200e7c:	00008067          	ret

ffffffd600200e80 <task_init>:
ffffffd600200e80:	ff010113          	addi	sp,sp,-16
ffffffd600200e84:	00113423          	sd	ra,8(sp)
ffffffd600200e88:	00813023          	sd	s0,0(sp)
ffffffd600200e8c:	0a800593          	li	a1,168
ffffffd600200e90:	00003517          	auipc	a0,0x3
ffffffd600200e94:	4b850513          	addi	a0,a0,1208 # ffffffd600204348 <_srodata+0x348>
ffffffd600200e98:	b84ff0ef          	jal	ffffffd60020021c <kmem_cache_create>
ffffffd600200e9c:	00008717          	auipc	a4,0x8
ffffffd600200ea0:	16a73623          	sd	a0,364(a4) # ffffffd600209008 <task_cache>
ffffffd600200ea4:	cb0ff0ef          	jal	ffffffd600200354 <kmem_cache_alloc>
ffffffd600200ea8:	00050413          	mv	s0,a0
ffffffd600200eac:	0a800613          	li	a2,168
ffffffd600200eb0:	00000593          	li	a1,0
ffffffd600200eb4:	0c9010ef          	jal	ffffffd60020277c <memset>
ffffffd600200eb8:	ed1ff0ef          	jal	ffffffd600200d88 <alloc_page>
ffffffd600200ebc:	08a43423          	sd	a0,136(s0)
ffffffd600200ec0:	08043823          	sd	zero,144(s0)
ffffffd600200ec4:	00040213          	mv	tp,s0
ffffffd600200ec8:	00005797          	auipc	a5,0x5
ffffffd600200ecc:	16878793          	addi	a5,a5,360 # ffffffd600206030 <task_list>
ffffffd600200ed0:	0007b703          	ld	a4,0(a5)
ffffffd600200ed4:	00e43023          	sd	a4,0(s0)
ffffffd600200ed8:	00873423          	sd	s0,8(a4)
ffffffd600200edc:	0087b023          	sd	s0,0(a5)
ffffffd600200ee0:	00f43423          	sd	a5,8(s0)
ffffffd600200ee4:	00813083          	ld	ra,8(sp)
ffffffd600200ee8:	00013403          	ld	s0,0(sp)
ffffffd600200eec:	01010113          	addi	sp,sp,16
ffffffd600200ef0:	00008067          	ret

ffffffd600200ef4 <switch_to>:
ffffffd600200ef4:	fe010113          	addi	sp,sp,-32
ffffffd600200ef8:	00113c23          	sd	ra,24(sp)
ffffffd600200efc:	00813823          	sd	s0,16(sp)
ffffffd600200f00:	00913423          	sd	s1,8(sp)
ffffffd600200f04:	00050413          	mv	s0,a0
ffffffd600200f08:	00020493          	mv	s1,tp
ffffffd600200f0c:	01053783          	ld	a5,16(a0)
ffffffd600200f10:	00003717          	auipc	a4,0x3
ffffffd600200f14:	44870713          	addi	a4,a4,1096 # ffffffd600204358 <_srodata+0x358>
ffffffd600200f18:	00004697          	auipc	a3,0x4
ffffffd600200f1c:	85868693          	addi	a3,a3,-1960 # ffffffd600204770 <__func__.2>
ffffffd600200f20:	04400613          	li	a2,68
ffffffd600200f24:	00003597          	auipc	a1,0x3
ffffffd600200f28:	44c58593          	addi	a1,a1,1100 # ffffffd600204370 <_srodata+0x370>
ffffffd600200f2c:	00300513          	li	a0,3
ffffffd600200f30:	fecff0ef          	jal	ffffffd60020071c <log_print>
ffffffd600200f34:	00040593          	mv	a1,s0
ffffffd600200f38:	00048513          	mv	a0,s1
ffffffd600200f3c:	a58ff0ef          	jal	ffffffd600200194 <__switch_to>
ffffffd600200f40:	00003717          	auipc	a4,0x3
ffffffd600200f44:	43870713          	addi	a4,a4,1080 # ffffffd600204378 <_srodata+0x378>
ffffffd600200f48:	00004697          	auipc	a3,0x4
ffffffd600200f4c:	82868693          	addi	a3,a3,-2008 # ffffffd600204770 <__func__.2>
ffffffd600200f50:	04600613          	li	a2,70
ffffffd600200f54:	00003597          	auipc	a1,0x3
ffffffd600200f58:	41c58593          	addi	a1,a1,1052 # ffffffd600204370 <_srodata+0x370>
ffffffd600200f5c:	00300513          	li	a0,3
ffffffd600200f60:	fbcff0ef          	jal	ffffffd60020071c <log_print>
ffffffd600200f64:	01813083          	ld	ra,24(sp)
ffffffd600200f68:	01013403          	ld	s0,16(sp)
ffffffd600200f6c:	00813483          	ld	s1,8(sp)
ffffffd600200f70:	02010113          	addi	sp,sp,32
ffffffd600200f74:	00008067          	ret

ffffffd600200f78 <copy_process>:
ffffffd600200f78:	fe010113          	addi	sp,sp,-32
ffffffd600200f7c:	00113c23          	sd	ra,24(sp)
ffffffd600200f80:	00813823          	sd	s0,16(sp)
ffffffd600200f84:	00913423          	sd	s1,8(sp)
ffffffd600200f88:	00050493          	mv	s1,a0
ffffffd600200f8c:	00008517          	auipc	a0,0x8
ffffffd600200f90:	07c53503          	ld	a0,124(a0) # ffffffd600209008 <task_cache>
ffffffd600200f94:	bc0ff0ef          	jal	ffffffd600200354 <kmem_cache_alloc>
ffffffd600200f98:	00050413          	mv	s0,a0
ffffffd600200f9c:	08050663          	beqz	a0,ffffffd600201028 <copy_process+0xb0>
ffffffd600200fa0:	0a048063          	beqz	s1,ffffffd600201040 <copy_process+0xc8>
ffffffd600200fa4:	0a800613          	li	a2,168
ffffffd600200fa8:	00048593          	mv	a1,s1
ffffffd600200fac:	2dc010ef          	jal	ffffffd600202288 <memcpy>
ffffffd600200fb0:	dd9ff0ef          	jal	ffffffd600200d88 <alloc_page>
ffffffd600200fb4:	00050493          	mv	s1,a0
ffffffd600200fb8:	08a43423          	sd	a0,136(s0)
ffffffd600200fbc:	08050a63          	beqz	a0,ffffffd600201050 <copy_process+0xd8>
ffffffd600200fc0:	ea9ff0ef          	jal	ffffffd600200e68 <create_pid>
ffffffd600200fc4:	00a43823          	sd	a0,16(s0)
ffffffd600200fc8:	08043823          	sd	zero,144(s0)
ffffffd600200fcc:	0007a7b7          	lui	a5,0x7a
ffffffd600200fd0:	12078793          	addi	a5,a5,288 # 7a120 <PGSIZE+0x79120>
ffffffd600200fd4:	08f43c23          	sd	a5,152(s0)
ffffffd600200fd8:	02043023          	sd	zero,32(s0)
ffffffd600200fdc:	00043c23          	sd	zero,24(s0)
ffffffd600200fe0:	00005797          	auipc	a5,0x5
ffffffd600200fe4:	05078793          	addi	a5,a5,80 # ffffffd600206030 <task_list>
ffffffd600200fe8:	0087b703          	ld	a4,8(a5)
ffffffd600200fec:	00873023          	sd	s0,0(a4)
ffffffd600200ff0:	0087b703          	ld	a4,8(a5)
ffffffd600200ff4:	00e43423          	sd	a4,8(s0)
ffffffd600200ff8:	00f43023          	sd	a5,0(s0)
ffffffd600200ffc:	0087b423          	sd	s0,8(a5)
ffffffd600201000:	01043783          	ld	a5,16(s0)
ffffffd600201004:	00003717          	auipc	a4,0x3
ffffffd600201008:	38470713          	addi	a4,a4,900 # ffffffd600204388 <_srodata+0x388>
ffffffd60020100c:	00003697          	auipc	a3,0x3
ffffffd600201010:	75468693          	addi	a3,a3,1876 # ffffffd600204760 <__func__.1>
ffffffd600201014:	06a00613          	li	a2,106
ffffffd600201018:	00003597          	auipc	a1,0x3
ffffffd60020101c:	35858593          	addi	a1,a1,856 # ffffffd600204370 <_srodata+0x370>
ffffffd600201020:	00300513          	li	a0,3
ffffffd600201024:	ef8ff0ef          	jal	ffffffd60020071c <log_print>
ffffffd600201028:	00040513          	mv	a0,s0
ffffffd60020102c:	01813083          	ld	ra,24(sp)
ffffffd600201030:	01013403          	ld	s0,16(sp)
ffffffd600201034:	00813483          	ld	s1,8(sp)
ffffffd600201038:	02010113          	addi	sp,sp,32
ffffffd60020103c:	00008067          	ret
ffffffd600201040:	0a800613          	li	a2,168
ffffffd600201044:	00000593          	li	a1,0
ffffffd600201048:	734010ef          	jal	ffffffd60020277c <memset>
ffffffd60020104c:	f65ff06f          	j	ffffffd600200fb0 <copy_process+0x38>
ffffffd600201050:	00040593          	mv	a1,s0
ffffffd600201054:	00008517          	auipc	a0,0x8
ffffffd600201058:	fb453503          	ld	a0,-76(a0) # ffffffd600209008 <task_cache>
ffffffd60020105c:	ba4ff0ef          	jal	ffffffd600200400 <kmem_cache_free>
ffffffd600201060:	00048413          	mv	s0,s1
ffffffd600201064:	fc5ff06f          	j	ffffffd600201028 <copy_process+0xb0>

ffffffd600201068 <do_exit>:
ffffffd600201068:	ff010113          	addi	sp,sp,-16
ffffffd60020106c:	00113423          	sd	ra,8(sp)
ffffffd600201070:	00400793          	li	a5,4
ffffffd600201074:	08f23823          	sd	a5,144(tp) # 90 <PGSIZE-0xf70>
ffffffd600201078:	564000ef          	jal	ffffffd6002015dc <schedule>

ffffffd60020107c <release_task>:
ffffffd60020107c:	fe010113          	addi	sp,sp,-32
ffffffd600201080:	00113c23          	sd	ra,24(sp)
ffffffd600201084:	00813823          	sd	s0,16(sp)
ffffffd600201088:	00913423          	sd	s1,8(sp)
ffffffd60020108c:	00050413          	mv	s0,a0
ffffffd600201090:	01052483          	lw	s1,16(a0)
ffffffd600201094:	00048793          	mv	a5,s1
ffffffd600201098:	00003717          	auipc	a4,0x3
ffffffd60020109c:	31070713          	addi	a4,a4,784 # ffffffd6002043a8 <_srodata+0x3a8>
ffffffd6002010a0:	00003697          	auipc	a3,0x3
ffffffd6002010a4:	6b068693          	addi	a3,a3,1712 # ffffffd600204750 <__func__.0>
ffffffd6002010a8:	07d00613          	li	a2,125
ffffffd6002010ac:	00003597          	auipc	a1,0x3
ffffffd6002010b0:	2c458593          	addi	a1,a1,708 # ffffffd600204370 <_srodata+0x370>
ffffffd6002010b4:	00300513          	li	a0,3
ffffffd6002010b8:	e64ff0ef          	jal	ffffffd60020071c <log_print>
ffffffd6002010bc:	00843703          	ld	a4,8(s0)
ffffffd6002010c0:	00043783          	ld	a5,0(s0)
ffffffd6002010c4:	00f73023          	sd	a5,0(a4)
ffffffd6002010c8:	00843703          	ld	a4,8(s0)
ffffffd6002010cc:	00e7b423          	sd	a4,8(a5)
ffffffd6002010d0:	08843503          	ld	a0,136(s0)
ffffffd6002010d4:	cd1ff0ef          	jal	ffffffd600200da4 <free_pages>
ffffffd6002010d8:	00040593          	mv	a1,s0
ffffffd6002010dc:	00008517          	auipc	a0,0x8
ffffffd6002010e0:	f2c53503          	ld	a0,-212(a0) # ffffffd600209008 <task_cache>
ffffffd6002010e4:	b1cff0ef          	jal	ffffffd600200400 <kmem_cache_free>
ffffffd6002010e8:	00048793          	mv	a5,s1
ffffffd6002010ec:	00003717          	auipc	a4,0x3
ffffffd6002010f0:	2d470713          	addi	a4,a4,724 # ffffffd6002043c0 <_srodata+0x3c0>
ffffffd6002010f4:	00003697          	auipc	a3,0x3
ffffffd6002010f8:	65c68693          	addi	a3,a3,1628 # ffffffd600204750 <__func__.0>
ffffffd6002010fc:	08900613          	li	a2,137
ffffffd600201100:	00003597          	auipc	a1,0x3
ffffffd600201104:	27058593          	addi	a1,a1,624 # ffffffd600204370 <_srodata+0x370>
ffffffd600201108:	00300513          	li	a0,3
ffffffd60020110c:	e10ff0ef          	jal	ffffffd60020071c <log_print>
ffffffd600201110:	01813083          	ld	ra,24(sp)
ffffffd600201114:	01013403          	ld	s0,16(sp)
ffffffd600201118:	00813483          	ld	s1,8(sp)
ffffffd60020111c:	02010113          	addi	sp,sp,32
ffffffd600201120:	00008067          	ret

ffffffd600201124 <kernel_thread>:
ffffffd600201124:	fe010113          	addi	sp,sp,-32
ffffffd600201128:	00113c23          	sd	ra,24(sp)
ffffffd60020112c:	00813823          	sd	s0,16(sp)
ffffffd600201130:	00913423          	sd	s1,8(sp)
ffffffd600201134:	00050413          	mv	s0,a0
ffffffd600201138:	00058493          	mv	s1,a1
ffffffd60020113c:	00000513          	li	a0,0
ffffffd600201140:	e39ff0ef          	jal	ffffffd600200f78 <copy_process>
ffffffd600201144:	02050463          	beqz	a0,ffffffd60020116c <kernel_thread+0x48>
ffffffd600201148:	fffff797          	auipc	a5,0xfffff
ffffffd60020114c:	0c478793          	addi	a5,a5,196 # ffffffd60020020c <__kthread>
ffffffd600201150:	00f53c23          	sd	a5,24(a0)
ffffffd600201154:	02853423          	sd	s0,40(a0)
ffffffd600201158:	02953823          	sd	s1,48(a0)
ffffffd60020115c:	08853783          	ld	a5,136(a0)
ffffffd600201160:	00001737          	lui	a4,0x1
ffffffd600201164:	00e787b3          	add	a5,a5,a4
ffffffd600201168:	02f53023          	sd	a5,32(a0)
ffffffd60020116c:	01813083          	ld	ra,24(sp)
ffffffd600201170:	01013403          	ld	s0,16(sp)
ffffffd600201174:	00813483          	ld	s1,8(sp)
ffffffd600201178:	02010113          	addi	sp,sp,32
ffffffd60020117c:	00008067          	ret

ffffffd600201180 <sbi_ecall>:
ffffffd600201180:	ff010113          	addi	sp,sp,-16
ffffffd600201184:	00050313          	mv	t1,a0
ffffffd600201188:	00058e13          	mv	t3,a1
ffffffd60020118c:	00060513          	mv	a0,a2
ffffffd600201190:	00068593          	mv	a1,a3
ffffffd600201194:	00070613          	mv	a2,a4
ffffffd600201198:	00078693          	mv	a3,a5
ffffffd60020119c:	00080713          	mv	a4,a6
ffffffd6002011a0:	00088793          	mv	a5,a7
ffffffd6002011a4:	000e0813          	mv	a6,t3
ffffffd6002011a8:	00030893          	mv	a7,t1
ffffffd6002011ac:	00000073          	ecall
ffffffd6002011b0:	00a13023          	sd	a0,0(sp)
ffffffd6002011b4:	00b13423          	sd	a1,8(sp)
ffffffd6002011b8:	01010113          	addi	sp,sp,16
ffffffd6002011bc:	00008067          	ret

ffffffd6002011c0 <sbi_get_spec_version>:
ffffffd6002011c0:	fe010113          	addi	sp,sp,-32
ffffffd6002011c4:	00113c23          	sd	ra,24(sp)
ffffffd6002011c8:	00000893          	li	a7,0
ffffffd6002011cc:	00000813          	li	a6,0
ffffffd6002011d0:	00000793          	li	a5,0
ffffffd6002011d4:	00000713          	li	a4,0
ffffffd6002011d8:	00000693          	li	a3,0
ffffffd6002011dc:	00000613          	li	a2,0
ffffffd6002011e0:	00000593          	li	a1,0
ffffffd6002011e4:	01000513          	li	a0,16
ffffffd6002011e8:	f99ff0ef          	jal	ffffffd600201180 <sbi_ecall>
ffffffd6002011ec:	00a13023          	sd	a0,0(sp)
ffffffd6002011f0:	00b13423          	sd	a1,8(sp)
ffffffd6002011f4:	01813083          	ld	ra,24(sp)
ffffffd6002011f8:	02010113          	addi	sp,sp,32
ffffffd6002011fc:	00008067          	ret

ffffffd600201200 <sbi_get_impl_id>:
ffffffd600201200:	fe010113          	addi	sp,sp,-32
ffffffd600201204:	00113c23          	sd	ra,24(sp)
ffffffd600201208:	00000893          	li	a7,0
ffffffd60020120c:	00000813          	li	a6,0
ffffffd600201210:	00000793          	li	a5,0
ffffffd600201214:	00000713          	li	a4,0
ffffffd600201218:	00000693          	li	a3,0
ffffffd60020121c:	00000613          	li	a2,0
ffffffd600201220:	00100593          	li	a1,1
ffffffd600201224:	01000513          	li	a0,16
ffffffd600201228:	f59ff0ef          	jal	ffffffd600201180 <sbi_ecall>
ffffffd60020122c:	00a13023          	sd	a0,0(sp)
ffffffd600201230:	00b13423          	sd	a1,8(sp)
ffffffd600201234:	01813083          	ld	ra,24(sp)
ffffffd600201238:	02010113          	addi	sp,sp,32
ffffffd60020123c:	00008067          	ret

ffffffd600201240 <sbi_get_impl_version>:
ffffffd600201240:	fe010113          	addi	sp,sp,-32
ffffffd600201244:	00113c23          	sd	ra,24(sp)
ffffffd600201248:	00000893          	li	a7,0
ffffffd60020124c:	00000813          	li	a6,0
ffffffd600201250:	00000793          	li	a5,0
ffffffd600201254:	00000713          	li	a4,0
ffffffd600201258:	00000693          	li	a3,0
ffffffd60020125c:	00000613          	li	a2,0
ffffffd600201260:	00200593          	li	a1,2
ffffffd600201264:	01000513          	li	a0,16
ffffffd600201268:	f19ff0ef          	jal	ffffffd600201180 <sbi_ecall>
ffffffd60020126c:	00a13023          	sd	a0,0(sp)
ffffffd600201270:	00b13423          	sd	a1,8(sp)
ffffffd600201274:	01813083          	ld	ra,24(sp)
ffffffd600201278:	02010113          	addi	sp,sp,32
ffffffd60020127c:	00008067          	ret

ffffffd600201280 <sbi_probe_extension>:
ffffffd600201280:	fe010113          	addi	sp,sp,-32
ffffffd600201284:	00113c23          	sd	ra,24(sp)
ffffffd600201288:	00050613          	mv	a2,a0
ffffffd60020128c:	00000893          	li	a7,0
ffffffd600201290:	00000813          	li	a6,0
ffffffd600201294:	00000793          	li	a5,0
ffffffd600201298:	00000713          	li	a4,0
ffffffd60020129c:	00000693          	li	a3,0
ffffffd6002012a0:	00300593          	li	a1,3
ffffffd6002012a4:	01000513          	li	a0,16
ffffffd6002012a8:	ed9ff0ef          	jal	ffffffd600201180 <sbi_ecall>
ffffffd6002012ac:	00a13023          	sd	a0,0(sp)
ffffffd6002012b0:	00b13423          	sd	a1,8(sp)
ffffffd6002012b4:	01813083          	ld	ra,24(sp)
ffffffd6002012b8:	02010113          	addi	sp,sp,32
ffffffd6002012bc:	00008067          	ret

ffffffd6002012c0 <sbi_get_mvendorid>:
ffffffd6002012c0:	fe010113          	addi	sp,sp,-32
ffffffd6002012c4:	00113c23          	sd	ra,24(sp)
ffffffd6002012c8:	00000893          	li	a7,0
ffffffd6002012cc:	00000813          	li	a6,0
ffffffd6002012d0:	00000793          	li	a5,0
ffffffd6002012d4:	00000713          	li	a4,0
ffffffd6002012d8:	00000693          	li	a3,0
ffffffd6002012dc:	00000613          	li	a2,0
ffffffd6002012e0:	00400593          	li	a1,4
ffffffd6002012e4:	01000513          	li	a0,16
ffffffd6002012e8:	e99ff0ef          	jal	ffffffd600201180 <sbi_ecall>
ffffffd6002012ec:	00a13023          	sd	a0,0(sp)
ffffffd6002012f0:	00b13423          	sd	a1,8(sp)
ffffffd6002012f4:	01813083          	ld	ra,24(sp)
ffffffd6002012f8:	02010113          	addi	sp,sp,32
ffffffd6002012fc:	00008067          	ret

ffffffd600201300 <sbi_get_marchid>:
ffffffd600201300:	fe010113          	addi	sp,sp,-32
ffffffd600201304:	00113c23          	sd	ra,24(sp)
ffffffd600201308:	00000893          	li	a7,0
ffffffd60020130c:	00000813          	li	a6,0
ffffffd600201310:	00000793          	li	a5,0
ffffffd600201314:	00000713          	li	a4,0
ffffffd600201318:	00000693          	li	a3,0
ffffffd60020131c:	00000613          	li	a2,0
ffffffd600201320:	00500593          	li	a1,5
ffffffd600201324:	01000513          	li	a0,16
ffffffd600201328:	e59ff0ef          	jal	ffffffd600201180 <sbi_ecall>
ffffffd60020132c:	00a13023          	sd	a0,0(sp)
ffffffd600201330:	00b13423          	sd	a1,8(sp)
ffffffd600201334:	01813083          	ld	ra,24(sp)
ffffffd600201338:	02010113          	addi	sp,sp,32
ffffffd60020133c:	00008067          	ret

ffffffd600201340 <sbi_get_mimpid>:
ffffffd600201340:	fe010113          	addi	sp,sp,-32
ffffffd600201344:	00113c23          	sd	ra,24(sp)
ffffffd600201348:	00000893          	li	a7,0
ffffffd60020134c:	00000813          	li	a6,0
ffffffd600201350:	00000793          	li	a5,0
ffffffd600201354:	00000713          	li	a4,0
ffffffd600201358:	00000693          	li	a3,0
ffffffd60020135c:	00000613          	li	a2,0
ffffffd600201360:	00600593          	li	a1,6
ffffffd600201364:	01000513          	li	a0,16
ffffffd600201368:	e19ff0ef          	jal	ffffffd600201180 <sbi_ecall>
ffffffd60020136c:	00a13023          	sd	a0,0(sp)
ffffffd600201370:	00b13423          	sd	a1,8(sp)
ffffffd600201374:	01813083          	ld	ra,24(sp)
ffffffd600201378:	02010113          	addi	sp,sp,32
ffffffd60020137c:	00008067          	ret

ffffffd600201380 <sbi_set_timer>:
ffffffd600201380:	fe010113          	addi	sp,sp,-32
ffffffd600201384:	00113c23          	sd	ra,24(sp)
ffffffd600201388:	00050613          	mv	a2,a0
ffffffd60020138c:	00000893          	li	a7,0
ffffffd600201390:	00000813          	li	a6,0
ffffffd600201394:	00000793          	li	a5,0
ffffffd600201398:	00000713          	li	a4,0
ffffffd60020139c:	00000693          	li	a3,0
ffffffd6002013a0:	00000593          	li	a1,0
ffffffd6002013a4:	54495537          	lui	a0,0x54495
ffffffd6002013a8:	d4550513          	addi	a0,a0,-699 # 54494d45 <PHY_SIZE+0x4c494d45>
ffffffd6002013ac:	dd5ff0ef          	jal	ffffffd600201180 <sbi_ecall>
ffffffd6002013b0:	00a13023          	sd	a0,0(sp)
ffffffd6002013b4:	00b13423          	sd	a1,8(sp)
ffffffd6002013b8:	01813083          	ld	ra,24(sp)
ffffffd6002013bc:	02010113          	addi	sp,sp,32
ffffffd6002013c0:	00008067          	ret

ffffffd6002013c4 <sbi_debug_console_write>:
ffffffd6002013c4:	fe010113          	addi	sp,sp,-32
ffffffd6002013c8:	00113c23          	sd	ra,24(sp)
ffffffd6002013cc:	00058693          	mv	a3,a1
ffffffd6002013d0:	00060713          	mv	a4,a2
ffffffd6002013d4:	00000893          	li	a7,0
ffffffd6002013d8:	00000813          	li	a6,0
ffffffd6002013dc:	00000793          	li	a5,0
ffffffd6002013e0:	00050613          	mv	a2,a0
ffffffd6002013e4:	00000593          	li	a1,0
ffffffd6002013e8:	44424537          	lui	a0,0x44424
ffffffd6002013ec:	34e50513          	addi	a0,a0,846 # 4442434e <PHY_SIZE+0x3c42434e>
ffffffd6002013f0:	d91ff0ef          	jal	ffffffd600201180 <sbi_ecall>
ffffffd6002013f4:	00a13023          	sd	a0,0(sp)
ffffffd6002013f8:	00b13423          	sd	a1,8(sp)
ffffffd6002013fc:	01813083          	ld	ra,24(sp)
ffffffd600201400:	02010113          	addi	sp,sp,32
ffffffd600201404:	00008067          	ret

ffffffd600201408 <sbi_debug_console_read>:
ffffffd600201408:	fe010113          	addi	sp,sp,-32
ffffffd60020140c:	00113c23          	sd	ra,24(sp)
ffffffd600201410:	00058693          	mv	a3,a1
ffffffd600201414:	00060713          	mv	a4,a2
ffffffd600201418:	00000893          	li	a7,0
ffffffd60020141c:	00000813          	li	a6,0
ffffffd600201420:	00000793          	li	a5,0
ffffffd600201424:	00050613          	mv	a2,a0
ffffffd600201428:	00100593          	li	a1,1
ffffffd60020142c:	44424537          	lui	a0,0x44424
ffffffd600201430:	34e50513          	addi	a0,a0,846 # 4442434e <PHY_SIZE+0x3c42434e>
ffffffd600201434:	d4dff0ef          	jal	ffffffd600201180 <sbi_ecall>
ffffffd600201438:	00a13023          	sd	a0,0(sp)
ffffffd60020143c:	00b13423          	sd	a1,8(sp)
ffffffd600201440:	01813083          	ld	ra,24(sp)
ffffffd600201444:	02010113          	addi	sp,sp,32
ffffffd600201448:	00008067          	ret

ffffffd60020144c <sbi_debug_console_write_byte>:
ffffffd60020144c:	fe010113          	addi	sp,sp,-32
ffffffd600201450:	00113c23          	sd	ra,24(sp)
ffffffd600201454:	00050613          	mv	a2,a0
ffffffd600201458:	00000893          	li	a7,0
ffffffd60020145c:	00000813          	li	a6,0
ffffffd600201460:	00000793          	li	a5,0
ffffffd600201464:	00000713          	li	a4,0
ffffffd600201468:	00000693          	li	a3,0
ffffffd60020146c:	00200593          	li	a1,2
ffffffd600201470:	44424537          	lui	a0,0x44424
ffffffd600201474:	34e50513          	addi	a0,a0,846 # 4442434e <PHY_SIZE+0x3c42434e>
ffffffd600201478:	d09ff0ef          	jal	ffffffd600201180 <sbi_ecall>
ffffffd60020147c:	00a13023          	sd	a0,0(sp)
ffffffd600201480:	00b13423          	sd	a1,8(sp)
ffffffd600201484:	01813083          	ld	ra,24(sp)
ffffffd600201488:	02010113          	addi	sp,sp,32
ffffffd60020148c:	00008067          	ret

ffffffd600201490 <sbi_system_reset>:
ffffffd600201490:	ff010113          	addi	sp,sp,-16
ffffffd600201494:	00113423          	sd	ra,8(sp)
ffffffd600201498:	00000893          	li	a7,0
ffffffd60020149c:	00000813          	li	a6,0
ffffffd6002014a0:	00000793          	li	a5,0
ffffffd6002014a4:	00000713          	li	a4,0
ffffffd6002014a8:	02059693          	slli	a3,a1,0x20
ffffffd6002014ac:	0206d693          	srli	a3,a3,0x20
ffffffd6002014b0:	02051613          	slli	a2,a0,0x20
ffffffd6002014b4:	02065613          	srli	a2,a2,0x20
ffffffd6002014b8:	00000593          	li	a1,0
ffffffd6002014bc:	53525537          	lui	a0,0x53525
ffffffd6002014c0:	35450513          	addi	a0,a0,852 # 53525354 <PHY_SIZE+0x4b525354>
ffffffd6002014c4:	cbdff0ef          	jal	ffffffd600201180 <sbi_ecall>

ffffffd6002014c8 <sbi_hart_start>:
ffffffd6002014c8:	fe010113          	addi	sp,sp,-32
ffffffd6002014cc:	00113c23          	sd	ra,24(sp)
ffffffd6002014d0:	00058693          	mv	a3,a1
ffffffd6002014d4:	00060713          	mv	a4,a2
ffffffd6002014d8:	00000893          	li	a7,0
ffffffd6002014dc:	00000813          	li	a6,0
ffffffd6002014e0:	00000793          	li	a5,0
ffffffd6002014e4:	00050613          	mv	a2,a0
ffffffd6002014e8:	00000593          	li	a1,0
ffffffd6002014ec:	00485537          	lui	a0,0x485
ffffffd6002014f0:	34d50513          	addi	a0,a0,845 # 48534d <OPENSBI_SIZE+0x28534d>
ffffffd6002014f4:	c8dff0ef          	jal	ffffffd600201180 <sbi_ecall>
ffffffd6002014f8:	00a13023          	sd	a0,0(sp)
ffffffd6002014fc:	00b13423          	sd	a1,8(sp)
ffffffd600201500:	01813083          	ld	ra,24(sp)
ffffffd600201504:	02010113          	addi	sp,sp,32
ffffffd600201508:	00008067          	ret

ffffffd60020150c <sbi_hart_stop>:
ffffffd60020150c:	fe010113          	addi	sp,sp,-32
ffffffd600201510:	00113c23          	sd	ra,24(sp)
ffffffd600201514:	00000893          	li	a7,0
ffffffd600201518:	00000813          	li	a6,0
ffffffd60020151c:	00000793          	li	a5,0
ffffffd600201520:	00000713          	li	a4,0
ffffffd600201524:	00000693          	li	a3,0
ffffffd600201528:	00000613          	li	a2,0
ffffffd60020152c:	00100593          	li	a1,1
ffffffd600201530:	00485537          	lui	a0,0x485
ffffffd600201534:	34d50513          	addi	a0,a0,845 # 48534d <OPENSBI_SIZE+0x28534d>
ffffffd600201538:	c49ff0ef          	jal	ffffffd600201180 <sbi_ecall>
ffffffd60020153c:	00a13023          	sd	a0,0(sp)
ffffffd600201540:	00b13423          	sd	a1,8(sp)
ffffffd600201544:	01813083          	ld	ra,24(sp)
ffffffd600201548:	02010113          	addi	sp,sp,32
ffffffd60020154c:	00008067          	ret

ffffffd600201550 <sbi_hart_get_status>:
ffffffd600201550:	fe010113          	addi	sp,sp,-32
ffffffd600201554:	00113c23          	sd	ra,24(sp)
ffffffd600201558:	00050613          	mv	a2,a0
ffffffd60020155c:	00000893          	li	a7,0
ffffffd600201560:	00000813          	li	a6,0
ffffffd600201564:	00000793          	li	a5,0
ffffffd600201568:	00000713          	li	a4,0
ffffffd60020156c:	00000693          	li	a3,0
ffffffd600201570:	00200593          	li	a1,2
ffffffd600201574:	00485537          	lui	a0,0x485
ffffffd600201578:	34d50513          	addi	a0,a0,845 # 48534d <OPENSBI_SIZE+0x28534d>
ffffffd60020157c:	c05ff0ef          	jal	ffffffd600201180 <sbi_ecall>
ffffffd600201580:	00a13023          	sd	a0,0(sp)
ffffffd600201584:	00b13423          	sd	a1,8(sp)
ffffffd600201588:	01813083          	ld	ra,24(sp)
ffffffd60020158c:	02010113          	addi	sp,sp,32
ffffffd600201590:	00008067          	ret

ffffffd600201594 <sbi_hart_suspend>:
ffffffd600201594:	fe010113          	addi	sp,sp,-32
ffffffd600201598:	00113c23          	sd	ra,24(sp)
ffffffd60020159c:	00058693          	mv	a3,a1
ffffffd6002015a0:	00060713          	mv	a4,a2
ffffffd6002015a4:	00000893          	li	a7,0
ffffffd6002015a8:	00000813          	li	a6,0
ffffffd6002015ac:	00000793          	li	a5,0
ffffffd6002015b0:	02051613          	slli	a2,a0,0x20
ffffffd6002015b4:	02065613          	srli	a2,a2,0x20
ffffffd6002015b8:	00300593          	li	a1,3
ffffffd6002015bc:	00485537          	lui	a0,0x485
ffffffd6002015c0:	34d50513          	addi	a0,a0,845 # 48534d <OPENSBI_SIZE+0x28534d>
ffffffd6002015c4:	bbdff0ef          	jal	ffffffd600201180 <sbi_ecall>
ffffffd6002015c8:	00a13023          	sd	a0,0(sp)
ffffffd6002015cc:	00b13423          	sd	a1,8(sp)
ffffffd6002015d0:	01813083          	ld	ra,24(sp)
ffffffd6002015d4:	02010113          	addi	sp,sp,32
ffffffd6002015d8:	00008067          	ret

ffffffd6002015dc <schedule>:
ffffffd6002015dc:	fd010113          	addi	sp,sp,-48
ffffffd6002015e0:	02113423          	sd	ra,40(sp)
ffffffd6002015e4:	02813023          	sd	s0,32(sp)
ffffffd6002015e8:	00913c23          	sd	s1,24(sp)
ffffffd6002015ec:	01213823          	sd	s2,16(sp)
ffffffd6002015f0:	01313423          	sd	s3,8(sp)
ffffffd6002015f4:	3b5000ef          	jal	ffffffd6002021a8 <clock>
ffffffd6002015f8:	00008997          	auipc	s3,0x8
ffffffd6002015fc:	a189b983          	ld	s3,-1512(s3) # ffffffd600209010 <sched_timestamp.1>
ffffffd600201600:	00098463          	beqz	s3,ffffffd600201608 <schedule+0x2c>
ffffffd600201604:	413509b3          	sub	s3,a0,s3
ffffffd600201608:	00008797          	auipc	a5,0x8
ffffffd60020160c:	a0a7b423          	sd	a0,-1528(a5) # ffffffd600209010 <sched_timestamp.1>
ffffffd600201610:	10017973          	csrrci	s2,sstatus,2
ffffffd600201614:	00005517          	auipc	a0,0x5
ffffffd600201618:	a1c53503          	ld	a0,-1508(a0) # ffffffd600206030 <task_list>
ffffffd60020161c:	00053403          	ld	s0,0(a0)
ffffffd600201620:	00000493          	li	s1,0
ffffffd600201624:	0280006f          	j	ffffffd60020164c <schedule+0x70>
ffffffd600201628:	02450e63          	beq	a0,tp,ffffffd600201664 <schedule+0x88>
ffffffd60020162c:	00853703          	ld	a4,8(a0)
ffffffd600201630:	00053783          	ld	a5,0(a0)
ffffffd600201634:	00f73023          	sd	a5,0(a4) # 1000 <PGSIZE>
ffffffd600201638:	00853703          	ld	a4,8(a0)
ffffffd60020163c:	00e7b423          	sd	a4,8(a5)
ffffffd600201640:	a3dff0ef          	jal	ffffffd60020107c <release_task>
ffffffd600201644:	00040513          	mv	a0,s0
ffffffd600201648:	00043403          	ld	s0,0(s0)
ffffffd60020164c:	00005797          	auipc	a5,0x5
ffffffd600201650:	9e478793          	addi	a5,a5,-1564 # ffffffd600206030 <task_list>
ffffffd600201654:	02f50063          	beq	a0,a5,ffffffd600201674 <schedule+0x98>
ffffffd600201658:	09053783          	ld	a5,144(a0)
ffffffd60020165c:	00400713          	li	a4,4
ffffffd600201660:	fce784e3          	beq	a5,a4,ffffffd600201628 <schedule+0x4c>
ffffffd600201664:	fe0490e3          	bnez	s1,ffffffd600201644 <schedule+0x68>
ffffffd600201668:	fc079ee3          	bnez	a5,ffffffd600201644 <schedule+0x68>
ffffffd60020166c:	00050493          	mv	s1,a0
ffffffd600201670:	fd5ff06f          	j	ffffffd600201644 <schedule+0x68>
ffffffd600201674:	09023783          	ld	a5,144(tp) # 90 <PGSIZE-0xf70>
ffffffd600201678:	00400713          	li	a4,4
ffffffd60020167c:	04e78263          	beq	a5,a4,ffffffd6002016c0 <schedule+0xe4>
ffffffd600201680:	00079e63          	bnez	a5,ffffffd60020169c <schedule+0xc0>
ffffffd600201684:	09823783          	ld	a5,152(tp) # 98 <PGSIZE-0xf68>
ffffffd600201688:	08f9e063          	bltu	s3,a5,ffffffd600201708 <schedule+0x12c>
ffffffd60020168c:	0a023703          	ld	a4,160(tp) # a0 <PGSIZE-0xf60>
ffffffd600201690:	00e787b3          	add	a5,a5,a4
ffffffd600201694:	0af23023          	sd	a5,160(tp) # a0 <PGSIZE-0xf60>
ffffffd600201698:	08023c23          	sd	zero,152(tp) # 98 <PGSIZE-0xf68>
ffffffd60020169c:	00023683          	ld	a3,0(tp) # 0 <PGSIZE-0x1000>
ffffffd6002016a0:	00068793          	mv	a5,a3
ffffffd6002016a4:	00005717          	auipc	a4,0x5
ffffffd6002016a8:	98c70713          	addi	a4,a4,-1652 # ffffffd600206030 <task_list>
ffffffd6002016ac:	08e78063          	beq	a5,a4,ffffffd60020172c <schedule+0x150>
ffffffd6002016b0:	0907b703          	ld	a4,144(a5)
ffffffd6002016b4:	06070a63          	beqz	a4,ffffffd600201728 <schedule+0x14c>
ffffffd6002016b8:	0007b783          	ld	a5,0(a5)
ffffffd6002016bc:	fe9ff06f          	j	ffffffd6002016a4 <schedule+0xc8>
ffffffd6002016c0:	00020513          	mv	a0,tp
ffffffd6002016c4:	9b9ff0ef          	jal	ffffffd60020107c <release_task>
ffffffd6002016c8:	02048a63          	beqz	s1,ffffffd6002016fc <schedule+0x120>
ffffffd6002016cc:	0104b783          	ld	a5,16(s1)
ffffffd6002016d0:	00003717          	auipc	a4,0x3
ffffffd6002016d4:	d1070713          	addi	a4,a4,-752 # ffffffd6002043e0 <_srodata+0x3e0>
ffffffd6002016d8:	00003697          	auipc	a3,0x3
ffffffd6002016dc:	0a868693          	addi	a3,a3,168 # ffffffd600204780 <__func__.0>
ffffffd6002016e0:	02700613          	li	a2,39
ffffffd6002016e4:	00003597          	auipc	a1,0x3
ffffffd6002016e8:	d1c58593          	addi	a1,a1,-740 # ffffffd600204400 <_srodata+0x400>
ffffffd6002016ec:	00300513          	li	a0,3
ffffffd6002016f0:	82cff0ef          	jal	ffffffd60020071c <log_print>
ffffffd6002016f4:	00048513          	mv	a0,s1
ffffffd6002016f8:	ffcff0ef          	jal	ffffffd600200ef4 <switch_to>
ffffffd6002016fc:	00297913          	andi	s2,s2,2
ffffffd600201700:	10092073          	csrs	sstatus,s2
ffffffd600201704:	0ac0006f          	j	ffffffd6002017b0 <schedule+0x1d4>
ffffffd600201708:	413787b3          	sub	a5,a5,s3
ffffffd60020170c:	08f23c23          	sd	a5,152(tp) # 98 <PGSIZE-0xf68>
ffffffd600201710:	0a023783          	ld	a5,160(tp) # a0 <PGSIZE-0xf60>
ffffffd600201714:	013787b3          	add	a5,a5,s3
ffffffd600201718:	0af23023          	sd	a5,160(tp) # a0 <PGSIZE-0xf60>
ffffffd60020171c:	00297913          	andi	s2,s2,2
ffffffd600201720:	10092073          	csrs	sstatus,s2
ffffffd600201724:	08c0006f          	j	ffffffd6002017b0 <schedule+0x1d4>
ffffffd600201728:	00078493          	mv	s1,a5
ffffffd60020172c:	0a048063          	beqz	s1,ffffffd6002017cc <schedule+0x1f0>
ffffffd600201730:	06448c63          	beq	s1,tp,ffffffd6002017a8 <schedule+0x1cc>
ffffffd600201734:	09023783          	ld	a5,144(tp) # 90 <PGSIZE-0xf70>
ffffffd600201738:	02079a63          	bnez	a5,ffffffd60020176c <schedule+0x190>
ffffffd60020173c:	00823703          	ld	a4,8(tp) # 8 <PGSIZE-0xff8>
ffffffd600201740:	00d73023          	sd	a3,0(a4)
ffffffd600201744:	00823783          	ld	a5,8(tp) # 8 <PGSIZE-0xff8>
ffffffd600201748:	00f6b423          	sd	a5,8(a3)
ffffffd60020174c:	00005797          	auipc	a5,0x5
ffffffd600201750:	8e478793          	addi	a5,a5,-1820 # ffffffd600206030 <task_list>
ffffffd600201754:	0087b683          	ld	a3,8(a5)
ffffffd600201758:	0046b023          	sd	tp,0(a3)
ffffffd60020175c:	0087b683          	ld	a3,8(a5)
ffffffd600201760:	00d23423          	sd	a3,8(tp) # 8 <PGSIZE-0xff8>
ffffffd600201764:	00f23023          	sd	a5,0(tp) # 0 <PGSIZE-0x1000>
ffffffd600201768:	0047b423          	sd	tp,8(a5)
ffffffd60020176c:	0007a7b7          	lui	a5,0x7a
ffffffd600201770:	12078793          	addi	a5,a5,288 # 7a120 <PGSIZE+0x79120>
ffffffd600201774:	08f4bc23          	sd	a5,152(s1)
ffffffd600201778:	0104b783          	ld	a5,16(s1)
ffffffd60020177c:	00003717          	auipc	a4,0x3
ffffffd600201780:	c6470713          	addi	a4,a4,-924 # ffffffd6002043e0 <_srodata+0x3e0>
ffffffd600201784:	00003697          	auipc	a3,0x3
ffffffd600201788:	ffc68693          	addi	a3,a3,-4 # ffffffd600204780 <__func__.0>
ffffffd60020178c:	05800613          	li	a2,88
ffffffd600201790:	00003597          	auipc	a1,0x3
ffffffd600201794:	c7058593          	addi	a1,a1,-912 # ffffffd600204400 <_srodata+0x400>
ffffffd600201798:	00300513          	li	a0,3
ffffffd60020179c:	f81fe0ef          	jal	ffffffd60020071c <log_print>
ffffffd6002017a0:	00048513          	mv	a0,s1
ffffffd6002017a4:	f50ff0ef          	jal	ffffffd600200ef4 <switch_to>
ffffffd6002017a8:	00297913          	andi	s2,s2,2
ffffffd6002017ac:	10092073          	csrs	sstatus,s2
ffffffd6002017b0:	02813083          	ld	ra,40(sp)
ffffffd6002017b4:	02013403          	ld	s0,32(sp)
ffffffd6002017b8:	01813483          	ld	s1,24(sp)
ffffffd6002017bc:	01013903          	ld	s2,16(sp)
ffffffd6002017c0:	00813983          	ld	s3,8(sp)
ffffffd6002017c4:	03010113          	addi	sp,sp,48
ffffffd6002017c8:	00008067          	ret
ffffffd6002017cc:	00005797          	auipc	a5,0x5
ffffffd6002017d0:	8647b783          	ld	a5,-1948(a5) # ffffffd600206030 <task_list>
ffffffd6002017d4:	00005717          	auipc	a4,0x5
ffffffd6002017d8:	85c70713          	addi	a4,a4,-1956 # ffffffd600206030 <task_list>
ffffffd6002017dc:	00e78c63          	beq	a5,a4,ffffffd6002017f4 <schedule+0x218>
ffffffd6002017e0:	0907b703          	ld	a4,144(a5)
ffffffd6002017e4:	00070663          	beqz	a4,ffffffd6002017f0 <schedule+0x214>
ffffffd6002017e8:	0007b783          	ld	a5,0(a5)
ffffffd6002017ec:	fe9ff06f          	j	ffffffd6002017d4 <schedule+0x1f8>
ffffffd6002017f0:	00078493          	mv	s1,a5
ffffffd6002017f4:	f2049ee3          	bnez	s1,ffffffd600201730 <schedule+0x154>
ffffffd6002017f8:	fb1ff06f          	j	ffffffd6002017a8 <schedule+0x1cc>

ffffffd6002017fc <record_list>:
ffffffd6002017fc:	00008797          	auipc	a5,0x8
ffffffd600201800:	8607a623          	sw	zero,-1940(a5) # ffffffd600209068 <snapshot+0x28>
ffffffd600201804:	00053783          	ld	a5,0(a0)
ffffffd600201808:	00000713          	li	a4,0
ffffffd60020180c:	0080006f          	j	ffffffd600201814 <record_list+0x18>
ffffffd600201810:	0007b783          	ld	a5,0(a5)
ffffffd600201814:	02a78663          	beq	a5,a0,ffffffd600201840 <record_list+0x44>
ffffffd600201818:	00900693          	li	a3,9
ffffffd60020181c:	fee6cae3          	blt	a3,a4,ffffffd600201810 <record_list+0x14>
ffffffd600201820:	ff87a603          	lw	a2,-8(a5)
ffffffd600201824:	00271593          	slli	a1,a4,0x2
ffffffd600201828:	00008697          	auipc	a3,0x8
ffffffd60020182c:	81868693          	addi	a3,a3,-2024 # ffffffd600209040 <snapshot>
ffffffd600201830:	00b686b3          	add	a3,a3,a1
ffffffd600201834:	00c6a023          	sw	a2,0(a3)
ffffffd600201838:	0017071b          	addiw	a4,a4,1
ffffffd60020183c:	fd5ff06f          	j	ffffffd600201810 <record_list+0x14>
ffffffd600201840:	00008797          	auipc	a5,0x8
ffffffd600201844:	82e7a423          	sw	a4,-2008(a5) # ffffffd600209068 <snapshot+0x28>
ffffffd600201848:	00008067          	ret

ffffffd60020184c <test_list>:
ffffffd60020184c:	ef010113          	addi	sp,sp,-272
ffffffd600201850:	10113423          	sd	ra,264(sp)
ffffffd600201854:	00003517          	auipc	a0,0x3
ffffffd600201858:	bb450513          	addi	a0,a0,-1100 # ffffffd600204408 <_srodata+0x408>
ffffffd60020185c:	dacff0ef          	jal	ffffffd600200e08 <printk>
ffffffd600201860:	00213023          	sd	sp,0(sp)
ffffffd600201864:	00213423          	sd	sp,8(sp)
ffffffd600201868:	00a00593          	li	a1,10
ffffffd60020186c:	00000793          	li	a5,0
ffffffd600201870:	04c0006f          	j	ffffffd6002018bc <test_list+0x70>
ffffffd600201874:	00179713          	slli	a4,a5,0x1
ffffffd600201878:	00f70633          	add	a2,a4,a5
ffffffd60020187c:	00361613          	slli	a2,a2,0x3
ffffffd600201880:	10060693          	addi	a3,a2,256 # 80100 <PGSIZE+0x7f100>
ffffffd600201884:	00268633          	add	a2,a3,sp
ffffffd600201888:	f0b62823          	sw	a1,-240(a2)
ffffffd60020188c:	00f70533          	add	a0,a4,a5
ffffffd600201890:	00351513          	slli	a0,a0,0x3
ffffffd600201894:	01010693          	addi	a3,sp,16
ffffffd600201898:	00a686b3          	add	a3,a3,a0
ffffffd60020189c:	00868693          	addi	a3,a3,8
ffffffd6002018a0:	00013503          	ld	a0,0(sp)
ffffffd6002018a4:	f0a63c23          	sd	a0,-232(a2)
ffffffd6002018a8:	00d53423          	sd	a3,8(a0)
ffffffd6002018ac:	00d13023          	sd	a3,0(sp)
ffffffd6002018b0:	f2263023          	sd	sp,-224(a2)
ffffffd6002018b4:	00a5859b          	addiw	a1,a1,10
ffffffd6002018b8:	0017879b          	addiw	a5,a5,1
ffffffd6002018bc:	01e00713          	li	a4,30
ffffffd6002018c0:	fab75ae3          	bge	a4,a1,ffffffd600201874 <test_list+0x28>
ffffffd6002018c4:	02800593          	li	a1,40
ffffffd6002018c8:	0500006f          	j	ffffffd600201918 <test_list+0xcc>
ffffffd6002018cc:	00179713          	slli	a4,a5,0x1
ffffffd6002018d0:	00f70633          	add	a2,a4,a5
ffffffd6002018d4:	00361613          	slli	a2,a2,0x3
ffffffd6002018d8:	10060693          	addi	a3,a2,256
ffffffd6002018dc:	00268633          	add	a2,a3,sp
ffffffd6002018e0:	f0b62823          	sw	a1,-240(a2)
ffffffd6002018e4:	00f70533          	add	a0,a4,a5
ffffffd6002018e8:	00351513          	slli	a0,a0,0x3
ffffffd6002018ec:	01010693          	addi	a3,sp,16
ffffffd6002018f0:	00a686b3          	add	a3,a3,a0
ffffffd6002018f4:	00868693          	addi	a3,a3,8
ffffffd6002018f8:	00813503          	ld	a0,8(sp)
ffffffd6002018fc:	00d53023          	sd	a3,0(a0)
ffffffd600201900:	00813503          	ld	a0,8(sp)
ffffffd600201904:	f2a63023          	sd	a0,-224(a2)
ffffffd600201908:	f0263c23          	sd	sp,-232(a2)
ffffffd60020190c:	00d13423          	sd	a3,8(sp)
ffffffd600201910:	00a5859b          	addiw	a1,a1,10
ffffffd600201914:	0017879b          	addiw	a5,a5,1
ffffffd600201918:	03c00713          	li	a4,60
ffffffd60020191c:	fab758e3          	bge	a4,a1,ffffffd6002018cc <test_list+0x80>
ffffffd600201920:	00010513          	mv	a0,sp
ffffffd600201924:	ed9ff0ef          	jal	ffffffd6002017fc <record_list>
ffffffd600201928:	00013783          	ld	a5,0(sp)
ffffffd60020192c:	0007b703          	ld	a4,0(a5)
ffffffd600201930:	00c0006f          	j	ffffffd60020193c <test_list+0xf0>
ffffffd600201934:	00070793          	mv	a5,a4
ffffffd600201938:	00073703          	ld	a4,0(a4)
ffffffd60020193c:	02278263          	beq	a5,sp,ffffffd600201960 <test_list+0x114>
ffffffd600201940:	ff87a603          	lw	a2,-8(a5)
ffffffd600201944:	01400693          	li	a3,20
ffffffd600201948:	fed616e3          	bne	a2,a3,ffffffd600201934 <test_list+0xe8>
ffffffd60020194c:	0087b683          	ld	a3,8(a5)
ffffffd600201950:	0007b703          	ld	a4,0(a5)
ffffffd600201954:	00e6b023          	sd	a4,0(a3)
ffffffd600201958:	0087b783          	ld	a5,8(a5)
ffffffd60020195c:	00f73423          	sd	a5,8(a4)
ffffffd600201960:	00010513          	mv	a0,sp
ffffffd600201964:	e99ff0ef          	jal	ffffffd6002017fc <record_list>
ffffffd600201968:	00013783          	ld	a5,0(sp)
ffffffd60020196c:	0007b703          	ld	a4,0(a5)
ffffffd600201970:	02278263          	beq	a5,sp,ffffffd600201994 <test_list+0x148>
ffffffd600201974:	0087b603          	ld	a2,8(a5)
ffffffd600201978:	0007b683          	ld	a3,0(a5)
ffffffd60020197c:	00d63023          	sd	a3,0(a2)
ffffffd600201980:	0087b783          	ld	a5,8(a5)
ffffffd600201984:	00f6b423          	sd	a5,8(a3)
ffffffd600201988:	00070793          	mv	a5,a4
ffffffd60020198c:	00073703          	ld	a4,0(a4)
ffffffd600201990:	fe1ff06f          	j	ffffffd600201970 <test_list+0x124>
ffffffd600201994:	00010513          	mv	a0,sp
ffffffd600201998:	e65ff0ef          	jal	ffffffd6002017fc <record_list>
ffffffd60020199c:	00000513          	li	a0,0
ffffffd6002019a0:	10813083          	ld	ra,264(sp)
ffffffd6002019a4:	11010113          	addi	sp,sp,272
ffffffd6002019a8:	00008067          	ret

ffffffd6002019ac <process>:
ffffffd6002019ac:	fd010113          	addi	sp,sp,-48
ffffffd6002019b0:	02113423          	sd	ra,40(sp)
ffffffd6002019b4:	02813023          	sd	s0,32(sp)
ffffffd6002019b8:	00913c23          	sd	s1,24(sp)
ffffffd6002019bc:	01213823          	sd	s2,16(sp)
ffffffd6002019c0:	01313423          	sd	s3,8(sp)
ffffffd6002019c4:	01413023          	sd	s4,0(sp)
ffffffd6002019c8:	00050913          	mv	s2,a0
ffffffd6002019cc:	7dc000ef          	jal	ffffffd6002021a8 <clock>
ffffffd6002019d0:	00007797          	auipc	a5,0x7
ffffffd6002019d4:	6487b783          	ld	a5,1608(a5) # ffffffd600209018 <initial_clock>
ffffffd6002019d8:	40f50633          	sub	a2,a0,a5
ffffffd6002019dc:	000d8737          	lui	a4,0xd8
ffffffd6002019e0:	b6370713          	addi	a4,a4,-1181 # d7b63 <PGSIZE+0xd6b63>
ffffffd6002019e4:	00c71713          	slli	a4,a4,0xc
ffffffd6002019e8:	4db70713          	addi	a4,a4,1243
ffffffd6002019ec:	431be7b7          	lui	a5,0x431be
ffffffd6002019f0:	e8278793          	addi	a5,a5,-382 # 431bde82 <PHY_SIZE+0x3b1bde82>
ffffffd6002019f4:	02079793          	slli	a5,a5,0x20
ffffffd6002019f8:	00e787b3          	add	a5,a5,a4
ffffffd6002019fc:	02f63633          	mulhu	a2,a2,a5
ffffffd600201a00:	00893683          	ld	a3,8(s2)
ffffffd600201a04:	01265613          	srli	a2,a2,0x12
ffffffd600201a08:	01092583          	lw	a1,16(s2)
ffffffd600201a0c:	00003517          	auipc	a0,0x3
ffffffd600201a10:	a2450513          	addi	a0,a0,-1500 # ffffffd600204430 <_srodata+0x430>
ffffffd600201a14:	bf4ff0ef          	jal	ffffffd600200e08 <printk>
ffffffd600201a18:	00100793          	li	a5,1
ffffffd600201a1c:	00f90a23          	sb	a5,20(s2)
ffffffd600201a20:	00000993          	li	s3,0
ffffffd600201a24:	0b40006f          	j	ffffffd600201ad8 <process+0x12c>
ffffffd600201a28:	01092583          	lw	a1,16(s2)
ffffffd600201a2c:	00003517          	auipc	a0,0x3
ffffffd600201a30:	a2c50513          	addi	a0,a0,-1492 # ffffffd600204458 <_srodata+0x458>
ffffffd600201a34:	bd4ff0ef          	jal	ffffffd600200e08 <printk>
ffffffd600201a38:	00040993          	mv	s3,s0
ffffffd600201a3c:	0c40006f          	j	ffffffd600201b00 <process+0x154>
ffffffd600201a40:	00140413          	addi	s0,s0,1
ffffffd600201a44:	00400793          	li	a5,4
ffffffd600201a48:	0887e463          	bltu	a5,s0,ffffffd600201ad0 <process+0x124>
ffffffd600201a4c:	00141793          	slli	a5,s0,0x1
ffffffd600201a50:	008787b3          	add	a5,a5,s0
ffffffd600201a54:	00379793          	slli	a5,a5,0x3
ffffffd600201a58:	00004717          	auipc	a4,0x4
ffffffd600201a5c:	5e870713          	addi	a4,a4,1512 # ffffffd600206040 <processes>
ffffffd600201a60:	00f707b3          	add	a5,a4,a5
ffffffd600201a64:	0147c783          	lbu	a5,20(a5)
ffffffd600201a68:	fc079ce3          	bnez	a5,ffffffd600201a40 <process+0x94>
ffffffd600201a6c:	00141793          	slli	a5,s0,0x1
ffffffd600201a70:	008787b3          	add	a5,a5,s0
ffffffd600201a74:	00379793          	slli	a5,a5,0x3
ffffffd600201a78:	00f707b3          	add	a5,a4,a5
ffffffd600201a7c:	0007ba03          	ld	s4,0(a5)
ffffffd600201a80:	000f47b7          	lui	a5,0xf4
ffffffd600201a84:	24078793          	addi	a5,a5,576 # f4240 <PGSIZE+0xf3240>
ffffffd600201a88:	02fa0a33          	mul	s4,s4,a5
ffffffd600201a8c:	71c000ef          	jal	ffffffd6002021a8 <clock>
ffffffd600201a90:	00007797          	auipc	a5,0x7
ffffffd600201a94:	5887b783          	ld	a5,1416(a5) # ffffffd600209018 <initial_clock>
ffffffd600201a98:	40f50533          	sub	a0,a0,a5
ffffffd600201a9c:	fb4562e3          	bltu	a0,s4,ffffffd600201a40 <process+0x94>
ffffffd600201aa0:	00141793          	slli	a5,s0,0x1
ffffffd600201aa4:	008787b3          	add	a5,a5,s0
ffffffd600201aa8:	00379793          	slli	a5,a5,0x3
ffffffd600201aac:	00004597          	auipc	a1,0x4
ffffffd600201ab0:	59458593          	addi	a1,a1,1428 # ffffffd600206040 <processes>
ffffffd600201ab4:	00f585b3          	add	a1,a1,a5
ffffffd600201ab8:	00100793          	li	a5,1
ffffffd600201abc:	00f58a23          	sb	a5,20(a1)
ffffffd600201ac0:	00000517          	auipc	a0,0x0
ffffffd600201ac4:	eec50513          	addi	a0,a0,-276 # ffffffd6002019ac <process>
ffffffd600201ac8:	ad1fe0ef          	jal	ffffffd600200598 <kthread_create>
ffffffd600201acc:	f75ff06f          	j	ffffffd600201a40 <process+0x94>
ffffffd600201ad0:	0024f493          	andi	s1,s1,2
ffffffd600201ad4:	1004a073          	csrs	sstatus,s1
ffffffd600201ad8:	0a023403          	ld	s0,160(tp) # a0 <PGSIZE-0xf60>
ffffffd600201adc:	00893783          	ld	a5,8(s2)
ffffffd600201ae0:	000f4737          	lui	a4,0xf4
ffffffd600201ae4:	24070713          	addi	a4,a4,576 # f4240 <PGSIZE+0xf3240>
ffffffd600201ae8:	02e787b3          	mul	a5,a5,a4
ffffffd600201aec:	02f47063          	bgeu	s0,a5,ffffffd600201b0c <process+0x160>
ffffffd600201af0:	000187b7          	lui	a5,0x18
ffffffd600201af4:	6a078793          	addi	a5,a5,1696 # 186a0 <PGSIZE+0x176a0>
ffffffd600201af8:	00f987b3          	add	a5,s3,a5
ffffffd600201afc:	f2f476e3          	bgeu	s0,a5,ffffffd600201a28 <process+0x7c>
ffffffd600201b00:	100174f3          	csrrci	s1,sstatus,2
ffffffd600201b04:	00000413          	li	s0,0
ffffffd600201b08:	f3dff06f          	j	ffffffd600201a44 <process+0x98>
ffffffd600201b0c:	69c000ef          	jal	ffffffd6002021a8 <clock>
ffffffd600201b10:	00007797          	auipc	a5,0x7
ffffffd600201b14:	5087b783          	ld	a5,1288(a5) # ffffffd600209018 <initial_clock>
ffffffd600201b18:	40f50633          	sub	a2,a0,a5
ffffffd600201b1c:	000d8737          	lui	a4,0xd8
ffffffd600201b20:	b6370713          	addi	a4,a4,-1181 # d7b63 <PGSIZE+0xd6b63>
ffffffd600201b24:	00c71713          	slli	a4,a4,0xc
ffffffd600201b28:	4db70713          	addi	a4,a4,1243
ffffffd600201b2c:	431be7b7          	lui	a5,0x431be
ffffffd600201b30:	e8278793          	addi	a5,a5,-382 # 431bde82 <PHY_SIZE+0x3b1bde82>
ffffffd600201b34:	02079793          	slli	a5,a5,0x20
ffffffd600201b38:	00e787b3          	add	a5,a5,a4
ffffffd600201b3c:	02f63633          	mulhu	a2,a2,a5
ffffffd600201b40:	01265613          	srli	a2,a2,0x12
ffffffd600201b44:	01092583          	lw	a1,16(s2)
ffffffd600201b48:	00003517          	auipc	a0,0x3
ffffffd600201b4c:	91850513          	addi	a0,a0,-1768 # ffffffd600204460 <_srodata+0x460>
ffffffd600201b50:	ab8ff0ef          	jal	ffffffd600200e08 <printk>
ffffffd600201b54:	01092783          	lw	a5,16(s2)
ffffffd600201b58:	fff7879b          	addiw	a5,a5,-1
ffffffd600201b5c:	0a800713          	li	a4,168
ffffffd600201b60:	02e787b3          	mul	a5,a5,a4
ffffffd600201b64:	00070613          	mv	a2,a4
ffffffd600201b68:	00020593          	mv	a1,tp
ffffffd600201b6c:	00007517          	auipc	a0,0x7
ffffffd600201b70:	50450513          	addi	a0,a0,1284 # ffffffd600209070 <snapshot>
ffffffd600201b74:	00f50533          	add	a0,a0,a5
ffffffd600201b78:	710000ef          	jal	ffffffd600202288 <memcpy>
ffffffd600201b7c:	00000513          	li	a0,0
ffffffd600201b80:	02813083          	ld	ra,40(sp)
ffffffd600201b84:	02013403          	ld	s0,32(sp)
ffffffd600201b88:	01813483          	ld	s1,24(sp)
ffffffd600201b8c:	01013903          	ld	s2,16(sp)
ffffffd600201b90:	00813983          	ld	s3,8(sp)
ffffffd600201b94:	00013a03          	ld	s4,0(sp)
ffffffd600201b98:	03010113          	addi	sp,sp,48
ffffffd600201b9c:	00008067          	ret

ffffffd600201ba0 <test_sched>:
ffffffd600201ba0:	ff010113          	addi	sp,sp,-16
ffffffd600201ba4:	00113423          	sd	ra,8(sp)
ffffffd600201ba8:	00003517          	auipc	a0,0x3
ffffffd600201bac:	8d850513          	addi	a0,a0,-1832 # ffffffd600204480 <_srodata+0x480>
ffffffd600201bb0:	a58ff0ef          	jal	ffffffd600200e08 <printk>
ffffffd600201bb4:	5f4000ef          	jal	ffffffd6002021a8 <clock>
ffffffd600201bb8:	00007797          	auipc	a5,0x7
ffffffd600201bbc:	46a7b023          	sd	a0,1120(a5) # ffffffd600209018 <initial_clock>
ffffffd600201bc0:	00004597          	auipc	a1,0x4
ffffffd600201bc4:	48058593          	addi	a1,a1,1152 # ffffffd600206040 <processes>
ffffffd600201bc8:	00000517          	auipc	a0,0x0
ffffffd600201bcc:	de450513          	addi	a0,a0,-540 # ffffffd6002019ac <process>
ffffffd600201bd0:	9c9fe0ef          	jal	ffffffd600200598 <kthread_create>
ffffffd600201bd4:	00000513          	li	a0,0
ffffffd600201bd8:	00813083          	ld	ra,8(sp)
ffffffd600201bdc:	01010113          	addi	sp,sp,16
ffffffd600201be0:	00008067          	ret

ffffffd600201be4 <scause_str>:
ffffffd600201be4:	00800793          	li	a5,8
ffffffd600201be8:	0cf50e63          	beq	a0,a5,ffffffd600201cc4 <scause_str+0xe0>
ffffffd600201bec:	06a7e663          	bltu	a5,a0,ffffffd600201c58 <scause_str+0x74>
ffffffd600201bf0:	00400793          	li	a5,4
ffffffd600201bf4:	0cf50e63          	beq	a0,a5,ffffffd600201cd0 <scause_str+0xec>
ffffffd600201bf8:	02a7ee63          	bltu	a5,a0,ffffffd600201c34 <scause_str+0x50>
ffffffd600201bfc:	00200793          	li	a5,2
ffffffd600201c00:	0cf50e63          	beq	a0,a5,ffffffd600201cdc <scause_str+0xf8>
ffffffd600201c04:	00a7ee63          	bltu	a5,a0,ffffffd600201c20 <scause_str+0x3c>
ffffffd600201c08:	0e050063          	beqz	a0,ffffffd600201ce8 <scause_str+0x104>
ffffffd600201c0c:	00100793          	li	a5,1
ffffffd600201c10:	0ef51263          	bne	a0,a5,ffffffd600201cf4 <scause_str+0x110>
ffffffd600201c14:	00003517          	auipc	a0,0x3
ffffffd600201c18:	91c50513          	addi	a0,a0,-1764 # ffffffd600204530 <_srodata+0x530>
ffffffd600201c1c:	00008067          	ret
ffffffd600201c20:	00300793          	li	a5,3
ffffffd600201c24:	0cf51e63          	bne	a0,a5,ffffffd600201d00 <scause_str+0x11c>
ffffffd600201c28:	00003517          	auipc	a0,0x3
ffffffd600201c2c:	94050513          	addi	a0,a0,-1728 # ffffffd600204568 <_srodata+0x568>
ffffffd600201c30:	00008067          	ret
ffffffd600201c34:	00600793          	li	a5,6
ffffffd600201c38:	0cf50a63          	beq	a0,a5,ffffffd600201d0c <scause_str+0x128>
ffffffd600201c3c:	00700793          	li	a5,7
ffffffd600201c40:	0cf50c63          	beq	a0,a5,ffffffd600201d18 <scause_str+0x134>
ffffffd600201c44:	00500793          	li	a5,5
ffffffd600201c48:	0cf51e63          	bne	a0,a5,ffffffd600201d24 <scause_str+0x140>
ffffffd600201c4c:	00003517          	auipc	a0,0x3
ffffffd600201c50:	94450513          	addi	a0,a0,-1724 # ffffffd600204590 <_srodata+0x590>
ffffffd600201c54:	00008067          	ret
ffffffd600201c58:	00f00793          	li	a5,15
ffffffd600201c5c:	0cf50a63          	beq	a0,a5,ffffffd600201d30 <scause_str+0x14c>
ffffffd600201c60:	02a7e463          	bltu	a5,a0,ffffffd600201c88 <scause_str+0xa4>
ffffffd600201c64:	00c00793          	li	a5,12
ffffffd600201c68:	0cf50a63          	beq	a0,a5,ffffffd600201d3c <scause_str+0x158>
ffffffd600201c6c:	00d00793          	li	a5,13
ffffffd600201c70:	0cf50c63          	beq	a0,a5,ffffffd600201d48 <scause_str+0x164>
ffffffd600201c74:	00900793          	li	a5,9
ffffffd600201c78:	0cf51e63          	bne	a0,a5,ffffffd600201d54 <scause_str+0x170>
ffffffd600201c7c:	00003517          	auipc	a0,0x3
ffffffd600201c80:	98450513          	addi	a0,a0,-1660 # ffffffd600204600 <_srodata+0x600>
ffffffd600201c84:	00008067          	ret
ffffffd600201c88:	fff00793          	li	a5,-1
ffffffd600201c8c:	03f79793          	slli	a5,a5,0x3f
ffffffd600201c90:	00578793          	addi	a5,a5,5
ffffffd600201c94:	0cf50663          	beq	a0,a5,ffffffd600201d60 <scause_str+0x17c>
ffffffd600201c98:	fff00793          	li	a5,-1
ffffffd600201c9c:	03f79793          	slli	a5,a5,0x3f
ffffffd600201ca0:	00978793          	addi	a5,a5,9
ffffffd600201ca4:	0cf50463          	beq	a0,a5,ffffffd600201d6c <scause_str+0x188>
ffffffd600201ca8:	fff00793          	li	a5,-1
ffffffd600201cac:	03f79793          	slli	a5,a5,0x3f
ffffffd600201cb0:	00178793          	addi	a5,a5,1
ffffffd600201cb4:	0cf51263          	bne	a0,a5,ffffffd600201d78 <scause_str+0x194>
ffffffd600201cb8:	00002517          	auipc	a0,0x2
ffffffd600201cbc:	7f850513          	addi	a0,a0,2040 # ffffffd6002044b0 <_srodata+0x4b0>
ffffffd600201cc0:	00008067          	ret
ffffffd600201cc4:	00003517          	auipc	a0,0x3
ffffffd600201cc8:	91c50513          	addi	a0,a0,-1764 # ffffffd6002045e0 <_srodata+0x5e0>
ffffffd600201ccc:	00008067          	ret
ffffffd600201cd0:	00003517          	auipc	a0,0x3
ffffffd600201cd4:	8a850513          	addi	a0,a0,-1880 # ffffffd600204578 <_srodata+0x578>
ffffffd600201cd8:	00008067          	ret
ffffffd600201cdc:	00003517          	auipc	a0,0x3
ffffffd600201ce0:	87450513          	addi	a0,a0,-1932 # ffffffd600204550 <_srodata+0x550>
ffffffd600201ce4:	00008067          	ret
ffffffd600201ce8:	00003517          	auipc	a0,0x3
ffffffd600201cec:	82850513          	addi	a0,a0,-2008 # ffffffd600204510 <_srodata+0x510>
ffffffd600201cf0:	00008067          	ret
ffffffd600201cf4:	00003517          	auipc	a0,0x3
ffffffd600201cf8:	96c50513          	addi	a0,a0,-1684 # ffffffd600204660 <_srodata+0x660>
ffffffd600201cfc:	00008067          	ret
ffffffd600201d00:	00003517          	auipc	a0,0x3
ffffffd600201d04:	96050513          	addi	a0,a0,-1696 # ffffffd600204660 <_srodata+0x660>
ffffffd600201d08:	00008067          	ret
ffffffd600201d0c:	00003517          	auipc	a0,0x3
ffffffd600201d10:	89c50513          	addi	a0,a0,-1892 # ffffffd6002045a8 <_srodata+0x5a8>
ffffffd600201d14:	00008067          	ret
ffffffd600201d18:	00003517          	auipc	a0,0x3
ffffffd600201d1c:	8b050513          	addi	a0,a0,-1872 # ffffffd6002045c8 <_srodata+0x5c8>
ffffffd600201d20:	00008067          	ret
ffffffd600201d24:	00003517          	auipc	a0,0x3
ffffffd600201d28:	93c50513          	addi	a0,a0,-1732 # ffffffd600204660 <_srodata+0x660>
ffffffd600201d2c:	00008067          	ret
ffffffd600201d30:	00003517          	auipc	a0,0x3
ffffffd600201d34:	91850513          	addi	a0,a0,-1768 # ffffffd600204648 <_srodata+0x648>
ffffffd600201d38:	00008067          	ret
ffffffd600201d3c:	00003517          	auipc	a0,0x3
ffffffd600201d40:	8e450513          	addi	a0,a0,-1820 # ffffffd600204620 <_srodata+0x620>
ffffffd600201d44:	00008067          	ret
ffffffd600201d48:	00003517          	auipc	a0,0x3
ffffffd600201d4c:	8f050513          	addi	a0,a0,-1808 # ffffffd600204638 <_srodata+0x638>
ffffffd600201d50:	00008067          	ret
ffffffd600201d54:	00003517          	auipc	a0,0x3
ffffffd600201d58:	90c50513          	addi	a0,a0,-1780 # ffffffd600204660 <_srodata+0x660>
ffffffd600201d5c:	00008067          	ret
ffffffd600201d60:	00002517          	auipc	a0,0x2
ffffffd600201d64:	77050513          	addi	a0,a0,1904 # ffffffd6002044d0 <_srodata+0x4d0>
ffffffd600201d68:	00008067          	ret
ffffffd600201d6c:	00002517          	auipc	a0,0x2
ffffffd600201d70:	78450513          	addi	a0,a0,1924 # ffffffd6002044f0 <_srodata+0x4f0>
ffffffd600201d74:	00008067          	ret
ffffffd600201d78:	00003517          	auipc	a0,0x3
ffffffd600201d7c:	8e850513          	addi	a0,a0,-1816 # ffffffd600204660 <_srodata+0x660>
ffffffd600201d80:	00008067          	ret

ffffffd600201d84 <do_stip>:
ffffffd600201d84:	ff010113          	addi	sp,sp,-16
ffffffd600201d88:	00113423          	sd	ra,8(sp)
ffffffd600201d8c:	c0102573          	rdtime	a0
ffffffd600201d90:	000187b7          	lui	a5,0x18
ffffffd600201d94:	6a078793          	addi	a5,a5,1696 # 186a0 <PGSIZE+0x176a0>
ffffffd600201d98:	00f50533          	add	a0,a0,a5
ffffffd600201d9c:	de4ff0ef          	jal	ffffffd600201380 <sbi_set_timer>
ffffffd600201da0:	00813083          	ld	ra,8(sp)
ffffffd600201da4:	01010113          	addi	sp,sp,16
ffffffd600201da8:	00008067          	ret

ffffffd600201dac <do_ssip>:
ffffffd600201dac:	00200793          	li	a5,2
ffffffd600201db0:	1447b073          	csrc	sip,a5
ffffffd600201db4:	00008067          	ret

ffffffd600201db8 <trap_handler>:
ffffffd600201db8:	fd010113          	addi	sp,sp,-48
ffffffd600201dbc:	02113423          	sd	ra,40(sp)
ffffffd600201dc0:	fff00793          	li	a5,-1
ffffffd600201dc4:	03f79793          	slli	a5,a5,0x3f
ffffffd600201dc8:	00178793          	addi	a5,a5,1
ffffffd600201dcc:	06f58663          	beq	a1,a5,ffffffd600201e38 <trap_handler+0x80>
ffffffd600201dd0:	02813023          	sd	s0,32(sp)
ffffffd600201dd4:	00913c23          	sd	s1,24(sp)
ffffffd600201dd8:	01213823          	sd	s2,16(sp)
ffffffd600201ddc:	00050493          	mv	s1,a0
ffffffd600201de0:	00058413          	mv	s0,a1
ffffffd600201de4:	00060913          	mv	s2,a2
ffffffd600201de8:	fff00793          	li	a5,-1
ffffffd600201dec:	03f79793          	slli	a5,a5,0x3f
ffffffd600201df0:	00578793          	addi	a5,a5,5
ffffffd600201df4:	06f58263          	beq	a1,a5,ffffffd600201e58 <trap_handler+0xa0>
ffffffd600201df8:	00058513          	mv	a0,a1
ffffffd600201dfc:	de9ff0ef          	jal	ffffffd600201be4 <scause_str>
ffffffd600201e00:	00050793          	mv	a5,a0
ffffffd600201e04:	01213023          	sd	s2,0(sp)
ffffffd600201e08:	00048893          	mv	a7,s1
ffffffd600201e0c:	00040813          	mv	a6,s0
ffffffd600201e10:	00003717          	auipc	a4,0x3
ffffffd600201e14:	87870713          	addi	a4,a4,-1928 # ffffffd600204688 <_srodata+0x688>
ffffffd600201e18:	00003697          	auipc	a3,0x3
ffffffd600201e1c:	97868693          	addi	a3,a3,-1672 # ffffffd600204790 <__func__.0>
ffffffd600201e20:	07600613          	li	a2,118
ffffffd600201e24:	00003597          	auipc	a1,0x3
ffffffd600201e28:	8ac58593          	addi	a1,a1,-1876 # ffffffd6002046d0 <_srodata+0x6d0>
ffffffd600201e2c:	00000513          	li	a0,0
ffffffd600201e30:	8edfe0ef          	jal	ffffffd60020071c <log_print>
ffffffd600201e34:	0000006f          	j	ffffffd600201e34 <trap_handler+0x7c>
ffffffd600201e38:	00003517          	auipc	a0,0x3
ffffffd600201e3c:	83050513          	addi	a0,a0,-2000 # ffffffd600204668 <_srodata+0x668>
ffffffd600201e40:	fc9fe0ef          	jal	ffffffd600200e08 <printk>
ffffffd600201e44:	f69ff0ef          	jal	ffffffd600201dac <do_ssip>
ffffffd600201e48:	f94ff0ef          	jal	ffffffd6002015dc <schedule>
ffffffd600201e4c:	02813083          	ld	ra,40(sp)
ffffffd600201e50:	03010113          	addi	sp,sp,48
ffffffd600201e54:	00008067          	ret
ffffffd600201e58:	f2dff0ef          	jal	ffffffd600201d84 <do_stip>
ffffffd600201e5c:	02013403          	ld	s0,32(sp)
ffffffd600201e60:	01813483          	ld	s1,24(sp)
ffffffd600201e64:	01013903          	ld	s2,16(sp)
ffffffd600201e68:	fe1ff06f          	j	ffffffd600201e48 <trap_handler+0x90>

ffffffd600201e6c <setup_vm>:
ffffffd600201e6c:	ff010113          	addi	sp,sp,-16
ffffffd600201e70:	00113423          	sd	ra,8(sp)
ffffffd600201e74:	00001637          	lui	a2,0x1
ffffffd600201e78:	00000593          	li	a1,0
ffffffd600201e7c:	00009517          	auipc	a0,0x9
ffffffd600201e80:	18450513          	addi	a0,a0,388 # ffffffd60020b000 <early_pg_dir>
ffffffd600201e84:	0f9000ef          	jal	ffffffd60020277c <memset>
ffffffd600201e88:	00009517          	auipc	a0,0x9
ffffffd600201e8c:	17850513          	addi	a0,a0,376 # ffffffd60020b000 <early_pg_dir>
ffffffd600201e90:	200007b7          	lui	a5,0x20000
ffffffd600201e94:	0cf78793          	addi	a5,a5,207 # 200000cf <PHY_SIZE+0x180000cf>
ffffffd600201e98:	00f53823          	sd	a5,16(a0)
ffffffd600201e9c:	0000a717          	auipc	a4,0xa
ffffffd600201ea0:	c2f73223          	sd	a5,-988(a4) # ffffffd60020bac0 <early_pg_dir+0xac0>
ffffffd600201ea4:	00c55513          	srli	a0,a0,0xc
ffffffd600201ea8:	fff00793          	li	a5,-1
ffffffd600201eac:	03f79793          	slli	a5,a5,0x3f
ffffffd600201eb0:	00f56533          	or	a0,a0,a5
ffffffd600201eb4:	00813083          	ld	ra,8(sp)
ffffffd600201eb8:	01010113          	addi	sp,sp,16
ffffffd600201ebc:	00008067          	ret

ffffffd600201ec0 <create_mapping>:
ffffffd600201ec0:	fa010113          	addi	sp,sp,-96
ffffffd600201ec4:	04113c23          	sd	ra,88(sp)
ffffffd600201ec8:	04813823          	sd	s0,80(sp)
ffffffd600201ecc:	04913423          	sd	s1,72(sp)
ffffffd600201ed0:	05213023          	sd	s2,64(sp)
ffffffd600201ed4:	03313c23          	sd	s3,56(sp)
ffffffd600201ed8:	03413823          	sd	s4,48(sp)
ffffffd600201edc:	03513423          	sd	s5,40(sp)
ffffffd600201ee0:	03613023          	sd	s6,32(sp)
ffffffd600201ee4:	01713c23          	sd	s7,24(sp)
ffffffd600201ee8:	01813823          	sd	s8,16(sp)
ffffffd600201eec:	01913423          	sd	s9,8(sp)
ffffffd600201ef0:	01a13023          	sd	s10,0(sp)
ffffffd600201ef4:	00050c93          	mv	s9,a0
ffffffd600201ef8:	00058c13          	mv	s8,a1
ffffffd600201efc:	00060b93          	mv	s7,a2
ffffffd600201f00:	00068b13          	mv	s6,a3
ffffffd600201f04:	00070d13          	mv	s10,a4
ffffffd600201f08:	00000a93          	li	s5,0
ffffffd600201f0c:	0c80006f          	j	ffffffd600201fd4 <create_mapping+0x114>
ffffffd600201f10:	01e9d493          	srli	s1,s3,0x1e
ffffffd600201f14:	1ff4f493          	andi	s1,s1,511
ffffffd600201f18:	0540006f          	j	ffffffd600201f6c <create_mapping+0xac>
ffffffd600201f1c:	e6dfe0ef          	jal	ffffffd600200d88 <alloc_page>
ffffffd600201f20:	00050413          	mv	s0,a0
ffffffd600201f24:	00001637          	lui	a2,0x1
ffffffd600201f28:	00000593          	li	a1,0
ffffffd600201f2c:	051000ef          	jal	ffffffd60020277c <memset>
ffffffd600201f30:	05500793          	li	a5,85
ffffffd600201f34:	01f79793          	slli	a5,a5,0x1f
ffffffd600201f38:	00f407b3          	add	a5,s0,a5
ffffffd600201f3c:	0027d793          	srli	a5,a5,0x2
ffffffd600201f40:	fff00737          	lui	a4,0xfff00
ffffffd600201f44:	00a75713          	srli	a4,a4,0xa
ffffffd600201f48:	00e7f7b3          	and	a5,a5,a4
ffffffd600201f4c:	0017e793          	ori	a5,a5,1
ffffffd600201f50:	00f4b023          	sd	a5,0(s1)
ffffffd600201f54:	fff9091b          	addiw	s2,s2,-1
ffffffd600201f58:	05205063          	blez	s2,ffffffd600201f98 <create_mapping+0xd8>
ffffffd600201f5c:	00200793          	li	a5,2
ffffffd600201f60:	faf908e3          	beq	s2,a5,ffffffd600201f10 <create_mapping+0x50>
ffffffd600201f64:	0159d493          	srli	s1,s3,0x15
ffffffd600201f68:	1ff4f493          	andi	s1,s1,511
ffffffd600201f6c:	00349493          	slli	s1,s1,0x3
ffffffd600201f70:	009404b3          	add	s1,s0,s1
ffffffd600201f74:	0004b403          	ld	s0,0(s1)
ffffffd600201f78:	00147793          	andi	a5,s0,1
ffffffd600201f7c:	fa0780e3          	beqz	a5,ffffffd600201f1c <create_mapping+0x5c>
ffffffd600201f80:	00a45413          	srli	s0,s0,0xa
ffffffd600201f84:	00c41413          	slli	s0,s0,0xc
ffffffd600201f88:	fab00793          	li	a5,-85
ffffffd600201f8c:	01f79793          	slli	a5,a5,0x1f
ffffffd600201f90:	00f40433          	add	s0,s0,a5
ffffffd600201f94:	fc1ff06f          	j	ffffffd600201f54 <create_mapping+0x94>
ffffffd600201f98:	00c9d993          	srli	s3,s3,0xc
ffffffd600201f9c:	1ff9f993          	andi	s3,s3,511
ffffffd600201fa0:	00399993          	slli	s3,s3,0x3
ffffffd600201fa4:	01340433          	add	s0,s0,s3
ffffffd600201fa8:	00043783          	ld	a5,0(s0)
ffffffd600201fac:	0017f793          	andi	a5,a5,1
ffffffd600201fb0:	02079e63          	bnez	a5,ffffffd600201fec <create_mapping+0x12c>
ffffffd600201fb4:	002a5a13          	srli	s4,s4,0x2
ffffffd600201fb8:	fff007b7          	lui	a5,0xfff00
ffffffd600201fbc:	00a7d793          	srli	a5,a5,0xa
ffffffd600201fc0:	00fa7a33          	and	s4,s4,a5
ffffffd600201fc4:	01aa6a33          	or	s4,s4,s10
ffffffd600201fc8:	01443023          	sd	s4,0(s0)
ffffffd600201fcc:	000017b7          	lui	a5,0x1
ffffffd600201fd0:	00fa8ab3          	add	s5,s5,a5
ffffffd600201fd4:	056af063          	bgeu	s5,s6,ffffffd600202014 <create_mapping+0x154>
ffffffd600201fd8:	015c09b3          	add	s3,s8,s5
ffffffd600201fdc:	015b8a33          	add	s4,s7,s5
ffffffd600201fe0:	000c8413          	mv	s0,s9
ffffffd600201fe4:	00200913          	li	s2,2
ffffffd600201fe8:	f71ff06f          	j	ffffffd600201f58 <create_mapping+0x98>
ffffffd600201fec:	00002717          	auipc	a4,0x2
ffffffd600201ff0:	6ec70713          	addi	a4,a4,1772 # ffffffd6002046d8 <_srodata+0x6d8>
ffffffd600201ff4:	00002697          	auipc	a3,0x2
ffffffd600201ff8:	7ac68693          	addi	a3,a3,1964 # ffffffd6002047a0 <__func__.0>
ffffffd600201ffc:	0c000613          	li	a2,192
ffffffd600202000:	00002597          	auipc	a1,0x2
ffffffd600202004:	6f058593          	addi	a1,a1,1776 # ffffffd6002046f0 <_srodata+0x6f0>
ffffffd600202008:	00000513          	li	a0,0
ffffffd60020200c:	f10fe0ef          	jal	ffffffd60020071c <log_print>
ffffffd600202010:	fbdff06f          	j	ffffffd600201fcc <create_mapping+0x10c>
ffffffd600202014:	05813083          	ld	ra,88(sp)
ffffffd600202018:	05013403          	ld	s0,80(sp)
ffffffd60020201c:	04813483          	ld	s1,72(sp)
ffffffd600202020:	04013903          	ld	s2,64(sp)
ffffffd600202024:	03813983          	ld	s3,56(sp)
ffffffd600202028:	03013a03          	ld	s4,48(sp)
ffffffd60020202c:	02813a83          	ld	s5,40(sp)
ffffffd600202030:	02013b03          	ld	s6,32(sp)
ffffffd600202034:	01813b83          	ld	s7,24(sp)
ffffffd600202038:	01013c03          	ld	s8,16(sp)
ffffffd60020203c:	00813c83          	ld	s9,8(sp)
ffffffd600202040:	00013d03          	ld	s10,0(sp)
ffffffd600202044:	06010113          	addi	sp,sp,96
ffffffd600202048:	00008067          	ret

ffffffd60020204c <setup_vm_final>:
ffffffd60020204c:	fd010113          	addi	sp,sp,-48
ffffffd600202050:	02113423          	sd	ra,40(sp)
ffffffd600202054:	02813023          	sd	s0,32(sp)
ffffffd600202058:	00913c23          	sd	s1,24(sp)
ffffffd60020205c:	01213823          	sd	s2,16(sp)
ffffffd600202060:	01313423          	sd	s3,8(sp)
ffffffd600202064:	01413023          	sd	s4,0(sp)
ffffffd600202068:	00001637          	lui	a2,0x1
ffffffd60020206c:	00000593          	li	a1,0
ffffffd600202070:	00008517          	auipc	a0,0x8
ffffffd600202074:	f9050513          	addi	a0,a0,-112 # ffffffd60020a000 <swapper_pg_dir>
ffffffd600202078:	704000ef          	jal	ffffffd60020277c <memset>
ffffffd60020207c:	ffffe697          	auipc	a3,0xffffe
ffffffd600202080:	f8468693          	addi	a3,a3,-124 # ffffffd600200000 <_skernel>
ffffffd600202084:	00002597          	auipc	a1,0x2
ffffffd600202088:	9f058593          	addi	a1,a1,-1552 # ffffffd600203a74 <_etext>
ffffffd60020208c:	00002497          	auipc	s1,0x2
ffffffd600202090:	f7448493          	addi	s1,s1,-140 # ffffffd600204000 <_srodata>
ffffffd600202094:	00003997          	auipc	s3,0x3
ffffffd600202098:	8c298993          	addi	s3,s3,-1854 # ffffffd600204956 <_erodata>
ffffffd60020209c:	00004417          	auipc	s0,0x4
ffffffd6002020a0:	f6440413          	addi	s0,s0,-156 # ffffffd600206000 <used_caches>
ffffffd6002020a4:	0000a917          	auipc	s2,0xa
ffffffd6002020a8:	f5c90913          	addi	s2,s2,-164 # ffffffd60020c000 <_ebss>
ffffffd6002020ac:	05500793          	li	a5,85
ffffffd6002020b0:	01f79793          	slli	a5,a5,0x1f
ffffffd6002020b4:	00f68633          	add	a2,a3,a5
ffffffd6002020b8:	00f407b3          	add	a5,s0,a5
ffffffd6002020bc:	00078a13          	mv	s4,a5
ffffffd6002020c0:	06b6ea63          	bltu	a3,a1,ffffffd600202134 <setup_vm_final+0xe8>
ffffffd6002020c4:	0934e863          	bltu	s1,s3,ffffffd600202154 <setup_vm_final+0x108>
ffffffd6002020c8:	0b246e63          	bltu	s0,s2,ffffffd600202184 <setup_vm_final+0x138>
ffffffd6002020cc:	0c700713          	li	a4,199
ffffffd6002020d0:	07e006b7          	lui	a3,0x7e00
ffffffd6002020d4:	40100613          	li	a2,1025
ffffffd6002020d8:	01561613          	slli	a2,a2,0x15
ffffffd6002020dc:	eb0015b7          	lui	a1,0xeb001
ffffffd6002020e0:	00959593          	slli	a1,a1,0x9
ffffffd6002020e4:	00008517          	auipc	a0,0x8
ffffffd6002020e8:	f1c50513          	addi	a0,a0,-228 # ffffffd60020a000 <swapper_pg_dir>
ffffffd6002020ec:	dd5ff0ef          	jal	ffffffd600201ec0 <create_mapping>
ffffffd6002020f0:	00008797          	auipc	a5,0x8
ffffffd6002020f4:	f1078793          	addi	a5,a5,-240 # ffffffd60020a000 <swapper_pg_dir>
ffffffd6002020f8:	05500713          	li	a4,85
ffffffd6002020fc:	01f71713          	slli	a4,a4,0x1f
ffffffd600202100:	00e787b3          	add	a5,a5,a4
ffffffd600202104:	00c7d793          	srli	a5,a5,0xc
ffffffd600202108:	fff00513          	li	a0,-1
ffffffd60020210c:	03f51513          	slli	a0,a0,0x3f
ffffffd600202110:	00a7e533          	or	a0,a5,a0
ffffffd600202114:	02813083          	ld	ra,40(sp)
ffffffd600202118:	02013403          	ld	s0,32(sp)
ffffffd60020211c:	01813483          	ld	s1,24(sp)
ffffffd600202120:	01013903          	ld	s2,16(sp)
ffffffd600202124:	00813983          	ld	s3,8(sp)
ffffffd600202128:	00013a03          	ld	s4,0(sp)
ffffffd60020212c:	03010113          	addi	sp,sp,48
ffffffd600202130:	00008067          	ret
ffffffd600202134:	0cb00713          	li	a4,203
ffffffd600202138:	40d586b3          	sub	a3,a1,a3
ffffffd60020213c:	ffffe597          	auipc	a1,0xffffe
ffffffd600202140:	ec458593          	addi	a1,a1,-316 # ffffffd600200000 <_skernel>
ffffffd600202144:	00008517          	auipc	a0,0x8
ffffffd600202148:	ebc50513          	addi	a0,a0,-324 # ffffffd60020a000 <swapper_pg_dir>
ffffffd60020214c:	d75ff0ef          	jal	ffffffd600201ec0 <create_mapping>
ffffffd600202150:	f75ff06f          	j	ffffffd6002020c4 <setup_vm_final+0x78>
ffffffd600202154:	0c300713          	li	a4,195
ffffffd600202158:	409986b3          	sub	a3,s3,s1
ffffffd60020215c:	00002797          	auipc	a5,0x2
ffffffd600202160:	ea478793          	addi	a5,a5,-348 # ffffffd600204000 <_srodata>
ffffffd600202164:	05500613          	li	a2,85
ffffffd600202168:	01f61613          	slli	a2,a2,0x1f
ffffffd60020216c:	00c78633          	add	a2,a5,a2
ffffffd600202170:	00078593          	mv	a1,a5
ffffffd600202174:	00008517          	auipc	a0,0x8
ffffffd600202178:	e8c50513          	addi	a0,a0,-372 # ffffffd60020a000 <swapper_pg_dir>
ffffffd60020217c:	d45ff0ef          	jal	ffffffd600201ec0 <create_mapping>
ffffffd600202180:	f49ff06f          	j	ffffffd6002020c8 <setup_vm_final+0x7c>
ffffffd600202184:	0c700713          	li	a4,199
ffffffd600202188:	408906b3          	sub	a3,s2,s0
ffffffd60020218c:	000a0613          	mv	a2,s4
ffffffd600202190:	00004597          	auipc	a1,0x4
ffffffd600202194:	e7058593          	addi	a1,a1,-400 # ffffffd600206000 <used_caches>
ffffffd600202198:	00008517          	auipc	a0,0x8
ffffffd60020219c:	e6850513          	addi	a0,a0,-408 # ffffffd60020a000 <swapper_pg_dir>
ffffffd6002021a0:	d21ff0ef          	jal	ffffffd600201ec0 <create_mapping>
ffffffd6002021a4:	f29ff06f          	j	ffffffd6002020cc <setup_vm_final+0x80>

ffffffd6002021a8 <clock>:
ffffffd6002021a8:	c0102573          	rdtime	a0
ffffffd6002021ac:	ccccd7b7          	lui	a5,0xccccd
ffffffd6002021b0:	ccd78793          	addi	a5,a5,-819 # ffffffffcccccccd <VM_DIRECT_END+0x29c4cccccd>
ffffffd6002021b4:	02079713          	slli	a4,a5,0x20
ffffffd6002021b8:	00f707b3          	add	a5,a4,a5
ffffffd6002021bc:	02f53533          	mulhu	a0,a0,a5
ffffffd6002021c0:	00355513          	srli	a0,a0,0x3
ffffffd6002021c4:	00008067          	ret

ffffffd6002021c8 <memchr>:
ffffffd6002021c8:	0ff5f593          	zext.b	a1,a1
ffffffd6002021cc:	00c0006f          	j	ffffffd6002021d8 <memchr+0x10>
ffffffd6002021d0:	00150513          	addi	a0,a0,1
ffffffd6002021d4:	fff60613          	addi	a2,a2,-1 # fff <PGSIZE-0x1>
ffffffd6002021d8:	00757793          	andi	a5,a0,7
ffffffd6002021dc:	00078863          	beqz	a5,ffffffd6002021ec <memchr+0x24>
ffffffd6002021e0:	00060663          	beqz	a2,ffffffd6002021ec <memchr+0x24>
ffffffd6002021e4:	00054783          	lbu	a5,0(a0)
ffffffd6002021e8:	feb794e3          	bne	a5,a1,ffffffd6002021d0 <memchr+0x8>
ffffffd6002021ec:	08060063          	beqz	a2,ffffffd60020226c <memchr+0xa4>
ffffffd6002021f0:	00054783          	lbu	a5,0(a0)
ffffffd6002021f4:	06b78c63          	beq	a5,a1,ffffffd60020226c <memchr+0xa4>
ffffffd6002021f8:	010107b7          	lui	a5,0x1010
ffffffd6002021fc:	10178793          	addi	a5,a5,257 # 1010101 <OPENSBI_SIZE+0xe10101>
ffffffd600202200:	02079813          	slli	a6,a5,0x20
ffffffd600202204:	00f80833          	add	a6,a6,a5
ffffffd600202208:	03058833          	mul	a6,a1,a6
ffffffd60020220c:	00c0006f          	j	ffffffd600202218 <memchr+0x50>
ffffffd600202210:	00850513          	addi	a0,a0,8
ffffffd600202214:	ff860613          	addi	a2,a2,-8
ffffffd600202218:	00700793          	li	a5,7
ffffffd60020221c:	04c7f863          	bgeu	a5,a2,ffffffd60020226c <memchr+0xa4>
ffffffd600202220:	00053703          	ld	a4,0(a0)
ffffffd600202224:	01074733          	xor	a4,a4,a6
ffffffd600202228:	feff06b7          	lui	a3,0xfeff0
ffffffd60020222c:	eff68693          	addi	a3,a3,-257 # fffffffffefefeff <VM_DIRECT_END+0x29f6fefeff>
ffffffd600202230:	02069793          	slli	a5,a3,0x20
ffffffd600202234:	00d787b3          	add	a5,a5,a3
ffffffd600202238:	00f707b3          	add	a5,a4,a5
ffffffd60020223c:	fff74713          	not	a4,a4
ffffffd600202240:	00e7f7b3          	and	a5,a5,a4
ffffffd600202244:	7f7f86b7          	lui	a3,0x7f7f8
ffffffd600202248:	f7f68693          	addi	a3,a3,-129 # 7f7f7f7f <PHY_SIZE+0x777f7f7f>
ffffffd60020224c:	02069713          	slli	a4,a3,0x20
ffffffd600202250:	00d70733          	add	a4,a4,a3
ffffffd600202254:	fff74713          	not	a4,a4
ffffffd600202258:	00e7f7b3          	and	a5,a5,a4
ffffffd60020225c:	fa078ae3          	beqz	a5,ffffffd600202210 <memchr+0x48>
ffffffd600202260:	00c0006f          	j	ffffffd60020226c <memchr+0xa4>
ffffffd600202264:	00150513          	addi	a0,a0,1
ffffffd600202268:	fff60613          	addi	a2,a2,-1
ffffffd60020226c:	00060663          	beqz	a2,ffffffd600202278 <memchr+0xb0>
ffffffd600202270:	00054783          	lbu	a5,0(a0)
ffffffd600202274:	feb798e3          	bne	a5,a1,ffffffd600202264 <memchr+0x9c>
ffffffd600202278:	00060463          	beqz	a2,ffffffd600202280 <memchr+0xb8>
ffffffd60020227c:	00008067          	ret
ffffffd600202280:	00000513          	li	a0,0
ffffffd600202284:	00008067          	ret

ffffffd600202288 <memcpy>:
ffffffd600202288:	00050793          	mv	a5,a0
ffffffd60020228c:	0180006f          	j	ffffffd6002022a4 <memcpy+0x1c>
ffffffd600202290:	0005c703          	lbu	a4,0(a1)
ffffffd600202294:	00e78023          	sb	a4,0(a5)
ffffffd600202298:	fff60613          	addi	a2,a2,-1
ffffffd60020229c:	00158593          	addi	a1,a1,1
ffffffd6002022a0:	00178793          	addi	a5,a5,1
ffffffd6002022a4:	0035f713          	andi	a4,a1,3
ffffffd6002022a8:	00070463          	beqz	a4,ffffffd6002022b0 <memcpy+0x28>
ffffffd6002022ac:	fe0612e3          	bnez	a2,ffffffd600202290 <memcpy+0x8>
ffffffd6002022b0:	0037f713          	andi	a4,a5,3
ffffffd6002022b4:	0e070063          	beqz	a4,ffffffd600202394 <memcpy+0x10c>
ffffffd6002022b8:	01f00693          	li	a3,31
ffffffd6002022bc:	24c6fa63          	bgeu	a3,a2,ffffffd600202510 <memcpy+0x288>
ffffffd6002022c0:	00200693          	li	a3,2
ffffffd6002022c4:	14d70263          	beq	a4,a3,ffffffd600202408 <memcpy+0x180>
ffffffd6002022c8:	00300693          	li	a3,3
ffffffd6002022cc:	1cd70263          	beq	a4,a3,ffffffd600202490 <memcpy+0x208>
ffffffd6002022d0:	00100693          	li	a3,1
ffffffd6002022d4:	22d71e63          	bne	a4,a3,ffffffd600202510 <memcpy+0x288>
ffffffd6002022d8:	0005a703          	lw	a4,0(a1)
ffffffd6002022dc:	0005c683          	lbu	a3,0(a1)
ffffffd6002022e0:	00d78023          	sb	a3,0(a5)
ffffffd6002022e4:	0015c683          	lbu	a3,1(a1)
ffffffd6002022e8:	00d780a3          	sb	a3,1(a5)
ffffffd6002022ec:	0025c683          	lbu	a3,2(a1)
ffffffd6002022f0:	00d78123          	sb	a3,2(a5)
ffffffd6002022f4:	ffd60613          	addi	a2,a2,-3
ffffffd6002022f8:	00358593          	addi	a1,a1,3
ffffffd6002022fc:	00378793          	addi	a5,a5,3
ffffffd600202300:	01000693          	li	a3,16
ffffffd600202304:	20c6f663          	bgeu	a3,a2,ffffffd600202510 <memcpy+0x288>
ffffffd600202308:	0015a683          	lw	a3,1(a1)
ffffffd60020230c:	0187571b          	srliw	a4,a4,0x18
ffffffd600202310:	0086981b          	slliw	a6,a3,0x8
ffffffd600202314:	01076733          	or	a4,a4,a6
ffffffd600202318:	00e7a023          	sw	a4,0(a5)
ffffffd60020231c:	0055a703          	lw	a4,5(a1)
ffffffd600202320:	0186d69b          	srliw	a3,a3,0x18
ffffffd600202324:	0087181b          	slliw	a6,a4,0x8
ffffffd600202328:	0106e6b3          	or	a3,a3,a6
ffffffd60020232c:	00d7a223          	sw	a3,4(a5)
ffffffd600202330:	0095a683          	lw	a3,9(a1)
ffffffd600202334:	0187571b          	srliw	a4,a4,0x18
ffffffd600202338:	0086981b          	slliw	a6,a3,0x8
ffffffd60020233c:	01076733          	or	a4,a4,a6
ffffffd600202340:	00e7a423          	sw	a4,8(a5)
ffffffd600202344:	00d5a703          	lw	a4,13(a1)
ffffffd600202348:	0186d69b          	srliw	a3,a3,0x18
ffffffd60020234c:	0087181b          	slliw	a6,a4,0x8
ffffffd600202350:	0106e6b3          	or	a3,a3,a6
ffffffd600202354:	00d7a623          	sw	a3,12(a5)
ffffffd600202358:	01058593          	addi	a1,a1,16
ffffffd60020235c:	01078793          	addi	a5,a5,16
ffffffd600202360:	ff060613          	addi	a2,a2,-16
ffffffd600202364:	f9dff06f          	j	ffffffd600202300 <memcpy+0x78>
ffffffd600202368:	0005a703          	lw	a4,0(a1)
ffffffd60020236c:	00e7a023          	sw	a4,0(a5)
ffffffd600202370:	0045a703          	lw	a4,4(a1)
ffffffd600202374:	00e7a223          	sw	a4,4(a5)
ffffffd600202378:	0085a703          	lw	a4,8(a1)
ffffffd60020237c:	00e7a423          	sw	a4,8(a5)
ffffffd600202380:	00c5a703          	lw	a4,12(a1)
ffffffd600202384:	00e7a623          	sw	a4,12(a5)
ffffffd600202388:	01058593          	addi	a1,a1,16
ffffffd60020238c:	01078793          	addi	a5,a5,16
ffffffd600202390:	ff060613          	addi	a2,a2,-16
ffffffd600202394:	00f00713          	li	a4,15
ffffffd600202398:	fcc768e3          	bltu	a4,a2,ffffffd600202368 <memcpy+0xe0>
ffffffd60020239c:	00867713          	andi	a4,a2,8
ffffffd6002023a0:	00070e63          	beqz	a4,ffffffd6002023bc <memcpy+0x134>
ffffffd6002023a4:	0005a703          	lw	a4,0(a1)
ffffffd6002023a8:	00e7a023          	sw	a4,0(a5)
ffffffd6002023ac:	0045a703          	lw	a4,4(a1)
ffffffd6002023b0:	00e7a223          	sw	a4,4(a5)
ffffffd6002023b4:	00878793          	addi	a5,a5,8
ffffffd6002023b8:	00858593          	addi	a1,a1,8
ffffffd6002023bc:	00467713          	andi	a4,a2,4
ffffffd6002023c0:	00070a63          	beqz	a4,ffffffd6002023d4 <memcpy+0x14c>
ffffffd6002023c4:	0005a703          	lw	a4,0(a1)
ffffffd6002023c8:	00e7a023          	sw	a4,0(a5)
ffffffd6002023cc:	00478793          	addi	a5,a5,4
ffffffd6002023d0:	00458593          	addi	a1,a1,4
ffffffd6002023d4:	00267713          	andi	a4,a2,2
ffffffd6002023d8:	00070e63          	beqz	a4,ffffffd6002023f4 <memcpy+0x16c>
ffffffd6002023dc:	0005c703          	lbu	a4,0(a1)
ffffffd6002023e0:	00e78023          	sb	a4,0(a5)
ffffffd6002023e4:	0015c703          	lbu	a4,1(a1)
ffffffd6002023e8:	00e780a3          	sb	a4,1(a5)
ffffffd6002023ec:	00258593          	addi	a1,a1,2
ffffffd6002023f0:	00278793          	addi	a5,a5,2
ffffffd6002023f4:	00167613          	andi	a2,a2,1
ffffffd6002023f8:	24060c63          	beqz	a2,ffffffd600202650 <memcpy+0x3c8>
ffffffd6002023fc:	0005c703          	lbu	a4,0(a1)
ffffffd600202400:	00e78023          	sb	a4,0(a5)
ffffffd600202404:	00008067          	ret
ffffffd600202408:	0005a703          	lw	a4,0(a1)
ffffffd60020240c:	0005c683          	lbu	a3,0(a1)
ffffffd600202410:	00d78023          	sb	a3,0(a5)
ffffffd600202414:	0015c683          	lbu	a3,1(a1)
ffffffd600202418:	00d780a3          	sb	a3,1(a5)
ffffffd60020241c:	ffe60613          	addi	a2,a2,-2
ffffffd600202420:	00258593          	addi	a1,a1,2
ffffffd600202424:	00278793          	addi	a5,a5,2
ffffffd600202428:	01100693          	li	a3,17
ffffffd60020242c:	0ec6f263          	bgeu	a3,a2,ffffffd600202510 <memcpy+0x288>
ffffffd600202430:	0025a683          	lw	a3,2(a1)
ffffffd600202434:	0107571b          	srliw	a4,a4,0x10
ffffffd600202438:	0106981b          	slliw	a6,a3,0x10
ffffffd60020243c:	01076733          	or	a4,a4,a6
ffffffd600202440:	00e7a023          	sw	a4,0(a5)
ffffffd600202444:	0065a703          	lw	a4,6(a1)
ffffffd600202448:	0106d69b          	srliw	a3,a3,0x10
ffffffd60020244c:	0107181b          	slliw	a6,a4,0x10
ffffffd600202450:	0106e6b3          	or	a3,a3,a6
ffffffd600202454:	00d7a223          	sw	a3,4(a5)
ffffffd600202458:	00a5a683          	lw	a3,10(a1)
ffffffd60020245c:	0107571b          	srliw	a4,a4,0x10
ffffffd600202460:	0106981b          	slliw	a6,a3,0x10
ffffffd600202464:	01076733          	or	a4,a4,a6
ffffffd600202468:	00e7a423          	sw	a4,8(a5)
ffffffd60020246c:	00e5a703          	lw	a4,14(a1)
ffffffd600202470:	0106d69b          	srliw	a3,a3,0x10
ffffffd600202474:	0107181b          	slliw	a6,a4,0x10
ffffffd600202478:	0106e6b3          	or	a3,a3,a6
ffffffd60020247c:	00d7a623          	sw	a3,12(a5)
ffffffd600202480:	01058593          	addi	a1,a1,16
ffffffd600202484:	01078793          	addi	a5,a5,16
ffffffd600202488:	ff060613          	addi	a2,a2,-16
ffffffd60020248c:	f9dff06f          	j	ffffffd600202428 <memcpy+0x1a0>
ffffffd600202490:	0005a703          	lw	a4,0(a1)
ffffffd600202494:	0005c683          	lbu	a3,0(a1)
ffffffd600202498:	00d78023          	sb	a3,0(a5)
ffffffd60020249c:	fff60613          	addi	a2,a2,-1
ffffffd6002024a0:	00158593          	addi	a1,a1,1
ffffffd6002024a4:	00178793          	addi	a5,a5,1
ffffffd6002024a8:	01200693          	li	a3,18
ffffffd6002024ac:	06c6f263          	bgeu	a3,a2,ffffffd600202510 <memcpy+0x288>
ffffffd6002024b0:	0035a683          	lw	a3,3(a1)
ffffffd6002024b4:	0087571b          	srliw	a4,a4,0x8
ffffffd6002024b8:	0186981b          	slliw	a6,a3,0x18
ffffffd6002024bc:	01076733          	or	a4,a4,a6
ffffffd6002024c0:	00e7a023          	sw	a4,0(a5)
ffffffd6002024c4:	0075a703          	lw	a4,7(a1)
ffffffd6002024c8:	0086d69b          	srliw	a3,a3,0x8
ffffffd6002024cc:	0187181b          	slliw	a6,a4,0x18
ffffffd6002024d0:	0106e6b3          	or	a3,a3,a6
ffffffd6002024d4:	00d7a223          	sw	a3,4(a5)
ffffffd6002024d8:	00b5a683          	lw	a3,11(a1)
ffffffd6002024dc:	0087571b          	srliw	a4,a4,0x8
ffffffd6002024e0:	0186981b          	slliw	a6,a3,0x18
ffffffd6002024e4:	01076733          	or	a4,a4,a6
ffffffd6002024e8:	00e7a423          	sw	a4,8(a5)
ffffffd6002024ec:	00f5a703          	lw	a4,15(a1)
ffffffd6002024f0:	0086d69b          	srliw	a3,a3,0x8
ffffffd6002024f4:	0187181b          	slliw	a6,a4,0x18
ffffffd6002024f8:	0106e6b3          	or	a3,a3,a6
ffffffd6002024fc:	00d7a623          	sw	a3,12(a5)
ffffffd600202500:	01058593          	addi	a1,a1,16
ffffffd600202504:	01078793          	addi	a5,a5,16
ffffffd600202508:	ff060613          	addi	a2,a2,-16
ffffffd60020250c:	f9dff06f          	j	ffffffd6002024a8 <memcpy+0x220>
ffffffd600202510:	01067713          	andi	a4,a2,16
ffffffd600202514:	08070663          	beqz	a4,ffffffd6002025a0 <memcpy+0x318>
ffffffd600202518:	0005c703          	lbu	a4,0(a1)
ffffffd60020251c:	00e78023          	sb	a4,0(a5)
ffffffd600202520:	0015c703          	lbu	a4,1(a1)
ffffffd600202524:	00e780a3          	sb	a4,1(a5)
ffffffd600202528:	0025c703          	lbu	a4,2(a1)
ffffffd60020252c:	00e78123          	sb	a4,2(a5)
ffffffd600202530:	0035c703          	lbu	a4,3(a1)
ffffffd600202534:	00e781a3          	sb	a4,3(a5)
ffffffd600202538:	0045c703          	lbu	a4,4(a1)
ffffffd60020253c:	00e78223          	sb	a4,4(a5)
ffffffd600202540:	0055c703          	lbu	a4,5(a1)
ffffffd600202544:	00e782a3          	sb	a4,5(a5)
ffffffd600202548:	0065c703          	lbu	a4,6(a1)
ffffffd60020254c:	00e78323          	sb	a4,6(a5)
ffffffd600202550:	0075c703          	lbu	a4,7(a1)
ffffffd600202554:	00e783a3          	sb	a4,7(a5)
ffffffd600202558:	0085c703          	lbu	a4,8(a1)
ffffffd60020255c:	00e78423          	sb	a4,8(a5)
ffffffd600202560:	0095c703          	lbu	a4,9(a1)
ffffffd600202564:	00e784a3          	sb	a4,9(a5)
ffffffd600202568:	00a5c703          	lbu	a4,10(a1)
ffffffd60020256c:	00e78523          	sb	a4,10(a5)
ffffffd600202570:	00b5c703          	lbu	a4,11(a1)
ffffffd600202574:	00e785a3          	sb	a4,11(a5)
ffffffd600202578:	00c5c703          	lbu	a4,12(a1)
ffffffd60020257c:	00e78623          	sb	a4,12(a5)
ffffffd600202580:	00d5c703          	lbu	a4,13(a1)
ffffffd600202584:	00e786a3          	sb	a4,13(a5)
ffffffd600202588:	00e5c703          	lbu	a4,14(a1)
ffffffd60020258c:	00e78723          	sb	a4,14(a5)
ffffffd600202590:	00f5c703          	lbu	a4,15(a1)
ffffffd600202594:	00e787a3          	sb	a4,15(a5)
ffffffd600202598:	01058593          	addi	a1,a1,16
ffffffd60020259c:	01078793          	addi	a5,a5,16
ffffffd6002025a0:	00867713          	andi	a4,a2,8
ffffffd6002025a4:	04070663          	beqz	a4,ffffffd6002025f0 <memcpy+0x368>
ffffffd6002025a8:	0005c703          	lbu	a4,0(a1)
ffffffd6002025ac:	00e78023          	sb	a4,0(a5)
ffffffd6002025b0:	0015c703          	lbu	a4,1(a1)
ffffffd6002025b4:	00e780a3          	sb	a4,1(a5)
ffffffd6002025b8:	0025c703          	lbu	a4,2(a1)
ffffffd6002025bc:	00e78123          	sb	a4,2(a5)
ffffffd6002025c0:	0035c703          	lbu	a4,3(a1)
ffffffd6002025c4:	00e781a3          	sb	a4,3(a5)
ffffffd6002025c8:	0045c703          	lbu	a4,4(a1)
ffffffd6002025cc:	00e78223          	sb	a4,4(a5)
ffffffd6002025d0:	0055c703          	lbu	a4,5(a1)
ffffffd6002025d4:	00e782a3          	sb	a4,5(a5)
ffffffd6002025d8:	0065c703          	lbu	a4,6(a1)
ffffffd6002025dc:	00e78323          	sb	a4,6(a5)
ffffffd6002025e0:	0075c703          	lbu	a4,7(a1)
ffffffd6002025e4:	00e783a3          	sb	a4,7(a5)
ffffffd6002025e8:	00858593          	addi	a1,a1,8
ffffffd6002025ec:	00878793          	addi	a5,a5,8
ffffffd6002025f0:	00467713          	andi	a4,a2,4
ffffffd6002025f4:	02070663          	beqz	a4,ffffffd600202620 <memcpy+0x398>
ffffffd6002025f8:	0005c703          	lbu	a4,0(a1)
ffffffd6002025fc:	00e78023          	sb	a4,0(a5)
ffffffd600202600:	0015c703          	lbu	a4,1(a1)
ffffffd600202604:	00e780a3          	sb	a4,1(a5)
ffffffd600202608:	0025c703          	lbu	a4,2(a1)
ffffffd60020260c:	00e78123          	sb	a4,2(a5)
ffffffd600202610:	0035c703          	lbu	a4,3(a1)
ffffffd600202614:	00e781a3          	sb	a4,3(a5)
ffffffd600202618:	00458593          	addi	a1,a1,4
ffffffd60020261c:	00478793          	addi	a5,a5,4
ffffffd600202620:	00267713          	andi	a4,a2,2
ffffffd600202624:	00070e63          	beqz	a4,ffffffd600202640 <memcpy+0x3b8>
ffffffd600202628:	0005c703          	lbu	a4,0(a1)
ffffffd60020262c:	00e78023          	sb	a4,0(a5)
ffffffd600202630:	0015c703          	lbu	a4,1(a1)
ffffffd600202634:	00e780a3          	sb	a4,1(a5)
ffffffd600202638:	00258593          	addi	a1,a1,2
ffffffd60020263c:	00278793          	addi	a5,a5,2
ffffffd600202640:	00167613          	andi	a2,a2,1
ffffffd600202644:	00060663          	beqz	a2,ffffffd600202650 <memcpy+0x3c8>
ffffffd600202648:	0005c703          	lbu	a4,0(a1)
ffffffd60020264c:	00e78023          	sb	a4,0(a5)
ffffffd600202650:	00008067          	ret

ffffffd600202654 <memmove>:
ffffffd600202654:	12b50263          	beq	a0,a1,ffffffd600202778 <memmove+0x124>
ffffffd600202658:	40a58733          	sub	a4,a1,a0
ffffffd60020265c:	40c70733          	sub	a4,a4,a2
ffffffd600202660:	40c007b3          	neg	a5,a2
ffffffd600202664:	00179793          	slli	a5,a5,0x1
ffffffd600202668:	00e7fe63          	bgeu	a5,a4,ffffffd600202684 <memmove+0x30>
ffffffd60020266c:	08b57c63          	bgeu	a0,a1,ffffffd600202704 <memmove+0xb0>
ffffffd600202670:	00a5c7b3          	xor	a5,a1,a0
ffffffd600202674:	0077f793          	andi	a5,a5,7
ffffffd600202678:	02078263          	beqz	a5,ffffffd60020269c <memmove+0x48>
ffffffd60020267c:	00050793          	mv	a5,a0
ffffffd600202680:	07c0006f          	j	ffffffd6002026fc <memmove+0xa8>
ffffffd600202684:	ff010113          	addi	sp,sp,-16
ffffffd600202688:	00113423          	sd	ra,8(sp)
ffffffd60020268c:	bfdff0ef          	jal	ffffffd600202288 <memcpy>
ffffffd600202690:	00813083          	ld	ra,8(sp)
ffffffd600202694:	01010113          	addi	sp,sp,16
ffffffd600202698:	00008067          	ret
ffffffd60020269c:	00050793          	mv	a5,a0
ffffffd6002026a0:	0077f713          	andi	a4,a5,7
ffffffd6002026a4:	02070c63          	beqz	a4,ffffffd6002026dc <memmove+0x88>
ffffffd6002026a8:	fff60713          	addi	a4,a2,-1
ffffffd6002026ac:	0c060663          	beqz	a2,ffffffd600202778 <memmove+0x124>
ffffffd6002026b0:	0005c683          	lbu	a3,0(a1)
ffffffd6002026b4:	00d78023          	sb	a3,0(a5)
ffffffd6002026b8:	00158593          	addi	a1,a1,1
ffffffd6002026bc:	00178793          	addi	a5,a5,1
ffffffd6002026c0:	00070613          	mv	a2,a4
ffffffd6002026c4:	fddff06f          	j	ffffffd6002026a0 <memmove+0x4c>
ffffffd6002026c8:	0005b703          	ld	a4,0(a1)
ffffffd6002026cc:	00e7b023          	sd	a4,0(a5)
ffffffd6002026d0:	ff860613          	addi	a2,a2,-8
ffffffd6002026d4:	00878793          	addi	a5,a5,8
ffffffd6002026d8:	00858593          	addi	a1,a1,8
ffffffd6002026dc:	00700713          	li	a4,7
ffffffd6002026e0:	fec764e3          	bltu	a4,a2,ffffffd6002026c8 <memmove+0x74>
ffffffd6002026e4:	0180006f          	j	ffffffd6002026fc <memmove+0xa8>
ffffffd6002026e8:	0005c703          	lbu	a4,0(a1)
ffffffd6002026ec:	00e78023          	sb	a4,0(a5)
ffffffd6002026f0:	fff60613          	addi	a2,a2,-1
ffffffd6002026f4:	00158593          	addi	a1,a1,1
ffffffd6002026f8:	00178793          	addi	a5,a5,1
ffffffd6002026fc:	fe0616e3          	bnez	a2,ffffffd6002026e8 <memmove+0x94>
ffffffd600202700:	00008067          	ret
ffffffd600202704:	00a5c6b3          	xor	a3,a1,a0
ffffffd600202708:	0076f693          	andi	a3,a3,7
ffffffd60020270c:	06069263          	bnez	a3,ffffffd600202770 <memmove+0x11c>
ffffffd600202710:	00c507b3          	add	a5,a0,a2
ffffffd600202714:	0077f793          	andi	a5,a5,7
ffffffd600202718:	02078c63          	beqz	a5,ffffffd600202750 <memmove+0xfc>
ffffffd60020271c:	fff60793          	addi	a5,a2,-1
ffffffd600202720:	04060c63          	beqz	a2,ffffffd600202778 <memmove+0x124>
ffffffd600202724:	00f50733          	add	a4,a0,a5
ffffffd600202728:	00f586b3          	add	a3,a1,a5
ffffffd60020272c:	0006c683          	lbu	a3,0(a3)
ffffffd600202730:	00d70023          	sb	a3,0(a4)
ffffffd600202734:	00078613          	mv	a2,a5
ffffffd600202738:	fd9ff06f          	j	ffffffd600202710 <memmove+0xbc>
ffffffd60020273c:	ff860613          	addi	a2,a2,-8
ffffffd600202740:	00c58733          	add	a4,a1,a2
ffffffd600202744:	00c507b3          	add	a5,a0,a2
ffffffd600202748:	00073703          	ld	a4,0(a4)
ffffffd60020274c:	00e7b023          	sd	a4,0(a5)
ffffffd600202750:	00700793          	li	a5,7
ffffffd600202754:	fec7e4e3          	bltu	a5,a2,ffffffd60020273c <memmove+0xe8>
ffffffd600202758:	0180006f          	j	ffffffd600202770 <memmove+0x11c>
ffffffd60020275c:	fff60613          	addi	a2,a2,-1
ffffffd600202760:	00c507b3          	add	a5,a0,a2
ffffffd600202764:	00c58733          	add	a4,a1,a2
ffffffd600202768:	00074703          	lbu	a4,0(a4)
ffffffd60020276c:	00e78023          	sb	a4,0(a5)
ffffffd600202770:	fe0616e3          	bnez	a2,ffffffd60020275c <memmove+0x108>
ffffffd600202774:	00008067          	ret
ffffffd600202778:	00008067          	ret

ffffffd60020277c <memset>:
ffffffd60020277c:	14060663          	beqz	a2,ffffffd6002028c8 <memset+0x14c>
ffffffd600202780:	0ff5f793          	zext.b	a5,a1
ffffffd600202784:	00f50023          	sb	a5,0(a0)
ffffffd600202788:	fff60713          	addi	a4,a2,-1
ffffffd60020278c:	00e50733          	add	a4,a0,a4
ffffffd600202790:	00f70023          	sb	a5,0(a4)
ffffffd600202794:	00200713          	li	a4,2
ffffffd600202798:	12c77863          	bgeu	a4,a2,ffffffd6002028c8 <memset+0x14c>
ffffffd60020279c:	00f500a3          	sb	a5,1(a0)
ffffffd6002027a0:	00f50123          	sb	a5,2(a0)
ffffffd6002027a4:	ffe60713          	addi	a4,a2,-2
ffffffd6002027a8:	00e50733          	add	a4,a0,a4
ffffffd6002027ac:	00f70023          	sb	a5,0(a4)
ffffffd6002027b0:	ffd60713          	addi	a4,a2,-3
ffffffd6002027b4:	00e50733          	add	a4,a0,a4
ffffffd6002027b8:	00f70023          	sb	a5,0(a4)
ffffffd6002027bc:	00600713          	li	a4,6
ffffffd6002027c0:	10c77463          	bgeu	a4,a2,ffffffd6002028c8 <memset+0x14c>
ffffffd6002027c4:	00f501a3          	sb	a5,3(a0)
ffffffd6002027c8:	ffc60713          	addi	a4,a2,-4
ffffffd6002027cc:	00e50733          	add	a4,a0,a4
ffffffd6002027d0:	00f70023          	sb	a5,0(a4)
ffffffd6002027d4:	00800793          	li	a5,8
ffffffd6002027d8:	0ec7f863          	bgeu	a5,a2,ffffffd6002028c8 <memset+0x14c>
ffffffd6002027dc:	40a00733          	neg	a4,a0
ffffffd6002027e0:	00377713          	andi	a4,a4,3
ffffffd6002027e4:	00e507b3          	add	a5,a0,a4
ffffffd6002027e8:	40e60633          	sub	a2,a2,a4
ffffffd6002027ec:	ffc67613          	andi	a2,a2,-4
ffffffd6002027f0:	0ff5f593          	zext.b	a1,a1
ffffffd6002027f4:	0085969b          	slliw	a3,a1,0x8
ffffffd6002027f8:	00b686bb          	addw	a3,a3,a1
ffffffd6002027fc:	0106971b          	slliw	a4,a3,0x10
ffffffd600202800:	00d7073b          	addw	a4,a4,a3
ffffffd600202804:	00e7a023          	sw	a4,0(a5)
ffffffd600202808:	ffc60693          	addi	a3,a2,-4
ffffffd60020280c:	00d786b3          	add	a3,a5,a3
ffffffd600202810:	00e6a023          	sw	a4,0(a3)
ffffffd600202814:	00800693          	li	a3,8
ffffffd600202818:	0ac6f863          	bgeu	a3,a2,ffffffd6002028c8 <memset+0x14c>
ffffffd60020281c:	00e7a223          	sw	a4,4(a5)
ffffffd600202820:	00e7a423          	sw	a4,8(a5)
ffffffd600202824:	ff460693          	addi	a3,a2,-12
ffffffd600202828:	00d786b3          	add	a3,a5,a3
ffffffd60020282c:	00e6a023          	sw	a4,0(a3)
ffffffd600202830:	ff860693          	addi	a3,a2,-8
ffffffd600202834:	00d786b3          	add	a3,a5,a3
ffffffd600202838:	00e6a023          	sw	a4,0(a3)
ffffffd60020283c:	01800693          	li	a3,24
ffffffd600202840:	08c6f463          	bgeu	a3,a2,ffffffd6002028c8 <memset+0x14c>
ffffffd600202844:	00e7a623          	sw	a4,12(a5)
ffffffd600202848:	00e7a823          	sw	a4,16(a5)
ffffffd60020284c:	00e7aa23          	sw	a4,20(a5)
ffffffd600202850:	00e7ac23          	sw	a4,24(a5)
ffffffd600202854:	fe460693          	addi	a3,a2,-28
ffffffd600202858:	00d786b3          	add	a3,a5,a3
ffffffd60020285c:	00e6a023          	sw	a4,0(a3)
ffffffd600202860:	fe860693          	addi	a3,a2,-24
ffffffd600202864:	00d786b3          	add	a3,a5,a3
ffffffd600202868:	00e6a023          	sw	a4,0(a3)
ffffffd60020286c:	fec60693          	addi	a3,a2,-20
ffffffd600202870:	00d786b3          	add	a3,a5,a3
ffffffd600202874:	00e6a023          	sw	a4,0(a3)
ffffffd600202878:	ff060693          	addi	a3,a2,-16
ffffffd60020287c:	00d786b3          	add	a3,a5,a3
ffffffd600202880:	00e6a023          	sw	a4,0(a3)
ffffffd600202884:	0047f693          	andi	a3,a5,4
ffffffd600202888:	01868693          	addi	a3,a3,24
ffffffd60020288c:	00d787b3          	add	a5,a5,a3
ffffffd600202890:	40d60633          	sub	a2,a2,a3
ffffffd600202894:	02071693          	slli	a3,a4,0x20
ffffffd600202898:	0206d693          	srli	a3,a3,0x20
ffffffd60020289c:	02071713          	slli	a4,a4,0x20
ffffffd6002028a0:	00d70733          	add	a4,a4,a3
ffffffd6002028a4:	01c0006f          	j	ffffffd6002028c0 <memset+0x144>
ffffffd6002028a8:	00e7b023          	sd	a4,0(a5)
ffffffd6002028ac:	00e7b423          	sd	a4,8(a5)
ffffffd6002028b0:	00e7b823          	sd	a4,16(a5)
ffffffd6002028b4:	00e7bc23          	sd	a4,24(a5)
ffffffd6002028b8:	fe060613          	addi	a2,a2,-32
ffffffd6002028bc:	02078793          	addi	a5,a5,32
ffffffd6002028c0:	01f00693          	li	a3,31
ffffffd6002028c4:	fec6e2e3          	bltu	a3,a2,ffffffd6002028a8 <memset+0x12c>
ffffffd6002028c8:	00008067          	ret

ffffffd6002028cc <srand>:
ffffffd6002028cc:	fff5051b          	addiw	a0,a0,-1
ffffffd6002028d0:	02051513          	slli	a0,a0,0x20
ffffffd6002028d4:	02055513          	srli	a0,a0,0x20
ffffffd6002028d8:	00006797          	auipc	a5,0x6
ffffffd6002028dc:	74a7b423          	sd	a0,1864(a5) # ffffffd600209020 <seed>
ffffffd6002028e0:	00008067          	ret

ffffffd6002028e4 <rand>:
ffffffd6002028e4:	00006697          	auipc	a3,0x6
ffffffd6002028e8:	73c68693          	addi	a3,a3,1852 # ffffffd600209020 <seed>
ffffffd6002028ec:	0006b503          	ld	a0,0(a3)
ffffffd6002028f0:	4c958737          	lui	a4,0x4c958
ffffffd6002028f4:	f2d70713          	addi	a4,a4,-211 # 4c957f2d <PHY_SIZE+0x44957f2d>
ffffffd6002028f8:	5851f7b7          	lui	a5,0x5851f
ffffffd6002028fc:	42d78793          	addi	a5,a5,1069 # 5851f42d <PHY_SIZE+0x5051f42d>
ffffffd600202900:	02079793          	slli	a5,a5,0x20
ffffffd600202904:	00e787b3          	add	a5,a5,a4
ffffffd600202908:	02f50533          	mul	a0,a0,a5
ffffffd60020290c:	00150513          	addi	a0,a0,1
ffffffd600202910:	00a6b023          	sd	a0,0(a3)
ffffffd600202914:	02155513          	srli	a0,a0,0x21
ffffffd600202918:	00008067          	ret

ffffffd60020291c <fileno>:
ffffffd60020291c:	00052503          	lw	a0,0(a0)
ffffffd600202920:	00008067          	ret

ffffffd600202924 <fprintf>:
ffffffd600202924:	fb010113          	addi	sp,sp,-80
ffffffd600202928:	00113c23          	sd	ra,24(sp)
ffffffd60020292c:	02c13023          	sd	a2,32(sp)
ffffffd600202930:	02d13423          	sd	a3,40(sp)
ffffffd600202934:	02e13823          	sd	a4,48(sp)
ffffffd600202938:	02f13c23          	sd	a5,56(sp)
ffffffd60020293c:	05013023          	sd	a6,64(sp)
ffffffd600202940:	05113423          	sd	a7,72(sp)
ffffffd600202944:	02010613          	addi	a2,sp,32
ffffffd600202948:	00c13423          	sd	a2,8(sp)
ffffffd60020294c:	745000ef          	jal	ffffffd600203890 <vfprintf>
ffffffd600202950:	01813083          	ld	ra,24(sp)
ffffffd600202954:	05010113          	addi	sp,sp,80
ffffffd600202958:	00008067          	ret

ffffffd60020295c <fwrite>:
ffffffd60020295c:	ff010113          	addi	sp,sp,-16
ffffffd600202960:	00113423          	sd	ra,8(sp)
ffffffd600202964:	0106b783          	ld	a5,16(a3)
ffffffd600202968:	02c58633          	mul	a2,a1,a2
ffffffd60020296c:	00050593          	mv	a1,a0
ffffffd600202970:	00068513          	mv	a0,a3
ffffffd600202974:	000780e7          	jalr	a5
ffffffd600202978:	00813083          	ld	ra,8(sp)
ffffffd60020297c:	01010113          	addi	sp,sp,16
ffffffd600202980:	00008067          	ret

ffffffd600202984 <fputc>:
ffffffd600202984:	fe010113          	addi	sp,sp,-32
ffffffd600202988:	00113c23          	sd	ra,24(sp)
ffffffd60020298c:	00050793          	mv	a5,a0
ffffffd600202990:	00058513          	mv	a0,a1
ffffffd600202994:	00f12623          	sw	a5,12(sp)
ffffffd600202998:	0105b783          	ld	a5,16(a1)
ffffffd60020299c:	00100613          	li	a2,1
ffffffd6002029a0:	00c10593          	addi	a1,sp,12
ffffffd6002029a4:	000780e7          	jalr	a5
ffffffd6002029a8:	01813083          	ld	ra,24(sp)
ffffffd6002029ac:	02010113          	addi	sp,sp,32
ffffffd6002029b0:	00008067          	ret

ffffffd6002029b4 <fputs>:
ffffffd6002029b4:	fe010113          	addi	sp,sp,-32
ffffffd6002029b8:	00113c23          	sd	ra,24(sp)
ffffffd6002029bc:	00813823          	sd	s0,16(sp)
ffffffd6002029c0:	00913423          	sd	s1,8(sp)
ffffffd6002029c4:	01213023          	sd	s2,0(sp)
ffffffd6002029c8:	00050913          	mv	s2,a0
ffffffd6002029cc:	00058413          	mv	s0,a1
ffffffd6002029d0:	0105b483          	ld	s1,16(a1)
ffffffd6002029d4:	054000ef          	jal	ffffffd600202a28 <strlen>
ffffffd6002029d8:	00050613          	mv	a2,a0
ffffffd6002029dc:	00090593          	mv	a1,s2
ffffffd6002029e0:	00040513          	mv	a0,s0
ffffffd6002029e4:	000480e7          	jalr	s1
ffffffd6002029e8:	01813083          	ld	ra,24(sp)
ffffffd6002029ec:	01013403          	ld	s0,16(sp)
ffffffd6002029f0:	00813483          	ld	s1,8(sp)
ffffffd6002029f4:	00013903          	ld	s2,0(sp)
ffffffd6002029f8:	02010113          	addi	sp,sp,32
ffffffd6002029fc:	00008067          	ret

ffffffd600202a00 <strcmp>:
ffffffd600202a00:	00c0006f          	j	ffffffd600202a0c <strcmp+0xc>
ffffffd600202a04:	00150513          	addi	a0,a0,1
ffffffd600202a08:	00158593          	addi	a1,a1,1
ffffffd600202a0c:	00054783          	lbu	a5,0(a0)
ffffffd600202a10:	00078663          	beqz	a5,ffffffd600202a1c <strcmp+0x1c>
ffffffd600202a14:	0005c703          	lbu	a4,0(a1)
ffffffd600202a18:	fee786e3          	beq	a5,a4,ffffffd600202a04 <strcmp+0x4>
ffffffd600202a1c:	0005c503          	lbu	a0,0(a1)
ffffffd600202a20:	40a7853b          	subw	a0,a5,a0
ffffffd600202a24:	00008067          	ret

ffffffd600202a28 <strlen>:
ffffffd600202a28:	00050793          	mv	a5,a0
ffffffd600202a2c:	0080006f          	j	ffffffd600202a34 <strlen+0xc>
ffffffd600202a30:	00178793          	addi	a5,a5,1
ffffffd600202a34:	0077f713          	andi	a4,a5,7
ffffffd600202a38:	00070c63          	beqz	a4,ffffffd600202a50 <strlen+0x28>
ffffffd600202a3c:	0007c703          	lbu	a4,0(a5)
ffffffd600202a40:	fe0718e3          	bnez	a4,ffffffd600202a30 <strlen+0x8>
ffffffd600202a44:	40a78533          	sub	a0,a5,a0
ffffffd600202a48:	00008067          	ret
ffffffd600202a4c:	00878793          	addi	a5,a5,8
ffffffd600202a50:	0007b683          	ld	a3,0(a5)
ffffffd600202a54:	feff0637          	lui	a2,0xfeff0
ffffffd600202a58:	eff60613          	addi	a2,a2,-257 # fffffffffefefeff <VM_DIRECT_END+0x29f6fefeff>
ffffffd600202a5c:	02061713          	slli	a4,a2,0x20
ffffffd600202a60:	00c70733          	add	a4,a4,a2
ffffffd600202a64:	00e68733          	add	a4,a3,a4
ffffffd600202a68:	fff6c693          	not	a3,a3
ffffffd600202a6c:	00d77733          	and	a4,a4,a3
ffffffd600202a70:	7f7f8637          	lui	a2,0x7f7f8
ffffffd600202a74:	f7f60613          	addi	a2,a2,-129 # 7f7f7f7f <PHY_SIZE+0x777f7f7f>
ffffffd600202a78:	02061693          	slli	a3,a2,0x20
ffffffd600202a7c:	00c686b3          	add	a3,a3,a2
ffffffd600202a80:	fff6c693          	not	a3,a3
ffffffd600202a84:	00d77733          	and	a4,a4,a3
ffffffd600202a88:	fc0702e3          	beqz	a4,ffffffd600202a4c <strlen+0x24>
ffffffd600202a8c:	0080006f          	j	ffffffd600202a94 <strlen+0x6c>
ffffffd600202a90:	00178793          	addi	a5,a5,1
ffffffd600202a94:	0007c703          	lbu	a4,0(a5)
ffffffd600202a98:	fe071ce3          	bnez	a4,ffffffd600202a90 <strlen+0x68>
ffffffd600202a9c:	40a78533          	sub	a0,a5,a0
ffffffd600202aa0:	00008067          	ret

ffffffd600202aa4 <strnlen>:
ffffffd600202aa4:	fe010113          	addi	sp,sp,-32
ffffffd600202aa8:	00113c23          	sd	ra,24(sp)
ffffffd600202aac:	00813823          	sd	s0,16(sp)
ffffffd600202ab0:	00913423          	sd	s1,8(sp)
ffffffd600202ab4:	00050413          	mv	s0,a0
ffffffd600202ab8:	00058613          	mv	a2,a1
ffffffd600202abc:	00058493          	mv	s1,a1
ffffffd600202ac0:	00000593          	li	a1,0
ffffffd600202ac4:	f04ff0ef          	jal	ffffffd6002021c8 <memchr>
ffffffd600202ac8:	00050e63          	beqz	a0,ffffffd600202ae4 <strnlen+0x40>
ffffffd600202acc:	40850533          	sub	a0,a0,s0
ffffffd600202ad0:	01813083          	ld	ra,24(sp)
ffffffd600202ad4:	01013403          	ld	s0,16(sp)
ffffffd600202ad8:	00813483          	ld	s1,8(sp)
ffffffd600202adc:	02010113          	addi	sp,sp,32
ffffffd600202ae0:	00008067          	ret
ffffffd600202ae4:	00048513          	mv	a0,s1
ffffffd600202ae8:	fe9ff06f          	j	ffffffd600202ad0 <strnlen+0x2c>

ffffffd600202aec <pop_arg>:
ffffffd600202aec:	01000793          	li	a5,16
ffffffd600202af0:	18f58863          	beq	a1,a5,ffffffd600202c80 <pop_arg+0x194>
ffffffd600202af4:	0ab7c063          	blt	a5,a1,ffffffd600202b94 <pop_arg+0xa8>
ffffffd600202af8:	00c00793          	li	a5,12
ffffffd600202afc:	12f58e63          	beq	a1,a5,ffffffd600202c38 <pop_arg+0x14c>
ffffffd600202b00:	06b7c063          	blt	a5,a1,ffffffd600202b60 <pop_arg+0x74>
ffffffd600202b04:	00a00793          	li	a5,10
ffffffd600202b08:	10f58c63          	beq	a1,a5,ffffffd600202c20 <pop_arg+0x134>
ffffffd600202b0c:	02b7c863          	blt	a5,a1,ffffffd600202b3c <pop_arg+0x50>
ffffffd600202b10:	00800793          	li	a5,8
ffffffd600202b14:	0ef58a63          	beq	a1,a5,ffffffd600202c08 <pop_arg+0x11c>
ffffffd600202b18:	00900793          	li	a5,9
ffffffd600202b1c:	00f59e63          	bne	a1,a5,ffffffd600202b38 <pop_arg+0x4c>
ffffffd600202b20:	00063783          	ld	a5,0(a2)
ffffffd600202b24:	00878713          	addi	a4,a5,8
ffffffd600202b28:	00e63023          	sd	a4,0(a2)
ffffffd600202b2c:	0007a783          	lw	a5,0(a5)
ffffffd600202b30:	00f53023          	sd	a5,0(a0)
ffffffd600202b34:	00008067          	ret
ffffffd600202b38:	00008067          	ret
ffffffd600202b3c:	00b00793          	li	a5,11
ffffffd600202b40:	00f59e63          	bne	a1,a5,ffffffd600202b5c <pop_arg+0x70>
ffffffd600202b44:	00063783          	ld	a5,0(a2)
ffffffd600202b48:	00878713          	addi	a4,a5,8
ffffffd600202b4c:	00e63023          	sd	a4,0(a2)
ffffffd600202b50:	0007b783          	ld	a5,0(a5)
ffffffd600202b54:	00f53023          	sd	a5,0(a0)
ffffffd600202b58:	00008067          	ret
ffffffd600202b5c:	00008067          	ret
ffffffd600202b60:	00e00793          	li	a5,14
ffffffd600202b64:	0ef58663          	beq	a1,a5,ffffffd600202c50 <pop_arg+0x164>
ffffffd600202b68:	00f00793          	li	a5,15
ffffffd600202b6c:	0ef58e63          	beq	a1,a5,ffffffd600202c68 <pop_arg+0x17c>
ffffffd600202b70:	00d00793          	li	a5,13
ffffffd600202b74:	00f59e63          	bne	a1,a5,ffffffd600202b90 <pop_arg+0xa4>
ffffffd600202b78:	00063783          	ld	a5,0(a2)
ffffffd600202b7c:	00878713          	addi	a4,a5,8
ffffffd600202b80:	00e63023          	sd	a4,0(a2)
ffffffd600202b84:	0007b783          	ld	a5,0(a5)
ffffffd600202b88:	00f53023          	sd	a5,0(a0)
ffffffd600202b8c:	00008067          	ret
ffffffd600202b90:	00008067          	ret
ffffffd600202b94:	01400793          	li	a5,20
ffffffd600202b98:	12f58863          	beq	a1,a5,ffffffd600202cc8 <pop_arg+0x1dc>
ffffffd600202b9c:	02b7cc63          	blt	a5,a1,ffffffd600202bd4 <pop_arg+0xe8>
ffffffd600202ba0:	01200793          	li	a5,18
ffffffd600202ba4:	0ef58a63          	beq	a1,a5,ffffffd600202c98 <pop_arg+0x1ac>
ffffffd600202ba8:	01300793          	li	a5,19
ffffffd600202bac:	10f58263          	beq	a1,a5,ffffffd600202cb0 <pop_arg+0x1c4>
ffffffd600202bb0:	01100793          	li	a5,17
ffffffd600202bb4:	00f59e63          	bne	a1,a5,ffffffd600202bd0 <pop_arg+0xe4>
ffffffd600202bb8:	00063783          	ld	a5,0(a2)
ffffffd600202bbc:	00878713          	addi	a4,a5,8
ffffffd600202bc0:	00e63023          	sd	a4,0(a2)
ffffffd600202bc4:	0007c783          	lbu	a5,0(a5)
ffffffd600202bc8:	00f53023          	sd	a5,0(a0)
ffffffd600202bcc:	00008067          	ret
ffffffd600202bd0:	00008067          	ret
ffffffd600202bd4:	01600793          	li	a5,22
ffffffd600202bd8:	10f58463          	beq	a1,a5,ffffffd600202ce0 <pop_arg+0x1f4>
ffffffd600202bdc:	01700793          	li	a5,23
ffffffd600202be0:	10f58c63          	beq	a1,a5,ffffffd600202cf8 <pop_arg+0x20c>
ffffffd600202be4:	01500793          	li	a5,21
ffffffd600202be8:	00f59e63          	bne	a1,a5,ffffffd600202c04 <pop_arg+0x118>
ffffffd600202bec:	00063783          	ld	a5,0(a2)
ffffffd600202bf0:	00878713          	addi	a4,a5,8
ffffffd600202bf4:	00e63023          	sd	a4,0(a2)
ffffffd600202bf8:	0007b783          	ld	a5,0(a5)
ffffffd600202bfc:	00f53023          	sd	a5,0(a0)
ffffffd600202c00:	00008067          	ret
ffffffd600202c04:	00008067          	ret
ffffffd600202c08:	00063783          	ld	a5,0(a2)
ffffffd600202c0c:	00878713          	addi	a4,a5,8
ffffffd600202c10:	00e63023          	sd	a4,0(a2)
ffffffd600202c14:	0007b783          	ld	a5,0(a5)
ffffffd600202c18:	00f53023          	sd	a5,0(a0)
ffffffd600202c1c:	00008067          	ret
ffffffd600202c20:	00063783          	ld	a5,0(a2)
ffffffd600202c24:	00878713          	addi	a4,a5,8
ffffffd600202c28:	00e63023          	sd	a4,0(a2)
ffffffd600202c2c:	0007e783          	lwu	a5,0(a5)
ffffffd600202c30:	00f53023          	sd	a5,0(a0)
ffffffd600202c34:	00008067          	ret
ffffffd600202c38:	00063783          	ld	a5,0(a2)
ffffffd600202c3c:	00878713          	addi	a4,a5,8
ffffffd600202c40:	00e63023          	sd	a4,0(a2)
ffffffd600202c44:	0007b783          	ld	a5,0(a5)
ffffffd600202c48:	00f53023          	sd	a5,0(a0)
ffffffd600202c4c:	00008067          	ret
ffffffd600202c50:	00063783          	ld	a5,0(a2)
ffffffd600202c54:	00878713          	addi	a4,a5,8
ffffffd600202c58:	00e63023          	sd	a4,0(a2)
ffffffd600202c5c:	00079783          	lh	a5,0(a5)
ffffffd600202c60:	00f53023          	sd	a5,0(a0)
ffffffd600202c64:	00008067          	ret
ffffffd600202c68:	00063783          	ld	a5,0(a2)
ffffffd600202c6c:	00878713          	addi	a4,a5,8
ffffffd600202c70:	00e63023          	sd	a4,0(a2)
ffffffd600202c74:	0007d783          	lhu	a5,0(a5)
ffffffd600202c78:	00f53023          	sd	a5,0(a0)
ffffffd600202c7c:	00008067          	ret
ffffffd600202c80:	00063783          	ld	a5,0(a2)
ffffffd600202c84:	00878713          	addi	a4,a5,8
ffffffd600202c88:	00e63023          	sd	a4,0(a2)
ffffffd600202c8c:	00078783          	lb	a5,0(a5)
ffffffd600202c90:	00f53023          	sd	a5,0(a0)
ffffffd600202c94:	00008067          	ret
ffffffd600202c98:	00063783          	ld	a5,0(a2)
ffffffd600202c9c:	00878713          	addi	a4,a5,8
ffffffd600202ca0:	00e63023          	sd	a4,0(a2)
ffffffd600202ca4:	0007b783          	ld	a5,0(a5)
ffffffd600202ca8:	00f53023          	sd	a5,0(a0)
ffffffd600202cac:	00008067          	ret
ffffffd600202cb0:	00063783          	ld	a5,0(a2)
ffffffd600202cb4:	00878713          	addi	a4,a5,8
ffffffd600202cb8:	00e63023          	sd	a4,0(a2)
ffffffd600202cbc:	0007b783          	ld	a5,0(a5)
ffffffd600202cc0:	00f53023          	sd	a5,0(a0)
ffffffd600202cc4:	00008067          	ret
ffffffd600202cc8:	00063783          	ld	a5,0(a2)
ffffffd600202ccc:	00878713          	addi	a4,a5,8
ffffffd600202cd0:	00e63023          	sd	a4,0(a2)
ffffffd600202cd4:	0007b783          	ld	a5,0(a5)
ffffffd600202cd8:	00f53023          	sd	a5,0(a0)
ffffffd600202cdc:	00008067          	ret
ffffffd600202ce0:	00063783          	ld	a5,0(a2)
ffffffd600202ce4:	00878713          	addi	a4,a5,8
ffffffd600202ce8:	00e63023          	sd	a4,0(a2)
ffffffd600202cec:	0007b783          	ld	a5,0(a5)
ffffffd600202cf0:	00f53023          	sd	a5,0(a0)
ffffffd600202cf4:	00008067          	ret
ffffffd600202cf8:	00063783          	ld	a5,0(a2)
ffffffd600202cfc:	00878713          	addi	a4,a5,8
ffffffd600202d00:	00e63023          	sd	a4,0(a2)
ffffffd600202d04:	0007b783          	ld	a5,0(a5)
ffffffd600202d08:	00f53023          	sd	a5,0(a0)
ffffffd600202d0c:	00008067          	ret

ffffffd600202d10 <out>:
ffffffd600202d10:	ff010113          	addi	sp,sp,-16
ffffffd600202d14:	00113423          	sd	ra,8(sp)
ffffffd600202d18:	01053783          	ld	a5,16(a0)
ffffffd600202d1c:	000780e7          	jalr	a5
ffffffd600202d20:	00813083          	ld	ra,8(sp)
ffffffd600202d24:	01010113          	addi	sp,sp,16
ffffffd600202d28:	00008067          	ret

ffffffd600202d2c <fmt_x>:
ffffffd600202d2c:	00050793          	mv	a5,a0
ffffffd600202d30:	00058513          	mv	a0,a1
ffffffd600202d34:	0280006f          	j	ffffffd600202d5c <fmt_x+0x30>
ffffffd600202d38:	00f7f693          	andi	a3,a5,15
ffffffd600202d3c:	00002717          	auipc	a4,0x2
ffffffd600202d40:	a7470713          	addi	a4,a4,-1420 # ffffffd6002047b0 <xdigits>
ffffffd600202d44:	00d70733          	add	a4,a4,a3
ffffffd600202d48:	00074703          	lbu	a4,0(a4)
ffffffd600202d4c:	fff50513          	addi	a0,a0,-1
ffffffd600202d50:	00c76733          	or	a4,a4,a2
ffffffd600202d54:	00e50023          	sb	a4,0(a0)
ffffffd600202d58:	0047d793          	srli	a5,a5,0x4
ffffffd600202d5c:	fc079ee3          	bnez	a5,ffffffd600202d38 <fmt_x+0xc>
ffffffd600202d60:	00008067          	ret

ffffffd600202d64 <fmt_o>:
ffffffd600202d64:	00050793          	mv	a5,a0
ffffffd600202d68:	00058513          	mv	a0,a1
ffffffd600202d6c:	0180006f          	j	ffffffd600202d84 <fmt_o+0x20>
ffffffd600202d70:	0077f713          	andi	a4,a5,7
ffffffd600202d74:	fff50513          	addi	a0,a0,-1
ffffffd600202d78:	03070713          	addi	a4,a4,48
ffffffd600202d7c:	00e50023          	sb	a4,0(a0)
ffffffd600202d80:	0037d793          	srli	a5,a5,0x3
ffffffd600202d84:	fe0796e3          	bnez	a5,ffffffd600202d70 <fmt_o+0xc>
ffffffd600202d88:	00008067          	ret

ffffffd600202d8c <fmt_u>:
ffffffd600202d8c:	00050613          	mv	a2,a0
ffffffd600202d90:	00058513          	mv	a0,a1
ffffffd600202d94:	03c0006f          	j	ffffffd600202dd0 <fmt_u+0x44>
ffffffd600202d98:	ccccd737          	lui	a4,0xccccd
ffffffd600202d9c:	ccd70713          	addi	a4,a4,-819 # ffffffffcccccccd <VM_DIRECT_END+0x29c4cccccd>
ffffffd600202da0:	02071793          	slli	a5,a4,0x20
ffffffd600202da4:	00e787b3          	add	a5,a5,a4
ffffffd600202da8:	02f637b3          	mulhu	a5,a2,a5
ffffffd600202dac:	0037d713          	srli	a4,a5,0x3
ffffffd600202db0:	00271693          	slli	a3,a4,0x2
ffffffd600202db4:	00e68733          	add	a4,a3,a4
ffffffd600202db8:	00171713          	slli	a4,a4,0x1
ffffffd600202dbc:	40e60733          	sub	a4,a2,a4
ffffffd600202dc0:	fff50513          	addi	a0,a0,-1
ffffffd600202dc4:	0307071b          	addiw	a4,a4,48
ffffffd600202dc8:	00e50023          	sb	a4,0(a0)
ffffffd600202dcc:	0037d613          	srli	a2,a5,0x3
ffffffd600202dd0:	fc0614e3          	bnez	a2,ffffffd600202d98 <fmt_u+0xc>
ffffffd600202dd4:	00008067          	ret

ffffffd600202dd8 <getint>:
ffffffd600202dd8:	00050813          	mv	a6,a0
ffffffd600202ddc:	00000513          	li	a0,0
ffffffd600202de0:	0100006f          	j	ffffffd600202df0 <getint+0x18>
ffffffd600202de4:	fff00513          	li	a0,-1
ffffffd600202de8:	00178793          	addi	a5,a5,1
ffffffd600202dec:	00f83023          	sd	a5,0(a6)
ffffffd600202df0:	00083783          	ld	a5,0(a6)
ffffffd600202df4:	0007c683          	lbu	a3,0(a5)
ffffffd600202df8:	fd06861b          	addiw	a2,a3,-48
ffffffd600202dfc:	00900713          	li	a4,9
ffffffd600202e00:	04c76263          	bltu	a4,a2,ffffffd600202e44 <getint+0x6c>
ffffffd600202e04:	0cccd737          	lui	a4,0xcccd
ffffffd600202e08:	ccc70713          	addi	a4,a4,-820 # ccccccc <PHY_SIZE+0x4cccccc>
ffffffd600202e0c:	fca74ce3          	blt	a4,a0,ffffffd600202de4 <getint+0xc>
ffffffd600202e10:	fd06869b          	addiw	a3,a3,-48
ffffffd600202e14:	0025161b          	slliw	a2,a0,0x2
ffffffd600202e18:	00a6063b          	addw	a2,a2,a0
ffffffd600202e1c:	0016161b          	slliw	a2,a2,0x1
ffffffd600202e20:	40c0073b          	negw	a4,a2
ffffffd600202e24:	800005b7          	lui	a1,0x80000
ffffffd600202e28:	fff5859b          	addiw	a1,a1,-1 # 7fffffff <PHY_SIZE+0x77ffffff>
ffffffd600202e2c:	40c5863b          	subw	a2,a1,a2
ffffffd600202e30:	00d64663          	blt	a2,a3,ffffffd600202e3c <getint+0x64>
ffffffd600202e34:	40e6853b          	subw	a0,a3,a4
ffffffd600202e38:	fb1ff06f          	j	ffffffd600202de8 <getint+0x10>
ffffffd600202e3c:	fff00513          	li	a0,-1
ffffffd600202e40:	fa9ff06f          	j	ffffffd600202de8 <getint+0x10>
ffffffd600202e44:	00008067          	ret

ffffffd600202e48 <pad>:
ffffffd600202e48:	000127b7          	lui	a5,0x12
ffffffd600202e4c:	00f77733          	and	a4,a4,a5
ffffffd600202e50:	08071063          	bnez	a4,ffffffd600202ed0 <pad+0x88>
ffffffd600202e54:	ee010113          	addi	sp,sp,-288
ffffffd600202e58:	10113c23          	sd	ra,280(sp)
ffffffd600202e5c:	10913423          	sd	s1,264(sp)
ffffffd600202e60:	00050493          	mv	s1,a0
ffffffd600202e64:	00c6ea63          	bltu	a3,a2,ffffffd600202e78 <pad+0x30>
ffffffd600202e68:	11813083          	ld	ra,280(sp)
ffffffd600202e6c:	10813483          	ld	s1,264(sp)
ffffffd600202e70:	12010113          	addi	sp,sp,288
ffffffd600202e74:	00008067          	ret
ffffffd600202e78:	10813823          	sd	s0,272(sp)
ffffffd600202e7c:	40d60433          	sub	s0,a2,a3
ffffffd600202e80:	00040613          	mv	a2,s0
ffffffd600202e84:	10000793          	li	a5,256
ffffffd600202e88:	0087f463          	bgeu	a5,s0,ffffffd600202e90 <pad+0x48>
ffffffd600202e8c:	00078613          	mv	a2,a5
ffffffd600202e90:	00010513          	mv	a0,sp
ffffffd600202e94:	8e9ff0ef          	jal	ffffffd60020277c <memset>
ffffffd600202e98:	0180006f          	j	ffffffd600202eb0 <pad+0x68>
ffffffd600202e9c:	10000613          	li	a2,256
ffffffd600202ea0:	00010593          	mv	a1,sp
ffffffd600202ea4:	00048513          	mv	a0,s1
ffffffd600202ea8:	e69ff0ef          	jal	ffffffd600202d10 <out>
ffffffd600202eac:	f0040413          	addi	s0,s0,-256
ffffffd600202eb0:	0ff00793          	li	a5,255
ffffffd600202eb4:	fe87e4e3          	bltu	a5,s0,ffffffd600202e9c <pad+0x54>
ffffffd600202eb8:	00040613          	mv	a2,s0
ffffffd600202ebc:	00010593          	mv	a1,sp
ffffffd600202ec0:	00048513          	mv	a0,s1
ffffffd600202ec4:	e4dff0ef          	jal	ffffffd600202d10 <out>
ffffffd600202ec8:	11013403          	ld	s0,272(sp)
ffffffd600202ecc:	f9dff06f          	j	ffffffd600202e68 <pad+0x20>
ffffffd600202ed0:	00008067          	ret

ffffffd600202ed4 <printf_core>:
ffffffd600202ed4:	f3010113          	addi	sp,sp,-208
ffffffd600202ed8:	0c113423          	sd	ra,200(sp)
ffffffd600202edc:	0c813023          	sd	s0,192(sp)
ffffffd600202ee0:	0a913c23          	sd	s1,184(sp)
ffffffd600202ee4:	0b213823          	sd	s2,176(sp)
ffffffd600202ee8:	0b313423          	sd	s3,168(sp)
ffffffd600202eec:	0b413023          	sd	s4,160(sp)
ffffffd600202ef0:	09513c23          	sd	s5,152(sp)
ffffffd600202ef4:	09613823          	sd	s6,144(sp)
ffffffd600202ef8:	09713423          	sd	s7,136(sp)
ffffffd600202efc:	09813023          	sd	s8,128(sp)
ffffffd600202f00:	07913c23          	sd	s9,120(sp)
ffffffd600202f04:	07a13823          	sd	s10,112(sp)
ffffffd600202f08:	07b13423          	sd	s11,104(sp)
ffffffd600202f0c:	00050b13          	mv	s6,a0
ffffffd600202f10:	00c13423          	sd	a2,8(sp)
ffffffd600202f14:	00d13c23          	sd	a3,24(sp)
ffffffd600202f18:	02e13023          	sd	a4,32(sp)
ffffffd600202f1c:	04b13c23          	sd	a1,88(sp)
ffffffd600202f20:	00000413          	li	s0,0
ffffffd600202f24:	00000a93          	li	s5,0
ffffffd600202f28:	00000d93          	li	s11,0
ffffffd600202f2c:	0780006f          	j	ffffffd600202fa4 <printf_core+0xd0>
ffffffd600202f30:	00140413          	addi	s0,s0,1
ffffffd600202f34:	04813c23          	sd	s0,88(sp)
ffffffd600202f38:	05813403          	ld	s0,88(sp)
ffffffd600202f3c:	00044783          	lbu	a5,0(s0)
ffffffd600202f40:	00078e63          	beqz	a5,ffffffd600202f5c <printf_core+0x88>
ffffffd600202f44:	fdb78793          	addi	a5,a5,-37 # 11fdb <PGSIZE+0x10fdb>
ffffffd600202f48:	fe0794e3          	bnez	a5,ffffffd600202f30 <printf_core+0x5c>
ffffffd600202f4c:	0100006f          	j	ffffffd600202f5c <printf_core+0x88>
ffffffd600202f50:	00140413          	addi	s0,s0,1
ffffffd600202f54:	00278793          	addi	a5,a5,2
ffffffd600202f58:	04f13c23          	sd	a5,88(sp)
ffffffd600202f5c:	05813783          	ld	a5,88(sp)
ffffffd600202f60:	0007c683          	lbu	a3,0(a5)
ffffffd600202f64:	02500713          	li	a4,37
ffffffd600202f68:	00e69663          	bne	a3,a4,ffffffd600202f74 <printf_core+0xa0>
ffffffd600202f6c:	0017c683          	lbu	a3,1(a5)
ffffffd600202f70:	fee680e3          	beq	a3,a4,ffffffd600202f50 <printf_core+0x7c>
ffffffd600202f74:	41440433          	sub	s0,s0,s4
ffffffd600202f78:	800009b7          	lui	s3,0x80000
ffffffd600202f7c:	fff9899b          	addiw	s3,s3,-1 # 7fffffff <PHY_SIZE+0x77ffffff>
ffffffd600202f80:	417989bb          	subw	s3,s3,s7
ffffffd600202f84:	0689c4e3          	blt	s3,s0,ffffffd6002037ec <printf_core+0x918>
ffffffd600202f88:	0004041b          	sext.w	s0,s0
ffffffd600202f8c:	000b0a63          	beqz	s6,ffffffd600202fa0 <printf_core+0xcc>
ffffffd600202f90:	00040613          	mv	a2,s0
ffffffd600202f94:	000a0593          	mv	a1,s4
ffffffd600202f98:	000b0513          	mv	a0,s6
ffffffd600202f9c:	d75ff0ef          	jal	ffffffd600202d10 <out>
ffffffd600202fa0:	02040c63          	beqz	s0,ffffffd600202fd8 <printf_core+0x104>
ffffffd600202fa4:	800007b7          	lui	a5,0x80000
ffffffd600202fa8:	fff7879b          	addiw	a5,a5,-1 # 7fffffff <PHY_SIZE+0x77ffffff>
ffffffd600202fac:	415787bb          	subw	a5,a5,s5
ffffffd600202fb0:	0287cae3          	blt	a5,s0,ffffffd6002037e4 <printf_core+0x910>
ffffffd600202fb4:	008a8bbb          	addw	s7,s5,s0
ffffffd600202fb8:	000b8a93          	mv	s5,s7
ffffffd600202fbc:	05813a03          	ld	s4,88(sp)
ffffffd600202fc0:	000a4783          	lbu	a5,0(s4)
ffffffd600202fc4:	f6079ae3          	bnez	a5,ffffffd600202f38 <printf_core+0x64>
ffffffd600202fc8:	040b14e3          	bnez	s6,ffffffd600203810 <printf_core+0x93c>
ffffffd600202fcc:	0a0d8ae3          	beqz	s11,ffffffd600203880 <printf_core+0x9ac>
ffffffd600202fd0:	00100413          	li	s0,1
ffffffd600202fd4:	7c00006f          	j	ffffffd600203794 <printf_core+0x8c0>
ffffffd600202fd8:	05813783          	ld	a5,88(sp)
ffffffd600202fdc:	0017cc03          	lbu	s8,1(a5)
ffffffd600202fe0:	fd0c069b          	addiw	a3,s8,-48
ffffffd600202fe4:	00900713          	li	a4,9
ffffffd600202fe8:	00d76863          	bltu	a4,a3,ffffffd600202ff8 <printf_core+0x124>
ffffffd600202fec:	0027c683          	lbu	a3,2(a5)
ffffffd600202ff0:	02400713          	li	a4,36
ffffffd600202ff4:	00e68c63          	beq	a3,a4,ffffffd60020300c <printf_core+0x138>
ffffffd600202ff8:	00178793          	addi	a5,a5,1
ffffffd600202ffc:	04f13c23          	sd	a5,88(sp)
ffffffd600203000:	fff00c13          	li	s8,-1
ffffffd600203004:	00000493          	li	s1,0
ffffffd600203008:	0300006f          	j	ffffffd600203038 <printf_core+0x164>
ffffffd60020300c:	fd0c0c1b          	addiw	s8,s8,-48
ffffffd600203010:	00378793          	addi	a5,a5,3
ffffffd600203014:	04f13c23          	sd	a5,88(sp)
ffffffd600203018:	00100793          	li	a5,1
ffffffd60020301c:	00078d93          	mv	s11,a5
ffffffd600203020:	fe5ff06f          	j	ffffffd600203004 <printf_core+0x130>
ffffffd600203024:	00100793          	li	a5,1
ffffffd600203028:	00d797bb          	sllw	a5,a5,a3
ffffffd60020302c:	0097e4b3          	or	s1,a5,s1
ffffffd600203030:	00170713          	addi	a4,a4,1
ffffffd600203034:	04e13c23          	sd	a4,88(sp)
ffffffd600203038:	05813703          	ld	a4,88(sp)
ffffffd60020303c:	00074603          	lbu	a2,0(a4)
ffffffd600203040:	fe06069b          	addiw	a3,a2,-32
ffffffd600203044:	01f00793          	li	a5,31
ffffffd600203048:	00d7ec63          	bltu	a5,a3,ffffffd600203060 <printf_core+0x18c>
ffffffd60020304c:	000137b7          	lui	a5,0x13
ffffffd600203050:	8097879b          	addiw	a5,a5,-2039 # 12809 <PGSIZE+0x11809>
ffffffd600203054:	00d7d7bb          	srlw	a5,a5,a3
ffffffd600203058:	0017f793          	andi	a5,a5,1
ffffffd60020305c:	fc0794e3          	bnez	a5,ffffffd600203024 <printf_core+0x150>
ffffffd600203060:	02a00793          	li	a5,42
ffffffd600203064:	0af61a63          	bne	a2,a5,ffffffd600203118 <printf_core+0x244>
ffffffd600203068:	00174783          	lbu	a5,1(a4)
ffffffd60020306c:	fd07861b          	addiw	a2,a5,-48
ffffffd600203070:	00900693          	li	a3,9
ffffffd600203074:	00c6e863          	bltu	a3,a2,ffffffd600203084 <printf_core+0x1b0>
ffffffd600203078:	00274683          	lbu	a3,2(a4)
ffffffd60020307c:	02400713          	li	a4,36
ffffffd600203080:	04e68063          	beq	a3,a4,ffffffd6002030c0 <printf_core+0x1ec>
ffffffd600203084:	760d9863          	bnez	s11,ffffffd6002037f4 <printf_core+0x920>
ffffffd600203088:	080b0463          	beqz	s6,ffffffd600203110 <printf_core+0x23c>
ffffffd60020308c:	00813683          	ld	a3,8(sp)
ffffffd600203090:	0006b783          	ld	a5,0(a3)
ffffffd600203094:	00878713          	addi	a4,a5,8
ffffffd600203098:	00e6b023          	sd	a4,0(a3)
ffffffd60020309c:	0007ad03          	lw	s10,0(a5)
ffffffd6002030a0:	05813783          	ld	a5,88(sp)
ffffffd6002030a4:	00178793          	addi	a5,a5,1
ffffffd6002030a8:	04f13c23          	sd	a5,88(sp)
ffffffd6002030ac:	060d5e63          	bgez	s10,ffffffd600203128 <printf_core+0x254>
ffffffd6002030b0:	000027b7          	lui	a5,0x2
ffffffd6002030b4:	00f4e4b3          	or	s1,s1,a5
ffffffd6002030b8:	41a00d3b          	negw	s10,s10
ffffffd6002030bc:	06c0006f          	j	ffffffd600203128 <printf_core+0x254>
ffffffd6002030c0:	020b0863          	beqz	s6,ffffffd6002030f0 <printf_core+0x21c>
ffffffd6002030c4:	00379793          	slli	a5,a5,0x3
ffffffd6002030c8:	e8078793          	addi	a5,a5,-384 # 1e80 <PGSIZE+0xe80>
ffffffd6002030cc:	01813703          	ld	a4,24(sp)
ffffffd6002030d0:	00f707b3          	add	a5,a4,a5
ffffffd6002030d4:	0007ad03          	lw	s10,0(a5)
ffffffd6002030d8:	05813783          	ld	a5,88(sp)
ffffffd6002030dc:	00378793          	addi	a5,a5,3
ffffffd6002030e0:	04f13c23          	sd	a5,88(sp)
ffffffd6002030e4:	00100793          	li	a5,1
ffffffd6002030e8:	00078d93          	mv	s11,a5
ffffffd6002030ec:	fc1ff06f          	j	ffffffd6002030ac <printf_core+0x1d8>
ffffffd6002030f0:	00279793          	slli	a5,a5,0x2
ffffffd6002030f4:	f4078793          	addi	a5,a5,-192
ffffffd6002030f8:	02013703          	ld	a4,32(sp)
ffffffd6002030fc:	00f707b3          	add	a5,a4,a5
ffffffd600203100:	00900713          	li	a4,9
ffffffd600203104:	00e7a023          	sw	a4,0(a5)
ffffffd600203108:	00040d13          	mv	s10,s0
ffffffd60020310c:	fcdff06f          	j	ffffffd6002030d8 <printf_core+0x204>
ffffffd600203110:	00040d13          	mv	s10,s0
ffffffd600203114:	f8dff06f          	j	ffffffd6002030a0 <printf_core+0x1cc>
ffffffd600203118:	05810513          	addi	a0,sp,88
ffffffd60020311c:	cbdff0ef          	jal	ffffffd600202dd8 <getint>
ffffffd600203120:	00050d13          	mv	s10,a0
ffffffd600203124:	6c054c63          	bltz	a0,ffffffd6002037fc <printf_core+0x928>
ffffffd600203128:	05813783          	ld	a5,88(sp)
ffffffd60020312c:	0007c703          	lbu	a4,0(a5)
ffffffd600203130:	02e00693          	li	a3,46
ffffffd600203134:	0ad71a63          	bne	a4,a3,ffffffd6002031e8 <printf_core+0x314>
ffffffd600203138:	0017c603          	lbu	a2,1(a5)
ffffffd60020313c:	02a00693          	li	a3,42
ffffffd600203140:	0ad61463          	bne	a2,a3,ffffffd6002031e8 <printf_core+0x314>
ffffffd600203144:	0027c703          	lbu	a4,2(a5)
ffffffd600203148:	fd07061b          	addiw	a2,a4,-48
ffffffd60020314c:	00900693          	li	a3,9
ffffffd600203150:	00c6e863          	bltu	a3,a2,ffffffd600203160 <printf_core+0x28c>
ffffffd600203154:	0037c683          	lbu	a3,3(a5)
ffffffd600203158:	02400793          	li	a5,36
ffffffd60020315c:	02f68e63          	beq	a3,a5,ffffffd600203198 <printf_core+0x2c4>
ffffffd600203160:	6a0d9263          	bnez	s11,ffffffd600203804 <printf_core+0x930>
ffffffd600203164:	060b0e63          	beqz	s6,ffffffd6002031e0 <printf_core+0x30c>
ffffffd600203168:	00813683          	ld	a3,8(sp)
ffffffd60020316c:	0006b783          	ld	a5,0(a3)
ffffffd600203170:	00878713          	addi	a4,a5,8
ffffffd600203174:	00e6b023          	sd	a4,0(a3)
ffffffd600203178:	0007ac83          	lw	s9,0(a5)
ffffffd60020317c:	05813783          	ld	a5,88(sp)
ffffffd600203180:	00278793          	addi	a5,a5,2
ffffffd600203184:	04f13c23          	sd	a5,88(sp)
ffffffd600203188:	fffcc793          	not	a5,s9
ffffffd60020318c:	01f7d79b          	srliw	a5,a5,0x1f
ffffffd600203190:	00f13823          	sd	a5,16(sp)
ffffffd600203194:	0640006f          	j	ffffffd6002031f8 <printf_core+0x324>
ffffffd600203198:	020b0463          	beqz	s6,ffffffd6002031c0 <printf_core+0x2ec>
ffffffd60020319c:	00371793          	slli	a5,a4,0x3
ffffffd6002031a0:	e8078793          	addi	a5,a5,-384
ffffffd6002031a4:	01813703          	ld	a4,24(sp)
ffffffd6002031a8:	00f707b3          	add	a5,a4,a5
ffffffd6002031ac:	0007ac83          	lw	s9,0(a5)
ffffffd6002031b0:	05813783          	ld	a5,88(sp)
ffffffd6002031b4:	00478793          	addi	a5,a5,4
ffffffd6002031b8:	04f13c23          	sd	a5,88(sp)
ffffffd6002031bc:	fcdff06f          	j	ffffffd600203188 <printf_core+0x2b4>
ffffffd6002031c0:	00271793          	slli	a5,a4,0x2
ffffffd6002031c4:	f4078793          	addi	a5,a5,-192
ffffffd6002031c8:	02013703          	ld	a4,32(sp)
ffffffd6002031cc:	00f707b3          	add	a5,a4,a5
ffffffd6002031d0:	00900713          	li	a4,9
ffffffd6002031d4:	00e7a023          	sw	a4,0(a5)
ffffffd6002031d8:	00040c93          	mv	s9,s0
ffffffd6002031dc:	fd5ff06f          	j	ffffffd6002031b0 <printf_core+0x2dc>
ffffffd6002031e0:	00040c93          	mv	s9,s0
ffffffd6002031e4:	f99ff06f          	j	ffffffd60020317c <printf_core+0x2a8>
ffffffd6002031e8:	02e00693          	li	a3,46
ffffffd6002031ec:	00d70a63          	beq	a4,a3,ffffffd600203200 <printf_core+0x32c>
ffffffd6002031f0:	00813823          	sd	s0,16(sp)
ffffffd6002031f4:	fff00c93          	li	s9,-1
ffffffd6002031f8:	00000913          	li	s2,0
ffffffd6002031fc:	0280006f          	j	ffffffd600203224 <printf_core+0x350>
ffffffd600203200:	00178793          	addi	a5,a5,1
ffffffd600203204:	04f13c23          	sd	a5,88(sp)
ffffffd600203208:	05810513          	addi	a0,sp,88
ffffffd60020320c:	bcdff0ef          	jal	ffffffd600202dd8 <getint>
ffffffd600203210:	00050c93          	mv	s9,a0
ffffffd600203214:	00100793          	li	a5,1
ffffffd600203218:	00f13823          	sd	a5,16(sp)
ffffffd60020321c:	fddff06f          	j	ffffffd6002031f8 <printf_core+0x324>
ffffffd600203220:	00078913          	mv	s2,a5
ffffffd600203224:	05813703          	ld	a4,88(sp)
ffffffd600203228:	00074783          	lbu	a5,0(a4)
ffffffd60020322c:	fbf7879b          	addiw	a5,a5,-65
ffffffd600203230:	03900693          	li	a3,57
ffffffd600203234:	5cf6ec63          	bltu	a3,a5,ffffffd60020380c <printf_core+0x938>
ffffffd600203238:	00170793          	addi	a5,a4,1
ffffffd60020323c:	04f13c23          	sd	a5,88(sp)
ffffffd600203240:	00074703          	lbu	a4,0(a4)
ffffffd600203244:	fbf7071b          	addiw	a4,a4,-65
ffffffd600203248:	02091693          	slli	a3,s2,0x20
ffffffd60020324c:	0206d693          	srli	a3,a3,0x20
ffffffd600203250:	03a00793          	li	a5,58
ffffffd600203254:	02f686b3          	mul	a3,a3,a5
ffffffd600203258:	00001797          	auipc	a5,0x1
ffffffd60020325c:	56878793          	addi	a5,a5,1384 # ffffffd6002047c0 <states>
ffffffd600203260:	00d787b3          	add	a5,a5,a3
ffffffd600203264:	00e787b3          	add	a5,a5,a4
ffffffd600203268:	0007c583          	lbu	a1,0(a5)
ffffffd60020326c:	0005879b          	sext.w	a5,a1
ffffffd600203270:	fff5869b          	addiw	a3,a1,-1
ffffffd600203274:	00600713          	li	a4,6
ffffffd600203278:	fad774e3          	bgeu	a4,a3,ffffffd600203220 <printf_core+0x34c>
ffffffd60020327c:	5c078a63          	beqz	a5,ffffffd600203850 <printf_core+0x97c>
ffffffd600203280:	01800713          	li	a4,24
ffffffd600203284:	02e78263          	beq	a5,a4,ffffffd6002032a8 <printf_core+0x3d4>
ffffffd600203288:	0a0c4e63          	bltz	s8,ffffffd600203344 <printf_core+0x470>
ffffffd60020328c:	0a0b0263          	beqz	s6,ffffffd600203330 <printf_core+0x45c>
ffffffd600203290:	003c1793          	slli	a5,s8,0x3
ffffffd600203294:	01813703          	ld	a4,24(sp)
ffffffd600203298:	00f707b3          	add	a5,a4,a5
ffffffd60020329c:	0007b783          	ld	a5,0(a5)
ffffffd6002032a0:	04f13823          	sd	a5,80(sp)
ffffffd6002032a4:	0080006f          	j	ffffffd6002032ac <printf_core+0x3d8>
ffffffd6002032a8:	5a0c5863          	bgez	s8,ffffffd600203858 <printf_core+0x984>
ffffffd6002032ac:	ce0b0ce3          	beqz	s6,ffffffd600202fa4 <printf_core+0xd0>
ffffffd6002032b0:	05813783          	ld	a5,88(sp)
ffffffd6002032b4:	fff7c783          	lbu	a5,-1(a5)
ffffffd6002032b8:	00078c1b          	sext.w	s8,a5
ffffffd6002032bc:	00002737          	lui	a4,0x2
ffffffd6002032c0:	00e4f733          	and	a4,s1,a4
ffffffd6002032c4:	00070863          	beqz	a4,ffffffd6002032d4 <printf_core+0x400>
ffffffd6002032c8:	ffff0737          	lui	a4,0xffff0
ffffffd6002032cc:	fff70713          	addi	a4,a4,-1 # fffffffffffeffff <VM_DIRECT_END+0x29f7feffff>
ffffffd6002032d0:	00e4f4b3          	and	s1,s1,a4
ffffffd6002032d4:	06f00713          	li	a4,111
ffffffd6002032d8:	32e78063          	beq	a5,a4,ffffffd6002035f8 <printf_core+0x724>
ffffffd6002032dc:	0ef76463          	bltu	a4,a5,ffffffd6002033c4 <printf_core+0x4f0>
ffffffd6002032e0:	06400713          	li	a4,100
ffffffd6002032e4:	34e78863          	beq	a5,a4,ffffffd600203634 <printf_core+0x760>
ffffffd6002032e8:	08f76463          	bltu	a4,a5,ffffffd600203370 <printf_core+0x49c>
ffffffd6002032ec:	05800713          	li	a4,88
ffffffd6002032f0:	22e78863          	beq	a5,a4,ffffffd600203520 <printf_core+0x64c>
ffffffd6002032f4:	06300713          	li	a4,99
ffffffd6002032f8:	06e79063          	bne	a5,a4,ffffffd600203358 <printf_core+0x484>
ffffffd6002032fc:	05013783          	ld	a5,80(sp)
ffffffd600203300:	04f107a3          	sb	a5,79(sp)
ffffffd600203304:	ffff07b7          	lui	a5,0xffff0
ffffffd600203308:	fff78793          	addi	a5,a5,-1 # fffffffffffeffff <VM_DIRECT_END+0x29f7feffff>
ffffffd60020330c:	00f4f4b3          	and	s1,s1,a5
ffffffd600203310:	00040c13          	mv	s8,s0
ffffffd600203314:	00001797          	auipc	a5,0x1
ffffffd600203318:	3e478793          	addi	a5,a5,996 # ffffffd6002046f8 <_srodata+0x6f8>
ffffffd60020331c:	02f13423          	sd	a5,40(sp)
ffffffd600203320:	00100c93          	li	s9,1
ffffffd600203324:	05010913          	addi	s2,sp,80
ffffffd600203328:	04f10a13          	addi	s4,sp,79
ffffffd60020332c:	11c0006f          	j	ffffffd600203448 <printf_core+0x574>
ffffffd600203330:	002c1793          	slli	a5,s8,0x2
ffffffd600203334:	02013703          	ld	a4,32(sp)
ffffffd600203338:	00f707b3          	add	a5,a4,a5
ffffffd60020333c:	00b7a023          	sw	a1,0(a5)
ffffffd600203340:	f6dff06f          	j	ffffffd6002032ac <printf_core+0x3d8>
ffffffd600203344:	500b0e63          	beqz	s6,ffffffd600203860 <printf_core+0x98c>
ffffffd600203348:	00813603          	ld	a2,8(sp)
ffffffd60020334c:	05010513          	addi	a0,sp,80
ffffffd600203350:	f9cff0ef          	jal	ffffffd600202aec <pop_arg>
ffffffd600203354:	f59ff06f          	j	ffffffd6002032ac <printf_core+0x3d8>
ffffffd600203358:	00040c13          	mv	s8,s0
ffffffd60020335c:	00001797          	auipc	a5,0x1
ffffffd600203360:	39c78793          	addi	a5,a5,924 # ffffffd6002046f8 <_srodata+0x6f8>
ffffffd600203364:	02f13423          	sd	a5,40(sp)
ffffffd600203368:	05010913          	addi	s2,sp,80
ffffffd60020336c:	0dc0006f          	j	ffffffd600203448 <printf_core+0x574>
ffffffd600203370:	06900713          	li	a4,105
ffffffd600203374:	2ce78063          	beq	a5,a4,ffffffd600203634 <printf_core+0x760>
ffffffd600203378:	06e00713          	li	a4,110
ffffffd60020337c:	02e79863          	bne	a5,a4,ffffffd6002033ac <printf_core+0x4d8>
ffffffd600203380:	00300793          	li	a5,3
ffffffd600203384:	24f90863          	beq	s2,a5,ffffffd6002035d4 <printf_core+0x700>
ffffffd600203388:	2127e863          	bltu	a5,s2,ffffffd600203598 <printf_core+0x6c4>
ffffffd60020338c:	00100793          	li	a5,1
ffffffd600203390:	22f90663          	beq	s2,a5,ffffffd6002035bc <printf_core+0x6e8>
ffffffd600203394:	00200793          	li	a5,2
ffffffd600203398:	22f90863          	beq	s2,a5,ffffffd6002035c8 <printf_core+0x6f4>
ffffffd60020339c:	c00914e3          	bnez	s2,ffffffd600202fa4 <printf_core+0xd0>
ffffffd6002033a0:	05013783          	ld	a5,80(sp)
ffffffd6002033a4:	0177a023          	sw	s7,0(a5)
ffffffd6002033a8:	bfdff06f          	j	ffffffd600202fa4 <printf_core+0xd0>
ffffffd6002033ac:	00040c13          	mv	s8,s0
ffffffd6002033b0:	00001797          	auipc	a5,0x1
ffffffd6002033b4:	34878793          	addi	a5,a5,840 # ffffffd6002046f8 <_srodata+0x6f8>
ffffffd6002033b8:	02f13423          	sd	a5,40(sp)
ffffffd6002033bc:	05010913          	addi	s2,sp,80
ffffffd6002033c0:	0880006f          	j	ffffffd600203448 <printf_core+0x574>
ffffffd6002033c4:	07300713          	li	a4,115
ffffffd6002033c8:	32e78863          	beq	a5,a4,ffffffd6002036f8 <printf_core+0x824>
ffffffd6002033cc:	12f77a63          	bgeu	a4,a5,ffffffd600203500 <printf_core+0x62c>
ffffffd6002033d0:	07500713          	li	a4,117
ffffffd6002033d4:	1ae79263          	bne	a5,a4,ffffffd600203578 <printf_core+0x6a4>
ffffffd6002033d8:	00001797          	auipc	a5,0x1
ffffffd6002033dc:	32078793          	addi	a5,a5,800 # ffffffd6002046f8 <_srodata+0x6f8>
ffffffd6002033e0:	02f13423          	sd	a5,40(sp)
ffffffd6002033e4:	05010593          	addi	a1,sp,80
ffffffd6002033e8:	05013503          	ld	a0,80(sp)
ffffffd6002033ec:	9a1ff0ef          	jal	ffffffd600202d8c <fmt_u>
ffffffd6002033f0:	00050a13          	mv	s4,a0
ffffffd6002033f4:	00040c13          	mv	s8,s0
ffffffd6002033f8:	01013683          	ld	a3,16(sp)
ffffffd6002033fc:	00d037b3          	snez	a5,a3
ffffffd600203400:	01fcd71b          	srliw	a4,s9,0x1f
ffffffd600203404:	00e7f7b3          	and	a5,a5,a4
ffffffd600203408:	46079063          	bnez	a5,ffffffd600203868 <printf_core+0x994>
ffffffd60020340c:	00068863          	beqz	a3,ffffffd60020341c <printf_core+0x548>
ffffffd600203410:	ffff07b7          	lui	a5,0xffff0
ffffffd600203414:	fff78793          	addi	a5,a5,-1 # fffffffffffeffff <VM_DIRECT_END+0x29f7feffff>
ffffffd600203418:	00f4f4b3          	and	s1,s1,a5
ffffffd60020341c:	05013703          	ld	a4,80(sp)
ffffffd600203420:	00071463          	bnez	a4,ffffffd600203428 <printf_core+0x554>
ffffffd600203424:	340c8263          	beqz	s9,ffffffd600203768 <printf_core+0x894>
ffffffd600203428:	05010793          	addi	a5,sp,80
ffffffd60020342c:	414787b3          	sub	a5,a5,s4
ffffffd600203430:	00173713          	seqz	a4,a4
ffffffd600203434:	00e787b3          	add	a5,a5,a4
ffffffd600203438:	00fcd463          	bge	s9,a5,ffffffd600203440 <printf_core+0x56c>
ffffffd60020343c:	00078c93          	mv	s9,a5
ffffffd600203440:	000c8c9b          	sext.w	s9,s9
ffffffd600203444:	05010913          	addi	s2,sp,80
ffffffd600203448:	41490933          	sub	s2,s2,s4
ffffffd60020344c:	012cd463          	bge	s9,s2,ffffffd600203454 <printf_core+0x580>
ffffffd600203450:	00090c9b          	sext.w	s9,s2
ffffffd600203454:	800007b7          	lui	a5,0x80000
ffffffd600203458:	fff7879b          	addiw	a5,a5,-1 # 7fffffff <PHY_SIZE+0x77ffffff>
ffffffd60020345c:	418787bb          	subw	a5,a5,s8
ffffffd600203460:	4197c863          	blt	a5,s9,ffffffd600203870 <printf_core+0x99c>
ffffffd600203464:	018c8bbb          	addw	s7,s9,s8
ffffffd600203468:	317d4663          	blt	s10,s7,ffffffd600203774 <printf_core+0x8a0>
ffffffd60020346c:	000d0413          	mv	s0,s10
ffffffd600203470:	4089c463          	blt	s3,s0,ffffffd600203878 <printf_core+0x9a4>
ffffffd600203474:	00048713          	mv	a4,s1
ffffffd600203478:	000b8693          	mv	a3,s7
ffffffd60020347c:	00040613          	mv	a2,s0
ffffffd600203480:	02000593          	li	a1,32
ffffffd600203484:	000b0513          	mv	a0,s6
ffffffd600203488:	9c1ff0ef          	jal	ffffffd600202e48 <pad>
ffffffd60020348c:	000c0613          	mv	a2,s8
ffffffd600203490:	02813583          	ld	a1,40(sp)
ffffffd600203494:	000b0513          	mv	a0,s6
ffffffd600203498:	879ff0ef          	jal	ffffffd600202d10 <out>
ffffffd60020349c:	00010737          	lui	a4,0x10
ffffffd6002034a0:	00e4c733          	xor	a4,s1,a4
ffffffd6002034a4:	000b8693          	mv	a3,s7
ffffffd6002034a8:	00040613          	mv	a2,s0
ffffffd6002034ac:	03000593          	li	a1,48
ffffffd6002034b0:	000b0513          	mv	a0,s6
ffffffd6002034b4:	995ff0ef          	jal	ffffffd600202e48 <pad>
ffffffd6002034b8:	00000713          	li	a4,0
ffffffd6002034bc:	00090693          	mv	a3,s2
ffffffd6002034c0:	000c8613          	mv	a2,s9
ffffffd6002034c4:	03000593          	li	a1,48
ffffffd6002034c8:	000b0513          	mv	a0,s6
ffffffd6002034cc:	97dff0ef          	jal	ffffffd600202e48 <pad>
ffffffd6002034d0:	00090613          	mv	a2,s2
ffffffd6002034d4:	000a0593          	mv	a1,s4
ffffffd6002034d8:	000b0513          	mv	a0,s6
ffffffd6002034dc:	835ff0ef          	jal	ffffffd600202d10 <out>
ffffffd6002034e0:	00002737          	lui	a4,0x2
ffffffd6002034e4:	00e4c733          	xor	a4,s1,a4
ffffffd6002034e8:	000b8693          	mv	a3,s7
ffffffd6002034ec:	00040613          	mv	a2,s0
ffffffd6002034f0:	02000593          	li	a1,32
ffffffd6002034f4:	000b0513          	mv	a0,s6
ffffffd6002034f8:	951ff0ef          	jal	ffffffd600202e48 <pad>
ffffffd6002034fc:	aa9ff06f          	j	ffffffd600202fa4 <printf_core+0xd0>
ffffffd600203500:	07000713          	li	a4,112
ffffffd600203504:	04e79e63          	bne	a5,a4,ffffffd600203560 <printf_core+0x68c>
ffffffd600203508:	01000793          	li	a5,16
ffffffd60020350c:	00fcf463          	bgeu	s9,a5,ffffffd600203514 <printf_core+0x640>
ffffffd600203510:	00078c93          	mv	s9,a5
ffffffd600203514:	000c8c9b          	sext.w	s9,s9
ffffffd600203518:	0084e493          	ori	s1,s1,8
ffffffd60020351c:	07800c13          	li	s8,120
ffffffd600203520:	020c7613          	andi	a2,s8,32
ffffffd600203524:	05010593          	addi	a1,sp,80
ffffffd600203528:	05013503          	ld	a0,80(sp)
ffffffd60020352c:	801ff0ef          	jal	ffffffd600202d2c <fmt_x>
ffffffd600203530:	00050a13          	mv	s4,a0
ffffffd600203534:	05013783          	ld	a5,80(sp)
ffffffd600203538:	16078863          	beqz	a5,ffffffd6002036a8 <printf_core+0x7d4>
ffffffd60020353c:	0084f793          	andi	a5,s1,8
ffffffd600203540:	16078e63          	beqz	a5,ffffffd6002036bc <printf_core+0x7e8>
ffffffd600203544:	404c5c1b          	sraiw	s8,s8,0x4
ffffffd600203548:	00001797          	auipc	a5,0x1
ffffffd60020354c:	1b078793          	addi	a5,a5,432 # ffffffd6002046f8 <_srodata+0x6f8>
ffffffd600203550:	018787b3          	add	a5,a5,s8
ffffffd600203554:	02f13423          	sd	a5,40(sp)
ffffffd600203558:	00200c13          	li	s8,2
ffffffd60020355c:	e9dff06f          	j	ffffffd6002033f8 <printf_core+0x524>
ffffffd600203560:	00040c13          	mv	s8,s0
ffffffd600203564:	00001797          	auipc	a5,0x1
ffffffd600203568:	19478793          	addi	a5,a5,404 # ffffffd6002046f8 <_srodata+0x6f8>
ffffffd60020356c:	02f13423          	sd	a5,40(sp)
ffffffd600203570:	05010913          	addi	s2,sp,80
ffffffd600203574:	ed5ff06f          	j	ffffffd600203448 <printf_core+0x574>
ffffffd600203578:	07800713          	li	a4,120
ffffffd60020357c:	fae782e3          	beq	a5,a4,ffffffd600203520 <printf_core+0x64c>
ffffffd600203580:	00040c13          	mv	s8,s0
ffffffd600203584:	00001797          	auipc	a5,0x1
ffffffd600203588:	17478793          	addi	a5,a5,372 # ffffffd6002046f8 <_srodata+0x6f8>
ffffffd60020358c:	02f13423          	sd	a5,40(sp)
ffffffd600203590:	05010913          	addi	s2,sp,80
ffffffd600203594:	eb5ff06f          	j	ffffffd600203448 <printf_core+0x574>
ffffffd600203598:	00500793          	li	a5,5
ffffffd60020359c:	04f90263          	beq	s2,a5,ffffffd6002035e0 <printf_core+0x70c>
ffffffd6002035a0:	00600793          	li	a5,6
ffffffd6002035a4:	04f90463          	beq	s2,a5,ffffffd6002035ec <printf_core+0x718>
ffffffd6002035a8:	00400793          	li	a5,4
ffffffd6002035ac:	9ef91ce3          	bne	s2,a5,ffffffd600202fa4 <printf_core+0xd0>
ffffffd6002035b0:	05013783          	ld	a5,80(sp)
ffffffd6002035b4:	01778023          	sb	s7,0(a5)
ffffffd6002035b8:	9edff06f          	j	ffffffd600202fa4 <printf_core+0xd0>
ffffffd6002035bc:	05013783          	ld	a5,80(sp)
ffffffd6002035c0:	0177b023          	sd	s7,0(a5)
ffffffd6002035c4:	9e1ff06f          	j	ffffffd600202fa4 <printf_core+0xd0>
ffffffd6002035c8:	05013783          	ld	a5,80(sp)
ffffffd6002035cc:	0177b023          	sd	s7,0(a5)
ffffffd6002035d0:	9d5ff06f          	j	ffffffd600202fa4 <printf_core+0xd0>
ffffffd6002035d4:	05013783          	ld	a5,80(sp)
ffffffd6002035d8:	01779023          	sh	s7,0(a5)
ffffffd6002035dc:	9c9ff06f          	j	ffffffd600202fa4 <printf_core+0xd0>
ffffffd6002035e0:	05013783          	ld	a5,80(sp)
ffffffd6002035e4:	0177b023          	sd	s7,0(a5)
ffffffd6002035e8:	9bdff06f          	j	ffffffd600202fa4 <printf_core+0xd0>
ffffffd6002035ec:	05013783          	ld	a5,80(sp)
ffffffd6002035f0:	0177b023          	sd	s7,0(a5)
ffffffd6002035f4:	9b1ff06f          	j	ffffffd600202fa4 <printf_core+0xd0>
ffffffd6002035f8:	05010593          	addi	a1,sp,80
ffffffd6002035fc:	05013503          	ld	a0,80(sp)
ffffffd600203600:	f64ff0ef          	jal	ffffffd600202d64 <fmt_o>
ffffffd600203604:	00050a13          	mv	s4,a0
ffffffd600203608:	0084f793          	andi	a5,s1,8
ffffffd60020360c:	0c078263          	beqz	a5,ffffffd6002036d0 <printf_core+0x7fc>
ffffffd600203610:	05010793          	addi	a5,sp,80
ffffffd600203614:	40a787b3          	sub	a5,a5,a0
ffffffd600203618:	0d97c663          	blt	a5,s9,ffffffd6002036e4 <printf_core+0x810>
ffffffd60020361c:	00178c9b          	addiw	s9,a5,1
ffffffd600203620:	00040c13          	mv	s8,s0
ffffffd600203624:	00001797          	auipc	a5,0x1
ffffffd600203628:	0d478793          	addi	a5,a5,212 # ffffffd6002046f8 <_srodata+0x6f8>
ffffffd60020362c:	02f13423          	sd	a5,40(sp)
ffffffd600203630:	dc9ff06f          	j	ffffffd6002033f8 <printf_core+0x524>
ffffffd600203634:	05013783          	ld	a5,80(sp)
ffffffd600203638:	0207c863          	bltz	a5,ffffffd600203668 <printf_core+0x794>
ffffffd60020363c:	000017b7          	lui	a5,0x1
ffffffd600203640:	80078793          	addi	a5,a5,-2048 # 800 <PGSIZE-0x800>
ffffffd600203644:	00f4f7b3          	and	a5,s1,a5
ffffffd600203648:	02079e63          	bnez	a5,ffffffd600203684 <printf_core+0x7b0>
ffffffd60020364c:	0014f793          	andi	a5,s1,1
ffffffd600203650:	04078463          	beqz	a5,ffffffd600203698 <printf_core+0x7c4>
ffffffd600203654:	00100413          	li	s0,1
ffffffd600203658:	00001797          	auipc	a5,0x1
ffffffd60020365c:	0a278793          	addi	a5,a5,162 # ffffffd6002046fa <_srodata+0x6fa>
ffffffd600203660:	02f13423          	sd	a5,40(sp)
ffffffd600203664:	d81ff06f          	j	ffffffd6002033e4 <printf_core+0x510>
ffffffd600203668:	40f007b3          	neg	a5,a5
ffffffd60020366c:	04f13823          	sd	a5,80(sp)
ffffffd600203670:	00100413          	li	s0,1
ffffffd600203674:	00001797          	auipc	a5,0x1
ffffffd600203678:	08478793          	addi	a5,a5,132 # ffffffd6002046f8 <_srodata+0x6f8>
ffffffd60020367c:	02f13423          	sd	a5,40(sp)
ffffffd600203680:	d65ff06f          	j	ffffffd6002033e4 <printf_core+0x510>
ffffffd600203684:	00100413          	li	s0,1
ffffffd600203688:	00001797          	auipc	a5,0x1
ffffffd60020368c:	07178793          	addi	a5,a5,113 # ffffffd6002046f9 <_srodata+0x6f9>
ffffffd600203690:	02f13423          	sd	a5,40(sp)
ffffffd600203694:	d51ff06f          	j	ffffffd6002033e4 <printf_core+0x510>
ffffffd600203698:	00001797          	auipc	a5,0x1
ffffffd60020369c:	06078793          	addi	a5,a5,96 # ffffffd6002046f8 <_srodata+0x6f8>
ffffffd6002036a0:	02f13423          	sd	a5,40(sp)
ffffffd6002036a4:	d41ff06f          	j	ffffffd6002033e4 <printf_core+0x510>
ffffffd6002036a8:	00040c13          	mv	s8,s0
ffffffd6002036ac:	00001797          	auipc	a5,0x1
ffffffd6002036b0:	04c78793          	addi	a5,a5,76 # ffffffd6002046f8 <_srodata+0x6f8>
ffffffd6002036b4:	02f13423          	sd	a5,40(sp)
ffffffd6002036b8:	d41ff06f          	j	ffffffd6002033f8 <printf_core+0x524>
ffffffd6002036bc:	00040c13          	mv	s8,s0
ffffffd6002036c0:	00001797          	auipc	a5,0x1
ffffffd6002036c4:	03878793          	addi	a5,a5,56 # ffffffd6002046f8 <_srodata+0x6f8>
ffffffd6002036c8:	02f13423          	sd	a5,40(sp)
ffffffd6002036cc:	d2dff06f          	j	ffffffd6002033f8 <printf_core+0x524>
ffffffd6002036d0:	00040c13          	mv	s8,s0
ffffffd6002036d4:	00001797          	auipc	a5,0x1
ffffffd6002036d8:	02478793          	addi	a5,a5,36 # ffffffd6002046f8 <_srodata+0x6f8>
ffffffd6002036dc:	02f13423          	sd	a5,40(sp)
ffffffd6002036e0:	d19ff06f          	j	ffffffd6002033f8 <printf_core+0x524>
ffffffd6002036e4:	00040c13          	mv	s8,s0
ffffffd6002036e8:	00001797          	auipc	a5,0x1
ffffffd6002036ec:	01078793          	addi	a5,a5,16 # ffffffd6002046f8 <_srodata+0x6f8>
ffffffd6002036f0:	02f13423          	sd	a5,40(sp)
ffffffd6002036f4:	d05ff06f          	j	ffffffd6002033f8 <printf_core+0x524>
ffffffd6002036f8:	05013a03          	ld	s4,80(sp)
ffffffd6002036fc:	040a0263          	beqz	s4,ffffffd600203740 <printf_core+0x86c>
ffffffd600203700:	040cc663          	bltz	s9,ffffffd60020374c <printf_core+0x878>
ffffffd600203704:	000c8593          	mv	a1,s9
ffffffd600203708:	000a0513          	mv	a0,s4
ffffffd60020370c:	b98ff0ef          	jal	ffffffd600202aa4 <strnlen>
ffffffd600203710:	00050793          	mv	a5,a0
ffffffd600203714:	00aa0933          	add	s2,s4,a0
ffffffd600203718:	040cc063          	bltz	s9,ffffffd600203758 <printf_core+0x884>
ffffffd60020371c:	00078c9b          	sext.w	s9,a5
ffffffd600203720:	ffff07b7          	lui	a5,0xffff0
ffffffd600203724:	fff78793          	addi	a5,a5,-1 # fffffffffffeffff <VM_DIRECT_END+0x29f7feffff>
ffffffd600203728:	00f4f4b3          	and	s1,s1,a5
ffffffd60020372c:	00040c13          	mv	s8,s0
ffffffd600203730:	00001797          	auipc	a5,0x1
ffffffd600203734:	fc878793          	addi	a5,a5,-56 # ffffffd6002046f8 <_srodata+0x6f8>
ffffffd600203738:	02f13423          	sd	a5,40(sp)
ffffffd60020373c:	d0dff06f          	j	ffffffd600203448 <printf_core+0x574>
ffffffd600203740:	00001a17          	auipc	s4,0x1
ffffffd600203744:	fc8a0a13          	addi	s4,s4,-56 # ffffffd600204708 <_srodata+0x708>
ffffffd600203748:	fb9ff06f          	j	ffffffd600203700 <printf_core+0x82c>
ffffffd60020374c:	800005b7          	lui	a1,0x80000
ffffffd600203750:	fff5c593          	not	a1,a1
ffffffd600203754:	fb5ff06f          	j	ffffffd600203708 <printf_core+0x834>
ffffffd600203758:	00094703          	lbu	a4,0(s2)
ffffffd60020375c:	fc0700e3          	beqz	a4,ffffffd60020371c <printf_core+0x848>
ffffffd600203760:	fff00a93          	li	s5,-1
ffffffd600203764:	0ac0006f          	j	ffffffd600203810 <printf_core+0x93c>
ffffffd600203768:	05010913          	addi	s2,sp,80
ffffffd60020376c:	00090a13          	mv	s4,s2
ffffffd600203770:	cd9ff06f          	j	ffffffd600203448 <printf_core+0x574>
ffffffd600203774:	000b8413          	mv	s0,s7
ffffffd600203778:	cf9ff06f          	j	ffffffd600203470 <printf_core+0x59c>
ffffffd60020377c:	00341513          	slli	a0,s0,0x3
ffffffd600203780:	00813603          	ld	a2,8(sp)
ffffffd600203784:	01813783          	ld	a5,24(sp)
ffffffd600203788:	00a78533          	add	a0,a5,a0
ffffffd60020378c:	b60ff0ef          	jal	ffffffd600202aec <pop_arg>
ffffffd600203790:	00140413          	addi	s0,s0,1
ffffffd600203794:	00900793          	li	a5,9
ffffffd600203798:	0287e063          	bltu	a5,s0,ffffffd6002037b8 <printf_core+0x8e4>
ffffffd60020379c:	00241793          	slli	a5,s0,0x2
ffffffd6002037a0:	02013703          	ld	a4,32(sp)
ffffffd6002037a4:	00f707b3          	add	a5,a4,a5
ffffffd6002037a8:	0007a583          	lw	a1,0(a5)
ffffffd6002037ac:	fc0598e3          	bnez	a1,ffffffd60020377c <printf_core+0x8a8>
ffffffd6002037b0:	0080006f          	j	ffffffd6002037b8 <printf_core+0x8e4>
ffffffd6002037b4:	00140413          	addi	s0,s0,1
ffffffd6002037b8:	00900793          	li	a5,9
ffffffd6002037bc:	0087ec63          	bltu	a5,s0,ffffffd6002037d4 <printf_core+0x900>
ffffffd6002037c0:	00241793          	slli	a5,s0,0x2
ffffffd6002037c4:	02013703          	ld	a4,32(sp)
ffffffd6002037c8:	00f707b3          	add	a5,a4,a5
ffffffd6002037cc:	0007a783          	lw	a5,0(a5)
ffffffd6002037d0:	fe0782e3          	beqz	a5,ffffffd6002037b4 <printf_core+0x8e0>
ffffffd6002037d4:	00900793          	li	a5,9
ffffffd6002037d8:	0a87f863          	bgeu	a5,s0,ffffffd600203888 <printf_core+0x9b4>
ffffffd6002037dc:	00100a93          	li	s5,1
ffffffd6002037e0:	0300006f          	j	ffffffd600203810 <printf_core+0x93c>
ffffffd6002037e4:	fff00a93          	li	s5,-1
ffffffd6002037e8:	0280006f          	j	ffffffd600203810 <printf_core+0x93c>
ffffffd6002037ec:	fff00a93          	li	s5,-1
ffffffd6002037f0:	0200006f          	j	ffffffd600203810 <printf_core+0x93c>
ffffffd6002037f4:	fff00a93          	li	s5,-1
ffffffd6002037f8:	0180006f          	j	ffffffd600203810 <printf_core+0x93c>
ffffffd6002037fc:	fff00a93          	li	s5,-1
ffffffd600203800:	0100006f          	j	ffffffd600203810 <printf_core+0x93c>
ffffffd600203804:	fff00a93          	li	s5,-1
ffffffd600203808:	0080006f          	j	ffffffd600203810 <printf_core+0x93c>
ffffffd60020380c:	fff00a93          	li	s5,-1
ffffffd600203810:	000a8513          	mv	a0,s5
ffffffd600203814:	0c813083          	ld	ra,200(sp)
ffffffd600203818:	0c013403          	ld	s0,192(sp)
ffffffd60020381c:	0b813483          	ld	s1,184(sp)
ffffffd600203820:	0b013903          	ld	s2,176(sp)
ffffffd600203824:	0a813983          	ld	s3,168(sp)
ffffffd600203828:	0a013a03          	ld	s4,160(sp)
ffffffd60020382c:	09813a83          	ld	s5,152(sp)
ffffffd600203830:	09013b03          	ld	s6,144(sp)
ffffffd600203834:	08813b83          	ld	s7,136(sp)
ffffffd600203838:	08013c03          	ld	s8,128(sp)
ffffffd60020383c:	07813c83          	ld	s9,120(sp)
ffffffd600203840:	07013d03          	ld	s10,112(sp)
ffffffd600203844:	06813d83          	ld	s11,104(sp)
ffffffd600203848:	0d010113          	addi	sp,sp,208
ffffffd60020384c:	00008067          	ret
ffffffd600203850:	fff00a93          	li	s5,-1
ffffffd600203854:	fbdff06f          	j	ffffffd600203810 <printf_core+0x93c>
ffffffd600203858:	fff00a93          	li	s5,-1
ffffffd60020385c:	fb5ff06f          	j	ffffffd600203810 <printf_core+0x93c>
ffffffd600203860:	00040a93          	mv	s5,s0
ffffffd600203864:	fadff06f          	j	ffffffd600203810 <printf_core+0x93c>
ffffffd600203868:	fff00a93          	li	s5,-1
ffffffd60020386c:	fa5ff06f          	j	ffffffd600203810 <printf_core+0x93c>
ffffffd600203870:	fff00a93          	li	s5,-1
ffffffd600203874:	f9dff06f          	j	ffffffd600203810 <printf_core+0x93c>
ffffffd600203878:	fff00a93          	li	s5,-1
ffffffd60020387c:	f95ff06f          	j	ffffffd600203810 <printf_core+0x93c>
ffffffd600203880:	00000a93          	li	s5,0
ffffffd600203884:	f8dff06f          	j	ffffffd600203810 <printf_core+0x93c>
ffffffd600203888:	fff00a93          	li	s5,-1
ffffffd60020388c:	f85ff06f          	j	ffffffd600203810 <printf_core+0x93c>

ffffffd600203890 <vfprintf>:
ffffffd600203890:	f5010113          	addi	sp,sp,-176
ffffffd600203894:	0a113423          	sd	ra,168(sp)
ffffffd600203898:	0a813023          	sd	s0,160(sp)
ffffffd60020389c:	08913c23          	sd	s1,152(sp)
ffffffd6002038a0:	00050493          	mv	s1,a0
ffffffd6002038a4:	00058413          	mv	s0,a1
ffffffd6002038a8:	00c13423          	sd	a2,8(sp)
ffffffd6002038ac:	06013423          	sd	zero,104(sp)
ffffffd6002038b0:	06013823          	sd	zero,112(sp)
ffffffd6002038b4:	06013c23          	sd	zero,120(sp)
ffffffd6002038b8:	08013023          	sd	zero,128(sp)
ffffffd6002038bc:	08013423          	sd	zero,136(sp)
ffffffd6002038c0:	00c13823          	sd	a2,16(sp)
ffffffd6002038c4:	06810713          	addi	a4,sp,104
ffffffd6002038c8:	01810693          	addi	a3,sp,24
ffffffd6002038cc:	01010613          	addi	a2,sp,16
ffffffd6002038d0:	00000513          	li	a0,0
ffffffd6002038d4:	e00ff0ef          	jal	ffffffd600202ed4 <printf_core>
ffffffd6002038d8:	00054e63          	bltz	a0,ffffffd6002038f4 <vfprintf+0x64>
ffffffd6002038dc:	06810713          	addi	a4,sp,104
ffffffd6002038e0:	01810693          	addi	a3,sp,24
ffffffd6002038e4:	00810613          	addi	a2,sp,8
ffffffd6002038e8:	00040593          	mv	a1,s0
ffffffd6002038ec:	00048513          	mv	a0,s1
ffffffd6002038f0:	de4ff0ef          	jal	ffffffd600202ed4 <printf_core>
ffffffd6002038f4:	0a813083          	ld	ra,168(sp)
ffffffd6002038f8:	0a013403          	ld	s0,160(sp)
ffffffd6002038fc:	09813483          	ld	s1,152(sp)
ffffffd600203900:	0b010113          	addi	sp,sp,176
ffffffd600203904:	00008067          	ret

ffffffd600203908 <snprintf_write>:
ffffffd600203908:	fe010113          	addi	sp,sp,-32
ffffffd60020390c:	00113c23          	sd	ra,24(sp)
ffffffd600203910:	00813823          	sd	s0,16(sp)
ffffffd600203914:	00913423          	sd	s1,8(sp)
ffffffd600203918:	01213023          	sd	s2,0(sp)
ffffffd60020391c:	00060913          	mv	s2,a2
ffffffd600203920:	01853403          	ld	s0,24(a0)
ffffffd600203924:	00843783          	ld	a5,8(s0)
ffffffd600203928:	00060493          	mv	s1,a2
ffffffd60020392c:	00c7f463          	bgeu	a5,a2,ffffffd600203934 <snprintf_write+0x2c>
ffffffd600203930:	00078493          	mv	s1,a5
ffffffd600203934:	00048613          	mv	a2,s1
ffffffd600203938:	00043503          	ld	a0,0(s0)
ffffffd60020393c:	94dfe0ef          	jal	ffffffd600202288 <memcpy>
ffffffd600203940:	00043783          	ld	a5,0(s0)
ffffffd600203944:	009787b3          	add	a5,a5,s1
ffffffd600203948:	00f43023          	sd	a5,0(s0)
ffffffd60020394c:	00843703          	ld	a4,8(s0)
ffffffd600203950:	40970733          	sub	a4,a4,s1
ffffffd600203954:	00e43423          	sd	a4,8(s0)
ffffffd600203958:	00078023          	sb	zero,0(a5)
ffffffd60020395c:	0009051b          	sext.w	a0,s2
ffffffd600203960:	01813083          	ld	ra,24(sp)
ffffffd600203964:	01013403          	ld	s0,16(sp)
ffffffd600203968:	00813483          	ld	s1,8(sp)
ffffffd60020396c:	00013903          	ld	s2,0(sp)
ffffffd600203970:	02010113          	addi	sp,sp,32
ffffffd600203974:	00008067          	ret

ffffffd600203978 <vsnprintf>:
ffffffd600203978:	fb010113          	addi	sp,sp,-80
ffffffd60020397c:	04113423          	sd	ra,72(sp)
ffffffd600203980:	00058793          	mv	a5,a1
ffffffd600203984:	00060593          	mv	a1,a2
ffffffd600203988:	00068613          	mv	a2,a3
ffffffd60020398c:	00079463          	bnez	a5,ffffffd600203994 <vsnprintf+0x1c>
ffffffd600203990:	03810513          	addi	a0,sp,56
ffffffd600203994:	02a13423          	sd	a0,40(sp)
ffffffd600203998:	00f03733          	snez	a4,a5
ffffffd60020399c:	40e787b3          	sub	a5,a5,a4
ffffffd6002039a0:	02f13823          	sd	a5,48(sp)
ffffffd6002039a4:	00013423          	sd	zero,8(sp)
ffffffd6002039a8:	00013823          	sd	zero,16(sp)
ffffffd6002039ac:	00013c23          	sd	zero,24(sp)
ffffffd6002039b0:	02013023          	sd	zero,32(sp)
ffffffd6002039b4:	00000797          	auipc	a5,0x0
ffffffd6002039b8:	f5478793          	addi	a5,a5,-172 # ffffffd600203908 <snprintf_write>
ffffffd6002039bc:	00f13c23          	sd	a5,24(sp)
ffffffd6002039c0:	02810793          	addi	a5,sp,40
ffffffd6002039c4:	02f13023          	sd	a5,32(sp)
ffffffd6002039c8:	00810513          	addi	a0,sp,8
ffffffd6002039cc:	ec5ff0ef          	jal	ffffffd600203890 <vfprintf>
ffffffd6002039d0:	04813083          	ld	ra,72(sp)
ffffffd6002039d4:	05010113          	addi	sp,sp,80
ffffffd6002039d8:	00008067          	ret

ffffffd6002039dc <vsprintf>:
ffffffd6002039dc:	ff010113          	addi	sp,sp,-16
ffffffd6002039e0:	00113423          	sd	ra,8(sp)
ffffffd6002039e4:	00060693          	mv	a3,a2
ffffffd6002039e8:	00058613          	mv	a2,a1
ffffffd6002039ec:	fff00593          	li	a1,-1
ffffffd6002039f0:	f89ff0ef          	jal	ffffffd600203978 <vsnprintf>
ffffffd6002039f4:	00813083          	ld	ra,8(sp)
ffffffd6002039f8:	01010113          	addi	sp,sp,16
ffffffd6002039fc:	00008067          	ret

ffffffd600203a00 <snprintf>:
ffffffd600203a00:	fb010113          	addi	sp,sp,-80
ffffffd600203a04:	00113c23          	sd	ra,24(sp)
ffffffd600203a08:	02d13423          	sd	a3,40(sp)
ffffffd600203a0c:	02e13823          	sd	a4,48(sp)
ffffffd600203a10:	02f13c23          	sd	a5,56(sp)
ffffffd600203a14:	05013023          	sd	a6,64(sp)
ffffffd600203a18:	05113423          	sd	a7,72(sp)
ffffffd600203a1c:	02810693          	addi	a3,sp,40
ffffffd600203a20:	00d13423          	sd	a3,8(sp)
ffffffd600203a24:	f55ff0ef          	jal	ffffffd600203978 <vsnprintf>
ffffffd600203a28:	01813083          	ld	ra,24(sp)
ffffffd600203a2c:	05010113          	addi	sp,sp,80
ffffffd600203a30:	00008067          	ret

ffffffd600203a34 <sprintf>:
ffffffd600203a34:	fb010113          	addi	sp,sp,-80
ffffffd600203a38:	00113c23          	sd	ra,24(sp)
ffffffd600203a3c:	02c13023          	sd	a2,32(sp)
ffffffd600203a40:	02d13423          	sd	a3,40(sp)
ffffffd600203a44:	02e13823          	sd	a4,48(sp)
ffffffd600203a48:	02f13c23          	sd	a5,56(sp)
ffffffd600203a4c:	05013023          	sd	a6,64(sp)
ffffffd600203a50:	05113423          	sd	a7,72(sp)
ffffffd600203a54:	02010693          	addi	a3,sp,32
ffffffd600203a58:	00d13423          	sd	a3,8(sp)
ffffffd600203a5c:	00058613          	mv	a2,a1
ffffffd600203a60:	fff00593          	li	a1,-1
ffffffd600203a64:	f15ff0ef          	jal	ffffffd600203978 <vsnprintf>
ffffffd600203a68:	01813083          	ld	ra,24(sp)
ffffffd600203a6c:	05010113          	addi	sp,sp,80
ffffffd600203a70:	00008067          	ret
